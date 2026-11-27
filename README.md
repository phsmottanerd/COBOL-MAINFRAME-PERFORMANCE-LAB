
 
 
<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="330" viewBox="0 0 1200 330">
  <defs>
    <linearGradient id="bg" x2="1" y2="1">
      <stop stop-color="#020806"></stop>
      <stop offset="1" stop-color="#0b2916"></stop>
    </linearGradient>
    <filter id="glow">
      <feGaussianBlur stdDeviation="3" result="b"></feGaussianBlur>
      <feMerge><feMergeNode in="b"></feMergeNode><feMergeNode in="SourceGraphic"></feMergeNode></feMerge>
    </filter>
  </defs>
  <rect width="1200" height="330" rx="12" fill="url(#bg)"></rect>
  <rect x="2" y="2" width="1196" height="326" rx="11" fill="none" stroke="#00e676" stroke-width="2"></rect>
  <rect x="2" y="2" width="1196" height="38" rx="10" fill="#10351f"></rect>
  <circle cx="25" cy="21" r="6" fill="#00e676"></circle>
  <circle cx="47" cy="21" r="6" fill="#70ef9b"></circle>
  <circle cx="69" cy="21" r="6" fill="#b9ffcf"></circle>
  <g font-family="monospace">
    <text x="95" y="27" fill="#b9ffcf" font-size="14">MAINFRAME TERMINAL // COBOL BATCH ENVIRONMENT</text>
    <text x="65" y="115" fill="#00ff77" font-size="17" filter="url(#glow)">SYSTEM STATUS: ONLINE</text>
    <text x="65" y="176" fill="#00ff77" font-size="43" font-weight="bold" filter="url(#glow)">COBOL MAINFRAME</text>
    <text x="65" y="224" fill="#00ff77" font-size="43" font-weight="bold" filter="url(#glow)">PERFORMANCE LAB</text>
    <text x="68" y="270" fill="#9bffbd" font-size="17">TRANSACTION PROCESSING | BATCH OPERATIONS</text>
    <text x="900" y="160" fill="#00e676" font-size="14">JOB: TRANSACTION</text>
    <text x="900" y="184" fill="#00e676" font-size="14">MODE: BATCH</text>
    <text x="900" y="208" fill="#00e676" font-size="14">STATUS: COMPLETED</text>
    <text x="92" y="303" fill="#70ef9b" font-size="14">READY FOR EXECUTION_</text>
  </g>
  <rect x="68" y="288" width="11" height="19" fill="#00e676"></rect>
</svg>

 <img width="1200" height="330" alt="download" src="https://github.com/user-attachments/assets/a97ce5a0-db44-46fc-a34f-6d1e096858f5" />

 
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
