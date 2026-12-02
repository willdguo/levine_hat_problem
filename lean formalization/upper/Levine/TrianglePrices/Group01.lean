import Levine.TrianglePriceRecord

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row004

private def row : Roster.Record := Roster.records[4]

private def graph : Graph row where
  n := 5
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,0), (1,4), (2,3), (3,4), (2,4), (2,4), (3,4), (2,4), (3,4), (3,4), (2,4)]
  heads := ![2, 3, 4]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 0 0 (-16) 16 16 (-16) 0 0 0 0 (-16) 16 16 (-16) 0 0,
    scores 0 16 0 (-16) (-16) 0 16 0 0 16 0 (-16) (-16) 0 16 0,
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-48) (-16) 16 0 0 16 (-16) 0 48 (-16) 16 0 0 16 (-16) 0]

private def p0 : RowPrice graph .first .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![9, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0]
  weight := ![9, 7, 16, 7, 16, 14, 23, 7, 16, 14, 23, 0, 9, 7, 16]
  coeff := ![
    scores 0 0 (-32) 32 32 (-32) 0 0 0 0 (-32) 32 32 (-32) 0 0,
    scores (-2) 30 2 (-30) (-30) 2 30 (-2) (-2) 30 2 (-30) (-30) 2 30 (-2),
    scores 92 (-36) (-28) 0 0 28 36 (-92) 0 0 0 28 (-28) 0 0 0,
    scores 0 0 0 0 28 (-28) (-36) 92 (-92) 36 28 (-28) 0 0 0 0,
    scores (-90) 6 58 (-2) (-30) 30 (-30) 2 94 (-66) 2 (-2) 26 30 (-30) 2]

