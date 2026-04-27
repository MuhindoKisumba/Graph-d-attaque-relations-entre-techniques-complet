/* =====================================================
    CONSTRUCTION DYNAMIQUE DU GRAPHE
===================================================== */

INSERT INTO mitre_edges (from_technique, to_technique, weight)
SELECT
    l1.action AS from_technique,
    l2.action AS to_technique,
    COUNT(*) AS weight
FROM security_risk_log l1
JOIN security_risk_log l2
ON l1.ip = l2.ip
AND l2.created_at > l1.created_at
AND l2.created_at < l1.created_at + INTERVAL '10 minutes'
GROUP BY l1.action, l2.action;
