import Levine.Quotient.Base
import Mathlib.Tactic.FinCases

/-! A binary Walsh transform together with its finite-sum specification.
The table at each fork is indexed first by the least significant bit. -/

namespace Levine.Quotient

open Levine.Anchor Finset
open scoped BigOperators

def character (b : Bit) : ℤ := if b = 0 then 1 else -1

theorem bit_cases (b : Bit) : b = 0 ∨ b = 1 := by
  fin_cases b
  · exact Or.inl rfl
  · exact Or.inr rfl

@[simp] theorem character_zero : character 0 = 1 := rfl

theorem character_add (b c : Bit) : character (b+c) = character b * character c := by
  fin_cases b <;> fin_cases c <;> decide

def dot {d : ℕ} (a q : Cube d) : Bit := ∑ i, a i * q i

def coefficient {d : ℕ} (f : Cube d → ℤ) (a : Cube d) : ℤ :=
  ∑ q : Cube d, character (dot a q) * f q

theorem dot_cons {d : ℕ} (a q : Cube d) (b c : Bit) :
    dot (Fin.cons b a) (Fin.cons c q) = b*c + dot a q := by
  simp [dot, Fin.sum_univ_succ]

theorem coefficient_cons {d : ℕ} (f : Cube (d+1) → ℤ) (a : Cube d) (b : Bit) :
    coefficient f (Fin.cons b a) =
      coefficient (fun q => f (Fin.cons 0 q)) a +
        character b * coefficient (fun q => f (Fin.cons 1 q)) a := by
  have hb : (univ : Finset Bit) = {0,1} := by decide
  let e := Fin.consEquiv (fun _ : Fin (d+1) => Bit)
  have he := Equiv.sum_comp e (fun q => character (dot (Fin.cons b a) q) * f q)
  rw [Fintype.sum_prod_type] at he
  unfold coefficient
  rw [← he]
  change (∑ c : Bit, ∑ q : Cube d, character (dot (Fin.cons b a) (Fin.cons c q)) *
    f (Fin.cons c q)) = _
  simp only [hb, Finset.sum_insert (show (0 : Bit) ∉ ({1} : Finset Bit) by decide),
    Finset.sum_singleton, dot_cons, mul_zero, mul_one, character_add,
    Finset.mul_sum, mul_assoc, character_zero, one_mul]

def Table : ℕ → Type
  | 0 => ℤ
  | d+1 => Table d × Table d

def lookup : (d : ℕ) → Table d → Cube d → ℤ
  | 0, t, _ => t
  | d+1, t, q => lookup d (if q 0 = 0 then t.1 else t.2) (Fin.tail q)

def tabulate : (d : ℕ) → (ℕ → ℤ) → Table d
  | 0, f => f 0
  | d+1, f => (tabulate d (fun j => f (2*j)), tabulate d (fun j => f (1+2*j)))

theorem lookup_tabulate (d : ℕ) (f : ℕ → ℤ) (q : Cube d) :
    lookup d (tabulate d f) q = f (encode q) := by
  induction d generalizing f with
  | zero => simp [lookup, tabulate, encode]
  | succ d ih =>
    obtain ⟨⟨b,u⟩, he⟩ := (Fin.consEquiv (fun _ : Fin (d+1) => Bit)).surjective q
    change Fin.cons b u = q at he
    subst q
    rcases bit_cases b with rfl | rfl <;>
      simp [lookup, tabulate, Fin.tail_cons, ih, encode_cons]

def zipWith (op : ℤ → ℤ → ℤ) : (d : ℕ) → Table d → Table d → Table d
  | 0, s, t => op s t
  | d+1, s, t => (zipWith op d s.1 t.1, zipWith op d s.2 t.2)

theorem lookup_zipWith (op : ℤ → ℤ → ℤ) (d : ℕ) (s t : Table d) (q : Cube d) :
    lookup d (zipWith op d s t) q = op (lookup d s q) (lookup d t q) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    by_cases h : q 0 = 0 <;> simp [lookup, zipWith, h, ih]

def transform : (d : ℕ) → Table d → Table d
  | 0, t => t
  | d+1, t =>
    let l := transform d t.1
    let r := transform d t.2
    (zipWith (·+·) d l r, zipWith (·-·) d l r)

theorem transform_spec (d : ℕ) (t : Table d) (a : Cube d) :
    lookup d (transform d t) a = coefficient (lookup d t) a := by
  induction d with
  | zero => simp [lookup, transform, coefficient, dot, character]
  | succ d ih =>
    obtain ⟨⟨b,u⟩, he⟩ := (Fin.consEquiv (fun _ : Fin (d+1) => Bit)).surjective a
    change Fin.cons b u = a at he
    subst a
    rw [coefficient_cons]
    rcases bit_cases b with rfl | rfl <;>
      simp [lookup, transform, character, Fin.tail_cons, lookup_zipWith, ih, sub_eq_add_neg]

def allAtLeast (b : ℤ) : (d : ℕ) → Table d → Bool
  | 0, t => decide (b ≤ t)
  | d+1, t => allAtLeast b d t.1 && allAtLeast b d t.2

theorem le_lookup_of_allAtLeast {b : ℤ} (d : ℕ) (t : Table d) (h : allAtLeast b d t = true)
    (q : Cube d) : b ≤ lookup d t q := by
  induction d with
  | zero => exact of_decide_eq_true h
  | succ d ih =>
    have hh : allAtLeast b d t.1 = true ∧ allAtLeast b d t.2 = true := Bool.and_eq_true_iff.mp h
    by_cases hz : q 0 = 0
    · simpa [lookup, hz] using ih t.1 hh.1 (Fin.tail q)
    · simpa [lookup, hz] using ih t.2 hh.2 (Fin.tail q)

end Levine.Quotient
