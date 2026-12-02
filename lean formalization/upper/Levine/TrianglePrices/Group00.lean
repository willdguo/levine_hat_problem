import Levine.TrianglePriceRecord

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row000

private def row : Roster.Record := Roster.records[0]

private def graph : Graph row where
  n := 6
  edge := ![(2,3), (2,3), (0,1), (2,3), (0,4), (1,4), (2,3), (3,5), (2,5), (2,5), (3,5), (2,5), (3,5), (3,5), (2,5)]
  heads := ![2, 3, 5]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 16 (-16) 0 0 0 0 (-16) 16 16 (-16) 0 0 0 0 (-16) 16,
    scores 0 16 0 (-16) (-16) 0 16 0 0 16 0 (-16) (-16) 0 16 0,
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16),
    scores (-48) 0 0 0 0 0 0 0 48 0 0 0 0 0 0 0]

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
  normal := ![12, 1, 12, 0, 25, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0]
  weight := ![50, 14, 40, 26, 24, 40, 14, 2, 50, 14, 38, 26, 26, 38, 14]
  coeff := ![
    scores 64 (-64) (-16) 16 16 (-16) (-64) 64 64 (-64) (-16) 16 16 (-16) (-64) 64,
    scores 0 80 0 (-80) (-80) 0 80 0 0 80 0 (-80) (-80) 0 80 0,
    scores 208 (-48) 96 (-48) 48 (-96) 48 (-208) 0 0 0 0 0 0 0 0,
    scores 0 0 (-96) 0 (-48) 0 (-48) 208 (-208) 48 0 48 0 96 0 0,
    scores (-64) (-16) 16 64 64 16 (-16) (-64) (-64) (-16) 16 64 64 16 (-16) (-64),
    scores (-208) 48 0 48 0 96 0 0 208 (-48) 0 (-48) 0 (-96) 0 0]

private def p1 : RowPrice graph .first (.secondary 1 32) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![5, 36, 5, 5, 0, 13, 0, 0, 5, 0, 5, 13, 0, 5, 0]
  weight := ![20, 64, 64, 36, 56, 64, 64, 28, 28, 72, 72, 28, 28, 56, 56]
  coeff := ![
    scores 120 (-120) (-8) 8 8 (-8) (-120) 120 120 (-120) (-8) 8 8 (-8) (-120) 120,
    scores 0 128 0 (-128) (-128) 0 128 0 0 128 0 (-128) (-128) 0 128 0,
    scores 368 32 (-144) 0 0 144 (-32) (-368) 0 0 0 32 (-32) 0 0 0,
    scores 0 (-32) 0 0 32 (-144) 0 368 (-368) 0 144 (-32) 0 0 32 0,
    scores (-120) (-8) 8 120 120 8 (-8) (-120) (-120) (-8) 8 120 120 8 (-8) (-120),
    scores (-368) 0 144 0 (-32) 0 32 0 368 0 (-144) 0 32 0 (-32) 0]

private def p2 : RowPrice graph .first (.secondary 2 96) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![12, 1, 12, 0, 25, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0]
  weight := ![50, 14, 40, 26, 24, 40, 14, 2, 50, 14, 38, 26, 26, 38, 14]
  coeff := ![
    scores 64 (-64) (-16) 16 16 (-16) (-64) 64 64 (-64) (-16) 16 16 (-16) (-64) 64,
    scores 0 80 0 (-80) (-80) 0 80 0 0 80 0 (-80) (-80) 0 80 0,
    scores 208 (-48) 96 (-48) 48 (-96) 48 (-208) 0 0 0 0 0 0 0 0,
    scores 0 0 (-96) 0 (-48) 0 (-48) 208 (-208) 48 0 48 0 96 0 0,
    scores (-64) (-16) 16 64 64 16 (-16) (-64) (-64) (-16) 16 64 64 16 (-16) (-64),
    scores (-208) 48 0 48 0 96 0 0 208 (-48) 0 (-48) 0 (-96) 0 0]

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
  normal := ![0, 25, 0, 12, 1, 12, 0, 0, 0, 1, 0, 0, 1, 0, 0]
  weight := ![2, 38, 40, 26, 24, 40, 38, 2, 2, 38, 38, 26, 26, 38, 38]
  coeff := ![
    scores 64 (-64) (-16) 16 16 (-16) (-64) 64 64 (-64) (-16) 16 16 (-16) (-64) 64,
    scores 0 80 0 (-80) (-80) 0 80 0 0 80 0 (-80) (-80) 0 80 0,
    scores 208 48 (-96) 48 (-48) 96 (-48) (-208) 0 0 0 0 0 0 0 0,
    scores 0 (-48) 0 (-48) 0 (-96) 0 208 (-208) 0 96 0 48 0 48 0,
    scores (-64) (-16) 16 64 64 16 (-16) (-64) (-64) (-16) 16 64 64 16 (-16) (-64),
    scores (-208) 0 96 0 48 0 48 0 208 0 (-96) 0 (-48) 0 (-48) 0]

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
  normal := ![5, 0, 13, 5, 36, 5, 0, 0, 13, 0, 5, 5, 0, 5, 0]
  weight := ![72, 28, 64, 56, 56, 64, 28, 28, 64, 36, 56, 64, 28, 72, 20]
  coeff := ![
    scores 120 (-120) (-8) 8 8 (-8) (-120) 120 120 (-120) (-8) 8 8 (-8) (-120) 120,
    scores 0 128 0 (-128) (-128) 0 128 0 0 128 0 (-128) (-128) 0 128 0,
    scores 368 0 144 (-32) 32 (-144) 0 (-368) 0 (-32) 0 0 0 0 32 0,
    scores 0 32 (-144) 0 (-32) 0 0 368 (-368) 0 0 32 0 144 (-32) 0,
    scores (-120) (-8) 8 120 120 8 (-8) (-120) (-120) (-8) 8 120 120 8 (-8) (-120),
    scores (-368) (-32) 0 32 0 144 0 0 368 32 0 (-32) 0 (-144) 0 0]

