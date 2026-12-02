import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row028

private def row : Roster.Record := Roster.records[28]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (4,3), (5,4), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
  heads := ![1, 2, 5]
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
    scores 40 8 8 (-8) (-8) 8 8 (-56) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
    scores 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0,
    scores (-40) 8 (-8) (-8) (-8) (-8) 8 8 56 8 (-8) (-8) (-8) (-8) 8 8]

private def p0 : RowPrice graph .second .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 30, 0, 0, 3, 0, 0, 3, 22, 0, 0, 4, 3, 0]
  weight := ![58, 62, 60, 10, 60, 60, 50, 32, 76, 44, 28, 28, 80, 40, 32]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 44 (-180) 60 76 132 (-420) (-60) 60 (-12) (-60) (-60) 132 60 (-60),
    scores 0 0 88 0 (-120) 0 (-72) 360 (-360) 72 0 120 0 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0,
    scores (-300) 132 (-132) 60 (-60) (-76) 60 60 420 (-12) 12 (-180) (-60) (-44) 60 60]

private def p1 : RowPrice graph .second (.secondary 1 48) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![3, 22, 30, 0, 4, 3, 0, 0, 3, 4, 0, 0, 0, 21, 0]
  weight := ![40, 80, 60, 28, 60, 60, 32, 28, 62, 58, 32, 14, 40, 80, 46]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 60 (-12) (-180) 60 132 60 (-420) (-60) 132 44 (-60) (-60) 76 (-12) (-60),
    scores 0 0 0 0 (-120) (-88) 72 360 (-360) (-72) 88 120 0 0 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0,
    scores (-300) 60 12 60 (-60) (-44) (-12) 60 420 60 (-132) (-180) (-60) (-76) 132 60]

private def p2 : RowPrice graph .second (.secondary 2 48) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 16, 0, 0, 3, 0, 0, 3, 8, 0, 0, 4, 7, 0]
  weight := ![26, 38, 32, 14, 32, 32, 18, 22, 34, 30, 10, 14, 34, 30, 18]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 160 32 16 (-96) 32 48 32 (-224) (-32) 48 16 (-32) (-32) 48 16 (-32),
    scores 0 0 32 0 (-64) 0 16 192 (-192) (-16) 0 64 0 (-32) 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0,
    scores (-160) 32 (-48) 32 (-32) (-48) 16 32 224 32 (-16) (-96) (-32) (-16) 48 32]

private def p3 : RowPrice graph .second (.secondary 3 48) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 0, 16, 0, 3, 0, 0, 3, 8, 0, 0, 4, 7, 0]
  weight := ![10, 22, 32, 30, 32, 32, 34, 22, 18, 14, 10, 30, 34, 30, 34]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 160 32 16 32 (-96) 48 32 (-224) (-32) 48 16 (-32) (-32) 48 16 (-32),
    scores 0 0 32 (-64) 0 0 16 192 (-192) (-16) 0 0 64 (-32) 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0,
    scores (-160) 32 (-48) (-32) 32 (-48) 16 32 224 32 (-16) (-32) (-96) (-16) 48 32]

private def p4 : RowPrice graph .second (.secondary 4 48) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 22, 3, 0, 0, 3, 0, 0, 0, 4, 21, 0]
  weight := ![62, 58, 60, 50, 60, 60, 10, 28, 76, 44, 32, 28, 40, 80, 32]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 60 132 (-180) 60 (-12) 60 (-420) (-60) 132 76 (-60) (-60) 44 (-12) (-60),
    scores 0 0 (-88) 0 (-120) 0 72 360 (-360) (-72) 0 120 0 88 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0,
    scores (-300) 60 (-44) 60 (-60) 12 (-12) 60 420 60 (-76) (-180) (-60) (-132) 132 60]

private def p5 : RowPrice graph .second (.secondary 5 48) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 0, 21, 0, 0, 3, 22, 0, 0, 4, 3, 0]
  weight := ![40, 80, 60, 28, 60, 60, 32, 32, 58, 62, 28, 46, 80, 40, 14]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 44 (-180) 60 76 (-12) (-420) (-60) 60 (-12) (-60) (-60) 132 60 (-60),
    scores 0 (-72) 88 0 (-120) 0 0 360 (-360) 0 0 120 0 (-88) 72 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0,
    scores (-300) 60 (-132) 60 (-60) (-76) 132 60 420 60 12 (-180) (-60) (-44) (-12) 60]

