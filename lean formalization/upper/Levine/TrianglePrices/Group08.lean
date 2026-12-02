import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row032

private def row : Roster.Record := Roster.records[32]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (1,0), (1,2), (4,3), (5,4), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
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
  normal := ![7, 0, 10, 0, 2, 1, 0, 0, 1, 8, 0, 0, 0, 1, 0]
  weight := ![20, 20, 20, 4, 20, 20, 16, 10, 28, 12, 10, 12, 26, 14, 8]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-12) (-20) 60 (-28) 4 (-100) 20 (-20) (-52) 20 20 12 (-20) 20,
    scores 0 0 24 0 (-40) 0 (-24) 120 (-120) 24 0 40 0 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0,
    scores (-100) 44 (-52) 20 (-20) (-12) 20 20 140 (-4) 12 (-60) (-20) (-28) 20 20]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-52) (-20) 60 12 4 (-100) 20 (-20) (-12) 20 20 (-28) (-20) 20,
    scores 0 0 0 0 (-40) (-24) (-24) 120 (-120) 24 24 40 0 0 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0,
    scores (-100) 44 12 20 (-20) (-28) 20 20 140 (-4) (-52) (-60) (-20) (-12) 20 20]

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
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 224 (-48) (-8) (-32) 96 (-56) (-16) (-160) 32 (-32) (-72) 32 32 8 (-32) 32,
    scores 0 0 16 0 (-64) 0 (-16) 192 (-192) 16 0 64 0 (-16) 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0,
    scores (-160) 48 (-72) 32 (-32) (-8) 32 32 224 16 8 (-96) (-32) (-56) 32 32]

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
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 224 (-48) (-8) 96 (-32) (-56) (-16) (-160) 32 (-32) (-72) 32 32 8 (-32) 32,
    scores 0 0 16 (-64) 0 0 (-16) 192 (-192) 16 0 0 64 (-16) 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0,
    scores (-160) 48 (-72) (-32) 32 (-8) 32 32 224 16 8 (-32) (-96) (-56) 32 32]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) 12 (-20) 60 (-52) 4 (-100) 20 (-20) (-28) 20 20 (-12) (-20) 20,
    scores 0 0 (-24) 0 (-40) 0 (-24) 120 (-120) 24 0 40 0 24 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0,
    scores (-100) 44 (-28) 20 (-20) 12 20 20 140 (-4) (-12) (-60) (-20) (-52) 20 20]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 4 (-12) (-20) 60 (-28) (-44) (-100) 20 (-20) (-52) 20 20 12 (-20) 20,
    scores 0 (-24) 24 0 (-40) 0 0 120 (-120) 0 0 40 0 (-24) 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0,
    scores (-100) 20 (-52) 20 (-20) (-12) 44 20 140 20 12 (-60) (-20) (-28) (-4) 20]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-20) (-12) (-20) 60 (-28) (-20) (-100) 20 (-44) (-52) 20 20 12 4 20,
    scores 0 24 24 0 (-40) 0 0 120 (-120) 0 0 40 0 (-24) (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0,
    scores (-100) (-4) (-52) 20 (-20) (-12) 20 20 140 44 12 (-60) (-20) (-28) 20 20]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-12) (-20) 60 (-28) 4 (-100) 20 (-20) (-52) 20 20 12 (-20) 20,
    scores 0 0 24 0 (-40) 0 (-24) 120 (-120) 24 0 40 0 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0,
    scores (-100) 44 (-52) 20 (-20) (-12) 20 20 140 (-4) 12 (-60) (-20) (-28) 20 20]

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
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 224 (-48) (-8) 32 32 (-56) (-16) (-160) 32 (-32) (-72) (-32) 96 8 (-32) 32,
    scores 0 0 16 64 0 0 (-16) 192 (-192) 16 0 0 (-64) (-16) 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0,
    scores (-160) 48 (-72) (-96) (-32) (-8) 32 32 224 16 8 32 (-32) (-56) 32 32]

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
    scores (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32) (-32) 32 32 (-32),
    scores 224 (-48) (-8) 32 32 (-56) (-16) (-160) 32 (-32) (-72) 96 (-32) 8 (-32) 32,
    scores 0 0 16 0 64 0 (-16) 192 (-192) 16 0 (-64) 0 (-16) 0 0,
    scores (-32) 32 (-32) 32 32 (-32) 32 (-32) (-32) 32 (-32) 32 32 (-32) 32 (-32),
    scores 0 (-64) 64 0 0 64 (-64) 0 0 (-64) 64 0 0 64 (-64) 0,
    scores (-160) 48 (-72) (-32) (-96) (-8) 32 32 224 16 8 (-32) 32 (-56) 32 32]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-44) (-28) (-20) 60 (-12) 4 (-100) 20 (-20) 12 20 20 (-52) (-20) 20,
    scores 0 0 0 0 (-40) 24 (-24) 120 (-120) 24 (-24) 40 0 0 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0,
    scores (-100) 44 (-12) 20 (-20) (-52) 20 20 140 (-4) (-28) (-60) (-20) 12 20 20]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-20) (-12) (-20) 60 (-28) (-20) (-100) 20 4 (-52) 20 20 12 (-44) 20,
    scores 0 0 24 0 (-40) 0 24 120 (-120) (-24) 0 40 0 (-24) 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores 0 (-40) 40 0 0 40 (-40) 0 0 (-40) 40 0 0 40 (-40) 0,
    scores (-100) 20 (-52) 20 (-20) (-12) (-4) 20 140 20 12 (-60) (-20) (-28) 44 20]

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