private def p1 : RowPrice graph .first (.secondary 1 24) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![7, 9, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![14, 16, 16, 0, 14, 16, 16, 0, 14, 16, 16, 0, 14, 16, 16]
  coeff := ![
    scores 2 (-2) (-30) 30 30 (-30) (-2) 2 2 (-2) (-30) 30 30 (-30) (-2) 2,
    scores 0 32 0 (-32) (-32) 0 32 0 0 32 0 (-32) (-32) 0 32 0,
    scores 92 (-28) (-36) (-28) 28 36 28 (-92) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 (-28) (-36) (-28) 92 (-92) 28 36 28 0 0 0 0,
    scores (-94) (-2) 66 30 2 30 (-30) (-2) 90 (-58) (-6) (-26) 2 30 (-30) (-2)]

private def p2 : RowPrice graph .first (.secondary 2 24) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![7, 7, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![16, 16, 14, 0, 16, 16, 14, 0, 16, 16, 14, 0, 16, 16, 14]
  coeff := ![
    scores (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2),
    scores 2 30 (-2) (-30) (-30) (-2) 30 2 2 30 (-2) (-30) (-30) (-2) 30 2,
    scores 92 (-28) (-28) (-36) 36 28 28 (-92) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 (-36) (-28) (-28) 92 (-92) 28 28 36 0 0 0 0,
    scores (-92) (-4) 60 36 0 32 (-32) 0 92 (-60) 4 (-36) 0 32 (-32) 0]

private def p3 : RowPrice graph .first (.secondary 3 24) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![7, 7, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![7, 7, 14, 9, 16, 16, 23, 0, 7, 7, 14, 9, 16, 16, 23]
  coeff := ![
    scores (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2),
    scores 2 30 (-2) (-30) (-30) (-2) 30 2 2 30 (-2) (-30) (-30) (-2) 30 2,
    scores 92 (-28) (-28) 36 (-36) 28 28 (-92) 0 0 0 0 0 0 0 0,
    scores 0 0 0 (-36) 0 (-28) (-28) 92 (-92) 28 28 0 36 0 0 0,
    scores (-92) (-4) 60 0 36 32 (-32) 0 92 (-60) 4 0 (-36) 32 (-32) 0]

private def p4 : RowPrice graph .first (.secondary 4 24) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 7, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![23, 7, 16, 9, 14, 16, 7, 0, 23, 7, 16, 9, 14, 16, 7]
  coeff := ![
    scores 2 (-2) (-30) 30 30 (-30) (-2) 2 2 (-2) (-30) 30 30 (-30) (-2) 2,
    scores 0 32 0 (-32) (-32) 0 32 0 0 32 0 (-32) (-32) 0 32 0,
    scores 92 (-28) 36 (-28) 28 (-36) 28 (-92) 0 0 0 0 0 0 0 0,
    scores 0 0 (-36) 0 (-28) 0 (-28) 92 (-92) 28 0 28 0 36 0 0,
    scores (-94) (-2) 30 30 2 66 (-30) (-2) 90 (-58) 30 (-26) 2 (-6) (-30) (-2)]

private def p5 : RowPrice graph .first (.secondary 5 24) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![0, 7, 0, 0, 0, 9, 0, 0, 0, 0, 0, 7, 0, 0, 0]
  weight := ![0, 16, 16, 16, 16, 14, 14, 7, 7, 23, 23, 9, 9, 7, 7]
  coeff := ![
    scores 0 0 (-32) 32 32 (-32) 0 0 0 0 (-32) 32 32 (-32) 0 0,
    scores (-2) 30 2 (-30) (-30) 2 30 (-2) (-2) 30 2 (-30) (-30) 2 30 (-2),
    scores 92 36 (-28) 0 0 28 (-36) (-92) 0 0 0 28 (-28) 0 0 0,
    scores 0 (-36) 0 0 28 (-28) 0 92 (-92) 0 28 (-28) 0 0 36 0,
    scores (-90) (-30) 58 (-2) (-30) 30 6 2 94 (-30) 2 (-2) 26 30 (-66) 2]

private def p6 : RowPrice graph .first (.secondary 6 24) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![0, 7, 7, 0, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0, 0]
  weight := ![16, 14, 16, 0, 16, 14, 16, 9, 7, 23, 7, 9, 7, 23, 7]
  coeff := ![
    scores 0 0 (-32) 32 32 (-32) 0 0 0 0 (-32) 32 32 (-32) 0 0,
    scores (-2) 30 2 (-30) (-30) 2 30 (-2) (-2) 30 2 (-30) (-30) 2 30 (-2),
    scores 92 0 (-28) (-28) 28 28 0 (-92) 0 (-36) 0 0 0 0 36 0,
    scores 0 36 0 0 (-28) (-28) 0 92 (-92) 0 28 28 0 0 (-36) 0,
    scores (-90) (-66) 58 26 (-2) 30 (-30) 2 94 6 2 (-30) (-2) 30 (-30) 2]

private def p7 : RowPrice graph .first (.secondary 9 24) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 7, 0, 0, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0]
  weight := ![14, 16, 16, 0, 14, 16, 16, 9, 23, 7, 7, 9, 23, 7, 7]
  coeff := ![
    scores 2 (-2) (-30) 30 30 (-30) (-2) 2 2 (-2) (-30) 30 30 (-30) (-2) 2,
    scores 0 32 0 (-32) (-32) 0 32 0 0 32 0 (-32) (-32) 0 32 0,
    scores 92 (-28) 0 (-28) 28 0 28 (-92) 0 0 (-36) 0 0 36 0 0,
    scores 0 0 36 0 (-28) 0 (-28) 92 (-92) 28 0 28 0 (-36) 0 0,
    scores (-94) (-2) (-6) 30 2 30 (-30) (-2) 90 (-58) 66 (-26) 2 30 (-30) (-2)]

private def p8 : RowPrice graph .first (.secondary 10 24) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![7, 7, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 0, 0, 0]
  weight := ![16, 16, 14, 0, 16, 16, 14, 9, 7, 7, 23, 9, 7, 7, 23]
  coeff := ![
    scores (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2),
    scores 2 30 (-2) (-30) (-30) (-2) 30 2 2 30 (-2) (-30) (-30) (-2) 30 2,
    scores 92 (-28) (-28) 0 0 28 28 (-92) 0 0 0 (-36) 36 0 0 0,
    scores 0 0 0 36 0 (-28) (-28) 92 (-92) 28 28 0 (-36) 0 0 0,
    scores (-92) (-4) 60 (-36) 0 32 (-32) 0 92 (-60) 4 36 0 32 (-32) 0]

private def p9 : RowPrice graph .first (.secondary 11 24) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![7, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 0, 0]
  weight := ![7, 7, 14, 9, 16, 16, 23, 9, 16, 16, 23, 0, 7, 7, 14]
  coeff := ![
    scores (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2),
    scores 2 30 (-2) (-30) (-30) (-2) 30 2 2 30 (-2) (-30) (-30) (-2) 30 2,
    scores 92 (-28) (-28) 0 0 28 28 (-92) 0 0 0 36 (-36) 0 0 0,
    scores 0 0 0 0 36 (-28) (-28) 92 (-92) 28 28 (-36) 0 0 0 0,
    scores (-92) (-4) 60 0 (-36) 32 (-32) 0 92 (-60) 4 0 36 32 (-32) 0]

private def p10 : RowPrice graph .first (.secondary 12 24) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 0]
  weight := ![23, 7, 16, 9, 14, 16, 7, 9, 14, 16, 7, 0, 23, 7, 16]
  coeff := ![
    scores 2 (-2) (-30) 30 30 (-30) (-2) 2 2 (-2) (-30) 30 30 (-30) (-2) 2,
    scores 0 32 0 (-32) (-32) 0 32 0 0 32 0 (-32) (-32) 0 32 0,
    scores 92 (-28) 0 (-28) 28 0 28 (-92) 0 0 36 0 0 (-36) 0 0,
    scores 0 0 0 0 (-28) 36 (-28) 92 (-92) 28 (-36) 28 0 0 0 0,
    scores (-94) (-2) 30 30 2 (-6) (-30) (-2) 90 (-58) 30 (-26) 2 66 (-30) (-2)]

private def p11 : RowPrice graph .first (.secondary 13 24) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![0, 7, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0]
  weight := ![7, 23, 16, 9, 16, 14, 7, 9, 16, 14, 7, 0, 7, 23, 16]
  coeff := ![
    scores 0 0 (-32) 32 32 (-32) 0 0 0 0 (-32) 32 32 (-32) 0 0,
    scores (-2) 30 2 (-30) (-30) 2 30 (-2) (-2) 30 2 (-30) (-30) 2 30 (-2),
    scores 92 0 (-28) (-28) 28 28 0 (-92) 0 36 0 0 0 0 (-36) 0,
    scores 0 0 0 0 (-28) (-28) 36 92 (-92) (-36) 28 28 0 0 0 0,
    scores (-90) (-30) 58 26 (-2) 30 (-66) 2 94 (-30) 2 (-30) (-2) 30 6 2]

private def p12 : RowPrice graph .first (.secondary 14 24) where
  m := m12
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

def record : Record where
  row := row
  graph := graph
  kind := .first
  primary := p0
  secondary := [⟨(1, 24), p1⟩, ⟨(2, 24), p2⟩, ⟨(3, 24), p3⟩, ⟨(4, 24), p4⟩, ⟨(5, 24), p5⟩, ⟨(6, 24), p6⟩, ⟨(9, 24), p7⟩, ⟨(10, 24), p8⟩, ⟨(11, 24), p9⟩, ⟨(12, 24), p10⟩, ⟨(13, 24), p11⟩, ⟨(14, 24), p12⟩]
  covers := Or.inr rfl

end Row004

namespace Row005

private def row : Roster.Record := Roster.records[5]

private def graph : Graph row where
  n := 5
  edge := ![(0,2), (0,2), (0,1), (0,2), (1,3), (3,4), (0,2), (2,4), (0,4), (0,4), (2,4), (0,4), (2,4), (2,4), (0,4)]
  heads := ![0, 2, 4]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0,
    scores (-56) (-8) 8 8 8 8 (-8) (-8) 40 (-8) 8 8 8 8 (-8) (-8)]

