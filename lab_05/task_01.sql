SELECT json_build_object(
    'cells', (
        SELECT jsonb_agg(to_jsonb(c) ORDER BY c.cell_id)
        FROM cells AS c
    ),
    'deals', (
        SELECT jsonb_agg(to_jsonb(d) ORDER BY d.deal_id)
        FROM deals AS d
    ),
    'fractions', (
        SELECT jsonb_agg(to_jsonb(f) ORDER BY f.fraction_id)
        FROM fractions AS f
    ),
    'guards', (
        SELECT jsonb_agg(to_jsonb(g) ORDER BY g.guard_id)
        FROM guards AS g
    ),
    'items', (
        SELECT jsonb_agg(to_jsonb(i) ORDER BY i.item_id)
        FROM items AS i
    ),
    'prisoners', (
        SELECT jsonb_agg(to_jsonb(p) ORDER BY p.prisoner_id)
        FROM prisoners AS p
    )
) AS database_json;