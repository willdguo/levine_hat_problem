import Levine.Quotient.Symmetry

/-! Changes of formal coordinates, addition of a simplex orientation, and
reversal of all arrows are the symmetries of the signed catalogue. -/

namespace Levine.GraphRelabel

open Anchor CutSpace FiniteGame QuotientSymmetry Finset
open scoped BigOperators

structure Change where
  basis : Four ≃ₗ[Bit] Four
  offset : Four
  reverseAll : Bool

def Change.swap (c : Change) (v : Point) := member c.offset v != c.reverseAll

def Change.head {n : ℕ} (c : Change) (i j : Point → Fin n) (v : Point) : Fin n :=
  if c.swap v then j (points c.basis v) else i (points c.basis v)

def Change.word {n : ℕ} (c : Change) (x : Word n) : Word n := if c.reverseAll then flip x else x

def Change.selector {n : ℕ} (c : Change) (f : Word n → Four →ₗ[Bit] Bit) (x : Word n) :
    Four →ₗ[Bit] Bit := (f (c.word x)).comp c.basis.toLinearMap + linear c.offset

private theorem switch : ∀ (a b : Bool) (r t : Bit) (d : Bool),
    (indicator (if decide (t ≠ 0) != d then b else a) -
      indicator (if decide (t ≠ 0) != d then a else b)) * hatCharacter (r+t) =
    (indicator (if d then !a else a) - indicator (if d then !b else b)) * hatCharacter r := by decide

theorem value_change {n : ℕ} (c : Change) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (x : Word n) (v : Point) : value (c.head i j) (c.head j i) (c.selector f) x v =
      value i j f (c.word x) (points c.basis v) := by
  have hw (k : Fin n) : c.word x k = if c.reverseAll then !(x k) else x k := by
    cases h : c.reverseAll <;> simp [Change.word,h,FiniteGame.flip]
  simp only [value, Change.head, Change.swap, Change.selector, LinearMap.add_apply,
    LinearMap.comp_apply, LinearEquiv.coe_coe, linear_apply, member, apply_ite x, hw]
  exact switch _ _ _ _ _

theorem total_change {n : ℕ} (c : Change) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (v : Point) :
    (∑ x, value (c.head i j) (c.head j i) (c.selector f) x v) =
      ∑ x, value i j f x (points c.basis v) := by
  simp only [value_change]
  cases hd : c.reverseAll
  · simp [Change.word, hd]
  · simpa [Change.word,hd] using sum_flip (fun x => value i j f x (points c.basis v))

def High {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) : Prop :=
  ∀ t : Point, 16*(wordCount n : ℤ) < 5*∑ v, if member t.1 v then ∑ x, value i j f x v else 0

theorem high_change {n : ℕ} (c : Change) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hh : High i j f) : High (c.head i j) (c.head j i) (c.selector f) := by
  intro t
  let φ := (linear t.1).comp c.basis.symm.toLinearMap
  obtain ⟨u, hu⟩ := represent φ
  have hrel (v : Point) : member u (points c.basis v) = member t.1 v := by
    simp only [member, hu, φ, LinearMap.comp_apply, LinearEquiv.coe_coe, points,
      Equiv.coe_fn_mk, LinearEquiv.symm_apply_apply, linear_apply]
  have hne : u ≠ 0 := by
    intro hz
    have hn : ∃ v : Point, member t.1 v = true := (by decide : ∀ w : Point, ∃ v : Point, member w.1 v = true) t
    obtain ⟨v,hv⟩ := hn
    have hmv := hrel v
    rw [hv,hz] at hmv
    simp [member,dot] at hmv
  have hout := hh ⟨u,hne⟩
  have reindex := (points c.basis).sum_comp
    (fun v => if member u v then ∑ x, value i j f x v else 0)
  simp only [total_change, ← hrel]
  simpa only [reindex] using hout

end Levine.GraphRelabel