private def p6 : RowPrice graph .second (.secondary 6 48) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 0, 3, 0, 0, 21, 22, 0, 0, 4, 3, 0]
  weight := ![58, 62, 60, 10, 60, 60, 50, 50, 58, 62, 10, 46, 62, 58, 14]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 60 44 (-180) 60 76 60 (-420) (-60) (-12) (-12) (-60) (-60) 132 132 (-60),
    scores 0 72 88 0 (-120) 0 0 360 (-360) 0 0 120 0 (-88) (-72) 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0,
    scores (-300) (-12) (-132) 60 (-60) (-76) 60 60 420 132 12 (-180) (-60) (-44) 60 60]

private def p7 : RowPrice graph .second (.secondary 9 48) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 0, 3, 0, 0, 3, 22, 0, 0, 4, 21, 0]
  weight := ![40, 80, 60, 28, 60, 60, 32, 50, 76, 44, 10, 28, 62, 58, 32]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 60 44 (-180) 60 76 60 (-420) (-60) 132 (-12) (-60) (-60) 132 (-12) (-60),
    scores 0 0 88 0 (-120) 0 72 360 (-360) (-72) 0 120 0 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0,
    scores (-300) 60 (-132) 60 (-60) (-76) (-12) 60 420 60 12 (-180) (-60) (-44) 132 60]

private def p8 : RowPrice graph .second (.secondary 10 48) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 0, 0, 0, 3, 0, 0, 3, 8, 16, 0, 4, 7, 0]
  weight := ![26, 38, 32, 14, 32, 32, 18, 38, 18, 14, 26, 30, 18, 14, 34]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 160 32 16 (-32) (-32) 48 32 (-224) (-32) 48 16 (-96) 32 48 16 (-32),
    scores 0 0 32 64 0 0 16 192 (-192) (-16) 0 0 (-64) (-32) 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0,
    scores (-160) 32 (-48) (-96) (-32) (-48) 16 32 224 32 (-16) 32 (-32) (-16) 48 32]

private def p9 : RowPrice graph .second (.secondary 11 48) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 0, 0, 0, 3, 0, 0, 3, 8, 0, 16, 4, 7, 0]
  weight := ![10, 22, 32, 30, 32, 32, 34, 38, 34, 30, 26, 14, 18, 14, 18]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 160 32 16 (-32) (-32) 48 32 (-224) (-32) 48 16 32 (-96) 48 16 (-32),
    scores 0 0 32 0 64 0 16 192 (-192) (-16) 0 (-64) 0 (-32) 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0,
    scores (-160) 32 (-48) (-32) (-96) (-48) 16 32 224 32 (-16) (-32) 32 (-16) 48 32]

private def p10 : RowPrice graph .second (.secondary 12 48) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![3, 0, 30, 0, 4, 3, 0, 0, 3, 4, 0, 0, 22, 21, 0]
  weight := ![62, 58, 60, 50, 60, 60, 10, 50, 62, 58, 10, 14, 62, 58, 46]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 60 76 (-180) 60 44 60 (-420) (-60) 132 132 (-60) (-60) (-12) (-12) (-60),
    scores 0 0 0 0 (-120) 88 72 360 (-360) (-72) (-88) 120 0 0 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0,
    scores (-300) 60 (-76) 60 (-60) (-132) (-12) 60 420 60 (-44) (-180) (-60) 12 132 60]

private def p11 : RowPrice graph .second (.secondary 13 48) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 0, 3, 0, 0, 3, 22, 0, 0, 4, 21, 0]
  weight := ![40, 80, 60, 28, 60, 60, 32, 50, 76, 44, 10, 28, 62, 58, 32]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 60 44 (-180) 60 76 60 (-420) (-60) 132 (-12) (-60) (-60) 132 (-12) (-60),
    scores 0 0 88 0 (-120) 0 72 360 (-360) (-72) 0 120 0 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0,
    scores (-300) 60 (-132) 60 (-60) (-76) (-12) 60 420 60 12 (-180) (-60) (-44) 132 60]

private def p12 : RowPrice graph .second (.secondary 14 48) where
  m := m12
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

def record : Record where
  row := row
  graph := graph
  kind := .second
  primary := p0
  secondary := [⟨(1, 48), p1⟩, ⟨(2, 48), p2⟩, ⟨(3, 48), p3⟩, ⟨(4, 48), p4⟩, ⟨(5, 48), p5⟩, ⟨(6, 48), p6⟩, ⟨(9, 48), p7⟩, ⟨(10, 48), p8⟩, ⟨(11, 48), p9⟩, ⟨(12, 48), p10⟩, ⟨(13, 48), p11⟩, ⟨(14, 48), p12⟩]
  covers := Or.inr rfl

