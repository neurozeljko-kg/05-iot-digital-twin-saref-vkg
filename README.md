<div align="center">

# ⚡ Neuro-Symbolic IoT Digital Twin for AI Compute & Power Infrastructure

**Hybrid OWL 2 DL, SWRL, W3C SHACL & Neo4j AuraDB / Bloom Knowledge Graph for Multi-Hop Cascade Detection & Financial Downtime Quantification (`€/h`)**

[![OWL 2 DL](https://img.shields.io/badge/Ontology-OWL%202%20DL-6A0DAD?style=for-the-badge&logo=semanticweb&logoColor=white)](https://www.w3.org/TR/owl2-overview/)
[![SWRL + Pellet](https://img.shields.io/badge/Deductive%20Reasoner-SWRL%20%2B%20Pellet-D9534F?style=for-the-badge&logo=apache&logoColor=white)](https://www.w3.org/Submission/SWRL/)
[![W3C SHACL](https://img.shields.io/badge/Closed--World%20Guardrails-W3C%20SHACL-008080?style=for-the-badge&logo=w3c&logoColor=white)](https://www.w3.org/TR/shacl/)
[![ETSI SAREF4ENER](https://img.shields.io/badge/Energy%20Standard-ETSI%20SAREF4ENER-0052CC?style=for-the-badge)](https://saref.etsi.org/saref4ener/)
[![Brick Schema](https://img.shields.io/badge/Spatial%20%26%20Cooling-Brick%20Schema-2E8B57?style=for-the-badge)](https://brickschema.org/)
[![W3C SOSA & QUDT](https://img.shields.io/badge/Telemetry%20%26%20Units-SOSA%20%2B%20QUDT-FF8C00?style=for-the-badge)](https://www.w3.org/TR/vocab-ssn/)
[![Neo4j AuraDB](https://img.shields.io/badge/Cloud%20Graph-Neo4j%20AuraDB-018BFF?style=for-the-badge&logo=neo4j&logoColor=white)](https://neo4j.com/product/auradb/)
[![Neo4j Bloom](https://img.shields.io/badge/Visual%20Analytics-Neo4j%20Bloom-008CC1?style=for-the-badge&logo=neo4j&logoColor=white)](https://neo4j.com/product/bloom/)

</div>

---

## 1. Executive Summary & Problem Statement

Modern hyperscale AI training clusters (such as **NVIDIA GB200 NVL72** liquid-cooled racks) operate on tightly coupled high-voltage electrical grids and direct-to-chip liquid cooling loops. Conventional SCADA and threshold-based telemetry platforms evaluate sensors in isolation: when an upstream **400kV power transformer** or **Coolant Distribution Unit (CDU)** suffers thermal runaway or overload, an alert triggers only on the instrumented hardware component—leaving downstream, uninstrumented AI training clusters and automated production lines blind to imminent cascading shutdown.

This project implements a full-stack **Neuro-Symbolic Digital Twin** (`http://neurozeljko.org/ontologies/iot-digital-twin`) that unifies **W3C Semantic Web formal reasoning** (Protégé 5.6+, OWL 2 DL, SWRL, Pellet reasoner, W3C SHACL) with **Cloud Labeled Property Graph (LPG) analytics** (**Neo4j AuraDB Free** & **Neo4j Bloom**) to deliver:

* **Closed-World Data Ingestion Guardrails (`W3C SHACL`):** Blocks malformed or incomplete IoT sensor registrations missing mandatory **QUDT** units of measure (`qudt:unit`) or **Brick** spatial containment (`brick:hasLocation`) before telemetry enters the knowledge graph.
* **Multi-Hop Transitive & Deductive Fault Propagation (`OWL 2 DL + SWRL`):** Combines quantitative threshold rules (`swrlb:greaterThan`) with an `owl:TransitiveProperty` dependency chain (`twin:feedsInfrastructure`) to propagate failures across 4 infrastructure tiers (Substation $\rightarrow$ Power/Cooling Plant $\rightarrow$ Liquid-Cooled GPU Racks $\rightarrow$ Uninstrumented AI Compute Workloads).
* **Real-Time Financial Downtime Exposure (`€/h`):** Quantifies exact hourly operational risk in **Neo4j AuraDB**, uncovering **€309,000/h** in cascading downtime exposure across 10 impacted assets in **Branch A** while preserving zero false positives across the healthy redundant **Branch B** control group.

---

## 2. End-to-End Neuro-Symbolic Architecture

```mermaid
flowchart LR
    subgraph L1["1. IoT & Web of Things (WoT) Telemetry"]
        S["📡 SOSA / WoT Sensors<br/>(Temp °C & Power MW)"]
        OBS["📊 SOSA Observations<br/>(Time-Stamped Readings)"]
        S --> OBS
    end

    subgraph L2["2. Closed-World Data Guardrail"]
        SHACL["🛡️ W3C SHACL Engine<br/>(shapes/sensor-guardrails.ttl)"]
    end

    subgraph L3["3. Symbolic Reasoning Core (Protégé + Pellet)"]
        TBOX["🏛️ OWL 2 DL TBox & RBox<br/>SAREF4ENER • Brick • QUDT • OntoClean"]
        SWRL["⚙️ SWRL Rules<br/>Thermal (°C) & Load (MW) Breaches"]
        TRANS["🔗 Transitive Closure<br/>twin:feedsInfrastructure"]
        TBOX --> SWRL --> TRANS
    end

    subgraph L4["4. Cloud Property Graph (Neo4j AuraDB + Bloom)"]
        AURA["☁️ Neo4j AuraDB Free<br/>Labeled Property Graph (LPG)"]
        BLOOM["🕸️ Neo4j Bloom<br/>Priority Risk Styling & €/h Analytics"]
        AURA --> BLOOM
    end

    OBS -->|"Incoming RDF / Turtle"| SHACL
    SHACL -->|"❌ sh:Violation (Missing Unit/Location)"| REJ["🚫 Registration Rejected"]
    SHACL -->|"✅ sh:conforms true"| TBOX
    TRANS -->|"Materialized Alert & Cascade Classes"| AURA

    style L1 fill:#0f172a,stroke:#38bdf8,stroke-width:2px,color:#f8fafc
    style L2 fill:#134e4a,stroke:#2dd4bf,stroke-width:2px,color:#f8fafc
    style L3 fill:#3b0764,stroke:#c084fc,stroke-width:2px,color:#f8fafc
    style L4 fill:#172554,stroke:#60a5fa,stroke-width:2px,color:#f8fafc
    style REJ fill:#7f1d1d,stroke:#f87171,stroke-width:2px,color:#fef2f2
```

---

## 3. Complete Ontology Schema Specification (TBox & RBox)

The ontology (`prefix twin: <http://neurozeljko.org/ontologies/iot-digital-twin#>`) aligns five international standards under **OntoClean** ontological metaproperties—strictly separating **rigid physical infrastructure entities (`+R`)** from **anti-rigid operational roles (`~R`)**.

### 3.1 Ontological Class & Property Blueprint

```mermaid
classDiagram
    class PhysicalInfrastructureAsset {
        <<Rigid +R>>
        +xsd:string assetName
        +xsd:double downtimeCostEurPerHour
        +xsd:double plannedMaxTempC
        +xsd:double plannedMaxLoadMW
    }
    class OperationalGridRole {
        <<Anti-Rigid ~R>>
        +xsd:string name
    }
    class Location {
        <<brick:Location>>
        +xsd:string name
    }
    class Sensor {
        <<sosa:Sensor>>
        +xsd:string wotThingId
    }
    class Observation {
        <<sosa:Observation>>
        +xsd:double observedNumericValue
        +xsd:dateTime resultTime
    }
    class Unit {
        <<qudt:Unit>>
        +xsd:string symbol
    }

    class PowerTransformer
    class SwitchgearBus
    class ModularUPS
    class CoolingChiller
    class CoolantDistributionUnit
    class AIGPURack
    class ComputeWorkloadCluster
    class AutomatedProductionLine

    class CriticalAlertAsset {
        <<Inferred Union>>
    }
    class OverheatedCriticalAsset {
        <<SWRL Inferred>>
    }
    class PowerOverloadedAsset {
        <<SWRL Inferred>>
    }
    class CascadeAtRiskAsset {
        <<SWRL Inferred>>
    }

    PhysicalInfrastructureAsset <|-- PowerTransformer
    PhysicalInfrastructureAsset <|-- SwitchgearBus
    PhysicalInfrastructureAsset <|-- ModularUPS
    PhysicalInfrastructureAsset <|-- CoolingChiller
    PhysicalInfrastructureAsset <|-- CoolantDistributionUnit
    PhysicalInfrastructureAsset <|-- AIGPURack
    PhysicalInfrastructureAsset <|-- ComputeWorkloadCluster
    PhysicalInfrastructureAsset <|-- AutomatedProductionLine

    PhysicalInfrastructureAsset <|-- CriticalAlertAsset
    CriticalAlertAsset <|-- OverheatedCriticalAsset
    CriticalAlertAsset <|-- PowerOverloadedAsset
    PhysicalInfrastructureAsset <|-- CascadeAtRiskAsset

    PhysicalInfrastructureAsset --> PhysicalInfrastructureAsset : feedsInfrastructure (Transitive)
    PhysicalInfrastructureAsset --> Location : brick:hasLocation
    PhysicalInfrastructureAsset --> OperationalGridRole : playsOperationalRole
    Observation --> Sensor : sosa:madeBySensor
    Observation --> PhysicalInfrastructureAsset : sosa:hasFeatureOfInterest
    Observation --> Unit : qudt:unit
    Sensor --> Unit : qudt:unit
```

### 3.2 Complete Class Hierarchy Reference (`17 Classes`)

| Class IRI | Superclass | Standard Alignment | OntoClean / Inference Status | Architectural Role |
| :--- | :--- | :--- | :--- | :--- |
| `twin:PhysicalInfrastructureAsset` | `owl:Thing` | Core Domain | Rigid (`+R`), Asserted | Root superclass for all physical and logical infrastructure assets |
| `twin:PowerTransformer` | `twin:PhysicalInfrastructureAsset` | `s4ener:Device` | Rigid (`+R`), Asserted | High-voltage 400kV step-down power transformers (`TX-01`, `TX-02`) |
| `twin:SwitchgearBus` | `twin:PhysicalInfrastructureAsset` | `s4ener:Device` | Rigid (`+R`), Asserted | Medium-voltage 33kV electrical distribution busbars |
| `twin:ModularUPS` | `twin:PhysicalInfrastructureAsset` | `s4ener:Device` | Rigid (`+R`), Asserted | Megawatt uninterruptible power supply battery banks |
| `twin:CoolingChiller` | `twin:PhysicalInfrastructureAsset` | `brick:Chiller` | Rigid (`+R`), Asserted | Primary chilled-water plant supplying thermal rejection |
| `twin:CoolantDistributionUnit` | `twin:PhysicalInfrastructureAsset` | `brick:HVAC_Equipment` | Rigid (`+R`), Asserted | Direct-to-chip liquid cooling distribution unit (`CDU`) |
| `twin:AIGPURack` | `twin:PhysicalInfrastructureAsset` | `brick:Equipment` | Rigid (`+R`), Asserted | High-density liquid-cooled NVIDIA GB200 NVL72 GPU server racks |
| `twin:ComputeWorkloadCluster` | `twin:PhysicalInfrastructureAsset` | Core Domain | Rigid (`+R`), Asserted | Distributed AI foundation model training workload cluster |
| `twin:AutomatedProductionLine` | `twin:PhysicalInfrastructureAsset` | `saref:Device` | Rigid (`+R`), Asserted | Industrial cryo-grid manufacturing assembly line |
| `twin:OperationalGridRole` | `owl:Thing` | OntoClean Meta | Anti-Rigid (`~R`), Asserted | Decoupled functional role played by an asset in a given topology |
| `twin:PrimaryPowerFeederRole` | `twin:OperationalGridRole` | OntoClean Meta | Anti-Rigid (`~R`), Asserted | Role denoting upstream bulk electrical grid supply |
| `twin:LiquidCoolingProviderRole` | `twin:OperationalGridRole` | OntoClean Meta | Anti-Rigid (`~R`), Asserted | Role denoting active thermal extraction via liquid coolant |
| `twin:CriticalComputeConsumerRole` | `twin:OperationalGridRole` | OntoClean Meta | Anti-Rigid (`~R`), Asserted | Role denoting mission-critical AI compute power/cooling consumption |
| `brick:Location` | `owl:Thing` | `Brick Schema` | Rigid (`+R`), Asserted | Physical rooms, halls, substations, and factory wings |
| `sosa:Sensor` | `owl:Thing` | `W3C SOSA / WoT` | Rigid (`+R`), Asserted | Hardware/WoT telemetry sensors measuring temperature or power |
| `sosa:Observation` | `owl:Thing` | `W3C SOSA` | Event (`-R`), Asserted | Immutable time-stamped sensor measurement record |
| `qudt:Unit` | `owl:Thing` | `QUDT 2.1` | Rigid (`+R`), Asserted | Standardized physical units of measure (`DEG_C`, `MegaW`) |
| **`twin:CriticalAlertAsset`** | `twin:PhysicalInfrastructureAsset` | Defined Union | **OWL Inferred** (`⊔`) | Equivalent to `OverheatedCriticalAsset ⊔ PowerOverloadedAsset` |
| **`twin:OverheatedCriticalAsset`** | `twin:CriticalAlertAsset` | SWRL Rule 1 | **SWRL Inferred** | Assets whose `DEG_C` telemetry exceeds `plannedMaxTempC` |
| **`twin:PowerOverloadedAsset`** | `twin:CriticalAlertAsset` | SWRL Rule 2 | **SWRL Inferred** | Assets whose `MegaW` telemetry exceeds `plannedMaxLoadMW` |
| **`twin:CascadeAtRiskAsset`** | `twin:PhysicalInfrastructureAsset` | SWRL Rule 3 | **SWRL Inferred** | Downstream assets reachable via `feedsInfrastructure` from any `CriticalAlertAsset` |

### 3.3 Complete Object Properties Reference (`9 Object Properties`)

| Object Property IRI | OWL Characteristics | Domain | Range | Semantic Function |
| :--- | :--- | :--- | :--- | :--- |
| `twin:feedsInfrastructure` | `owl:TransitiveProperty` | `twin:PhysicalInfrastructureAsset` | `twin:PhysicalInfrastructureAsset` | Transitive super-property enabling multi-hop cascade closure |
| `twin:suppliesPowerTo` | `rdfs:subPropertyOf twin:feedsInfrastructure` | `twin:PhysicalInfrastructureAsset` | `twin:PhysicalInfrastructureAsset` | Directed electrical power delivery between grid nodes |
| `twin:coolsAsset` | `rdfs:subPropertyOf twin:feedsInfrastructure` | `twin:PhysicalInfrastructureAsset` | `twin:PhysicalInfrastructureAsset` | Directed liquid-cooling thermal loop dependency |
| `twin:hostsWorkload` | `rdfs:subPropertyOf twin:feedsInfrastructure` | `twin:PhysicalInfrastructureAsset` | `twin:PhysicalInfrastructureAsset` | Dependency between physical GPU racks and hosted workloads |
| `brick:hasLocation` | `owl:ObjectProperty` | `PhysicalInfrastructureAsset` / `Sensor` | `brick:Location` | Spatial placement of assets and sensors inside facility zones |
| `twin:playsOperationalRole` | `owl:ObjectProperty` | `twin:PhysicalInfrastructureAsset` | `twin:OperationalGridRole` | Binds rigid hardware assets to anti-rigid operational roles |
| `sosa:madeBySensor` | `owl:ObjectProperty` | `sosa:Observation` | `sosa:Sensor` | Links each telemetry observation to its originating WoT sensor |
| `sosa:hasFeatureOfInterest` | `owl:ObjectProperty` | `sosa:Observation` | `twin:PhysicalInfrastructureAsset` | Identifies the physical asset being measured by an observation |
| `qudt:unit` | `owl:ObjectProperty` | `sosa:Sensor` / `sosa:Observation` | `qudt:Unit` | Enforces dimensional unit consistency (`DEG_C` or `MegaW`) |

### 3.4 Complete Data Properties Reference (`7 Data Properties`)

| Data Property IRI | XSD Datatype | Domain | Description & Operational Usage |
| :--- | :--- | :--- | :--- |
| `twin:assetName` | `xsd:string` | `twin:PhysicalInfrastructureAsset` | Human-readable display caption rendered in Protégé and Neo4j Bloom |
| `twin:downtimeCostEurPerHour` | `xsd:double` | `twin:PhysicalInfrastructureAsset` | Direct hourly financial loss (`€/h`) incurred if the asset goes offline |
| `twin:plannedMaxTempC` | `xsd:double` | `twin:PhysicalInfrastructureAsset` | Safe maximum operating temperature threshold in degrees Celsius (`°C`) |
| `twin:plannedMaxLoadMW` | `xsd:double` | `twin:PhysicalInfrastructureAsset` | Safe maximum electrical power load threshold in megawatts (`MW`) |
| `twin:observedNumericValue` | `xsd:double` | `sosa:Observation` | Quantitative sensor telemetry reading evaluated against planned limits |
| `sosa:resultTime` | `xsd:dateTime` | `sosa:Observation` | ISO-8601 UTC timestamp recording when the measurement was captured |
| `twin:wotThingId` | `xsd:string` | `sosa:Sensor` | W3C Web of Things (WoT) URN device identifier (`urn:dev:wot:nordic-gw:...`) |

---

## 4. Complete Knowledge Graph Inventory (ABox — All 32 Individuals)

Every individual instantiated in `ontology/iot-twin-kg.ttl` and projected into **Neo4j AuraDB** is documented below.

### 4.1 Physical Infrastructure Assets (`12 Individuals`)

| Individual ID | Asserted Class | `assetName` | Location (`brick:hasLocation`) | Role (`playsOperationalRole`) | Max Temp (`°C`) | Max Load (`MW`) | Downtime Cost (`€/h`) | Downstream Connections |
| :--- | :--- | :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| `ASSET_TX_400KV_01` | `PowerTransformer` | Main Transformer TX-01 | `LOC_SUBSTATION_NORTH` | `ROLE_GRID_FEEDER` | `85.0` | `110.0` | **€35,000** | `suppliesPowerTo` $\rightarrow$ `ASSET_SWG_MV_01` |
| `ASSET_SWG_MV_01` | `SwitchgearBus` | 33kV Switchgear Bus A | `LOC_HALL_A_POWER` | — | — | — | **€12,000** | `suppliesPowerTo` $\rightarrow$ `ASSET_UPS_01`, `ASSET_CHILLER_01` |
| `ASSET_UPS_01` | `ModularUPS` | Modular Megawatt UPS Bank A | `LOC_HALL_A_POWER` | — | — | — | **€18,000** | `suppliesPowerTo` $\rightarrow$ `ASSET_RACK_B200_01..03` |
| `ASSET_CHILLER_01` | `CoolingChiller` | Liquid Cooling Chiller Plant 1 | `LOC_HALL_A_COOLING` | `ROLE_LIQUID_COOLER` | — | — | **€22,000** | `coolsAsset` $\rightarrow$ `ASSET_CDU_01` |
| `ASSET_CDU_01` | `CoolantDistributionUnit` | Coolant Distribution Unit A1 | `LOC_HALL_A_COOLING` | `ROLE_LIQUID_COOLER` | `38.0` | — | **€15,000** | `coolsAsset` $\rightarrow$ `ASSET_RACK_B200_01..03` |
| `ASSET_RACK_B200_01` | `AIGPURack` | NVIDIA GB200 NVL72 Rack #01 | `LOC_HALL_A_COMPUTE` | `ROLE_AI_CONSUMER` | — | — | **€28,000** | `hostsWorkload` $\rightarrow$ `ASSET_CLUSTER_TRAIN_01` |
| `ASSET_RACK_B200_02` | `AIGPURack` | NVIDIA GB200 NVL72 Rack #02 | `LOC_HALL_A_COMPUTE` | `ROLE_AI_CONSUMER` | — | — | **€28,000** | `hostsWorkload` $\rightarrow$ `ASSET_CLUSTER_TRAIN_01` |
| `ASSET_RACK_B200_03` | `AIGPURack` | NVIDIA GB200 NVL72 Rack #03 | `LOC_HALL_A_COMPUTE` | `ROLE_AI_CONSUMER` | — | — | **€24,000** | `hostsWorkload` $\rightarrow$ `ASSET_PROD_LINE_01` |
| `ASSET_CLUSTER_TRAIN_01` | `ComputeWorkloadCluster` | Foundation Model Training Cluster | `LOC_HALL_A_COMPUTE` | — | — | — | **€85,000** | Terminal compute workload (uninstrumented) |
| `ASSET_PROD_LINE_01` | `AutomatedProductionLine` | Automated Cryo-Grid Production Line | `LOC_FACTORY_WING_1` | — | — | — | **€42,000** | Terminal industrial consumer |
| `ASSET_TX_400KV_02` | `PowerTransformer` | Backup Transformer TX-02 | `LOC_SUBSTATION_NORTH` | `ROLE_GRID_FEEDER` | `85.0` | `110.0` | **€35,000** | `suppliesPowerTo` $\rightarrow$ `ASSET_RACK_B200_04` |
| `ASSET_RACK_B200_04` | `AIGPURack` | NVIDIA GB200 Inference Rack #04 | `LOC_HALL_A_COMPUTE` | — | — | — | **€19,000** | Healthy Branch B control rack |

### 4.2 Spatial Locations & Operational Grid Roles (`8 Individuals`)

| Individual ID | Class | `name` / Label | Domain Standard | Hosted Assets |
| :--- | :--- | :--- | :--- | :--- |
| `LOC_SUBSTATION_NORTH` | `brick:Location` | 400kV North Substation | Brick Schema | `ASSET_TX_400KV_01`, `ASSET_TX_400KV_02` |
| `LOC_HALL_A_POWER` | `brick:Location` | Hall A Power Room | Brick Schema | `ASSET_SWG_MV_01`, `ASSET_UPS_01` |
| `LOC_HALL_A_COOLING` | `brick:Location` | Hall A Liquid Cooling Plant | Brick Schema | `ASSET_CHILLER_01`, `ASSET_CDU_01` |
| `LOC_HALL_A_COMPUTE` | `brick:Location` | Hall A AI Compute Floor | Brick Schema | `ASSET_RACK_B200_01..04`, `ASSET_CLUSTER_TRAIN_01` |
| `LOC_FACTORY_WING_1` | `brick:Location` | Cryo-Grid Factory Wing 1 | Brick Schema | `ASSET_PROD_LINE_01` |
| `ROLE_GRID_FEEDER` | `twin:PrimaryPowerFeederRole` | Primary Grid Feeder | OntoClean (`~R`) | `ASSET_TX_400KV_01`, `ASSET_TX_400KV_02` |
| `ROLE_LIQUID_COOLER` | `twin:LiquidCoolingProviderRole` | Liquid Cooling Provider | OntoClean (`~R`) | `ASSET_CHILLER_01`, `ASSET_CDU_01` |
| `ROLE_AI_CONSUMER` | `twin:CriticalComputeConsumerRole` | Critical AI Compute Consumer | OntoClean (`~R`) | `ASSET_RACK_B200_01`, `ASSET_RACK_B200_02`, `ASSET_RACK_B200_03` |

### 4.3 IoT / WoT Sensors, QUDT Units & Telemetry Observations (`12 Individuals`)

| Individual ID | Class | `wotThingId` / `symbol` | Target Feature (`hasFeatureOfInterest`) | Unit (`qudt:unit`) | Observed Value | Threshold Limit | Evaluation Result |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| `DEG_C` | `qudt:Unit` | `°C` | — | — | — | — | QUDT Temperature Unit |
| `MegaW` | `qudt:Unit` | `MW` | — | — | — | — | QUDT Active Power Unit |
| `SENSOR_TEMP_TX01` | `sosa:Sensor` | `urn:dev:wot:nordic-gw:sensor-temp-tx01` | `ASSET_TX_400KV_01` | `DEG_C` | — | — | ✅ SHACL Valid |
| `SENSOR_PWR_TX01` | `sosa:Sensor` | `urn:dev:wot:nordic-gw:sensor-pwr-tx01` | `ASSET_TX_400KV_01` | `MegaW` | — | — | ✅ SHACL Valid |
| `SENSOR_TEMP_CDU01` | `sosa:Sensor` | `urn:dev:wot:nordic-gw:sensor-temp-cdu01` | `ASSET_CDU_01` | `DEG_C` | — | — | ✅ SHACL Valid |
| `SENSOR_TEMP_TX02` | `sosa:Sensor` | `urn:dev:wot:nordic-gw:sensor-temp-tx02` | `ASSET_TX_400KV_02` | `DEG_C` | — | — | ✅ SHACL Valid |
| `SENSOR_PWR_TX02` | `sosa:Sensor` | `urn:dev:wot:nordic-gw:sensor-pwr-tx02` | `ASSET_TX_400KV_02` | `MegaW` | — | — | ✅ SHACL Valid |
| `OBS_TX01_TEMP_001` | `sosa:Observation` | `2026-12-10T14:55:00Z` | `ASSET_TX_400KV_01` | `DEG_C` | **`98.4 °C`** | `85.0 °C` | 🔴 **BREACH (`+13.4 °C`)** |
| `OBS_TX01_PWR_001` | `sosa:Observation` | `2026-12-10T14:55:00Z` | `ASSET_TX_400KV_01` | `MegaW` | **`118.5 MW`** | `110.0 MW` | 🔴 **BREACH (`+8.5 MW`)** |
| `OBS_CDU01_TEMP_001` | `sosa:Observation` | `2026-12-10T14:55:05Z` | `ASSET_CDU_01` | `DEG_C` | **`46.2 °C`** | `38.0 °C` | 🔴 **BREACH (`+8.2 °C`)** |
| `OBS_TX02_TEMP_001` | `sosa:Observation` | `2026-12-10T14:55:00Z` | `ASSET_TX_400KV_02` | `DEG_C` | **`68.2 °C`** | `85.0 °C` | 🟢 **NOMINAL (`-16.8 °C`)** |
| `OBS_TX02_PWR_001` | `sosa:Observation` | `2026-12-10T14:55:00Z` | `ASSET_TX_400KV_02` | `MegaW` | **`74.0 MW`** | `110.0 MW` | 🟢 **NOMINAL (`-36.0 MW`)** |

---

## 5. Deductive Reasoning (SWRL + Pellet) & W3C SHACL Guardrails

### 5.1 SWRL Quantitative Fault & Transitive Cascade Rules

Executed via the **Pellet** OWL 2 DL reasoner (required for `swrlb:greaterThan` built-in evaluation):

```swrl
# SWRL_01_ThermalDeviation: Classify thermal runaway when observed °C > plannedMaxTempC
twin:PhysicalInfrastructureAsset(?a) ^ sosa:hasFeatureOfInterest(?obs, ?a) ^
qudt:unit(?obs, unit:DEG_C) ^ twin:observedNumericValue(?obs, ?val) ^
twin:plannedMaxTempC(?a, ?max) ^ swrlb:greaterThan(?val, ?max)
-> twin:OverheatedCriticalAsset(?a)

# SWRL_02_PowerOverload: Classify electrical overload when observed MW > plannedMaxLoadMW
twin:PhysicalInfrastructureAsset(?a) ^ sosa:hasFeatureOfInterest(?obs, ?a) ^
qudt:unit(?obs, unit:MegaW) ^ twin:observedNumericValue(?obs, ?val) ^
twin:plannedMaxLoadMW(?a, ?max) ^ swrlb:greaterThan(?val, ?max)
-> twin:PowerOverloadedAsset(?a)

# SWRL_03_CascadingRisk: Propagate outage risk across transitive feedsInfrastructure paths
twin:CriticalAlertAsset(?root) ^ twin:feedsInfrastructure(?root, ?downstream)
-> twin:CascadeAtRiskAsset(?downstream)
```

**Materialized Pellet Inference Summary:**
* **`ASSET_TX_400KV_01`** is inferred into **both** `OverheatedCriticalAsset` and `PowerOverloadedAsset` (`CriticalAlertAsset`), plus **9 transitive `feedsInfrastructure` assertions** reaching every asset in Branch A.
* **`ASSET_CDU_01`** is simultaneously inferred as **`OverheatedCriticalAsset`** (local coolant breach `46.2 °C > 38.0 °C`) **and** **`CascadeAtRiskAsset`** (upstream power dependency on `ASSET_TX_400KV_01` $\rightarrow$ `ASSET_SWG_MV_01` $\rightarrow$ `ASSET_CHILLER_01`).
* **`ASSET_CLUSTER_TRAIN_01`** has **zero attached sensors**, yet Pellet infers **`CascadeAtRiskAsset`** across 4 topological hops, surfacing **€85,000/h** in hidden compute downtime risk.

### 5.2 W3C SHACL Ingestion Guardrails (`shapes/sensor-guardrails.ttl`)

```turtle
@prefix sh: [http://www.w3.org/ns/shacl#](http://www.w3.org/ns/shacl#) .
@prefix sosa: [http://www.w3.org/ns/sosa/](http://www.w3.org/ns/sosa/) .
@prefix qudt: [http://qudt.org/schema/qudt/](http://qudt.org/schema/qudt/) .
@prefix brick: [https://brickschema.org/schema/Brick#](https://brickschema.org/schema/Brick#) .
@prefix twin: [http://neurozeljko.org/ontologies/iot-digital-twin#](http://neurozeljko.org/ontologies/iot-digital-twin#) .

twin:SensorRegistrationShape
    a sh:NodeShape ;
    sh:targetClass sosa:Sensor ;
    sh:property [
        sh:path qudt:unit ;
        sh:minCount 1 ;
        sh:class qudt:Unit ;
        sh:severity sh:Violation ;
        sh:message "SHACL BLOCK: IoT Sensor registration rejected — missing mandatory QUDT unit of measure (qudt:unit)." ;
    ] ;
    sh:property [
        sh:path brick:hasLocation ;
        sh:minCount 1 ;
        sh:class brick:Location ;
        sh:severity sh:Violation ;
        sh:message "SHACL BLOCK: IoT Sensor registration rejected — missing mandatory Brick spatial location (brick:hasLocation)." ;
    ] .
```

> [!NOTE]
> **Negative Validation Benchmark:** Injecting a malformed sensor (`twin:SENSOR_BROKEN_01`) lacking `qudt:unit` and `brick:hasLocation` produces **`sh:conforms false`** with **2 `sh:Violation` alerts** in Protégé's SHACL Editor, while all 5 production sensors pass validation cleanly.

---

## 6. Cloud Property Graph & Neo4j Bloom Visual Topology

To operationalize the inferred knowledge graph for executive decision-making, the materialized ontology is projected into **Neo4j AuraDB Free** (Labeled Property Graph) and visualized in **Neo4j Bloom** using priority-ordered risk styling:

1. 🔴 **`CriticalAlertAsset` (Red):** Root-cause primary failures (`Main Transformer TX-01` and `Coolant Distribution Unit A1`).
2. 🟠 **`CascadeAtRiskAsset` (Orange):** Downstream power, cooling, GPU rack, and workload nodes exposed to cascading failure.
3. 🟢 **`PhysicalInfrastructureAsset` (Green):** Healthy redundant control branch (`Backup Transformer TX-02` and `NVIDIA GB200 Inference Rack #04`).

<div align="center">

![Neo4j Bloom Cascade Graph](docs/bloom-cascade-graph.png)

*Figure 1: Circular topology view in Neo4j Bloom showing primary thermal/electrical faults (`CriticalAlertAsset`, red), multi-hop cascading risk propagation (`CascadeAtRiskAsset`, orange), spatial/role context, and the isolated healthy control branch (`PhysicalInfrastructureAsset`, green).*

</div>

---

## 7. Cascade Propagation Tree & Financial Exposure (`€/h`)

### 7.1 Multi-Hop Risk Propagation Topology

```mermaid
graph TD
    subgraph BA["🔥 BRANCH A: Primary Fault & Multi-Hop Cascade (€309,000/h Total Exposure)"]
        TX1["🔴 Main Transformer TX-01<br/>98.4°C (>85°C) & 118.5MW (>110MW)<br/>Primary Dual Fault • €35,000/h"]
        SWG["🟠 33kV Switchgear Bus A<br/>Cascade Risk • €12,000/h"]
        UPS["🟠 Modular Megawatt UPS Bank A<br/>Cascade Risk • €18,000/h"]
        CHIL["🟠 Liquid Cooling Chiller Plant 1<br/>Cascade Risk • €22,000/h"]
        CDU["🔴 Coolant Distribution Unit A1<br/>46.2°C (>38°C) + Cascade Risk • €15,000/h"]
        R1["🟠 NVIDIA GB200 Rack #01<br/>Cascade Risk • €28,000/h"]
        R2["🟠 NVIDIA GB200 Rack #02<br/>Cascade Risk • €28,000/h"]
        R3["🟠 NVIDIA GB200 Rack #03<br/>Cascade Risk • €24,000/h"]
        CLUST["🟠 Foundation Model Training Cluster<br/>Uninstrumented Blind Spot • €85,000/h"]
        PROD["🟠 Automated Cryo-Grid Production Line<br/>Cascade Risk • €42,000/h"]

        TX1 -->|SUPPLIES_POWER_TO| SWG
        SWG -->|SUPPLIES_POWER_TO| UPS
        SWG -->|SUPPLIES_POWER_TO| CHIL
        UPS -->|SUPPLIES_POWER_TO| R1 & R2 & R3
        CHIL -->|COOLS_ASSET| CDU
        CDU -->|COOLS_ASSET| R1 & R2 & R3
        R1 & R2 -->|HOSTS_WORKLOAD| CLUST
        R3 -->|HOSTS_WORKLOAD| PROD
    end

    subgraph BB["✅ BRANCH B: Healthy Redundant Control Branch (€0/h Exposure)"]
        TX2["🟢 Backup Transformer TX-02<br/>68.2°C & 74.0MW (Nominal)<br/>€35,000/h Protected"]
        R4["🟢 NVIDIA GB200 Inference Rack #04<br/>Nominal Operation<br/>€19,000/h Protected"]
        TX2 -->|SUPPLIES_POWER_TO| R4
    end

    style TX1 fill:#dc2626,stroke:#fca5a5,stroke-width:3px,color:#ffffff
    style CDU fill:#dc2626,stroke:#fca5a5,stroke-width:3px,color:#ffffff
    style SWG fill:#ea580c,stroke:#fdba74,stroke-width:2px,color:#ffffff
    style UPS fill:#ea580c,stroke:#fdba74,stroke-width:2px,color:#ffffff
    style CHIL fill:#ea580c,stroke:#fdba74,stroke-width:2px,color:#ffffff
    style R1 fill:#ea580c,stroke:#fdba74,stroke-width:2px,color:#ffffff
    style R2 fill:#ea580c,stroke:#fdba74,stroke-width:2px,color:#ffffff
    style R3 fill:#ea580c,stroke:#fdba74,stroke-width:2px,color:#ffffff
    style CLUST fill:#c2410c,stroke:#fde047,stroke-width:3px,color:#ffffff
    style PROD fill:#ea580c,stroke:#fdba74,stroke-width:2px,color:#ffffff
    style TX2 fill:#16a34a,stroke:#86efac,stroke-width:2px,color:#ffffff
    style R4 fill:#16a34a,stroke:#86efac,stroke-width:2px,color:#ffffff
```

### 7.2 Hourly Financial Downtime Exposure Matrix

| Rank | Asset ID | Asset Name | Tier | Inferred Risk Classifications | Exposure (`€/h`) | Share of Total Risk |
| :---: | :--- | :--- | :---: | :--- | ---: | ---: |
| 1 | `ASSET_CLUSTER_TRAIN_01` | Foundation Model Training Cluster | 🟠 | `CascadeAtRiskAsset` | **€85,000** | `27.51%` |
| 2 | `ASSET_PROD_LINE_01` | Automated Cryo-Grid Production Line | 🟠 | `CascadeAtRiskAsset` | **€42,000** | `13.59%` |
| 3 | `ASSET_TX_400KV_01` | Main Transformer TX-01 | 🔴 | `CriticalAlertAsset`, `OverheatedCriticalAsset`, `PowerOverloadedAsset` | **€35,000** | `11.33%` |
| 4 | `ASSET_RACK_B200_01` | NVIDIA GB200 NVL72 Rack #01 | 🟠 | `CascadeAtRiskAsset` | **€28,000** | `9.06%` |
| 5 | `ASSET_RACK_B200_02` | NVIDIA GB200 NVL72 Rack #02 | 🟠 | `CascadeAtRiskAsset` | **€28,000** | `9.06%` |
| 6 | `ASSET_RACK_B200_03` | NVIDIA GB200 NVL72 Rack #03 | 🟠 | `CascadeAtRiskAsset` | **€24,000** | `7.77%` |
| 7 | `ASSET_CHILLER_01` | Liquid Cooling Chiller Plant 1 | 🟠 | `CascadeAtRiskAsset` | **€22,000** | `7.12%` |
| 8 | `ASSET_UPS_01` | Modular Megawatt UPS Bank A | 🟠 | `CascadeAtRiskAsset` | **€18,000** | `5.83%` |
| 9 | `ASSET_CDU_01` | Coolant Distribution Unit A1 | 🔴 | `CriticalAlertAsset`, `OverheatedCriticalAsset`, `CascadeAtRiskAsset` | **€15,000** | `4.85%` |
| 10 | `ASSET_SWG_MV_01` | 33kV Switchgear Bus A | 🟠 | `CascadeAtRiskAsset` | **€12,000** | `3.88%` |
| — | `ASSET_TX_400KV_02` | Backup Transformer TX-02 *(Control)* | 🟢 | *Nominal — Zero Inferred Faults* | **€0** | `0.00%` |
| — | `ASSET_RACK_B200_04` | NVIDIA GB200 Inference Rack #04 *(Control)* | 🟢 | *Nominal — Zero Inferred Faults* | **€0** | `0.00%` |
| **∑** | **Branch A Total** | **10 Impacted Assets (2 Primary + 8 Cascade)** | 🔴🟠 | **€7,416,000 / 24h Projected Loss** | **€309,000 / h** | **`100.00%`** |

---

## 8. Repository Structure & Reproduction Guide

```text
iot-digital-twin-saref-vkg/
├── README.md                                       # Complete architectural, ontological & financial documentation
├── ontology/
│   └── iot-twin-kg.ttl                             # OWL 2 DL TBox/RBox, SWRL rules & all 32 ABox individuals
├── shapes/
│   └── sensor-guardrails.ttl                       # W3C SHACL shapes enforcing QUDT units & Brick locations
├── cypher/
│   ├── 01_load_digital_twin.cypher                 # Neo4j AuraDB property graph instantiation script
│   └── 02_cascade_and_financial_queries.cypher     # Multi-hop cascade & €/h downtime exposure Cypher queries
└── docs/
    └── bloom-cascade-graph.png                     # Neo4j Bloom circular risk-tier graph visualization
```

### Step-by-Step Execution

1. **Symbolic Reasoning (`Protégé 5.6.9+` + `Pellet`):**
   * Open `ontology/iot-twin-kg.ttl` in Protégé.
   * Navigate to **Reasoner → Pellet** and press **`⌘ + R`** (`Ctrl + R`) to compute transitive `feedsInfrastructure` links and materialize `OverheatedCriticalAsset`, `PowerOverloadedAsset`, and `CascadeAtRiskAsset` inferences.
2. **Closed-World Validation (`SHACL Editor`):**
   * Open **Window → Tabs → SHACL Editor**, load `shapes/sensor-guardrails.ttl`, and click **Validate** to verify `sh:conforms true` across all registered sensors.
3. **Cloud Graph Analytics (`Neo4j AuraDB Free` + `Neo4j Bloom`):**
   * Open **Neo4j Aura Query** and run `cypher/01_load_digital_twin.cypher` to populate the cloud property graph.
   * Run `cypher/02_cascade_and_financial_queries.cypher` to inspect multi-hop cascade paths and aggregate the **€309,000/h** downtime exposure table.
   * Open **Neo4j Bloom**, prioritize node styling as `CriticalAlertAsset` (Red) $\rightarrow$ `CascadeAtRiskAsset` (Orange) $\rightarrow$ `PhysicalInfrastructureAsset` (Green), and set node captions to `assetName`.

---

## 9. Author

**Željko Popov** — Ontology Engineer, Knowledge Graph Architect & AI Data Systems Specialist  
GitHub: [@neurozeljko](https://github.com/neurozeljko)
