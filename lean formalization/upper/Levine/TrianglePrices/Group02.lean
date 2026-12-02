import Levine.TrianglePriceRecord

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row008

private def row : Roster.Record := Roster.records[8]

private def graph : Graph row where
  n := 5
  edge := ![(0,2), (0,2), (0,1), (0,2), (3,1), (4,3), (0,2), (2,4), (0,4), (0,4), (2,4), (0,4), (2,4), (2,4), (0,4)]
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
    scores 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0,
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
  normal := ![6, 0, 2, 0, 9, 0, 0, 0, 0, 9, 0, 0, 0, 0, 0]
  weight := ![17, 11, 24, 9, 8, 20, 15, 9, 26, 2, 15, 18, 17, 11, 6]
  coeff := ![
    scores 128 (-48) 12 16 32 (-60) 0 (-80) 24 (-24) (-60) 24 24 12 (-24) 24,
    scores (-32) 32 16 (-16) (-16) 16 32 (-32) (-32) 32 16 (-16) (-16) 16 32 (-32),
    scores 0 0 0 0 (-8) 0 (-24) 104 (-104) 24 0 8 0 0 0 0,
    scores (-12) (-28) 28 12 12 28 (-28) (-12) (-12) (-28) 28 12 12 28 (-28) (-12),
    scores (-84) 44 (-56) (-12) (-20) 16 20 20 124 (-4) 16 (-28) (-20) (-56) 20 20]

private def p1 : RowPrice graph .first (.secondary 1 16) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![12, 12, 1, 1, 0, 0, 0, 0, 0, 0, 25, 1, 0, 0, 0]
  weight := ![38, 38, 24, 2, 40, 40, 26, 26, 14, 14, 50, 26, 14, 14, 50]
  coeff := ![
    scores 232 (-72) (-72) 24 24 24 24 (-184) 24 (-24) (-24) (-72) 120 (-24) (-24) 24,
    scores (-64) 64 (-16) 16 16 (-16) 64 (-64) (-64) 64 (-16) 16 16 (-16) 64 (-64),
    scores 0 0 0 96 0 (-48) (-48) 208 (-208) 48 48 0 (-96) 0 0 0,
    scores 0 (-80) 80 0 0 80 (-80) 0 0 (-80) 80 0 0 80 (-80) 0,
    scores (-168) 88 8 (-136) (-40) (-40) 40 40 248 (-8) (-88) 56 (-40) (-40) 40 40]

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
  normal := ![13, 0, 36, 0, 18, 5, 0, 0, 5, 10, 0, 0, 0, 5, 0]
  weight := ![72, 56, 56, 28, 64, 64, 28, 20, 82, 46, 36, 38, 64, 64, 18]
  coeff := ![
    scores 424 (-88) 16 (-88) 200 (-128) (-24) (-312) 56 (-56) (-96) 56 56 (-16) (-56) 56,
    scores (-120) 120 (-8) 8 8 (-8) 120 (-120) (-120) 120 (-8) 8 8 (-8) 120 (-120),
    scores 0 0 (-32) 0 (-144) 0 (-32) 368 (-368) 32 0 144 0 32 0 0,
    scores 0 (-128) 128 0 0 128 (-128) 0 0 (-128) 128 0 0 128 (-128) 0,
    scores (-304) 96 (-104) 80 (-64) 8 64 64 432 32 (-24) (-208) (-64) (-136) 64 64]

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
  normal := ![5, 18, 0, 36, 0, 5, 0, 0, 13, 0, 0, 0, 10, 5, 0]
  weight := ![28, 28, 56, 56, 64, 64, 72, 28, 10, 46, 28, 54, 56, 72, 74]
  coeff := ![
    scores 424 (-56) (-128) 200 (-88) 16 (-56) (-312) 56 (-88) (-16) 56 56 (-96) (-24) 56,
    scores (-120) 120 (-8) 8 8 (-8) 120 (-120) (-120) 120 (-8) 8 8 (-8) 120 (-120),
    scores 0 32 0 (-144) 0 (-32) 0 368 (-368) 0 32 0 144 0 (-32) 0,
    scores 0 (-128) 128 0 0 128 (-128) 0 0 (-128) 128 0 0 128 (-128) 0,
    scores (-304) 32 8 (-64) 80 (-104) 64 64 432 96 (-136) (-64) (-208) (-24) 64 64]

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
  normal := ![0, 0, 25, 1, 12, 0, 0, 0, 12, 0, 1, 1, 0, 0, 0]
  weight := ![50, 26, 24, 14, 40, 40, 14, 14, 38, 38, 14, 26, 26, 50, 2]
  coeff := ![
    scores 232 (-24) 24 (-72) 120 (-72) (-24) (-184) 24 (-72) (-24) 24 24 (-24) 24 24,
    scores (-64) 64 (-16) 16 16 (-16) 64 (-64) (-64) 64 (-16) 16 16 (-16) 64 (-64),
    scores 0 48 (-48) 0 (-96) 0 0 208 (-208) 0 0 96 0 48 (-48) 0,
    scores 0 (-80) 80 0 0 80 (-80) 0 0 (-80) 80 0 0 80 (-80) 0,
    scores (-168) (-8) (-40) 56 (-40) 8 40 40 248 88 (-40) (-136) (-40) (-88) 40 40]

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
  normal := ![0, 0, 0, 2, 9, 6, 0, 0, 0, 9, 0, 0, 0, 0, 0]
  weight := ![9, 15, 24, 17, 8, 20, 11, 9, 18, 6, 15, 26, 17, 11, 2]
  coeff := ![
    scores 128 0 12 32 16 (-60) (-48) (-80) 24 (-24) (-60) 24 24 12 (-24) 24,
    scores (-32) 32 16 (-16) (-16) 16 32 (-32) (-32) 32 16 (-16) (-16) 16 32 (-32),
    scores 0 (-24) 0 (-8) 0 0 0 104 (-104) 0 0 0 8 0 24 0,
    scores (-12) (-28) 28 12 12 28 (-28) (-12) (-12) (-28) 28 12 12 28 (-28) (-12),
    scores (-84) 20 (-56) (-20) (-12) 16 44 20 124 20 16 (-20) (-28) (-56) (-4) 20]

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
  normal := ![0, 13, 24, 0, 0, 0, 0, 0, 12, 0, 0, 0, 3, 0, 0]
  weight := ![39, 37, 28, 3, 36, 40, 25, 15, 24, 52, 13, 12, 27, 49, 16]
  coeff := ![
    scores 236 (-28) (-80) (-68) 124 24 (-28) (-180) 28 (-76) (-16) 28 28 (-40) 20 28,
    scores (-64) 64 (-8) 8 8 (-8) 64 (-64) (-64) 64 (-8) 8 8 (-8) 64 (-64),
    scores 0 48 0 0 (-96) (-40) 0 208 (-208) 0 40 96 0 0 (-48) 0,
    scores (-4) (-76) 76 4 4 76 (-76) (-4) (-4) (-76) 76 4 4 76 (-76) (-4),
    scores (-168) (-8) 12 56 (-40) (-52) 40 40 248 88 (-92) (-136) (-40) (-28) 40 40]

