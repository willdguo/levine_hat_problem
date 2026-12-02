import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row052

private def row : Roster.Record := Roster.records[52]

private def graph : Graph row where
  n := 7
  edge := ![(2,3), (2,3), (0,1), (2,3), (1,4), (1,5), (2,3), (3,6), (2,6), (2,6), (3,6), (2,6), (3,6), (3,6), (2,6)]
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
    scores 8 8 8 (-24) (-24) 8 8 8 8 8 8 (-24) (-24) 8 8 8,
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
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
  normal := ![16, 0, 3, 3, 16, 0, 0, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![42, 10, 32, 22, 32, 32, 22, 10, 38, 6, 42, 26, 22, 22, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 (-64) 64 0 0 (-64) 64 (-192) 0 0 0 (-16) 16 0 0 0,
    scores 0 0 (-64) 16 0 0 (-64) 192 (-192) 64 0 0 (-16) 64 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 64 0 (-16) 0 64 0 0 192 (-64) 0 16 0 (-64) 0 0]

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
  normal := ![0, 16, 3, 3, 0, 16, 0, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![10, 42, 32, 22, 32, 32, 22, 10, 6, 38, 42, 26, 22, 22, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 (-64) 0 0 64 (-64) (-192) 0 0 0 (-16) 16 0 0 0,
    scores 0 (-64) 0 16 0 (-64) 0 192 (-192) 0 64 0 (-16) 0 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 64 (-16) 0 0 64 0 192 0 (-64) 16 0 0 (-64) 0]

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
  normal := ![0, 0, 7, 1, 10, 10, 0, 0, 0, 0, 1, 1, 0, 0, 0]
  weight := ![18, 18, 20, 22, 20, 20, 2, 2, 18, 18, 22, 22, 18, 18, 2]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20,
    scores 120 40 40 (-24) 24 (-40) (-40) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-40) (-40) 0 (-24) 0 0 120 (-120) 0 0 24 0 40 40 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 24 0 40 40 0 120 0 0 (-24) 0 (-40) (-40) 0]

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
  normal := ![0, 0, 1, 7, 10, 10, 0, 0, 0, 0, 1, 1, 0, 0, 0]
  weight := ![12, 12, 20, 28, 20, 20, 8, 2, 12, 12, 22, 28, 18, 18, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20,
    scores 120 40 40 24 (-24) (-40) (-40) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-40) (-40) (-24) 0 0 0 120 (-120) 0 0 0 24 40 40 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 0 24 40 40 0 120 0 0 0 (-24) (-40) (-40) 0]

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
  normal := ![0, 0, 3, 3, 16, 16, 0, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![26, 26, 32, 38, 32, 32, 6, 10, 22, 22, 42, 42, 22, 22, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 64 0 0 (-64) (-64) (-192) 0 0 0 (-16) 16 0 0 0,
    scores 0 (-64) (-64) 16 0 0 0 192 (-192) 0 0 0 (-16) 64 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 0 (-16) 0 64 64 0 192 0 0 16 0 (-64) (-64) 0]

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
  normal := ![0, 0, 3, 3, 16, 16, 0, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![26, 26, 32, 38, 32, 32, 6, 10, 22, 22, 42, 42, 22, 22, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 64 0 0 (-64) (-64) (-192) 0 0 0 (-16) 16 0 0 0,
    scores 0 (-64) (-64) 16 0 0 0 192 (-192) 0 0 0 (-16) 64 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 0 (-16) 0 64 64 0 192 0 0 16 0 (-64) (-64) 0]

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
  normal := ![0, 0, 3, 3, 16, 0, 0, 0, 16, 0, 7, 3, 0, 0, 0]
  weight := ![42, 10, 32, 22, 32, 32, 22, 26, 22, 22, 26, 42, 6, 38, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 0 64 0 0 (-64) 0 (-192) 0 (-64) 0 (-16) 16 0 64 0,
    scores 0 64 (-64) 16 0 0 0 192 (-192) 0 0 0 (-16) 64 (-64) 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) (-64) 0 (-16) 0 64 0 0 192 64 0 16 0 (-64) 0 0]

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
  normal := ![0, 0, 3, 3, 0, 16, 0, 0, 0, 16, 7, 3, 0, 0, 0]
  weight := ![10, 42, 32, 22, 32, 32, 22, 26, 22, 22, 26, 42, 38, 6, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 0 0 0 0 (-64) (-192) 0 0 (-64) (-16) 16 64 0 0,
    scores 0 (-64) 64 16 0 0 0 192 (-192) 0 0 0 (-16) (-64) 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 (-64) (-16) 0 0 64 0 192 0 64 16 0 0 (-64) 0]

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
  normal := ![0, 0, 1, 1, 10, 10, 0, 0, 0, 0, 7, 1, 0, 0, 0]
  weight := ![18, 18, 20, 22, 20, 20, 2, 8, 12, 12, 28, 28, 12, 12, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20,
    scores 120 40 40 0 0 (-40) (-40) (-120) 0 0 0 (-24) 24 0 0 0,
    scores 0 (-40) (-40) 24 0 0 0 120 (-120) 0 0 0 (-24) 40 40 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 (-24) 0 40 40 0 120 0 0 24 0 (-40) (-40) 0]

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
  normal := ![0, 0, 1, 1, 10, 10, 0, 0, 0, 0, 1, 7, 0, 0, 0]
  weight := ![12, 12, 20, 28, 20, 20, 8, 8, 18, 18, 28, 22, 12, 12, 2]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20,
    scores 120 40 40 0 0 (-40) (-40) (-120) 0 0 0 24 (-24) 0 0 0,
    scores 0 (-40) (-40) 0 24 0 0 120 (-120) 0 0 (-24) 0 40 40 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20),
    scores (-120) 0 0 0 (-24) 40 40 0 120 0 0 0 24 (-40) (-40) 0]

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
  normal := ![0, 0, 3, 3, 0, 16, 0, 0, 0, 0, 7, 3, 16, 0, 0]
  weight := ![26, 26, 32, 38, 32, 32, 6, 26, 6, 38, 26, 26, 38, 6, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 0 0 0 0 (-64) (-192) 0 0 64 (-16) 16 (-64) 0 0,
    scores 0 (-64) 0 16 0 64 0 192 (-192) 0 (-64) 0 (-16) 0 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 0 (-16) 0 (-64) 64 0 192 0 0 16 0 64 (-64) 0]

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
  normal := ![0, 0, 3, 3, 16, 0, 0, 0, 0, 0, 7, 3, 0, 16, 0]
  weight := ![26, 26, 32, 38, 32, 32, 6, 26, 38, 6, 26, 26, 6, 38, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 0 64 0 0 (-64) 0 (-192) 0 64 0 (-16) 16 0 (-64) 0,
    scores 0 0 (-64) 16 0 0 64 192 (-192) (-64) 0 0 (-16) 64 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-32) (-32) 32 32 32 32 (-32) (-32) (-32) (-32) 32 32 32 32 (-32) (-32),
    scores (-192) 0 0 (-16) 0 64 (-64) 0 192 0 0 16 0 (-64) 64 0]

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
  secondary := [⟨(1, 48), p1⟩, ⟨(2, 48), p2⟩, ⟨(3, 16), p3⟩, ⟨(4, 16), p4⟩, ⟨(5, 48), p5⟩, ⟨(6, 48), p6⟩, ⟨(9, 48), p7⟩, ⟨(10, 48), p8⟩, ⟨(11, 16), p9⟩, ⟨(12, 16), p10⟩, ⟨(13, 48), p11⟩, ⟨(14, 48), p12⟩]
  covers := Or.inr rfl

