import Levine.SevenProductPhysical

/-! Simultaneous restriction to the hats that occur in two physical charts
and their product; every equality between named hats is retained. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

theorem compress {I : Type*} [Fintype I] {n : ℕ} (f : I → Fin n) :
    ∃ m ≤ Fintype.card I, ∃ (e : Fin m ↪ Fin n) (r : I → Fin m), ∀ i, e (r i)=f i := by
  let s := univ.image f
  let iso := Fintype.equivFin s
  let m := Fintype.card s
  let e : Fin m ↪ Fin n := iso.symm.toEmbedding.trans ⟨Subtype.val,Subtype.val_injective⟩
  let r (i : I) := iso ⟨f i, Finset.mem_image.mpr ⟨i,mem_univ i,rfl⟩⟩
  refine ⟨m, ?_, e, r, fun i => ?_⟩
  · rw [show m=s.card by simp [m]]
    exact Finset.card_image_le.trans_eq Finset.card_univ
  exact congrArg Subtype.val (iso.symm_apply_apply _)

/-- Two seven-hat charts need at most fourteen visible signs for an incompatibility check. -/
theorem charts_overlap {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (A : Chart hn g T y) (B : Chart hn g T z) :
    ∃ m ≤ 14, ∃ (e : Fin m ↪ Fin n) (a b : Fin 7 → Fin m),
      (∀ k, e (a k)=A.hats k) ∧ ∀ k, e (b k)=B.hats k := by
  let f : Fin 7 ⊕ Fin 7 → Fin n := Sum.elim A.hats B.hats
  obtain ⟨m,hm,e,r,hr⟩ := compress f
  exact ⟨m,by simpa using hm,e,r ∘ Sum.inl,r ∘ Sum.inr,fun k => hr (.inl k),fun k => hr (.inr k)⟩

/-- At most thirty hats suffice even when all sixteen product endpoints are
fresh, or when there are ties, repeated endpoints, and cross-chart coincidences. -/
theorem product_overlap {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (A : Chart hn g T y) (B : Chart hn g T z) :
    ∃ m ≤ 30, ∃ (e : Fin m ↪ Fin n) (a b : Fin 7 → Fin m) (pairs : Square → Fin m × Fin m),
      (∀ k, e (a k)=A.hats k) ∧ (∀ k, e (b k)=B.hats k) ∧
        ∀ u, e (pairs u).1 = head hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)) ∧
          e (pairs u).2 = tail hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)) := by
  let f : (Fin 7 ⊕ Fin 7) ⊕ (Square ⊕ Square) → Fin n :=
    Sum.elim (Sum.elim A.hats B.hats) (Sum.elim
      (fun u => head hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)))
      (fun u => tail hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u))))
  obtain ⟨m,hm,e,r,hr⟩ := compress f
  exact ⟨m,by simpa [Square] using hm,e,fun k => r (.inl (.inl k)),fun k => r (.inl (.inr k)),
    fun u => (r (.inr (.inl u)),r (.inr (.inr u))),fun k => hr (.inl (.inl k)),
    fun k => hr (.inl (.inr k)), fun u => ⟨hr (.inr (.inl u)),hr (.inr (.inr u))⟩⟩

end Levine.SevenProduct