private def p5 : RowPrice graph .first (.secondary 5 96) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![0, 25, 12, 0, 1, 12, 0, 0, 0, 1, 0, 0, 1, 0, 0]
  weight := ![14, 50, 40, 14, 24, 40, 26, 2, 14, 50, 38, 14, 26, 38, 26]
  coeff := ![
    scores 64 (-64) (-16) 16 16 (-16) (-64) 64 64 (-64) (-16) 16 16 (-16) (-64) 64,
    scores 0 80 0 (-80) (-80) 0 80 0 0 80 0 (-80) (-80) 0 80 0,
    scores 208 48 (-96) (-48) 48 96 (-48) (-208) 0 0 0 0 0 0 0 0,
    scores 0 (-48) 0 0 (-48) (-96) 0 208 (-208) 0 96 48 0 0 48 0,
    scores (-64) (-16) 16 64 64 16 (-16) (-64) (-64) (-16) 16 64 64 16 (-16) (-64),
    scores (-208) 0 96 48 0 0 48 0 208 0 (-96) (-48) 0 0 (-48) 0]

private def p6 : RowPrice graph .first (.secondary 6 32) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![0, 0, 23, 3, 48, 0, 0, 0, 24, 0, 3, 3, 0, 0, 0]
  weight := ![98, 26, 72, 54, 56, 80, 30, 30, 74, 50, 54, 78, 26, 98, 6]
  coeff := ![
    scores 128 (-128) (-16) 16 16 (-16) (-128) 128 128 (-128) (-16) 16 16 (-16) (-128) 128,
    scores 8 152 (-8) (-152) (-152) (-8) 152 8 8 152 (-8) (-152) (-152) (-8) 152 8,
    scores 416 0 192 (-80) 80 (-192) 0 (-416) 0 (-96) 0 0 0 0 96 0,
    scores 0 96 (-192) 0 (-80) 0 0 416 (-416) 0 0 80 0 192 (-96) 0,
    scores (-136) (-24) 24 136 136 24 (-24) (-136) (-136) (-24) 24 136 136 24 (-24) (-136),
    scores (-416) (-96) 0 80 0 192 0 0 416 96 0 (-80) 0 (-192) 0 0]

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
  normal := ![13, 0, 5, 5, 0, 5, 0, 0, 5, 36, 13, 5, 0, 5, 0]
  weight := ![36, 64, 64, 20, 56, 64, 64, 64, 64, 20, 36, 64, 64, 20, 36]
  coeff := ![
    scores 120 (-120) (-8) 8 8 (-8) (-120) 120 120 (-120) (-8) 8 8 (-8) (-120) 120,
    scores 0 128 0 (-128) (-128) 0 128 0 0 128 0 (-128) (-128) 0 128 0,
    scores 368 (-32) 0 0 0 0 32 (-368) 0 0 (-144) (-32) 32 144 0 0,
    scores 0 0 144 32 0 0 (-32) 368 (-368) 32 0 0 (-32) (-144) 0 0,
    scores (-120) (-8) 8 120 120 8 (-8) (-120) (-120) (-8) 8 120 120 8 (-8) (-120),
    scores (-368) 32 (-144) (-32) 0 0 0 0 368 (-32) 144 32 0 0 0 0]

private def p8 : RowPrice graph .first (.secondary 10 96) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![0, 25, 0, 0, 1, 12, 0, 0, 0, 1, 12, 0, 1, 0, 0]
  weight := ![14, 50, 40, 14, 24, 40, 26, 14, 2, 38, 50, 26, 14, 26, 38]
  coeff := ![
    scores 64 (-64) (-16) 16 16 (-16) (-64) 64 64 (-64) (-16) 16 16 (-16) (-64) 64,
    scores 0 80 0 (-80) (-80) 0 80 0 0 80 0 (-80) (-80) 0 80 0,
    scores 208 48 (-96) 0 0 96 (-48) (-208) 0 0 0 (-48) 48 0 0 0,
    scores 0 (-48) 0 48 0 (-96) 0 208 (-208) 0 96 0 (-48) 0 48 0,
    scores (-64) (-16) 16 64 64 16 (-16) (-64) (-64) (-16) 16 64 64 16 (-16) (-64),
    scores (-208) 0 96 (-48) 0 0 48 0 208 0 (-96) 48 0 0 (-48) 0]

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
  normal := ![3, 48, 0, 0, 0, 23, 0, 0, 3, 0, 0, 24, 0, 3, 0]
  weight := ![6, 74, 80, 50, 56, 72, 78, 30, 30, 98, 98, 26, 26, 54, 54]
  coeff := ![
    scores 136 (-136) (-24) 24 24 (-24) (-136) 136 136 (-136) (-24) 24 24 (-24) (-136) 136,
    scores (-8) 152 8 (-152) (-152) 8 152 (-8) (-8) 152 8 (-152) (-152) 8 152 (-8),
    scores 416 80 (-192) 0 0 192 (-80) (-416) 0 0 0 96 (-96) 0 0 0,
    scores 0 (-80) 0 0 96 (-192) 0 416 (-416) 0 192 (-96) 0 0 80 0,
    scores (-128) (-16) 16 128 128 16 (-16) (-128) (-128) (-16) 16 128 128 16 (-16) (-128),
    scores (-416) 0 192 0 (-96) 0 80 0 416 0 (-192) 0 96 0 (-80) 0]

private def p10 : RowPrice graph .first (.secondary 12 64) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![13, 0, 13, 5, 0, 5, 0, 0, 5, 0, 5, 5, 36, 5, 0]
  weight := ![72, 28, 64, 56, 56, 64, 28, 56, 36, 64, 28, 20, 72, 28, 64]
  coeff := ![
    scores 120 (-120) (-8) 8 8 (-8) (-120) 120 120 (-120) (-8) 8 8 (-8) (-120) 120,
    scores 0 128 0 (-128) (-128) 0 128 0 0 128 0 (-128) (-128) 0 128 0,
    scores 368 (-32) 0 (-32) 32 0 32 (-368) 0 0 144 0 0 (-144) 0 0,
    scores 0 0 0 0 (-32) 144 (-32) 368 (-368) 32 (-144) 32 0 0 0 0,
    scores (-120) (-8) 8 120 120 8 (-8) (-120) (-120) (-8) 8 120 120 8 (-8) (-120),
    scores (-368) 32 0 32 0 (-144) 0 0 368 (-32) 0 (-32) 0 144 0 0]

