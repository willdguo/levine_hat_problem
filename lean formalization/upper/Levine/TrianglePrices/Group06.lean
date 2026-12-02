import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row024

private def row : Roster.Record := Roster.records[24]

private def graph : Graph row where
  n := 7
  edge := ![(1,2), (1,2), (0,1), (1,2), (4,3), (4,5), (1,2), (2,6), (1,6), (1,6), (2,6), (1,6), (2,6), (2,6), (1,6)]
  heads := ![1, 2, 6]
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
  normal := ![7, 1, 7, 1, 7, 1, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 6, 24, 12, 18, 12, 18, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 44 (-44) 4 (-4) 44 (-140) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 0 0 (-24) 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 24 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 24 0 24 0 24 0 0 120 (-24) 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 7, 7, 1, 1, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 12, 24, 12, 12, 12, 24, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 (-4) (-44) 4 44 20 (-140) (-20) (-4) 20 (-20) (-20) 20 44 (-20),
    scores 0 24 0 0 (-24) (-24) 0 120 (-120) 0 24 24 0 0 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 24 24 0 0 0 0 120 24 (-24) (-24) 0 0 0 0]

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
  normal := ![1, 1, 7, 1, 7, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 18, 18, 12, 18, 12, 24, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 44 (-44) 4 (-4) 20 (-140) (-20) (-4) 20 (-20) (-20) 20 44 (-20),
    scores 0 24 (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 24 0 24 0 0 120 24 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 1, 1, 7, 7, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![18, 6, 20, 18, 20, 20, 18, 12, 12, 12, 12, 24, 12, 24, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 44 4 (-44) (-4) 20 (-140) (-20) (-4) 20 (-20) (-20) 20 44 (-20),
    scores 0 24 (-24) (-24) 0 0 0 120 (-120) 0 0 0 24 24 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 0 24 24 0 0 120 24 0 0 (-24) (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 7, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 18, 18, 12, 18, 12, 24, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 44 (-44) 4 (-4) 20 (-140) (-20) (-4) 20 (-20) (-20) 20 44 (-20),
    scores 0 24 (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 24 0 24 0 0 120 24 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 7, 7, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 6, 18, 18, 18, 18, 18, 18, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 44 44 (-44) 4 (-4) (-4) (-140) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 0 (-24) (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 24 0 24 24 0 120 0 0 (-24) 0 (-24) (-24) 0]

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
  normal := ![1, 1, 7, 1, 7, 1, 0, 0, 7, 1, 1, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 18, 18, 12, 18, 12, 24, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 44 (-44) 4 (-4) 20 (-140) (-20) (-4) 20 (-20) (-20) 20 44 (-20),
    scores 0 24 (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 24 0 24 0 0 120 24 0 (-24) 0 (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 1, 1, 0, 0, 7, 7, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 18, 18, 18, 6, 18, 18, 18, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 20 (-44) 4 20 20 (-140) (-20) (-4) (-4) (-20) (-20) 44 44 (-20),
    scores 0 24 24 0 (-24) 0 0 120 (-120) 0 0 24 0 (-24) (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) (-24) 24 0 0 0 0 120 24 24 (-24) 0 0 0 0]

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
  normal := ![1, 1, 1, 1, 7, 1, 0, 0, 7, 1, 7, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 18, 12, 12, 18, 24, 6, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 44 (-20) (-20) (-4) 20 (-140) (-20) (-4) 20 (-44) 4 20 44 (-20),
    scores 0 24 (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 (-24) 0 24 0 0 120 24 0 24 0 (-24) 0 0]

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
  normal := ![1, 1, 1, 1, 7, 1, 0, 0, 7, 1, 1, 7, 1, 1, 0]
  weight := ![18, 6, 20, 18, 20, 20, 18, 18, 18, 18, 18, 18, 6, 18, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 44 (-20) (-20) (-4) 20 (-140) (-20) (-4) 20 4 (-44) 20 44 (-20),
    scores 0 24 (-24) 0 24 0 0 120 (-120) 0 0 (-24) 0 24 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 0 (-24) 24 0 0 120 24 0 0 24 (-24) 0 0]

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
  normal := ![1, 1, 7, 1, 1, 1, 0, 0, 7, 1, 1, 1, 7, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 18, 12, 24, 6, 12, 18, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 20 (-44) 4 20 20 (-140) (-20) (-4) 44 (-20) (-20) (-4) 44 (-20),
    scores 0 24 0 0 (-24) 24 0 120 (-120) 0 (-24) 24 0 0 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) (-24) 0 24 0 (-24) 0 0 120 24 0 (-24) 0 24 0 0]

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
  normal := ![1, 1, 7, 1, 7, 1, 0, 0, 1, 1, 1, 1, 1, 7, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 24, 12, 12, 12, 12, 24, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 44 (-44) 4 (-4) 20 (-140) (-20) 44 20 (-20) (-20) 20 (-4) (-20),
    scores 0 0 (-24) 0 (-24) 0 24 120 (-120) (-24) 0 24 0 24 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 24 0 24 (-24) 0 120 0 0 (-24) 0 (-24) 24 0]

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

end Row024

namespace Row025

private def row : Roster.Record := Roster.records[25]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,4), (4,5), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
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
  normal := ![7, 0, 10, 0, 2, 1, 0, 0, 1, 8, 0, 0, 0, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 10, 28, 12, 10, 12, 26, 14, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 28 (-60) 20 12 44 (-140) (-20) 20 (-12) (-20) (-20) 52 20 (-20),
    scores 0 0 24 0 (-40) 0 (-24) 120 (-120) 24 0 40 0 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) 4 (-12) 60 20 28 (-20) (-20) 100 (-44) 52 (-20) 20 12 (-20) (-20)]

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
  normal := ![7, 8, 10, 0, 0, 1, 0, 0, 1, 0, 0, 0, 2, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 4, 18, 22, 16, 2, 20, 20, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) (-12) (-60) 20 52 44 (-140) (-20) 20 28 (-20) (-20) 12 20 (-20),
    scores 0 0 0 0 (-40) (-24) (-24) 120 (-120) 24 24 40 0 0 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) 4 52 60 20 12 (-20) (-20) 100 (-44) (-12) (-20) 20 28 (-20) (-20)]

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
  normal := ![7, 0, 16, 0, 6, 3, 0, 0, 3, 10, 0, 0, 0, 3, 0]
  weight := ![32, 32, 32, 12, 32, 32, 20, 16, 42, 22, 16, 22, 36, 28, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 160 16 56 (-96) 32 8 48 (-224) (-32) 32 (-8) (-32) (-32) 72 32 (-32),
    scores 0 0 16 0 (-64) 0 (-16) 192 (-192) 16 0 64 0 (-16) 0 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-16) (-8) 96 32 56 (-32) (-32) 160 (-48) 72 (-32) 32 8 (-32) (-32)]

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
  normal := ![7, 0, 0, 16, 6, 3, 0, 0, 3, 10, 0, 0, 0, 3, 0]
  weight := ![16, 16, 32, 28, 32, 32, 36, 16, 26, 6, 16, 38, 36, 28, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 160 16 56 32 (-96) 8 48 (-224) (-32) 32 (-8) (-32) (-32) 72 32 (-32),
    scores 0 0 16 (-64) 0 0 (-16) 192 (-192) 16 0 0 64 (-16) 0 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-16) (-8) 32 96 56 (-32) (-32) 160 (-48) 72 32 (-32) 8 (-32) (-32)]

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
  normal := ![7, 0, 10, 0, 8, 1, 0, 0, 1, 2, 0, 0, 0, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 4, 28, 12, 16, 12, 20, 20, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 52 (-60) 20 (-12) 44 (-140) (-20) 20 12 (-20) (-20) 28 20 (-20),
    scores 0 0 (-24) 0 (-40) 0 (-24) 120 (-120) 24 0 40 0 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) 4 12 60 20 52 (-20) (-20) 100 (-44) 28 (-20) 20 (-12) (-20) (-20)]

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
  normal := ![1, 0, 10, 0, 2, 7, 0, 0, 1, 8, 0, 0, 0, 1, 0]
  weight := ![14, 26, 20, 10, 20, 20, 10, 10, 22, 18, 10, 18, 26, 14, 2]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 44 28 (-60) 20 12 (-4) (-140) (-20) 20 (-12) (-20) (-20) 52 20 (-20),
    scores 0 (-24) 24 0 (-40) 0 0 120 (-120) 0 0 40 0 (-24) 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-20) (-12) 60 20 28 4 (-20) 100 (-20) 52 (-20) 20 12 (-44) (-20)]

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
  normal := ![1, 0, 10, 0, 2, 1, 0, 0, 7, 8, 0, 0, 0, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 16, 22, 18, 4, 18, 20, 20, 2]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 28 (-60) 20 12 20 (-140) (-20) (-4) (-12) (-20) (-20) 52 44 (-20),
    scores 0 24 24 0 (-40) 0 0 120 (-120) 0 0 40 0 (-24) (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-44) (-12) 60 20 28 (-20) (-20) 100 4 52 (-20) 20 12 (-20) (-20)]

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
  normal := ![7, 0, 10, 0, 2, 1, 0, 0, 1, 8, 0, 0, 0, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 10, 28, 12, 10, 12, 26, 14, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 28 (-60) 20 12 44 (-140) (-20) 20 (-12) (-20) (-20) 52 20 (-20),
    scores 0 0 24 0 (-40) 0 (-24) 120 (-120) 24 0 40 0 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) 4 (-12) 60 20 28 (-20) (-20) 100 (-44) 52 (-20) 20 12 (-20) (-20)]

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
  normal := ![7, 0, 0, 0, 6, 3, 0, 0, 3, 10, 16, 0, 0, 3, 0]
  weight := ![32, 32, 32, 12, 32, 32, 20, 32, 26, 6, 32, 38, 20, 12, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 160 16 56 (-32) (-32) 8 48 (-224) (-32) 32 (-8) (-96) 32 72 32 (-32),
    scores 0 0 16 64 0 0 (-16) 192 (-192) 16 0 0 (-64) (-16) 0 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-16) (-8) (-32) 32 56 (-32) (-32) 160 (-48) 72 96 32 8 (-32) (-32)]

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
  normal := ![7, 0, 0, 0, 6, 3, 0, 0, 3, 10, 0, 16, 0, 3, 0]
  weight := ![16, 16, 32, 28, 32, 32, 36, 32, 42, 22, 32, 22, 20, 12, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 160 16 56 (-32) (-32) 8 48 (-224) (-32) 32 (-8) 32 (-96) 72 32 (-32),
    scores 0 0 16 0 64 0 (-16) 192 (-192) 16 0 (-64) 0 (-16) 0 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0,
    scores (-224) (-16) (-8) 32 (-32) 56 (-32) (-32) 160 (-48) 72 32 96 8 (-32) (-32)]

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
  normal := ![7, 2, 10, 0, 0, 1, 0, 0, 1, 0, 0, 0, 8, 1, 0]
  weight := ![26, 14, 20, 10, 20, 20, 10, 10, 18, 22, 10, 2, 26, 14, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 12 (-60) 20 28 44 (-140) (-20) 20 52 (-20) (-20) (-12) 20 (-20),
    scores 0 0 0 0 (-40) 24 (-24) 120 (-120) 24 (-24) 40 0 0 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) 4 28 60 20 (-12) (-20) (-20) 100 (-44) 12 (-20) 20 52 (-20) (-20)]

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
  normal := ![1, 0, 10, 0, 2, 1, 0, 0, 1, 8, 0, 0, 0, 7, 0]
  weight := ![14, 26, 20, 10, 20, 20, 10, 16, 28, 12, 4, 12, 20, 20, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 28 (-60) 20 12 20 (-140) (-20) 44 (-12) (-20) (-20) 52 (-4) (-20),
    scores 0 0 24 0 (-40) 0 24 120 (-120) (-24) 0 40 0 (-24) 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0,
    scores (-140) (-20) (-12) 60 20 28 (-44) (-20) 100 (-20) 52 (-20) 20 12 4 (-20)]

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
  secondary := [⟨(1, 16), p1⟩, ⟨(2, 16), p2⟩, ⟨(3, 48), p3⟩, ⟨(4, 48), p4⟩, ⟨(5, 16), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 16), p7⟩, ⟨(10, 16), p8⟩, ⟨(11, 48), p9⟩, ⟨(12, 48), p10⟩, ⟨(13, 16), p11⟩, ⟨(14, 16), p12⟩]
  covers := Or.inr rfl

