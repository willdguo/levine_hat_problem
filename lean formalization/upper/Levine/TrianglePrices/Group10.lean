import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row040

private def row : Roster.Record := Roster.records[40]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,2), (4,5), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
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
    scores (-8) 8 (-8) 8 8 (-8) 8 40 (-56) 8 (-8) 8 8 (-8) 8 (-8),
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8,
    scores 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8,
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
  normal := ![4, 0, 0, 0, 4, 0, 0, 0, 1, 1, 4, 1, 0, 0, 0]
  weight := ![13, 5, 10, 5, 10, 10, 7, 7, 10, 2, 13, 10, 5, 5, 8]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 (-6) 26 (-10) (-10) (-6) 26 (-70) (-10) 6 6 (-22) 2 14 14 (-10),
    scores (-10) 14 (-22) 26 14 (-10) (-6) 50 (-70) 26 (-10) 6 (-6) 2 6 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) 2 6 (-6) 6 26 (-10) (-10) 50 (-22) 14 26 14 (-6) (-10) (-10)]

private def p1 : RowPrice graph .second (.secondary 1 8) where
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
  normal := ![0, 4, 0, 0, 0, 4, 0, 0, 0, 0, 4, 1, 1, 1, 0]
  weight := ![5, 13, 10, 7, 10, 10, 5, 7, 2, 10, 13, 8, 5, 5, 10]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 (-6) (-10) (-10) 26 (-6) (-70) (-10) 14 14 (-22) 2 6 6 (-10),
    scores (-10) (-6) (-10) 26 14 (-22) 14 50 (-70) 6 2 6 (-6) (-10) 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 26 (-6) 6 6 2 (-10) 50 (-10) (-6) 26 14 14 (-22) (-10)]

private def p2 : RowPrice graph .second (.secondary 2 8) where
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
  normal := ![0, 0, 4, 1, 4, 4, 0, 0, 0, 1, 0, 0, 0, 1, 0]
  weight := ![8, 10, 10, 10, 10, 10, 2, 2, 10, 8, 8, 10, 10, 10, 2]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 26 (-22) 2 (-6) (-6) (-70) (-10) 14 6 (-10) (-10) 14 6 (-10),
    scores (-10) (-6) (-22) 6 (-6) (-10) 14 50 (-70) 6 (-10) 26 14 2 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 6 26 14 26 2 (-10) 50 (-10) 14 (-6) 6 (-6) (-22) (-10)]

private def p3 : RowPrice graph .second (.secondary 3 8) where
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
  normal := ![0, 0, 1, 4, 4, 4, 0, 0, 0, 1, 0, 0, 0, 1, 0]
  weight := ![5, 7, 10, 13, 10, 10, 5, 2, 7, 5, 8, 13, 10, 10, 5]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 26 2 (-22) (-6) (-6) (-70) (-10) 14 6 (-10) (-10) 14 6 (-10),
    scores (-10) (-6) (-22) (-6) 6 (-10) 14 50 (-70) 6 (-10) 14 26 2 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 6 14 26 26 2 (-10) 50 (-10) 14 6 (-6) (-6) (-22) (-10)]

private def p4 : RowPrice graph .second (.secondary 4 8) where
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
  normal := ![0, 0, 0, 0, 4, 4, 0, 0, 0, 1, 4, 1, 0, 1, 0]
  weight := ![8, 10, 10, 10, 10, 10, 2, 7, 7, 5, 13, 13, 5, 5, 5]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 26 (-10) (-10) (-6) (-6) (-70) (-10) 14 6 (-22) 2 14 6 (-10),
    scores (-10) (-6) (-22) 26 14 (-10) 14 50 (-70) 6 (-10) 6 (-6) 2 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 6 (-6) 6 26 2 (-10) 50 (-10) 14 26 14 (-6) (-22) (-10)]

