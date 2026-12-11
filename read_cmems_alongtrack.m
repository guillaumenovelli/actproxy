function read_cmems_alongtrack(data_folder, mission_tag, out_mat_file)
% READ_CMEMS_ALONGTRACK Converts CMEMS L3 long-format CSV files into the
% adt96_<mission>_vxxc struct expected by transport_sla_regression_vert_102.m

files = dir(fullfile(data_folder, '*.csv'));
struct_name = ['adt96_' mission_tag '_vxxc'];
S = struct('ADT', {}, 'latitude', {}, 'longitude', {}, 'time', {}, 'cycle', {}, 'track', {});

idx = 0;
t0 = datenum(1950, 1, 1);

for f = 1:length(files)
    fpath = fullfile(files(f).folder, files(f).name);
    
    opts = detectImportOptions(fpath);
    opts = setvartype(opts, {'variable', 'time'}, 'string');
    opts = setvartype(opts, {'longitude', 'latitude', 'value'}, 'double');
    T = readtable(fpath, opts);
    
    % Parse ISO timestamps to days since 1950-01-01
    dt = datetime(T.time, 'InputFormat', 'yyyy-MM-dd''T''HH:mm:ss''Z''', 'TimeZone', 'UTC');
    t_days = datenum(dt) - t0;
    lon = mod(T.longitude, 360);
    lat = T.latitude;
    
    % Group unique 1-Hz points by (time, lat, lon)
    [pts, ~, pt_id] = unique([t_days, lat, lon], 'rows');
    n_pts = size(pts, 1);
    
    sla = NaN(n_pts, 1);
    mdt = NaN(n_pts, 1);
    
    is_sla = (T.variable == "sla_unfiltered");
    is_mdt = (T.variable == "mdt");
    
    sla(pt_id(is_sla)) = T.value(is_sla);
    mdt(pt_id(is_mdt)) = T.value(is_mdt);
    adt = sla + mdt;
    
    % Keep valid points inside ACT box AND within +/-0.35 deg lon of Ground Track 96
    lon_track96 = 27.4426 + (-33.3144 - pts(:,2)) * (28.897 - 27.4426) / (-33.3144 - (-35.734));
    q = find(pts(:,2) >= -36.5 & pts(:,2) <= -33.0 & ...
             abs(pts(:,3) - lon_track96) <= 0.35 & ~isnan(adt));
    if isempty(q), continue; end
    
    pts = pts(q, :);
    adt = adt(q);
    
    % Sort chronologically and split into individual passes wherever time gap > 1 day
    [~, order_t] = sort(pts(:, 1));
    pts = pts(order_t, :);
    adt = adt(order_t);
    
    pass_breaks = [0; find(diff(pts(:, 1)) > 1.0); size(pts, 1)];
    
    for p = 1:(length(pass_breaks) - 1)
        qp = (pass_breaks(p) + 1):pass_breaks(p + 1);
        if length(qp) < 10, continue; end
        
        % Keep only descending passes (Track 96 moves NE -> SW, so latitude decreases)
        if pts(qp(end), 2) < pts(qp(1), 2)
            idx = idx + 1;
            npts = length(qp);
            S(idx).ADT       = adt(qp);
            S(idx).latitude  = pts(qp, 2);
            S(idx).longitude = pts(qp, 3);
            S(idx).time      = pts(qp, 1);
            S(idx).cycle     = repmat(idx, npts, 1);
            S(idx).track     = repmat(96, npts, 1);
        end
    end
end

eval([struct_name ' = S;']);
save(out_mat_file, struct_name);
fprintf('Saved %d passes to %s\n', length(S), out_mat_file);
end