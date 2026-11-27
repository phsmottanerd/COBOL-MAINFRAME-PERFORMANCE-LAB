# Test Cases

## Input dataset

DATA/TRANSACTIONS.DAT

The sample contains seven records.

## Expected results

| Metric | Expected |
|--------|----------|
| Total records | 7 |
| Valid records | 5 |
| Invalid records | 2 |
| Total valid amount | 8,506.15 |

## Validation scenarios

1. Valid transaction: type T, numeric identifier and numeric amount.
2. Invalid type: record type different from T.
3. Invalid identifier: non-numeric identifier.
4. Invalid amount: non-numeric amount.
5. Invalid record length: malformed input record.

## Execution evidence

The COBOL batch was compiled with GnuCOBOL under WSL.
The observed report contained 7 total records, 5 valid records,
2 invalid records and a total of 8,506.15.

JCL, VSAM and IDCAMS examples have not been executed on z/OS.
