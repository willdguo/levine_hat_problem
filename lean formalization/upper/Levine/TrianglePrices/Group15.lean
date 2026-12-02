import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row060

private def row : Roster.Record := Roster.records[60]

private def graph : Graph row where
  n := 7
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,5), (5,4), (2,3), (3,6), (2,6), (2,6), (3,6), (2,6), (3,6), (3,6), (2,6)]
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
    scores 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0,
    scores 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0,
    scores (-48) 0 0 0 0 0 0 0 48 0 0 0 0 0 0 0]

private def p0 : RowPrice graph .third .primary where
  m := m0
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
  kind := .third
  primary := p0
  secondary := []
  covers := Or.inl rfl

end Row060

namespace Row061

private def row : Roster.Record := Roster.records[61]

private def graph : Graph row where
  n := 6
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,5), (4,5), (2,3), (3,5), (2,5), (2,5), (3,5), (2,5), (3,5), (3,5), (2,5)]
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
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16,
    scores (-64) 0 0 16 16 0 0 (-16) 32 0 0 16 16 0 0 (-16)]

private def p0 : RowPrice graph .third .primary where
  m := m0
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
  kind := .third
  primary := p0
  secondary := []
  covers := Or.inl rfl

end Row061

namespace Row062

private def row : Roster.Record := Roster.records[62]

private def graph : Graph row where
  n := 6
  edge := ![(2,3), (2,3), (0,1), (2,3), (4,5), (5,4), (2,3), (3,5), (2,5), (2,5), (3,5), (2,5), (3,5), (3,5), (2,5)]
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
    scores (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8) (-8) 8 8 (-8),
    scores 48 0 0 0 0 0 0 (-48) 0 0 0 0 0 0 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0,
    scores (-48) 16 (-16) 0 0 (-16) 16 0 48 16 (-16) 0 0 (-16) 16 0]

private def p0 : RowPrice graph .third .primary where
  m := m0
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
  kind := .third
  primary := p0
  secondary := []
  covers := Or.inl rfl

end Row062

namespace Row063

private def row : Roster.Record := Roster.records[63]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,4), (3,4), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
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
    scores 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16,
    scores (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16),
    scores (-48) 0 0 0 0 0 0 0 48 0 0 0 0 0 0 0]

private def p0 : RowPrice graph .third .primary where
  m := m0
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
  kind := .third
  primary := p0
  secondary := []
  covers := Or.inl rfl

end Row063

end Levine.Triangle.Price.Data
