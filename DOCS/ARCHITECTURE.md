# Architecture

## Current implementation

The application is a COBOL batch-processing demonstration.

1. Reads transaction records from DATA/TRANSACTIONS.DAT.
2. Validates transaction type, identifier and amount.
3. Counts processed, valid and invalid records.
4. Accumulates the amount of valid transactions.
5. Generates REPORTS/TRANSACTION-REPORT.TXT.

The current implementation uses GnuCOBOL and LINE SEQUENTIAL files.

## Mainframe concepts

- COBOL: business logic and record processing.
- JCL: job execution and dataset allocation on z/OS.
- VSAM KSDS: indexed record storage using a key.
- IDCAMS: VSAM dataset definition and catalog administration.

## Important implementation boundary

The current COBOL source uses local filesystem paths.
The JCL files are illustrative z/OS templates.

A z/OS deployment requires adapting the COBOL SELECT/ASSIGN
clauses to use the TRANIN and TRANOUT DD names, compiling
and linking the program on z/OS, and allocating the datasets.

The VSAM KSDS definition is a separate architectural example.
The current COBOL program does not directly read or write VSAM.