end Row052

namespace Row053

private def row : Roster.Record := Roster.records[53]

private def graph : Graph row where
  n := 7
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,1), (5,1), (2,3), (3,6), (2,6), (2,6), (3,6), (2,6), (3,6), (3,6), (2,6)]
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
    scores (-24) 8 8 8 8 8 8 (-24) (-24) 8 8 8 8 8 8 (-24),
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8,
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
  normal := ![7, 1, 1, 1, 7, 1, 0, 0, 1, 1, 7, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 18, 6, 24, 18, 12, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 (-24) 24 0 0 (-24) 24 (-120) 0 0 0 (-24) 24 0 0 0,
    scores 0 0 (-24) 24 0 0 (-24) 120 (-120) 24 0 0 (-24) 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 24 0 (-24) 0 24 0 0 120 (-24) 0 24 0 (-24) 0 0]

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
  normal := ![1, 7, 1, 1, 1, 7, 0, 0, 1, 1, 7, 1, 1, 1, 0]
  weight := ![12, 24, 20, 12, 20, 20, 12, 12, 6, 18, 24, 18, 12, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 (-24) 0 0 24 (-24) (-120) 0 0 0 (-24) 24 0 0 0,
    scores 0 (-24) 0 24 0 (-24) 0 120 (-120) 0 24 0 (-24) 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 24 (-24) 0 0 24 0 120 0 (-24) 24 0 0 (-24) 0]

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
  normal := ![1, 1, 7, 1, 7, 7, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 6, 18, 18, 18, 18, 18, 18, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 24 (-24) 24 (-24) (-24) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-24) (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 24 0 24 24 0 120 0 0 (-24) 0 (-24) (-24) 0]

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
  normal := ![1, 1, 1, 7, 7, 7, 0, 0, 1, 1, 1, 1, 1, 1, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 6, 12, 12, 18, 24, 18, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 24 24 (-24) (-24) (-24) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-24) (-24) (-24) 0 0 0 120 (-120) 0 0 0 24 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 0 24 24 24 0 120 0 0 0 (-24) (-24) (-24) 0]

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
  normal := ![1, 1, 1, 1, 7, 7, 0, 0, 1, 1, 7, 1, 1, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 12, 12, 24, 24, 12, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 24 0 0 (-24) (-24) (-120) 0 0 0 (-24) 24 0 0 0,
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 (-24) 0 24 24 0 120 0 0 24 0 (-24) (-24) 0]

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
  normal := ![1, 1, 1, 1, 7, 7, 0, 0, 1, 1, 7, 1, 1, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 12, 12, 24, 24, 12, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 24 0 0 (-24) (-24) (-120) 0 0 0 (-24) 24 0 0 0,
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 (-24) 0 24 24 0 120 0 0 24 0 (-24) (-24) 0]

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
  normal := ![1, 1, 1, 1, 7, 1, 0, 0, 7, 1, 7, 1, 1, 1, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 18, 12, 12, 18, 24, 6, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 0 24 0 0 (-24) 0 (-120) 0 (-24) 0 (-24) 24 0 24 0,
    scores 0 24 (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) (-24) 0 (-24) 0 24 0 0 120 24 0 24 0 (-24) 0 0]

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
  normal := ![1, 1, 1, 1, 1, 7, 0, 0, 1, 7, 7, 1, 1, 1, 0]
  weight := ![12, 24, 20, 12, 20, 20, 12, 18, 12, 12, 18, 24, 18, 6, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 0 0 0 0 (-24) (-120) 0 0 (-24) (-24) 24 24 0 0,
    scores 0 (-24) 24 24 0 0 0 120 (-120) 0 0 0 (-24) (-24) 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 (-24) (-24) 0 0 24 0 120 0 24 24 0 0 (-24) 0]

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
  normal := ![1, 1, 1, 1, 7, 7, 0, 0, 1, 1, 7, 1, 1, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 12, 12, 24, 24, 12, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 24 0 0 (-24) (-24) (-120) 0 0 0 (-24) 24 0 0 0,
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 (-24) 0 24 24 0 120 0 0 24 0 (-24) (-24) 0]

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
  normal := ![1, 1, 1, 1, 7, 7, 0, 0, 1, 1, 1, 7, 1, 1, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 12, 18, 18, 24, 18, 12, 12, 6]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 24 0 0 (-24) (-24) (-120) 0 0 0 24 (-24) 0 0 0,
    scores 0 (-24) (-24) 0 24 0 0 120 (-120) 0 0 (-24) 0 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 0 (-24) 24 24 0 120 0 0 0 24 (-24) (-24) 0]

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
  normal := ![1, 1, 1, 1, 1, 7, 0, 0, 1, 1, 7, 1, 7, 1, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 18, 6, 18, 18, 18, 18, 6, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 24 0 0 0 0 (-24) (-120) 0 0 24 (-24) 24 (-24) 0 0,
    scores 0 (-24) 0 24 0 24 0 120 (-120) 0 (-24) 0 (-24) 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 (-24) 0 (-24) 24 0 120 0 0 24 0 24 (-24) 0]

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
  normal := ![1, 1, 1, 1, 7, 1, 0, 0, 1, 1, 7, 1, 1, 7, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 18, 18, 6, 18, 18, 6, 18, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60),
    scores 120 0 24 0 0 (-24) 0 (-120) 0 24 0 (-24) 24 0 (-24) 0,
    scores 0 0 (-24) 24 0 0 24 120 (-120) (-24) 0 0 (-24) 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20,
    scores (-120) 0 0 (-24) 0 24 (-24) 0 120 0 0 24 0 (-24) 24 0]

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

