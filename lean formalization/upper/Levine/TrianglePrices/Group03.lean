import Levine.TrianglePriceRecord

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row012

private def row : Roster.Record := Roster.records[12]

private def graph : Graph row where
  n := 8
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,5), (6,7), (2,3), (3,7), (2,7), (2,7), (3,7), (2,7), (3,7), (3,7), (2,7)]
  heads := ![2, 3, 7]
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
    scores (-56) (-8) 8 8 8 8 (-8) (-8) 40 (-8) 8 8 8 8 (-8) (-8)]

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
    scores (-140) 4 20 20 (-4) (-4) (-20) (-20) 100 (-44) 20 20 44 44 (-20) (-20)]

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
    scores (-140) (-20) 44 20 (-4) 20 4 (-20) 100 (-20) (-4) 20 44 20 (-44) (-20)]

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
    scores (-140) (-20) 20 44 20 (-4) 4 (-20) 100 (-20) 20 (-4) 20 44 (-44) (-20)]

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
    scores (-140) (-20) 20 20 44 (-4) 4 (-20) 100 (-20) 20 20 (-4) 44 (-44) (-20)]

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
    scores (-140) (-20) 20 20 (-4) 44 4 (-20) 100 (-20) 20 20 44 (-4) (-44) (-20)]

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
    scores (-140) (-20) 20 20 (-4) (-4) 4 (-20) 100 (-20) 20 20 44 44 (-44) (-20)]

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
    scores (-140) (-44) 20 20 (-4) (-4) (-20) (-20) 100 4 20 20 44 44 (-20) (-20)]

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
    scores (-140) (-20) (-4) 20 (-4) 20 4 (-20) 100 (-20) 44 20 44 20 (-44) (-20)]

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
    scores (-140) (-20) 20 (-4) 20 (-4) 4 (-20) 100 (-20) 20 44 20 44 (-44) (-20)]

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
    scores (-140) (-20) 20 20 (-4) (-4) 4 (-20) 100 (-20) 20 20 44 44 (-44) (-20)]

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
    scores (-140) (-20) 20 20 (-4) (-4) 4 (-20) 100 (-20) 20 20 44 44 (-44) (-20)]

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
    scores (-140) (-20) 20 20 (-4) (-4) (-44) (-20) 100 (-20) 20 20 44 44 4 (-20)]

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

end Row012

namespace Row013

private def row : Roster.Record := Roster.records[13]

private def graph : Graph row where
  n := 8
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,5), (5,6), (2,3), (3,7), (2,7), (2,7), (3,7), (2,7), (3,7), (3,7), (2,7)]
  heads := ![2, 3, 7]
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
    scores 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0,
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
  normal := ![7, 1, 10, 0, 7, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 4, 26, 14, 16, 10, 20, 20, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 (-24) 24 (-40) 40 (-24) 24 (-120) 0 0 0 0 0 0 0 0,
    scores 0 0 (-24) 0 (-40) 0 (-24) 120 (-120) 24 0 40 0 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 0 40 0 24 0 0 120 (-24) 0 (-40) 0 (-24) 0 0]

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
  normal := ![1, 7, 10, 0, 1, 1, 0, 0, 7, 1, 0, 0, 1, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 10, 14, 26, 10, 10, 14, 26, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 (-24) (-40) 40 24 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 0 0 (-40) (-24) 0 120 (-120) 0 24 40 0 0 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 24 40 0 0 0 0 120 24 (-24) (-40) 0 0 0 0]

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
  normal := ![3, 3, 16, 0, 7, 3, 0, 0, 7, 3, 0, 0, 3, 3, 0]
  weight := ![36, 28, 32, 16, 32, 32, 16, 16, 32, 32, 16, 20, 28, 36, 12]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 192 0 16 (-64) 64 (-16) 0 (-192) 0 (-16) 0 0 0 0 16 0,
    scores 0 16 (-16) 0 (-64) 0 0 192 (-192) 0 0 64 0 16 (-16) 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) (-16) 0 64 0 16 0 0 192 16 0 (-64) 0 (-16) 0 0]

