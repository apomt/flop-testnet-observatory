# Reproduce the fixed-window report

The `code.zip` contains Python 3.10+ and SQL source for an offline replay. No secrets, wallet, FLOP RPC credentials or third-party Python packages are required for these two commands. The inputs are archival warehouse SQLite snapshots. The code and data are independent community research.

## Input provenance

- Rebuild or retain the official 810,355 archive. `data/pinned-archive-manifest.json` records its exact part list and digests. Compare its network and last finalized hash before importing. [Official archive service](https://snapshots.flop.network/testnet/archive/latest.json)
- Reuse a FLOP research warehouse produced from the official archive. A sealed baseline must contain heights 448,897–460,272, including the indexed `block`, `archived_header`, `event`, `extrinsic` and `economic_fact` tables. A second read-only warehouse must contain the same prefix and extend through 470,400. A copy from a live SQLite writer requires the online backup API or an equivalent consistent snapshot. Archive RocksDB files alone do not satisfy the input schema.
- Baseline SHA-256 `ecb7fa6c8ce780bcd8fc057d5eaef8c21367cda059068a3628e006f861836213` identifies the exact original SQLite. A separately built SQLite can have another file hash. The independent replay also checks block hashes, contiguous boundaries, runtime and observed events. Data outputs contain aggregates only.

### Build both SQLite inputs from the official archive

The ZIP also includes the loopback-only warehouse exporter and its SCALE decoder. To use it, restore the fixed archive with the official node release and run its read-only observer on `127.0.0.1:19944`. Use Python 3.11+, Node.js and a workspace with at least 32 GiB free after restoring the archive. The official chain archive and binaries are separate downloads. The exporter never sends to a public RPC.

```sh
npm install --prefix ./decoder-deps --ignore-scripts --save-exact @polkadot/types@17.0.2
python -m reliability_lab.warehouse_collect --db frozen.sqlite --node-binary "$(command -v node)" --dependencies ./decoder-deps --trusted-height 810355 --trusted-hash 0x7da323dbbfa20f607d7a05662ae60036aa7382bd926500b4392b3df664af606a --first 448897 --last 810355 --limit 11376
python -m reliability_lab.warehouse_collect --db extended.sqlite --node-binary "$(command -v node)" --dependencies ./decoder-deps --trusted-height 810355 --trusted-hash 0x7da323dbbfa20f607d7a05662ae60036aa7382bd926500b4392b3df664af606a --first 448897 --last 810355 --limit 21504
```

The output files must be closed and the snapshot must be consistent when replayed. If either run stops before its required height, resume with the same scope and only the remaining number of blocks. The replay verifies the reported cutoff hashes and will reject missing heights. The package tests the offline analysis against already indexed inputs. Rebuilding the two long warehouse ranges is a separate, resource-intensive operation.

## Replay

Extract `code.zip` and execute from that directory, substituting your two SQLite paths.

```sh
python phase8_review.py frozen.sqlite independent-review.json --followup extended.sqlite --through-phase8
python phase8_capital.py frozen.sqlite capital-replay.json --views-sql capital-views.sql --paths-sql capital-paths.sql
```

The original one-hour estimate uses the full 59,638-wallet denominator at the verified follow-up cutoff. Compare numerator, denominator, original and extended cutoffs, and the same-dispatch Voucher count before interpreting percentages. The raw review and the production maturity updater read the same chain data using different interpretations. The original and Phase 8 capital reports use different budget and target definitions. [Data dictionary](data-dictionary.md) · [Analytic SQL](queries.sql)

The separate `data/high-fee-scenarios.json` is an earlier deterministic scenario model replay. Each row reuses 72 observed fee/offer conditions and a documented assumption set. It represents modeled outcomes and subsidies. [Operator policy comparison](policy-review.md)

Use any SHA-256 utility to verify `SHA256SUMS.txt` after download. `code.zip` includes the MIT license. The official chain archives, private cohort table, raw state witnesses and third-party runtime binaries are outside the distribution.

[Back to the research page](index.html)