private def p7 : RowPrice graph .first (.secondary 9 32) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![12, 0, 25, 1, 0, 0, 0, 0, 0, 12, 1, 1, 0, 0, 0]
  weight := ![38, 38, 24, 2, 40, 40, 26, 14, 50, 26, 14, 14, 50, 26, 14]
  coeff := ![
    scores 232 (-72) (-24) (-72) 120 (-24) 24 (-184) 24 (-24) (-72) 24 24 24 (-24) 24,
    scores (-64) 64 (-16) 16 16 (-16) 64 (-64) (-64) 64 (-16) 16 16 (-16) 64 (-64),
    scores 0 0 48 0 (-96) 0 (-48) 208 (-208) 48 0 96 0 (-48) 0 0,
    scores 0 (-80) 80 0 0 80 (-80) 0 0 (-80) 80 0 0 80 (-80) 0,
    scores (-168) 88 (-88) 56 (-40) (-40) 40 40 248 (-8) 8 (-136) (-40) (-40) 40 40]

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
  normal := ![13, 18, 0, 0, 0, 5, 0, 0, 5, 0, 36, 0, 10, 5, 0]
  weight := ![64, 64, 56, 20, 64, 64, 36, 56, 18, 38, 72, 46, 28, 28, 82]
  coeff := ![
    scores 424 (-88) (-128) 56 56 16 (-24) (-312) 56 (-56) (-16) (-88) 200 (-96) (-56) 56,
    scores (-120) 120 (-8) 8 8 (-8) 120 (-120) (-120) 120 (-8) 8 8 (-8) 120 (-120),
    scores 0 0 0 144 0 (-32) (-32) 368 (-368) 32 32 0 (-144) 0 0 0,
    scores 0 (-128) 128 0 0 128 (-128) 0 0 (-128) 128 0 0 128 (-128) 0,
    scores (-304) 96 8 (-208) (-64) (-104) 64 64 432 32 (-136) 80 (-64) (-24) 64 64]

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
  normal := ![5, 18, 0, 0, 0, 5, 0, 0, 13, 0, 0, 36, 10, 5, 0]
  weight := ![28, 28, 56, 56, 64, 64, 72, 64, 46, 82, 64, 18, 20, 36, 38]
  coeff := ![
    scores 424 (-56) (-128) 56 56 16 (-56) (-312) 56 (-88) (-16) 200 (-88) (-96) (-24) 56,
    scores (-120) 120 (-8) 8 8 (-8) 120 (-120) (-120) 120 (-8) 8 8 (-8) 120 (-120),
    scores 0 32 0 0 144 (-32) 0 368 (-368) 0 32 (-144) 0 0 (-32) 0,
    scores 0 (-128) 128 0 0 128 (-128) 0 0 (-128) 128 0 0 128 (-128) 0,
    scores (-304) 32 8 (-64) (-208) (-104) 64 64 432 96 (-136) (-64) 80 (-24) 64 64]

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
  normal := ![9, 0, 23, 0, 0, 9, 0, 0, 9, 0, 0, 0, 15, 0, 0]
  weight := ![56, 32, 42, 24, 50, 38, 18, 24, 32, 56, 18, 18, 56, 32, 24]
  coeff := ![
    scores 302 (-42) (-42) (-50) 134 (-42) (-42) (-218) 42 (-78) 18 42 42 (-102) (-6) 42,
    scores (-92) 92 (-8) 8 8 (-8) 92 (-92) (-92) 92 (-8) 8 8 (-8) 92 (-92),
    scores 0 0 0 0 (-92) 60 (-36) 260 (-260) 36 (-60) 92 0 0 0 0,
    scores 12 (-88) 88 (-12) (-12) 88 (-88) 12 12 (-88) 88 (-12) (-12) 88 (-88) 12,
    scores (-222) 38 (-38) 54 (-38) (-98) 74 38 298 38 (-38) (-130) (-38) 22 2 38]