private def p0 : RowPrice graph .first .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![27, 11, 21, 0, 5, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0]
  weight := ![53, 37, 48, 5, 48, 42, 43, 5, 58, 32, 43, 10, 53, 37, 38]
  coeff := ![
    scores 324 (-156) (-72) (-36) 132 (-24) 60 (-228) 48 (-48) (-68) 48 48 (-28) (-48) 48,
    scores 0 0 96 (-96) (-96) 96 0 0 0 0 96 (-96) (-96) 96 0 0,
    scores 0 0 0 0 (-84) (-44) (-108) 276 (-276) 108 44 84 0 0 0 0,
    scores (-6) 90 (-90) 6 6 (-90) 90 (-6) (-6) 90 (-90) 6 6 (-90) 90 (-6),
    scores (-318) 66 66 126 42 62 (-42) (-42) 234 (-150) 18 (-42) 42 22 (-42) (-42)]

private def p1 : RowPrice graph .first (.secondary 1 72) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![4, 3, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![10, 9, 7, 0, 10, 9, 7, 0, 10, 9, 7, 0, 10, 9, 7]
  coeff := ![
    scores 59 (-23) (-19) (-17) 31 5 9 (-45) 7 (-7) (-7) 7 7 (-7) (-7) 7,
    scores 3 (-3) 17 (-17) (-17) 17 (-3) 3 3 (-3) 17 (-17) (-17) 17 (-3) 3,
    scores 0 0 0 0 (-24) (-12) (-16) 52 (-52) 16 12 24 0 0 0 0,
    scores (-1) 19 (-19) 1 1 (-19) 19 (-1) (-1) 19 (-19) 1 1 (-19) 19 (-1),
    scores (-61) 7 21 33 9 9 (-9) (-9) 43 (-25) (-3) (-15) 9 9 (-9) (-9)]

private def p2 : RowPrice graph .first (.secondary 2 8) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![21, 11, 27, 0, 5, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0]
  weight := ![53, 43, 42, 5, 48, 48, 37, 5, 58, 38, 37, 10, 53, 43, 32]
  coeff := ![
    scores 318 (-126) (-66) (-66) 150 (-18) 42 (-234) 42 (-42) (-62) 42 42 (-22) (-42) 42,
    scores 6 (-6) 90 (-90) (-90) 90 (-6) 6 6 (-6) 90 (-90) (-90) 90 (-6) 6,
    scores 0 0 0 0 (-108) (-44) (-84) 276 (-276) 84 44 108 0 0 0 0,
    scores 0 96 (-96) 0 0 (-96) 96 0 0 96 (-96) 0 0 (-96) 96 0,
    scores (-324) 36 72 156 48 68 (-48) (-48) 228 (-132) 24 (-60) 48 28 (-48) (-48)]

private def p3 : RowPrice graph .first (.secondary 3 72) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![21, 11, 0, 27, 5, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0]
  weight := ![26, 16, 42, 32, 48, 48, 64, 5, 31, 11, 37, 37, 53, 43, 59]
  coeff := ![
    scores 318 (-126) (-66) 150 (-66) (-18) 42 (-234) 42 (-42) (-62) 42 42 (-22) (-42) 42,
    scores 6 (-6) 90 (-90) (-90) 90 (-6) 6 6 (-6) 90 (-90) (-90) 90 (-6) 6,
    scores 0 0 0 (-108) 0 (-44) (-84) 276 (-276) 84 44 0 108 0 0 0,
    scores 0 96 (-96) 0 0 (-96) 96 0 0 96 (-96) 0 0 (-96) 96 0,
    scores (-324) 36 72 48 156 68 (-48) (-48) 228 (-132) 24 48 (-60) 28 (-48) (-48)]

private def p4 : RowPrice graph .first (.secondary 4 72) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![6, 0, 4, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![13, 4, 9, 3, 10, 7, 6, 0, 13, 4, 9, 3, 10, 7, 6]
  coeff := ![
    scores 61 (-33) 3 (-7) 25 (-21) 15 (-43) 9 (-9) (-9) 9 9 (-9) (-9) 9,
    scores 1 (-1) 19 (-19) (-19) 19 (-1) 1 1 (-1) 19 (-19) (-19) 19 (-1) 1,
    scores 0 0 (-12) 0 (-16) 0 (-24) 52 (-52) 24 0 16 0 12 0 0,
    scores (-3) 17 (-17) 3 3 (-17) 17 (-3) (-3) 17 (-17) 3 3 (-17) 17 (-3),
    scores (-59) 17 7 23 7 19 (-7) (-7) 45 (-31) 7 (-9) 7 (-5) (-7) (-7)]

private def p5 : RowPrice graph .first (.secondary 5 8) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![0, 5, 21, 0, 0, 27, 0, 0, 0, 11, 0, 0, 5, 0, 0]
  weight := ![26, 64, 48, 32, 48, 42, 16, 16, 32, 58, 32, 38, 64, 26, 10]
  coeff := ![
    scores 324 60 (-68) (-36) 132 (-28) (-156) (-228) 48 (-48) (-72) 48 48 (-24) (-48) 48,
    scores 0 0 96 (-96) (-96) 96 0 0 0 0 96 (-96) (-96) 96 0 0,
    scores 0 (-108) 44 0 (-84) 0 0 276 (-276) 0 0 84 0 (-44) 108 0,
    scores (-6) 90 (-90) 6 6 (-90) 90 (-6) (-6) 90 (-90) 6 6 (-90) 90 (-6),
    scores (-318) (-42) 18 126 42 22 66 (-42) 234 (-42) 66 (-42) 42 62 (-150) (-42)]

private def p6 : RowPrice graph .first (.secondary 6 72) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![0, 11, 21, 0, 5, 0, 0, 0, 27, 5, 0, 0, 0, 0, 0]
  weight := ![53, 37, 48, 5, 48, 42, 43, 32, 31, 59, 16, 37, 26, 64, 11]
  coeff := ![
    scores 324 (-48) (-72) (-36) 132 (-24) (-48) (-228) 48 (-156) (-68) 48 48 (-28) 60 48,
    scores 0 0 96 (-96) (-96) 96 0 0 0 0 96 (-96) (-96) 96 0 0,
    scores 0 108 0 0 (-84) (-44) 0 276 (-276) 0 44 84 0 0 (-108) 0,
    scores (-6) 90 (-90) 6 6 (-90) 90 (-6) (-6) 90 (-90) 6 6 (-90) 90 (-6),
    scores (-318) (-150) 66 126 42 62 (-42) (-42) 234 66 18 (-42) 42 22 (-42) (-42)]

private def p7 : RowPrice graph .first (.secondary 9 72) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![4, 0, 6, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0]
  weight := ![10, 9, 7, 0, 10, 9, 7, 3, 13, 6, 4, 3, 13, 6, 4]
  coeff := ![
    scores 59 (-23) (-7) (-17) 31 (-7) 9 (-45) 7 (-7) (-19) 7 7 5 (-7) 7,
    scores 3 (-3) 17 (-17) (-17) 17 (-3) 3 3 (-3) 17 (-17) (-17) 17 (-3) 3,
    scores 0 0 12 0 (-24) 0 (-16) 52 (-52) 16 0 24 0 (-12) 0 0,
    scores (-1) 19 (-19) 1 1 (-19) 19 (-1) (-1) 19 (-19) 1 1 (-19) 19 (-1),
    scores (-61) 7 (-3) 33 9 9 (-9) (-9) 43 (-25) 21 (-15) 9 9 (-9) (-9)]

private def p8 : RowPrice graph .first (.secondary 10 8) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![21, 11, 0, 0, 5, 0, 0, 0, 0, 5, 27, 0, 0, 0, 0]
  weight := ![53, 43, 42, 5, 48, 48, 37, 32, 31, 11, 64, 37, 26, 16, 59]
  coeff := ![
    scores 318 (-126) (-66) 42 42 (-18) 42 (-234) 42 (-42) (-62) (-66) 150 (-22) (-42) 42,
    scores 6 (-6) 90 (-90) (-90) 90 (-6) 6 6 (-6) 90 (-90) (-90) 90 (-6) 6,
    scores 0 0 0 108 0 (-44) (-84) 276 (-276) 84 44 0 (-108) 0 0 0,
    scores 0 96 (-96) 0 0 (-96) 96 0 0 96 (-96) 0 0 (-96) 96 0,
    scores (-324) 36 72 (-60) 48 68 (-48) (-48) 228 (-132) 24 156 48 28 (-48) (-48)]

private def p9 : RowPrice graph .first (.secondary 11 72) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![21, 11, 0, 0, 5, 0, 0, 0, 0, 5, 0, 27, 0, 0, 0]
  weight := ![26, 16, 42, 32, 48, 48, 64, 32, 58, 38, 64, 10, 26, 16, 32]
  coeff := ![
    scores 318 (-126) (-66) 42 42 (-18) 42 (-234) 42 (-42) (-62) 150 (-66) (-22) (-42) 42,
    scores 6 (-6) 90 (-90) (-90) 90 (-6) 6 6 (-6) 90 (-90) (-90) 90 (-6) 6,
    scores 0 0 0 0 108 (-44) (-84) 276 (-276) 84 44 (-108) 0 0 0 0,
    scores 0 96 (-96) 0 0 (-96) 96 0 0 96 (-96) 0 0 (-96) 96 0,
    scores (-324) 36 72 48 (-60) 68 (-48) (-48) 228 (-132) 24 48 156 28 (-48) (-48)]

private def p10 : RowPrice graph .first (.secondary 12 72) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![6, 0, 3, 0, 0, 1, 0, 0, 0, 0, 0, 0, 3, 0, 0]
  weight := ![12, 4, 10, 4, 10, 6, 6, 3, 9, 7, 7, 1, 13, 3, 9]
  coeff := ![
    scores 62 (-30) (-10) (-2) 22 (-10) 10 (-42) 10 (-10) 2 10 10 (-22) (-10) 10,
    scores 0 0 20 (-20) (-20) 20 0 0 0 0 20 (-20) (-20) 20 0 0,
    scores 0 (-4) 0 0 (-12) 12 (-24) 52 (-52) 24 (-12) 12 0 0 4 0,
    scores (-4) 16 (-16) 4 4 (-16) 16 (-4) (-4) 16 (-16) 4 4 (-16) 16 (-4),
    scores (-58) 18 6 18 6 (-6) (-2) (-6) 46 (-30) 6 (-6) 6 18 (-10) (-6)]

private def p11 : RowPrice graph .first (.secondary 13 8) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![0, 11, 21, 0, 5, 0, 0, 0, 0, 5, 0, 0, 0, 27, 0]
  weight := ![26, 64, 48, 32, 48, 42, 16, 32, 58, 32, 16, 10, 26, 64, 38]
  coeff := ![
    scores 324 (-48) (-72) (-36) 132 (-24) (-48) (-228) 48 60 (-68) 48 48 (-28) (-156) 48,
    scores 0 0 96 (-96) (-96) 96 0 0 0 0 96 (-96) (-96) 96 0 0,
    scores 0 0 0 0 (-84) (-44) 108 276 (-276) (-108) 44 84 0 0 0 0,
    scores (-6) 90 (-90) 6 6 (-90) 90 (-6) (-6) 90 (-90) 6 6 (-90) 90 (-6),
    scores (-318) (-42) 66 126 42 62 (-150) (-42) 234 (-42) 18 (-42) 42 22 66 (-42)]

private def p12 : RowPrice graph .first (.secondary 14 72) where
  m := m12
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

def record : Record where
  row := row
  graph := graph
  kind := .first
  primary := p0
  secondary := [⟨(1, 72), p1⟩, ⟨(2, 8), p2⟩, ⟨(3, 72), p3⟩, ⟨(4, 72), p4⟩, ⟨(5, 8), p5⟩, ⟨(6, 72), p6⟩, ⟨(9, 72), p7⟩, ⟨(10, 8), p8⟩, ⟨(11, 72), p9⟩, ⟨(12, 72), p10⟩, ⟨(13, 8), p11⟩, ⟨(14, 72), p12⟩]
  covers := Or.inr rfl

end Row005

namespace Row006

private def row : Roster.Record := Roster.records[6]

private def graph : Graph row where
  n := 5
  edge := ![(0,2), (0,2), (0,1), (0,2), (1,3), (4,3), (0,2), (2,4), (0,4), (0,4), (2,4), (0,4), (2,4), (2,4), (0,4)]
  heads := ![0, 2, 4]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16),
    scores (-40) 8 (-8) (-8) (-8) (-8) 8 8 56 8 (-8) (-8) (-8) (-8) 8 8]