private def p11 : RowPrice graph .first (.secondary 13 96) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![0, 1, 12, 0, 25, 0, 0, 0, 0, 1, 0, 0, 1, 12, 0]
  weight := ![38, 26, 40, 38, 24, 40, 2, 14, 50, 14, 26, 26, 14, 50, 14]
  coeff := ![
    scores 64 (-64) (-16) 16 16 (-16) (-64) 64 64 (-64) (-16) 16 16 (-16) (-64) 64,
    scores 0 80 0 (-80) (-80) 0 80 0 0 80 0 (-80) (-80) 0 80 0,
    scores 208 0 96 (-48) 48 (-96) 0 (-208) 0 48 0 0 0 0 (-48) 0,
    scores 0 0 (-96) 0 (-48) 0 48 208 (-208) (-48) 0 48 0 96 0 0,
    scores (-64) (-16) 16 64 64 16 (-16) (-64) (-64) (-16) 16 64 64 16 (-16) (-64),
    scores (-208) 0 0 48 0 96 (-48) 0 208 0 0 (-48) 0 (-96) 48 0]

private def p12 : RowPrice graph .first (.secondary 14 32) where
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
  secondary := [⟨(1, 32), p1⟩, ⟨(2, 96), p2⟩, ⟨(3, 32), p3⟩, ⟨(4, 32), p4⟩, ⟨(5, 96), p5⟩, ⟨(6, 32), p6⟩, ⟨(9, 64), p7⟩, ⟨(10, 96), p8⟩, ⟨(11, 32), p9⟩, ⟨(12, 64), p10⟩, ⟨(13, 96), p11⟩, ⟨(14, 32), p12⟩]
  covers := Or.inr rfl

end Row000

namespace Row001

private def row : Roster.Record := Roster.records[1]

