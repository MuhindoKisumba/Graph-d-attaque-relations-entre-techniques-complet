/* =====================================================
    GRAPH MITRE ATT&CK (RELATIONS)
===================================================== */

-- Noeuds (techniques)
CREATE TABLE IF NOT EXISTS mitre_nodes (
    technique_id TEXT PRIMARY KEY,
    technique_name TEXT,
    tactic TEXT
);

-- Arêtes (relations entre techniques)
CREATE TABLE IF NOT EXISTS mitre_edges (
    id SERIAL PRIMARY KEY,
    from_technique TEXT,
    to_technique TEXT,
    weight INT DEFAULT 1
);

-------------------------------------------------------

-- Exemple de relations (chaînes réalistes)
INSERT INTO mitre_edges (from_technique, to_technique, weight) VALUES
('T1110','T1059',5),  -- brute force → execution
('T1059','T1021',4),  -- execution → lateral movement
('T1021','T1005',4),  -- lateral → collection
('T1005','T1041',5),  -- collection → exfiltration
('T1059','T1070',3),  -- execution → defense evasion
('T1070','T1486',5)   -- evasion → impact
ON CONFLICT DO NOTHING;