private def p0 : RowPrice graph .first .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![36, 18, 13, 5, 0, 0, 0, 0, 0, 0, 5, 5, 10, 0, 0]
  weight := ![64, 36, 64, 20, 64, 56, 64, 20, 54, 46, 64, 10, 64, 36, 74]
  coeff := ![
    scores 432 (-208) (-136) 32 96 8 80 (-304) 64 (-64) (-24) 64 64 (-104) (-64) 64,
    scores 0 0 128 (-128) (-128) 128 0 0 0 0 128 (-128) (-128) 128 0 0,
    scores 0 0 0 0 (-32) (-32) (-144) 368 (-368) 144 32 32 0 0 0 0,
    scores (-120) 8 (-8) 120 120 (-8) 8 (-120) (-120) 8 (-8) 120 120 (-8) 8 (-120),
    scores (-312) 200 16 (-24) (-56) (-96) 56 56 424 (-88) (-128) (-88) (-56) (-16) 56 56]

private def p1 : RowPrice graph .first (.secondary 1 96) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![1, 12, 12, 0, 0, 25, 0, 0, 1, 0, 0, 0, 0, 1, 0]
  weight := ![14, 50, 40, 26, 40, 24, 14, 2, 14, 50, 38, 26, 38, 26, 14]
  coeff := ![
    scores 248 56 (-88) (-8) 88 8 (-136) (-168) 40 (-40) (-40) 40 40 (-40) (-40) 40,
    scores 0 0 80 (-80) (-80) 80 0 0 0 0 80 (-80) (-80) 80 0 0,
    scores 0 (-96) 0 0 (-48) (-48) 0 208 (-208) 0 48 48 0 0 96 0,
    scores (-64) 16 (-16) 64 64 (-16) 16 (-64) (-64) 16 (-16) 64 64 (-16) 16 (-64),
    scores (-184) 24 24 24 (-24) (-24) 120 24 232 24 (-72) (-72) (-24) (-24) (-72) 24]