end Row053

namespace Row054

private def row : Roster.Record := Roster.records[54]

private def graph : Graph row where
  n := 6
  edge := ![(2,3), (2,3), (0,1), (2,3), (1,4), (1,5), (2,3), (3,5), (2,5), (2,5), (3,5), (2,5), (3,5), (3,5), (2,5)]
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
    scores 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores 8 8 8 (-24) (-24) 8 8 8 8 8 8 (-24) (-24) 8 8 8,
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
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
  normal := ![16, 0, 3, 3, 16, 0, 0, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![42, 10, 32, 22, 32, 32, 22, 10, 38, 6, 42, 26, 22, 22, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 (-64) 64 0 0 (-64) 64 (-192) 0 0 0 (-16) 16 0 0 0,
    scores 0 0 (-64) 16 0 0 (-64) 192 (-192) 64 0 0 (-16) 64 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-224) 32 32 16 32 96 (-32) (-32) 160 (-96) 32 48 32 (-32) (-32) (-32)]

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
  normal := ![0, 16, 3, 3, 0, 16, 0, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![10, 42, 32, 22, 32, 32, 22, 10, 6, 38, 42, 26, 22, 22, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 (-64) 0 0 64 (-64) (-192) 0 0 0 (-16) 16 0 0 0,
    scores 0 (-64) 0 16 0 (-64) 0 192 (-192) 0 64 0 (-16) 0 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-224) (-32) 96 16 32 32 32 (-32) 160 (-32) (-32) 48 32 32 (-96) (-32)]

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
  normal := ![0, 0, 7, 1, 10, 10, 0, 0, 0, 0, 1, 1, 0, 0, 0]
  weight := ![18, 18, 20, 22, 20, 20, 2, 2, 18, 18, 22, 22, 18, 18, 2]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20,
    scores 120 40 40 (-24) 24 (-40) (-40) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-40) (-40) 0 (-24) 0 0 120 (-120) 0 0 24 0 40 40 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-140) (-20) 20 44 20 60 20 (-20) 100 (-20) 20 (-4) 20 (-20) (-60) (-20)]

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
  normal := ![0, 0, 1, 7, 10, 10, 0, 0, 0, 0, 1, 1, 0, 0, 0]
  weight := ![12, 12, 20, 28, 20, 20, 8, 2, 12, 12, 22, 28, 18, 18, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20,
    scores 120 40 40 24 (-24) (-40) (-40) (-120) 0 0 0 0 0 0 0 0,
    scores 0 (-40) (-40) (-24) 0 0 0 120 (-120) 0 0 0 24 40 40 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-140) (-20) 20 20 44 60 20 (-20) 100 (-20) 20 20 (-4) (-20) (-60) (-20)]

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
  normal := ![0, 0, 3, 3, 16, 16, 0, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![26, 26, 32, 38, 32, 32, 6, 10, 22, 22, 42, 42, 22, 22, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 64 0 0 (-64) (-64) (-192) 0 0 0 (-16) 16 0 0 0,
    scores 0 (-64) (-64) 16 0 0 0 192 (-192) 0 0 0 (-16) 64 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-224) (-32) 32 16 32 96 32 (-32) 160 (-32) 32 48 32 (-32) (-96) (-32)]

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
  normal := ![0, 0, 3, 3, 16, 16, 0, 0, 0, 0, 7, 3, 0, 0, 0]
  weight := ![26, 26, 32, 38, 32, 32, 6, 10, 22, 22, 42, 42, 22, 22, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 64 0 0 (-64) (-64) (-192) 0 0 0 (-16) 16 0 0 0,
    scores 0 (-64) (-64) 16 0 0 0 192 (-192) 0 0 0 (-16) 64 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-224) (-32) 32 16 32 96 32 (-32) 160 (-32) 32 48 32 (-32) (-96) (-32)]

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
  normal := ![0, 0, 3, 3, 16, 0, 0, 0, 16, 0, 7, 3, 0, 0, 0]
  weight := ![42, 10, 32, 22, 32, 32, 22, 26, 22, 22, 26, 42, 6, 38, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 0 64 0 0 (-64) 0 (-192) 0 (-64) 0 (-16) 16 0 64 0,
    scores 0 64 (-64) 16 0 0 0 192 (-192) 0 0 0 (-16) 64 (-64) 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-224) (-96) 32 16 32 96 (-32) (-32) 160 32 32 48 32 (-32) (-32) (-32)]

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
  normal := ![0, 0, 3, 3, 0, 16, 0, 0, 0, 16, 7, 3, 0, 0, 0]
  weight := ![10, 42, 32, 22, 32, 32, 22, 26, 22, 22, 26, 42, 38, 6, 10]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 0 0 0 0 (-64) (-192) 0 0 (-64) (-16) 16 64 0 0,
    scores 0 (-64) 64 16 0 0 0 192 (-192) 0 0 0 (-16) (-64) 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-224) (-32) (-32) 16 32 32 32 (-32) 160 (-32) 96 48 32 32 (-96) (-32)]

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
  normal := ![0, 0, 1, 1, 10, 10, 0, 0, 0, 0, 7, 1, 0, 0, 0]
  weight := ![18, 18, 20, 22, 20, 20, 2, 8, 12, 12, 28, 28, 12, 12, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20,
    scores 120 40 40 0 0 (-40) (-40) (-120) 0 0 0 (-24) 24 0 0 0,
    scores 0 (-40) (-40) 24 0 0 0 120 (-120) 0 0 0 (-24) 40 40 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-140) (-20) 20 (-4) 20 60 20 (-20) 100 (-20) 20 44 20 (-20) (-60) (-20)]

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
  normal := ![0, 0, 1, 1, 10, 10, 0, 0, 0, 0, 1, 7, 0, 0, 0]
  weight := ![12, 12, 20, 28, 20, 20, 8, 8, 18, 18, 28, 22, 12, 12, 2]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 20 20 20 (-60) (-60) 20 20 20 20 20 20 (-60) (-60) 20 20 20,
    scores 120 40 40 0 0 (-40) (-40) (-120) 0 0 0 24 (-24) 0 0 0,
    scores 0 (-40) (-40) 0 24 0 0 120 (-120) 0 0 (-24) 0 40 40 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-140) (-20) 20 20 (-4) 60 20 (-20) 100 (-20) 20 20 44 (-20) (-60) (-20)]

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
  normal := ![0, 0, 3, 3, 0, 16, 0, 0, 0, 0, 7, 3, 16, 0, 0]
  weight := ![26, 26, 32, 38, 32, 32, 6, 26, 6, 38, 26, 26, 38, 6, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 64 0 0 0 0 (-64) (-192) 0 0 64 (-16) 16 (-64) 0 0,
    scores 0 (-64) 0 16 0 64 0 192 (-192) 0 (-64) 0 (-16) 0 64 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-224) (-32) 32 16 32 (-32) 32 (-32) 160 (-32) 32 48 32 96 (-96) (-32)]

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
  normal := ![0, 0, 3, 3, 16, 0, 0, 0, 0, 0, 7, 3, 0, 16, 0]
  weight := ![26, 26, 32, 38, 32, 32, 6, 26, 38, 6, 26, 26, 6, 38, 26]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores 32 32 32 (-96) (-96) 32 32 32 32 32 32 (-96) (-96) 32 32 32,
    scores 192 0 64 0 0 (-64) 0 (-192) 0 64 0 (-16) 16 0 (-64) 0,
    scores 0 0 (-64) 16 0 0 64 192 (-192) (-64) 0 0 (-16) 64 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores (-224) (-32) 32 16 32 96 (-96) (-32) 160 (-32) 32 48 32 (-32) 32 (-32)]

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
  secondary := [⟨(1, 48), p1⟩, ⟨(2, 48), p2⟩, ⟨(3, 16), p3⟩, ⟨(4, 16), p4⟩, ⟨(5, 48), p5⟩, ⟨(6, 48), p6⟩, ⟨(9, 48), p7⟩, ⟨(10, 48), p8⟩, ⟨(11, 16), p9⟩, ⟨(12, 16), p10⟩, ⟨(13, 48), p11⟩, ⟨(14, 48), p12⟩]
  covers := Or.inr rfl