private def graph : Graph row where
  n := 6
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,0), (1,4), (2,3), (3,5), (2,5), (2,5), (3,5), (2,5), (3,5), (3,5), (2,5)]
  heads := ![2, 3, 5]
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
    scores 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0,
    scores (-48) 0 0 0 0 0 0 0 48 0 0 0 0 0 0 0]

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
  normal := ![9, 7, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![16, 14, 16, 0, 16, 14, 16, 0, 16, 14, 16, 0, 16, 14, 16]
  coeff := ![
    scores 0 0 (-32) 32 32 (-32) 0 0 0 0 (-32) 32 32 (-32) 0 0,
    scores (-2) 30 2 (-30) (-30) 2 30 (-2) (-2) 30 2 (-30) (-30) 2 30 (-2),
    scores 92 (-36) (-28) (-28) 28 28 36 (-92) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 (-28) (-28) (-36) 92 (-92) 36 28 28 0 0 0 0,
    scores 2 (-30) 30 (-2) (-2) 30 (-30) 2 2 (-30) 30 (-2) (-2) 30 (-30) 2,
    scores (-92) 36 28 28 0 0 0 0 92 (-36) (-28) (-28) 0 0 0 0]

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
  normal := ![0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 0, 7, 0]
  weight := ![7, 23, 16, 7, 14, 16, 9, 14, 7, 9, 16, 7, 0, 16, 23]
  coeff := ![
    scores 2 (-2) (-30) 30 30 (-30) (-2) 2 2 (-2) (-30) 30 30 (-30) (-2) 2,
    scores 0 32 0 (-32) (-32) 0 32 0 0 32 0 (-32) (-32) 0 32 0,
    scores 92 0 (-36) 0 0 36 0 (-92) 0 28 0 (-28) 28 0 (-28) 0,
    scores 0 0 0 28 0 (-36) 28 92 (-92) (-28) 36 0 (-28) 0 0 0,
    scores (-2) (-30) 30 2 2 30 (-30) (-2) (-2) (-30) 30 2 2 30 (-30) (-2),
    scores (-92) 0 36 (-28) 0 0 (-28) 0 92 0 (-36) 28 0 0 28 0]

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
  normal := ![0, 0, 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 7, 0]
  weight := ![16, 16, 14, 14, 16, 16, 0, 14, 16, 16, 0, 0, 16, 16, 14]
  coeff := ![
    scores (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2),
    scores 2 30 (-2) (-30) (-30) (-2) 30 2 2 30 (-2) (-30) (-30) (-2) 30 2,
    scores 92 0 0 (-36) 36 0 0 (-92) 0 28 28 0 0 (-28) (-28) 0,
    scores 0 0 0 0 (-36) 28 28 92 (-92) (-28) (-28) 36 0 0 0 0,
    scores 0 (-32) 32 0 0 32 (-32) 0 0 (-32) 32 0 0 32 (-32) 0,
    scores (-92) 0 0 36 0 (-28) (-28) 0 92 0 0 (-36) 0 28 28 0]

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
  normal := ![7, 0, 0, 9, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![14, 0, 14, 16, 16, 16, 16, 0, 14, 0, 14, 16, 16, 16, 16]
  coeff := ![
    scores (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2),
    scores 2 30 (-2) (-30) (-30) (-2) 30 2 2 30 (-2) (-30) (-30) (-2) 30 2,
    scores 92 (-28) 28 36 (-36) (-28) 28 (-92) 0 0 0 0 0 0 0 0,
    scores 0 0 (-28) (-36) 0 0 (-28) 92 (-92) 28 0 0 36 28 0 0,
    scores 0 (-32) 32 0 0 32 (-32) 0 0 (-32) 32 0 0 32 (-32) 0,
    scores (-92) 28 0 0 36 28 0 0 92 (-28) 0 0 (-36) (-28) 0 0]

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
    scores (-2) (-30) 30 2 2 30 (-30) (-2) (-2) (-30) 30 2 2 30 (-30) (-2),
    scores (-92) 28 0 28 0 36 0 0 92 (-28) 0 (-28) 0 (-36) 0 0]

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
  normal := ![0, 0, 7, 0, 0, 9, 0, 0, 0, 7, 0, 0, 0, 0, 0]
  weight := ![7, 23, 16, 9, 16, 14, 7, 7, 14, 16, 9, 16, 23, 7, 0]
  coeff := ![
    scores 0 0 (-32) 32 32 (-32) 0 0 0 0 (-32) 32 32 (-32) 0 0,
    scores (-2) 30 2 (-30) (-30) 2 30 (-2) (-2) 30 2 (-30) (-30) 2 30 (-2),
    scores 92 36 0 (-28) 28 0 (-36) (-92) 0 0 (-28) 0 0 28 0 0,
    scores 0 (-36) 28 0 (-28) 0 0 92 (-92) 0 0 28 0 (-28) 36 0,
    scores 2 (-30) 30 (-2) (-2) 30 (-30) 2 2 (-30) 30 (-2) (-2) 30 (-30) 2,
    scores (-92) 0 (-28) 28 0 0 36 0 92 0 28 (-28) 0 0 (-36) 0]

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
  normal := ![0, 7, 0, 0, 0, 0, 0, 0, 9, 0, 7, 0, 0, 0, 0]
  weight := ![16, 14, 16, 0, 16, 14, 16, 16, 0, 16, 14, 16, 0, 16, 14]
  coeff := ![
    scores 0 0 (-32) 32 32 (-32) 0 0 0 0 (-32) 32 32 (-32) 0 0,
    scores (-2) 30 2 (-30) (-30) 2 30 (-2) (-2) 30 2 (-30) (-30) 2 30 (-2),
    scores 92 0 (-28) 0 0 28 0 (-92) 0 (-36) 0 (-28) 28 0 36 0,
    scores 0 36 0 28 0 (-28) 0 92 (-92) 0 28 0 (-28) 0 (-36) 0,
    scores 2 (-30) 30 (-2) (-2) 30 (-30) 2 2 (-30) 30 (-2) (-2) 30 (-30) 2,
    scores (-92) (-36) 28 (-28) 0 0 0 0 92 36 (-28) 28 0 0 0 0]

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
  normal := ![0, 0, 0, 0, 0, 0, 0, 0, 7, 9, 7, 0, 0, 0, 0]
  weight := ![14, 16, 16, 0, 14, 16, 16, 23, 9, 7, 7, 23, 9, 7, 7]
  coeff := ![
    scores 2 (-2) (-30) 30 30 (-30) (-2) 2 2 (-2) (-30) 30 30 (-30) (-2) 2,
    scores 0 32 0 (-32) (-32) 0 32 0 0 32 0 (-32) (-32) 0 32 0,
    scores 92 0 0 0 0 0 0 (-92) 0 (-28) (-36) (-28) 28 36 28 0,
    scores 0 28 36 28 0 0 0 92 (-92) 0 0 0 (-28) (-36) (-28) 0,
    scores (-2) (-30) 30 2 2 30 (-30) (-2) (-2) (-30) 30 2 2 30 (-30) (-2),
    scores (-92) (-28) (-36) (-28) 0 0 0 0 92 28 36 28 0 0 0 0]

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
  normal := ![7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, 7, 0, 0]
  weight := ![23, 9, 14, 7, 16, 16, 7, 16, 7, 7, 16, 9, 14, 0, 23]
  coeff := ![
    scores (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2),
    scores 2 30 (-2) (-30) (-30) (-2) 30 2 2 30 (-2) (-30) (-30) (-2) 30 2,
    scores 92 (-28) 0 0 0 0 28 (-92) 0 0 28 (-36) 36 (-28) 0 0,
    scores 0 0 0 36 0 28 (-28) 92 (-92) 28 (-28) 0 (-36) 0 0 0,
    scores 0 (-32) 32 0 0 32 (-32) 0 0 (-32) 32 0 0 32 (-32) 0,
    scores (-92) 28 0 (-36) 0 (-28) 0 0 92 (-28) 0 36 0 28 0 0]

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
  normal := ![7, 0, 0, 0, 0, 0, 0, 0, 0, 7, 0, 9, 0, 0, 0]
  weight := ![7, 7, 14, 9, 16, 16, 23, 16, 23, 9, 16, 7, 14, 0, 7]
  coeff := ![
    scores (-2) 2 (-30) 30 30 (-30) 2 (-2) (-2) 2 (-30) 30 30 (-30) 2 (-2),
    scores 2 30 (-2) (-30) (-30) (-2) 30 2 2 30 (-2) (-30) (-30) (-2) 30 2,
    scores 92 (-28) 0 0 0 0 28 (-92) 0 0 (-28) 36 (-36) 28 0 0,
    scores 0 0 28 0 36 0 (-28) 92 (-92) 28 0 (-36) 0 (-28) 0 0,
    scores 0 (-32) 32 0 0 32 (-32) 0 0 (-32) 32 0 0 32 (-32) 0,
    scores (-92) 28 (-28) 0 (-36) 0 0 0 92 (-28) 28 0 36 0 0 0]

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
  normal := ![0, 0, 7, 0, 0, 0, 0, 0, 7, 0, 0, 0, 9, 0, 0]
  weight := ![23, 7, 16, 9, 14, 16, 7, 16, 7, 23, 0, 7, 16, 14, 9]
  coeff := ![
    scores 2 (-2) (-30) 30 30 (-30) (-2) 2 2 (-2) (-30) 30 30 (-30) (-2) 2,
    scores 0 32 0 (-32) (-32) 0 32 0 0 32 0 (-32) (-32) 0 32 0,
    scores 92 0 0 (-28) 28 0 0 (-92) 0 (-28) 36 0 0 (-36) 28 0,
    scores 0 28 0 0 (-28) 36 0 92 (-92) 0 (-36) 28 0 0 (-28) 0,
    scores (-2) (-30) 30 2 2 30 (-30) (-2) (-2) (-30) 30 2 2 30 (-30) (-2),
    scores (-92) (-28) 0 28 0 (-36) 0 0 92 28 0 (-28) 0 36 0 0]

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
    scores 2 (-30) 30 (-2) (-2) 30 (-30) 2 2 (-30) 30 (-2) (-2) 30 (-30) 2,
    scores (-92) 0 28 28 0 0 (-36) 0 92 0 (-28) (-28) 0 0 36 0]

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

end Row001

namespace Row002

private def row : Roster.Record := Roster.records[2]