private def p3 : RowPrice graph .second (.secondary 3 48) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![3, 3, 0, 16, 7, 3, 0, 0, 7, 3, 0, 0, 3, 3, 0]
  weight := ![20, 12, 32, 32, 32, 32, 32, 16, 16, 16, 16, 36, 28, 36, 28]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 192 0 16 64 (-64) (-16) 0 (-192) 0 (-16) 0 0 0 0 16 0,
    scores 0 16 (-16) (-64) 0 0 0 192 (-192) 0 0 0 64 16 (-16) 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) (-16) 0 0 64 16 0 0 192 16 0 0 (-64) (-16) 0 0]

private def p4 : RowPrice graph .second (.secondary 4 48) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 10, 0, 7, 1, 0, 0, 7, 1, 0, 0, 1, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 10, 20, 20, 10, 16, 14, 26, 4]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-40) 40 (-24) 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 (-24) 0 (-40) 0 0 120 (-120) 0 0 40 0 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 40 0 24 0 0 120 24 0 (-40) 0 (-24) 0 0]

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
  normal := ![1, 1, 10, 0, 7, 7, 0, 0, 1, 1, 0, 0, 1, 1, 0]
  weight := ![20, 20, 20, 16, 20, 20, 4, 4, 20, 20, 16, 16, 20, 20, 4]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 24 (-40) 40 (-24) (-24) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-24) (-24) 0 (-40) 0 0 120 (-120) 0 0 40 0 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 40 0 24 24 0 120 0 0 (-40) 0 (-24) (-24) 0]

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
  normal := ![1, 1, 10, 0, 7, 1, 0, 0, 7, 1, 0, 0, 1, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 10, 20, 20, 10, 16, 14, 26, 4]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-40) 40 (-24) 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 (-24) 0 (-40) 0 0 120 (-120) 0 0 40 0 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 40 0 24 0 0 120 24 0 (-40) 0 (-24) 0 0]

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
  normal := ![1, 1, 10, 0, 1, 1, 0, 0, 7, 7, 0, 0, 1, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 16, 20, 20, 4, 16, 20, 20, 4]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 0 (-40) 40 0 0 (-120) 0 (-24) (-24) 0 0 24 24 0,
    scores 0 24 24 0 (-40) 0 0 120 (-120) 0 0 40 0 (-24) (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) (-24) 40 0 0 0 0 120 24 24 (-40) 0 0 0 0]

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
  normal := ![3, 3, 0, 0, 7, 3, 0, 0, 7, 3, 16, 0, 3, 3, 0]
  weight := ![36, 28, 32, 16, 32, 32, 16, 32, 16, 16, 32, 36, 12, 20, 28]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 192 0 16 0 0 (-16) 0 (-192) 0 (-16) 0 (-64) 64 0 16 0,
    scores 0 16 (-16) 64 0 0 0 192 (-192) 0 0 0 (-64) 16 (-16) 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) (-16) 0 (-64) 0 16 0 0 192 16 0 64 0 (-16) 0 0]

private def p9 : RowPrice graph .second (.secondary 11 48) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![3, 3, 0, 0, 7, 3, 0, 0, 7, 3, 0, 16, 3, 3, 0]
  weight := ![20, 12, 32, 32, 32, 32, 32, 32, 32, 32, 32, 20, 12, 20, 12]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 192 0 16 0 0 (-16) 0 (-192) 0 (-16) 0 64 (-64) 0 16 0,
    scores 0 16 (-16) 0 64 0 0 192 (-192) 0 0 (-64) 0 16 (-16) 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) (-16) 0 0 (-64) 16 0 0 192 16 0 0 64 (-16) 0 0]

private def p10 : RowPrice graph .second (.secondary 12 48) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 10, 0, 1, 1, 0, 0, 7, 1, 0, 0, 7, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 16, 14, 26, 4, 10, 20, 20, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 0 (-40) 40 0 0 (-120) 0 (-24) 24 0 0 (-24) 24 0,
    scores 0 24 0 0 (-40) 24 0 120 (-120) 0 (-24) 40 0 0 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 40 0 (-24) 0 0 120 24 0 (-40) 0 24 0 0]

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
  normal := ![1, 1, 10, 0, 7, 1, 0, 0, 1, 1, 0, 0, 1, 7, 0]
  weight := ![20, 20, 20, 16, 20, 20, 4, 10, 26, 14, 10, 10, 14, 26, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-40) 40 (-24) 0 (-120) 0 24 0 0 0 0 (-24) 0,
    scores 0 0 (-24) 0 (-40) 0 24 120 (-120) (-24) 0 40 0 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 40 0 24 (-24) 0 120 0 0 (-40) 0 (-24) 24 0]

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
  secondary := [⟨(1, 16), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 48), p3⟩, ⟨(4, 48), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 16), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 48), p9⟩, ⟨(12, 48), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 16), p12⟩]
  covers := Or.inr rfl