private def p11 : RowPrice graph .first (.secondary 13 40) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![0, 0, 0, 2, 9, 0, 0, 0, 0, 9, 0, 0, 0, 6, 0]
  weight := ![9, 15, 24, 17, 8, 20, 11, 15, 24, 0, 9, 20, 11, 17, 8]
  coeff := ![
    scores 128 (-24) 12 32 16 (-60) (-24) (-80) 24 0 (-60) 24 24 12 (-48) 24,
    scores (-32) 32 16 (-16) (-16) 16 32 (-32) (-32) 32 16 (-16) (-16) 16 32 (-32),
    scores 0 0 0 (-8) 0 0 24 104 (-104) (-24) 0 0 8 0 0 0,
    scores (-12) (-28) 28 12 12 28 (-28) (-12) (-12) (-28) 28 12 12 28 (-28) (-12),
    scores (-84) 20 (-56) (-20) (-12) 16 (-4) 20 124 20 16 (-20) (-28) (-56) 44 20]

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
  secondary := [⟨(1, 16), p1⟩, ⟨(2, 32), p2⟩, ⟨(3, 96), p3⟩, ⟨(4, 96), p4⟩, ⟨(5, 32), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 32), p7⟩, ⟨(10, 32), p8⟩, ⟨(11, 96), p9⟩, ⟨(12, 96), p10⟩, ⟨(13, 40), p11⟩, ⟨(14, 16), p12⟩]
  covers := Or.inr rfl

end Row008

namespace Row009

private def row : Roster.Record := Roster.records[9]

private def graph : Graph row where
  n := 5
  edge := ![(0,2), (0,2), (1,0), (0,2), (1,3), (4,3), (0,2), (2,4), (0,4), (0,4), (2,4), (0,4), (2,4), (2,4), (0,4)]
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
    scores 40 8 8 (-8) (-8) 8 8 (-56) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 16 (-16) 0 0 0 0 (-16) 16 16 (-16) 0 0 0 0 (-16) 16,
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
  normal := ![6, 0, 3, 3, 0, 0, 0, 0, 0, 6, 5, 3, 0, 0, 0]
  weight := ![14, 14, 12, 6, 20, 20, 18, 14, 18, 6, 14, 14, 18, 6, 14]
  coeff := ![
    scores 92 (-12) 12 (-12) (-12) 12 36 (-116) (-12) 12 (-12) (-20) (-4) 36 12 (-12),
    scores 32 (-32) 8 (-8) (-8) 8 (-32) 32 32 (-32) 8 (-8) (-8) 8 (-32) 32,
    scores 0 0 24 8 0 0 (-24) 104 (-104) 24 0 0 (-8) (-24) 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-84) 44 (-44) (-28) (-20) (-20) 20 20 124 (-4) 4 (-12) (-20) (-20) 20 20]