private def graph : Graph row where
  n := 5
  edge := ![(2,3), (2,3), (0,1), (2,3), (0,4), (1,4), (2,3), (3,4), (2,4), (2,4), (3,4), (2,4), (3,4), (3,4), (2,4)]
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
    scores 16 (-16) 0 0 0 0 (-16) 16 16 (-16) 0 0 0 0 (-16) 16,
    scores 0 16 0 (-16) (-16) 0 16 0 0 16 0 (-16) (-16) 0 16 0,
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-64) 0 0 16 16 0 0 (-16) 32 0 0 16 16 0 0 (-16)]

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
  normal := ![12, 4, 9, 9, 0, 0, 0, 0, 0, 0, 9, 9, 0, 0, 0]
  weight := ![30, 22, 16, 18, 48, 40, 34, 18, 30, 22, 34, 18, 30, 22, 34]
  coeff := ![
    scores 64 (-64) 32 (-32) (-32) 32 (-64) 64 64 (-64) 32 (-32) (-32) 32 (-64) 64,
    scores 24 56 (-24) (-56) (-56) (-24) 56 24 24 56 (-24) (-56) (-56) (-24) 56 24,
    scores 208 (-48) (-16) 0 0 16 48 (-208) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 (-16) (-48) 208 (-208) 48 16 0 0 0 0 0,
    scores (-296) 56 8 88 88 (-8) 8 (-88) 120 (-40) (-24) 88 88 (-8) 8 (-88)]

private def p1 : RowPrice graph .first (.secondary 1 32) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![5, 36, 13, 5, 0, 5, 0, 0, 13, 0, 5, 5, 0, 5, 0]
  weight := ![36, 64, 64, 20, 56, 64, 64, 28, 28, 72, 56, 28, 28, 72, 56]
  coeff := ![
    scores 120 (-120) (-8) 8 8 (-8) (-120) 120 120 (-120) (-8) 8 8 (-8) (-120) 120,
    scores 0 128 0 (-128) (-128) 0 128 0 0 128 0 (-128) (-128) 0 128 0,
    scores 368 0 (-144) (-32) 32 144 0 (-368) 0 (-32) 0 0 0 0 32 0,
    scores 0 32 0 0 (-32) (-144) 0 368 (-368) 0 144 32 0 0 (-32) 0,
    scores (-488) (-40) 152 152 120 8 (-8) (-120) 248 24 (-136) 88 120 8 (-8) (-120)]

private def p2 : RowPrice graph .first (.secondary 2 96) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![9, 0, 12, 0, 0, 9, 0, 0, 9, 0, 0, 0, 4, 9, 0]
  weight := ![34, 30, 40, 22, 48, 16, 18, 22, 30, 34, 18, 18, 34, 30, 22]
  coeff := ![
    scores 88 (-88) 8 (-8) (-8) 8 (-88) 88 88 (-88) 8 (-8) (-8) 8 (-88) 88,
    scores (-24) 56 24 (-56) (-56) 24 56 (-24) (-24) 56 24 (-56) (-56) 24 56 (-24),
    scores 208 0 0 (-48) 48 0 0 (-208) 0 0 16 0 0 (-16) 0 0,
    scores 0 0 0 0 (-48) 16 0 208 (-208) 0 (-16) 48 0 0 0 0,
    scores (-272) 32 (-32) 112 64 (-48) 32 (-64) 144 32 (-32) 16 64 (-16) 32 (-64)]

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
  normal := ![9, 0, 0, 12, 4, 9, 0, 0, 9, 0, 0, 0, 0, 9, 0]
  weight := ![22, 18, 40, 34, 48, 16, 30, 18, 22, 18, 22, 34, 30, 34, 30]
  coeff := ![
    scores 88 (-88) 8 (-8) (-8) 8 (-88) 88 88 (-88) 8 (-8) (-8) 8 (-88) 88,
    scores (-24) 56 24 (-56) (-56) 24 56 (-24) (-24) 56 24 (-56) (-56) 24 56 (-24),
    scores 208 0 16 48 (-48) (-16) 0 (-208) 0 0 0 0 0 0 0 0,
    scores 0 0 (-16) (-48) 0 0 0 208 (-208) 0 0 0 48 16 0 0,
    scores (-272) 32 (-32) 64 112 (-16) 32 (-64) 144 32 (-32) 64 16 (-48) 32 (-64)]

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
  normal := ![13, 0, 13, 5, 36, 5, 0, 0, 5, 0, 5, 5, 0, 5, 0]
  weight := ![72, 28, 64, 56, 56, 64, 28, 20, 72, 28, 64, 56, 36, 64, 28]
  coeff := ![
    scores 120 (-120) (-8) 8 8 (-8) (-120) 120 120 (-120) (-8) 8 8 (-8) (-120) 120,
    scores 0 128 0 (-128) (-128) 0 128 0 0 128 0 (-128) (-128) 0 128 0,
    scores 368 (-32) 144 (-32) 32 (-144) 32 (-368) 0 0 0 0 0 0 0 0,
    scores 0 0 (-144) 0 (-32) 0 (-32) 368 (-368) 32 0 32 0 144 0 0,
    scores (-488) 24 8 152 120 152 (-8) (-120) 248 (-40) 8 88 120 (-136) (-8) (-120)]

private def p5 : RowPrice graph .first (.secondary 5 96) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![0, 4, 9, 9, 0, 12, 0, 0, 0, 0, 9, 9, 0, 0, 0]
  weight := ![18, 34, 16, 30, 48, 40, 22, 18, 18, 34, 34, 30, 30, 22, 22]
  coeff := ![
    scores 64 (-64) 32 (-32) (-32) 32 (-64) 64 64 (-64) 32 (-32) (-32) 32 (-64) 64,
    scores 24 56 (-24) (-56) (-56) (-24) 56 24 24 56 (-24) (-56) (-56) (-24) 56 24,
    scores 208 48 (-16) 0 0 16 (-48) (-208) 0 0 0 0 0 0 0 0,
    scores 0 (-48) 0 0 0 (-16) 0 208 (-208) 0 16 0 0 0 48 0,
    scores (-296) 8 8 88 88 (-8) 56 (-88) 120 8 (-24) 88 88 (-8) (-40) (-88)]