end Row028

namespace Row029

private def row : Roster.Record := Roster.records[29]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (1,0), (1,2), (3,4), (4,5), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
  heads := ![1, 2, 5]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8,
    scores 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0,
    scores (-56) (-8) 8 8 8 8 (-8) (-8) 40 (-8) 8 8 8 8 (-8) (-8)]

private def p0 : RowPrice graph .second .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 30, 0, 0, 3, 0, 0, 3, 22, 0, 0, 4, 3, 0]
  weight := ![58, 62, 60, 10, 60, 60, 50, 32, 76, 44, 28, 28, 80, 40, 32]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-76) (-60) 180 (-44) 12 (-300) 60 (-60) (-132) 60 60 12 (-60) 60,
    scores 0 0 88 0 (-120) 0 (-72) 360 (-360) 72 0 120 0 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0,
    scores (-420) 12 (-12) 180 60 44 (-60) (-60) 300 (-132) 132 (-60) 60 76 (-60) (-60)]

private def p1 : RowPrice graph .second (.secondary 1 48) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![3, 22, 30, 0, 4, 3, 0, 0, 3, 4, 0, 0, 0, 21, 0]
  weight := ![40, 80, 60, 28, 60, 60, 32, 28, 62, 58, 32, 14, 40, 80, 46]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-60) (-132) (-60) 180 12 (-60) (-300) 60 12 (-76) 60 60 (-44) (-132) 60,
    scores 0 0 0 0 (-120) (-88) 72 360 (-360) (-72) 88 120 0 0 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0,
    scores (-420) (-60) 132 180 60 76 (-132) (-60) 300 (-60) (-12) (-60) 60 44 12 (-60)]

private def p2 : RowPrice graph .second (.secondary 2 48) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 16, 0, 0, 3, 0, 0, 3, 8, 0, 0, 4, 7, 0]
  weight := ![26, 38, 32, 14, 32, 32, 18, 22, 34, 30, 10, 14, 34, 30, 18]
  coeff := ![
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 224 (-32) (-48) (-32) 96 (-16) (-32) (-160) 32 (-16) (-48) 32 32 (-16) (-48) 32,
    scores 0 0 32 0 (-64) 0 16 192 (-192) (-16) 0 64 0 (-32) 0 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-32) 16 96 32 16 (-48) (-32) 160 (-32) 48 (-32) 32 48 (-16) (-32)]

private def p3 : RowPrice graph .second (.secondary 3 48) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 0, 16, 0, 3, 0, 0, 3, 8, 0, 0, 4, 7, 0]
  weight := ![10, 22, 32, 30, 32, 32, 34, 22, 18, 14, 10, 30, 34, 30, 34]
  coeff := ![
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 224 (-32) (-48) 96 (-32) (-16) (-32) (-160) 32 (-16) (-48) 32 32 (-16) (-48) 32,
    scores 0 0 32 (-64) 0 0 16 192 (-192) (-16) 0 0 64 (-32) 0 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-32) 16 32 96 16 (-48) (-32) 160 (-32) 48 32 (-32) 48 (-16) (-32)]

private def p4 : RowPrice graph .second (.secondary 4 48) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 22, 3, 0, 0, 3, 0, 0, 0, 4, 21, 0]
  weight := ![62, 58, 60, 50, 60, 60, 10, 28, 76, 44, 32, 28, 40, 80, 32]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-60) 12 (-60) 180 (-132) (-60) (-300) 60 12 (-44) 60 60 (-76) (-132) 60,
    scores 0 0 (-88) 0 (-120) 0 72 360 (-360) (-72) 0 120 0 88 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0,
    scores (-420) (-60) 76 180 60 132 (-132) (-60) 300 (-60) 44 (-60) 60 (-12) 12 (-60)]

private def p5 : RowPrice graph .second (.secondary 5 48) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 0, 21, 0, 0, 3, 22, 0, 0, 4, 3, 0]
  weight := ![40, 80, 60, 28, 60, 60, 32, 32, 58, 62, 28, 46, 80, 40, 14]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 (-76) (-60) 180 (-44) (-132) (-300) 60 (-60) (-132) 60 60 12 (-60) 60,
    scores 0 (-72) 88 0 (-120) 0 0 360 (-360) 0 0 120 0 (-88) 72 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0,
    scores (-420) (-60) (-12) 180 60 44 12 (-60) 300 (-60) 132 (-60) 60 76 (-132) (-60)]