end Row013

namespace Row014

private def row : Roster.Record := Roster.records[14]

private def graph : Graph row where
  n := 8
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,5), (6,5), (2,3), (3,7), (2,7), (2,7), (3,7), (2,7), (3,7), (3,7), (2,7)]
  heads := ![2, 3, 7]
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
    scores (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16),
    scores 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8,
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
  normal := ![7, 1, 7, 1, 7, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 6, 24, 12, 18, 12, 18, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 (-24) 24 (-24) 24 (-24) 24 (-120) 0 0 0 0 0 0 0 0,
    scores 0 0 (-24) 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 24 0 24 0 24 0 0 120 (-24) 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 7, 7, 1, 1, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 12, 24, 12, 12, 12, 24, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 (-24) (-24) 24 24 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 0 0 (-24) (-24) 0 120 (-120) 0 24 24 0 0 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 24 24 0 0 0 0 120 24 (-24) (-24) 0 0 0 0]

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
  normal := ![1, 1, 7, 1, 7, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 18, 18, 12, 18, 12, 24, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-24) 24 (-24) 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 0 24 0 24 0 0 120 24 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 1, 1, 7, 7, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![18, 6, 20, 18, 20, 20, 18, 12, 12, 12, 12, 24, 12, 24, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 24 (-24) (-24) 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 (-24) (-24) 0 0 0 120 (-120) 0 0 0 24 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 0 0 24 24 0 0 120 24 0 0 (-24) (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 7, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 18, 18, 12, 18, 12, 24, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-24) 24 (-24) 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 0 24 0 24 0 0 120 24 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 7, 7, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 6, 18, 18, 18, 18, 18, 18, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 24 (-24) 24 (-24) (-24) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-24) (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 24 0 24 24 0 120 0 0 (-24) 0 (-24) (-24) 0]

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
  normal := ![1, 1, 7, 1, 7, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 18, 18, 12, 18, 12, 24, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-24) 24 (-24) 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 0 24 0 24 0 0 120 24 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 1, 1, 0, 0, 7, 7, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 18, 18, 18, 6, 18, 18, 18, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 0 (-24) 24 0 0 (-120) 0 (-24) (-24) 0 0 24 24 0,
    scores 0 24 24 0 (-24) 0 0 120 (-120) 0 0 24 0 (-24) (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) (-24) 24 0 0 0 0 120 24 24 (-24) 0 0 0 0]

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
  normal := ![1, 1, 1, 1, 7, 1, 0, 0, 7, 1, 7, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 18, 12, 12, 18, 24, 6, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 0 0 (-24) 0 (-120) 0 (-24) 0 (-24) 24 0 24 0,
    scores 0 24 (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 0 (-24) 0 24 0 0 120 24 0 24 0 (-24) 0 0]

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
  normal := ![1, 1, 1, 1, 7, 1, 0, 0, 7, 1, 1, 7, 1, 1, 0]
  weight := ![18, 6, 20, 18, 20, 20, 18, 18, 18, 18, 18, 18, 6, 18, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 0 0 (-24) 0 (-120) 0 (-24) 0 24 (-24) 0 24 0,
    scores 0 24 (-24) 0 24 0 0 120 (-120) 0 0 (-24) 0 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 0 0 (-24) 24 0 0 120 24 0 0 24 (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 1, 1, 0, 0, 7, 1, 1, 1, 7, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 18, 12, 24, 6, 12, 18, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 0 (-24) 24 0 0 (-120) 0 (-24) 24 0 0 (-24) 24 0,
    scores 0 24 0 0 (-24) 24 0 120 (-120) 0 (-24) 24 0 0 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 0 24 0 (-24) 0 0 120 24 0 (-24) 0 24 0 0]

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
  normal := ![1, 1, 7, 1, 7, 1, 0, 0, 1, 1, 1, 1, 1, 7, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 24, 12, 12, 12, 12, 24, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-24) 24 (-24) 0 (-120) 0 24 0 0 0 0 (-24) 0,
    scores 0 0 (-24) 0 (-24) 0 24 120 (-120) (-24) 0 24 0 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 24 0 24 (-24) 0 120 0 0 (-24) 0 (-24) 24 0]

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

end Row014

namespace Row015

private def row : Roster.Record := Roster.records[15]

private def graph : Graph row where
  n := 7
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,5), (5,6), (2,3), (3,6), (2,6), (2,6), (3,6), (2,6), (3,6), (3,6), (2,6)]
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
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8,
    scores 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0,
    scores (-56) (-8) 8 8 8 8 (-8) (-8) 40 (-8) 8 8 8 8 (-8) (-8)]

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
  normal := ![7, 1, 10, 0, 7, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 4, 26, 14, 16, 10, 20, 20, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 (-24) 24 (-40) 40 (-24) 24 (-120) 0 0 0 0 0 0 0 0,
    scores 0 0 (-24) 0 (-40) 0 (-24) 120 (-120) 24 0 40 0 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) 4 20 60 20 44 (-20) (-20) 100 (-44) 20 (-20) 20 (-4) (-20) (-20)]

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
  normal := ![1, 7, 10, 0, 1, 1, 0, 0, 7, 1, 0, 0, 1, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 10, 14, 26, 10, 10, 14, 26, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 (-24) (-40) 40 24 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 0 0 (-40) (-24) 0 120 (-120) 0 24 40 0 0 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-44) 44 60 20 20 (-20) (-20) 100 4 (-4) (-20) 20 20 (-20) (-20)]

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
  normal := ![3, 3, 16, 0, 7, 3, 0, 0, 7, 3, 0, 0, 3, 3, 0]
  weight := ![36, 28, 32, 16, 32, 32, 16, 16, 32, 32, 16, 20, 28, 36, 12]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 192 0 16 (-64) 64 (-16) 0 (-192) 0 (-16) 0 0 0 0 16 0,
    scores 0 16 (-16) 0 (-64) 0 0 192 (-192) 0 0 64 0 16 (-16) 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-48) 32 96 32 48 (-32) (-32) 160 (-16) 32 (-32) 32 16 (-32) (-32)]

