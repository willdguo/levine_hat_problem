import Levine.RankThreePhysicalSpan
import Levine.PhysicalMaskRanks
import Levine.PhysicalChartRanks

/-! Three necessary tests on an exact physical cut mask. It must project
onto the prescribed quotient, it must omit the all-edge cut of a bipartite
graph, and its dimension must satisfy the strict distance estimate. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace Quotient QuotientBridge PhysicalCutMasks SpaceCensus
open GraphicMinor.Codes (Code vector word)
open RankSeven.Ambient (packed tail join)

def fullProjection (m : ℕ) := (List.finRange 8).all fun z =>
  ((m >>> (16*z.val)) % 65536) != 0

private theorem high_bits : ∀ x : Code 7, (word (tail (vector x))).val = x.val / 16 := by
  decide +kernel

private theorem block_has {m : ℕ} (x : Code 7) (active : m.testBit x.val = true) :
    (m >>> (16*(x.val / 16))) % 65536 ≠ 0 := by
  intro h
  have b := congrArg (fun z : ℕ => z.testBit (x.val % 16)) h
  change ((m >>> (16*(x.val / 16))) % 2^16).testBit (x.val%16) = _ at b
  rw [Nat.testBit_mod_two_pow, decide_eq_true (Nat.mod_lt _ (by decide : 0 < 16)),
    Bool.true_and, Nat.testBit_shiftRight] at b
  rw [show 16*(x.val/16)+x.val%16=x.val by omega, active] at b
  simp at b

theorem projects {k m n : ℕ} {i j : Point → Fin n} (rep : Represents 3 k m i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 3 k))
    (rank : Module.finrank Bit (decode (Archive.basis 3 k)) = 3) :
    fullProjection m = true := by
  apply List.all_eq_true.mpr
  intro z _
  let T := RankSeven.Ambient.physicalSpace (r := 3) (k := k) (LinearMap.range (cutMap i j))
  have covered := RankSeven.Ambient.covers i j image rank
  have target : join 0 (vector z) ∈ T ⊔ LinearMap.range (RankSeven.Ambient.formal 3) := by
    rw [show T ⊔ _ = ⊤ from covered]
    trivial
  obtain ⟨u, hu, _, ⟨a, rfl⟩, eq⟩ := Submodule.mem_sup.mp target
  have t := congrArg (tail (r := 3)) eq
  change tail u + tail (join a 0) = tail (join 0 (vector z)) at t
  rw [RankSeven.Ambient.tail_join, add_zero, RankSeven.Ambient.tail_join] at t
  let x := word u
  have hx : vector x = u := GraphicMinor.Codes.vector_word _
  have active := (rep x).mpr (hx.symm ▸ hu)
  have coord : x.val/16 = z.val := by
    rw [← high_bits, hx, t, GraphicMinor.Codes.word_vector]
  exact bne_iff_ne.mpr (coord ▸ block_has x active)

theorem no_full {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (odd : ArchivePhysical.IsOdd i j) (x : Code (r+4)) (active : m.testBit x.val = true) :
    packed r k (vector x) ≠ GradientMask.signBits 32767 := by
  intro eq
  obtain ⟨u, hu⟩ := (rep x).mp active
  have allEdges : GradientMask.signBits 32767 = fun _ => (1 : Bit) := by decide +kernel
  apply odd
  refine ⟨fun a => decide (u a ≠ 0), fun v => ?_⟩
  have hv := congrFun (hu.trans (eq.trans allEdges)) v
  change u (i v) + u (j v) = 1 at hv
  exact (by decide : ∀ a b : Bit, a+b=1 → decide (a≠0) ≠ decide (b≠0)) _ _ hv

def size (m : ℕ) := ((List.finRange 128).filter fun x => m.testBit x.val).length

private theorem card_members (m : ℕ) : Fintype.card (Members 3 m) = size m := by
  rw [Fintype.card_subtype]
  unfold size
  rw [← List.toFinset_card_of_nodup ((List.nodup_finRange _).filter _), List.toFinset_filter,
    List.toFinset_finRange]
  apply congrArg Finset.card
  ext x
  simp

open private high_allowed from Levine.PhysicalMaskRanks

theorem dimension_allowed {k m n : ℕ} {i j : Point → Fin n} (rep : Represents 3 k m i j)
    (distinct : ∀ a, i a ≠ j a) (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 3 k))
    (rank : Module.finrank Bit (decode (Archive.basis 3 k)) = 3) (lower : ℕ)
    (enough : (lower : ℤ) ≤ mass (decode (Archive.basis 3 k)))
    (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    PhysicalMaskRanks.allowed 3 lower (size m).log2 = true := by
  classical
  have card := Fintype.card_congr (cuts rep image rank)
  rw [card_members, Module.card_eq_pow_finrank (K := Bit), show Fintype.card Bit = 2 by decide] at card
  rw [card, Nat.log2_two_pow]
  exact high_allowed i j distinct odd image rank lower enough f high

end Levine.RankThreePhysical