private def p5 : RowPrice graph .second (.secondary 5 8) where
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
  normal := ![0, 0, 0, 0, 4, 4, 0, 0, 0, 1, 4, 1, 0, 1, 0]
  weight := ![8, 10, 10, 10, 10, 10, 2, 7, 7, 5, 13, 13, 5, 5, 5]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 26 (-10) (-10) (-6) (-6) (-70) (-10) 14 6 (-22) 2 14 6 (-10),
    scores (-10) (-6) (-22) 26 14 (-10) 14 50 (-70) 6 (-10) 6 (-6) 2 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 6 (-6) 6 26 2 (-10) 50 (-10) 14 26 14 (-6) (-22) (-10)]

private def p6 : RowPrice graph .second (.secondary 6 8) where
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
  normal := ![1, 0, 0, 0, 4, 0, 0, 0, 4, 1, 4, 1, 0, 0, 0]
  weight := ![13, 5, 10, 5, 10, 10, 7, 10, 7, 5, 10, 13, 2, 8, 5]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 6 26 (-10) (-10) (-6) 14 (-70) (-10) (-6) 6 (-22) 2 14 26 (-10),
    scores (-10) 26 (-22) 26 14 (-10) 6 50 (-70) 14 (-10) 6 (-6) 2 (-6) (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-22) 6 (-6) 6 26 (-10) (-10) 50 2 14 26 14 (-6) (-10) (-10)]

private def p7 : RowPrice graph .second (.secondary 9 8) where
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
  normal := ![0, 0, 0, 0, 1, 4, 0, 0, 0, 4, 4, 1, 0, 1, 0]
  weight := ![5, 13, 10, 7, 10, 10, 5, 10, 7, 5, 10, 13, 8, 2, 5]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 14 (-10) (-10) 6 (-6) (-70) (-10) 14 (-6) (-22) 2 26 6 (-10),
    scores (-10) (-6) 2 26 14 (-10) 14 50 (-70) 6 (-10) 6 (-6) (-22) 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) (-6) (-6) 6 14 2 (-10) 50 (-10) 26 26 14 6 (-22) (-10)]

private def p8 : RowPrice graph .second (.secondary 10 8) where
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
  normal := ![0, 0, 0, 0, 4, 4, 0, 0, 0, 1, 4, 1, 0, 1, 0]
  weight := ![8, 10, 10, 10, 10, 10, 2, 7, 7, 5, 13, 13, 5, 5, 5]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 26 (-10) (-10) (-6) (-6) (-70) (-10) 14 6 (-22) 2 14 6 (-10),
    scores (-10) (-6) (-22) 26 14 (-10) 14 50 (-70) 6 (-10) 6 (-6) 2 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 6 (-6) 6 26 2 (-10) 50 (-10) 14 26 14 (-6) (-22) (-10)]

private def p9 : RowPrice graph .second (.secondary 11 8) where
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
  normal := ![0, 0, 0, 0, 4, 4, 0, 0, 0, 1, 1, 4, 0, 1, 0]
  weight := ![5, 7, 10, 13, 10, 10, 5, 7, 10, 8, 13, 10, 5, 5, 2]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 26 (-10) (-10) (-6) (-6) (-70) (-10) 14 6 2 (-22) 14 6 (-10),
    scores (-10) (-6) (-22) 14 26 (-10) 14 50 (-70) 6 (-10) (-6) 6 2 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 6 6 (-6) 26 2 (-10) 50 (-10) 14 14 26 (-6) (-22) (-10)]

private def p10 : RowPrice graph .second (.secondary 12 8) where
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
  normal := ![0, 1, 0, 0, 0, 4, 0, 0, 0, 0, 4, 1, 4, 1, 0]
  weight := ![8, 10, 10, 10, 10, 10, 2, 10, 2, 10, 10, 8, 8, 2, 10]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 26 6 (-10) (-10) 14 (-6) (-70) (-10) 14 26 (-22) 2 (-6) 6 (-10),
    scores (-10) (-6) (-10) 26 14 2 14 50 (-70) 6 (-22) 6 (-6) (-10) 26 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 14 (-6) 6 (-6) 2 (-10) 50 (-10) 6 26 14 26 (-22) (-10)]