private def p6 : RowPrice graph .first (.secondary 6 32) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![0, 0, 23, 3, 48, 0, 0, 0, 24, 0, 3, 3, 0, 0, 0]
  weight := ![98, 26, 72, 54, 56, 80, 30, 30, 74, 50, 54, 78, 26, 98, 6]
  coeff := ![
    scores 128 (-128) (-16) 16 16 (-16) (-128) 128 128 (-128) (-16) 16 16 (-16) (-128) 128,
    scores 8 152 (-8) (-152) (-152) (-8) 152 8 8 152 (-8) (-152) (-152) (-8) 152 8,
    scores 416 0 192 (-80) 80 (-192) 0 (-416) 0 (-96) 0 0 0 0 96 0,
    scores 0 96 (-192) 0 (-80) 0 0 416 (-416) 0 0 80 0 192 (-96) 0,
    scores (-552) (-120) 24 216 136 216 (-24) (-136) 280 72 24 56 136 (-168) (-24) (-136)]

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
  normal := ![5, 0, 13, 5, 0, 5, 0, 0, 13, 36, 5, 5, 0, 5, 0]
  weight := ![36, 64, 64, 20, 56, 64, 64, 64, 64, 36, 20, 64, 64, 36, 20]
  coeff := ![
    scores 120 (-120) (-8) 8 8 (-8) (-120) 120 120 (-120) (-8) 8 8 (-8) (-120) 120,
    scores 0 128 0 (-128) (-128) 0 128 0 0 128 0 (-128) (-128) 0 128 0,
    scores 368 0 0 (-32) 32 0 0 (-368) 0 (-32) (-144) 0 0 144 32 0,
    scores 0 32 144 0 (-32) 0 0 368 (-368) 0 0 32 0 (-144) (-32) 0,
    scores (-488) (-40) (-136) 152 120 8 (-8) (-120) 248 24 152 88 120 8 (-8) (-120)]

private def p8 : RowPrice graph .first (.secondary 10 96) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![9, 0, 0, 0, 4, 9, 0, 0, 9, 0, 12, 0, 0, 9, 0]
  weight := ![34, 30, 40, 22, 48, 16, 18, 30, 22, 18, 34, 34, 18, 22, 30]
  coeff := ![
    scores 88 (-88) 8 (-8) (-8) 8 (-88) 88 88 (-88) 8 (-8) (-8) 8 (-88) 88,
    scores (-24) 56 24 (-56) (-56) 24 56 (-24) (-24) 56 24 (-56) (-56) 24 56 (-24),
    scores 208 0 16 0 0 (-16) 0 (-208) 0 0 0 (-48) 48 0 0 0,
    scores 0 0 (-16) 48 0 0 0 208 (-208) 0 0 0 (-48) 16 0 0,
    scores (-272) 32 (-32) 16 64 (-16) 32 (-64) 144 32 (-32) 112 64 (-48) 32 (-64)]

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
  normal := ![9, 0, 0, 0, 4, 9, 0, 0, 9, 0, 0, 12, 0, 9, 0]
  weight := ![22, 18, 40, 34, 48, 16, 30, 30, 34, 30, 34, 22, 18, 22, 18]
  coeff := ![
    scores 88 (-88) 8 (-8) (-8) 8 (-88) 88 88 (-88) 8 (-8) (-8) 8 (-88) 88,
    scores (-24) 56 24 (-56) (-56) 24 56 (-24) (-24) 56 24 (-56) (-56) 24 56 (-24),
    scores 208 0 16 0 0 (-16) 0 (-208) 0 0 0 48 (-48) 0 0 0,
    scores 0 0 (-16) 0 48 0 0 208 (-208) 0 0 (-48) 0 16 0 0,
    scores (-272) 32 (-32) 64 16 (-16) 32 (-64) 144 32 (-32) 64 112 (-48) 32 (-64)]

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
  normal := ![13, 0, 5, 13, 0, 5, 0, 0, 5, 0, 5, 5, 36, 5, 0]
  weight := ![64, 20, 64, 64, 56, 64, 36, 56, 28, 56, 28, 28, 72, 28, 72]
  coeff := ![
    scores 120 (-120) (-8) 8 8 (-8) (-120) 120 120 (-120) (-8) 8 8 (-8) (-120) 120,
    scores 0 128 0 (-128) (-128) 0 128 0 0 128 0 (-128) (-128) 0 128 0,
    scores 368 (-32) 0 32 (-32) 0 32 (-368) 0 0 144 0 0 (-144) 0 0,
    scores 0 0 0 (-32) 0 144 (-32) 368 (-368) 32 (-144) 0 32 0 0 0,
    scores (-488) 24 8 120 152 (-136) (-8) (-120) 248 (-40) 8 120 88 152 (-8) (-120)]

private def p11 : RowPrice graph .first (.secondary 13 96) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![0, 4, 9, 9, 0, 0, 0, 0, 0, 0, 9, 9, 0, 12, 0]
  weight := ![18, 34, 16, 30, 48, 40, 22, 30, 30, 22, 22, 18, 18, 34, 34]
  coeff := ![
    scores 64 (-64) 32 (-32) (-32) 32 (-64) 64 64 (-64) 32 (-32) (-32) 32 (-64) 64,
    scores 24 56 (-24) (-56) (-56) (-24) 56 24 24 56 (-24) (-56) (-56) (-24) 56 24,
    scores 208 0 (-16) 0 0 16 0 (-208) 0 48 0 0 0 0 (-48) 0,
    scores 0 0 0 0 0 (-16) 48 208 (-208) (-48) 16 0 0 0 0 0,
    scores (-296) 8 8 88 88 (-8) (-40) (-88) 120 8 (-24) 88 88 (-8) 56 (-88)]

private def p12 : RowPrice graph .first (.secondary 14 32) where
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
  secondary := [⟨(1, 32), p1⟩, ⟨(2, 96), p2⟩, ⟨(3, 32), p3⟩, ⟨(4, 32), p4⟩, ⟨(5, 96), p5⟩, ⟨(6, 32), p6⟩, ⟨(9, 64), p7⟩, ⟨(10, 96), p8⟩, ⟨(11, 32), p9⟩, ⟨(12, 32), p10⟩, ⟨(13, 96), p11⟩, ⟨(14, 32), p12⟩]
  covers := Or.inr rfl

end Row002

namespace Row003

private def row : Roster.Record := Roster.records[3]