private def p3 : RowPrice graph .second (.secondary 3 48) where
  m := m3
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m4 : Model graph.n where
  edge := graph.edge
  normal := ![3, 3, 0, 16, 7, 3, 0, 0, 7, 3, 0, 0, 3, 3, 0]
  weight := ![20, 12, 32, 32, 32, 32, 32, 16, 16, 16, 16, 36, 28, 36, 28]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 192 0 16 64 (-64) (-16) 0 (-192) 0 (-16) 0 0 0 0 16 0,
    scores 0 16 (-16) (-64) 0 0 0 192 (-192) 0 0 0 64 16 (-16) 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-48) 32 32 96 48 (-32) (-32) 160 (-16) 32 32 (-32) 16 (-32) (-32)]

private def p4 : RowPrice graph .second (.secondary 4 48) where
  m := m4
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m5 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 10, 0, 7, 1, 0, 0, 7, 1, 0, 0, 1, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 10, 20, 20, 10, 16, 14, 26, 4]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-40) 40 (-24) 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 (-24) 0 (-40) 0 0 120 (-120) 0 0 40 0 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-44) 20 60 20 44 (-20) (-20) 100 4 20 (-20) 20 (-4) (-20) (-20)]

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
  normal := ![1, 1, 10, 0, 7, 7, 0, 0, 1, 1, 0, 0, 1, 1, 0]
  weight := ![20, 20, 20, 16, 20, 20, 4, 4, 20, 20, 16, 16, 20, 20, 4]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 24 24 (-40) 40 (-24) (-24) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-24) (-24) 0 (-40) 0 0 120 (-120) 0 0 40 0 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-20) 20 60 20 44 4 (-20) 100 (-20) 20 (-20) 20 (-4) (-44) (-20)]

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
  normal := ![1, 1, 10, 0, 7, 1, 0, 0, 7, 1, 0, 0, 1, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 10, 20, 20, 10, 16, 14, 26, 4]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-40) 40 (-24) 0 (-120) 0 (-24) 0 0 0 0 24 0,
    scores 0 24 (-24) 0 (-40) 0 0 120 (-120) 0 0 40 0 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-44) 20 60 20 44 (-20) (-20) 100 4 20 (-20) 20 (-4) (-20) (-20)]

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
  normal := ![1, 1, 10, 0, 1, 1, 0, 0, 7, 7, 0, 0, 1, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 16, 20, 20, 4, 16, 20, 20, 4]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 0 (-40) 40 0 0 (-120) 0 (-24) (-24) 0 0 24 24 0,
    scores 0 24 24 0 (-40) 0 0 120 (-120) 0 0 40 0 (-24) (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-44) (-4) 60 20 20 (-20) (-20) 100 4 44 (-20) 20 20 (-20) (-20)]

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
  normal := ![3, 3, 0, 0, 7, 3, 0, 0, 7, 3, 16, 0, 3, 3, 0]
  weight := ![36, 28, 32, 16, 32, 32, 16, 32, 16, 16, 32, 36, 12, 20, 28]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 192 0 16 0 0 (-16) 0 (-192) 0 (-16) 0 (-64) 64 0 16 0,
    scores 0 16 (-16) 64 0 0 0 192 (-192) 0 0 0 (-64) 16 (-16) 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-48) 32 (-32) 32 48 (-32) (-32) 160 (-16) 32 96 32 16 (-32) (-32)]

