CREATE (:Script {name:'Hieroglyphs'});
CREATE (:Script {name:'Phoenician'});
CREATE (:Script {name:'Aramaic'});
CREATE (:Script {name:'Brahmi'});
CREATE (:Script {name:'Pallava'});
CREATE (:Script {name:'Khmer'});
CREATE (:Script {name:'Thai'});

MATCH (a:Script{name:'Hieroglyphs'}),
      (b:Script{name:'Phoenician'})
CREATE (a)-[:INFLUENCED]->(b);

MATCH (a:Script{name:'Phoenician'}),
      (b:Script{name:'Aramaic'})
CREATE (a)-[:INFLUENCED]->(b);

MATCH (a:Script{name:'Aramaic'}),
      (b:Script{name:'Brahmi'})
CREATE (a)-[:INFLUENCED]->(b);

MATCH (a:Script{name:'Brahmi'}),
      (b:Script{name:'Pallava'})
CREATE (a)-[:INFLUENCED]->(b);

MATCH (a:Script{name:'Pallava'}),
      (b:Script{name:'Khmer'})
CREATE (a)-[:INFLUENCED]->(b);

MATCH (a:Script{name:'Khmer'}),
      (b:Script{name:'Thai'})
CREATE (a)-[:INFLUENCED]->(b);

CREATE (:Region {name:'Thailand'});
CREATE (:Region {name:'India'});
CREATE (:Civilization {name:'Khmer Empire'});

MATCH (s:Script{name:'Thai'}),
      (r:Region{name:'Thailand'})
CREATE (s)-[:USED_IN]->(r);

MATCH (c:Civilization{name:'Khmer Empire'}),
      (s:Script{name:'Khmer'})
CREATE (c)-[:USED_SCRIPT]->(s);

MATCH (n)-[r]->(m)
RETURN n,r,m