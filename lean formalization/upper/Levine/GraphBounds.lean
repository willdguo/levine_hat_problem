import Levine.GraphRelabel

namespace Levine.GraphRelabel

open Anchor CutSpace FiniteGame QuotientSymmetry Finset
open scoped BigOperators Classical

def rowSum {n : ℕ} (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) (t : Point) : ℤ :=
  ∑ v, if member t.1 v then ∑ x, value i j f x v else 0

noncomputable def rowMean {n : ℕ} (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (t : Point) : ℝ := (rowSum i j f t : ℝ) / wordCount n

def Bounds {n : ℕ} (B : ℝ) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit) : Prop :=
  ∀ t, B ≤ rowMean i j f t

private theorem exists_normal (e : Four ≃ₗ[Bit] Four) (t : Point) :
    ∃ u : Point, ∀ v : Point, member u.1 (points e v) = member t.1 v := by
  let φ := (linear t.1).comp e.symm.toLinearMap
  obtain ⟨u,hu⟩ := represent φ
  have hrel (v : Point) : member u (points e v) = member t.1 v := by
    simp only [member,hu,φ,LinearMap.comp_apply,LinearEquiv.coe_coe,points,
      Equiv.coe_fn_mk,LinearEquiv.symm_apply_apply,linear_apply]
  have hn : u ≠ 0 := by
    intro hz
    obtain ⟨v,hv⟩ := (by decide : ∀ t : Point, ∃ v : Point, member t.1 v = true) t
    have h := hrel v
    rw [hz,hv] at h
    simp [member,dot] at h
  exact ⟨⟨u,hn⟩,hrel⟩

theorem row_change {n : ℕ} (c : Change) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    {t u : Point} (hu : ∀ v : Point, member u.1 (points c.basis v) = member t.1 v) :
    rowMean (c.head i j) (c.head j i) (c.selector f) t = rowMean i j f u := by
  have reindex := (points c.basis).sum_comp
    (fun v => if member u.1 v then ∑ x, value i j f x v else 0)
  simp only [rowMean,rowSum,total_change,← hu,reindex]

theorem bounds_change {n : ℕ} (c : Change) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    {B : ℝ} (hb : Bounds B i j f) : Bounds B (c.head i j) (c.head j i) (c.selector f) := by
  intro t
  obtain ⟨u,hu⟩ := exists_normal c.basis t
  rw [row_change c i j f hu]
  exact hb u

theorem same_row_after_change {n : ℕ} (c : Change) (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (u : Point) : ∃ t : Point, rowMean (c.head i j) (c.head j i) (c.selector f) t = rowMean i j f u := by
  obtain ⟨t,ht⟩ := exists_normal c.basis.symm u
  refine ⟨t, row_change c i j f (fun v => ?_)⟩
  have hv := ht (points c.basis v)
  have he : points c.basis.symm (points c.basis v) = v := (points c.basis).symm_apply_apply v
  rw [he] at hv
  exact hv.symm

theorem cut_eq_row {n : ℕ} (hn : 0 < n) (g : Strategy n) (S : Four →ₗ[Bit] Observations n)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ w : Point, halfRange hn g (S w.1) = (↑(∑ x, value i j f x w) : ℝ) / wordCount n)
    (t : Point) : cut (halfRange hn g) S (linear t.1) = rowMean i j f t := by
  rw [cut_eq_sum]
  simp only [rowMean,rowSum,Int.cast_sum,sum_div]
  apply sum_congr rfl
  intro v _
  split <;> simp_all only [Int.cast_zero,zero_div,Int.cast_sum]

/-- The maximizing anchor gives a lower bound on every exterior row,
and the row with the old hyperplane as kernel attains it. -/
theorem physical_bounds {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ w : Point, halfRange hn g ((extend T y) w.1) =
      (↑(∑ x, value i j f x w) : ℝ) / wordCount n) :
    Bounds (exterior (halfRange hn g) T y) i j f ∧
      ∃ u : Point, rowMean i j f u = exterior (halfRange hn g) T y := by
  constructor
  · intro t
    have hnz : linear t.1 ≠ 0 := by
      obtain ⟨v,hv⟩ := (by decide : ∀ s : Point, ∃ v : Four, dot s.1 v ≠ 0) t
      intro hz
      exact hv (by simpa using DFunLike.congr_fun hz v)
    exact (exterior_le_cut (halfRange hn g) hT y (linear t.1) hnz).trans_eq
      (cut_eq_row hn g _ i j f hr t)
  · let u : Point := ⟨(0,1),by decide⟩
    refine ⟨u,?_⟩
    rw [← cut_eq_row hn g _ i j f hr u]
    have he : linear u.1 = LinearMap.snd Bit Three Bit := by
      apply LinearMap.ext
      intro v
      rw [linear_apply]
      simp [u,dot]
    rw [he,cut_last]

end Levine.GraphRelabel