end Row032

namespace Row033

private def row : Roster.Record := Roster.records[33]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,4), (4,5), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
  heads := ![1, 2, 4]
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
    scores (-48) 16 (-16) 0 0 (-16) 16 0 48 16 (-16) 0 0 (-16) 16 0,
    scores (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8)]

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
  normal := ![12, 2, 0, 0, 11, 0, 0, 0, 0, 0, 15, 0, 2, 3, 0]
  weight := ![40, 20, 30, 16, 30, 30, 14, 20, 26, 4, 40, 26, 14, 16, 34]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 (-18) 66 (-30) (-30) (-6) 78 (-210) (-30) 42 38 (-90) 30 22 18 (-30),
    scores 0 0 (-44) 60 0 0 (-36) 180 (-180) 36 0 0 (-60) 44 0 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 108 (-52) (-60) 0 (-24) 48 0 180 12 (-68) 60 0 (-96) 72 0,
    scores (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30)]

private def p1 : RowPrice graph .second (.secondary 1 24) where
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
  normal := ![0, 11, 0, 0, 2, 12, 0, 0, 3, 2, 15, 0, 0, 0, 0]
  weight := ![20, 40, 30, 14, 30, 30, 16, 20, 4, 26, 40, 34, 14, 16, 26]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 78 (-6) (-30) (-30) 66 (-18) (-210) (-30) 18 22 (-90) 30 38 42 (-30),
    scores 0 (-36) 0 60 0 (-44) 0 180 (-180) 0 44 0 (-60) 0 36 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 48 (-24) (-60) 0 (-52) 108 0 180 72 (-96) 60 0 (-68) 12 0,
    scores (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30)]

private def p2 : RowPrice graph .second (.secondary 2 24) where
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
  normal := ![0, 2, 8, 0, 4, 5, 0, 0, 3, 0, 0, 0, 2, 0, 0]
  weight := ![17, 15, 16, 11, 16, 16, 5, 5, 12, 20, 11, 12, 15, 17, 4]
  coeff := ![
    scores 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16,
    scores 80 36 24 (-48) 16 8 (-4) (-112) (-16) 4 24 (-16) (-16) 8 28 (-16),
    scores 0 (-8) (-16) 0 (-32) 0 0 96 (-96) 0 0 32 0 16 8 0,
    scores 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16,
    scores (-96) 20 (-24) 32 0 (-24) 52 0 96 44 (-40) (-32) 0 (-40) 12 0,
    scores (-16) (-16) 16 16 16 16 (-16) (-16) (-16) (-16) 16 16 16 16 (-16) (-16)]

