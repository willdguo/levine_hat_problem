import Levine.RankThreeLayoutData
import Levine.RankThreeLayoutFlatSearch

/-! A chart record may omit a partial search branch once its closed-edge set
fails the certified closure test. Every possible endpoint layout still
receives a cut-space or signed certificate. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace FiniteGame QuotientBridge PhysicalCutMasks SpaceCensus PhysicalChartRanks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (packed)
open private lookupCost lookup_eq from Levine.RankFiveMass
open private stars_actual from Levine.PhysicalCutMaskStars
open private partition_sound from Levine.RankThreeLayoutSearch

def ChartData.flatSearch (c : ChartData) (table rows : ℕ) (raw : ℕ → List ℕ) :=
  flatDescend table c.slot (fastLeaf c.full c.lower c.paid (signedLookup c.signed rows raw)) 30 0 0 15 0 [] 1

theorem ChartData.checkedFlat (k : Fin (Archive.count 3)) (c : ChartData) (h : c.verified k.val=true)
    (table : ℕ) (safe : LayoutClosure.Sound (allWords c.word) table)
    (rows : ℕ) (raw : ℕ → List ℕ)
    (published : ∀ a : Fin rows, ∀ {n : ℕ} {i j : Point → Fin n},
      LowStarChart.Pattern i j (raw a.val) → ∀ f : Word n → Four →ₗ[Bit] Bit,
      GraphRelabel.High i j f → VisibleCensus.Listed i j)
    (searched : c.flatSearch table rows raw = true) : Checked (Archive.basis 3 k.val) := by
  simp only [ChartData.verified, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨words, cover⟩, positions⟩, columns⟩, lower⟩, costs⟩ := h
  have atWord (x : Code 7) := List.all_eq_true.mp words x (List.mem_finRange x)
  have reads (x : Code 7) : GradientMask.signBits (c.word x) = packed 3 k.val (vector x) := by
    rw [beq_iff_eq.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (atWord x)).1).1]
    exact field_read _ _
  have inverse (x : Code 7) : c.index (c.word x) = x :=
    beq_iff_eq.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (atWord x)).1).2
  have edge (e : Fin 15) : c.columns e = RankThreeMasks.edgeValues k.val e :=
    of_decide_eq_true (List.all_eq_true.mp columns e (List.mem_finRange e))
  have place (v : ℕ) (a : Entry) (ha : a ∈ c.slot v) : a.2 = c.index a.1 := by
    by_cases hv : v < 15
    · exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp positions v (List.mem_range.mpr hv)) a ha)
    · simp [ChartData.slot, hv] at ha
  have rk := Archive.dims3 k.val (Nat.zero_le _) k.isLt
  have rank := Archive.dim_of_rank rk
  have massBound : (c.lower : ℤ) ≤ mass (decode (Archive.basis 3 k.val)) := by
    rw [lookup_eq, ←Packed.cost_value] at lower
    rw [PhysicalLeaderMass.packed_mass rk]
    exact_mod_cast lower
  intro n i j distinct odd image f high
  obtain ⟨_, prior, _, rep⟩ := actual i j (direct 3) (direct_columns 3) image rank
  have tags (a : Fin n) : ∃ t ∈ allWords c.word, ∀ v : Fin 15, t.testBit v.val =
      (decide (a = i (numbered v)) != decide (a = j (numbered v))) := by
    obtain ⟨t, ht, correct⟩ := stars_actual rep image rank c.word reads a
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp ht
    exact ⟨c.word x, List.mem_map_of_mem (List.mem_finRange x), correct⟩
  obtain ⟨s, yes, members, ⟨pattern⟩⟩ := LayoutClosure.physical i j distinct (allWords c.word)
    (fun t ht => by obtain ⟨x, _, rfl⟩ := List.mem_map.mp ht; exact Nat.mod_lt _ (by decide))
    tags (fun v => (c.slot v).map Prod.fst) (fun _ ht _ hv hit floor => partition_sound cover ht hv hit floor)
    table safe _ (covers_of_flatDescend table c.slot c.index place c.full c.lower c.paid
      (signedLookup c.signed rows raw) searched)
  have back : (s.map c.index).map c.word = s := by
    rw [List.map_map]
    calc
      _ = s.map id := List.map_congr_left (fun t ht => by
        obtain ⟨x, _, rfl⟩ := List.mem_map.mp (members t ht)
        exact congrArg c.word (inverse x))
      _ = s := List.map_id s
  let m := cutMask (s.map c.index)
  have represented : Represents 3 k.val m i j :=
    represents _ c.word reads (back.symm ▸ pattern) rank
  simp only [accepts, Bool.or_eq_true, Bool.not_eq_true'] at yes
  rcases yes with (((proj | bi) | dim) | charge) | leaf
  · have impossible := proj.symm.trans (projects represented image rank)
    exact Bool.noConfusion impossible
  · obtain ⟨x, hx, active⟩ := (Option.any_eq_true _ _).mp bi
    have allEdges : c.word x = 32767 := by simpa [hx] using (Bool.and_eq_true_iff.mp (atWord x)).2
    exact (no_full represented odd x active ((reads x).symm.trans (congrArg _ allEdges))).elim
  · have impossible := dim.symm.trans (dimension_allowed represented distinct odd image rank c.lower massBound f high)
    exact Bool.noConfusion impossible
  · exfalso
    apply rejects_of_lookup c.columns edge c.groups.size c.group _ c.unsigned m charge represented image rank f high
    intro z hz
    have paid := Array.all_eq_true'.mp costs _ (Array.getElem_mem hz)
    simpa [ChartData.group, Array.getElem?_eq_getElem hz] using paid
  · obtain ⟨a, ha⟩ := signed_lookup leaf
    exact published a (ha.symm ▸ pattern) f high

end Levine.RankThreePhysical
