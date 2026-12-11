# actproxy

This set of files constitute the Matlab code necessary to derive altimetry proxies of Agulhas Jet and boundary transports as describe in  Beal, L. M. and S. Elipot, Broadening not strengthening of the Agulhas Current since the early 1990s, Nature, 540, 570573, http://dx.doi.org/10.1038/nature19853

The first code to run is read_alongtrack.m which assembles the altimeter data; the seond code to run is transport_sla_regression_vert_102.m

The other .m Matlab files are necessary dependencies. The commercial Matlab toolboxes "signal processing" and "statistics" are necessary, as well as the freely distributed Matlab jLab toolbox written by Jonathan Lilly. Please see http://www.jmlilly.net/jmlsoft.html 

**As of May 2017, this code is untested on any other system than mine**, an Apple Computer with operating system macOS Sierra Version 10.12.5 running Matlab version 9.0.0.341360 (R2016a).

Feel free to contribute to this depository, otherwise please email questions or comments to selipot@rsmas.miami.edu. I will reply within a reasonable amount of time. 

## Extending the Proxy Through 2026 (CMEMS Along-Track Data)

To extend the Agulhas Current Transport (ACT) time series beyond 2015 using Copernicus Marine Service (CMEMS) Reprocessed L3 multi-mission along-track data (`SEALEVEL_GLO_PHY_L3_MY_008_062`, Track 96):

## Extending the Proxy Through 2026 (CMEMS Along-Track Data)

To extend the Agulhas Current Transport (ACT) time series beyond 2015 using Copernicus Marine Service (CMEMS) Reprocessed L3 multi-mission along-track data (`SEALEVEL_GLO_PHY_L3_MY_008_062`, Track 96):

1. **Download CMEMS along-track data** (`sla_unfiltered` and `mdt` within `26°E–30°E, 37°S–32°S`) for TOPEX/Poseidon (`tp`), Jason-1 (`j1`), Jason-2 (`j2`), Jason-3 (`j3`), and Sentinel-6A (`s6`) into `data/cmems_<mission>/`:
   ```bash
   python download_cmems_act.py

## Extending the Proxy Through 2026 (CMEMS Along-Track Data)

To extend the Agulhas Current Transport (ACT) time series beyond 2015 using Copernicus Marine Service (CMEMS) Reprocessed L3 multi-mission along-track data (`SEALEVEL_GLO_PHY_L3_MY_008_062`, Track 96):

1. **Download CMEMS along-track data** (`sla_unfiltered` and `mdt` within `26E-30E, 37S-32S`) for TOPEX/Poseidon (`tp`), Jason-1 (`j1`), Jason-2 (`j2`), Jason-3 (`j3`), and Sentinel-6A (`s6`) into `data/cmems_<mission>/`:
   ```bash
   python download_cmems_act.py
   ```
2. **Convert CMEMS CSV files to MATLAB structs** (`adt96_<mission>.mat`):
   ```matlab
   read_cmems_alongtrack('data/cmems_tp', 'tp', 'adt96_tp.mat');
   read_cmems_alongtrack('data/cmems_j1', 'j1', 'adt96_j1.mat');
   read_cmems_alongtrack('data/cmems_j2', 'j2', 'adt96_j2.mat');
   read_cmems_alongtrack('data/cmems_j3', 'j3', 'adt96_j3.mat');
   read_cmems_alongtrack('data/cmems_s6', 's6', 'adt96_s6.mat');
   ```
3. **Run the transport proxy regression** (requires MATLAB Signal Processing Toolbox, Statistics Toolbox, and `jLab`):
   ```matlab
   transport_sla_regression_vert_102
   ```