private def p9 : RowPrice graph .second (.secondary 11 48) where
  m := m9
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m10 : Model graph.n where
  edge := graph.edge
  normal := ![3, 3, 0, 0, 7, 3, 0, 0, 7, 3, 0, 16, 3, 3, 0]
  weight := ![20, 12, 32, 32, 32, 32, 32, 32, 32, 32, 32, 20, 12, 20, 12]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 192 0 16 0 0 (-16) 0 (-192) 0 (-16) 0 64 (-64) 0 16 0,
    scores 0 16 (-16) 0 64 0 0 192 (-192) 0 0 (-64) 0 16 (-16) 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-48) 32 32 (-32) 48 (-32) (-32) 160 (-16) 32 32 96 16 (-32) (-32)]

private def p10 : RowPrice graph .second (.secondary 12 48) where
  m := m10
  edges := rfl
  positive := by decide
  weights := by unfold Model.weightsCorrect; decide
  coefficients := by unfold Model.coefficientsCorrect; decide
  ratio := by unfold slope; decide
  cost := by decide

private def m11 : Model graph.n where
  edge := graph.edge
  normal := ![1, 1, 10, 0, 1, 1, 0, 0, 7, 1, 0, 0, 7, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 16, 14, 26, 4, 10, 20, 20, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 0 (-40) 40 0 0 (-120) 0 (-24) 24 0 0 (-24) 24 0,
    scores 0 24 0 0 (-40) 24 0 120 (-120) 0 (-24) 40 0 0 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-44) 20 60 20 (-4) (-20) (-20) 100 4 20 (-20) 20 44 (-20) (-20)]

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
  normal := ![1, 1, 10, 0, 7, 1, 0, 0, 1, 1, 0, 0, 1, 7, 0]
  weight := ![20, 20, 20, 16, 20, 20, 4, 10, 26, 14, 10, 10, 14, 26, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 120 0 24 (-40) 40 (-24) 0 (-120) 0 24 0 0 0 0 (-24) 0,
    scores 0 0 (-24) 0 (-40) 0 24 120 (-120) (-24) 0 40 0 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-20) 20 60 20 44 (-44) (-20) 100 (-20) 20 (-20) 20 (-4) 4 (-20)]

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
  secondary := [⟨(1, 16), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 48), p3⟩, ⟨(4, 48), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 16), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 48), p9⟩, ⟨(12, 48), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 16), p12⟩]
  covers := Or.inr rfl

end Row015

end Levine.Triangle.Price.Data
