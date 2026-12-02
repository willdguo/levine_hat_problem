import Levine.GraphRelabel
import Levine.SevenPhysical
import Levine.Terminal.Model

/-! Integer exterior prices on a graph with a fixed set of observed hats.
The orientation chooses an order at each edge. The hats outside the
diagram may influence every formal label chosen by the player. -/

namespace Levine.GraphPrice

open Anchor CutSpace QuotientBridge FiniteGame Certificate Finset
open scoped BigOperators Classical

abbrev Slot := Fin 15
abbrev Label := Fin 16

structure Row (k : ℕ) where
  edge : Slot → Fin k × Fin k
  normal : Slot → ℕ
  weight : Slot → ℕ

def Row.normalSum {k : ℕ} (R : Row k) := ∑ t, R.normal t
def Row.weightSum {k : ℕ} (R : Row k) := ∑ v, R.weight v

def Row.correct {k : ℕ} (R : Row k) : Prop :=
  ∀ v, (∑ t, if SevenHat.inside t v then R.normal t else 0) = R.weight v

def Row.realized {k n : ℕ} (R : Row k) (e : Fin k ↪ Fin n)
    (i j : Point → Fin n) (orient : Slot → Bool) : Prop :=
  ∀ v, (i (numbered v),j (numbered v)) =
    if orient v then (e (R.edge v).2,e (R.edge v).1) else (e (R.edge v).1,e (R.edge v).2)

/-- Adding one to a signed edge score leaves a digit from zero to two. -/
def amplitude (a b reverse phase : Bool) : ℕ :=
  if a == b then 1 else if a ^^ reverse ^^ phase then 2 else 0

private theorem amplitude_formula : ∀ a b rev p : Bool,
    (amplitude a b rev p : ℤ) =
      1 + (indicator (if rev then b else a) - indicator (if rev then a else b)) *
        (if p then -1 else 1) := by decide

def Row.score {k : ℕ} (R : Row k) (o : Slot → Bool) (x : Word k) (r : Label) : ℕ :=
  ∑ v, R.weight v * amplitude (x (R.edge v).1) (x (R.edge v).2) (o v)
    (SevenHat.oddDot r.val (v.val+1))

theorem realized_score {k n : ℕ} (R : Row k) (e : Fin k ↪ Fin n)
    (i j : Point → Fin n) (o : Slot → Bool) (hr : R.realized e i j o)
    (f : Word n → Four →ₗ[Bit] Bit) (x : Word n) :
    (R.score o (fun a ↦ x (e a)) (SevenPhysical.label (f x)) : ℤ) =
      R.weightSum + ∑ v, (R.weight v : ℤ)*value i j f x (numbered v) := by
  simp only [Row.score,Row.weightSum,Nat.cast_sum,Nat.cast_mul,amplitude_formula,← sum_add_distrib]
  apply sum_congr rfl
  intro v _
  have h := hr v
  have hp := SevenPhysical.label_sign (f x) v
  dsimp only [value]
  cases hr' : o v <;> simp only [hr',Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at h ⊢ <;>
    rw [h.1,h.2,← hp] <;> ring