private def graph : Graph row where
  n := 5
  edge := ![(2,3), (2,3), (0,1), (2,3), (0,4), (4,1), (2,3), (3,4), (2,4), (2,4), (3,4), (2,4), (3,4), (3,4), (2,4)]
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
    scores 16 (-16) 0 0 0 0 (-16) 16 16 (-16) 0 0 0 0 (-16) 16,
    scores (-16) 0 16 0 0 16 0 (-16) (-16) 0 16 0 0 16 0 (-16),
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-48) 16 (-16) 0 0 (-16) 16 0 48 16 (-16) 0 0 (-16) 16 0]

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
  normal := ![12, 9, 0, 0, 9, 0, 0, 0, 0, 9, 4, 0, 9, 0, 0]
  weight := ![34, 22, 48, 18, 16, 40, 30, 22, 30, 18, 34, 22, 30, 18, 34]
  coeff := ![
    scores 64 (-64) (-32) 32 32 (-32) (-64) 64 64 (-64) (-32) 32 32 (-32) (-64) 64,
    scores (-88) 8 88 (-8) (-8) 88 8 (-88) (-88) 8 88 (-8) (-8) 88 8 (-88),
    scores 208 (-48) 0 0 0 0 48 (-208) 0 0 0 (-16) 16 0 0 0,
    scores 0 0 0 16 0 0 (-48) 208 (-208) 48 0 0 (-16) 0 0 0,
    scores (-184) 104 (-56) (-40) (-24) (-56) 56 24 232 8 (-56) (-8) (-24) (-56) 56 24]

private def p1 : RowPrice graph .first (.secondary 1 32) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![9, 12, 4, 0, 0, 9, 0, 0, 9, 0, 0, 0, 0, 9, 0]
  weight := ![22, 34, 48, 18, 40, 16, 30, 18, 22, 34, 30, 18, 22, 34, 30]
  coeff := ![
    scores 88 (-88) (-8) 8 8 (-8) (-88) 88 88 (-88) (-8) 8 8 (-8) (-88) 88,
    scores (-64) 32 64 (-32) (-32) 64 32 (-64) (-64) 32 64 (-32) (-32) 64 32 (-64),
    scores 208 0 (-48) (-16) 16 48 0 (-208) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 (-16) (-48) 0 208 (-208) 0 48 16 0 0 0 0,
    scores (-232) 56 (-8) 40 24 (-56) 56 (-24) 184 56 (-104) 8 24 (-56) 56 (-24)]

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
  normal := ![13, 5, 36, 0, 5, 5, 0, 0, 5, 13, 0, 0, 5, 5, 0]
  weight := ![64, 64, 56, 20, 64, 64, 36, 28, 72, 56, 28, 28, 72, 56, 28]
  coeff := ![
    scores 120 (-120) 8 (-8) (-8) 8 (-120) 120 120 (-120) 8 (-8) (-8) 8 (-120) 120,
    scores (-120) (-8) 120 8 8 120 (-8) (-120) (-120) (-8) 120 8 8 120 (-8) (-120),
    scores 368 (-32) 0 (-144) 144 0 32 (-368) 0 0 (-32) 0 0 32 0 0,
    scores 0 0 32 0 (-144) 0 (-32) 368 (-368) 32 0 144 0 (-32) 0 0,
    scores (-368) 160 (-160) 144 0 (-128) 128 0 368 96 (-96) (-144) 0 (-128) 128 0]

private def p3 : RowPrice graph .first (.secondary 3 96) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![5, 5, 0, 36, 5, 5, 0, 0, 5, 13, 0, 0, 5, 13, 0]
  weight := ![20, 36, 56, 64, 64, 64, 64, 36, 36, 20, 20, 64, 64, 64, 64]
  coeff := ![
    scores 120 (-120) 8 (-8) (-8) 8 (-120) 120 120 (-120) 8 (-8) (-8) 8 (-120) 120,
    scores (-120) (-8) 120 8 8 120 (-8) (-120) (-120) (-8) 120 8 8 120 (-8) (-120),
    scores 368 0 0 144 (-144) 0 0 (-368) 0 32 (-32) 0 0 32 (-32) 0,
    scores 0 0 32 (-144) 0 0 32 368 (-368) (-32) 0 0 144 (-32) 0 0,
    scores (-368) 128 (-160) 0 144 (-128) 96 0 368 128 (-96) 0 (-144) (-128) 160 0]

private def p4 : RowPrice graph .first (.secondary 4 96) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![9, 0, 0, 4, 12, 9, 0, 0, 9, 0, 0, 0, 0, 9, 0]
  weight := ![30, 18, 48, 34, 40, 16, 22, 18, 30, 18, 30, 34, 22, 34, 22]
  coeff := ![
    scores 88 (-88) (-8) 8 8 (-8) (-88) 88 88 (-88) (-8) 8 8 (-8) (-88) 88,
    scores (-64) 32 64 (-32) (-32) 64 32 (-64) (-64) 32 64 (-32) (-32) 64 32 (-64),
    scores 208 0 48 16 (-16) (-48) 0 (-208) 0 0 0 0 0 0 0 0,
    scores 0 0 (-48) (-16) 0 0 0 208 (-208) 0 0 0 16 48 0 0,
    scores (-232) 56 (-56) 24 40 (-8) 56 (-24) 184 56 (-56) 24 8 (-104) 56 (-24)]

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
  normal := ![0, 9, 0, 0, 9, 12, 0, 0, 0, 9, 4, 0, 9, 0, 0]
  weight := ![22, 34, 48, 30, 16, 40, 18, 22, 18, 30, 34, 34, 30, 18, 22]
  coeff := ![
    scores 64 (-64) (-32) 32 32 (-32) (-64) 64 64 (-64) (-32) 32 32 (-32) (-64) 64,
    scores (-88) 8 88 (-8) (-8) 88 8 (-88) (-88) 8 88 (-8) (-8) 88 8 (-88),
    scores 208 48 0 0 0 0 (-48) (-208) 0 0 0 (-16) 16 0 0 0,
    scores 0 (-48) 0 16 0 0 0 208 (-208) 0 0 0 (-16) 0 48 0,
    scores (-184) 56 (-56) (-40) (-24) (-56) 104 24 232 56 (-56) (-8) (-24) (-56) 8 24]

