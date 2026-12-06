-- Run against a sealed read-only SQLite copy. UTC Unix millisecond timestamps.
-- For production use phase7_lifecycle instead of casting on-chain amounts to SQLite numeric types.

-- Independent range and runtime audit.
SELECT min(height) AS first_height, max(height) AS last_height, count(*) AS indexed_blocks,
       count(timestamp_ms) AS timed_blocks, sum(event_count) AS events, execution_runtime, metadata_sha
FROM block GROUP BY execution_runtime, metadata_sha ORDER BY first_height;

SELECT count(*) AS mismatched_event_counts FROM block b
LEFT JOIN (SELECT height, count(*) AS n FROM event GROUP BY height) e USING (height)
WHERE b.event_count <> coalesce(e.n, 0);

SELECT count(*) AS unlinked_dispatch_events FROM event v
LEFT JOIN extrinsic x ON (v.height, v.extrinsic) = (x.height, x.ordinal)
WHERE v.extrinsic IS NOT NULL AND x.ordinal IS NULL;

-- Scope and safe grouping keys for Voucher accounting. Sum strings with an arbitrary-precision integer aggregate.
SELECT asset, kind, count(*) AS events FROM voucher_movement GROUP BY asset, kind ORDER BY asset, kind;

-- Run privately against the exported life SQLite to reproduce frozen first-hour maturity.
-- 1796038163000 is the cutoff block timestamp, height 460272.
SELECT count(*) AS mature, sum(CASE WHEN first_settle_ms <= first_signer_transfer_ms + 3600000 THEN 1 ELSE 0 END) AS settled,
       sum(CASE WHEN first_voucher_ms <= first_signer_transfer_ms + 3600000 THEN 1 ELSE 0 END) AS minted
FROM life
WHERE origin_flags = 'FIRST_OBSERVED_1_SAME_DISPATCH_NEW'
  AND first_signer_transfer_ms <= 1796038163000 - 3600000;

-- Audit unmatched terminal paths before capital analysis. Do not interpret missing opening evidence as no opening.
WITH opens AS (
  SELECT channel FROM economic_fact WHERE kind = 'CHANNEL_OPEN' GROUP BY channel HAVING count(*) = 1
)
SELECT terminal.kind, count(*) AS terminal_events, count(opens.channel) AS has_unique_open
FROM economic_fact AS terminal LEFT JOIN opens USING (channel)
WHERE terminal.kind IN ('SETTLED','TIMEOUT_REFUND') GROUP BY terminal.kind;
