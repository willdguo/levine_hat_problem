import Levine.RankThreeLayoutFast
import Levine.RankThreeLayoutAtlas
import Levine.RankFiveMass

/-! A numerical chart record supplies the seven-coordinate table, its
fifteen edge columns, and the witnesses for the unsigned and signed leaves.
The shapes and bounds are checked against the original quotient basis. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace FiniteGame QuotientBridge PhysicalCutMasks SpaceCensus PhysicalChartRanks
open GraphicMinor.Codes (Code)
open private lookupCost lookup_eq from Levine.RankFiveMass

structure ChartData where
  words : ℕ
  inverse : IndexTable
  buckets : Array (List Entry)
  edges : ℕ
  full : Option (Code 7)
  lower : ℕ
  unsigned : IndexTable
  signed : IndexTable
  groups : Array MaskPrices

def ChartData.word (c : ChartData) (x : Code 7) := (c.words >>> (15*x.val)) % 32768

def ChartData.index (c : ChartData) (w : ℕ) : Code 7 :=
  ⟨(c.inverse.find w - 1) % 128, Nat.mod_lt _ (by decide)⟩

def ChartData.slot (c : ChartData) (v : ℕ) : List Entry :=
  if v < 15 then c.buckets[v]?.getD [] else []

def ChartData.columns (c : ChartData) (e : Fin 15) : ℤ :=
  ((c.edges >>> (4096*e.val)) % 2^4096 : ℕ)

def ChartData.group (c : ChartData) (z : ℕ) :=
  c.groups[z]?.getD (⟨⟨0,0⟩,0,0⟩ : MaskPrices)

def ChartData.paid (c : ChartData) := priceLookup c.unsigned c.groups.size c.group

def ChartData.verified (c : ChartData) (k : ℕ) :=
  ((((((List.finRange 128).all (fun x => ((c.word x == field (r := 3) k x) &&
      (c.index (c.word x) == x)) && (c.full != some x || c.word x == 32767))) &&
      partition c.word (fun v => (c.slot v).map Prod.fst)) &&
      (List.range 15).all (fun v => (c.slot v).all fun a => a.2 == c.index a.1)) &&
      (List.finRange 15).all (fun e => decide (c.columns e = RankThreeMasks.edgeValues k e))) &&
      decide (c.lower ≤ lookupCost (Archive.basis 3 k) 0)) &&
      c.groups.all (fun p => p.verified c.columns)

def ChartData.search (c : ChartData) (rows : ℕ) (raw : ℕ → List ℕ) :=
  descend c.slot (fastLeaf c.full c.lower c.paid (signedLookup c.signed rows raw)) 30 0 0 15 0 [] 1

theorem ChartData.checked (k : Fin (Archive.count 3)) (c : ChartData) (h : c.verified k.val = true)
    (rows : ℕ) (raw : ℕ → List ℕ)
    (published : ∀ a : Fin rows, ∀ {n : ℕ} {i j : Point → Fin n},
      LowStarChart.Pattern i j (raw a.val) → ∀ f : Word n → Four →ₗ[Bit] Bit,
      GraphRelabel.High i j f → VisibleCensus.Listed i j)
    (searched : c.search rows raw = true) : Checked (Archive.basis 3 k.val) := by
  simp only [ChartData.verified, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨words, cover⟩, positions⟩, columns⟩, lower⟩, costs⟩ := h
  have atWord (x : Code 7) := List.all_eq_true.mp words x (List.mem_finRange x)
  have edge (e : Fin 15) : c.columns e = RankThreeMasks.edgeValues k.val e :=
    of_decide_eq_true (List.all_eq_true.mp columns e (List.mem_finRange e))
  have place (v : ℕ) (a : Entry) (ha : a ∈ c.slot v) : a.2 = c.index a.1 := by
    by_cases hv : v < 15
    · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp positions v (List.mem_range.mpr hv)) a ha)
    · simp [ChartData.slot, hv] at ha
  have rk := Archive.dims3 k.val (Nat.zero_le _) k.isLt
  intro ambient left right distinct odd im selector large
  refine chart k c.word c.index (fun x => by
    rw [beq_iff_eq.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (atWord x)).1).1]
    exact field_read _ _) (fun _ => Nat.mod_lt _ (by decide))
    (fun x => beq_iff_eq.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (atWord x)).1).2)
    (fun v => (c.slot v).map Prod.fst) cover c.full (fun x hx => by
      have hfull := (Bool.and_eq_true_iff.mp (atWord x)).2
      simpa [hx] using hfull) c.lower ?_ c.paid (signedLookup c.signed rows raw) ?_ ?_ ?_ left right distinct odd im selector large
  · rw [lookup_eq, ←Packed.cost_value] at lower
    rw [PhysicalLeaderMass.packed_mass rk]
    exact_mod_cast lower
  · intro m yes n i j rep image f
    apply rejects_of_lookup c.columns edge c.groups.size c.group _ c.unsigned m yes rep image
      (Archive.dim_of_rank rk) f
    intro z hz
    have paid := Array.all_eq_true'.mp costs _ (Array.getElem_mem hz)
    simpa [ChartData.group, Array.getElem?_eq_getElem hz] using paid
  · intro s yes n i j pat f high
    obtain ⟨a, ha⟩ := signed_lookup yes
    exact published a (ha.symm ▸ pat) f high
  · exact covers_of_descend c.slot c.index place c.full c.lower c.paid
      (signedLookup c.signed rows raw) searched

end Levine.RankThreePhysical
