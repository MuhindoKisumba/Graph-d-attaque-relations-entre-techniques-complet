import psycopg2
import networkx as nx
import matplotlib.pyplot as plt

conn = psycopg2.connect("dbname=gestion_ecole user=postgres password=mot_de_passe")
cur = conn.cursor()

cur.execute("SELECT from_technique, to_technique, weight FROM mitre_edges")
edges = cur.fetchall()

G = nx.DiGraph()

for src, dst, w in edges:
    G.add_edge(src, dst, weight=w)

# Centralité (techniques critiques)
centrality = nx.degree_centrality(G)
print(" Techniques critiques:", centrality)

# Chemin le plus dangereux
paths = list(nx.all_simple_paths(G, source='T1110', target='T1041'))
print(" Chemins d'attaque:", paths)
