// Query 1: Visualize end-to-end power, cooling, and workload cascade topology with active telemetry
MATCH path = (root:PhysicalInfrastructureAsset)-[:SUPPLIES_POWER_TO|COOLS_ASSET|HOSTS_WORKLOAD*0..4]->(downstream:PhysicalInfrastructureAsset)
WHERE root.id IN ['ASSET_TX_400KV_01', 'ASSET_TX_400KV_02']
OPTIONAL MATCH (obs:Observation)-[:HAS_FEATURE_OF_INTEREST]->(root)
OPTIONAL MATCH (obs)-[:MADE_BY_SENSOR]->(sensor:Sensor)
RETURN path, obs, sensor;

// Query 2: Calculate hourly financial downtime exposure across primary fault and cascade-at-risk assets
MATCH (a:PhysicalInfrastructureAsset)
WHERE a:CriticalAlertAsset OR a:CascadeAtRiskAsset
RETURN a.id AS AssetID,
       a.assetName AS AssetName,
       [lbl IN labels(a) WHERE lbl IN ['CriticalAlertAsset', 'OverheatedCriticalAsset', 'PowerOverloadedAsset', 'CascadeAtRiskAsset']] AS RiskClassifications,
       a.downtimeCostEurPerHour AS DowntimeCostEurPerHour
ORDER BY DowntimeCostEurPerHour DESC;

// Query 3: Aggregate total hourly downtime exposure across the impacted infrastructure branch
MATCH (a:PhysicalInfrastructureAsset)
WHERE a:CriticalAlertAsset OR a:CascadeAtRiskAsset
RETURN count(a) AS ImpactedAssetsCount,
       sum(a.downtimeCostEurPerHour) AS TotalHourlyDowntimeExposureEUR;
