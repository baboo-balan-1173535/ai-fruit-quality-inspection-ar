-- scan_reports — one row per deliberately saved scan.
--
-- AR live inspection (/detect, /ar-analyze) is NOT persisted here by design:
-- it fires every ~3s while the glasses run and floods the table with noise.
-- Saved records come from /analyse (desktop camera) and /upload (file picker,
-- or the phone's "Save Scan" button).
--
-- Apply:
--   psql -U <user> -d kiwi_sorter -f schema.sql
-- Against the Dockerised Postgres on the server:
--   docker exec -i postgres psql -U baboo -d kiwi_sorter < schema.sql

CREATE TABLE IF NOT EXISTS scan_reports (
    id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    session_id  text        NOT NULL,
    scan_image  text,
    fruit_count integer     NOT NULL DEFAULT 0,
    results     jsonb       NOT NULL DEFAULT '[]'::jsonb,
    mode        text,
    created_at  timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS scan_reports_created_at_idx
    ON scan_reports (created_at DESC);