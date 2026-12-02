import Levine.CorePair

/-! The product may use hats absent from both component graphs. Include
all sixteen of its endpoints before counting sign assignments. -/

namespace Levine.CorePrices

open Anchor CutSpace FiniteGame OldProfile SevenProduct
open scoped BigOperators Classical

theorem product_placement {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {k l : Fin 10} (A : Chart hn g T y k) (B : Chart hn g T z l) :
    ∃ m ≤ (coreScreen k).size + (coreScreen l).size + 16, ∃ (e : Fin m ↪ Fin n)
      (a : Fin (coreScreen k).size → Fin m) (b : Fin (coreScreen l).size → Fin m)
      (pairs : Square → Fin m × Fin m),
      (∀ t,e (a t)=A.hats t) ∧ (∀ t,e (b t)=B.hats t) ∧ ∀ u,
        e (pairs u).1 = CutSpace.head hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)) ∧
        e (pairs u).2 = CutSpace.tail hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)) := by
  let f : (Fin (coreScreen k).size ⊕ Fin (coreScreen l).size) ⊕ (Square ⊕ Square) → Fin n :=
    Sum.elim (Sum.elim A.hats B.hats) (Sum.elim
      (fun u => CutSpace.head hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)))
      (fun u => CutSpace.tail hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u))))
  obtain ⟨m,hm,e,r,hr⟩ := SevenProduct.compress f
  refine ⟨m,by simpa [Square] using hm,e,fun i => r (.inl (.inl i)),fun j => r (.inl (.inr j)),
    fun u => (r (.inr (.inl u)),r (.inr (.inr u))),fun i => hr (.inl (.inl i)),
    fun j => hr (.inl (.inr j)),fun u => ⟨hr (.inr (.inl u)),hr (.inr (.inr u))⟩⟩

private theorem divide_mean {m : ℕ} {x : ℝ} {d : ℕ} (positive : 0<d) (p : Word m → ℤ)
    (h : (d:ℝ)*x ≤ Product.mean (Word m) (fun w => (p w:ℝ))) :
    x ≤ Product.mean (Word m) (fun w => (p w:ℝ)/d) := by
  rw [mean_expect,Fintype.expect_eq_sum_div_card,←Finset.sum_div,div_right_comm,
    ←Fintype.expect_eq_sum_div_card,←mean_expect,le_div_iff₀ (by exact_mod_cast positive : (0:ℝ)<d)]
  simpa only [mul_comm x] using h

noncomputable def product_certificate {m n : ℕ} {hn : 0<n} {g : Strategy n}
    {T : Three →ₗ[Bit] Observations n} {y z : Observations n} {k l : Fin 10}
    (A : Chart hn g T y k) (B : Chart hn g T z l) (p : Dual k) (q : Dual l)
    (hT : Maximizes (halfRange hn g) T) (e : Fin m ↪ Fin n)
    (a : Fin (coreScreen k).size → Fin m) (b : Fin (coreScreen l).size → Fin m)
    (ha : ∀ t,e (a t)=A.hats t) (hb : ∀ t,e (b t)=B.hats t)
    (v : Pricing m) (edges : v.PhysicalEdges e hn g T y z)
    (test : v.Passes (q.m.normalWeight*p.m.normalWeight)
      (fun x s => (q.m.normalWeight:ℤ)*p.readScore (Gauge.ofChange A.change) a x s)
      (fun x s => (p.m.normalWeight:ℤ)*q.readScore (Gauge.ofChange B.change) b x s)) :
    JointCertificate hn g T y z := by
  have positive := Nat.mul_pos q.positive p.positive
  apply v.certificate e hn g T y z edges positive _ _ _ _ test
  · apply divide_mean positive
    simpa only [Int.cast_mul] using A.scaled_row p hT e a ha q.m.normalWeight
  · apply divide_mean positive
    simpa only [Int.cast_mul,Nat.mul_comm q.m.normalWeight p.m.normalWeight] using
      B.scaled_row q hT e b hb p.m.normalWeight

end Levine.CorePrices