private def p6 : RowPrice graph .second (.secondary 6 48) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 0, 3, 0, 0, 21, 22, 0, 0, 4, 3, 0]
  weight := ![58, 62, 60, 10, 60, 60, 50, 50, 58, 62, 10, 46, 62, 58, 14]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-60) (-76) (-60) 180 (-44) (-60) (-300) 60 (-132) (-132) 60 60 12 12 60,
    scores 0 72 88 0 (-120) 0 0 360 (-360) 0 0 120 0 (-88) (-72) 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0,
    scores (-420) (-132) (-12) 180 60 44 (-60) (-60) 300 12 132 (-60) 60 76 (-60) (-60)]

private def p7 : RowPrice graph .second (.secondary 9 48) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 0, 3, 0, 0, 3, 22, 0, 0, 4, 21, 0]
  weight := ![40, 80, 60, 28, 60, 60, 32, 50, 76, 44, 10, 28, 62, 58, 32]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-60) (-76) (-60) 180 (-44) (-60) (-300) 60 12 (-132) 60 60 12 (-132) 60,
    scores 0 0 88 0 (-120) 0 72 360 (-360) (-72) 0 120 0 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0,
    scores (-420) (-60) (-12) 180 60 44 (-132) (-60) 300 (-60) 132 (-60) 60 76 12 (-60)]

private def p8 : RowPrice graph .second (.secondary 10 48) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 0, 0, 0, 3, 0, 0, 3, 8, 16, 0, 4, 7, 0]
  weight := ![26, 38, 32, 14, 32, 32, 18, 38, 18, 14, 26, 30, 18, 14, 34]
  coeff := ![
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 224 (-32) (-48) 32 32 (-16) (-32) (-160) 32 (-16) (-48) (-32) 96 (-16) (-48) 32,
    scores 0 0 32 64 0 0 16 192 (-192) (-16) 0 0 (-64) (-32) 0 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-32) 16 (-32) 32 16 (-48) (-32) 160 (-32) 48 96 32 48 (-16) (-32)]

private def p9 : RowPrice graph .second (.secondary 11 48) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 0, 0, 0, 3, 0, 0, 3, 8, 0, 16, 4, 7, 0]
  weight := ![10, 22, 32, 30, 32, 32, 34, 38, 34, 30, 26, 14, 18, 14, 18]
  coeff := ![
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 224 (-32) (-48) 32 32 (-16) (-32) (-160) 32 (-16) (-48) 96 (-32) (-16) (-48) 32,
    scores 0 0 32 0 64 0 16 192 (-192) (-16) 0 (-64) 0 (-32) 0 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-32) 16 32 (-32) 16 (-48) (-32) 160 (-32) 48 32 96 48 (-16) (-32)]

private def p10 : RowPrice graph .second (.secondary 12 48) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![3, 0, 30, 0, 4, 3, 0, 0, 3, 4, 0, 0, 22, 21, 0]
  weight := ![62, 58, 60, 50, 60, 60, 10, 50, 62, 58, 10, 14, 62, 58, 46]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-60) (-44) (-60) 180 (-76) (-60) (-300) 60 12 12 60 60 (-132) (-132) 60,
    scores 0 0 0 0 (-120) 88 72 360 (-360) (-72) (-88) 120 0 0 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0,
    scores (-420) (-60) 44 180 60 (-12) (-132) (-60) 300 (-60) 76 (-60) 60 132 12 (-60)]

private def p11 : RowPrice graph .second (.secondary 13 48) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 30, 0, 0, 3, 0, 0, 3, 22, 0, 0, 4, 21, 0]
  weight := ![40, 80, 60, 28, 60, 60, 32, 50, 76, 44, 10, 28, 62, 58, 32]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-60) (-76) (-60) 180 (-44) (-60) (-300) 60 12 (-132) 60 60 12 (-132) 60,
    scores 0 0 88 0 (-120) 0 72 360 (-360) (-72) 0 120 0 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores 0 120 (-120) 0 0 (-120) 120 0 0 120 (-120) 0 0 (-120) 120 0,
    scores (-420) (-60) (-12) 180 60 44 (-132) (-60) 300 (-60) 132 (-60) 60 76 12 (-60)]

