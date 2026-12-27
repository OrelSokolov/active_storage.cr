-- CI test schema (SQLite): same tables as db/ci_postgres.sql for the
-- Windows runner, where AS_TEST_URL points at a local SQLite file
-- (active_record_cr's sqlite3 adapter) instead of a PostgreSQL server.
CREATE TABLE IF NOT EXISTS active_storage_blobs (
  id           INTEGER PRIMARY KEY AUTOINCREMENT,
  key          TEXT NOT NULL,
  filename     TEXT NOT NULL,
  content_type TEXT,
  metadata     TEXT,
  service_name TEXT NOT NULL,
  byte_size    INTEGER NOT NULL,
  checksum     TEXT,
  created_at   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   TIMESTAMP
);

CREATE TABLE IF NOT EXISTS active_storage_attachments (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  name        TEXT NOT NULL,
  record_type TEXT NOT NULL,
  record_id   INTEGER NOT NULL,
  blob_id     INTEGER NOT NULL,
  created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  TIMESTAMP
);

CREATE TABLE IF NOT EXISTS users (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);

CREATE TABLE IF NOT EXISTS galleries (
  id         INTEGER PRIMARY KEY AUTOINCREMENT,
  created_at TIMESTAMP,
  updated_at TIMESTAMP
);
