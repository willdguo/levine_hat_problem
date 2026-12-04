import Levine.RankThreeExteriorCharts
import Levine.RankThreeCircuitData

/-! For single-normal spaces that survive the exterior price, each cell
lists possible vertex stars and a parity witness for every completed graph.
Such a witness vanishes on every proposed star and is odd on an actual cut. -/
namespace Levine.RankThreeCircuitCharts

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks RankThreeMasks PhysicalStarCircuits
open GraphicMinor.Codes (Code)
open private support_read from Levine.PhysicalStarCircuitTables

private def edgeList (mask : ℕ) : List (Fin 15) :=
  (List.finRange 15).filter (fun e => mask.testBit e.val)

private def relation (code : ℕ) : Relation :=
  ⟨Fin.ofNat 15 (code % 16), edgeList (code >>> 4)⟩

structure Cell where
  normal : Code 7
  relations : List ℕ
  slots : Slots 3
  gaps : List (ℕ × Code 7)
  layouts : List ℕ

private def Cell.data (c : Cell) : CellData :=
  ⟨c.normal, c.relations, c.slots, c.gaps, c.layouts⟩

private def Cell.check (c : Cell) (cube : Cube) (layout : ℕ → List ℕ) :=
  c.data.verified cube relation edgeList layout

structure Receipt where
  cube : GoodCube
  keys : ℕ
  prices : List RankThreeExteriorCharts.Price
  cells : List Cell

private def Receipt.row (p : Receipt) : RankThreeExteriorCharts.Row :=
  ⟨p.cube.val.chart, p.keys, p.prices⟩

private def index (b : Code 7) := 32*b.val+31

private def Receipt.extra (p : Receipt) := support (p.cells.map (fun c => index c.normal))

def Receipt.testWith (p : Receipt) (layout : ℕ → List ℕ) :=
  p.row.testWith p.extra && p.cells.all (fun c => c.check p.cube.val layout)

def Receipt.test (p : Receipt) := p.testWith (fun _ => [])

abbrev Verified := {p : Receipt // p.test = true}

theorem Receipt.checkedWith (p : Receipt) (range : p.cube.val.chart < Archive.count 3)
    (layout : ℕ → List ℕ) (checked : p.testWith layout = true)
    (signed : ∀ t, ∀ {n : ℕ} {i j : Point → Fin n}, (∀ v, i v ≠ j v) →
      LowStarChart.Pattern i j (layout t) → ∀ f : Word n → Four →ₗ[Bit] Bit, ¬ GraphRelabel.High i j f) :
    Checked (Archive.basis 3 p.cube.val.chart) := by
  obtain ⟨rows, cells⟩ := Bool.and_eq_true_iff.mp checked
  apply p.row.checkedWith range p.extra rows
  intro n i j dist image b hit rep f high
  obtain ⟨c, hc, eq⟩ := List.mem_map.mp ((support_read _ _).mp hit)
  have same : c.normal = b := by
    apply Fin.ext
    change 32*c.normal.val+31 = 32*b.val+31 at eq
    omega
  obtain ⟨s, hs, ⟨pattern⟩⟩ := cell_patterns c.data p.cube relation edgeList layout
    (List.all_eq_true.mp cells c hc) dist (by simpa only [Cell.data, same] using rep)
    image (Archive.dim_of_rank (Archive.dims3 _ (Nat.zero_le _) range))
  obtain ⟨id, _, rfl⟩ := List.mem_map.mp hs
  exact (signed id dist pattern f high).elim

theorem Receipt.checked (p : Receipt) (range : p.cube.val.chart < Archive.count 3)
    (checked : p.test = true) : Checked (Archive.basis 3 p.cube.val.chart) := by
  apply p.checkedWith range (fun _ => []) checked
  intro t n i j _ pattern f high
  have h := (pattern.ends (numbered 0)).1
  have noHats : pattern.hats = [] := List.map_eq_nil_iff.mp pattern.names
  simp [noHats] at h

end Levine.RankThreeCircuitCharts