private def p12 : RowPrice graph .second (.secondary 14 48) where
  m := m12
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

def record : Record where
  row := row
  graph := graph
  kind := .second
  primary := p0
  secondary := [⟨(1, 48), p1⟩, ⟨(2, 48), p2⟩, ⟨(3, 48), p3⟩, ⟨(4, 48), p4⟩, ⟨(5, 48), p5⟩, ⟨(6, 48), p6⟩, ⟨(9, 48), p7⟩, ⟨(10, 48), p8⟩, ⟨(11, 48), p9⟩, ⟨(12, 48), p10⟩, ⟨(13, 48), p11⟩, ⟨(14, 48), p12⟩]
  covers := Or.inr rfl

end Row029

namespace Row030

private def row : Roster.Record := Roster.records[30]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (1,0), (1,2), (3,4), (5,4), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
  heads := ![1, 2, 5]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8,
    scores (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16),
    scores (-40) 8 (-8) (-8) (-8) (-8) 8 8 56 8 (-8) (-8) (-8) (-8) 8 8]

private def p0 : RowPrice graph .second .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 7, 1, 2, 1, 0, 0, 1, 8, 1, 1, 0, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 26, 10, 12, 14, 24, 12, 10]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-12) (-4) 44 (-28) 4 (-100) 20 (-20) (-52) 20 20 12 (-20) 20,
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 (-52) 4 (-20) (-12) 20 20 140 (-4) 12 (-44) (-20) (-28) 20 20]

private def p1 : RowPrice graph .second (.secondary 1 16) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![7, 8, 7, 1, 0, 1, 0, 0, 1, 0, 1, 1, 2, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 6, 16, 20, 18, 4, 18, 18, 20]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-52) (-4) 44 12 4 (-100) 20 (-20) (-12) 20 20 (-28) (-20) 20,
    scores 0 0 0 0 (-24) (-24) (-24) 120 (-120) 24 24 24 0 0 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 12 4 (-20) (-28) 20 20 140 (-4) (-52) (-44) (-20) (-12) 20 20]

private def p2 : RowPrice graph .second (.secondary 2 16) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 7, 1, 2, 1, 0, 0, 1, 8, 1, 1, 0, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 26, 10, 12, 14, 24, 12, 10]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-12) (-4) 44 (-28) 4 (-100) 20 (-20) (-52) 20 20 12 (-20) 20,
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 (-52) 4 (-20) (-12) 20 20 140 (-4) 12 (-44) (-20) (-28) 20 20]

private def p3 : RowPrice graph .second (.secondary 3 16) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 1, 7, 2, 1, 0, 0, 1, 8, 1, 1, 0, 1, 0]
  weight := ![12, 12, 20, 12, 20, 20, 24, 12, 20, 4, 12, 20, 24, 12, 16]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-12) 44 (-4) (-28) 4 (-100) 20 (-20) (-52) 20 20 12 (-20) 20,
    scores 0 0 24 (-24) 0 0 (-24) 120 (-120) 24 0 0 24 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 (-52) (-20) 4 (-12) 20 20 140 (-4) 12 (-20) (-44) (-28) 20 20]

private def p4 : RowPrice graph .second (.secondary 4 16) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 7, 1, 8, 1, 0, 0, 1, 2, 1, 1, 0, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 6, 26, 10, 18, 14, 18, 18, 10]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) 12 (-4) 44 (-52) 4 (-100) 20 (-20) (-28) 20 20 (-12) (-20) 20,
    scores 0 0 (-24) 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 (-28) 4 (-20) 12 20 20 140 (-4) (-12) (-44) (-20) (-52) 20 20]

private def p5 : RowPrice graph .second (.secondary 5 16) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![1, 0, 7, 1, 2, 7, 0, 0, 1, 8, 1, 1, 0, 1, 0]
  weight := ![12, 24, 20, 12, 20, 20, 12, 12, 20, 16, 12, 20, 24, 12, 4]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 4 (-12) (-4) 44 (-28) (-44) (-100) 20 (-20) (-52) 20 20 12 (-20) 20,
    scores 0 (-24) 24 0 (-24) 0 0 120 (-120) 0 0 24 0 (-24) 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 20 (-52) 4 (-20) (-12) 44 20 140 20 12 (-44) (-20) (-28) (-4) 20]

