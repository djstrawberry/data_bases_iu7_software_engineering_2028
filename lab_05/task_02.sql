BEGIN;

DROP TABLE IF EXISTS
    deals_restored,
    prisoners_restored,
    items_restored,
    guards_restored,
    fractions_restored,
    cells_restored,
    import_json;

CREATE TABLE import_json (
    doc JSONB NOT NULL
);

INSERT INTO import_json (doc)
SELECT pg_read_file(
    'D:/prog/data_bases_iu7_software_engineering_2028/lab_05/data/data.json'
)::jsonb;

CREATE TABLE cells_restored (
    LIKE cells INCLUDING ALL
);

CREATE TABLE fractions_restored (
    LIKE fractions INCLUDING ALL
);

CREATE TABLE guards_restored (
    LIKE guards INCLUDING ALL
);

CREATE TABLE items_restored (
    LIKE items INCLUDING ALL
);

CREATE TABLE prisoners_restored (
    LIKE prisoners INCLUDING ALL
);

CREATE TABLE deals_restored (
    LIKE deals INCLUDING ALL
);

INSERT INTO cells_restored
SELECT restored.*
FROM import_json AS src
CROSS JOIN jsonb_populate_recordset(
    NULL::cells,
    src.doc -> 'cells'
) AS restored;

INSERT INTO fractions_restored
SELECT restored.*
FROM import_json AS src
CROSS JOIN jsonb_populate_recordset(
    NULL::fractions,
    src.doc -> 'fractions'
) AS restored;

INSERT INTO guards_restored
SELECT restored.*
FROM import_json AS src
CROSS JOIN jsonb_populate_recordset(
    NULL::guards,
    src.doc -> 'guards'
) AS restored;

INSERT INTO items_restored
SELECT restored.*
FROM import_json AS src
CROSS JOIN jsonb_populate_recordset(
    NULL::items,
    src.doc -> 'items'
) AS restored;

INSERT INTO prisoners_restored
SELECT restored.*
FROM import_json AS src
CROSS JOIN jsonb_populate_recordset(
    NULL::prisoners,
    src.doc -> 'prisoners'
) AS restored;

INSERT INTO deals_restored
SELECT restored.*
FROM import_json AS src
CROSS JOIN jsonb_populate_recordset(
    NULL::deals,
    src.doc -> 'deals'
) AS restored;

ALTER TABLE prisoners_restored
    ADD CONSTRAINT fk_restored_prisoners_cell
        FOREIGN KEY (cell_id)
        REFERENCES cells_restored(cell_id),
    ADD CONSTRAINT fk_restored_prisoners_fraction
        FOREIGN KEY (fraction_id)
        REFERENCES fractions_restored(fraction_id),
    ADD CONSTRAINT fk_restored_prisoners_boss
        FOREIGN KEY (boss_id)
        REFERENCES prisoners_restored(prisoner_id);

ALTER TABLE deals_restored
    ADD CONSTRAINT fk_restored_deals_prisoner
        FOREIGN KEY (prisoner_id)
        REFERENCES prisoners_restored(prisoner_id)
        ON DELETE CASCADE,
    ADD CONSTRAINT fk_restored_deals_item
        FOREIGN KEY (item_id)
        REFERENCES items_restored(item_id)
        ON DELETE CASCADE,
    ADD CONSTRAINT fk_restored_deals_guard
        FOREIGN KEY (guard_id)
        REFERENCES guards_restored(guard_id)
        ON DELETE CASCADE;

COMMIT;