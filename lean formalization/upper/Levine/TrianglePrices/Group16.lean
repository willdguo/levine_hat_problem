import Levine.TrianglePriceRecord
import Levine.TrianglePriceSupport

open Levine.FiniteGame Levine.Terminal
namespace Levine.Triangle.Price.Data

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

namespace Row064

private def row : Roster.Record := Roster.records[64]

private def graph : Graph row where
  n := 6
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,4), (4,3), (1,2), (2,5), (1,5), (1,5), (2,5), (1,5), (2,5), (2,5), (1,5)]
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

end Row064

namespace Row065

private def row : Roster.Record := Roster.records[65]

private def graph : Graph row where
  n := 5
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,4), (3,4), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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

end Row065

namespace Row066

private def row : Roster.Record := Roster.records[66]

private def graph : Graph row where
  n := 5
  edge := ![(1,2), (1,2), (0,1), (1,2), (3,4), (4,3), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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

end Row066

namespace Row067

private def row : Roster.Record := Roster.records[67]

private def graph : Graph row where
  n := 5
  edge := ![(1,2), (1,2), (0,1), (1,2), (4,3), (4,3), (1,2), (2,4), (1,4), (1,4), (2,4), (1,4), (2,4), (2,4), (1,4)]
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
    scores (-16) 0 0 16 16 0 0 (-16) (-16) 0 0 16 16 0 0 (-16),
    scores (-32) 0 0 (-16) (-16) 0 0 16 64 0 0 (-16) (-16) 0 0 16]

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

end Row067

end Levine.Triangle.Price.Data
