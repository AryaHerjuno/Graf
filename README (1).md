# Mapping the DNA of Writing: Graph-Based Influence Analysis of Ancient Scripts

**Aryatama Attariq H Putra — NRP 5026211151**


---

## Arsitektur

```
Dataset (Wikidata + DBpedia merge)
        ↓
    Neo4j 5.x
  (50 nodes, 46 relasi INFLUENCED)
        ↓
  GDS PageRank          Text-to-Cypher
  (Graph Analytics)     (LLM: Claude API)
```

## Komponen Tier 1

| Komponen | Implementasi |
|---|---|
| ✅ LLM Text-to-Cypher | Claude `claude-sonnet-4-6` API |
| ✅ Graph Analytics | PageRank Centrality via Neo4j GDS |
| ✅ Graph Traversal | Shortest Path (Hieroglyphs → Thai) |

---

## Instalasi

### 1. Neo4j
- Download Neo4j Desktop: https://neo4j.com/download/
- Aktifkan plugin **Graph Data Science (GDS)**
- Buat database baru, catat password

### 2. Python
```bash
pip install neo4j anthropic pandas matplotlib
```

### 3. Konfigurasi
Edit bagian konfigurasi di notebook:
```python
NEO4J_URI      = "bolt://localhost:7687"
NEO4J_USER     = "neo4j"
NEO4J_PASSWORD = "password"   # password Neo4j kamu
ANTHROPIC_KEY  = "sk-ant-..." # API key Claude
```

---

## Cara Menjalankan

```bash
jupyter notebook ancient_scripts_graph.ipynb
```

Jalankan sel satu per satu dari atas ke bawah.

---

## Dataset

50 node aksara kuno dari berbagai wilayah (Afrika, Timur Tengah, Asia Selatan, Asia Tenggara, Eropa, Asia Timur, Amerika), dengan 46 relasi `INFLUENCED` yang merepresentasikan warisan/pengaruh historis antar aksara.

Sumber data: hasil merge Wikidata + DBpedia (lihat laporan UTS).

---

## Logika Cypher & Pipeline AI

### Graph Load
```cypher
MERGE (s:Script {name: $name}) SET s.region = $region, s.era = $era
MATCH (a:Script {name: $source}) MATCH (b:Script {name: $target})
MERGE (a)-[:INFLUENCED]->(b)
```

### PageRank (GDS)
```cypher
CALL gds.graph.project('scriptGraph', 'Script', 'INFLUENCED')
CALL gds.pageRank.stream('scriptGraph')
YIELD nodeId, score
RETURN gds.util.asNode(nodeId).name AS script, score
ORDER BY score DESC
```

### Shortest Path
```cypher
MATCH path = shortestPath(
    (a:Script {name: 'Egyptian Hieroglyphs'})-[:INFLUENCED*]->(b:Script {name: 'Thai'})
)
RETURN [node in nodes(path) | node.name] AS path_nodes
```

### Text-to-Cypher (LLM)
Pertanyaan natural language dikirim ke Claude API dengan system prompt yang menjelaskan schema graph. Claude mengembalikan query Cypher yang langsung dieksekusi ke Neo4j.

---

## Hasil Utama

- **Thai Script** PageRank tertinggi (0.1205) — ujung rantai panjang
- Rantai: `Egyptian Hieroglyphs → Brahmi → Pallava → Khmer → Thai`
- LLM berhasil menerjemahkan pertanyaan bahasa Indonesia ke Cypher yang valid