private def p1 : RowPrice graph .first (.secondary 1 16) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![0, 6, 3, 3, 0, 0, 0, 0, 6, 0, 3, 5, 0, 0, 0]
  weight := ![12, 12, 12, 8, 20, 20, 20, 14, 8, 20, 14, 12, 6, 18, 12]
  coeff := ![
    scores 92 12 (-12) (-12) (-12) 36 12 (-116) (-12) (-12) 12 (-4) (-20) 12 36 (-12),
    scores 32 (-32) 8 (-8) (-8) 8 (-32) 32 32 (-32) 8 (-8) (-8) 8 (-32) 32,
    scores 0 24 0 0 8 (-24) 0 104 (-104) 0 24 (-8) 0 0 (-24) 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-84) (-4) 4 (-20) (-28) (-20) 20 20 124 44 (-44) (-20) (-12) (-20) 20 20]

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
  normal := ![3, 6, 6, 0, 0, 5, 0, 0, 3, 0, 0, 0, 0, 3, 0]
  weight := ![12, 20, 20, 8, 20, 12, 12, 6, 12, 20, 14, 8, 14, 18, 12]
  coeff := ![
    scores 84 28 (-4) (-44) 4 44 12 (-124) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 40 (-40) 0 0 0 0 (-40) 40 40 (-40) 0 0 0 0 (-40) 40,
    scores 0 (-8) 0 0 (-24) (-24) 0 104 (-104) 0 24 24 0 0 8 0,
    scores (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32),
    scores (-92) 12 12 12 (-12) (-12) 20 12 116 12 (-36) (-36) (-12) (-12) 4 12]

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
    scores 336 160 128 16 (-176) 32 0 (-496) (-80) 80 128 (-80) (-80) 32 80 (-80),
    scores 136 (-136) (-24) 24 24 (-24) (-136) 136 136 (-136) (-24) 24 24 (-24) (-136) 136,
    scores 0 (-80) 0 (-96) 0 96 0 416 (-416) 0 (-96) 0 96 0 80 0,
    scores (-128) (-16) 16 128 128 16 (-16) (-128) (-128) (-16) 16 128 128 16 (-16) (-128),
    scores (-344) 72 (-120) (-72) 24 (-120) 152 72 488 72 (-24) (-72) (-168) (-24) (-8) 72]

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
  normal := ![3, 0, 6, 0, 6, 3, 0, 0, 5, 0, 0, 0, 0, 3, 0]
  weight := ![20, 12, 20, 12, 20, 12, 8, 8, 18, 14, 12, 14, 12, 20, 6]
  coeff := ![
    scores 84 20 44 (-44) 4 (-4) 20 (-124) (-20) 12 20 (-20) (-20) 20 28 (-20),
    scores 40 (-40) 0 0 0 0 (-40) 40 40 (-40) 0 0 0 0 (-40) 40,
    scores 0 8 (-24) 0 (-24) 0 0 104 (-104) 0 0 24 0 24 (-8) 0,
    scores (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32),
    scores (-92) 4 (-12) 12 (-12) 12 12 12 116 20 (-12) (-36) (-12) (-36) 12 12]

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
  normal := ![0, 0, 3, 3, 6, 6, 0, 0, 0, 0, 5, 3, 0, 0, 0]
  weight := ![14, 14, 12, 18, 20, 20, 6, 8, 12, 12, 20, 20, 12, 12, 8]
  coeff := ![
    scores 92 36 36 (-12) (-12) (-12) (-12) (-116) (-12) 12 12 (-20) (-4) 12 12 (-12),
    scores 32 (-32) 8 (-8) (-8) 8 (-32) 32 32 (-32) 8 (-8) (-8) 8 (-32) 32,
    scores 0 (-24) (-24) 8 0 0 0 104 (-104) 0 0 0 (-8) 24 24 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-84) 20 (-20) (-28) (-20) 4 44 20 124 20 (-20) (-12) (-20) (-44) (-4) 20]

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
  normal := ![0, 6, 3, 3, 0, 0, 0, 0, 6, 0, 5, 3, 0, 0, 0]
  weight := ![14, 14, 12, 6, 20, 20, 18, 14, 6, 18, 14, 14, 6, 18, 14]
  coeff := ![
    scores 92 12 (-12) (-12) (-12) 36 12 (-116) (-12) (-12) 12 (-20) (-4) 12 36 (-12),
    scores 32 (-32) 8 (-8) (-8) 8 (-32) 32 32 (-32) 8 (-8) (-8) 8 (-32) 32,
    scores 0 24 0 8 0 (-24) 0 104 (-104) 0 24 0 (-8) 0 (-24) 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-84) (-4) 4 (-28) (-20) (-20) 20 20 124 44 (-44) (-12) (-20) (-20) 20 20]

private def p7 : RowPrice graph .first (.secondary 9 16) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![5, 0, 6, 0, 0, 3, 0, 0, 3, 6, 0, 0, 0, 3, 0]
  weight := ![14, 18, 20, 6, 20, 12, 14, 12, 20, 12, 8, 12, 20, 12, 8]
  coeff := ![
    scores 84 12 20 (-44) 4 20 28 (-124) (-20) 20 (-4) (-20) (-20) 44 20 (-20),
    scores 40 (-40) 0 0 0 0 (-40) 40 40 (-40) 0 0 0 0 (-40) 40,
    scores 0 0 24 0 (-24) 0 (-8) 104 (-104) 8 0 24 0 (-24) 0 0,
    scores (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32),
    scores (-92) 20 (-36) 12 (-12) (-12) 12 12 116 4 12 (-36) (-12) (-12) 12 12]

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
  normal := ![0, 0, 0, 0, 5, 9, 0, 0, 9, 5, 12, 0, 12, 0, 0]
  weight := ![38, 26, 40, 26, 30, 34, 14, 38, 10, 30, 26, 40, 26, 14, 24]
  coeff := ![
    scores 168 76 60 (-40) (-40) 20 4 (-248) (-40) 4 68 (-88) 8 12 76 (-40),
    scores 70 (-70) (-10) 10 10 (-10) (-70) 70 70 (-70) (-10) 10 10 (-10) (-70) 70,
    scores 0 0 0 48 0 48 0 208 (-208) 0 (-48) 0 (-48) 0 0 0,
    scores (-64) (-4) 4 64 64 4 (-4) (-64) (-64) (-4) 4 64 64 4 (-4) (-64),
    scores (-174) (-2) (-54) (-82) (-34) (-62) 70 34 242 70 (-14) 14 (-34) (-6) (-2) 34]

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
  normal := ![3, 0, 0, 0, 0, 5, 0, 0, 3, 0, 0, 6, 6, 3, 0]
  weight := ![12, 8, 20, 20, 20, 12, 12, 18, 12, 20, 14, 8, 14, 6, 12]
  coeff := ![
    scores 84 28 20 (-20) (-20) 20 12 (-124) (-20) 20 44 4 (-44) (-4) 20 (-20),
    scores 40 (-40) 0 0 0 0 (-40) 40 40 (-40) 0 0 0 0 (-40) 40,
    scores 0 (-8) 0 0 24 24 0 104 (-104) 0 (-24) (-24) 0 0 8 0,
    scores (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32),
    scores (-92) 12 (-12) (-12) (-36) (-36) 20 12 116 12 (-12) (-12) 12 12 4 12]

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
  normal := ![5, 0, 0, 0, 0, 3, 0, 0, 3, 0, 0, 6, 6, 3, 0]
  weight := ![14, 6, 20, 18, 20, 12, 14, 18, 14, 18, 14, 6, 14, 6, 14]
  coeff := ![
    scores 84 12 20 (-20) (-20) 20 28 (-124) (-20) 20 44 4 (-44) (-4) 20 (-20),
    scores 40 (-40) 0 0 0 0 (-40) 40 40 (-40) 0 0 0 0 (-40) 40,
    scores 0 0 0 0 24 24 (-8) 104 (-104) 8 (-24) (-24) 0 0 0 0,
    scores (-32) 8 (-8) 32 32 (-8) 8 (-32) (-32) 8 (-8) 32 32 (-8) 8 (-32),
    scores (-92) 20 (-12) (-12) (-36) (-36) 12 12 116 4 (-12) (-12) 12 12 12 12]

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
  normal := ![0, 0, 3, 3, 12, 0, 0, 0, 0, 12, 23, 3, 24, 24, 0]
  weight := ![62, 62, 72, 66, 56, 80, 18, 86, 54, 30, 38, 50, 42, 42, 74]
  coeff := ![
    scores 344 72 120 (-72) (-72) 24 72 (-488) (-72) 168 120 (-152) 8 24 (-24) (-72),
    scores 128 (-128) (-16) 16 16 (-16) (-128) 128 128 (-128) (-16) 16 16 (-16) (-128) 128,
    scores 0 0 0 80 0 96 96 416 (-416) (-96) (-96) 0 (-80) 0 0 0,
    scores (-136) (-24) 24 136 136 24 (-24) (-136) (-136) (-24) 24 136 136 24 (-24) (-136),
    scores (-336) 80 (-128) (-160) (-80) (-128) (-16) 80 496 80 (-32) 0 (-80) (-32) 176 80]

