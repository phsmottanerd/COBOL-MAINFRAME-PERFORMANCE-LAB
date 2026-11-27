# COBOL Mainframe Performance Lab

A practical COBOL batch-processing laboratory demonstrating transaction validation, sequential file processing, financial aggregation, and mainframe-oriented artifacts.

## Technologies

- COBOL
- GnuCOBOL
- Linux / WSL2
- JCL
- VSAM / KSDS
- IDCAMS

## Project Structure

- `COBOL/` — COBOL transaction processor source.
- `DATA/` — Sample transaction input records.
- `DOCS/` — Architecture and record layout documentation.
- `JCL/` — Mainframe batch job example.
- `REPORTS/` — Generated processing report.
- `TESTS/` — Test scenarios.
- `VSAM/` — KSDS and IDCAMS examples.

## Processing Results

| Metric | Result |
|---|---:|
| Total records | 7 |
| Valid records | 5 |
| Invalid records | 2 |
| Total valid amount | 8,506.15 |

## Execution Environment

The COBOL application was compiled and executed locally using GnuCOBOL on Linux/WSL2.

The JCL and VSAM/KSDS files are illustrative mainframe artifacts. They have not been executed on IBM z/OS.

## Scope

- Batch transaction processing
- Sequential file reading
- Input validation
- Invalid record identification
- Financial amount accumulation
- Report generation
- JCL batch job example
- VSAM KSDS definition examples

## Author

Paulo Henrique Santana Motta

GitHub: https://github.com/phsmottanerd

## License

Educational and demonstration purposes.