private def p2 : RowPrice graph .first (.secondary 2 32) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![0, 3, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 24, 0]
  weight := ![25, 39, 40, 37, 36, 28, 3, 37, 36, 28, 3, 0, 25, 39, 40]
  coeff := ![
    scores 248 (-40) (-52) (-8) 88 (-28) (-40) (-168) 40 56 12 40 40 (-92) (-136) 40,
    scores (-4) 4 76 (-76) (-76) 76 4 (-4) (-4) 4 76 (-76) (-76) 76 4 (-4),
    scores 0 0 0 0 (-48) 40 96 208 (-208) (-96) (-40) 48 0 0 0 0,
    scores (-64) 8 (-8) 64 64 (-8) 8 (-64) (-64) 8 (-8) 64 64 (-8) 8 (-64),
    scores (-180) 28 (-16) 20 (-28) (-80) (-68) 28 236 28 (-40) (-76) (-28) 24 124 28]

private def p3 : RowPrice graph .first (.secondary 3 32) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![0, 3, 0, 12, 0, 0, 0, 0, 24, 0, 0, 0, 13, 0, 0]
  weight := ![37, 3, 40, 25, 36, 28, 39, 37, 0, 40, 3, 36, 25, 39, 28]
  coeff := ![
    scores 248 (-40) (-52) 88 (-8) (-28) (-40) (-168) 40 (-136) 12 40 40 (-92) 56 40,
    scores (-4) 4 76 (-76) (-76) 76 4 (-4) (-4) 4 76 (-76) (-76) 76 4 (-4),
    scores 0 96 0 (-48) 0 40 0 208 (-208) 0 (-40) 0 48 0 (-96) 0,
    scores (-64) 8 (-8) 64 64 (-8) 8 (-64) (-64) 8 (-8) 64 64 (-8) 8 (-64),
    scores (-180) (-68) (-16) (-28) 20 (-80) 28 28 236 124 (-40) (-28) (-76) 24 28 28]

private def p4 : RowPrice graph .first (.secondary 4 32) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![1, 0, 12, 0, 12, 25, 0, 0, 1, 0, 0, 0, 0, 1, 0]
  weight := ![26, 38, 40, 38, 40, 24, 2, 2, 26, 38, 38, 38, 38, 26, 2]
  coeff := ![
    scores 248 56 8 (-8) 88 (-88) (-136) (-168) 40 (-40) (-40) 40 40 (-40) (-40) 40,
    scores 0 0 80 (-80) (-80) 80 0 0 0 0 80 (-80) (-80) 80 0 0,
    scores 0 (-96) (-48) 0 (-48) 0 0 208 (-208) 0 0 48 0 48 96 0,
    scores (-64) 16 (-16) 64 64 (-16) 16 (-64) (-64) 16 (-16) 64 64 (-16) 16 (-64),
    scores (-184) 24 (-24) 24 (-24) 24 120 24 232 24 (-24) (-72) (-24) (-72) (-72) 24]

private def p5 : RowPrice graph .first (.secondary 5 32) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![0, 18, 13, 5, 0, 36, 0, 0, 0, 0, 5, 5, 10, 0, 0]
  weight := ![28, 72, 64, 56, 64, 56, 28, 20, 18, 82, 64, 46, 64, 36, 38]
  coeff := ![
    scores 432 80 (-136) 32 96 8 (-208) (-304) 64 (-64) (-24) 64 64 (-104) (-64) 64,
    scores 0 0 128 (-128) (-128) 128 0 0 0 0 128 (-128) (-128) 128 0 0,
    scores 0 (-144) 0 0 (-32) (-32) 0 368 (-368) 0 32 32 0 0 144 0,
    scores (-120) 8 (-8) 120 120 (-8) 8 (-120) (-120) 8 (-8) 120 120 (-8) 8 (-120),
    scores (-312) 56 16 (-24) (-56) (-96) 200 56 424 56 (-128) (-88) (-56) (-16) (-88) 56]

