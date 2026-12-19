import Levine.LocalDoublePolarSum
import Levine.WeightedStarCount

/-! Signed edge weights can exclude a physical space after removing
a few impossible vertex stars. We count vertices with multiplicity.
In particular, an edge in a component of order two still contributes
twice, even if its weight is negative. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask Finset FiniteGame
open SpaceCensus PhysicalCutMasks GraphReduction RankSeven
open private total_members from Levine.PhysicalCutMaskBatch
open scoped BigOperators

structure VertexPrice where
  weights : Fin 15 → ℤ
  floor : ℕ
  dimension : ℕ

namespace VertexPrice

variable {r k m n : ℕ} {i j : Point → Fin n}

def degree (w : VertexPrice) (c : ℕ) :=
  (List.ofFn (fun v : Fin 15 => if c.testBit v.val then w.weights v else 0)).sum

private def size (r m : ℕ) :=
  (List.ofFn (fun x : Cells r => switch m x.val)).sum

def test (w : VertexPrice) (r k m : ℕ) (screen : Cells r → Bool) : Bool :=
  decide (2 * (List.ofFn w.weights).sum < (w.floor : ℤ) * ((w.dimension : ℤ)+1)) &&
  decide ((2 : ℤ)^w.dimension ≤ size r m) &&
  (List.finRange (2^(r+4))).all fun x =>
    !m.testBit x.val || cachedField k x == 0 || screen x ||
      decide ((w.floor : ℤ) ≤ w.degree (cachedField k x))

private def value (w : VertexPrice) (c : Point → Bit) :=
  ∑ v, w.weights v * indicator (bits c (numbered v))

private theorem degree_read (w : VertexPrice) (c : ℕ) :
    w.degree c = w.value (signBits c) := by
  rw [degree,List.sum_ofFn,value]
  apply sum_congr rfl
  intro v _
  simp only [bits,signBits,cutBits,numbered.symm_apply_apply]
  cases c.testBit v.val <;> simp [indicator]

private theorem size_read (r m : ℕ) :
    size r m = (Fintype.card (Members r m) : ℤ) := by
  have h := total_members m (fun _ : Cells r => (1 : ℤ))
  simpa only [size,List.sum_ofFn,total,one_mul,sum_const,card_univ,nsmul_eq_mul,mul_one] using h

private theorem budget (w : VertexPrice) (distinct : ∀ v, i v ≠ j v) :
    ∑ a, w.value (star i j a) = 2 * (∑ v, w.weights v) := by
  have two (v : Fin 15) : ∑ a, indicator (bits (star i j a) (numbered v)) = 2 := by
    change ∑ a, indicator (bits (cutMap i j (vertex a)) (numbered v)) = 2
    simpa only [weightOn,sum_singleton,card_singleton,Nat.cast_one,mul_one]
      using star_handshake i j distinct {numbered v}
  simp only [value]
  rw [sum_comm]
  simp only [← mul_sum, two]
  rw [← sum_mul, mul_comm]

private theorem count (w : VertexPrice) (distinct : ∀ v, i v ≠ j v)
    (odd : ArchivePhysical.IsOdd i j)
    (per : ∀ a, star i j a ≠ 0 → (w.floor : ℤ) ≤ w.value (star i j a)) :
    (w.floor : ℤ) * ((Module.finrank Bit (LinearMap.range (cutMap i j)) : ℤ)+1)
      ≤ 2 * (∑ v, w.weights v) := by
  classical
  let V := univ.filter (fun a => star i j a ≠ 0)
  have sub : stars i j ⊆ V.image (star i j) := by
    intro c hc
    obtain ⟨nz,mem⟩ := mem_erase.mp hc
    obtain ⟨a,ha,rfl⟩ := mem_image.mp mem
    exact mem_image.mpr ⟨a,mem_filter.mpr ⟨ha,nz⟩,rfl⟩
  have low := (stars_card i j distinct odd).trans ((card_le_card sub).trans card_image_le)
  have card : ((Module.finrank Bit (LinearMap.range (cutMap i j)) : ℕ) : ℤ)+1 ≤ V.card := by
    exact_mod_cast low
  have each (a : Fin n) (_ : a ∈ univ) :
      (if star i j a ≠ 0 then (w.floor : ℤ) else 0) ≤ w.value (star i j a) := by
    split
    · exact per a ‹_›
    · have z : star i j a = 0 := not_ne_iff.mp ‹_›
      simp [z,value,bits,indicator]
  have h := sum_le_sum each
  rw [← sum_filter,sum_const,nsmul_eq_mul,mul_comm,budget w distinct] at h
  exact (mul_le_mul_of_nonneg_left card (Nat.cast_nonneg w.floor)).trans h

set_option maxHeartbeats 1500000 in
theorem excludes (w : VertexPrice) (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (distinct : ∀ v, i v ≠ j v) (odd : ArchivePhysical.IsOdd i j)
    (screen : Cells r → Bool) (ok : w.test r k m screen = true)
    (unpaid : ∀ x : Cells r, m.testBit x.val = true → screen x = true → ∀ a : Fin n,
      signBits (cachedField k x) = cutMap i j (Pi.single a 1) →
      cutMap i j (Pi.single a 1) ≠ 0 → False) : False := by
  classical
  rw [test,Bool.and_eq_true,Bool.and_eq_true,decide_eq_true_eq,decide_eq_true_eq,
      List.sum_ofFn,size_read,List.all_eq_true] at ok
  obtain ⟨⟨strict,dim⟩,each⟩ := ok
  let e := PhysicalCutMasks.cuts rep chart rank
  rw [Fintype.card_congr e,Module.card_eq_pow_finrank (K:=Bit),
      show Fintype.card Bit=2 by decide] at dim
  have lower : w.dimension ≤ Module.finrank Bit (LinearMap.range (cutMap i j)) := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    exact_mod_cast dim
  have lower' : (w.dimension : ℤ)+1 ≤
      (Module.finrank Bit (LinearMap.range (cutMap i j)) : ℤ)+1 := by exact_mod_cast Nat.add_le_add_right lower 1
  apply (not_le_of_gt strict)
  refine (mul_le_mul_of_nonneg_left lower' (Nat.cast_nonneg _)).trans (count w distinct odd ?_)
  intro a nz
  have single : vertex a = Pi.single a (1 : Bit) := by
    funext b
    simp [vertex,Pi.single_apply,eq_comm]
  rw [RankSeven.star,single] at nz ⊢
  let c : LinearMap.range (cutMap i j) := ⟨_,Pi.single a 1,rfl⟩
  let x := e.symm c
  have eq : signBits (cachedField k x.val) = cutMap i j (Pi.single a 1) := by
    rw [cachedField_eq,field_read]
    exact congrArg Subtype.val (e.apply_symm_apply c)
  have active : cachedField k x.val ≠ 0 := by
    intro z
    apply nz
    rw [←eq,z]
    funext v
    simp [signBits,cutBits]
  have valid := each x.val (List.mem_finRange _)
  have off : screen x.val ≠ true := fun h => unpaid _ x.property h a eq nz
  rw [←eq,←degree_read]
  simpa [x.property,active,off] using valid

end VertexPrice
end Levine.LocalDoubleCut.Polar
