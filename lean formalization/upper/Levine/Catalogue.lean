import Levine.GraphReduction
import Levine.ObservedHats
import Levine.Ordered

/-! The finite universe in which the graph census takes place. Every
physical high chart gives one of these diagrams and a single rational
decoder on its visible words, with the correct value in every row. -/

namespace Levine.Catalogue

open Finset FiniteGame Anchor CutSpace Certificate
open scoped BigOperators Classical

structure Diagram (m : ℕ) where
  first : Point → Fin m
  second : Point → Fin m
  distinct : ∀ v, first v ≠ second v

def row {m : ℕ} (d : Diagram m) (t : Point) (x : Word m) (r : Four) : ℚ :=
  ∑ v, if member t.1 v then
    (((indicator (x (d.first v)) - indicator (x (d.second v))) * hatCharacter (dot r v.1) : ℤ) : ℚ)
    else 0

noncomputable def frequency (f : Four →ₗ[Bit] Bit) : Four := (represent f).choose

theorem frequency_spec (f : Four →ₗ[Bit] Bit) (v : Four) : dot (frequency f) v = f v :=
  (represent f).choose_spec v

/-- All graph hats lie among at most thirty physical coordinates.
Conditioning may randomize the decoded label; precisely the same
conditional distribution realizes all fifteen exterior sums. -/
theorem finite_model {n : ℕ} (i j : Point → Fin n) (hne : ∀ v, i v ≠ j v)
    (f : Word n → Four →ₗ[Bit] Bit) :
    ∃ (m : ℕ) (d : Diagram m) (e : Fin m ↪ Fin n) (p : Decoder (Word m) Four ℚ),
      m ≤ 30 ∧ (∀ v, e (d.first v) = i v ∧ e (d.second v) = j v) ∧
      ∀ t : Point, expectation (fun _ => (wordCount m : ℚ)⁻¹) p (row d t) =
        (↑(∑ v, if member t.1 v then ∑ x, value i j f x v else 0) : ℚ) / wordCount n := by
  obtain ⟨m,e,a,b,hm,ha,hb⟩ := GraphReduction.finite_endpoints i j
  let d : Diagram m := ⟨a,b, fun v he => hne v ((ha v).symm.trans ((congrArg e he).trans (hb v)))⟩
  let p := ObservedHats.law e (fun x => frequency (f x))
  refine ⟨m,d,e,p,hm,fun v => ⟨ha v,hb v⟩,?_⟩
  intro t
  rw [ObservedHats.expectation_law, div_eq_inv_mul]
  congr 1
  push_cast
  unfold row
  rw [sum_comm]
  apply sum_congr rfl
  intro v _
  by_cases hv : member t.1 v
  · simp [hv, d, ha, hb, frequency_spec, value]
  · simp [hv]

/-- The finite census must cover all diagrams with a common decoder and
all fifteen rows above 16/5. This reduction holds for every finite rule. -/
theorem high_has_finite_model {n : ℕ} (hn : 0 < n) (g : Strategy n) (hg : 2/5 < bestValue hn g)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T)
    (y : Observations n) (hy : 16/5 < exterior (halfRange hn g) T y) :
    let hn₂ := Ordered.two_of_high hn g hg
    let S := extend T y
    ∃ (m : ℕ) (d : Diagram m) (e : Fin m ↪ Fin n) (p : Decoder (Word m) Four ℚ),
      m ≤ 30 ∧ (∀ v, e (d.first v) = Ordered.firstHat hn₂ g (S v.1) ∧
        e (d.second v) = Ordered.secondHat hn₂ g (S v.1)) ∧
      ∀ t : Point, 16/5 < expectation (fun _ => (wordCount m : ℚ)⁻¹) p (row d t) := by
  let hn₂ := Ordered.two_of_high hn g hg
  let S := extend T y
  let i := fun v : Point => Ordered.firstHat hn₂ g (S v.1)
  let j := fun v : Point => Ordered.secondHat hn₂ g (S v.1)
  let f := fun x : Word n => selectedLabel S (g x)
  obtain ⟨m,d,e,p,hm,he,hp⟩ := finite_model i j (fun v => Ordered.distinct hn₂ g (S v.1)) f
  refine ⟨m,d,e,p,hm,he,?_⟩
  intro t
  have h := exterior_budget_of_range_eq hn g hT y hy i j f (Ordered.range_eq hn₂ g S) t
  let sum : ℤ := ∑ v, if member t.1 v then ∑ x, value i j f x v else 0
  have hr : (16 : ℚ) * wordCount n < 5 * (sum : ℚ) := by exact_mod_cast h
  rw [hp]
  change 16/5 < (sum : ℚ) / wordCount n
  apply (lt_div_iff₀ (show (0 : ℚ) < wordCount n from Nat.cast_pos.mpr Fintype.card_pos)).mpr
  linarith

end Levine.Catalogue
