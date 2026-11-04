CREATE TABLE IF NOT EXISTS meta_report_days_v2 (
 project TEXT NOT NULL CHECK(project IN ('mono','mews')),
 date TEXT NOT NULL, payload TEXT NOT NULL, fetched_at INTEGER NOT NULL,
 complete INTEGER NOT NULL CHECK(complete IN (0,1)),
 schema_version INTEGER NOT NULL DEFAULT 1,
 PRIMARY KEY(project,date)
);
INSERT OR IGNORE INTO meta_report_days_v2 SELECT * FROM meta_report_days;
