import Levine.RankThreeLayoutEligibility
import Levine.PhysicalCutMaskStars
import Levine.PhysicalPrefixSearch

/-! An exhaustive double-cover search for a rank-three chart. Each
incident ambient hat contributes one vertex star, so equal stars must
remain separate entries in a layout. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace FiniteGame QuotientBridge PhysicalCutMasks SpaceCensus PhysicalChartRanks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (packed)
open private stars_actual from Levine.PhysicalCutMaskStars

def allWords (word : Code 7 → ℕ) := (List.finRange 128).map word

def partition (word : Code 7 → ℕ) (slots : ℕ → List ℕ) := (List.finRange 128).all fun x =>
  (List.range 15).all fun v =>
    !(word x).testBit v || ((word x &&& (2^v-1)) != 0) || (slots v).contains (word x)

private theorem partition_sound {word : Code 7 → ℕ} {slots : ℕ → List ℕ}
    (ok : partition word slots = true) {t : ℕ} (h : t ∈ allWords word) {v : ℕ} (hv : v < 15)
    (hit : t.testBit v = true) (floor : t &&& (2^v-1) = 0) : t ∈ slots v := by
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp h
  have slot := List.all_eq_true.mp (List.all_eq_true.mp ok x hx) v (List.mem_range.mpr hv)
  simpa [hit, floor] using slot

def accepts (index : ℕ → Code 7) (full : Option (Code 7)) (lower : ℕ)
    (paid : ℕ → Bool) (signed : List ℕ → Bool) (s : List ℕ) :=
  let m := cutMask (s.map index)
  !fullProjection m || full.any (fun x => m.testBit x.val) ||
    !PhysicalMaskRanks.allowed 3 lower (size m).log2 || paid m || signed s

/-- A closed proof for the numerical search, the unsigned cut-space
prices and the signed layouts suffices for every physical realization
of the quotient. No bound on the ambient number of hats is imposed. -/
theorem chart (k : Fin (Archive.count 3)) (word : Code 7 → ℕ) (index : ℕ → Code 7)
    (read : ∀ x, GradientMask.signBits (word x) = packed 3 k.val (vector x))
    (small : ∀ x, word x < 2^15) (inverse : ∀ x, index (word x) = x)
    (slots : ℕ → List ℕ) (covers : partition word slots = true)
    (full : Option (Code 7)) (allEdges : ∀ x, full = some x → word x = 32767) (lower : ℕ)
    (enough : (lower : ℤ) ≤ mass (decode (Archive.basis 3 k.val)))
    (paid : ℕ → Bool) (signed : List ℕ → Bool)
    (unsignedProof : ∀ m, paid m = true → ∀ {n : ℕ} {i j : Point → Fin n},
      Represents 3 k.val m i j →
      LinearMap.range (projected i j) = decode (Archive.basis 3 k.val) →
      ∀ f : Word n → Four →ₗ[Bit] Bit, ¬GraphRelabel.High i j f)
    (signedProof : ∀ s, signed s = true → ∀ {n : ℕ} {i j : Point → Fin n},
      LowStarChart.Pattern i j s → ∀ f : Word n → Four →ₗ[Bit] Bit,
        GraphRelabel.High i j f → VisibleCensus.Listed i j)
    (searched : PhysicalPrefixSearch.visit slots (fun _ _ _ => false)
      (accepts index full lower paid signed) 30 0 0 15 0 [] = true) :
    Checked (Archive.basis 3 k.val) := by
  intro n i j distinct odd image f high
  have rank := Archive.dim_of_rank (Archive.dims3 k.val (Nat.zero_le _) k.isLt)
  obtain ⟨_, m, _, rep⟩ := actual i j (direct 3) (direct_columns 3) image rank
  have tags (a : Fin n) : ∃ t ∈ allWords word, ∀ v : Fin 15, t.testBit v.val =
      (decide (a = i (numbered v)) != decide (a = j (numbered v))) := by
    obtain ⟨t, ht, correct⟩ := stars_actual rep image rank word read a
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp ht
    exact ⟨word x, List.mem_map_of_mem (List.mem_finRange x), correct⟩
  obtain ⟨s, ok, members, ⟨pattern⟩⟩ := PhysicalPrefixSearch.physical i j distinct (allWords word)
    (fun t ht => by obtain ⟨x, _, rfl⟩ := List.mem_map.mp ht; exact small x) tags slots
    (fun _ ht _ hv hit floor => partition_sound covers ht hv hit floor) _ _ searched
  rcases ok with yes | ⟨_, _, _, _, h, _⟩
  · have back : (s.map index).map word = s := by
      rw [List.map_map]
      calc
        _ = s.map id := List.map_congr_left (fun t ht => by
          obtain ⟨x, _, rfl⟩ := List.mem_map.mp (members t ht)
          exact congrArg word (inverse x))
        _ = s := List.map_id s
    let mask := cutMask (s.map index)
    have represented : Represents 3 k.val mask i j :=
      represents (s.map index) word read (back.symm ▸ pattern) rank
    simp only [accepts, Bool.or_eq_true, Bool.not_eq_true'] at yes
    rcases yes with (((proj | bi) | dim) | charge) | leaf
    · have impossible := proj.symm.trans (projects represented image rank)
      contradiction
    · obtain ⟨x, hx, active⟩ := (Option.any_eq_true _ _).mp bi
      exact (no_full represented odd x active ((read x).symm.trans (congrArg _ (allEdges x hx)))).elim
    · have impossible := dim.symm.trans (dimension_allowed represented distinct odd image rank lower enough f high)
      contradiction
    · exact (unsignedProof mask charge represented image f high).elim
    · exact signedProof s leaf pattern f high
  · contradiction

end Levine.RankThreePhysical
