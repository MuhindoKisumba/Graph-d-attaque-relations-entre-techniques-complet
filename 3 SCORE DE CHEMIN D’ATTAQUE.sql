/* =====================================================
    SCORE CHAÎNE D’ATTAQUE
===================================================== */

SELECT
    from_technique,
    to_technique,
    SUM(weight) AS total_weight
FROM mitre_edges
GROUP BY from_technique, to_technique
ORDER BY total_weight DESC;
