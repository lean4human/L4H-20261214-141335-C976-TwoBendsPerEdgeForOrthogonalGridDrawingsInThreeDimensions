# Drawing graphs of maximum degree six in space with two bends per edge

## Original statement

Does every finite simple undirected graph of maximum degree at most six admit a drawing on the three-dimensional cubic lattice in which every edge has at most two bends, paths meet only at common endpoints, and no edge passes through another vertex?

## Source or original work

David R. Wood posed this question at CCCG in 2002. The Open Problems Project traces it tentatively to Eades, Symvonis and Whitesides in 2000. The entry was recorded by Erik Demaine and later updated by R. Pinho.

## Definitions and assumptions

Place vertices injectively in the integer cubic lattice. Each edge follows a simple path of axis-parallel unit steps between its endpoints. A bend occurs at a change of axis. There is no bound on the size of the grid used.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

3D Minimum-Bend Orthogonal Graph Drawings

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000046

File SHA-256: 70666c5a34d481af0fd817f704a70691c326313b768e0c08cc15ac6666633c1f

Problem 46, Statement and Status/Conjectures

Does every simple graph with maximum vertex degree $\Delta \leq 6$
have a 3D orthogonal point-drawing with no more than two bends per edge?
A \emph{3D orthogonal point-drawing} of a graph maps each vertex to a unique
point of the 3D cubic lattice, and maps each edge to a lattice path between
the endpoints; these paths can only intersect at common endpoints.
In this problem, each path must have at most two bends, that is,
consist of at most three orthogonal line segments (links).