private def p3 : RowPrice graph .second (.secondary 3 24) where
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
  normal := ![0, 2, 0, 8, 4, 5, 0, 0, 3, 0, 0, 0, 2, 0, 0]
  weight := ![9, 7, 16, 19, 16, 16, 13, 5, 4, 12, 11, 20, 15, 17, 12]
  coeff := ![
    scores 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16,
    scores 80 36 24 16 (-48) 8 (-4) (-112) (-16) 4 24 (-16) (-16) 8 28 (-16),
    scores 0 (-8) (-16) (-32) 0 0 0 96 (-96) 0 0 0 32 16 8 0,
    scores 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16,
    scores (-96) 20 (-24) 0 32 (-24) 52 0 96 44 (-40) 0 (-32) (-40) 12 0,
    scores (-16) (-16) 16 16 16 16 (-16) (-16) (-16) (-16) 16 16 16 16 (-16) (-16)]

private def p4 : RowPrice graph .second (.secondary 4 24) where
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
  normal := ![0, 2, 0, 0, 11, 12, 0, 0, 3, 0, 15, 0, 2, 0, 0]
  weight := ![31, 29, 30, 25, 30, 30, 5, 20, 11, 19, 40, 41, 14, 16, 19]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 78 66 (-30) (-30) (-6) (-18) (-210) (-30) 18 38 (-90) 30 22 42 (-30),
    scores 0 (-36) (-44) 60 0 0 0 180 (-180) 0 0 0 (-60) 44 36 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 48 (-52) (-60) 0 (-24) 108 0 180 72 (-68) 60 0 (-96) 12 0,
    scores (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30)]

private def p5 : RowPrice graph .second (.secondary 5 24) where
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
  normal := ![0, 2, 0, 0, 11, 12, 0, 0, 3, 0, 15, 0, 2, 0, 0]
  weight := ![31, 29, 30, 25, 30, 30, 5, 20, 11, 19, 40, 41, 14, 16, 19]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 78 66 (-30) (-30) (-6) (-18) (-210) (-30) 18 38 (-90) 30 22 42 (-30),
    scores 0 (-36) (-44) 60 0 0 0 180 (-180) 0 0 0 (-60) 44 36 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 48 (-52) (-60) 0 (-24) 108 0 180 72 (-68) 60 0 (-96) 12 0,
    scores (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30)]

private def p6 : RowPrice graph .second (.secondary 6 24) where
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
  normal := ![0, 2, 0, 0, 11, 3, 0, 0, 12, 0, 15, 0, 2, 0, 0]
  weight := ![40, 20, 30, 16, 30, 30, 14, 29, 11, 19, 31, 41, 5, 25, 19]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 42 66 (-30) (-30) (-6) 18 (-210) (-30) (-18) 38 (-90) 30 22 78 (-30),
    scores 0 36 (-44) 60 0 0 0 180 (-180) 0 0 0 (-60) 44 (-36) 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 12 (-52) (-60) 0 (-24) 72 0 180 108 (-68) 60 0 (-96) 48 0,
    scores (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30)]

private def p7 : RowPrice graph .second (.secondary 9 24) where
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
  normal := ![0, 2, 0, 0, 0, 12, 0, 0, 3, 11, 15, 0, 2, 0, 0]
  weight := ![20, 40, 30, 14, 30, 30, 16, 31, 11, 19, 29, 41, 25, 5, 19]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 78 22 (-30) (-30) 38 (-18) (-210) (-30) 18 (-6) (-90) 30 66 42 (-30),
    scores 0 (-36) 44 60 0 0 0 180 (-180) 0 0 0 (-60) (-44) 36 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 48 (-96) (-60) 0 (-68) 108 0 180 72 (-24) 60 0 (-52) 12 0,
    scores (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30)]

private def p8 : RowPrice graph .second (.secondary 10 24) where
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
  normal := ![0, 2, 0, 0, 4, 5, 0, 0, 3, 0, 8, 0, 2, 0, 0]
  weight := ![17, 15, 16, 11, 16, 16, 5, 13, 4, 12, 19, 20, 7, 9, 12]
  coeff := ![
    scores 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16,
    scores 80 36 24 (-16) (-16) 8 (-4) (-112) (-16) 4 24 (-48) 16 8 28 (-16),
    scores 0 (-8) (-16) 32 0 0 0 96 (-96) 0 0 0 (-32) 16 8 0,
    scores 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16,
    scores (-96) 20 (-24) (-32) 0 (-24) 52 0 96 44 (-40) 32 0 (-40) 12 0,
    scores (-16) (-16) 16 16 16 16 (-16) (-16) (-16) (-16) 16 16 16 16 (-16) (-16)]

