SELECT inspection_id, details -> 'checks'
FROM cell_inspections;


SELECT inspection_id, details ->> 'inspector' AS inspector,
(details -> 'checks' ->> 'lighting_ok')::boolean AS lighting_ok
FROM cell_inspections;


SELECT inspection_id, details ? 'issues', details -> 'checks' ? 'lighting_ok'
FROM cell_inspections;


UPDATE cell_inspections
SET details = jsonb_set(details, '{checks,lighting_ok}', 'true'::jsonb)
WHERE inspection_id = 1
RETURNING inspection_id, details;


SELECT ci.inspection_id, issue.value AS issue
FROM cell_inspections AS ci
CROSS JOIN jsonb_array_elements(
  ci.details -> 'issues'
) AS issue(value);



