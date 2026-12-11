// 1. Clear existing graph data prior to loading the digital twin model
MATCH (n) DETACH DELETE n;

// 2. Create Brick spatial locations
CREATE (locSub:Location {id: 'LOC_SUBSTATION_NORTH', name: '400kV North Substation'})
CREATE (locPwr:Location {id: 'LOC_HALL_A_POWER', name: 'Hall A Power Room'})
CREATE (locCool:Location {id: 'LOC_HALL_A_COOLING', name: 'Hall A Liquid Cooling Plant'})
CREATE (locComp:Location {id: 'LOC_HALL_A_COMPUTE', name: 'Hall A AI Compute Floor'})
CREATE (locFact:Location {id: 'LOC_FACTORY_WING_1', name: 'Cryo-Grid Factory Wing 1'})

// 3. Create OntoClean non-rigid operational grid roles
CREATE (roleFeed:OperationalGridRole:PrimaryPowerFeederRole {id: 'ROLE_GRID_FEEDER', name: 'Primary Grid Feeder'})
CREATE (roleCool:OperationalGridRole:LiquidCoolingProviderRole {id: 'ROLE_LIQUID_COOLER', name: 'Liquid Cooling Provider'})
CREATE (roleAI:OperationalGridRole:CriticalComputeConsumerRole {id: 'ROLE_AI_CONSUMER', name: 'Critical AI Compute Consumer'})

// 4. Create QUDT units of measure
CREATE (uDegC:Unit {id: 'DEG_C', symbol: '°C'})
CREATE (uMW:Unit {id: 'MegaW', symbol: 'MW'})

// 5. Create physical infrastructure assets (Branch A: primary fault + cascade; Branch B: healthy control)
CREATE (tx01:PhysicalInfrastructureAsset:PowerTransformer:CriticalAlertAsset:OverheatedCriticalAsset:PowerOverloadedAsset {
  id: 'ASSET_TX_400KV_01', assetName: 'Main Transformer TX-01',
  plannedMaxTempC: 85.0, plannedMaxLoadMW: 110.0, downtimeCostEurPerHour: 35000.0
})
CREATE (swg01:PhysicalInfrastructureAsset:SwitchgearBus:CascadeAtRiskAsset {
  id: 'ASSET_SWG_MV_01', assetName: '33kV Switchgear Bus A', downtimeCostEurPerHour: 12000.0
})
CREATE (ups01:PhysicalInfrastructureAsset:ModularUPS:CascadeAtRiskAsset {
  id: 'ASSET_UPS_01', assetName: 'Modular Megawatt UPS Bank A', downtimeCostEurPerHour: 18000.0
})
CREATE (chil01:PhysicalInfrastructureAsset:CoolingChiller:CascadeAtRiskAsset {
  id: 'ASSET_CHILLER_01', assetName: 'Liquid Cooling Chiller Plant 1', downtimeCostEurPerHour: 22000.0
})
CREATE (cdu01:PhysicalInfrastructureAsset:CoolantDistributionUnit:CriticalAlertAsset:OverheatedCriticalAsset:CascadeAtRiskAsset {
  id: 'ASSET_CDU_01', assetName: 'Coolant Distribution Unit A1',
  plannedMaxTempC: 38.0, downtimeCostEurPerHour: 15000.0
})
CREATE (rack01:PhysicalInfrastructureAsset:AIGPURack:CascadeAtRiskAsset {
  id: 'ASSET_RACK_B200_01', assetName: 'NVIDIA GB200 NVL72 Rack #01', downtimeCostEurPerHour: 28000.0
})
CREATE (rack02:PhysicalInfrastructureAsset:AIGPURack:CascadeAtRiskAsset {
  id: 'ASSET_RACK_B200_02', assetName: 'NVIDIA GB200 NVL72 Rack #02', downtimeCostEurPerHour: 28000.0
})
CREATE (rack03:PhysicalInfrastructureAsset:AIGPURack:CascadeAtRiskAsset {
  id: 'ASSET_RACK_B200_03', assetName: 'NVIDIA GB200 NVL72 Rack #03', downtimeCostEurPerHour: 24000.0
})
CREATE (clust01:PhysicalInfrastructureAsset:ComputeWorkloadCluster:CascadeAtRiskAsset {
  id: 'ASSET_CLUSTER_TRAIN_01', assetName: 'Foundation Model Training Cluster', downtimeCostEurPerHour: 85000.0
})
CREATE (prod01:PhysicalInfrastructureAsset:AutomatedProductionLine:CascadeAtRiskAsset {
  id: 'ASSET_PROD_LINE_01', assetName: 'Automated Cryo-Grid Production Line', downtimeCostEurPerHour: 42000.0
})
CREATE (tx02:PhysicalInfrastructureAsset:PowerTransformer {
  id: 'ASSET_TX_400KV_02', assetName: 'Backup Transformer TX-02',
  plannedMaxTempC: 85.0, plannedMaxLoadMW: 110.0, downtimeCostEurPerHour: 35000.0
})
CREATE (rack04:PhysicalInfrastructureAsset:AIGPURack {
  id: 'ASSET_RACK_B200_04', assetName: 'NVIDIA GB200 Inference Rack #04', downtimeCostEurPerHour: 19000.0
})