private def p6 : RowPrice graph .second (.secondary 6 16) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![1, 0, 7, 1, 2, 1, 0, 0, 7, 8, 1, 1, 0, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 18, 20, 16, 6, 20, 18, 18, 4]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-20) (-12) (-4) 44 (-28) (-20) (-100) 20 (-44) (-52) 20 20 12 4 20,
    scores 0 24 24 0 (-24) 0 0 120 (-120) 0 0 24 0 (-24) (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) (-4) (-52) 4 (-20) (-12) 20 20 140 44 12 (-44) (-20) (-28) 20 20]

private def p7 : RowPrice graph .second (.secondary 9 16) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 7, 1, 2, 1, 0, 0, 1, 8, 1, 1, 0, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 26, 10, 12, 14, 24, 12, 10]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-12) (-4) 44 (-28) 4 (-100) 20 (-20) (-52) 20 20 12 (-20) 20,
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 (-52) 4 (-20) (-12) 20 20 140 (-4) 12 (-44) (-20) (-28) 20 20]

private def p8 : RowPrice graph .second (.secondary 10 16) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 1, 1, 2, 1, 0, 0, 1, 8, 7, 1, 0, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 18, 20, 4, 18, 20, 18, 6, 16]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-12) 20 20 (-28) 4 (-100) 20 (-20) (-52) (-4) 44 12 (-20) 20,
    scores 0 0 24 24 0 0 (-24) 120 (-120) 24 0 0 (-24) (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 (-52) (-44) (-20) (-12) 20 20 140 (-4) 12 4 (-20) (-28) 20 20]

private def p9 : RowPrice graph .second (.secondary 11 16) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![7, 0, 1, 1, 2, 1, 0, 0, 1, 8, 1, 7, 0, 1, 0]
  weight := ![12, 12, 20, 12, 20, 20, 24, 18, 26, 10, 18, 14, 18, 6, 10]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-12) 20 20 (-28) 4 (-100) 20 (-20) (-52) 44 (-4) 12 (-20) 20,
    scores 0 0 24 0 24 0 (-24) 120 (-120) 24 0 (-24) 0 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 (-52) (-20) (-44) (-12) 20 20 140 (-4) 12 (-20) 4 (-28) 20 20]

private def p10 : RowPrice graph .second (.secondary 12 16) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![7, 2, 7, 1, 0, 1, 0, 0, 1, 0, 1, 1, 8, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 16, 20, 12, 4, 24, 12, 20]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-28) (-4) 44 (-12) 4 (-100) 20 (-20) 12 20 20 (-52) (-20) 20,
    scores 0 0 0 0 (-24) 24 (-24) 120 (-120) 24 (-24) 24 0 0 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 44 (-12) 4 (-20) (-52) 20 20 140 (-4) (-28) (-44) (-20) 12 20 20]

private def p11 : RowPrice graph .second (.secondary 13 16) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![1, 0, 7, 1, 2, 1, 0, 0, 1, 8, 1, 1, 0, 7, 0]
  weight := ![12, 24, 20, 12, 20, 20, 12, 18, 26, 10, 6, 14, 18, 18, 10]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-20) (-12) (-4) 44 (-28) (-20) (-100) 20 4 (-52) 20 20 12 (-44) 20,
    scores 0 0 24 0 (-24) 0 24 120 (-120) (-24) 0 24 0 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores (-100) 20 (-52) 4 (-20) (-12) (-4) 20 140 20 12 (-44) (-20) (-28) 44 20]

private def p12 : RowPrice graph .second (.secondary 14 16) where
  m := m12
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

def record : Record where
  row := row
  graph := graph
  kind := .second
  primary := p0
  secondary := [⟨(1, 16), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 16), p3⟩, ⟨(4, 16), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 16), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 16), p9⟩, ⟨(12, 16), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 16), p12⟩]
  covers := Or.inr rfl

end Row030

namespace Row031

private def row : Roster.Record := Roster.records[31]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (1,0), (1,2), (4,3), (4,5), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
  heads := ![1, 2, 5]
  size_eq := rfl
  edges_eq := by decide
  heads_eq := by decide
  distinct := by decide

private def m0 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 6, 6, 6, 6, 6]
  coeff := ![
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
    scores 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16,
    scores (-56) (-8) 8 8 8 8 (-8) (-8) 40 (-8) 8 8 8 8 (-8) (-8)]

