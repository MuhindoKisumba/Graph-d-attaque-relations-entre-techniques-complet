/* =====================================================
    DASHBOARD GRAPH
===================================================== */

SELECT
    from_technique,
    to_technique,
    weight
FROM mitre_edges
ORDER BY weight DESC;