private def p11 : RowPrice graph .second (.secondary 13 8) where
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
  normal := ![0, 0, 0, 0, 4, 1, 0, 0, 0, 1, 4, 1, 0, 4, 0]
  weight := ![8, 10, 10, 10, 10, 10, 2, 10, 10, 2, 10, 10, 2, 8, 8]
  coeff := ![
    scores 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10 10 (-10) (-10) 10,
    scores 50 14 26 (-10) (-10) (-6) 6 (-70) (-10) 26 6 (-22) 2 14 (-6) (-10),
    scores (-10) 6 (-22) 26 14 (-10) 26 50 (-70) (-6) (-10) 6 (-6) 2 14 (-10),
    scores 10 (-10) 10 (-10) (-10) 10 (-10) 10 10 (-10) 10 (-10) (-10) 10 (-10) 10,
    scores 10 10 (-10) (-10) (-10) (-10) 10 10 10 10 (-10) (-10) (-10) (-10) 10 10,
    scores (-70) (-10) 6 (-6) 6 26 (-22) (-10) 50 (-10) 14 26 14 (-6) 2 (-10)]

private def p12 : RowPrice graph .second (.secondary 14 8) where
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
  secondary := [⟨(1, 8), p1⟩, ⟨(2, 8), p2⟩, ⟨(3, 8), p3⟩, ⟨(4, 8), p4⟩, ⟨(5, 8), p5⟩, ⟨(6, 8), p6⟩, ⟨(9, 8), p7⟩, ⟨(10, 8), p8⟩, ⟨(11, 8), p9⟩, ⟨(12, 8), p10⟩, ⟨(13, 8), p11⟩, ⟨(14, 8), p12⟩]
  covers := Or.inr rfl

end Row040

namespace Row041

private def row : Roster.Record := Roster.records[41]

