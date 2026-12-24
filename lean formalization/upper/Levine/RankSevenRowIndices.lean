namespace Levine.RankSeven.ShortRows

def verified : List (Fin 37) := [3,6,7,8,9,11,19,21,27,29,30,31,34,35]

end Levine.RankSeven.ShortRows

namespace Levine.RankSeven.Verified

/-- Indices for which every physical realization is covered. -/
def rows : List (Fin 37) := 1 :: 18 :: ShortRows.verified

end Levine.RankSeven.Verified

namespace Levine.RankSeven.TetrahedralVerified

def tetrahedral : List (Fin 37) := [5, 10, 12, 14, 17, 20, 22, 23, 24, 25, 26, 28, 32, 33, 36]
def rows := tetrahedral ++ Verified.rows

end Levine.RankSeven.TetrahedralVerified

namespace Levine.RankSeven.PhysicalRows

/-- Rows covered by the marked tetrahedron calculation. -/
def additional : List (Fin 37) := TetrahedralVerified.tetrahedral

/-- All rank-seven rows covered by the assembled price proofs. -/
def rows : List (Fin 37) := additional ++ Verified.rows

end Levine.RankSeven.PhysicalRows