private def p0 : RowPrice graph .second .primary where
  m := m0
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m1 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 21, 3, 0, 3, 0, 0, 3, 22, 3, 3, 4, 3, 0]
  weight := ![52, 56, 60, 16, 60, 60, 56, 38, 70, 38, 34, 34, 74, 34, 38]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-76) (-12) 132 (-44) 12 (-300) 60 (-60) (-132) 60 60 12 (-60) 60,
    scores 0 0 88 0 (-72) 0 (-72) 360 (-360) 72 0 72 0 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 (-12) 132 60 44 (-60) (-60) 300 (-132) 132 (-12) 60 76 (-60) (-60)]

private def p1 : RowPrice graph .second (.secondary 1 48) where
  m := m1
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m2 : Model graph.n where
  edge := graph.edge
  normal := ![21, 22, 21, 3, 4, 3, 0, 0, 3, 4, 3, 3, 0, 3, 0]
  weight := ![52, 56, 60, 16, 60, 60, 56, 16, 56, 52, 56, 20, 52, 56, 52]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-132) (-12) 132 12 12 (-300) 60 (-60) (-76) 60 60 (-44) (-60) 60,
    scores 0 0 0 0 (-72) (-88) (-72) 360 (-360) 72 88 72 0 0 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 132 132 60 76 (-60) (-60) 300 (-132) (-12) (-12) 60 44 (-60) (-60)]

private def p2 : RowPrice graph .second (.secondary 2 48) where
  m := m2
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m3 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 21, 3, 0, 3, 0, 0, 3, 22, 3, 3, 4, 3, 0]
  weight := ![52, 56, 60, 16, 60, 60, 56, 38, 70, 38, 34, 34, 74, 34, 38]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-76) (-12) 132 (-44) 12 (-300) 60 (-60) (-132) 60 60 12 (-60) 60,
    scores 0 0 88 0 (-72) 0 (-72) 360 (-360) 72 0 72 0 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 (-12) 132 60 44 (-60) (-60) 300 (-132) 132 (-12) 60 76 (-60) (-60)]

private def p3 : RowPrice graph .second (.secondary 3 48) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 3, 21, 0, 3, 0, 0, 3, 22, 3, 3, 4, 3, 0]
  weight := ![34, 38, 60, 34, 60, 60, 74, 38, 52, 20, 34, 52, 74, 34, 56]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-76) 132 (-12) (-44) 12 (-300) 60 (-60) (-132) 60 60 12 (-60) 60,
    scores 0 0 88 (-72) 0 0 (-72) 360 (-360) 72 0 0 72 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 (-12) 60 132 44 (-60) (-60) 300 (-132) 132 60 (-12) 76 (-60) (-60)]

private def p4 : RowPrice graph .second (.secondary 4 48) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 21, 3, 22, 3, 0, 0, 3, 0, 3, 3, 4, 3, 0]
  weight := ![74, 34, 60, 38, 60, 60, 34, 16, 70, 38, 56, 34, 52, 56, 38]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) 12 (-12) 132 (-132) 12 (-300) 60 (-60) (-44) 60 60 (-76) (-60) 60,
    scores 0 0 (-88) 0 (-72) 0 (-72) 360 (-360) 72 0 72 0 88 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 76 132 60 132 (-60) (-60) 300 (-132) 44 (-12) 60 (-12) (-60) (-60)]

private def p5 : RowPrice graph .second (.secondary 5 48) where
  m := m5
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m6 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 21, 3, 0, 21, 0, 0, 3, 22, 3, 3, 4, 3, 0]
  weight := ![34, 74, 60, 34, 60, 60, 38, 38, 52, 56, 34, 52, 74, 34, 20]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 (-76) (-12) 132 (-44) (-132) (-300) 60 (-60) (-132) 60 60 12 (-60) 60,
    scores 0 (-72) 88 0 (-72) 0 0 360 (-360) 0 0 72 0 (-88) 72 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) (-60) (-12) 132 60 44 12 (-60) 300 (-60) 132 (-12) 60 76 (-132) (-60)]

private def p6 : RowPrice graph .second (.secondary 6 48) where
  m := m6
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m7 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 21, 3, 0, 3, 0, 0, 21, 22, 3, 3, 4, 3, 0]
  weight := ![52, 56, 60, 16, 60, 60, 56, 56, 52, 56, 16, 52, 56, 52, 20]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-60) (-76) (-12) 132 (-44) (-60) (-300) 60 (-132) (-132) 60 60 12 12 60,
    scores 0 72 88 0 (-72) 0 0 360 (-360) 0 0 72 0 (-88) (-72) 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) (-132) (-12) 132 60 44 (-60) (-60) 300 12 132 (-12) 60 76 (-60) (-60)]