private def p6 : RowPrice graph .first (.secondary 6 96) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![0, 18, 13, 5, 0, 0, 0, 0, 36, 0, 5, 5, 10, 0, 0]
  weight := ![64, 36, 64, 20, 64, 56, 64, 56, 18, 82, 28, 46, 28, 72, 38]
  coeff := ![
    scores 432 (-64) (-136) 32 96 8 (-64) (-304) 64 (-208) (-24) 64 64 (-104) 80 64,
    scores 0 0 128 (-128) (-128) 128 0 0 0 0 128 (-128) (-128) 128 0 0,
    scores 0 144 0 0 (-32) (-32) 0 368 (-368) 0 32 32 0 0 (-144) 0,
    scores (-120) 8 (-8) 120 120 (-8) 8 (-120) (-120) 8 (-8) 120 120 (-8) 8 (-120),
    scores (-312) (-88) 16 (-24) (-56) (-96) 56 56 424 200 (-128) (-88) (-56) (-16) 56 56]

private def p7 : RowPrice graph .first (.secondary 9 96) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![1, 0, 12, 0, 0, 25, 0, 0, 1, 12, 0, 0, 0, 1, 0]
  weight := ![14, 50, 40, 26, 40, 24, 14, 14, 26, 38, 26, 38, 50, 14, 2]
  coeff := ![
    scores 248 56 (-40) (-8) 88 (-40) (-136) (-168) 40 (-40) (-88) 40 40 8 (-40) 40,
    scores 0 0 80 (-80) (-80) 80 0 0 0 0 80 (-80) (-80) 80 0 0,
    scores 0 (-96) 48 0 (-48) 0 0 208 (-208) 0 0 48 0 (-48) 96 0,
    scores (-64) 16 (-16) 64 64 (-16) 16 (-64) (-64) 16 (-16) 64 64 (-16) 16 (-64),
    scores (-184) 24 (-72) 24 (-24) (-24) 120 24 232 24 24 (-72) (-24) (-24) (-72) 24]

private def p8 : RowPrice graph .first (.secondary 10 32) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![0, 13, 0, 0, 0, 0, 0, 0, 0, 0, 12, 0, 3, 24, 0]
  weight := ![15, 49, 40, 27, 36, 28, 13, 39, 24, 16, 25, 12, 3, 37, 52]
  coeff := ![
    scores 248 (-40) (-92) 40 40 12 (-40) (-168) 40 56 (-28) (-8) 88 (-52) (-136) 40,
    scores (-4) 4 76 (-76) (-76) 76 4 (-4) (-4) 4 76 (-76) (-76) 76 4 (-4),
    scores 0 0 0 48 0 (-40) 96 208 (-208) (-96) 40 0 (-48) 0 0 0,
    scores (-64) 8 (-8) 64 64 (-8) 8 (-64) (-64) 8 (-8) 64 64 (-8) 8 (-64),
    scores (-180) 28 24 (-76) (-28) (-40) (-68) 28 236 28 (-80) 20 (-28) (-16) 124 28]

private def p9 : RowPrice graph .first (.secondary 11 32) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 12, 13, 24, 0]
  weight := ![13, 27, 40, 49, 36, 28, 15, 49, 36, 28, 15, 0, 13, 27, 40]
  coeff := ![
    scores 248 (-40) (-52) 40 40 (-28) (-40) (-168) 40 56 12 88 (-8) (-92) (-136) 40,
    scores (-4) 4 76 (-76) (-76) 76 4 (-4) (-4) 4 76 (-76) (-76) 76 4 (-4),
    scores 0 0 0 0 48 40 96 208 (-208) (-96) (-40) (-48) 0 0 0 0,
    scores (-64) 8 (-8) 64 64 (-8) 8 (-64) (-64) 8 (-8) 64 64 (-8) 8 (-64),
    scores (-180) 28 (-16) (-28) (-76) (-80) (-68) 28 236 28 (-40) (-28) 20 24 124 28]

private def p10 : RowPrice graph .first (.secondary 12 32) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![1, 0, 12, 0, 0, 25, 0, 0, 1, 0, 0, 0, 12, 1, 0]
  weight := ![26, 38, 40, 38, 40, 24, 2, 14, 14, 50, 26, 26, 50, 14, 14]
  coeff := ![
    scores 248 56 (-40) (-8) 88 (-40) (-136) (-168) 40 (-40) 8 40 40 (-88) (-40) 40,
    scores 0 0 80 (-80) (-80) 80 0 0 0 0 80 (-80) (-80) 80 0 0,
    scores 0 (-96) 0 0 (-48) 48 0 208 (-208) 0 (-48) 48 0 0 96 0,
    scores (-64) 16 (-16) 64 64 (-16) 16 (-64) (-64) 16 (-16) 64 64 (-16) 16 (-64),
    scores (-184) 24 (-24) 24 (-24) (-72) 120 24 232 24 (-24) (-72) (-24) 24 (-72) 24]

private def p11 : RowPrice graph .first (.secondary 13 32) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![0, 0, 5, 5, 10, 0, 0, 0, 0, 18, 5, 13, 0, 36, 0]
  weight := ![20, 64, 64, 64, 64, 56, 36, 72, 82, 18, 28, 38, 28, 56, 46]
  coeff := ![
    scores 432 (-64) (-24) 64 64 (-104) (-64) (-304) 64 80 (-136) 96 32 8 (-208) 64,
    scores 0 0 128 (-128) (-128) 128 0 0 0 0 128 (-128) (-128) 128 0 0,
    scores 0 0 32 0 32 0 144 368 (-368) (-144) 0 (-32) 0 (-32) 0 0,
    scores (-120) 8 (-8) 120 120 (-8) 8 (-120) (-120) 8 (-8) 120 120 (-8) 8 (-120),
    scores (-312) 56 (-128) (-56) (-88) (-16) (-88) 56 424 56 16 (-56) (-24) (-96) 200 56]

