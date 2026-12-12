import Levine.GradientPackedTable
import Levine.PhysicalBasis

/-! Recover the signed cut matrix of an arbitrary realization from a
small collection of induced cycles on its binary support. -/
namespace Levine.GradientSigning

open Anchor CutSpace PhysicalBasis GradientMask GradientColumn
open GradientSwitch GraphicGradient QuotientBridge

abbrev Matrix (m : ℕ) := Fin m → Point → Bit

def binary {m : ℕ} (b : Form m) : Matrix m := fun i => signBits (b.rows i)

def columns (v : Fin 15 → ℕ) : Point → ℕ := v ∘ numbered.symm

def Certified {m : ℕ} (r : Matrix m) (a n : Point → ℕ) : Prop :=
  (∀ (t : Fin m) v, |coeff a n t v| = GradientBasis.level (r t v)) ∧
  ∃ (k : ℕ) (q : Fin k → Cycle r), Spans q ∧
    ∀ h, (q h).product (coeff a n) = (-1)^(q h).size

def link {m : ℕ} (r : Matrix m) (i : Fin m) (j : Fin 15) (hit : r i (numbered j) ≠ 0) :
    Support r := ⟨(i,numbered j),hit⟩

def relations {m k : ℕ} {r : Matrix m} (q : Fin k → Cycle r) (h : Fin k) :=
  equation (q h).atLeft (q h).atRight

private theorem evalList {I E : Type} (L : List I) (f : I → Module.Dual Bit (E → Bit))
    (x : E → Bit) : (L.map f).sum x = (L.map fun i => f i x).sum := by
  induction L with
  | nil => rfl
  | cons i L ih => simp only [List.map_cons, List.sum_cons, LinearMap.add_apply, ih]

private def unit {m : ℕ} {r : Matrix m} (x e : Support r) : Bit :=
  if left e = left x ∧ numbered.symm (right e) = numbered.symm (right x) then 1 else 0

private theorem unit_eq {m : ℕ} {r : Matrix m} (x : Support r) :
    Pi.single x (1 : Bit) = unit x := by
  funext e
  have eq : (left e = left x ∧ numbered.symm (right e) = numbered.symm (right x)) ↔ e = x := by
    rw [numbered.symm.injective.eq_iff]
    exact ⟨fun h => Subtype.ext (Prod.ext h.1 h.2), by rintro rfl; exact ⟨rfl,rfl⟩⟩
  simp only [unit,Pi.single_apply,eq]

def Verified {m k : ℕ} {r : Matrix m} (q : Fin k → Cycle r)
    (p : Fin m → List (Support r)) (c : Fin 15 → List (Support r))
    (split : Fin m → Fin 15 → List (Fin k)) : Prop :=
  ∀ e x : Support r,
    let X : Support r → Bit := unit x
    X e + ((p (left e)).map X).sum + ((c (numbered.symm (right e))).map X).sum =
      ((split (left e) (numbered.symm (right e))).map fun i =>
        ∑ j, (X ((q i).atLeft j) + X ((q i).atRight j))).sum

theorem spans {m k : ℕ} {r : Matrix m} (q : Fin k → Cycle r)
    (p : Fin m → List (Support r)) (c : Fin 15 → List (Support r))
    (split : Fin m → Fin 15 → List (Fin k)) (ok : Verified q p c split) :
    Spans q := by
  refine spans_of_paths left right p (c ∘ numbered.symm) (relations q)
    (fun e => split (left e) (numbered.symm (right e)))
    (fun e => equal_on_cells _ _ ?_)
  intro x
  simp only [fundamental, LinearMap.add_apply, LinearMap.proj_apply, path,
    unit_eq, evalList, relations, equation_apply, Function.comp_apply]
  exact ok _ x

end Levine.GradientSigning