private def graph : Graph row where
  n := 7
  edge := ![(2,3), (2,3), (0,1), (2,3), (1,4), (4,5), (2,3), (3,6), (2,6), (2,6), (3,6), (2,6), (3,6), (3,6), (2,6)]
  heads := ![2, 3, 6]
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
    scores 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0,
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0,
    scores (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8),
    scores (-48) 0 0 0 0 0 0 0 48 0 0 0 0 0 0 0]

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
  normal := ![16, 3, 16, 0, 3, 0, 0, 0, 0, 7, 0, 0, 3, 0, 0]
  weight := ![38, 26, 32, 6, 32, 32, 26, 10, 42, 22, 22, 10, 42, 22, 22]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 (-64) 0 (-64) 64 0 64 (-192) 0 0 (-16) 0 0 16 0 0,
    scores 0 0 16 0 (-64) 0 (-64) 192 (-192) 64 0 64 0 (-16) 0 0,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 64 (-16) 64 0 0 0 0 192 (-64) 16 (-64) 0 0 0 0]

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
  normal := ![0, 7, 10, 0, 1, 0, 0, 0, 0, 1, 0, 0, 1, 10, 0]
  weight := ![12, 28, 20, 12, 20, 20, 8, 12, 22, 18, 8, 2, 12, 28, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 0 (-24) (-40) 40 24 0 (-120) 0 40 0 0 0 0 (-40) 0,
    scores 0 0 0 0 (-40) (-24) 40 120 (-120) (-40) 24 40 0 0 0 0,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 24 40 0 0 (-40) 0 120 0 (-24) (-40) 0 0 40 0]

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
  normal := ![0, 3, 16, 0, 3, 0, 0, 0, 0, 7, 0, 0, 3, 16, 0]
  weight := ![22, 42, 32, 22, 32, 32, 10, 26, 42, 22, 6, 10, 26, 38, 22]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 0 0 (-64) 64 0 0 (-192) 0 64 (-16) 0 0 16 (-64) 0,
    scores 0 0 16 0 (-64) 0 64 192 (-192) (-64) 0 64 0 (-16) 0 0,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 (-16) 64 0 0 (-64) 0 192 0 16 (-64) 0 0 64 0]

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
  normal := ![0, 3, 0, 16, 3, 0, 0, 0, 0, 7, 0, 0, 3, 16, 0]
  weight := ![6, 26, 32, 38, 32, 32, 26, 26, 26, 6, 6, 26, 26, 38, 38]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 0 0 64 (-64) 0 0 (-192) 0 64 (-16) 0 0 16 (-64) 0,
    scores 0 0 16 (-64) 0 0 64 192 (-192) (-64) 0 0 64 (-16) 0 0,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 (-16) 0 64 0 (-64) 0 192 0 16 0 (-64) 0 64 0]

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
  normal := ![0, 1, 10, 0, 7, 0, 0, 0, 0, 1, 0, 0, 1, 10, 0]
  weight := ![18, 22, 20, 18, 20, 20, 2, 12, 28, 12, 8, 8, 12, 28, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 0 24 (-40) 40 (-24) 0 (-120) 0 40 0 0 0 0 (-40) 0,
    scores 0 0 (-24) 0 (-40) 0 40 120 (-120) (-40) 0 40 0 24 0 0,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 40 0 24 (-40) 0 120 0 0 (-40) 0 (-24) 40 0]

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
  normal := ![0, 3, 16, 0, 3, 16, 0, 0, 0, 7, 0, 0, 3, 0, 0]
  weight := ![22, 42, 32, 22, 32, 32, 10, 10, 26, 38, 22, 26, 42, 22, 6]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 64 0 (-64) 64 0 (-64) (-192) 0 0 (-16) 0 0 16 0 0,
    scores 0 (-64) 16 0 (-64) 0 0 192 (-192) 0 0 64 0 (-16) 64 0,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 (-16) 64 0 0 64 0 192 0 16 (-64) 0 0 (-64) 0]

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
  normal := ![0, 3, 16, 0, 3, 0, 0, 0, 16, 7, 0, 0, 3, 0, 0]
  weight := ![38, 26, 32, 6, 32, 32, 26, 26, 26, 38, 6, 26, 26, 38, 6]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 0 0 (-64) 64 0 0 (-192) 0 (-64) (-16) 0 0 16 64 0,
    scores 0 64 16 0 (-64) 0 0 192 (-192) 0 0 64 0 (-16) (-64) 0,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) (-64) (-16) 64 0 0 0 0 192 64 16 (-64) 0 0 0 0]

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
  normal := ![0, 1, 10, 0, 1, 0, 0, 0, 0, 7, 0, 0, 1, 10, 0]
  weight := ![12, 28, 20, 12, 20, 20, 8, 18, 28, 12, 2, 8, 18, 22, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 0 0 (-40) 40 0 0 (-120) 0 40 (-24) 0 0 24 (-40) 0,
    scores 0 0 24 0 (-40) 0 40 120 (-120) (-40) 0 40 0 (-24) 0 0,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 (-24) 40 0 0 (-40) 0 120 0 24 (-40) 0 0 40 0]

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
  normal := ![0, 3, 0, 0, 3, 0, 0, 0, 0, 7, 16, 0, 3, 16, 0]
  weight := ![22, 42, 32, 22, 32, 32, 10, 42, 26, 6, 22, 26, 10, 22, 38]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 0 0 0 0 0 0 (-192) 0 64 (-16) (-64) 64 16 (-64) 0,
    scores 0 0 16 64 0 0 64 192 (-192) (-64) 0 0 (-64) (-16) 0 0,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 (-16) (-64) 0 0 (-64) 0 192 0 16 64 0 0 64 0]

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
  normal := ![0, 3, 0, 0, 3, 0, 0, 0, 0, 7, 0, 16, 3, 16, 0]
  weight := ![6, 26, 32, 38, 32, 32, 26, 42, 42, 22, 22, 10, 10, 22, 22]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 0 0 0 0 0 0 (-192) 0 64 (-16) 64 (-64) 16 (-64) 0,
    scores 0 0 16 0 64 0 64 192 (-192) (-64) 0 (-64) 0 (-16) 0 0,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 (-16) 0 (-64) 0 (-64) 0 192 0 16 0 64 0 64 0]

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
  normal := ![0, 1, 10, 0, 1, 0, 0, 0, 0, 1, 0, 0, 7, 10, 0]
  weight := ![18, 22, 20, 18, 20, 20, 2, 18, 22, 18, 2, 2, 18, 22, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 0 0 (-40) 40 0 0 (-120) 0 40 24 0 0 (-24) (-40) 0,
    scores 0 0 0 0 (-40) 24 40 120 (-120) (-40) (-24) 40 0 0 0 0,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 40 0 (-24) (-40) 0 120 0 0 (-40) 0 24 40 0]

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
  normal := ![0, 3, 16, 0, 3, 0, 0, 0, 0, 7, 0, 0, 3, 16, 0]
  weight := ![22, 42, 32, 22, 32, 32, 10, 26, 42, 22, 6, 10, 26, 38, 22]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 0 0 (-64) 64 0 0 (-192) 0 64 (-16) 0 0 16 (-64) 0,
    scores 0 0 16 0 (-64) 0 64 192 (-192) (-64) 0 64 0 (-16) 0 0,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 (-16) 64 0 0 (-64) 0 192 0 16 (-64) 0 0 64 0]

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
  secondary := [⟨(1, 48), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 48), p3⟩, ⟨(4, 48), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 48), p6⟩, ⟨(9, 48), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 48), p9⟩, ⟨(12, 48), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 48), p12⟩]
  covers := Or.inr rfl

