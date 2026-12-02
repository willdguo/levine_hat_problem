import Levine.QuotientCoding
import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.StdBasis

/-! A systematic cut basis determines every cut from its pivot edges.
Select some rows and label each hat by the resulting vector of vertex
colors. Each pivot changes either no label coordinate or exactly the
coordinate belonging to that pivot. A further coloring that is constant
on those pivot edges must be constant on every physical edge. -/

namespace Levine.GraphicMinor

open Anchor
open Quotient (Cube)
open CutSpace (Point)
open QuotientBridge (cutMap)
open scoped BigOperators Classical

def coordinate {k : ℕ} (a : Fin k) : Cube k := Pi.single a 1

def atom {k : ℕ} (b : Fin k → Cube k) (x : Cube k) : Prop := x = 0 ∨ ∃ t, x = b t

def pair {k : ℕ} (b : Fin k → Cube k) (z : Cube k) : Prop :=
  ∃ x y, atom b x ∧ atom b y ∧ x + y = z

/-- A map constant on the distinguished edges, together with at most
`k` possible nonzero differences between a label and its assigned root. -/
def LabelCertificate {k : ℕ} (start : Fin k → Cube k) : Prop :=
  ∃ (root : Cube k → Cube k) (b : Fin k → Cube k),
    (∀ t, root (start t) = root (start t + coordinate t)) ∧ ∀ x, atom b (x + root x)

def Determines {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point) : Prop :=
  ∀ c ∈ LinearMap.range (cutMap i j), (∀ t, c (piv t) = 0) → c = 0

theorem determines_of_systematic {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ u t, (b u).val (piv t) = if u = t then 1 else 0) : Determines i j piv := by
  intro c hc hz
  let z : LinearMap.range (cutMap i j) := ⟨c, hc⟩
  let ev (t : Fin m) : LinearMap.range (cutMap i j) →ₗ[Bit] Bit :=
    (LinearMap.proj (piv t)).comp (LinearMap.range (cutMap i j)).subtype
  have coeff (t : Fin m) : b.repr z t = 0 := by
    have he := congrArg (ev t) (b.sum_repr z)
    have eb (u : Fin m) : ev t (b u) = if u = t then 1 else 0 := sys u t
    have hh : ev t z = 0 := hz t
    rw [map_sum] at he
    simpa [map_smul, eb, hh, smul_eq_mul, mul_ite] using he
  have he : z = 0 := by
    apply b.repr.injective
    ext t
    simpa using coeff t
  exact congrArg Subtype.val he

private theorem double {k : ℕ} (x : Cube k) : x + x = 0 := by
  funext a
  exact (by decide : ∀ t : Bit, t + t = 0) (x a)

private theorem other_endpoint {k : ℕ} {x y z : Cube k} (h : x + y = z) : y = x + z := by
  calc
    y = (x + x) + y := by rw [double, zero_add]
    _ = x + z := by rw [add_assoc, h]

private theorem same_difference {k : ℕ} (x y t : Cube k) : (x + t) + (y + t) = x + y := by
  calc
    (x + t) + (y + t) = (x + y) + (t + t) := by abel
    _ = x + y := by rw [double, add_zero]

/-- If a labeling agrees at the endpoints of every pivot edge, it agrees
on every edge. A single additional binary cut distinguishes any proposed
unequal pair of labels. -/
theorem colors_determined {n m : ℕ} {C : Type*} (i j : Point → Fin n) (piv : Fin m → Point)
    (determines : Determines i j piv) (color : Fin n → C)
    (pivots : ∀ t, color (i (piv t)) = color (j (piv t))) (v : Point) :
    color (i v) = color (j v) := by
  classical
  by_contra ne
  let x : Observations n := fun w => if color w = color (i v) then 1 else 0
  have hz (t : Fin m) : cutMap i j x (piv t) = 0 := by
    change x (i (piv t)) + x (j (piv t)) = 0
    have he : x (i (piv t)) = x (j (piv t)) := by simp only [x, pivots t]
    rw [he]
    exact (by decide : ∀ b : Bit, b + b = 0) _
  have he := congrFun (determines _ (LinearMap.mem_range_self _ x) hz) v
  change x (i v) + x (j v) = 0 at he
  simp [x, Ne.symm ne] at he

/-- Every physical column in the selected systematic rows is a sum of
two members of zero together with a single basis of the selected space. -/
theorem physical_minor {n m k : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (determines : Determines i j piv) (select : Fin k ↪ Fin m)
    (row : Fin k → Point → Bit) (physical : ∀ t, row t ∈ LinearMap.range (cutMap i j))
    (sys : ∀ t a, row t (piv a) = if select t = a then 1 else 0)
    (certificates : ∀ start : Fin k → Cube k, LabelCertificate start) :
    ∃ b : Module.Basis (Fin k) Bit (Cube k), ∀ v, pair b (fun t => row t v) := by
  choose X hX using physical
  let label (w : Fin n) : Cube k := fun t => X t w
  have edge (v : Point) : label (i v) + label (j v) = fun t => row t v := by
    funext t
    exact congrFun (hX t) v
  have unit (a : Fin k) : (fun t => row t (piv (select a))) = coordinate a := by
    funext t
    simp [sys, coordinate, Pi.single_apply, eq_comm]
  let start (a : Fin k) := label (i (piv (select a)))
  obtain ⟨root, base, stable, atoms⟩ := certificates start
  have pivotColor (b : Fin m) : root (label (i (piv b))) = root (label (j (piv b))) := by
    by_cases hit : ∃ a, select a = b
    · obtain ⟨a, rfl⟩ := hit
      rw [other_endpoint ((edge _).trans (unit a))]
      exact stable a
    · have empty : (fun t => row t (piv b)) = 0 := by
        funext t
        exact (sys t b).trans (if_neg (fun he => hit ⟨t, he⟩))
      have eq := other_endpoint ((edge (piv b)).trans empty)
      simpa only [add_zero] using congrArg root eq.symm
  have allEdges (v : Point) : pair base (fun t => row t v) := by
    have same := colors_determined i j piv determines (fun w => root (label w)) pivotColor v
    refine ⟨label (i v) + root (label (i v)), label (j v) + root (label (j v)),
      atoms _, atoms _, ?_⟩
    rw [same, same_difference, edge]
  let V := Submodule.span Bit (Set.range base)
  have contained (a : Cube k) (ha : atom base a) : a ∈ V := by
    rcases ha with rfl | ⟨t, rfl⟩
    · exact V.zero_mem
    · exact Submodule.subset_span ⟨t, rfl⟩
  have axes (t : Fin k) : coordinate t ∈ V := by
    obtain ⟨x, y, hx, hy, eq⟩ := allEdges (piv (select t))
    rw [unit] at eq
    exact eq ▸ V.add_mem (contained _ hx) (contained _ hy)
  have spans : ⊤ ≤ V := by
    rw [← (Pi.basisFun Bit (Fin k)).span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨t, rfl⟩
    simpa only [Pi.basisFun_apply, coordinate] using axes t
  have card : Fintype.card (Fin k) = Module.finrank Bit (Cube k) := by simp [Cube]
  refine ⟨basisOfTopLeSpanOfCardEqFinrank base spans card, ?_⟩
  simpa only [coe_basisOfTopLeSpanOfCardEqFinrank] using allEdges

end Levine.GraphicMinor