end Row025

namespace Row026

private def row : Roster.Record := Roster.records[26]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,4), (5,4), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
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
  normal := ![21, 4, 21, 3, 0, 3, 0, 0, 3, 22, 3, 3, 4, 3, 0]
  weight := ![52, 56, 60, 16, 60, 60, 56, 38, 70, 38, 34, 34, 74, 34, 38]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 44 (-132) 12 76 132 (-420) (-60) 60 (-12) (-60) (-60) 132 60 (-60),
    scores 0 0 88 0 (-72) 0 (-72) 360 (-360) 72 0 72 0 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 (-132) 12 (-60) (-76) 60 60 420 (-12) 12 (-132) (-60) (-44) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) (-12) (-132) 12 132 132 (-420) (-60) 60 44 (-60) (-60) 76 60 (-60),
    scores 0 0 0 0 (-72) (-88) (-72) 360 (-360) 72 88 72 0 0 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 12 12 (-60) (-44) 60 60 420 (-12) (-132) (-132) (-60) (-76) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 44 (-132) 12 76 132 (-420) (-60) 60 (-12) (-60) (-60) 132 60 (-60),
    scores 0 0 88 0 (-72) 0 (-72) 360 (-360) 72 0 72 0 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 (-132) 12 (-60) (-76) 60 60 420 (-12) 12 (-132) (-60) (-44) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 44 12 (-132) 76 132 (-420) (-60) 60 (-12) (-60) (-60) 132 60 (-60),
    scores 0 0 88 (-72) 0 0 (-72) 360 (-360) 72 0 0 72 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 (-132) (-60) 12 (-76) 60 60 420 (-12) 12 (-60) (-132) (-44) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 132 (-132) 12 (-12) 132 (-420) (-60) 60 76 (-60) (-60) 44 60 (-60),
    scores 0 0 (-88) 0 (-72) 0 (-72) 360 (-360) 72 0 72 0 88 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 (-44) 12 (-60) 12 60 60 420 (-12) (-76) (-132) (-60) (-132) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 44 (-132) 12 76 (-12) (-420) (-60) 60 (-12) (-60) (-60) 132 60 (-60),
    scores 0 (-72) 88 0 (-72) 0 0 360 (-360) 0 0 72 0 (-88) 72 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 60 (-132) 12 (-60) (-76) 132 60 420 60 12 (-132) (-60) (-44) (-12) 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 60 44 (-132) 12 76 60 (-420) (-60) (-12) (-12) (-60) (-60) 132 132 (-60),
    scores 0 72 88 0 (-72) 0 0 360 (-360) 0 0 72 0 (-88) (-72) 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) (-12) (-132) 12 (-60) (-76) 60 60 420 132 12 (-132) (-60) (-44) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 44 (-132) 12 76 132 (-420) (-60) 60 (-12) (-60) (-60) 132 60 (-60),
    scores 0 0 88 0 (-72) 0 (-72) 360 (-360) 72 0 72 0 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 (-132) 12 (-60) (-76) 60 60 420 (-12) 12 (-132) (-60) (-44) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 44 (-60) (-60) 76 132 (-420) (-60) 60 (-12) (-132) 12 132 60 (-60),
    scores 0 0 88 72 0 0 (-72) 360 (-360) 72 0 0 (-72) (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 (-132) (-132) (-60) (-76) 60 60 420 (-12) 12 12 (-60) (-44) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 44 (-60) (-60) 76 132 (-420) (-60) 60 (-12) 12 (-132) 132 60 (-60),
    scores 0 0 88 0 72 0 (-72) 360 (-360) 72 0 (-72) 0 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 (-132) (-60) (-132) (-76) 60 60 420 (-12) 12 (-60) 12 (-44) 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 76 (-132) 12 44 132 (-420) (-60) 60 132 (-60) (-60) (-12) 60 (-60),
    scores 0 0 0 0 (-72) 88 (-72) 360 (-360) 72 (-88) 72 0 0 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 132 (-76) 12 (-60) (-132) 60 60 420 (-12) (-44) (-132) (-60) 12 60 60]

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
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 60 44 (-132) 12 76 60 (-420) (-60) 132 (-12) (-60) (-60) 132 (-12) (-60),
    scores 0 0 88 0 (-72) 0 72 360 (-360) (-72) 0 72 0 (-88) 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-120) 0 0 120 120 0 0 (-120) (-120) 0 0 120 120 0 0 (-120),
    scores (-300) 60 (-132) 12 (-60) (-76) (-12) 60 420 60 12 (-132) (-60) (-44) 132 60]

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