private def p12 : RowPrice graph .first (.secondary 14 96) where
  m := m12
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

def record : Record where
  row := row
  graph := graph
  kind := .first
  primary := p0
  secondary := [⟨(1, 96), p1⟩, ⟨(2, 32), p2⟩, ⟨(3, 32), p3⟩, ⟨(4, 32), p4⟩, ⟨(5, 32), p5⟩, ⟨(6, 96), p6⟩, ⟨(9, 96), p7⟩, ⟨(10, 32), p8⟩, ⟨(11, 32), p9⟩, ⟨(12, 32), p10⟩, ⟨(13, 32), p11⟩, ⟨(14, 96), p12⟩]
  covers := Or.inr rfl

end Row006

namespace Row007

private def row : Roster.Record := Roster.records[7]

private def graph : Graph row where
  n := 5
  edge := ![(0,2), (0,2), (0,1), (0,2), (3,1), (3,4), (0,2), (2,4), (0,4), (0,4), (2,4), (0,4), (2,4), (2,4), (0,4)]
  heads := ![0, 2, 4]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16),
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16,
    scores (-56) (-8) 8 8 8 8 (-8) (-8) 40 (-8) 8 8 8 8 (-8) (-8)]

private def p0 : RowPrice graph .first .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![48, 0, 15, 15, 36, 0, 0, 0, 0, 36, 43, 15, 0, 0, 0]
  weight := ![142, 94, 120, 66, 136, 160, 114, 94, 150, 30, 142, 130, 114, 66, 106]
  coeff := ![
    scores 952 (-312) 24 120 120 (-264) 72 (-712) 120 (-120) (-264) 8 232 24 (-120) 120,
    scores (-256) 256 (-16) 16 16 (-16) 256 (-256) (-256) 256 (-16) 16 16 (-16) 256 (-256),
    scores 0 0 0 112 0 0 (-192) 832 (-832) 192 0 0 (-112) 0 0 0,
    scores 296 24 (-24) (-296) (-296) (-24) 24 296 296 24 (-24) (-296) (-296) (-24) 24 296,
    scores (-992) 32 16 48 160 304 (-160) (-160) 672 (-352) 304 272 160 16 (-160) (-160)]

private def p1 : RowPrice graph .first (.secondary 1 128) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![3, 6, 0, 0, 0, 5, 0, 0, 3, 0, 6, 0, 0, 3, 0]
  weight := ![12, 20, 20, 8, 20, 12, 12, 12, 6, 14, 20, 14, 8, 12, 18]
  coeff := ![
    scores 124 (-12) (-44) 20 20 4 (-28) (-84) 20 (-20) (-20) (-4) 44 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 0 (-8) 0 24 0 (-24) 0 104 (-104) 0 24 0 (-24) 0 8 0,
    scores 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32,
    scores (-116) (-12) 36 (-12) 12 12 (-4) (-12) 92 (-12) (-12) 36 12 12 (-20) (-12)]

private def p2 : RowPrice graph .first (.secondary 2 16) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![3, 0, 6, 0, 0, 5, 0, 0, 3, 0, 0, 0, 6, 3, 0]
  weight := ![18, 14, 20, 14, 20, 12, 6, 12, 12, 20, 8, 8, 20, 12, 12]
  coeff := ![
    scores 124 (-12) (-20) (-4) 44 (-20) (-28) (-84) 20 (-20) 4 20 20 (-44) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 0 (-8) 0 0 (-24) 24 0 104 (-104) 0 (-24) 24 0 0 8 0,
    scores 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32,
    scores (-116) (-12) 12 36 12 (-12) (-4) (-12) 92 (-12) 12 (-12) 12 36 (-20) (-12)]

private def p3 : RowPrice graph .first (.secondary 3 16) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![3, 0, 0, 24, 12, 23, 0, 0, 3, 12, 0, 0, 24, 3, 0]
  weight := ![42, 38, 80, 86, 56, 72, 42, 42, 30, 50, 38, 74, 86, 42, 54]
  coeff := ![
    scores 496 0 (-32) 176 (-16) (-128) (-160) (-336) 80 (-80) (-32) 80 80 (-128) (-80) 80,
    scores (-136) 136 24 (-24) (-24) 24 136 (-136) (-136) 136 24 (-24) (-24) 24 136 (-136),
    scores 0 (-80) 0 (-96) 0 96 0 416 (-416) 0 (-96) 0 96 0 80 0,
    scores 128 16 (-16) (-128) (-128) (-16) 16 128 128 16 (-16) (-128) (-128) (-16) 16 128,
    scores (-488) (-72) 24 72 168 24 8 (-72) 344 (-72) 120 72 (-24) 120 (-152) (-72)]

private def p4 : RowPrice graph .first (.secondary 4 64) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![6, 0, 5, 3, 6, 0, 0, 0, 0, 0, 3, 3, 0, 0, 0]
  weight := ![20, 8, 12, 12, 20, 20, 12, 6, 20, 8, 18, 12, 14, 14, 12]
  coeff := ![
    scores 116 (-36) 12 4 20 (-36) 12 (-92) 12 (-12) (-12) 12 12 (-12) (-12) 12,
    scores (-32) 32 (-8) 8 8 (-8) 32 (-32) (-32) 32 (-8) 8 8 (-8) 32 (-32),
    scores 0 0 (-24) 0 (-8) 0 (-24) 104 (-104) 24 0 8 0 24 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-124) 4 20 28 20 44 (-20) (-20) 84 (-44) 20 12 20 (-4) (-20) (-20)]