private def p12 : RowPrice graph .first (.secondary 14 64) where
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
  secondary := [⟨(1, 16), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 16), p3⟩, ⟨(4, 64), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 16), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 32), p9⟩, ⟨(12, 16), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 64), p12⟩]
  covers := Or.inr rfl

end Row009

namespace Row010

private def row : Roster.Record := Roster.records[10]

private def graph : Graph row where
  n := 5
  edge := ![(0,2), (0,2), (1,0), (0,2), (3,1), (4,3), (0,2), (2,4), (0,4), (0,4), (2,4), (0,4), (2,4), (2,4), (0,4)]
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
    scores 40 8 8 (-8) (-8) 8 8 (-56) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 0 0 (-16) 16 16 (-16) 0 0 0 0 (-16) 16 16 (-16) 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0,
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
  normal := ![36, 11, 0, 0, 3, 0, 0, 0, 0, 3, 0, 28, 11, 0, 0]
  weight := ![50, 14, 64, 42, 64, 56, 78, 42, 70, 50, 78, 6, 50, 14, 58]
  coeff := ![
    scores 304 (-80) 32 (-64) (-64) 96 208 (-432) (-64) 64 96 48 (-176) 32 64 (-64),
    scores 0 0 (-128) 128 128 (-128) 0 0 0 0 (-128) 128 128 (-128) 0 0,
    scores 0 0 0 0 112 0 (-144) 368 (-368) 144 0 (-112) 0 0 0 0,
    scores 8 (-120) 120 (-8) (-8) 120 (-120) 8 8 (-120) 120 (-8) (-8) 120 (-120) 8,
    scores (-312) 200 (-24) (-56) (-168) (-88) 56 56 424 (-88) (-88) (-56) 56 (-24) 56 56]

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
  normal := ![6, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0]
  weight := ![6, 3, 9, 4, 10, 7, 13, 4, 10, 7, 13, 0, 6, 3, 9]
  coeff := ![
    scores 43 (-15) (-3) (-9) (-9) 21 33 (-61) (-9) 9 9 7 (-25) 9 9 (-9),
    scores (-1) 1 (-19) 19 19 (-19) 1 (-1) (-1) 1 (-19) 19 19 (-19) 1 (-1),
    scores 0 0 0 0 16 (-12) (-24) 52 (-52) 24 12 (-16) 0 0 0 0,
    scores 3 (-17) 17 (-3) (-3) 17 (-17) 3 3 (-17) 17 (-3) (-3) 17 (-17) 3,
    scores (-45) 31 5 (-7) (-23) (-7) 7 7 59 (-17) (-19) (-7) 9 (-7) 7 7]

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
  normal := ![28, 3, 36, 0, 11, 0, 0, 0, 0, 11, 0, 0, 3, 0, 0]
  weight := ![78, 50, 56, 14, 64, 64, 42, 14, 86, 42, 42, 22, 78, 50, 34]
  coeff := ![
    scores 312 (-56) 88 (-200) 88 24 168 (-424) (-56) 56 24 (-56) (-56) 88 56 (-56),
    scores (-8) 8 (-120) 120 120 (-120) 8 (-8) (-8) 8 (-120) 120 120 (-120) 8 (-8),
    scores 0 0 0 0 (-144) 0 (-112) 368 (-368) 112 0 144 0 0 0 0,
    scores 0 (-128) 128 0 0 128 (-128) 0 0 (-128) 128 0 0 128 (-128) 0,
    scores (-304) 176 (-96) 80 (-64) (-32) 64 64 432 (-48) (-32) (-208) (-64) (-96) 64 64]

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
  normal := ![28, 3, 0, 36, 11, 0, 0, 0, 0, 11, 0, 0, 3, 0, 0]
  weight := ![42, 14, 56, 50, 64, 64, 78, 14, 50, 6, 42, 58, 78, 50, 70]
  coeff := ![
    scores 312 (-56) 88 88 (-200) 24 168 (-424) (-56) 56 24 (-56) (-56) 88 56 (-56),
    scores (-8) 8 (-120) 120 120 (-120) 8 (-8) (-8) 8 (-120) 120 120 (-120) 8 (-8),
    scores 0 0 0 (-144) 0 0 (-112) 368 (-368) 112 0 0 144 0 0 0,
    scores 0 (-128) 128 0 0 128 (-128) 0 0 (-128) 128 0 0 128 (-128) 0,
    scores (-304) 176 (-96) (-64) 80 (-32) 64 64 432 (-48) (-32) (-64) (-208) (-96) 64 64]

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
  normal := ![0, 0, 4, 0, 3, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0]
  weight := ![7, 10, 9, 9, 10, 7, 0, 0, 7, 10, 9, 9, 10, 7, 0]
  coeff := ![
    scores 43 33 21 (-25) 7 (-3) (-15) (-61) (-9) 9 9 (-9) (-9) 9 9 (-9),
    scores (-1) 1 (-19) 19 19 (-19) 1 (-1) (-1) 1 (-19) 19 19 (-19) 1 (-1),
    scores 0 (-24) (-12) 0 (-16) 0 0 52 (-52) 0 0 16 0 12 24 0,
    scores 3 (-17) 17 (-3) (-3) 17 (-17) 3 3 (-17) 17 (-3) (-3) 17 (-17) 3,
    scores (-45) 7 (-7) 9 (-7) 5 31 7 59 7 (-7) (-23) (-7) (-19) (-17) 7]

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
  normal := ![0, 11, 21, 0, 5, 27, 0, 0, 0, 5, 0, 0, 0, 0, 0]
  weight := ![26, 64, 48, 32, 48, 42, 16, 5, 31, 59, 43, 37, 53, 37, 11]
  coeff := ![
    scores 228 156 24 (-132) 36 72 (-60) (-324) (-48) 48 28 (-48) (-48) 68 48 (-48),
    scores 0 0 (-96) 96 96 (-96) 0 0 0 0 (-96) 96 96 (-96) 0 0,
    scores 0 (-108) 0 0 (-84) (-44) 0 276 (-276) 0 44 84 0 0 108 0,
    scores 6 (-90) 90 (-6) (-6) 90 (-90) 6 6 (-90) 90 (-6) (-6) 90 (-90) 6,
    scores (-234) 42 (-18) 42 (-42) (-22) 150 42 318 42 (-66) (-126) (-42) (-62) (-66) 42]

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
  normal := ![0, 11, 0, 21, 5, 0, 0, 0, 27, 5, 0, 0, 0, 0, 0]
  weight := ![32, 16, 48, 26, 48, 42, 64, 32, 10, 38, 16, 58, 26, 64, 32]
  coeff := ![
    scores 228 48 24 36 (-132) 72 48 (-324) (-48) (-60) 28 (-48) (-48) 68 156 (-48),
    scores 0 0 (-96) 96 96 (-96) 0 0 0 0 (-96) 96 96 (-96) 0 0,
    scores 0 108 0 (-84) 0 (-44) 0 276 (-276) 0 44 0 84 0 (-108) 0,
    scores 6 (-90) 90 (-6) (-6) 90 (-90) 6 6 (-90) 90 (-6) (-6) 90 (-90) 6,
    scores (-234) (-66) (-18) (-42) 42 (-22) 42 42 318 150 (-66) (-42) (-126) (-62) 42 42]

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
  normal := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 6, 0, 0, 4, 0]
  weight := ![6, 13, 7, 4, 10, 9, 3, 13, 7, 0, 6, 9, 3, 4, 10]
  coeff := ![
    scores 45 7 7 (-7) (-7) 7 7 (-59) (-7) 23 (-5) (-31) 17 19 (-9) (-7),
    scores (-3) 3 (-17) 17 17 (-17) 3 (-3) (-3) 3 (-17) 17 17 (-17) 3 (-3),
    scores 0 0 12 24 0 0 16 52 (-52) (-16) 0 0 (-24) (-12) 0 0,
    scores 1 (-19) 19 (-1) (-1) 19 (-19) 1 1 (-19) 19 (-1) (-1) 19 (-19) 1,
    scores (-43) 9 (-21) (-33) (-9) (-9) (-7) 9 61 9 3 15 (-9) (-9) 25 9]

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
  normal := ![28, 3, 0, 0, 11, 0, 0, 0, 0, 11, 36, 0, 3, 0, 0]
  weight := ![78, 50, 56, 14, 64, 64, 42, 50, 50, 6, 78, 58, 42, 14, 70]
  coeff := ![
    scores 312 (-56) 88 (-56) (-56) 24 168 (-424) (-56) 56 24 (-200) 88 88 56 (-56),
    scores (-8) 8 (-120) 120 120 (-120) 8 (-8) (-8) 8 (-120) 120 120 (-120) 8 (-8),
    scores 0 0 0 144 0 0 (-112) 368 (-368) 112 0 0 (-144) 0 0 0,
    scores 0 (-128) 128 0 0 128 (-128) 0 0 (-128) 128 0 0 128 (-128) 0,
    scores (-304) 176 (-96) (-208) (-64) (-32) 64 64 432 (-48) (-32) 80 (-64) (-96) 64 64]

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
  normal := ![28, 3, 0, 0, 11, 0, 0, 0, 0, 11, 0, 36, 3, 0, 0]
  weight := ![42, 14, 56, 50, 64, 64, 78, 50, 86, 42, 78, 22, 42, 14, 34]
  coeff := ![
    scores 312 (-56) 88 (-56) (-56) 24 168 (-424) (-56) 56 24 88 (-200) 88 56 (-56),
    scores (-8) 8 (-120) 120 120 (-120) 8 (-8) (-8) 8 (-120) 120 120 (-120) 8 (-8),
    scores 0 0 0 0 144 0 (-112) 368 (-368) 112 0 (-144) 0 0 0 0,
    scores 0 (-128) 128 0 0 128 (-128) 0 0 (-128) 128 0 0 128 (-128) 0,
    scores (-304) 176 (-96) (-64) (-208) (-32) 64 64 432 (-48) (-32) (-64) 80 (-96) 64 64]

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
  normal := ![25, 0, 0, 0, 0, 1, 0, 0, 1, 0, 12, 0, 12, 1, 0]
  weight := ![50, 14, 40, 14, 40, 24, 26, 26, 26, 14, 38, 14, 38, 2, 50]
  coeff := ![
    scores 168 (-56) 40 (-40) (-40) 40 136 (-248) (-40) 40 88 (-88) 8 (-8) 40 (-40),
    scores 0 0 (-80) 80 80 (-80) 0 0 0 0 (-80) 80 80 (-80) 0 0,
    scores 0 0 0 48 0 48 (-96) 208 (-208) 96 (-48) 0 (-48) 0 0 0,
    scores 16 (-64) 64 (-16) (-16) 64 (-64) 16 16 (-64) 64 (-16) (-16) 64 (-64) 16,
    scores (-184) 120 (-24) (-72) (-24) (-72) 24 24 232 (-72) (-24) 24 (-24) 24 24 24]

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
  normal := ![0, 11, 28, 0, 3, 0, 0, 0, 0, 3, 0, 0, 11, 36, 0]
  weight := ![42, 78, 64, 50, 64, 56, 14, 50, 70, 50, 14, 6, 42, 78, 58]
  coeff := ![
    scores 304 64 32 (-176) 48 96 64 (-432) (-64) 208 96 (-64) (-64) 32 (-80) (-64),
    scores 0 0 (-128) 128 128 (-128) 0 0 0 0 (-128) 128 128 (-128) 0 0,
    scores 0 0 0 0 (-112) 0 144 368 (-368) (-144) 0 112 0 0 0 0,
    scores 8 (-120) 120 (-8) (-8) 120 (-120) 8 8 (-120) 120 (-8) (-8) 120 (-120) 8,
    scores (-312) 56 (-24) 56 (-56) (-88) (-88) 56 424 56 (-88) (-168) (-56) (-24) 200 56]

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
  secondary := [⟨(1, 96), p1⟩, ⟨(2, 8), p2⟩, ⟨(3, 96), p3⟩, ⟨(4, 96), p4⟩, ⟨(5, 8), p5⟩, ⟨(6, 72), p6⟩, ⟨(9, 72), p7⟩, ⟨(10, 8), p8⟩, ⟨(11, 96), p9⟩, ⟨(12, 96), p10⟩, ⟨(13, 32), p11⟩, ⟨(14, 96), p12⟩]
  covers := Or.inr rfl