end Row026

namespace Row027

private def row : Roster.Record := Roster.records[27]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (4,3), (4,5), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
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
  normal := ![7, 0, 7, 1, 2, 1, 0, 0, 1, 8, 1, 1, 0, 1, 0]
  weight := ![18, 18, 20, 6, 20, 20, 18, 12, 26, 10, 12, 14, 24, 12, 10]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 28 (-44) 4 12 44 (-140) (-20) 20 (-12) (-20) (-20) 52 20 (-20),
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 (-12) 44 20 28 (-20) (-20) 100 (-44) 52 (-4) 20 12 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) (-12) (-44) 4 52 44 (-140) (-20) 20 28 (-20) (-20) 12 20 (-20),
    scores 0 0 0 0 (-24) (-24) (-24) 120 (-120) 24 24 24 0 0 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 52 44 20 12 (-20) (-20) 100 (-44) (-12) (-4) 20 28 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 28 (-44) 4 12 44 (-140) (-20) 20 (-12) (-20) (-20) 52 20 (-20),
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 (-12) 44 20 28 (-20) (-20) 100 (-44) 52 (-4) 20 12 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 28 4 (-44) 12 44 (-140) (-20) 20 (-12) (-20) (-20) 52 20 (-20),
    scores 0 0 24 (-24) 0 0 (-24) 120 (-120) 24 0 0 24 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 (-12) 20 44 28 (-20) (-20) 100 (-44) 52 20 (-4) 12 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 52 (-44) 4 (-12) 44 (-140) (-20) 20 12 (-20) (-20) 28 20 (-20),
    scores 0 0 (-24) 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 24 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 12 44 20 52 (-20) (-20) 100 (-44) 28 (-4) 20 (-12) (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 44 28 (-44) 4 12 (-4) (-140) (-20) 20 (-12) (-20) (-20) 52 20 (-20),
    scores 0 (-24) 24 0 (-24) 0 0 120 (-120) 0 0 24 0 (-24) 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) (-20) (-12) 44 20 28 4 (-20) 100 (-20) 52 (-4) 20 12 (-44) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 28 (-44) 4 12 20 (-140) (-20) (-4) (-12) (-20) (-20) 52 44 (-20),
    scores 0 24 24 0 (-24) 0 0 120 (-120) 0 0 24 0 (-24) (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) (-44) (-12) 44 20 28 (-20) (-20) 100 4 52 (-4) 20 12 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 28 (-44) 4 12 44 (-140) (-20) 20 (-12) (-20) (-20) 52 20 (-20),
    scores 0 0 24 0 (-24) 0 (-24) 120 (-120) 24 0 24 0 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 (-12) 44 20 28 (-20) (-20) 100 (-44) 52 (-4) 20 12 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 28 (-20) (-20) 12 44 (-140) (-20) 20 (-12) (-44) 4 52 20 (-20),
    scores 0 0 24 24 0 0 (-24) 120 (-120) 24 0 0 (-24) (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 (-12) (-4) 20 28 (-20) (-20) 100 (-44) 52 44 20 12 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 28 (-20) (-20) 12 44 (-140) (-20) 20 (-12) 4 (-44) 52 20 (-20),
    scores 0 0 24 0 24 0 (-24) 120 (-120) 24 0 (-24) 0 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 (-12) 20 (-4) 28 (-20) (-20) 100 (-44) 52 20 44 12 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-4) 12 (-44) 4 28 44 (-140) (-20) 20 52 (-20) (-20) (-12) 20 (-20),
    scores 0 0 0 0 (-24) 24 (-24) 120 (-120) 24 (-24) 24 0 0 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) 4 28 44 20 (-12) (-20) (-20) 100 (-44) 12 (-4) 20 52 (-20) (-20)]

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
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 20 28 (-44) 4 12 20 (-140) (-20) 44 (-12) (-20) (-20) 52 (-4) (-20),
    scores 0 0 24 0 (-24) 0 24 120 (-120) (-24) 0 24 0 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 40 0 0 (-40) (-40) 0 0 40 40 0 0 (-40) (-40) 0 0 40,
    scores (-140) (-20) (-12) 44 20 28 (-44) (-20) 100 (-20) 52 (-4) 20 12 4 (-20)]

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

end Row027

end Levine.Triangle.Price.Data