private def p5 : RowPrice graph .first (.secondary 5 16) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![0, 6, 3, 3, 0, 6, 0, 0, 0, 0, 5, 3, 0, 0, 0]
  weight := ![8, 20, 12, 12, 20, 20, 12, 8, 6, 18, 20, 14, 12, 12, 14]
  coeff := ![
    scores 116 12 (-36) 12 12 12 (-36) (-92) 12 (-12) (-12) 4 20 (-12) (-12) 12,
    scores (-32) 32 (-8) 8 8 (-8) 32 (-32) (-32) 32 (-8) 8 8 (-8) 32 (-32),
    scores 0 (-24) 0 8 0 (-24) 0 104 (-104) 0 24 0 (-8) 0 24 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-124) (-20) 44 12 20 20 4 (-20) 84 (-20) (-4) 28 20 20 (-44) (-20)]

private def p6 : RowPrice graph .first (.secondary 6 16) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![0, 0, 23, 3, 12, 0, 0, 0, 24, 12, 3, 3, 24, 0, 0]
  weight := ![86, 38, 72, 42, 56, 80, 42, 66, 50, 74, 18, 54, 62, 62, 30]
  coeff := ![
    scores 488 (-72) (-24) (-8) 152 (-120) (-72) (-344) 72 (-168) (-24) 72 72 (-120) 24 72,
    scores (-128) 128 16 (-16) (-16) 16 128 (-128) (-128) 128 16 (-16) (-16) 16 128 (-128),
    scores 0 96 0 0 (-80) 96 0 416 (-416) 0 (-96) 80 0 0 (-96) 0,
    scores 136 24 (-24) (-136) (-136) (-24) 24 136 136 24 (-24) (-136) (-136) (-24) 24 136,
    scores (-496) (-176) 32 160 80 32 (-80) (-80) 336 16 128 0 80 128 (-80) (-80)]

private def p7 : RowPrice graph .first (.secondary 9 64) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![3, 0, 6, 0, 0, 3, 0, 0, 5, 6, 0, 0, 0, 3, 0]
  weight := ![14, 18, 20, 6, 20, 12, 14, 14, 18, 14, 6, 14, 18, 14, 6]
  coeff := ![
    scores 124 (-20) (-20) (-4) 44 (-20) (-20) (-84) 20 (-28) (-44) 20 20 4 (-12) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 0 8 24 0 (-24) 0 0 104 (-104) 0 0 24 0 (-24) (-8) 0,
    scores 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32,
    scores (-116) (-20) (-12) 36 12 12 (-12) (-12) 92 (-4) 36 (-12) 12 12 (-12) (-12)]

private def p8 : RowPrice graph .first (.secondary 10 16) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![3, 6, 0, 0, 0, 5, 0, 0, 3, 0, 6, 0, 0, 3, 0]
  weight := ![12, 20, 20, 8, 20, 12, 12, 12, 6, 14, 20, 14, 8, 12, 18]
  coeff := ![
    scores 124 (-12) (-44) 20 20 4 (-28) (-84) 20 (-20) (-20) (-4) 44 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 0 (-8) 0 24 0 (-24) 0 104 (-104) 0 24 0 (-24) 0 8 0,
    scores 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32,
    scores (-116) (-12) 36 (-12) 12 12 (-4) (-12) 92 (-12) (-12) 36 12 12 (-20) (-12)]

private def p9 : RowPrice graph .first (.secondary 11 16) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![3, 0, 0, 0, 0, 5, 0, 0, 3, 0, 0, 6, 6, 3, 0]
  weight := ![12, 8, 20, 20, 20, 12, 12, 18, 12, 20, 14, 8, 14, 6, 12]
  coeff := ![
    scores 124 (-12) (-20) 20 20 (-20) (-28) (-84) 20 (-20) 4 44 (-4) (-44) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 0 (-8) 0 0 24 24 0 104 (-104) 0 (-24) (-24) 0 0 8 0,
    scores 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32,
    scores (-116) (-12) 12 12 (-12) (-12) (-4) (-12) 92 (-12) 12 12 36 36 (-20) (-12)]

private def p10 : RowPrice graph .first (.secondary 12 16) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![0, 0, 5, 3, 0, 0, 0, 0, 6, 0, 3, 3, 6, 0, 0]
  weight := ![20, 8, 12, 12, 20, 20, 12, 18, 8, 20, 6, 12, 14, 14, 12]
  coeff := ![
    scores 116 (-12) (-12) 4 20 (-12) (-12) (-92) 12 (-36) 12 12 12 (-36) 12 12,
    scores (-32) 32 (-8) 8 8 (-8) 32 (-32) (-32) 32 (-8) 8 8 (-8) 32 (-32),
    scores 0 24 0 0 (-8) 24 0 104 (-104) 0 (-24) 8 0 0 (-24) 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-124) (-44) 20 28 20 (-4) (-20) (-20) 84 4 20 12 20 44 (-20) (-20)]

private def p11 : RowPrice graph .first (.secondary 13 16) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![0, 0, 5, 3, 0, 0, 0, 0, 0, 0, 3, 3, 6, 6, 0]
  weight := ![14, 14, 12, 18, 20, 20, 6, 18, 14, 14, 6, 6, 14, 14, 18]
  coeff := ![
    scores 116 (-12) (-12) 4 20 (-12) (-12) (-92) 12 12 12 12 12 (-36) (-36) 12,
    scores (-32) 32 (-8) 8 8 (-8) 32 (-32) (-32) 32 (-8) 8 8 (-8) 32 (-32),
    scores 0 0 0 0 (-8) 24 24 104 (-104) (-24) (-24) 8 0 0 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-124) (-20) 20 28 20 (-4) (-44) (-20) 84 (-20) 20 12 20 44 4 (-20)]

private def p12 : RowPrice graph .first (.secondary 14 16) where
  m := m12
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

def record : Record where
  row := row
  graph := graph
  kind := .first
  primary := p0
  secondary := [⟨(1, 128), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 16), p3⟩, ⟨(4, 64), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 64), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 16), p9⟩, ⟨(12, 16), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 16), p12⟩]
  covers := Or.inr rfl

end Row007

end Levine.Triangle.Price.Data