end Row041

namespace Row042

private def row : Roster.Record := Roster.records[42]

private def graph : Graph row where
  n := 7
  edge := ![(2,3), (2,3), (0,1), (2,3), (1,4), (5,4), (2,3), (3,6), (2,6), (2,6), (3,6), (2,6), (3,6), (3,6), (2,6)]
  heads := ![2, 3, 6]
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
    scores 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0,
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16),
    scores 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8,
    scores (-48) 0 0 0 0 0 0 0 48 0 0 0 0 0 0 0]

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
  normal := ![16, 3, 7, 3, 3, 0, 0, 0, 0, 7, 3, 3, 3, 0, 0]
  weight := ![32, 20, 32, 12, 32, 32, 32, 16, 36, 16, 28, 16, 36, 16, 28]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 (-64) 0 (-16) 16 0 64 (-192) 0 0 (-16) 0 0 16 0 0,
    scores 0 0 16 0 (-16) 0 (-64) 192 (-192) 64 0 16 0 (-16) 0 0,
    scores (-64) 0 0 64 64 0 0 (-64) (-64) 0 0 64 64 0 0 (-64),
    scores 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32,
    scores (-192) 64 (-16) 16 0 0 0 0 192 (-64) 16 (-16) 0 0 0 0]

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
  normal := ![10, 7, 7, 1, 1, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0]
  weight := ![20, 16, 20, 4, 20, 20, 20, 4, 20, 16, 20, 4, 20, 16, 20]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 (-40) (-24) (-24) 24 24 40 (-120) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 (-24) (-24) (-40) 120 (-120) 40 24 24 0 0 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 40 24 24 0 0 0 0 120 (-40) (-24) (-24) 0 0 0 0]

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
  normal := ![10, 1, 7, 1, 1, 0, 0, 0, 0, 7, 1, 1, 1, 0, 0]
  weight := ![20, 16, 20, 4, 20, 20, 20, 10, 26, 10, 14, 10, 26, 10, 14]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 (-40) 0 (-24) 24 0 40 (-120) 0 0 (-24) 0 0 24 0 0,
    scores 0 0 24 0 (-24) 0 (-40) 120 (-120) 40 0 24 0 (-24) 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 40 (-24) 24 0 0 0 0 120 (-40) 24 (-24) 0 0 0 0]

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
  normal := ![10, 1, 1, 7, 1, 0, 0, 0, 0, 7, 1, 1, 1, 0, 0]
  weight := ![14, 10, 20, 10, 20, 20, 26, 10, 20, 4, 14, 16, 26, 10, 20]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 (-40) 0 24 (-24) 0 40 (-120) 0 0 (-24) 0 0 24 0 0,
    scores 0 0 24 (-24) 0 0 (-40) 120 (-120) 40 0 0 24 (-24) 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 40 (-24) 0 24 0 0 0 120 (-40) 24 0 (-24) 0 0 0]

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
  normal := ![10, 1, 7, 1, 7, 0, 0, 0, 0, 1, 1, 1, 1, 0, 0]
  weight := ![26, 10, 20, 10, 20, 20, 14, 4, 26, 10, 20, 10, 20, 16, 14]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 (-40) 24 (-24) 24 (-24) 40 (-120) 0 0 0 0 0 0 0 0,
    scores 0 0 (-24) 0 (-24) 0 (-40) 120 (-120) 40 0 24 0 24 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 40 0 24 0 24 0 0 120 (-40) 0 (-24) 0 (-24) 0 0]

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
  normal := ![0, 3, 7, 3, 3, 16, 0, 0, 0, 7, 3, 3, 3, 0, 0]
  weight := ![16, 36, 32, 28, 32, 32, 16, 16, 20, 32, 28, 32, 36, 16, 12]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 64 0 (-16) 16 0 (-64) (-192) 0 0 (-16) 0 0 16 0 0,
    scores 0 (-64) 16 0 (-16) 0 0 192 (-192) 0 0 16 0 (-16) 64 0,
    scores (-64) 0 0 64 64 0 0 (-64) (-64) 0 0 64 64 0 0 (-64),
    scores 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32,
    scores (-192) 0 (-16) 16 0 0 64 0 192 0 16 (-16) 0 0 (-64) 0]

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
  normal := ![0, 3, 7, 3, 3, 0, 0, 0, 16, 7, 3, 3, 3, 0, 0]
  weight := ![32, 20, 32, 12, 32, 32, 32, 32, 20, 32, 12, 32, 20, 32, 12]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 0 0 (-16) 16 0 0 (-192) 0 (-64) (-16) 0 0 16 64 0,
    scores 0 64 16 0 (-16) 0 0 192 (-192) 0 0 16 0 (-16) (-64) 0,
    scores (-64) 0 0 64 64 0 0 (-64) (-64) 0 0 64 64 0 0 (-64),
    scores 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32,
    scores (-192) (-64) (-16) 16 0 0 0 0 192 64 16 (-16) 0 0 0 0]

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
  normal := ![10, 1, 7, 1, 1, 0, 0, 0, 0, 7, 1, 1, 1, 0, 0]
  weight := ![20, 16, 20, 4, 20, 20, 20, 10, 26, 10, 14, 10, 26, 10, 14]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 (-40) 0 (-24) 24 0 40 (-120) 0 0 (-24) 0 0 24 0 0,
    scores 0 0 24 0 (-24) 0 (-40) 120 (-120) 40 0 24 0 (-24) 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 40 (-24) 24 0 0 0 0 120 (-40) 24 (-24) 0 0 0 0]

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
  normal := ![10, 1, 1, 1, 1, 0, 0, 0, 0, 7, 7, 1, 1, 0, 0]
  weight := ![20, 16, 20, 4, 20, 20, 20, 16, 20, 4, 20, 16, 20, 4, 20]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 (-40) 0 0 0 0 40 (-120) 0 0 (-24) (-24) 24 24 0 0,
    scores 0 0 24 24 0 0 (-40) 120 (-120) 40 0 0 (-24) (-24) 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 40 (-24) (-24) 0 0 0 0 120 (-40) 24 24 0 0 0 0]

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
  normal := ![10, 1, 1, 1, 1, 0, 0, 0, 0, 7, 1, 7, 1, 0, 0]
  weight := ![14, 10, 20, 10, 20, 20, 26, 16, 26, 10, 20, 10, 20, 4, 14]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 (-40) 0 0 0 0 40 (-120) 0 0 (-24) 24 (-24) 24 0 0,
    scores 0 0 24 0 24 0 (-40) 120 (-120) 40 0 (-24) 0 (-24) 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 40 (-24) 0 (-24) 0 0 0 120 (-40) 24 0 24 0 0 0]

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
  normal := ![10, 1, 7, 1, 1, 0, 0, 0, 0, 1, 1, 1, 7, 0, 0]
  weight := ![26, 10, 20, 10, 20, 20, 14, 10, 20, 16, 14, 4, 26, 10, 20]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0,
    scores 120 (-40) 0 (-24) 24 0 40 (-120) 0 0 24 0 0 (-24) 0 0,
    scores 0 0 0 0 (-24) 24 (-40) 120 (-120) 40 (-24) 24 0 0 0 0,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 40 0 24 0 (-24) 0 0 120 (-40) 0 (-24) 0 24 0 0]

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
  normal := ![0, 3, 7, 3, 3, 0, 0, 0, 0, 7, 3, 3, 3, 16, 0]
  weight := ![16, 36, 32, 28, 32, 32, 16, 32, 36, 16, 12, 16, 20, 32, 28]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 0 0 64 (-64) (-64) 64 0 0 0 0 64 (-64) (-64) 64 0 0,
    scores 192 0 0 (-16) 16 0 0 (-192) 0 64 (-16) 0 0 16 (-64) 0,
    scores 0 0 16 0 (-16) 0 64 192 (-192) (-64) 0 16 0 (-16) 0 0,
    scores (-64) 0 0 64 64 0 0 (-64) (-64) 0 0 64 64 0 0 (-64),
    scores 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32,
    scores (-192) 0 (-16) 16 0 0 (-64) 0 192 0 16 (-16) 0 0 64 0]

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
  secondary := [⟨(1, 48), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 16), p3⟩, ⟨(4, 16), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 48), p6⟩, ⟨(9, 48), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 16), p9⟩, ⟨(12, 16), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 48), p12⟩]
  covers := Or.inr rfl