private def p9 : RowPrice graph .second (.secondary 11 24) where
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
  normal := ![0, 2, 0, 0, 4, 5, 0, 0, 3, 0, 0, 8, 2, 0, 0]
  weight := ![9, 7, 16, 19, 16, 16, 13, 13, 12, 20, 19, 12, 7, 9, 4]
  coeff := ![
    scores 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16,
    scores 80 36 24 (-16) (-16) 8 (-4) (-112) (-16) 4 24 16 (-48) 8 28 (-16),
    scores 0 (-8) (-16) 0 32 0 0 96 (-96) 0 0 (-32) 0 16 8 0,
    scores 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16,
    scores (-96) 20 (-24) 0 (-32) (-24) 52 0 96 44 (-40) 0 32 (-40) 12 0,
    scores (-16) (-16) 16 16 16 16 (-16) (-16) (-16) (-16) 16 16 16 16 (-16) (-16)]

private def p10 : RowPrice graph .second (.secondary 12 24) where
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
  normal := ![0, 0, 0, 0, 2, 12, 0, 0, 3, 2, 15, 0, 11, 0, 0]
  weight := ![31, 29, 30, 25, 30, 30, 5, 31, 4, 26, 29, 34, 25, 5, 26]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 78 38 (-30) (-30) 22 (-18) (-210) (-30) 18 66 (-90) 30 (-6) 42 (-30),
    scores 0 (-36) 0 60 0 44 0 180 (-180) 0 (-44) 0 (-60) 0 36 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 48 (-68) (-60) 0 (-96) 108 0 180 72 (-52) 60 0 (-24) 12 0,
    scores (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30)]

private def p11 : RowPrice graph .second (.secondary 13 24) where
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
  normal := ![3, 2, 0, 0, 11, 0, 0, 0, 0, 0, 15, 0, 2, 12, 0]
  weight := ![31, 29, 30, 25, 30, 30, 5, 29, 26, 4, 31, 26, 5, 25, 34]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 18 66 (-30) (-30) (-6) 42 (-210) (-30) 78 38 (-90) 30 22 (-18) (-30),
    scores 0 0 (-44) 60 0 0 36 180 (-180) (-36) 0 0 (-60) 44 0 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 72 (-52) (-60) 0 (-24) 12 0 180 48 (-68) 60 0 (-96) 108 0,
    scores (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30)]

private def p12 : RowPrice graph .second (.secondary 14 24) where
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
  secondary := [⟨(1, 24), p1⟩, ⟨(2, 24), p2⟩, ⟨(3, 24), p3⟩, ⟨(4, 24), p4⟩, ⟨(5, 24), p5⟩, ⟨(6, 24), p6⟩, ⟨(9, 24), p7⟩, ⟨(10, 24), p8⟩, ⟨(11, 24), p9⟩, ⟨(12, 24), p10⟩, ⟨(13, 24), p11⟩, ⟨(14, 24), p12⟩]
  covers := Or.inr rfl

end Row033

namespace Row034

