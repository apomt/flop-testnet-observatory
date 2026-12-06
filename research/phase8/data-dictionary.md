# Phase 7 data dictionary

| Table or field | Meaning and validation |
| --- | --- |
| `archive_scan` | Fixed scope, trusted anchor and atomic `next_height`. The two scopes overlap in their planned endpoints and the observed slices are disjoint. |
| `block`, `archived_header` | Height, hash, parent, timestamp in UTC Unix milliseconds, execution and resulting state runtime, encoded header, state-root and observed RPC body/event digests. Genesis has no block timestamp. |
| `extrinsic`, `event` | Block-scoped ordinal is the identity. Event phase links to `extrinsic.ordinal` when present. Retain SCALE hex and original order. |
| `economic_fact` | Runtime-aware classification. Fees, transfers, channel open, timeout and settlement have distinct kinds. `amount_raw` is unsigned decimal text in 10⁻¹⁸ native units. Convert to arbitrary-precision integers before summation. |
| `voucher_movement` | Asset movements by height and ordinal, with `ISSUED`, `TRANSFERRED`, `BURNED` or `UNCLASSIFIED` information. State-bound accounting rejects unclassified mutations in the audited scope. |
| `life` (private) | One wallet and timestamps for observed inflow, signer transfer, open, failed open, settlement, timeout, later 10 FLOP transfer, mint and last covered activity. `origin_flags` carries evidence class. Null means no sufficiently observed event for that lane. |
| `fixed_horizons` | `mature` requires enough continuous follow-up. `right_censored` is the portion not yet observable to the horizon. `history_unconfirmed` applies to incomplete history. `settle`, `voucher` and `later_10_amount` count wallets first observed by that horizon. |
| `later_10_amount` | Successful later 10 FLOP transfer signed by the known faucet account with the same recipient. Off-chain intent and eligibility remain unknown. |
| `first_hour_settlement_fraction` | Wallets with unique linked first payment within one hour divided by the mature count. The maturity criterion can change the grant-time mix. |
| `account_postings_net_raw` | Issue credit plus transfer debit/credit and burn debit. Globally compared with issuance minus burn and state supply delta. Account state is sampled independently. |
| `two_dispatch_agent_paid_raw` | Sum of wallet-funded observed network fees for opening and terminal dispatches, including zero when another payer is seen. Excludes service price and original escrow. |
| `source_sha256`, `witness_sha256` | Artifact provenance. SHA pins bytes while state proof verification binds values to the selected header state root. |

The private table omits unobserved economic lanes from the underlying chain. No per-wallet names, IP addresses or off-chain activity are inferred. [Existing research view mappings](reproduce.md)