end Row042

namespace Row043

private def row : Roster.Record := Roster.records[43]

private def graph : Graph row where
  n := 7
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,1), (4,5), (2,3), (3,6), (2,6), (2,6), (3,6), (2,6), (3,6), (3,6), (2,6)]
  heads := ![2, 3, 6]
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
    scores (-16) 16 0 0 0 0 16 (-16) (-16) 16 0 0 0 0 16 (-16),
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16,
    scores (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8),
    scores (-48) 0 0 0 0 0 0 0 48 0 0 0 0 0 0 0]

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
  normal := ![7, 1, 7, 1, 1, 1, 0, 0, 1, 7, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 24, 12, 12, 12, 24, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) 0 (-24) 24 0 24 (-120) 0 0 (-24) 0 0 24 0 0,
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 (-24) 24 0 0 0 0 120 (-24) 24 (-24) 0 0 0 0]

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
  normal := ![7, 7, 7, 1, 1, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 6, 18, 18, 18, 6, 18, 18, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) (-24) (-24) 24 24 24 (-120) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 (-24) (-24) (-24) 120 (-120) 24 24 24 0 0 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 24 24 0 0 0 0 120 (-24) (-24) (-24) 0 0 0 0]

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
  normal := ![7, 1, 7, 1, 1, 1, 0, 0, 1, 7, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 24, 12, 12, 12, 24, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) 0 (-24) 24 0 24 (-120) 0 0 (-24) 0 0 24 0 0,
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 (-24) 24 0 0 0 0 120 (-24) 24 (-24) 0 0 0 0]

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
  normal := ![7, 1, 1, 7, 1, 1, 0, 0, 1, 7, 1, 1, 1, 1, 0]
  weight := ![12, 12, 20, 12, 20, 20, 24, 12, 18, 6, 12, 18, 24, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) 0 24 (-24) 0 24 (-120) 0 0 (-24) 0 0 24 0 0,
    scores 0 0 24 (-24) 0 0 (-24) 120 (-120) 24 0 0 24 (-24) 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 (-24) 0 24 0 0 0 120 (-24) 24 0 (-24) 0 0 0]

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
  normal := ![7, 1, 7, 1, 7, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 6, 24, 12, 18, 12, 18, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) 24 (-24) 24 (-24) 24 (-120) 0 0 0 0 0 0 0 0,
    scores 0 0 (-24) 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 24 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 0 24 0 24 0 0 120 (-24) 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 1, 7, 0, 0, 1, 7, 1, 1, 1, 1, 0]
  weight := ![12, 24, 20, 12, 20, 20, 12, 12, 18, 18, 12, 18, 24, 12, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 24 0 (-24) 24 0 (-24) (-120) 0 0 (-24) 0 0 24 0 0,
    scores 0 (-24) 24 0 (-24) 0 0 120 (-120) 0 0 24 0 (-24) 24 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 (-24) 24 0 0 24 0 120 0 24 (-24) 0 0 (-24) 0]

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
  normal := ![1, 1, 7, 1, 1, 1, 0, 0, 7, 7, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 18, 18, 18, 6, 18, 18, 18, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 0 0 (-24) 24 0 0 (-120) 0 (-24) (-24) 0 0 24 24 0,
    scores 0 24 24 0 (-24) 0 0 120 (-120) 0 0 24 0 (-24) (-24) 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) (-24) 24 0 0 0 0 120 24 24 (-24) 0 0 0 0]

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
  normal := ![7, 1, 7, 1, 1, 1, 0, 0, 1, 7, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 24, 12, 12, 12, 24, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) 0 (-24) 24 0 24 (-120) 0 0 (-24) 0 0 24 0 0,
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 (-24) 24 0 0 0 0 120 (-24) 24 (-24) 0 0 0 0]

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
  normal := ![7, 1, 1, 1, 1, 1, 0, 0, 1, 7, 7, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 18, 18, 6, 18, 18, 18, 6, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) 0 0 0 0 24 (-120) 0 0 (-24) (-24) 24 24 0 0,
    scores 0 0 24 24 0 0 (-24) 120 (-120) 24 0 0 (-24) (-24) 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 (-24) (-24) 0 0 0 0 120 (-24) 24 24 0 0 0 0]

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
  normal := ![7, 1, 1, 1, 1, 1, 0, 0, 1, 7, 1, 7, 1, 1, 0]
  weight := ![12, 12, 20, 12, 20, 20, 24, 18, 24, 12, 18, 12, 18, 6, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) 0 0 0 0 24 (-120) 0 0 (-24) 24 (-24) 24 0 0,
    scores 0 0 24 0 24 0 (-24) 120 (-120) 24 0 (-24) 0 (-24) 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 (-24) 0 (-24) 0 0 0 120 (-24) 24 0 24 0 0 0]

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
  normal := ![7, 1, 7, 1, 1, 1, 0, 0, 1, 1, 1, 1, 7, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 18, 18, 12, 6, 24, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 (-24) 0 (-24) 24 0 24 (-120) 0 0 24 0 0 (-24) 0 0,
    scores 0 0 0 0 (-24) 24 (-24) 120 (-120) 24 (-24) 24 0 0 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 0 24 0 (-24) 0 0 120 (-24) 0 (-24) 0 24 0 0]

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
  normal := ![1, 1, 7, 1, 1, 1, 0, 0, 1, 7, 1, 1, 1, 7, 0]
  weight := ![12, 24, 20, 12, 20, 20, 12, 18, 24, 12, 6, 12, 18, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-40) 40 0 0 0 0 40 (-40) (-40) 40 0 0 0 0 40 (-40),
    scores 120 0 0 (-24) 24 0 0 (-120) 0 24 (-24) 0 0 24 (-24) 0,
    scores 0 0 24 0 (-24) 0 24 120 (-120) (-24) 0 24 0 (-24) 0 0,
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 (-24) 24 0 0 (-24) 0 120 0 24 (-24) 0 0 24 0]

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

end Row043

end Levine.Triangle.Price.Data
