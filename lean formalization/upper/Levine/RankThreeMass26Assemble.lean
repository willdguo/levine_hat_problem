import Levine.RankThreeCircuitData
import Levine.RankThreeExteriorCells
import Levine.RankThreeSingleTest
import Levine.MarkedCutTests
import Levine.SingleMarkedRemainder

/-! For each admissible normal, the row records a marked price, an
individual exterior price, or an exhaustive search of the possible
vertex stars. The last group has an explicit list of graph layouts. -/
namespace Levine.RankThreeMass26
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks PhysicalCutMasks
open RankThreeMasks PhysicalStarCircuits
open GraphicMinor.Codes (Code)
open private dimension guard_read from Levine.RankThreeSingleTest
open private lookupCost lookup_eq from Levine.RankFiveMass
open private support_read from Levine.PhysicalStarCircuitTables

def key (b : Code 7) := 32*b.val+31

def remainingSlots (prices : List ExteriorCell) (cells : Array CellData) :=
  support ((prices.map (fun p => key p.val.normal))++cells.toList.map (fun c => key c.normal))

private theorem key_injective : Function.Injective key := by
  intro a b h
  apply Fin.ext
  change 32*a.val+31=32*b.val+31 at h
  omega

theorem chart (cube : GoodCube) (range : cube.val.chart<Archive.count 3)
    (heavy : 26≤lookupCost (Archive.basis 3 cube.val.chart) 0)
    (rel : ℕ → Relation) (edges : ℕ → List (Fin 15)) (layout : ℕ → List ℕ)
    (cells : Array CellData) (scanned : cells.all (fun c => c.verified cube.val rel edges layout)=true)
    (limit : ℕ) (linked : cells.all (fun c => c.layouts.all (fun i => decide (i<limit)))=true)
    (signed : ∀ id<limit,∀ {n : ℕ} {i j : Point → Fin n}, LowStarChart.Pattern i j (layout id) →
      ∀ f : Word n → Four →ₗ[Bit] Bit, ¬GraphRelabel.High i j f)
    (prices : List ExteriorCell) (located : prices.all (fun p => p.val.chart==cube.val.chart)=true)
    (marks : List (Fin 16)) (wanted : ℕ) (marked : SingleMarkedCharts.passes wanted matrix cube.val.word marks=true)
    (covered : guard &&& (wanted ||| remainingSlots prices cells)=guard) : Checked (Archive.basis 3 cube.val.chart) := by
  let k := cube.val.chart
  have pivots := Archive.dims3 k (Nat.zero_le _) range
  have rank := Archive.dim_of_rank pivots
  have massBound : (26:ℤ)≤mass (decode (Archive.basis 3 k)) := by
    rw [lookup_eq,←Packed.cost_value] at heavy
    rw [PhysicalLeaderMass.packed_mass pivots]
    exact_mod_cast heavy
  have other {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v,i v≠j v)
      (image : LinearMap.range (projected i j)=decode (Archive.basis 3 k)) (b : Code 7)
      (valid : b=0 ∨ ∃ s≠0, ∃ u : Code 3,b=SingleCutMasks.normalIndex s u)
      (unpaid : wanted.testBit (32*b.val+31)=false) (rep : Represents 3 k (singleMask b) i j)
      (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j := by
    have pos := guard_read b valid
    have h := congrArg (fun z : ℕ => z.testBit (32*b.val+31)) covered
    simp only [Nat.testBit_and,Nat.testBit_or,pos,unpaid,Bool.false_or,Bool.true_and] at h
    rcases List.mem_append.mp ((support_read _ _).mp h) with cost|graph
    · obtain ⟨p,hp,bits⟩ := List.mem_map.mp cost
      have chartEq : p.val.chart=k := beq_iff_eq.mp (List.all_eq_true.mp located p hp)
      have normalEq : p.val.normal=b := key_injective bits
      exact (exteriorCell_rejects p (by simpa [chartEq,normalEq] using rep)
        (by simpa [chartEq] using image) (by rw [chartEq]; exact rank) f high).elim
    · obtain ⟨c,hc,bits⟩ := List.mem_map.mp graph
      have normalEq : c.normal=b := key_injective bits
      have inside : c∈cells := Array.mem_toList_iff.mp hc
      obtain ⟨s,member,⟨pattern⟩⟩ := cell_patterns c cube rel edges layout
        (Array.all_eq_true'.mp scanned c inside) distinct (by simpa [normalEq] using rep) image rank
      obtain ⟨id,hid,rfl⟩ := List.mem_map.mp member
      exact (signed id (of_decide_eq_true (List.all_eq_true.mp (Array.all_eq_true'.mp linked c inside) id hid))
        pattern f high).elim
  intro n i j distinct odd image f high
  exact SingleMarkedRemainder.checked normalWord word_columns zero_word matrix matrix_read cube.val.word
    (cube_read cube) (fun x => (cube_words cube x).symm ▸ field_small _ x) MarkedCutTable.all_words rank
    26 massBound dimension (by decide) marks wanted marked other i j distinct odd image f high

end Levine.RankThreeMass26
