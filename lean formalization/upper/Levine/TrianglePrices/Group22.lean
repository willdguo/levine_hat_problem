import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row088

private def row : Roster.Record := Roster.records[88]

private def graph : Graph row where
  n := 5
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,2), (3,4), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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
    scores (-8) 8 (-8) 8 8 (-8) 8 40 (-56) 8 (-8) 8 8 (-8) 8 (-8),
    scores 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16,
    scores (-56) (-8) 8 8 8 8 (-8) (-8) 40 (-8) 8 8 8 8 (-8) (-8)]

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

end Row088

namespace Row089

private def row : Roster.Record := Roster.records[89]

private def graph : Graph row where
  n := 5
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,2), (4,3), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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
    scores (-8) 8 (-8) 8 8 (-8) 8 40 (-56) 8 (-8) 8 8 (-8) 8 (-8),
    scores 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0,
    scores (-40) 8 (-8) (-8) (-8) (-8) 8 8 56 8 (-8) (-8) (-8) (-8) 8 8]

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

end Row089

namespace Row090

private def row : Roster.Record := Roster.records[90]

private def graph : Graph row where
  n := 5
  edge := ![(1,2), (1,2), (0,1), (1,2), (1,3), (3,4), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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
    scores 48 0 16 (-16) (-16) 16 0 (-48) 0 0 16 (-16) (-16) 16 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores 0 16 (-16) 0 0 (-16) 16 0 0 16 (-16) 0 0 (-16) 16 0,
    scores (-56) (-8) 8 8 8 8 (-8) (-8) 40 (-8) 8 8 8 8 (-8) (-8)]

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

end Row090

namespace Row091

private def row : Roster.Record := Roster.records[91]

private def graph : Graph row where
  n := 5
  edge := ![(1,2), (1,2), (0,1), (1,2), (1,3), (4,3), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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
    scores 48 0 16 (-16) (-16) 16 0 (-48) 0 0 16 (-16) (-16) 16 0 0,
    scores 0 0 0 0 0 0 0 48 (-48) 0 0 0 0 0 0 0,
    scores (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16),
    scores (-40) 8 (-8) (-8) (-8) (-8) 8 8 56 8 (-8) (-8) (-8) (-8) 8 8]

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

end Row091

end Levine.Triangle.Price.Data