end Row010

namespace Row011

private def row : Roster.Record := Roster.records[11]

private def graph : Graph row where
  n := 9
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,5), (6,7), (2,3), (3,8), (2,8), (2,8), (3,8), (2,8), (3,8), (3,8), (2,8)]
  heads := ![2, 3, 8]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
    scores 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8,
    scores (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8),
    scores (-48) 0 0 0 0 0 0 0 48 0 0 0 0 0 0 0]

private def p0 : RowPrice graph .second .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![7, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 7, 7, 1, 0]
  weight := ![18, 6, 20, 18, 20, 20, 18, 18, 18, 18, 18, 6, 18, 6, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 (-24) 0 0 0 0 24 (-120) 0 0 24 24 (-24) (-24) 0 0,
    scores 0 0 0 0 24 24 (-24) 120 (-120) 24 (-24) (-24) 0 0 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 0 0 (-24) (-24) 0 0 120 (-24) 0 0 24 24 0 0]

private def p1 : RowPrice graph .second (.secondary 1 16) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![1, 7, 1, 1, 1, 7, 0, 0, 1, 1, 1, 7, 1, 1, 0]
  weight := ![6, 18, 20, 18, 20, 20, 18, 12, 12, 24, 24, 12, 12, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 (-24) 0 0 24 (-24) (-120) 0 0 0 24 (-24) 0 0 0,
    scores 0 (-24) 0 0 24 (-24) 0 120 (-120) 0 24 (-24) 0 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 24 0 (-24) 0 24 0 120 0 (-24) 0 24 0 (-24) 0]