end Row054

namespace Row055

private def row : Roster.Record := Roster.records[55]

private def graph : Graph row where
  n := 6
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,1), (1,5), (2,3), (3,5), (2,5), (2,5), (3,5), (2,5), (3,5), (3,5), (2,5)]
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
    scores 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8,
    scores (-8) 24 (-8) (-8) (-8) (-8) 24 (-8) (-8) 24 (-8) (-8) (-8) (-8) 24 (-8),
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8,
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
  normal := ![7, 0, 0, 0, 10, 1, 0, 0, 1, 0, 10, 0, 0, 1, 0]
  weight := ![28, 12, 20, 12, 20, 20, 8, 12, 18, 2, 28, 22, 8, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 60 (-20) (-20) (-20) (-20) 60 (-20) (-20) 60 (-20) (-20) (-20) (-20) 60 (-20),
    scores 120 (-24) 40 0 0 (-40) 24 (-120) 0 0 0 (-40) 40 0 0 0,
    scores 0 0 (-40) 40 0 0 (-24) 120 (-120) 24 0 0 (-40) 40 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-140) 4 20 (-20) 20 60 (-20) (-20) 100 (-44) 20 60 20 (-20) (-20) (-20)]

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
  normal := ![3, 16, 0, 0, 0, 7, 0, 0, 3, 0, 16, 0, 0, 3, 0]
  weight := ![22, 42, 32, 10, 32, 32, 22, 22, 6, 26, 42, 26, 10, 22, 38]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 96 (-32) (-32) (-32) (-32) 96 (-32) (-32) 96 (-32) (-32) (-32) (-32) 96 (-32),
    scores 192 16 (-64) 0 0 64 (-16) (-192) 0 0 0 (-64) 64 0 0 0,
    scores 0 (-16) 0 64 0 (-64) 0 192 (-192) 0 64 0 (-64) 0 16 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores (-224) (-32) 96 (-32) 32 32 (-16) (-32) 160 (-32) (-32) 96 32 32 (-48) (-32)]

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
  normal := ![3, 0, 16, 0, 16, 7, 0, 0, 3, 0, 0, 0, 0, 3, 0]
  weight := ![38, 26, 32, 26, 32, 32, 6, 6, 38, 26, 26, 26, 26, 38, 6]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 96 (-32) (-32) (-32) (-32) 96 (-32) (-32) 96 (-32) (-32) (-32) (-32) 96 (-32),
    scores 192 16 64 (-64) 64 (-64) (-16) (-192) 0 0 0 0 0 0 0 0,
    scores 0 (-16) (-64) 0 (-64) 0 0 192 (-192) 0 0 64 0 64 16 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores (-224) (-32) 32 96 32 96 (-16) (-32) 160 (-32) 32 (-32) 32 (-32) (-48) (-32)]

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
  normal := ![3, 0, 0, 16, 16, 7, 0, 0, 3, 0, 0, 0, 0, 3, 0]
  weight := ![22, 10, 32, 42, 32, 32, 22, 6, 22, 10, 26, 42, 26, 38, 22]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 96 (-32) (-32) (-32) (-32) 96 (-32) (-32) 96 (-32) (-32) (-32) (-32) 96 (-32),
    scores 192 16 64 64 (-64) (-64) (-16) (-192) 0 0 0 0 0 0 0 0,
    scores 0 (-16) (-64) (-64) 0 0 0 192 (-192) 0 0 0 64 64 16 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores (-224) (-32) 32 32 96 96 (-16) (-32) 160 (-32) 32 32 (-32) (-32) (-48) (-32)]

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
  normal := ![3, 0, 0, 0, 16, 7, 0, 0, 3, 0, 16, 0, 0, 3, 0]
  weight := ![38, 26, 32, 26, 32, 32, 6, 22, 22, 10, 42, 42, 10, 22, 22]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 96 (-32) (-32) (-32) (-32) 96 (-32) (-32) 96 (-32) (-32) (-32) (-32) 96 (-32),
    scores 192 16 64 0 0 (-64) (-16) (-192) 0 0 0 (-64) 64 0 0 0,
    scores 0 (-16) (-64) 64 0 0 0 192 (-192) 0 0 0 (-64) 64 16 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores (-224) (-32) 32 (-32) 32 96 (-16) (-32) 160 (-32) 32 96 32 (-32) (-48) (-32)]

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
  normal := ![1, 0, 0, 0, 10, 7, 0, 0, 1, 0, 10, 0, 0, 1, 0]
  weight := ![22, 18, 20, 18, 20, 20, 2, 12, 12, 8, 28, 28, 8, 12, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 60 (-20) (-20) (-20) (-20) 60 (-20) (-20) 60 (-20) (-20) (-20) (-20) 60 (-20),
    scores 120 24 40 0 0 (-40) (-24) (-120) 0 0 0 (-40) 40 0 0 0,
    scores 0 (-24) (-40) 40 0 0 0 120 (-120) 0 0 0 (-40) 40 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-140) (-20) 20 (-20) 20 60 4 (-20) 100 (-20) 20 60 20 (-20) (-44) (-20)]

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
  normal := ![1, 0, 0, 0, 10, 1, 0, 0, 7, 0, 10, 0, 0, 1, 0]
  weight := ![28, 12, 20, 12, 20, 20, 8, 18, 12, 8, 22, 28, 2, 18, 12]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 60 (-20) (-20) (-20) (-20) 60 (-20) (-20) 60 (-20) (-20) (-20) (-20) 60 (-20),
    scores 120 0 40 0 0 (-40) 0 (-120) 0 (-24) 0 (-40) 40 0 24 0,
    scores 0 24 (-40) 40 0 0 0 120 (-120) 0 0 0 (-40) 40 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-140) (-44) 20 (-20) 20 60 (-20) (-20) 100 4 20 60 20 (-20) (-20) (-20)]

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
  normal := ![3, 0, 0, 0, 0, 7, 0, 0, 3, 16, 16, 0, 0, 3, 0]
  weight := ![22, 42, 32, 10, 32, 32, 22, 38, 22, 10, 26, 42, 26, 6, 22]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 96 (-32) (-32) (-32) (-32) 96 (-32) (-32) 96 (-32) (-32) (-32) (-32) 96 (-32),
    scores 192 16 0 0 0 0 (-16) (-192) 0 0 (-64) (-64) 64 64 0 0,
    scores 0 (-16) 64 64 0 0 0 192 (-192) 0 0 0 (-64) (-64) 16 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores (-224) (-32) (-32) (-32) 32 32 (-16) (-32) 160 (-32) 96 96 32 32 (-48) (-32)]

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
  normal := ![3, 0, 0, 0, 16, 7, 0, 0, 3, 0, 16, 0, 0, 3, 0]
  weight := ![38, 26, 32, 26, 32, 32, 6, 22, 22, 10, 42, 42, 10, 22, 22]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 96 (-32) (-32) (-32) (-32) 96 (-32) (-32) 96 (-32) (-32) (-32) (-32) 96 (-32),
    scores 192 16 64 0 0 (-64) (-16) (-192) 0 0 0 (-64) 64 0 0 0,
    scores 0 (-16) (-64) 64 0 0 0 192 (-192) 0 0 0 (-64) 64 16 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores (-224) (-32) 32 (-32) 32 96 (-16) (-32) 160 (-32) 32 96 32 (-32) (-48) (-32)]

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
  normal := ![3, 0, 0, 0, 16, 7, 0, 0, 3, 0, 0, 16, 0, 3, 0]
  weight := ![22, 10, 32, 42, 32, 32, 22, 22, 38, 26, 42, 26, 10, 22, 6]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 96 (-32) (-32) (-32) (-32) 96 (-32) (-32) 96 (-32) (-32) (-32) (-32) 96 (-32),
    scores 192 16 64 0 0 (-64) (-16) (-192) 0 0 0 64 (-64) 0 0 0,
    scores 0 (-16) (-64) 0 64 0 0 192 (-192) 0 0 (-64) 0 64 16 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores (-224) (-32) 32 32 (-32) 96 (-16) (-32) 160 (-32) 32 32 96 (-32) (-48) (-32)]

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
  normal := ![3, 0, 0, 0, 0, 7, 0, 0, 3, 0, 16, 0, 16, 3, 0]
  weight := ![38, 26, 32, 26, 32, 32, 6, 38, 6, 26, 26, 26, 26, 6, 38]
  coeff := ![
    scores 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32,
    scores (-32) 96 (-32) (-32) (-32) (-32) 96 (-32) (-32) 96 (-32) (-32) (-32) (-32) 96 (-32),
    scores 192 16 0 0 0 0 (-16) (-192) 0 0 64 (-64) 64 (-64) 0 0,
    scores 0 (-16) 0 64 0 64 0 192 (-192) 0 (-64) 0 (-64) 0 16 0,
    scores 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32,
    scores (-224) (-32) 32 (-32) 32 (-32) (-16) (-32) 160 (-32) 32 96 32 96 (-48) (-32)]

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
  normal := ![1, 0, 0, 0, 10, 1, 0, 0, 1, 0, 10, 0, 0, 7, 0]
  weight := ![22, 18, 20, 18, 20, 20, 2, 18, 18, 2, 22, 22, 2, 18, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores (-20) 60 (-20) (-20) (-20) (-20) 60 (-20) (-20) 60 (-20) (-20) (-20) (-20) 60 (-20),
    scores 120 0 40 0 0 (-40) 0 (-120) 0 24 0 (-40) 40 0 (-24) 0,
    scores 0 0 (-40) 40 0 0 24 120 (-120) (-24) 0 0 (-40) 40 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-140) (-20) 20 (-20) 20 60 (-44) (-20) 100 (-20) 20 60 20 (-20) 4 (-20)]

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
  secondary := [⟨(1, 16), p1⟩, ⟨(2, 48), p2⟩, ⟨(3, 48), p3⟩, ⟨(4, 48), p4⟩, ⟨(5, 48), p5⟩, ⟨(6, 16), p6⟩, ⟨(9, 16), p7⟩, ⟨(10, 48), p8⟩, ⟨(11, 48), p9⟩, ⟨(12, 48), p10⟩, ⟨(13, 48), p11⟩, ⟨(14, 16), p12⟩]
  covers := Or.inr rfl

end Row055

end Levine.Triangle.Price.Data