private def p7 : RowPrice graph .second (.secondary 9 48) where
  m := m7
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m8 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 21, 3, 0, 3, 0, 0, 3, 22, 3, 3, 4, 3, 0]
  weight := ![52, 56, 60, 16, 60, 60, 56, 38, 70, 38, 34, 34, 74, 34, 38]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-76) (-12) 132 (-44) 12 (-300) 60 (-60) (-132) 60 60 12 (-60) 60,
    scores 0 0 88 0 (-72) 0 (-72) 360 (-360) 72 0 72 0 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 (-12) 132 60 44 (-60) (-60) 300 (-132) 132 (-12) 60 76 (-60) (-60)]

private def p8 : RowPrice graph .second (.secondary 10 48) where
  m := m8
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m9 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 3, 3, 0, 3, 0, 0, 3, 22, 21, 3, 4, 3, 0]
  weight := ![52, 56, 60, 16, 60, 60, 56, 56, 52, 20, 52, 52, 56, 16, 56]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-76) 60 60 (-44) 12 (-300) 60 (-60) (-132) (-12) 132 12 (-60) 60,
    scores 0 0 88 72 0 0 (-72) 360 (-360) 72 0 0 (-72) (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 (-12) (-12) 60 44 (-60) (-60) 300 (-132) 132 132 60 76 (-60) (-60)]

private def p9 : RowPrice graph .second (.secondary 11 48) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![21, 4, 3, 3, 0, 3, 0, 0, 3, 22, 3, 21, 4, 3, 0]
  weight := ![34, 38, 60, 34, 60, 60, 74, 56, 70, 38, 52, 34, 56, 16, 38]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-76) 60 60 (-44) 12 (-300) 60 (-60) (-132) 132 (-12) 12 (-60) 60,
    scores 0 0 88 0 72 0 (-72) 360 (-360) 72 0 (-72) 0 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 (-12) 60 (-12) 44 (-60) (-60) 300 (-132) 132 60 132 76 (-60) (-60)]

private def p10 : RowPrice graph .second (.secondary 12 48) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![21, 0, 21, 3, 4, 3, 0, 0, 3, 4, 3, 3, 22, 3, 0]
  weight := ![74, 34, 60, 38, 60, 60, 34, 38, 56, 52, 34, 20, 74, 34, 52]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) (-44) (-12) 132 (-76) 12 (-300) 60 (-60) 12 60 60 (-132) (-60) 60,
    scores 0 0 0 0 (-72) 88 (-72) 360 (-360) 72 (-88) 72 0 0 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) 12 44 132 60 (-12) (-60) (-60) 300 (-132) 76 (-12) 60 132 (-60) (-60)]

private def p11 : RowPrice graph .second (.secondary 13 48) where
  m := m11
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

private def m12 : Model graph.n where
  edge := graph.edge
  normal := ![3, 4, 21, 3, 0, 3, 0, 0, 3, 22, 3, 3, 4, 21, 0]
  weight := ![34, 74, 60, 34, 60, 60, 38, 56, 70, 38, 16, 34, 56, 52, 38]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-60) (-76) (-12) 132 (-44) (-60) (-300) 60 12 (-132) 60 60 12 (-132) 60,
    scores 0 0 88 0 (-72) 0 72 360 (-360) (-72) 0 72 0 (-88) 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120,
    scores (-420) (-60) (-12) 132 60 44 (-132) (-60) 300 (-60) 132 (-12) 60 76 12 (-60)]

private def p12 : RowPrice graph .second (.secondary 14 48) where
  m := m12
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide +kernel
  ratio := by unfold slope; decide
  cost := by
    rw [← fastCost_eq _ _ graph.distinct]
    decide +kernel

def record : Record where
  row := row
  graph := graph
  kind := .second
  primary := p0
  secondary := [⟨(1, 48), p1⟩, ⟨(2, 48), p2⟩, ⟨(3, 48), p3⟩, ⟨(4, 48), p4⟩, ⟨(5, 48), p5⟩, ⟨(6, 48), p6⟩, ⟨(9, 48), p7⟩, ⟨(10, 48), p8⟩, ⟨(11, 48), p9⟩, ⟨(12, 48), p10⟩, ⟨(13, 48), p11⟩, ⟨(14, 48), p12⟩]
  covers := Or.inr rfl

end Row031

end Levine.Triangle.Price.Data