theorem high_weighted {k n : ℕ} (R : Row k) (hp : 0 < R.normalSum) (hw : R.correct)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) (H : GraphRelabel.High i j f) :
    16*(wordCount n : ℤ)*R.normalSum <
      5*∑ x, ∑ v, (R.weight v : ℤ)*value i j f x (numbered v) := by
  let z (v : Slot) := ∑ x, value i j f x (numbered v)
  have hf (t : Slot) : 16*(wordCount n : ℤ) < 5*∑ v, if SevenHat.inside t v then z v else 0 := by
    have hh := H (numbered t)
    have hc : ∀ t v : Slot, SevenHat.inside t v = member (numbered t).1 (numbered v) := by decide
    rw [← numbered.sum_comp] at hh
    simpa only [z,hc] using hh
  have hex : ∃ t : Slot, 0 < R.normal t := by
    by_contra! h
    have hz : ∀ t, R.normal t = 0 := fun t ↦ Nat.eq_zero_of_le_zero (h t)
    simp [Row.normalSum,hz] at hp
  obtain ⟨t,ht⟩ := hex
  have hsum := sum_lt_sum (s := (univ : Finset Slot))
    (f := fun t => (R.normal t : ℤ) * (16*(wordCount n : ℤ)))
    (g := fun t => (R.normal t : ℤ) * (5 * ∑ v, if SevenHat.inside t v then z v else 0))
    (fun t _ => mul_le_mul_of_nonneg_left (hf t).le (by positivity))
    ⟨t,mem_univ _,mul_lt_mul_of_pos_left (hf t) (by exact_mod_cast ht)⟩
  rw [← sum_mul] at hsum
  have rightEq : (∑ t, (R.normal t : ℤ) * (5 * ∑ v, if SevenHat.inside t v then z v else 0)) =
      5 * ∑ x, ∑ v, (R.weight v : ℤ) * value i j f x (numbered v) := by
    simp_rw [mul_left_comm (R.normal _ : ℤ) 5]
    have exchange : (∑ x : Word n, ∑ v : Slot, (R.weight v : ℤ)*value i j f x (numbered v)) =
        ∑ v : Slot, ∑ x : Word n, (R.weight v : ℤ)*value i j f x (numbered v) := sum_comm
    rw [← mul_sum, sum_exterior_weights, exchange]
    congr 1
    apply sum_congr rfl
    intro v _
    have hcast : (∑ t, if SevenHat.inside t v then (R.normal t : ℤ) else 0) = R.weight v := by
      exact_mod_cast hw v
    simp [hcast,z,mul_sum]
  rw [rightEq] at hsum
  simpa only [Row.normalSum,Nat.cast_sum,mul_comm (∑ t, (R.normal t : ℤ))] using hsum

theorem lift_sum {k n : ℕ} (e : Fin k ↪ Fin n) (c : Word k → ℤ) :
    (∑ x : Word n, c (fun a ↦ x (e a))) =
    Fintype.card (ObservedHats.Hidden e) * ∑ u, c u := by
  calc
    _ = ∑ p : Word k × ObservedHats.Hidden e, c p.1 := (ObservedHats.split e).sum_comp (fun p => c p.1)
    _ = _ := by simp [Fintype.sum_prod_type,mul_sum]

/-- A bound for the sum of the maxima on visible words is valid for every
strategy on the full collection of hats. -/
theorem not_high_of_caps {k n : ℕ} (R : Row k) (hp : 0 < R.normalSum) (hw : R.correct)
    (o : Slot → Bool) (cap : Word k → ℕ) (hs : ∀ u r, R.score o u r ≤ cap u)
    (hc : 5*(∑ u, cap u) ≤ (16*R.normalSum + 5*R.weightSum)*wordCount k)
    (e : Fin k ↪ Fin n) (i j : Point → Fin n) (hr : R.realized e i j o)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  intro H
  have h := high_weighted R hp hw i j f H
  have localbound (x : Word n) : (R.weightSum : ℤ) + ∑ v, (R.weight v : ℤ)*value i j f x (numbered v) ≤
      (cap (fun a ↦ x (e a)) : ℤ) := by
    rw [← realized_score R e i j o hr f x]
    exact_mod_cast hs (fun a ↦ x (e a)) (SevenPhysical.label (f x))
  have hs := sum_le_sum (s := (univ : Finset (Word n))) (fun x _ => localbound x)
  rw [sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,lift_sum e (fun u => (cap u : ℤ))] at hs
  have hcount : wordCount n = wordCount k * Fintype.card (ObservedHats.Hidden e) := by
    simpa only [wordCount,Fintype.card_prod] using Fintype.card_congr (ObservedHats.split e)
  change (wordCount n : ℤ) * _ + _ ≤ _ at hs
  have hq : (5:ℤ) * ∑ u, (cap u : ℤ) ≤
      (16*(R.normalSum:ℤ) + 5*(R.weightSum:ℤ))*(wordCount k : ℤ) := by exact_mod_cast hc
  have hc' := mul_le_mul_of_nonneg_left hq (show (0:ℤ) ≤ Fintype.card (ObservedHats.Hidden e) by positivity)
  rw [hcount,Nat.cast_mul] at h hs
  linarith only [h,hs,hc']

end Levine.GraphPrice
