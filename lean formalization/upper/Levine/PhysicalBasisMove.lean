import Levine.PhysicalBasis

/-! From a represented binary cut mask, verify a systematic basis after
an invertible change of the four formal coordinates. -/
namespace Levine.PhysicalBasis

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry
open GraphRelabel GradientMask PhysicalCutMasks SpaceCensus
open PhysicalMinorReceipt.Witness
open private covered_bit from Levine.PhysicalMinorPacked

def readsForm {r d : ℕ} (k m : ℕ) (b : Form d) (p : Move) (xs : Fin d → Cells r) : Bool :=
  decide (∀ t, m.testBit (xs t).val = true) &&
  decide (∀ t (j : Fin 15), (b.rows t).testBit j.val = (field k (xs t)).testBit (p j).val) &&
  ((m &&& touches (chartColumns r k) (List.ofFn (p ∘ b.pivots))) == m) &&
  (field (r:=r) k 0 == 0)

theorem transport {r d n k m : ℕ} {i j : Point → Fin n}
    (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (b : Form d) (valid : b.valid = true) (safe : b.Safe)
    (p : Move) (ok : linear p = true) (xs : Fin d → Cells r)
    (mapped : readsForm k m b p xs = true) (f : Word n → Four →ₗ[Bit] Bit) : ¬ High i j f := by
  intro high
  obtain ⟨e, maps⟩ := realize p ok
  obtain ⟨g, high'⟩ := moved_high e high
  simp only [readsForm, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at mapped
  obtain ⟨⟨⟨active, rows⟩, cover⟩, zero⟩ := mapped
  apply b.rejects valid safe _ _ _ _ g high'
  · intro t
    have mem := (rep _).mp (active t)
    rw [← field_read] at mem
    obtain ⟨x,hx⟩ := mem
    refine ⟨x,?_⟩
    funext v
    obtain ⟨a,rfl⟩ := numbered.surjective v
    change cutMap i j x (points e (numbered a)) = _
    rw [hx, maps a]
    simp only [signBits, cutBits, numbered.symm_apply_apply, rows]
  · rintro _ ⟨x,rfl⟩ none
    let c := cutMap i j x
    have hc : c ∈ LinearMap.range (cutMap i j) := LinearMap.mem_range_self _ x
    let eqv := cuts rep image rank
    let t := eqv.symm ⟨c,hc⟩
    have reads : signBits (field k t.val) = cutMap i j x :=
      (field_read k t.val).trans (congrArg Subtype.val (eqv.apply_symm_apply ⟨c,hc⟩))
    have hit := congrArg (fun w : ℕ => w.testBit t.val.val) cover
    simp only [Nat.testBit_and, t.property, Bool.true_and] at hit
    have eq : t.val = 0 := by
      apply Fin.ext
      apply covered_bit _ _ _ hit
      intro v hv
      obtain ⟨a,rfl⟩ := List.mem_ofFn.mp hv
      rw [chartColumns_read]
      have h := none a
      change cutMap i j x (points e (numbered (b.pivots a))) = 0 at h
      rw [← reads, maps] at h
      simp only [signBits, cutBits, numbered.symm_apply_apply] at h
      change (field k t.val).testBit (p (b.pivots a)).val = false
      cases ht : (field k t.val).testBit (p (b.pivots a)).val <;> simp [ht] at h ⊢
    rw [eq, zero] at reads
    funext v
    change cutMap i j x (points e v) = 0
    rw [← reads]
    simp [signBits, cutBits]

end Levine.PhysicalBasis
