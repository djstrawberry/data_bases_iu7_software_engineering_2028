DROP TABLE IF EXISTS cell_inspections;

CREATE TABLE cell_inspections (
  inspection_id SERIAL PRIMARY KEY,
  cell_id INTEGER NOT NULL REFERENCES cells(cell_id),
  details JSONB NOT NULL
);

INSERT INTO cell_inspections (cell_id, details)
VALUES (
  3,
  '{
  "inspector": "Иванов",
  "result": "needs_repair",
  "checks": {
    "lock_ok": true,
    "lighting_ok": false
  },
  "issues": [
    {"kind": "lighting", "description": "Не работает лампа"}
  ]
}'::jsonb
);