private def p2 : RowPrice graph .second (.secondary 2 16) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 7, 1, 1, 7, 0, 0, 1, 1, 1, 1, 7, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 12, 24, 12, 12, 24, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 0 (-24) 24 0 (-24) (-120) 0 0 24 0 0 (-24) 0 0,
    scores 0 (-24) 0 0 (-24) 24 0 120 (-120) 0 (-24) 24 0 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 24 0 (-24) 24 0 120 0 0 (-24) 0 24 (-24) 0]

private def p3 : RowPrice graph .second (.secondary 3 16) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 7, 1, 7, 0, 0, 1, 1, 1, 1, 7, 1, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 12, 6, 18, 12, 18, 24, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 0 24 (-24) 0 (-24) (-120) 0 0 24 0 0 (-24) 0 0,
    scores 0 (-24) 0 (-24) 0 24 0 120 (-120) 0 (-24) 0 24 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 0 24 (-24) 24 0 120 0 0 0 (-24) 24 (-24) 0]

private def p4 : RowPrice graph .second (.secondary 4 16) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 7, 7, 0, 0, 1, 1, 1, 7, 1, 1, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 12, 18, 18, 24, 18, 12, 12, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 24 0 0 (-24) (-24) (-120) 0 0 0 24 (-24) 0 0 0,
    scores 0 (-24) (-24) 0 24 0 0 120 (-120) 0 0 (-24) 0 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 0 (-24) 24 24 0 120 0 0 0 24 (-24) (-24) 0]