// 6. Connect power distribution, liquid cooling, and workload hosting dependencies
CREATE (tx01)-[:SUPPLIES_POWER_TO]->(swg01)
CREATE (swg01)-[:SUPPLIES_POWER_TO]->(ups01)
CREATE (swg01)-[:SUPPLIES_POWER_TO]->(chil01)
CREATE (ups01)-[:SUPPLIES_POWER_TO]->(rack01)
CREATE (ups01)-[:SUPPLIES_POWER_TO]->(rack02)
CREATE (ups01)-[:SUPPLIES_POWER_TO]->(rack03)
CREATE (chil01)-[:COOLS_ASSET]->(cdu01)
CREATE (cdu01)-[:COOLS_ASSET]->(rack01)
CREATE (cdu01)-[:COOLS_ASSET]->(rack02)
CREATE (cdu01)-[:COOLS_ASSET]->(rack03)
CREATE (rack01)-[:HOSTS_WORKLOAD]->(clust01)
CREATE (rack02)-[:HOSTS_WORKLOAD]->(clust01)
CREATE (rack03)-[:HOSTS_WORKLOAD]->(prod01)
CREATE (tx02)-[:SUPPLIES_POWER_TO]->(rack04)

// 7. Bind assets to spatial locations and operational roles
CREATE (tx01)-[:HAS_LOCATION]->(locSub), (tx01)-[:PLAYS_OPERATIONAL_ROLE]->(roleFeed)
CREATE (tx02)-[:HAS_LOCATION]->(locSub), (tx02)-[:PLAYS_OPERATIONAL_ROLE]->(roleFeed)
CREATE (swg01)-[:HAS_LOCATION]->(locPwr), (ups01)-[:HAS_LOCATION]->(locPwr)
CREATE (chil01)-[:HAS_LOCATION]->(locCool), (chil01)-[:PLAYS_OPERATIONAL_ROLE]->(roleCool)
CREATE (cdu01)-[:HAS_LOCATION]->(locCool), (cdu01)-[:PLAYS_OPERATIONAL_ROLE]->(roleCool)
CREATE (rack01)-[:HAS_LOCATION]->(locComp), (rack01)-[:PLAYS_OPERATIONAL_ROLE]->(roleAI)
CREATE (rack02)-[:HAS_LOCATION]->(locComp), (rack02)-[:PLAYS_OPERATIONAL_ROLE]->(roleAI)
CREATE (rack03)-[:HAS_LOCATION]->(locComp), (rack03)-[:PLAYS_OPERATIONAL_ROLE]->(roleAI)
CREATE (rack04)-[:HAS_LOCATION]->(locComp)
CREATE (clust01)-[:HAS_LOCATION]->(locComp)
CREATE (prod01)-[:HAS_LOCATION]->(locFact)

// 8. Create SOSA/WoT sensors and telemetry observations
CREATE (sTempTx01:Sensor {id: 'SENSOR_TEMP_TX01', wotThingId: 'urn:dev:wot:nordic-gw:sensor-temp-tx01'})-[:UNIT]->(uDegC)
CREATE (sPwrTx01:Sensor {id: 'SENSOR_PWR_TX01', wotThingId: 'urn:dev:wot:nordic-gw:sensor-pwr-tx01'})-[:UNIT]->(uMW)
CREATE (sTempCdu01:Sensor {id: 'SENSOR_TEMP_CDU01', wotThingId: 'urn:dev:wot:nordic-gw:sensor-temp-cdu01'})-[:UNIT]->(uDegC)
CREATE (sTempTx02:Sensor {id: 'SENSOR_TEMP_TX02', wotThingId: 'urn:dev:wot:nordic-gw:sensor-temp-tx02'})-[:UNIT]->(uDegC)
CREATE (sPwrTx02:Sensor {id: 'SENSOR_PWR_TX02', wotThingId: 'urn:dev:wot:nordic-gw:sensor-pwr-tx02'})-[:UNIT]->(uMW)

CREATE (obs1:Observation {id: 'OBS_TX01_TEMP_001', observedNumericValue: 98.4, resultTime: datetime('2026-12-10T14:55:00Z')})
CREATE (obs1)-[:MADE_BY_SENSOR]->(sTempTx01), (obs1)-[:HAS_FEATURE_OF_INTEREST]->(tx01), (obs1)-[:UNIT]->(uDegC)

CREATE (obs2:Observation {id: 'OBS_TX01_PWR_001', observedNumericValue: 118.5, resultTime: datetime('2026-12-10T14:55:00Z')})
CREATE (obs2)-[:MADE_BY_SENSOR]->(sPwrTx01), (obs2)-[:HAS_FEATURE_OF_INTEREST]->(tx01), (obs2)-[:UNIT]->(uMW)

CREATE (obs3:Observation {id: 'OBS_CDU01_TEMP_001', observedNumericValue: 46.2, resultTime: datetime('2026-12-10T14:55:05Z')})
CREATE (obs3)-[:MADE_BY_SENSOR]->(sTempCdu01), (obs3)-[:HAS_FEATURE_OF_INTEREST]->(cdu01), (obs3)-[:UNIT]->(uDegC)

CREATE (obs4:Observation {id: 'OBS_TX02_TEMP_001', observedNumericValue: 68.2, resultTime: datetime('2026-12-10T14:55:00Z')})
CREATE (obs4)-[:MADE_BY_SENSOR]->(sTempTx02), (obs4)-[:HAS_FEATURE_OF_INTEREST]->(tx02), (obs4)-[:UNIT]->(uDegC)

CREATE (obs5:Observation {id: 'OBS_TX02_PWR_001', observedNumericValue: 74.0, resultTime: datetime('2026-12-10T14:55:00Z')})
CREATE (obs5)-[:MADE_BY_SENSOR]->(sPwrTx02), (obs5)-[:HAS_FEATURE_OF_INTEREST]->(tx02), (obs5)-[:UNIT]->(uMW);
