-- CI test schema (PostgreSQL): the tables the spec suite assumes in the
-- test database, matching db/schema.yml — the model codegen source. The
-- local dev database is crails_as_test (see README "Testing"); CI
-- applies this file to a fresh local PostgreSQL on each OS.
CREATE TABLE IF NOT EXISTS active_storage_blobs (
  id           bigserial PRIMARY KEY,
  key          varchar NOT NULL,
  filename     varchar NOT NULL,
  content_type varchar,
  metadata     text,
  service_name varchar NOT NULL,
  byte_size    int8 NOT NULL,
  checksum     varchar,
  created_at   timestamp NOT NULL DEFAULT now(),
  updated_at   timestamp
);

CREATE TABLE IF NOT EXISTS active_storage_attachments (
  id          bigserial PRIMARY KEY,
  name        varchar NOT NULL,
  record_type varchar NOT NULL,
  record_id   int8 NOT NULL,
  blob_id     int8 NOT NULL,
  created_at  timestamp NOT NULL DEFAULT now(),
  updated_at  timestamp
);

CREATE TABLE IF NOT EXISTS users (
  id         bigserial PRIMARY KEY,
  created_at timestamp,
  updated_at timestamp
);

CREATE TABLE IF NOT EXISTS galleries (
  id         bigserial PRIMARY KEY,
  created_at timestamp,
  updated_at timestamp
);
