<div align="center">

# ⚡ Neuro-Symbolic IoT Digital Twin for AI Compute & Power Infrastructure

**Real-Time Deductive Fault Detection, Multi-Hop Cascading Risk Propagation & Financial Downtime Quantification (`€/h`)**

[![OWL 2 DL](https://img.shields.io/badge/Ontology-OWL%202%20DL-6A0DAD?style=for-the-badge&logo=semanticweb&logoColor=white)](https://www.w3.org/TR/owl2-overview/)
[![SWRL](https://img.shields.io/badge/Reasoning-SWRL%20%2B%20Pellet-D9534F?style=for-the-badge&logo=apache&logoColor=white)](https://www.w3.org/Submission/SWRL/)
[![W3C SHACL](https://img.shields.io/badge/Data%20Guardrails-W3C%20SHACL-008080?style=for-the-badge&logo=w3c&logoColor=white)](https://www.w3.org/TR/shacl/)
[![ETSI SAREF4ENER](https://img.shields.io/badge/Standard-ETSI%20SAREF4ENER-0052CC?style=for-the-badge)](https://saref.etsi.org/saref4ener/)
[![Brick Schema](https://img.shields.io/badge/Spatial%20%26%20HVAC-Brick%20Schema-2E8B57?style=for-the-badge)](https://brickschema.org/)
[![SOSA / QUDT](https://img.shields.io/badge/Telemetry-W3C%20SOSA%20%2B%20QUDT-FF8C00?style=for-the-badge)](https://www.w3.org/TR/vocab-ssn/)
[![Neo4j AuraDB](https://img.shields.io/badge/Graph%20DB-Neo4j%20AuraDB%20%26%20Bloom-018BFF?style=for-the-badge&logo=neo4j&logoColor=white)](https://neo4j.com/cloud/platform/aura-graph-database/)

</div>

---

## 🎯 Executive Overview

Modern hyperscale AI training clusters (such as **NVIDIA GB200 NVL72** liquid-cooled racks) depend on tightly coupled high-voltage power distribution and direct-to-chip liquid cooling loops. When an upstream 400kV transformer or coolant distribution unit (CDU) degrades, traditional threshold-based monitoring alerts on the noisy hardware component—while leaving downstream, uninstrumented compute workloads blind to imminent shutdown.

This project implements an end-to-end **Neuro-Symbolic Digital Twin** (`http://neurozeljko.org/ontologies/iot-digital-twin`) that bridges **W3C Semantic Web reasoning** (Protégé, OWL 2 DL, SWRL, Pellet, W3C SHACL) with **Labeled Property Graph analytics** (Neo4j AuraDB & Neo4j Bloom) to:

1. **Enforce Closed-World Ingestion Guardrails:** Reject incomplete IoT sensor registrations missing mandatory **QUDT** measurement units or **Brick** spatial locations via **W3C SHACL** before telemetry enters the knowledge graph.
2. **Infer Primary & Multi-Hop Cascading Failures:** Combine **SWRL** quantitative threshold rules with **OWL 2 DL transitive property reasoning** (`owl:TransitiveProperty`) to propagate failure risk across 4 infrastructure tiers.
3. **Quantify Financial Exposure in Real Time (`€/h`):** Automatically surface hidden downtime exposure across downstream compute workloads—identifying **€309,000/h** in cascading operational risk while isolating healthy redundant power branches with zero false positives.

---

## 🏗️ End-to-End Neuro-Symbolic Architecture

```mermaid
flowchart LR
    subgraph L1["1. IoT Telemetry & WoT Layer"]
        S["📡 SOSA / WoT Sensors<br/>(Temp °C & Load MW)"]
    end

    subgraph L2["2. Closed-World Guardrail"]
        SHACL["🛡️ W3C SHACL Validator<br/>(sensor-guardrails.ttl)"]
    end

    subgraph L3["3. Symbolic Reasoning Engine (Protégé + Pellet)"]
        OWL["🧠 OWL 2 DL Ontology<br/>SAREF4ENER • Brick • QUDT • OntoClean"]
        SWRL["⚙️ SWRL Rules<br/>Thermal & Power Thresholds"]
        TRANS["🔗 Transitive Closure<br/>twin:feedsInfrastructure"]
    end

    subgraph L4["4. Cloud Graph & Executive Analytics"]
        NEO["🗄️ Neo4j AuraDB Free<br/>Property Graph Projection"]
        BLOOM["🕸️ Neo4j Bloom<br/>Visual Cascade & €/h Risk"]
    end

    S -->|"Raw Telemetry"| SHACL
    SHACL -->|"❌ sh:Violation (Blocked)"| ERR["🚫 Rejected Registration"]
    SHACL -->|"✅ sh:conforms true"| OWL
    OWL --> SWRL
    SWRL --> TRANS
    TRANS -->|"Materialized Inferences"| NEO
    NEO --> BLOOM

    style L1 fill:#1e293b,stroke:#38bdf8,stroke-width:2px,color:#f8fafc
    style L2 fill:#134e4a,stroke:#2dd4bf,stroke-width:2px,color:#f8fafc
    style L3 fill:#3b0764,stroke:#c084fc,stroke-width:2px,color:#f8fafc
    style L4 fill:#172554,stroke:#60a5fa,stroke-width:2px,color:#f8fafc
    style ERR fill:#7f1d1d,stroke:#f87171,stroke-width:2px,color:#fef2f2
```

---

## 🧩 Standards-Aligned Ontology Design

Rather than inventing brittle proprietary schemas, the knowledge graph harmonizes five industry-standard vocabularies under strict **OntoClean** ontological discipline:

| Standard / Framework | Namespace Prefix | Role in Digital Twin | Key Classes & Properties |
| :--- | :--- | :--- | :--- |
| **ETSI SAREF4ENER** | `s4ener:` / `twin:` | Electrical grid & power distribution topology | `PowerTransformer`, `SwitchgearBus`, `ModularUPS`, `suppliesPowerTo` |
| **Brick Schema** | `brick:` / `twin:` | Spatial containment & liquid cooling loops | `Location`, `hasLocation`, `CoolingChiller`, `CoolantDistributionUnit`, `coolsAsset` |
| **W3C SOSA / SSN & WoT** | `sosa:` | Sensor registry & time-series observations | `Sensor`, `wotThingId`, `Observation`, `madeBySensor`, `hasFeatureOfInterest`, `resultTime` |
| **QUDT** | `qudt:` / `unit:` | Dimensional metrology & unit enforcement | `Unit`, `unit:DEG_C`, `unit:MegaW`, `qudt:unit`, `observedNumericValue` |
| **OntoClean Meta-Model** | `twin:` | Separation of rigid assets vs. anti-rigid roles | `PhysicalInfrastructureAsset` (`+R`) vs. `OperationalGridRole` (`~R`) via `playsOperationalRole` |

> [!IMPORTANT]
> **OntoClean Rigidity Separation:** Physical assets (`PowerTransformer`, `AIGPURack`) are modeled as **rigid** entities (`+R`), whereas operational functions (`PrimaryPowerFeederRole`, `LiquidCoolingProviderRole`, `CriticalComputeConsumerRole`) are decoupled as **anti-rigid** roles (`~R`). This prevents class-hierarchy pollution when backup transformers or racks switch operational modes during failover.

---

## ⚙️ Deductive Reasoning & Validation Logic

### 1. OWL 2 DL Transitive Dependency Super-Property
To enable multi-hop impact analysis across heterogeneous domains (electricity $\rightarrow$ liquid cooling $\rightarrow$ AI compute), `twin:feedsInfrastructure` is declared as an `owl:TransitiveProperty` subsuming three domain-specific relations:

$$\text{suppliesPowerTo} \sqsubseteq \text{feedsInfrastructure}, \quad \text{coolsAsset} \sqsubseteq \text{feedsInfrastructure}, \quad \text{hostsWorkload} \sqsubseteq \text{feedsInfrastructure}$$

### 2. SWRL Quantitative Anomaly & Cascade Rules (`Pellet Reasoner`)

```swrl
# Rule 1: Detect Thermal Runaway (°C > plannedMaxTempC)
twin:PhysicalInfrastructureAsset(?a) ^ sosa:hasFeatureOfInterest(?obs, ?a) ^
qudt:unit(?obs, unit:DEG_C) ^ twin:observedNumericValue(?obs, ?val) ^
twin:plannedMaxTempC(?a, ?max) ^ swrlb:greaterThan(?val, ?max)
-> twin:OverheatedCriticalAsset(?a)

# Rule 2: Detect Electrical Overload (MW > plannedMaxLoadMW)
twin:PhysicalInfrastructureAsset(?a) ^ sosa:hasFeatureOfInterest(?obs, ?a) ^
qudt:unit(?obs, unit:MegaW) ^ twin:observedNumericValue(?obs, ?val) ^
twin:plannedMaxLoadMW(?a, ?max) ^ swrlb:greaterThan(?val, ?max)
-> twin:PowerOverloadedAsset(?a)

# Rule 3: Propagate Multi-Hop Cascading Risk Across Transitive Infrastructure Links
twin:CriticalAlertAsset(?root) ^ twin:feedsInfrastructure(?root, ?downstream)
-> twin:CascadeAtRiskAsset(?downstream)
```

*(Where `CriticalAlertAsset ≡ OverheatedCriticalAsset ⊔ PowerOverloadedAsset`.)*

### 3. W3C SHACL Data Ingestion Guardrail (`shapes/sensor-guardrails.ttl`)

```turtle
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

> [!TIP]
> **Closed-World Guardrail Verification:** Testing an incomplete sensor (`twin:SENSOR_BROKEN_01`) without `qudt:unit` and `brick:hasLocation` triggers **`sh:conforms false`** with **2 `sh:Violation` errors**, preventing corrupted telemetry from entering the reasoning pipeline.

---

## 🕸️ Neo4j Bloom Visual Cascade Topology

The materialized knowledge graph is projected into **Neo4j AuraDB Free** and styled in **Neo4j Bloom** with priority-ordered risk classifications:

* 🔴 **Red (`CriticalAlertAsset`):** Primary root-cause failures (`Main Transformer TX-01` & `Coolant Distribution Unit A1`).
* 🟠 **Orange (`CascadeAtRiskAsset`):** Downstream power, cooling, GPU rack, and compute workload nodes exposed to cascading outage.
* 🟢 **Green (`PhysicalInfrastructureAsset`):** Healthy redundant control branch (`Backup Transformer TX-02` & `NVIDIA GB200 Inference Rack #04`) with zero false alerts.

<div align="center">

![Neo4j Bloom Cascade Graph](docs/bloom-cascade-graph.png)

*Figure 1: End-to-end neuro-symbolic digital twin topology in Neo4j Bloom illustrating primary root-cause anomalies (`CriticalAlertAsset`, red), downstream cascading dependencies (`CascadeAtRiskAsset`, orange), and the isolated healthy control branch (`PhysicalInfrastructureAsset`, green).*

</div>

---

## 💰 Diagnostic Scenario & Financial Downtime Exposure (`€/h`)

The reference topology benchmarks two isolated power/cooling branches under simultaneous stress:

```mermaid
graph TD
    subgraph BA["🔥 BRANCH A: Primary Fault & Cascading Outage (€309,000/h Exposure)"]
        TX1["🔴 Main Transformer TX-01<br/>98.4°C (>85°C) | 118.5MW (>110MW)<br/>€35,000/h"]
        SWG["🟠 33kV Switchgear Bus A<br/>€12,000/h"]
        UPS["🟠 Modular Megawatt UPS Bank A<br/>€18,000/h"]
        CHIL["🟠 Liquid Cooling Chiller Plant 1<br/>€22,000/h"]
        CDU["🔴 Coolant Distribution Unit A1<br/>46.2°C (>38°C) + Cascade<br/>€15,000/h"]
        R1["🟠 NVIDIA GB200 Rack #01<br/>€28,000/h"]
        R2["🟠 NVIDIA GB200 Rack #02<br/>€28,000/h"]
        R3["🟠 NVIDIA GB200 Rack #03<br/>€24,000/h"]
        CLUST["🟠 Foundation Model Training Cluster<br/>(Uninstrumented Blind Spot)<br/>€85,000/h"]
        PROD["🟠 Automated Cryo-Grid Production Line<br/>€42,000/h"]

        TX1 -->|SUPPLIES_POWER_TO| SWG
        SWG -->|SUPPLIES_POWER_TO| UPS
        SWG -->|SUPPLIES_POWER_TO| CHIL
        UPS -->|SUPPLIES_POWER_TO| R1 & R2 & R3
        CHIL -->|COOLS_ASSET| CDU
        CDU -->|COOLS_ASSET| R1 & R2 & R3
        R1 & R2 -->|HOSTS_WORKLOAD| CLUST
        R3 -->|HOSTS_WORKLOAD| PROD
    end

    subgraph BB["✅ BRANCH B: Healthy Control Branch (€0/h Exposure)"]
        TX2["🟢 Backup Transformer TX-02<br/>68.2°C (Nominal) | 74.0MW (Nominal)<br/>€35,000/h Protected"]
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

### Hourly Financial Exposure Breakdown (Cypher Analytics Output)

| Asset ID | Asset Name | Status | Inferred Risk Classifications | Hourly Exposure (`€/h`) |
| :--- | :--- | :---: | :--- | ---: |
| `ASSET_CLUSTER_TRAIN_01` | Foundation Model Training Cluster | 🟠 | `CascadeAtRiskAsset` | **€85,000** |
| `ASSET_PROD_LINE_01` | Automated Cryo-Grid Production Line | 🟠 | `CascadeAtRiskAsset` | **€42,000** |
| `ASSET_TX_400KV_01` | Main Transformer TX-01 | 🔴 | `CriticalAlertAsset`, `OverheatedCriticalAsset`, `PowerOverloadedAsset` | **€35,000** |
| `ASSET_RACK_B200_01` | NVIDIA GB200 NVL72 Rack #01 | 🟠 | `CascadeAtRiskAsset` | **€28,000** |
| `ASSET_RACK_B200_02` | NVIDIA GB200 NVL72 Rack #02 | 🟠 | `CascadeAtRiskAsset` | **€28,000** |
| `ASSET_RACK_B200_03` | NVIDIA GB200 NVL72 Rack #03 | 🟠 | `CascadeAtRiskAsset` | **€24,000** |
| `ASSET_CHILLER_01` | Liquid Cooling Chiller Plant 1 | 🟠 | `CascadeAtRiskAsset` | **€22,000** |
| `ASSET_UPS_01` | Modular Megawatt UPS Bank A | 🟠 | `CascadeAtRiskAsset` | **€18,000** |
| `ASSET_CDU_01` | Coolant Distribution Unit A1 | 🔴 | `CriticalAlertAsset`, `OverheatedCriticalAsset`, `CascadeAtRiskAsset` | **€15,000** |
| `ASSET_SWG_MV_01` | 33kV Switchgear Bus A | 🟠 | `CascadeAtRiskAsset` | **€12,000** |
| `ASSET_TX_400KV_02` | Backup Transformer TX-02 *(Control)* | 🟢 | *Nominal — No Faults Inferred* | **€0** |
| `ASSET_RACK_B200_04` | NVIDIA GB200 Inference Rack #04 *(Control)* | 🟢 | *Nominal — No Faults Inferred* | **€0** |
| **TOTAL BRANCH A EXPOSURE** | **10 Impacted Assets (2 Primary + 8 Cascade)** | 🔴🟠 | **Real-Time Neuro-Symbolic Risk Assessment** | **€309,000 / h** |

---

## 🗂️ Repository Structure

```text
iot-digital-twin-saref-vkg/
├── README.md                                       # Project architecture, SWRL/SHACL logic & financial analysis
├── ontology/
│   └── iot-twin-kg.ttl                             # OWL 2 DL ontology + SWRL rules + ABox telemetry instances
├── shapes/
│   └── sensor-guardrails.ttl                       # W3C SHACL shapes enforcing QUDT units & Brick locations
├── cypher/
│   ├── 01_load_digital_twin.cypher                 # Neo4j AuraDB property graph instantiation script
│   └── 02_cascade_and_financial_queries.cypher     # Cascade path visualization & €/h downtime aggregation
└── docs/
    └── bloom-cascade-graph.png                     # Neo4j Bloom circular cascade & risk-tier visualization
```

---

## 🚀 Quickstart & Reproduction

### 1. Deductive Reasoning in Protégé (`5.6.9+`)
1. Open `ontology/iot-twin-kg.ttl` in **Protégé**.
2. Select **Reasoner → Pellet** (supports `swrlb:greaterThan` built-ins) and press **`⌘ + R`** (`Ctrl + R`).
3. Inspect `ASSET_TX_400KV_01`, `ASSET_CDU_01`, and `ASSET_CLUSTER_TRAIN_01` under **Entities → Individuals** to verify materialized yellow inferences (`OverheatedCriticalAsset`, `PowerOverloadedAsset`, `CascadeAtRiskAsset`).

### 2. Closed-World Validation with W3C SHACL
1. Open **Window → Tabs → SHACL Editor** in Protégé.
2. Load `shapes/sensor-guardrails.ttl` and click **Validate** to verify `sh:conforms true` across all registered sensors (or test a sensor missing `qudt:unit` / `brick:hasLocation` to observe `sh:Violation` blocking).

### 3. Cloud Graph & Financial Queries in Neo4j AuraDB
1. Open **Neo4j Aura Query** and execute `cypher/01_load_digital_twin.cypher` to instantiate the digital twin graph.
2. Execute `cypher/02_cascade_and_financial_queries.cypher` to render the multi-hop topology and calculate hourly financial downtime exposure (`€309,000/h`).
3. Open **Neo4j Bloom**, order node styling priorities as `CriticalAlertAsset` (Red) $\rightarrow$ `CascadeAtRiskAsset` (Orange) $\rightarrow$ `PhysicalInfrastructureAsset` (Green), and set captions to `assetName`.

---

## 👤 Author

**Željko Popov** — Ontology Engineer, Knowledge Graph Architect & AI Data Systems Specialist  
GitHub: [@neurozeljko](https://github.com/neurozeljko)
