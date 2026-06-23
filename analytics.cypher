CALL gds.graph.project(
'graph',
'Script',
'INFLUENCED'
)

CALL gds.pageRank.stream('graph')
YIELD nodeId, score

RETURN
gds.util.asNode(nodeId).name AS Script,
score

ORDER BY score DESC