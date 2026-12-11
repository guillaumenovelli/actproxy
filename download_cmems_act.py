import copernicusmarine

missions = {
    "tp": ("cmems_obs-sl_glo_phy-ssh_my_tp-l3-duacs_PT1S",     "1992-10-13", "2002-04-24"),
    "j1": ("cmems_obs-sl_glo_phy-ssh_my_j1-l3-duacs_PT1S",     "2002-04-24", "2009-01-26"),
    "j2": ("cmems_obs-sl_glo_phy-ssh_my_j2-l3-duacs_PT1S",     "2008-07-12", "2016-10-02"),
    "j3": ("cmems_obs-sl_glo_phy-ssh_my_j3-l3-duacs_PT1S",     "2016-02-17", "2022-04-07"),
    "s6": ("cmems_obs-sl_glo_phy-ssh_my_s6a-lr-l3-duacs_PT1S", "2020-12-17", "2026-12-11"),
}

variables = ["sla_unfiltered", "mdt", "track", "cycle"]

for tag, (dataset_id, start_date, end_date) in missions.items():
    print(f"Downloading {tag} ({dataset_id})...")
    copernicusmarine.subset(
        dataset_id=dataset_id,
        variables=variables,
        minimum_longitude=26.0,
        maximum_longitude=30.0,
        minimum_latitude=-37.0,
        maximum_latitude=-32.0,
        start_datetime=f"{start_date}T00:00:00",
        end_datetime=f"{end_date}T23:59:59",
        output_directory=f"data/cmems_{tag}",
        overwrite=True,
    )
    