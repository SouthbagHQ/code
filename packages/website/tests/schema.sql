-- Test schema for the /mcp journal, mirroring the code_mcp_call table managed centrally in
-- SouthbagHQ/db (schema/0001_southbag_db.sql). The worker no longer carries its own migrations.
CREATE TABLE code_mcp_call (
  idempotency_key TEXT PRIMARY KEY,
  user_id TEXT NOT NULL,
  tool TEXT NOT NULL,
  args_hash TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'pending',
  response TEXT,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
);
