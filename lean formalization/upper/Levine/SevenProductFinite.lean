import Levine.AnchorPriceRival
import Levine.TriangleCoordinates
import Levine.ProductPhysical

/-! Exact support tests for two diagrams sharing an old three-dimensional space.
The thirty-two states are the eight old frequencies and two independent fourth bits.
All scores in the tests have a common positive integer denominator. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

abbrev Code := Fin 16
abbrev State := Fin 32
abbrev Square := Fin 8

def first (i : State) : Code := ⟨i.val % 16, Nat.mod_lt _ (by decide)⟩

def second (i : State) : Code :=
  ⟨i.val % 8 + 8 * (i.val / 16), (by decide :
    ∀ i : State, i.val % 8 + 8 * (i.val / 16) < 16) i⟩

theorem states_complete (a b : Product.Label) (h : Product.Compatible a b) :
    ∃ i : State, Triangle.decode (first i) = a ∧ Triangle.decode (second i) = b := by
  obtain ⟨r, hr⟩ := (⟨SevenPhysical.label a, Triangle.decode_label a⟩ :
    ∃ r : Code, Triangle.decode r = a)
  obtain ⟨s, hs⟩ := (⟨SevenPhysical.label b, Triangle.decode_label b⟩ :
    ∃ s : Code, Triangle.decode s = b)
  subst a
  subst b
  have same : r.val % 8 = s.val % 8 := by
    exact (by decide : ∀ r s : Code,
      (∀ u : Three, Triangle.decode r (u,0) = Triangle.decode s (u,0)) →
      r.val % 8 = s.val % 8) r s h
  obtain ⟨i, hi, hj⟩ := (by decide : ∀ r s : Code, r.val%8 = s.val%8 →
    ∃ i : State, first i=r ∧ second i=s) r s same
  exact ⟨i,congrArg _ hi,congrArg _ hj⟩

def phase (u : Square) (i : State) : ℤ :=
  if SevenHat.oddDot (first i).val (u.val+8) != (second i).val.testBit 3 then -1 else 1

theorem phase_eq : ∀ u i, phase u i = Product.productSign (Triangle.decode (first i))
    (Triangle.decode (second i)) (AnchorPrice.threeEquiv u) := by decide

def restrict {m n : ℕ} (e : Fin m ↪ Fin n) (x : Word n) : Word m := fun j => x (e j)

theorem mean_expect {X : Type*} [Fintype X] (f : X → ℝ) :
    Product.mean X f = 𝔼 x, f x := by
  rw [Product.mean_apply,Fintype.expect_eq_sum_div_card,div_eq_inv_mul]

theorem mean_visible {m n : ℕ} (e : Fin m ↪ Fin n) (f : Word m → ℝ) :
    Product.mean (Word n) (fun x => f (restrict e x)) = Product.mean (Word m) f := by
  rw [mean_expect,mean_expect]
  have H := Fintype.expect_equiv (ObservedHats.split e) (fun x => f (restrict e x))
    (fun z => f z.1) (fun _ => rfl)
  rw [H]
  simp only [Fintype.expect_eq_sum_div_card,Fintype.sum_prod_type,Finset.sum_const,
    Finset.card_univ,nsmul_eq_mul,← Finset.mul_sum,Fintype.card_prod,Nat.cast_mul]
  field_simp [Fintype.card_ne_zero]

def inputCount (m : ℕ) : ℕ := 2^m

theorem card_words (m : ℕ) : Fintype.card (Word m) = inputCount m := by
  simp [Word,inputCount]

def jointTop {m : ℕ} (p q : Word m → Code → ℤ) (w : Word m) : ℤ :=
  univ.sup' univ_nonempty fun i : State => p w (first i) + q w (second i)

/-- The finite test for ruling out simultaneous exteriors strictly above 16/5. -/
def Incompatible {m : ℕ} (d : ℕ) (p q : Word m → Code → ℤ) : Prop :=
  5 * (∑ w, jointTop p q w) ≤ 32 * (d : ℤ) * inputCount m

instance {m : ℕ} (d : ℕ) (p q : Word m → Code → ℤ) :
    Decidable (Incompatible d p q) := inferInstanceAs (Decidable (_ ≤ (_ : ℤ)))

theorem exclude {m n : ℕ} (e : Fin m ↪ Fin n) {d : ℕ} (hd : 0<d)
    {p q : Word m → Code → ℤ} (test : Incompatible d p q)
    (a b : Word n → Product.Label) (common : ∀ x, Product.Compatible (a x) (b x))
    {Y Z : ℝ}
    (hp : (d:ℝ)*Y ≤ Product.mean (Word n) (fun x => (p (restrict e x) (SevenPhysical.label (a x)):ℝ)))
    (hq : (d:ℝ)*Z ≤ Product.mean (Word n) (fun x => (q (restrict e x) (SevenPhysical.label (b x)):ℝ))) :
    Y ≤ 16/5 ∨ Z ≤ 16/5 := by
  have label_decode (r : Code) : SevenPhysical.label (Triangle.decode r)=r :=
    Triangle.decode_injective (Triangle.decode_label _)
  have mx (x : Word n) : p (restrict e x) (SevenPhysical.label (a x)) +
      q (restrict e x) (SevenPhysical.label (b x)) ≤ jointTop p q (restrict e x) := by
    obtain ⟨i, hi, hj⟩ := states_complete _ _ (common x)
    rw [← hi, ← hj, label_decode, label_decode]
    exact Finset.le_sup' (f := fun i : State =>
      p (restrict e x) (first i) + q (restrict e x) (second i)) (mem_univ i)
  have hmean := Product.mean_mono (f := (fun x => (p (restrict e x) (SevenPhysical.label (a x)):ℝ)) +
    (fun x => (q (restrict e x) (SevenPhysical.label (b x)):ℝ)))
    (g := fun x => (jointTop p q (restrict e x) : ℝ)) (fun x => by
      simp only [Pi.add_apply]
      exact_mod_cast (mx x))
  rw [map_add,mean_visible e (fun w => (jointTop p q w : ℝ)),
    Product.mean_apply (fun w => (jointTop p q w : ℝ)),card_words] at hmean
  have ht : 5*(∑ w, (jointTop p q w:ℝ)) ≤ 32*(d:ℝ)*(inputCount m:ℝ) := by
    exact_mod_cast test
  have hm : 0 < (inputCount m : ℝ) := by dsimp [inputCount]; positivity
  have bound : (inputCount m : ℝ)⁻¹ * (∑ w, (jointTop p q w:ℝ)) ≤ 32*d/5 := by
    rw [← div_eq_inv_mul,div_le_iff₀ hm]
    linarith
  have comb := (add_le_add hp hq).trans (hmean.trans bound)
  have hd' : 0 < (d:ℝ) := by exact_mod_cast hd
  by_contra! both
  have h1 := mul_lt_mul_of_pos_left both.1 hd'
  have h2 := mul_lt_mul_of_pos_left both.2 hd'
  linarith

end Levine.SevenProduct
