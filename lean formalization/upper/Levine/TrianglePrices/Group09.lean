import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row036

private def row : Roster.Record := Roster.records[36]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (1,0), (1,2), (3,4), (4,5), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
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
  normal := ![11, 0, 0, 0, 12, 2, 0, 0, 2, 3, 15, 0, 0, 0, 0]
  weight := ![40, 20, 30, 14, 30, 30, 16, 20, 26, 4, 40, 34, 16, 14, 26]
  coeff := ![
    scores (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30),
    scores 210 (-66) 18 30 30 (-78) 6 (-150) 30 (-38) (-42) (-30) 90 (-18) (-22) 30,
    scores 0 0 (-36) 60 0 0 (-44) 180 (-180) 44 0 0 (-60) 36 0 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 96 (-72) (-60) 0 (-12) 68 0 180 24 (-48) 60 0 (-108) 52 0,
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
  normal := ![2, 12, 0, 0, 0, 11, 0, 0, 0, 0, 15, 0, 3, 2, 0]
  weight := ![20, 40, 30, 16, 30, 30, 14, 20, 4, 26, 40, 26, 16, 14, 34]
  coeff := ![
    scores (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30),
    scores 210 6 (-78) 30 30 18 (-66) (-150) 30 (-22) (-18) (-30) 90 (-42) (-38) 30,
    scores 0 (-44) 0 60 0 (-36) 0 180 (-180) 0 36 0 (-60) 0 44 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 68 (-12) (-60) 0 (-72) 96 0 180 52 (-108) 60 0 (-48) 24 0,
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
  normal := ![2, 0, 8, 0, 5, 4, 0, 0, 0, 3, 0, 0, 0, 2, 0]
  weight := ![15, 17, 16, 11, 16, 16, 5, 5, 20, 12, 11, 12, 17, 15, 4]
  coeff := ![
    scores (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16),
    scores 112 (-8) 4 (-16) 48 (-36) (-24) (-80) 16 (-8) (-28) 16 16 (-4) (-24) 16,
    scores 0 (-16) (-8) 0 (-32) 0 0 96 (-96) 0 0 32 0 8 16 0,
    scores 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16,
    scores (-96) 40 (-44) 32 0 (-12) 40 0 96 24 (-20) (-32) 0 (-52) 24 0,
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
  normal := ![2, 0, 0, 8, 5, 4, 0, 0, 0, 3, 0, 0, 0, 2, 0]
  weight := ![7, 9, 16, 19, 16, 16, 13, 5, 12, 4, 11, 20, 17, 15, 12]
  coeff := ![
    scores (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16),
    scores 112 (-8) 4 48 (-16) (-36) (-24) (-80) 16 (-8) (-28) 16 16 (-4) (-24) 16,
    scores 0 (-16) (-8) (-32) 0 0 0 96 (-96) 0 0 0 32 8 16 0,
    scores 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16,
    scores (-96) 40 (-44) 0 32 (-12) 40 0 96 24 (-20) 0 (-32) (-52) 24 0,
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
  normal := ![2, 0, 0, 0, 12, 11, 0, 0, 0, 3, 15, 0, 0, 2, 0]
  weight := ![29, 31, 30, 25, 30, 30, 5, 20, 19, 11, 40, 41, 16, 14, 19]
  coeff := ![
    scores (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30),
    scores 210 6 18 30 30 (-78) (-66) (-150) 30 (-22) (-42) (-30) 90 (-18) (-38) 30,
    scores 0 (-44) (-36) 60 0 0 0 180 (-180) 0 0 0 (-60) 36 44 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 68 (-72) (-60) 0 (-12) 96 0 180 52 (-48) 60 0 (-108) 24 0,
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
  normal := ![2, 0, 0, 0, 12, 11, 0, 0, 0, 3, 15, 0, 0, 2, 0]
  weight := ![29, 31, 30, 25, 30, 30, 5, 20, 19, 11, 40, 41, 16, 14, 19]
  coeff := ![
    scores (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30),
    scores 210 6 18 30 30 (-78) (-66) (-150) 30 (-22) (-42) (-30) 90 (-18) (-38) 30,
    scores 0 (-44) (-36) 60 0 0 0 180 (-180) 0 0 0 (-60) 36 44 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 68 (-72) (-60) 0 (-12) 96 0 180 52 (-48) 60 0 (-108) 24 0,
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
  normal := ![2, 0, 0, 0, 12, 0, 0, 0, 11, 3, 15, 0, 0, 2, 0]
  weight := ![40, 20, 30, 14, 30, 30, 16, 31, 19, 11, 29, 41, 5, 25, 19]
  coeff := ![
    scores (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30),
    scores 210 (-38) 18 30 30 (-78) (-22) (-150) 30 (-66) (-42) (-30) 90 (-18) 6 30,
    scores 0 44 (-36) 60 0 0 0 180 (-180) 0 0 0 (-60) 36 (-44) 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 24 (-72) (-60) 0 (-12) 52 0 180 96 (-48) 60 0 (-108) 68 0,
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
  normal := ![2, 0, 0, 0, 3, 11, 0, 0, 0, 12, 15, 0, 0, 2, 0]
  weight := ![20, 40, 30, 16, 30, 30, 14, 29, 19, 11, 31, 41, 25, 5, 19]
  coeff := ![
    scores (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30),
    scores 210 6 (-18) 30 30 (-42) (-66) (-150) 30 (-22) (-78) (-30) 90 18 (-38) 30,
    scores 0 (-44) 36 60 0 0 0 180 (-180) 0 0 0 (-60) (-36) 44 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 68 (-108) (-60) 0 (-48) 96 0 180 52 (-12) 60 0 (-72) 24 0,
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
  normal := ![2, 0, 0, 0, 5, 4, 0, 0, 0, 3, 8, 0, 0, 2, 0]
  weight := ![15, 17, 16, 11, 16, 16, 5, 13, 12, 4, 19, 20, 9, 7, 12]
  coeff := ![
    scores (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16),
    scores 112 (-8) 4 16 16 (-36) (-24) (-80) 16 (-8) (-28) (-16) 48 (-4) (-24) 16,
    scores 0 (-16) (-8) 32 0 0 0 96 (-96) 0 0 0 (-32) 8 16 0,
    scores 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16,
    scores (-96) 40 (-44) (-32) 0 (-12) 40 0 96 24 (-20) 32 0 (-52) 24 0,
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
  normal := ![2, 0, 0, 0, 5, 4, 0, 0, 0, 3, 0, 8, 0, 2, 0]
  weight := ![7, 9, 16, 19, 16, 16, 13, 13, 20, 12, 19, 12, 9, 7, 4]
  coeff := ![
    scores (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16) (-16) 16 16 (-16),
    scores 112 (-8) 4 16 16 (-36) (-24) (-80) 16 (-8) (-28) 48 (-16) (-4) (-24) 16,
    scores 0 (-16) (-8) 0 32 0 0 96 (-96) 0 0 (-32) 0 8 16 0,
    scores 16 (-16) 16 (-16) (-16) 16 (-16) 16 16 (-16) 16 (-16) (-16) 16 (-16) 16,
    scores (-96) 40 (-44) 0 (-32) (-12) 40 0 96 24 (-20) 0 32 (-52) 24 0,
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
  normal := ![2, 3, 0, 0, 0, 11, 0, 0, 0, 0, 15, 0, 12, 2, 0]
  weight := ![29, 31, 30, 25, 30, 30, 5, 29, 4, 26, 31, 26, 25, 5, 34]
  coeff := ![
    scores (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30),
    scores 210 6 (-42) 30 30 (-18) (-66) (-150) 30 (-22) 18 (-30) 90 (-78) (-38) 30,
    scores 0 (-44) 0 60 0 36 0 180 (-180) 0 (-36) 0 (-60) 0 44 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 68 (-48) (-60) 0 (-108) 96 0 180 52 (-72) 60 0 (-12) 24 0,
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
  normal := ![0, 0, 0, 0, 12, 2, 0, 0, 2, 3, 15, 0, 0, 11, 0]
  weight := ![29, 31, 30, 25, 30, 30, 5, 31, 26, 4, 29, 34, 5, 25, 26]
  coeff := ![
    scores (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30),
    scores 210 (-22) 18 30 30 (-78) (-38) (-150) 30 6 (-42) (-30) 90 (-18) (-66) 30,
    scores 0 0 (-36) 60 0 0 44 180 (-180) (-44) 0 0 (-60) 36 0 0,
    scores 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30,
    scores (-180) 52 (-72) (-60) 0 (-12) 24 0 180 68 (-48) 60 0 (-108) 96 0,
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

end Row036

namespace Row037

private def row : Roster.Record := Roster.records[37]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (1,0), (1,2), (3,4), (5,4), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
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
  normal := ![22, 4, 3, 3, 22, 4, 0, 0, 4, 0, 21, 3, 4, 0, 0]
  weight := ![76, 32, 60, 36, 60, 60, 36, 32, 50, 22, 76, 54, 36, 36, 54]
  coeff := ![
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-132) 12 60 60 (-132) 12 (-300) 60 (-76) (-44) (-12) 132 (-76) (-44) 60,
    scores 0 0 (-88) 72 0 0 (-88) 360 (-360) 88 0 0 (-72) 88 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 72 16 48 120 72 16 (-120) 240 (-72) (-16) 192 120 (-72) (-16) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 (-132) 60 60 12 (-132) (-300) 60 (-44) (-76) (-12) 132 (-44) (-76) 60,
    scores 0 (-88) 0 72 0 (-88) 0 360 (-360) 0 88 0 (-72) 0 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 72 48 120 16 72 (-120) 240 (-16) (-72) 192 120 (-16) (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 12 (-12) 132 (-132) (-132) (-300) 60 (-44) (-44) 60 60 (-76) (-76) 60,
    scores 0 (-88) (-88) 0 (-72) 0 0 360 (-360) 0 0 72 0 88 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 16 192 120 72 72 (-120) 240 (-16) (-16) 48 120 (-72) (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 12 132 (-12) (-132) (-132) (-300) 60 (-44) (-44) 60 60 (-76) (-76) 60,
    scores 0 (-88) (-88) (-72) 0 0 0 360 (-360) 0 0 0 72 88 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 16 120 192 72 72 (-120) 240 (-16) (-16) 120 48 (-72) (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 12 60 60 (-132) (-132) (-300) 60 (-44) (-44) (-12) 132 (-76) (-76) 60,
    scores 0 (-88) (-88) 72 0 0 0 360 (-360) 0 0 0 (-72) 88 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 16 48 120 72 72 (-120) 240 (-16) (-16) 192 120 (-72) (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 12 60 60 (-132) (-132) (-300) 60 (-44) (-44) (-12) 132 (-76) (-76) 60,
    scores 0 (-88) (-88) 72 0 0 0 360 (-360) 0 0 0 (-72) 88 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 16 48 120 72 72 (-120) 240 (-16) (-16) 192 120 (-72) (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-76) 12 60 60 (-132) (-44) (-300) 60 (-132) (-44) (-12) 132 (-76) 12 60,
    scores 0 88 (-88) 72 0 0 0 360 (-360) 0 0 0 (-72) 88 (-88) 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) (-72) 16 48 120 72 (-16) (-120) 240 72 (-16) 192 120 (-72) 16 (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 (-76) 60 60 (-44) (-132) (-300) 60 (-44) (-132) (-12) 132 12 (-76) 60,
    scores 0 (-88) 88 72 0 0 0 360 (-360) 0 0 0 (-72) (-88) 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 (-72) 48 120 (-16) 72 (-120) 240 (-16) 72 192 120 16 (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 12 60 60 (-132) (-132) (-300) 60 (-44) (-44) (-12) 132 (-76) (-76) 60,
    scores 0 (-88) (-88) 72 0 0 0 360 (-360) 0 0 0 (-72) 88 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 16 48 120 72 72 (-120) 240 (-16) (-16) 192 120 (-72) (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 12 60 60 (-132) (-132) (-300) 60 (-44) (-44) 132 (-12) (-76) (-76) 60,
    scores 0 (-88) (-88) 0 72 0 0 360 (-360) 0 0 (-72) 0 88 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 16 120 48 72 72 (-120) 240 (-16) (-16) 120 192 (-72) (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 12 (-44) 60 60 (-76) (-132) (-300) 60 (-44) 12 (-12) 132 (-132) (-76) 60,
    scores 0 (-88) 0 72 0 88 0 360 (-360) 0 (-88) 0 (-72) 0 88 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) 16 (-16) 48 120 (-72) 72 (-120) 240 (-16) 16 192 120 72 (-72) (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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
    scores (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60) (-60) 60 60 (-60),
    scores 420 (-44) 12 60 60 (-132) (-76) (-300) 60 12 (-44) (-12) 132 (-76) (-132) 60,
    scores 0 0 (-88) 72 0 0 88 360 (-360) (-88) 0 0 (-72) 88 0 0,
    scores 60 (-60) 60 (-60) (-60) 60 (-60) 60 60 (-60) 60 (-60) (-60) 60 (-60) 60,
    scores (-480) (-16) 16 48 120 72 (-72) (-120) 240 16 (-16) 192 120 (-72) 72 (-120),
    scores 60 60 (-60) (-60) (-60) (-60) 60 60 60 60 (-60) (-60) (-60) (-60) 60 60]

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

end Row037

namespace Row038

private def row : Roster.Record := Roster.records[38]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (1,0), (1,2), (4,3), (4,5), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 56 (-8) (-8) 8 8 (-8) (-8) (-40) 8 (-8) (-8) 8 8 (-8) (-8) 8,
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
  normal := ![8, 0, 1, 1, 8, 0, 0, 0, 0, 2, 7, 1, 0, 2, 0]
  weight := ![24, 12, 20, 12, 20, 20, 12, 12, 22, 2, 24, 18, 12, 12, 18]
  coeff := ![
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-52) 12 20 20 (-52) 12 (-100) 20 (-12) (-28) (-4) 44 (-12) (-28) 20,
    scores 0 0 (-24) 24 0 0 (-24) 120 (-120) 24 0 0 (-24) 24 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) 32 (-8) (-64) (-40) 32 (-8) 40 160 (-32) 8 (-16) (-40) (-32) 8 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 (-52) 20 20 12 (-52) (-100) 20 (-28) (-12) (-4) 44 (-28) (-12) 20,
    scores 0 (-24) 0 24 0 (-24) 0 120 (-120) 0 24 0 (-24) 0 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) 32 (-64) (-40) (-8) 32 40 160 8 (-32) (-16) (-40) 8 (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 12 (-4) 44 (-52) (-52) (-100) 20 (-28) (-28) 20 20 (-12) (-12) 20,
    scores 0 (-24) (-24) 0 (-24) 0 0 120 (-120) 0 0 24 0 24 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) (-8) (-16) (-40) 32 32 40 160 8 8 (-64) (-40) (-32) (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 12 44 (-4) (-52) (-52) (-100) 20 (-28) (-28) 20 20 (-12) (-12) 20,
    scores 0 (-24) (-24) (-24) 0 0 0 120 (-120) 0 0 0 24 24 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) (-8) (-40) (-16) 32 32 40 160 8 8 (-40) (-64) (-32) (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 12 20 20 (-52) (-52) (-100) 20 (-28) (-28) (-4) 44 (-12) (-12) 20,
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) (-8) (-64) (-40) 32 32 40 160 8 8 (-16) (-40) (-32) (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 12 20 20 (-52) (-52) (-100) 20 (-28) (-28) (-4) 44 (-12) (-12) 20,
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) (-8) (-64) (-40) 32 32 40 160 8 8 (-16) (-40) (-32) (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-12) 12 20 20 (-52) (-28) (-100) 20 (-52) (-28) (-4) 44 (-12) 12 20,
    scores 0 24 (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 (-24) 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-32) (-8) (-64) (-40) 32 8 40 160 32 8 (-16) (-40) (-32) (-8) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 (-12) 20 20 (-28) (-52) (-100) 20 (-28) (-52) (-4) 44 12 (-12) 20,
    scores 0 (-24) 24 24 0 0 0 120 (-120) 0 0 0 (-24) (-24) 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) (-32) (-64) (-40) 8 32 40 160 8 32 (-16) (-40) (-8) (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 12 20 20 (-52) (-52) (-100) 20 (-28) (-28) (-4) 44 (-12) (-12) 20,
    scores 0 (-24) (-24) 24 0 0 0 120 (-120) 0 0 0 (-24) 24 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) (-8) (-64) (-40) 32 32 40 160 8 8 (-16) (-40) (-32) (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 12 20 20 (-52) (-52) (-100) 20 (-28) (-28) 44 (-4) (-12) (-12) 20,
    scores 0 (-24) (-24) 0 24 0 0 120 (-120) 0 0 (-24) 0 24 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) (-8) (-40) (-64) 32 32 40 160 8 8 (-40) (-16) (-32) (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 12 (-28) 20 20 (-12) (-52) (-100) 20 (-28) 12 (-4) 44 (-52) (-12) 20,
    scores 0 (-24) 0 24 0 24 0 120 (-120) 0 (-24) 0 (-24) 0 24 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) (-8) 8 (-64) (-40) (-32) 32 40 160 8 (-8) (-16) (-40) 32 (-32) 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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
    scores (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20) (-20) 20 20 (-20),
    scores 140 (-28) 12 20 20 (-52) (-12) (-100) 20 12 (-28) (-4) 44 (-12) (-52) 20,
    scores 0 0 (-24) 24 0 0 24 120 (-120) (-24) 0 0 (-24) 24 0 0,
    scores (-20) 20 (-20) 20 20 (-20) 20 (-20) (-20) 20 (-20) 20 20 (-20) 20 (-20),
    scores (-80) 8 (-8) (-64) (-40) 32 (-32) 40 160 (-8) 8 (-16) (-40) (-32) 32 40,
    scores (-20) (-20) 20 20 20 20 (-20) (-20) (-20) (-20) 20 20 20 20 (-20) (-20)]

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

end Row038

namespace Row039

private def row : Roster.Record := Roster.records[39]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (2,3), (4,5), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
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
    scores 8 (-8) 8 (-8) (-8) 8 (-8) 56 (-40) (-8) 8 (-8) (-8) 8 (-8) 8,
    scores (-8) 8 (-8) 8 8 (-8) 8 (-8) (-8) 8 (-8) 8 8 (-8) 8 (-8),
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
  normal := ![11, 0, 2, 2, 12, 2, 0, 0, 0, 3, 11, 0, 0, 2, 0]
  weight := ![36, 20, 30, 18, 30, 30, 16, 16, 30, 4, 36, 30, 20, 18, 26]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 (-6) 78 (-30) (-30) (-18) 66 (-210) (-30) 38 18 (-74) 14 42 22 (-30),
    scores 30 (-38) (-6) 6 (-38) 30 (-66) 210 (-150) 6 30 (-22) (-66) 66 (-22) 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) 14 18 (-6) 38 78 (-30) (-30) 150 (-74) 42 66 22 (-18) (-30) (-30)]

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
  normal := ![2, 12, 2, 2, 0, 11, 0, 0, 2, 0, 11, 0, 3, 0, 0]
  weight := ![20, 36, 30, 16, 30, 30, 18, 16, 4, 30, 36, 26, 20, 18, 30]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 (-18) (-30) (-30) 78 (-6) (-210) (-30) 22 42 (-74) 14 18 38 (-30),
    scores 30 (-66) 30 6 (-38) (-6) (-38) 210 (-150) (-22) 66 (-22) (-66) 30 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 78 (-6) 38 18 14 (-30) 150 (-30) (-18) 66 22 42 (-74) (-30)]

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
  normal := ![2, 0, 11, 0, 12, 11, 0, 0, 2, 3, 2, 2, 0, 0, 0]
  weight := ![29, 27, 30, 25, 30, 30, 9, 9, 30, 26, 29, 30, 27, 25, 4]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 78 (-74) 14 (-18) (-6) (-210) (-30) 22 18 (-30) (-30) 42 38 (-30),
    scores 30 (-66) (-6) (-22) (-66) 30 (-38) 210 (-150) (-22) 30 6 (-38) 66 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 18 66 22 78 14 (-30) 150 (-30) 42 (-6) 38 (-18) (-74) (-30)]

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
  normal := ![2, 0, 0, 11, 12, 11, 0, 0, 2, 3, 2, 2, 0, 0, 0]
  weight := ![18, 16, 30, 36, 30, 30, 20, 9, 19, 15, 29, 41, 27, 25, 15]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 78 14 (-74) (-18) (-6) (-210) (-30) 22 18 (-30) (-30) 42 38 (-30),
    scores 30 (-66) (-6) (-66) (-22) 30 (-38) 210 (-150) (-22) 30 (-38) 6 66 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 18 22 66 78 14 (-30) 150 (-30) 42 38 (-6) (-18) (-74) (-30)]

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
  normal := ![2, 0, 2, 2, 12, 11, 0, 0, 2, 3, 11, 0, 0, 0, 0]
  weight := ![29, 27, 30, 25, 30, 30, 9, 16, 19, 15, 36, 41, 20, 18, 15]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 78 (-30) (-30) (-18) (-6) (-210) (-30) 22 18 (-74) 14 42 38 (-30),
    scores 30 (-66) (-6) 6 (-38) 30 (-38) 210 (-150) (-22) 30 (-22) (-66) 66 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 18 (-6) 38 78 14 (-30) 150 (-30) 42 66 22 (-18) (-74) (-30)]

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
  normal := ![2, 0, 2, 2, 12, 11, 0, 0, 2, 3, 11, 0, 0, 0, 0]
  weight := ![29, 27, 30, 25, 30, 30, 9, 16, 19, 15, 36, 41, 20, 18, 15]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 78 (-30) (-30) (-18) (-6) (-210) (-30) 22 18 (-74) 14 42 38 (-30),
    scores 30 (-66) (-6) 6 (-38) 30 (-38) 210 (-150) (-22) 30 (-22) (-66) 66 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 18 (-6) 38 78 14 (-30) 150 (-30) 42 66 22 (-18) (-74) (-30)]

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
  normal := ![0, 0, 2, 2, 12, 2, 0, 0, 11, 3, 11, 0, 0, 2, 0]
  weight := ![36, 20, 30, 18, 30, 30, 16, 27, 19, 15, 25, 41, 9, 29, 15]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 38 78 (-30) (-30) (-18) 22 (-210) (-30) (-6) 18 (-74) 14 42 66 (-30),
    scores 30 6 (-6) 6 (-38) 30 (-22) 210 (-150) (-38) 30 (-22) (-66) 66 (-66) 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-74) 18 (-6) 38 78 (-30) (-30) 150 14 42 66 22 (-18) (-30) (-30)]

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
  normal := ![2, 0, 2, 2, 3, 11, 0, 0, 2, 12, 11, 0, 0, 0, 0]
  weight := ![20, 36, 30, 16, 30, 30, 18, 25, 19, 15, 27, 41, 29, 9, 15]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 42 (-30) (-30) 18 (-6) (-210) (-30) 22 (-18) (-74) 14 78 38 (-30),
    scores 30 (-66) 66 6 (-38) 30 (-38) 210 (-150) (-22) 30 (-22) (-66) (-6) 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) (-18) (-6) 38 42 14 (-30) 150 (-30) 78 66 22 18 (-74) (-30)]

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
  normal := ![2, 0, 2, 2, 12, 11, 0, 0, 2, 3, 11, 0, 0, 0, 0]
  weight := ![29, 27, 30, 25, 30, 30, 9, 16, 19, 15, 36, 41, 20, 18, 15]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 78 (-30) (-30) (-18) (-6) (-210) (-30) 22 18 (-74) 14 42 38 (-30),
    scores 30 (-66) (-6) 6 (-38) 30 (-38) 210 (-150) (-22) 30 (-22) (-66) 66 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 18 (-6) 38 78 14 (-30) 150 (-30) 42 66 22 (-18) (-74) (-30)]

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
  normal := ![2, 0, 2, 2, 12, 11, 0, 0, 2, 3, 0, 11, 0, 0, 0]
  weight := ![18, 16, 30, 36, 30, 30, 20, 16, 30, 26, 36, 30, 20, 18, 4]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 78 (-30) (-30) (-18) (-6) (-210) (-30) 22 18 14 (-74) 42 38 (-30),
    scores 30 (-66) (-6) (-38) 6 30 (-38) 210 (-150) (-22) 30 (-66) (-22) 66 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 18 38 (-6) 78 14 (-30) 150 (-30) 42 22 66 (-18) (-74) (-30)]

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
  normal := ![2, 3, 2, 2, 0, 11, 0, 0, 2, 0, 11, 0, 12, 0, 0]
  weight := ![29, 27, 30, 25, 30, 30, 9, 25, 4, 30, 27, 26, 29, 9, 30]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 66 18 (-30) (-30) 42 (-6) (-210) (-30) 22 78 (-74) 14 (-18) 38 (-30),
    scores 30 (-66) 30 6 (-38) 66 (-38) 210 (-150) (-22) (-6) (-22) (-66) 30 6 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 42 (-6) 38 (-18) 14 (-30) 150 (-30) 18 66 22 78 (-74) (-30)]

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
  normal := ![2, 0, 2, 2, 12, 0, 0, 0, 2, 3, 11, 0, 0, 11, 0]
  weight := ![29, 27, 30, 25, 30, 30, 9, 27, 30, 4, 25, 30, 9, 29, 26]
  coeff := ![
    scores 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30 30 (-30) (-30) 30,
    scores 150 22 78 (-30) (-30) (-18) 38 (-210) (-30) 66 18 (-74) 14 42 (-6) (-30),
    scores 30 (-22) (-6) 6 (-38) 30 6 210 (-150) (-66) 30 (-22) (-66) 66 (-38) 30,
    scores (-30) 30 (-30) 30 30 (-30) 30 (-30) (-30) 30 (-30) 30 30 (-30) 30 (-30),
    scores 30 30 (-30) (-30) (-30) (-30) 30 30 30 30 (-30) (-30) (-30) (-30) 30 30,
    scores (-210) (-30) 18 (-6) 38 78 (-74) (-30) 150 (-30) 42 66 22 (-18) 14 (-30)]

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

end Row039

end Levine.Triangle.Price.Data
