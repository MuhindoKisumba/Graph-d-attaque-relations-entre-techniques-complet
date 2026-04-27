/* =====================================================
    DÉTECTION MULTI-TECHNIQUES
===================================================== */

SELECT
    ip,
    COUNT(DISTINCT action) AS techniques_used
FROM security_risk_log
GROUP BY ip
HAVING COUNT(DISTINCT action) >= 4;
