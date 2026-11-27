 <div align="center">

<img src="assets/mainframe-banner.svg" alt="COBOL Mainframe Performance Lab" width="100%"/>

### MAINFRAME ENGINEERING · BATCH PROCESSING · DATA MANAGEMENT

![COBOL](https://img.shields.io/badge/COBOL-BATCH_PROCESSING-00E676?style=for-the-badge&labelColor=06150C)
![GnuCOBOL](https://img.shields.io/badge/GnuCOBOL-COMPILER-00E676?style=for-the-badge&labelColor=06150C)
![JCL](https://img.shields.io/badge/JCL-JOB_CONTROL_LANGUAGE-00E676?style=for-the-badge&labelColor=06150C)
![VSAM](https://img.shields.io/badge/VSAM-KSDS-00E676?style=for-the-badge&labelColor=06150C)
![IDCAMS](https://img.shields.io/badge/IDCAMS-DATASET_ADMIN-00E676?style=for-the-badge&labelColor=06150C)

**A practical laboratory for COBOL transaction processing and IBM Mainframe concepts.**

</div>

---

![SYSTEM OVERVIEW](https://img.shields.io/badge/01-SYSTEM_OVERVIEW-00E676?style=for-the-badge&labelColor=06150C)

## Project Overview

The **COBOL Mainframe Performance Lab** is a practical software engineering project focused on COBOL batch processing, transaction validation, sequential file handling, and mainframe-oriented data management concepts.

The application processes transaction records, validates input data, identifies invalid entries, accumulates financial amounts, and generates a structured processing report.

The project also includes JCL batch-job examples and VSAM KSDS dataset administration examples using IDCAMS.

---

![TECHNOLOGY STACK](https://img.shields.io/badge/02-TECHNOLOGY_STACK-00E676?style=for-the-badge&labelColor=06150C)

## Technologies & Mainframe Concepts

| Technology | Technical Application |
|---|---|
| **COBOL** | Business logic and transaction processing |
| **GnuCOBOL** | COBOL compilation and local execution |
| **JCL** | Mainframe batch-job representation |
| **VSAM** | Virtual Storage Access Method concepts |
| **KSDS** | Key-Sequenced Data Set examples |
| **IDCAMS** | Dataset administration examples |
| **Linux / WSL2** | Development and execution environment |
| **Git / GitHub** | Source control and version management |

---

![PROJECT ARCHITECTURE](https://img.shields.io/badge/03-PROJECT_ARCHITECTURE-00E676?style=for-the-badge&labelColor=06150C)

## Project Structure

```text
COBOL-MAINFRAME-PERFORMANCE-LAB/
│
├── assets/
│   └── mainframe-banner.svg
│
├── COBOL/
│   ├── TRANSACTION-PROCESSOR.cbl
│   └── TRANSACTION-PROCESSOR.cbles
│
├── DATA/
│   └── TRANSACTIONS.DAT
│
├── DOCS/
│   ├── ARCHITECTURE.md
│   └── RECORD-LAYOUT.md
│
├── JCL/
│   └── TRANSACTION-BATCH.jcl
│
├── REPORTS/
│   └── TRANSACTION-REPORT.TXT
│
├── TESTS/
│   └── TEST-CASES.md
│
└── VSAM/
    ├── DEFINE-TRANSACTIONS-KSDS.jcl
    └── LIST-TRANSACTIONS-KSDS.jcl
```

---

![BATCH PROCESSING](https://img.shields.io/badge/04-BATCH_PROCESSING_RESULTS-00E676?style=for-the-badge&labelColor=06150C)

## Transaction Processing Results

The sample transaction dataset contains seven records.

| Processing Metric | Result |
|---|---:|
| Total records | 7 |
| Valid records | 5 |
| Invalid records | 2 |
| Total valid transaction amount | **8,506.15** |

### Processing Execution

```text
==========================================
       MAINFRAME TRANSACTION SYSTEM
==========================================
       COBOL BATCH PROCESSING LAB
------------------------------------------
STARTING BATCH PROCESSING...
------------------------------------------
BATCH PROCESSING COMPLETED.
```

**Generated report:**

`REPORTS/TRANSACTION-REPORT.TXT`

---

![PROCESSING WORKFLOW](https://img.shields.io/badge/05-PROCESSING_WORKFLOW-00E676?style=for-the-badge&labelColor=06150C)

## Transaction Processing Architecture

```text
       TRANSACTION INPUT FILE
                 |
                 v
        SEQUENTIAL FILE READ
                 |
                 v
          RECORD VALIDATION
                 |
          +------+------+
          |             |
          v             v
     VALID RECORD   INVALID RECORD
          |             |
          v             v
   AMOUNT ACCUMULATION  COUNT
          |             |
          +------+------+
                 |
                 v
        PROCESSING SUMMARY
                 |
                 v
          REPORT GENERATION
```

---

![MAINFRAME COMPONENTS](https://img.shields.io/badge/06-MAINFRAME_COMPONENTS-00E676?style=for-the-badge&labelColor=06150C)

## Mainframe Technologies

### COBOL — Common Business-Oriented Language

The core application implements transaction processing, record validation, sequential file handling, and financial amount aggregation.

### JCL — Job Control Language

Includes a representative batch-job definition illustrating mainframe job organization and execution concepts.

### VSAM — Virtual Storage Access Method

Provides KSDS dataset definition and listing examples.

### IDCAMS — Access Method Services

Included in the VSAM-related JCL examples for demonstrating dataset administration concepts.

---

![EXECUTION ENVIRONMENT](https://img.shields.io/badge/07-EXECUTION_ENVIRONMENT-00E676?style=for-the-badge&labelColor=06150C)

## Build & Execution

**Local environment:**

- Linux / WSL2
- GnuCOBOL
- Command-line execution

Run the compiled application:

```bash
./COBOL/TRANSACTION-PROCESSOR
```

Select option `1` to execute batch processing and option `0` to exit.

Inspect the generated report:

```bash
cat REPORTS/TRANSACTION-REPORT.TXT
```

---

![TECHNICAL SCOPE](https://img.shields.io/badge/08-TECHNICAL_SCOPE-00E676?style=for-the-badge&labelColor=06150C)

## Technical Scope & Limitations

This project demonstrates COBOL batch processing in a local GnuCOBOL environment.

**Execution boundaries:**

- The COBOL application was compiled and executed locally using GnuCOBOL on Linux/WSL2.
- JCL and VSAM/KSDS files are illustrative mainframe-oriented artifacts.
- JCL and VSAM examples have not been executed or validated on IBM z/OS.
- No production mainframe deployment or performance benchmark is claimed.

The laboratory is intended for technical demonstration and exploration of traditional mainframe development concepts.

---

![AUTHOR](https://img.shields.io/badge/09-AUTHOR-00E676?style=for-the-badge&labelColor=06150C)

## Author

**Paulo Henrique Santana Motta**

GitHub: [@phsmottanerd](https://github.com/phsmottanerd)

Project: [COBOL Mainframe Performance Lab](https://github.com/phsmottanerd/OBOL-MAINFRAME-PERFORMANCE-LAB)

---

<div align="center">

![SYSTEM STATUS](https://img.shields.io/badge/SYSTEM-OPERATIONAL-00E676?style=for-the-badge&labelColor=06150C)

**COBOL · JCL · VSAM · KSDS · IDCAMS · BATCH PROCESSING**

<sub>Educational and technical demonstration project.</sub>

</div>
