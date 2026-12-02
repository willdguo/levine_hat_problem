import Levine.GraphicMinorPlacement

/-! A binary cut space can be realized from its labeled columns. When
each column is the difference of two labels among zero and a basis,
take those labels as vertices and use the indicated endpoints. The
resulting graph has precisely the original cut space. -/

namespace Levine.GraphicMinor

open Anchor
open Quotient (Cube)
open CutSpace (Point)
open QuotientBridge (cutMap)
open scoped BigOperators Classical

def vertexLabel {m : ℕ} (c : Fin m → Cube m) : Fin (m+1) → Cube m := Fin.cases 0 c

private theorem name_of_atom {m : ℕ} (c : Fin m → Cube m) (x : Cube m) (hx : atom c x) :
    ∃ t : Fin (m+1), vertexLabel c t = x := by
  rcases hx with rfl | ⟨t, rfl⟩
  · exact ⟨0, rfl⟩
  · exact ⟨t.succ, rfl⟩

/-- A successful test on all rows constructs a graph using at most one
more vertex than the rank. This recovers the binary cut space, including
its labeled and repeated columns. -/
theorem realize {m : ℕ} (S : Submodule Bit (Point → Bit)) (b : Module.Basis (Fin m) Bit S)
    (c : Module.Basis (Fin m) Bit (Cube m)) (edges : ∀ v, pair c (fun t => (b t).val v)) :
    ∃ i j : Point → Fin (m+1), LinearMap.range (cutMap i j) = S := by
  have endpoints (v : Point) : ∃ i j : Fin (m+1), vertexLabel c i + vertexLabel c j = fun t => (b t).val v := by
    obtain ⟨x, y, h₁, h₂, h⟩ := edges v
    obtain ⟨i, rfl⟩ := name_of_atom c x h₁
    obtain ⟨j, rfl⟩ := name_of_atom c y h₂
    exact ⟨i, j, h⟩
  choose i j hj using endpoints
  let T := LinearMap.range (cutMap i j)
  have each (t : Fin m) : (b t).val ∈ T := by
    refine ⟨fun w => vertexLabel c w t, ?_⟩
    funext v
    exact congrFun (hj v) t
  refine ⟨i, j, le_antisymm ?_ ?_⟩
  · rintro z ⟨x, rfl⟩
    let q : Module.Dual Bit (Cube m) := c.constr Bit (fun t => x t.succ + x 0)
    have vertex (w : Fin (m+1)) : q (vertexLabel c w) = x w + x 0 := by
      refine Fin.cases ?_ (fun t => ?_) w
      · rw [show vertexLabel c 0 = 0 from rfl, map_zero]
        exact (by decide : ∀ y : Bit, 0=y+y) (x 0)
      · exact c.constr_basis Bit _ t
    have eval (v : Point) : cutMap i j x v = q (fun t => (b t).val v) := by
      rw [← hj v, map_add, vertex, vertex]
      change x (i v) + x (j v) = (x (i v) + x 0) + (x (j v) + x 0)
      exact (by decide : ∀ a b d : Bit, a+b=(a+d)+(b+d)) _ _ _
    have explicit (v : Cube m) : q v = ∑ t, q (coordinate t) * v t := by
      have hh := congrArg q ((Pi.basisFun Bit (Fin m)).sum_repr v)
      rw [map_sum] at hh
      simpa only [map_smul, smul_eq_mul, Pi.basisFun_repr, Pi.basisFun_apply, coordinate,
        mul_comm] using hh.symm
    have hcut : cutMap i j x = ∑ t, q (coordinate t) • (b t).val := by
      funext v
      rw [eval, explicit]
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    rw [hcut]
    exact S.sum_mem fun t _ => S.smul_mem _ (b t).property
  · intro z hz
    let u : S := ⟨z, hz⟩
    have h := congrArg Subtype.val (b.sum_repr u)
    change _ = z at h
    rw [← h, Submodule.coe_sum]
    exact T.sum_mem fun t _ => T.smul_mem _ (each t)

/-- A physical graph of cut rank `m` admits a cut-space realization on
`m+1` vertices, even when its original graph has several components. -/
theorem compress {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0) :
    ∃ i' j' : Point → Fin (m+1), LinearMap.range (cutMap i' j') = LinearMap.range (cutMap i j) := by
  obtain ⟨c, edges⟩ := axes i j piv b sys (Function.Embedding.refl _)
  exact realize _ b c edges

end Levine.GraphicMinor