private def row : Roster.Record := Roster.records[34]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,4), (5,4), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
  heads := ![1, 2, 4]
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
    scores (-64) 0 0 16 16 0 0 (-16) 32 0 0 16 16 0 0 (-16),
    scores 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8]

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
  normal := ![8, 0, 1, 1, 8, 0, 0, 0, 0, 2, 7, 1, 0, 2, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 22, 2, 24, 18, 12, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 (-12) 52 (-20) (-20) (-12) 52 (-140) (-20) 28 12 (-44) 4 28 12 (-20),
    scores 0 0 (-24) 24 0 0 (-24) 120 (-120) 24 0 0 (-24) 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) 32 (-8) 16 40 32 (-8) (-40) 80 (-32) 8 64 40 (-32) 8 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 8, 1, 1, 0, 8, 0, 0, 2, 0, 7, 1, 2, 0, 0]
  weight := ![12, 24, 20, 12, 20, 20, 12, 12, 2, 22, 24, 18, 12, 12, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 (-12) (-20) (-20) 52 (-12) (-140) (-20) 12 28 (-44) 4 12 28 (-20),
    scores 0 (-24) 0 24 0 (-24) 0 120 (-120) 0 24 0 (-24) 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) 32 16 40 (-8) 32 (-40) 80 8 (-32) 64 40 8 (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 0, 7, 1, 8, 8, 0, 0, 2, 2, 1, 1, 0, 0, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 6, 18, 18, 18, 22, 18, 18, 2]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 52 (-44) 4 (-12) (-12) (-140) (-20) 12 12 (-20) (-20) 28 28 (-20),
    scores 0 (-24) (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) (-8) 64 40 32 32 (-40) 80 8 8 16 40 (-32) (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 0, 1, 7, 8, 8, 0, 0, 2, 2, 1, 1, 0, 0, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 6, 12, 12, 18, 28, 18, 18, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 52 4 (-44) (-12) (-12) (-140) (-20) 12 12 (-20) (-20) 28 28 (-20),
    scores 0 (-24) (-24) (-24) 0 0 0 120 (-120) 0 0 0 24 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) (-8) 40 64 32 32 (-40) 80 8 8 40 16 (-32) (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 0, 1, 1, 8, 8, 0, 0, 2, 2, 7, 1, 0, 0, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 12, 12, 24, 28, 12, 12, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 52 (-20) (-20) (-12) (-12) (-140) (-20) 12 12 (-44) 4 28 28 (-20),
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) (-8) 16 40 32 32 (-40) 80 8 8 64 40 (-32) (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 0, 1, 1, 8, 8, 0, 0, 2, 2, 7, 1, 0, 0, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 12, 12, 24, 28, 12, 12, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 52 (-20) (-20) (-12) (-12) (-140) (-20) 12 12 (-44) 4 28 28 (-20),
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) (-8) 16 40 32 32 (-40) 80 8 8 64 40 (-32) (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 0, 1, 1, 8, 2, 0, 0, 8, 2, 7, 1, 0, 0, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 18, 12, 12, 18, 28, 6, 18, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 28 52 (-20) (-20) (-12) 12 (-140) (-20) (-12) 12 (-44) 4 28 52 (-20),
    scores 0 24 (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 (-24) 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-32) (-8) 16 40 32 8 (-40) 80 32 8 64 40 (-32) (-8) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 0, 1, 1, 2, 8, 0, 0, 2, 8, 7, 1, 0, 0, 0]
  weight := ![12, 24, 20, 12, 20, 20, 12, 18, 12, 12, 18, 28, 18, 6, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 28 (-20) (-20) 12 (-12) (-140) (-20) 12 (-12) (-44) 4 52 28 (-20),
    scores 0 (-24) 24 24 0 0 0 120 (-120) 0 0 0 (-24) (-24) 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) (-32) 16 40 8 32 (-40) 80 8 32 64 40 (-8) (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 0, 1, 1, 8, 8, 0, 0, 2, 2, 7, 1, 0, 0, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 12, 12, 12, 24, 28, 12, 12, 8]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 52 (-20) (-20) (-12) (-12) (-140) (-20) 12 12 (-44) 4 28 28 (-20),
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) (-8) 16 40 32 32 (-40) 80 8 8 64 40 (-32) (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 0, 1, 1, 8, 8, 0, 0, 2, 2, 1, 7, 0, 0, 0]
  weight := ![12, 12, 20, 24, 20, 20, 12, 12, 18, 18, 24, 22, 12, 12, 2]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 52 (-20) (-20) (-12) (-12) (-140) (-20) 12 12 4 (-44) 28 28 (-20),
    scores 0 (-24) (-24) 0 24 0 0 120 (-120) 0 0 (-24) 0 24 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) (-8) 40 16 32 32 (-40) 80 8 8 40 64 (-32) (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![0, 2, 1, 1, 0, 8, 0, 0, 2, 0, 7, 1, 8, 0, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 18, 2, 22, 18, 18, 18, 6, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 52 12 (-20) (-20) 28 (-12) (-140) (-20) 12 52 (-44) 4 (-12) 28 (-20),
    scores 0 (-24) 0 24 0 24 0 120 (-120) 0 (-24) 0 (-24) 0 24 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) (-8) 8 16 40 (-32) 32 (-40) 80 8 (-8) 64 40 32 (-32) (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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
  normal := ![2, 0, 1, 1, 8, 0, 0, 0, 0, 2, 7, 1, 0, 8, 0]
  weight := ![18, 18, 20, 18, 20, 20, 6, 18, 22, 2, 18, 18, 6, 18, 18]
  coeff := ![
    scores 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20,
    scores 100 12 52 (-20) (-20) (-12) 28 (-140) (-20) 52 12 (-44) 4 28 (-12) (-20),
    scores 0 0 (-24) 24 0 0 24 120 (-120) (-24) 0 0 (-24) 24 0 0,
    scores 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20,
    scores (-160) 8 (-8) 16 40 32 (-32) (-40) 80 (-8) 8 64 40 (-32) 32 (-40),
    scores 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20]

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

end Row034

namespace Row035

private def row : Roster.Record := Roster.records[35]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (4,3), (4,5), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
  heads := ![1, 2, 4]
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
    scores (-32) 0 0 (-16) (-16) 0 0 16 64 0 0 (-16) (-16) 0 0 16,
    scores (-8) (-8) 8 8 8 8 (-8) (-8) (-8) (-8) 8 8 8 8 (-8) (-8)]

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
  normal := ![22, 4, 3, 3, 22, 4, 0, 0, 4, 0, 21, 3, 4, 0, 0]
  weight := ![76, 32, 60, 36, 60, 60, 36, 32, 50, 22, 76, 54, 36, 36, 54]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 (-12) 132 (-60) (-60) (-12) 132 (-420) (-60) 44 76 (-132) 12 44 76 (-60),
    scores 0 0 (-88) 72 0 0 (-88) 360 (-360) 88 0 0 (-72) 88 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 72 16 (-192) (-120) 72 16 120 480 (-72) (-16) (-48) (-120) (-72) (-16) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 22, 3, 3, 4, 22, 0, 0, 0, 4, 21, 3, 0, 4, 0]
  weight := ![32, 76, 60, 36, 60, 60, 36, 32, 22, 50, 76, 54, 36, 36, 54]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 (-12) (-60) (-60) 132 (-12) (-420) (-60) 76 44 (-132) 12 76 44 (-60),
    scores 0 (-88) 0 72 0 (-88) 0 360 (-360) 0 88 0 (-72) 0 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 72 (-192) (-120) 16 72 120 480 (-16) (-72) (-48) (-120) (-16) (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 4, 21, 3, 22, 22, 0, 0, 0, 0, 3, 3, 4, 4, 0]
  weight := ![54, 54, 60, 58, 60, 60, 14, 14, 54, 54, 58, 50, 54, 54, 22]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 132 (-132) 12 (-12) (-12) (-420) (-60) 76 76 (-60) (-60) 44 44 (-60),
    scores 0 (-88) (-88) 0 (-72) 0 0 360 (-360) 0 0 72 0 88 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 16 (-48) (-120) 72 72 120 480 (-16) (-16) (-192) (-120) (-72) (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 4, 3, 21, 22, 22, 0, 0, 0, 0, 3, 3, 4, 4, 0]
  weight := ![36, 36, 60, 76, 60, 60, 32, 14, 36, 36, 58, 68, 54, 54, 40]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 132 12 (-132) (-12) (-12) (-420) (-60) 76 76 (-60) (-60) 44 44 (-60),
    scores 0 (-88) (-88) (-72) 0 0 0 360 (-360) 0 0 0 72 88 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 16 (-120) (-48) 72 72 120 480 (-16) (-16) (-120) (-192) (-72) (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 4, 3, 3, 22, 22, 0, 0, 0, 0, 21, 3, 4, 4, 0]
  weight := ![54, 54, 60, 58, 60, 60, 14, 32, 36, 36, 76, 68, 36, 36, 40]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 132 (-60) (-60) (-12) (-12) (-420) (-60) 76 76 (-132) 12 44 44 (-60),
    scores 0 (-88) (-88) 72 0 0 0 360 (-360) 0 0 0 (-72) 88 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 16 (-192) (-120) 72 72 120 480 (-16) (-16) (-48) (-120) (-72) (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 4, 3, 3, 22, 22, 0, 0, 0, 0, 21, 3, 4, 4, 0]
  weight := ![54, 54, 60, 58, 60, 60, 14, 32, 36, 36, 76, 68, 36, 36, 40]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 132 (-60) (-60) (-12) (-12) (-420) (-60) 76 76 (-132) 12 44 44 (-60),
    scores 0 (-88) (-88) 72 0 0 0 360 (-360) 0 0 0 (-72) 88 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 16 (-192) (-120) 72 72 120 480 (-16) (-16) (-48) (-120) (-72) (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 4, 3, 3, 22, 0, 0, 0, 22, 0, 21, 3, 4, 4, 0]
  weight := ![76, 32, 60, 36, 60, 60, 36, 54, 36, 36, 54, 68, 14, 58, 40]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 44 132 (-60) (-60) (-12) 76 (-420) (-60) (-12) 76 (-132) 12 44 132 (-60),
    scores 0 88 (-88) 72 0 0 0 360 (-360) 0 0 0 (-72) 88 (-88) 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) (-72) 16 (-192) (-120) 72 (-16) 120 480 72 (-16) (-48) (-120) (-72) 16 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 4, 3, 3, 0, 22, 0, 0, 0, 22, 21, 3, 4, 4, 0]
  weight := ![32, 76, 60, 36, 60, 60, 36, 54, 36, 36, 54, 68, 58, 14, 40]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 44 (-60) (-60) 76 (-12) (-420) (-60) 76 (-12) (-132) 12 132 44 (-60),
    scores 0 (-88) 88 72 0 0 0 360 (-360) 0 0 0 (-72) (-88) 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 (-72) (-192) (-120) (-16) 72 120 480 (-16) 72 (-48) (-120) 16 (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 4, 3, 3, 22, 22, 0, 0, 0, 0, 21, 3, 4, 4, 0]
  weight := ![54, 54, 60, 58, 60, 60, 14, 32, 36, 36, 76, 68, 36, 36, 40]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 132 (-60) (-60) (-12) (-12) (-420) (-60) 76 76 (-132) 12 44 44 (-60),
    scores 0 (-88) (-88) 72 0 0 0 360 (-360) 0 0 0 (-72) 88 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 16 (-192) (-120) 72 72 120 480 (-16) (-16) (-48) (-120) (-72) (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 4, 3, 3, 22, 22, 0, 0, 0, 0, 3, 21, 4, 4, 0]
  weight := ![36, 36, 60, 76, 60, 60, 32, 32, 54, 54, 76, 50, 36, 36, 22]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 132 (-60) (-60) (-12) (-12) (-420) (-60) 76 76 12 (-132) 44 44 (-60),
    scores 0 (-88) (-88) 0 72 0 0 360 (-360) 0 0 (-72) 0 88 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 16 (-120) (-192) 72 72 120 480 (-16) (-16) (-120) (-48) (-72) (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![4, 0, 3, 3, 4, 22, 0, 0, 0, 4, 21, 3, 22, 4, 0]
  weight := ![54, 54, 60, 58, 60, 60, 14, 54, 22, 50, 54, 54, 58, 14, 54]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 132 76 (-60) (-60) 44 (-12) (-420) (-60) 76 132 (-132) 12 (-12) 44 (-60),
    scores 0 (-88) 0 72 0 88 0 360 (-360) 0 (-88) 0 (-72) 0 88 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) 16 (-16) (-192) (-120) (-72) 72 120 480 (-16) 16 (-48) (-120) 72 (-72) 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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
  normal := ![0, 4, 3, 3, 22, 4, 0, 0, 4, 0, 21, 3, 4, 22, 0]
  weight := ![54, 54, 60, 58, 60, 60, 14, 54, 50, 22, 54, 54, 14, 58, 54]
  coeff := ![
    scores 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60,
    scores 300 76 132 (-60) (-60) (-12) 44 (-420) (-60) 132 76 (-132) 12 44 (-12) (-60),
    scores 0 0 (-88) 72 0 0 88 360 (-360) (-88) 0 0 (-72) 88 0 0,
    scores (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60),
    scores (-240) (-16) 16 (-192) (-120) 72 (-72) 120 480 16 (-16) (-48) (-120) (-72) 72 120,
    scores (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60)]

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

end Row035

end Levine.Triangle.Price.Data