private def p6 : RowPrice graph .first (.secondary 6 32) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![0, 3, 0, 0, 3, 0, 0, 0, 24, 23, 48, 0, 3, 0, 0]
  weight := ![78, 74, 56, 6, 72, 80, 50, 98, 26, 30, 54, 98, 26, 30, 54]
  coeff := ![
    scores 128 (-128) 16 (-16) (-16) 16 (-128) 128 128 (-128) 16 (-16) (-16) 16 (-128) 128,
    scores (-136) (-24) 136 24 24 136 (-24) (-136) (-136) (-24) 136 24 24 136 (-24) (-136),
    scores 416 0 0 0 0 0 0 (-416) 0 (-96) (-80) (-192) 192 80 96 0,
    scores 0 96 80 192 0 0 0 416 (-416) 0 0 0 (-192) (-80) (-96) 0,
    scores (-408) 56 (-232) (-200) (-8) (-152) 152 8 424 248 (-72) 184 (-8) (-152) 152 8]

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
  normal := ![23, 0, 48, 0, 0, 3, 0, 0, 3, 24, 0, 0, 0, 3, 0]
  weight := ![74, 78, 56, 6, 80, 72, 50, 30, 98, 54, 26, 30, 98, 54, 26]
  coeff := ![
    scores 136 (-136) 24 (-24) (-24) 24 (-136) 136 136 (-136) 24 (-24) (-24) 24 (-136) 136,
    scores (-128) (-16) 128 16 16 128 (-16) (-128) (-128) (-16) 128 16 16 128 (-16) (-128),
    scores 416 (-80) 0 (-192) 192 0 80 (-416) 0 0 (-96) 0 0 96 0 0,
    scores 0 0 96 0 (-192) 0 (-80) 416 (-416) 80 0 192 0 (-96) 0 0,
    scores (-424) 232 (-248) 200 8 (-152) 152 (-8) 408 72 (-56) (-184) 8 (-152) 152 (-8)]

private def p8 : RowPrice graph .first (.secondary 10 64) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![5, 5, 0, 0, 5, 5, 0, 0, 5, 13, 36, 0, 5, 13, 0]
  weight := ![56, 72, 56, 28, 64, 64, 28, 72, 36, 20, 56, 64, 28, 28, 64]
  coeff := ![
    scores 120 (-120) 8 (-8) (-8) 8 (-120) 120 120 (-120) 8 (-8) (-8) 8 (-120) 120,
    scores (-120) (-8) 120 8 8 120 (-8) (-120) (-120) (-8) 120 8 8 120 (-8) (-120),
    scores 368 0 0 0 0 0 0 (-368) 0 32 (-32) (-144) 144 32 (-32) 0,
    scores 0 0 32 144 0 0 32 368 (-368) (-32) 0 0 (-144) (-32) 0 0,
    scores (-368) 128 (-160) (-144) 0 (-128) 96 0 368 128 (-96) 144 0 (-128) 160 0]

private def p9 : RowPrice graph .first (.secondary 11 96) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![13, 13, 0, 0, 5, 5, 0, 0, 5, 5, 0, 36, 5, 5, 0]
  weight := ![28, 28, 56, 56, 64, 64, 72, 56, 64, 64, 72, 20, 28, 28, 36]
  coeff := ![
    scores 120 (-120) 8 (-8) (-8) 8 (-120) 120 120 (-120) 8 (-8) (-8) 8 (-120) 120,
    scores (-120) (-8) 120 8 8 120 (-8) (-120) (-120) (-8) 120 8 8 120 (-8) (-120),
    scores 368 (-32) (-32) 0 0 32 32 (-368) 0 0 0 144 (-144) 0 0 0,
    scores 0 0 0 0 144 (-32) (-32) 368 (-368) 32 32 (-144) 0 0 0 0,
    scores (-368) 160 (-96) 0 (-144) (-128) 128 0 368 96 (-160) 0 144 (-128) 128 0]

private def p10 : RowPrice graph .first (.secondary 12 96) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![9, 0, 4, 0, 0, 9, 0, 0, 9, 0, 0, 0, 12, 9, 0]
  weight := ![34, 22, 48, 30, 40, 16, 18, 30, 22, 34, 18, 18, 34, 22, 30]
  coeff := ![
    scores 88 (-88) (-8) 8 8 (-8) (-88) 88 88 (-88) (-8) 8 8 (-8) (-88) 88,
    scores (-64) 32 64 (-32) (-32) 64 32 (-64) (-64) 32 64 (-32) (-32) 64 32 (-64),
    scores 208 0 0 (-16) 16 0 0 (-208) 0 0 48 0 0 (-48) 0 0,
    scores 0 0 0 0 (-16) 48 0 208 (-208) 0 (-48) 16 0 0 0 0,
    scores (-232) 56 (-56) 40 24 (-104) 56 (-24) 184 56 (-56) 8 24 (-8) 56 (-24)]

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
  normal := ![0, 9, 0, 0, 9, 0, 0, 0, 0, 9, 4, 0, 9, 12, 0]
  weight := ![22, 34, 48, 30, 16, 40, 18, 34, 30, 18, 22, 22, 18, 30, 34]
  coeff := ![
    scores 64 (-64) (-32) 32 32 (-32) (-64) 64 64 (-64) (-32) 32 32 (-32) (-64) 64,
    scores (-88) 8 88 (-8) (-8) 88 8 (-88) (-88) 8 88 (-8) (-8) 88 8 (-88),
    scores 208 0 0 0 0 0 0 (-208) 0 48 0 (-16) 16 0 (-48) 0,
    scores 0 0 0 16 0 0 48 208 (-208) (-48) 0 0 (-16) 0 0 0,
    scores (-184) 56 (-56) (-40) (-24) (-56) 8 24 232 56 (-56) (-8) (-24) (-56) 104 24]

private def p12 : RowPrice graph .first (.secondary 14 32) where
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
  secondary := [⟨(1, 32), p1⟩, ⟨(2, 32), p2⟩, ⟨(3, 96), p3⟩, ⟨(4, 96), p4⟩, ⟨(5, 32), p5⟩, ⟨(6, 32), p6⟩, ⟨(9, 64), p7⟩, ⟨(10, 64), p8⟩, ⟨(11, 96), p9⟩, ⟨(12, 96), p10⟩, ⟨(13, 32), p11⟩, ⟨(14, 32), p12⟩]
  covers := Or.inr rfl

end Row003

end Levine.Triangle.Price.Data
