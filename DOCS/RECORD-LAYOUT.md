# Transaction Record Layout

The sample input contains transaction records with this layout:

| Position | Length | Description |
|----------|--------|-------------|
| 1        | 1      | Record type |
| 2-9      | 8      | Transaction identifier |
| 10-19    | 10     | Amount in cents |

## Validation rules

- Record type must be T.
- Transaction identifier must contain numeric characters.
- Amount must contain 10 numeric characters.
- Invalid records are counted and excluded from the total.

## VSAM KSDS example

The sample KSDS definition uses:

- Key length: 8 bytes.
- Key offset: 1 byte (zero-based).
- Record length: 19 bytes.

The key corresponds to the transaction identifier.