private def p5 : RowPrice graph .second (.secondary 5 16) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 7, 0, 0, 1, 1, 1, 7, 7, 1, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 18, 12, 24, 18, 12, 18, 6, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 0 0 0 0 (-24) (-120) 0 0 24 24 (-24) (-24) 0 0,
    scores 0 (-24) 0 0 24 24 0 120 (-120) 0 (-24) (-24) 0 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 0 (-24) (-24) 24 0 120 0 0 0 24 24 (-24) 0]

private def p6 : RowPrice graph .second (.secondary 6 16) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 7, 1, 1, 7, 7, 1, 0]
  weight := ![18, 6, 20, 18, 20, 20, 18, 24, 12, 24, 12, 12, 12, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 0 0 0 0 0 (-120) 0 (-24) 24 24 (-24) (-24) 24 0,
    scores 0 24 0 0 24 24 0 120 (-120) 0 (-24) (-24) 0 0 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 0 (-24) (-24) 0 0 120 24 0 0 24 24 0 0]

private def p7 : RowPrice graph .second (.secondary 9 16) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 7, 0, 0, 1, 7, 1, 7, 1, 1, 0]
  weight := ![6, 18, 20, 18, 20, 20, 18, 18, 18, 18, 18, 18, 18, 6, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 0 0 0 0 (-24) (-120) 0 0 (-24) 24 (-24) 24 0 0,
    scores 0 (-24) 24 0 24 0 0 120 (-120) 0 0 (-24) 0 (-24) 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 (-24) 0 (-24) 0 24 0 120 0 24 0 24 0 (-24) 0]

private def p8 : RowPrice graph .second (.secondary 10 16) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 7, 0, 0, 1, 1, 7, 1, 7, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 18, 6, 18, 18, 18, 18, 6, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 0 0 0 0 (-24) (-120) 0 0 24 (-24) 24 (-24) 0 0,
    scores 0 (-24) 0 24 0 24 0 120 (-120) 0 (-24) 0 (-24) 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 (-24) 0 (-24) 24 0 120 0 0 24 0 24 (-24) 0]

private def p9 : RowPrice graph .second (.secondary 11 16) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 7, 0, 0, 1, 1, 1, 7, 7, 1, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 18, 12, 24, 18, 12, 18, 6, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 0 0 0 0 (-24) (-120) 0 0 24 24 (-24) (-24) 0 0,
    scores 0 (-24) 0 0 24 24 0 120 (-120) 0 (-24) (-24) 0 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 0 (-24) (-24) 24 0 120 0 0 0 24 24 (-24) 0]

private def p10 : RowPrice graph .second (.secondary 12 16) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 7, 0, 0, 1, 1, 1, 7, 7, 1, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 18, 12, 24, 18, 12, 18, 6, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 0 0 0 0 (-24) (-120) 0 0 24 24 (-24) (-24) 0 0,
    scores 0 (-24) 0 0 24 24 0 120 (-120) 0 (-24) (-24) 0 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 0 (-24) (-24) 24 0 120 0 0 0 24 24 (-24) 0]

private def p11 : RowPrice graph .second (.secondary 13 16) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 7, 7, 7, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 24, 18, 18, 12, 6, 12, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 0 0 0 0 0 (-120) 0 24 24 24 (-24) (-24) (-24) 0,
    scores 0 0 0 0 24 24 24 120 (-120) (-24) (-24) (-24) 0 0 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 0 (-24) (-24) (-24) 0 120 0 0 0 24 24 24 0]

private def p12 : RowPrice graph .second (.secondary 14 16) where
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
  kind := .second
  primary := p0
  secondary := [⟨(1, 16), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 16), p3⟩, ⟨(4, 16), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 16), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 16), p9⟩, ⟨(12, 16), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 16), p12⟩]
  covers := Or.inr rfl

end Row011

end Levine.Triangle.Price.Data
