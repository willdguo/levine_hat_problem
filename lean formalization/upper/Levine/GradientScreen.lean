import Levine.WeightedCuts

/-! A signed edge takes the difference of the two endpoint indicators.
Once a set of pivot edges reconstructs every incidence column, the
signs on its active pivots determine all signed edges. Maximizing over
the trinary reconstructions with the correct support therefore bounds
every decoder on the physical graph. -/

namespace Levine.GradientScreen

open Anchor CutSpace FiniteGame QuotientBridge Finset WeightedCuts
open scoped BigOperators Classical

def incidence {n : ℕ} (a b k : Fin n) : ℤ :=
  (if k=a then 1 else 0) - (if k=b then 1 else 0)

def physical {n : ℕ} (i j : Point → Fin n) (x : Word n) (v : Point) : ℤ :=
  indicator (x (i v)) - indicator (x (j v))

structure Basis (d : ℕ) where
  pivot : Fin d → Point
  coeff : Point → Fin d → ℤ

def Basis.represents {d n : ℕ} (B : Basis d) (i j : Point → Fin n) : Prop :=
  ∀ v k, incidence (i v) (j v) k =
    ∑ h, B.coeff v h * incidence (i (B.pivot h)) (j (B.pivot h)) k

private theorem read_incidence {n : ℕ} (x : Word n) (a b : Fin n) :
    (∑ k, indicator (x k)*incidence a b k) = indicator (x a)-indicator (x b) := by
  simp [incidence,mul_sub,sum_sub_distrib,mul_ite]

theorem Basis.reconstructs {d n : ℕ} (B : Basis d) (i j : Point → Fin n)
    (basis : B.represents i j) (x : Word n) (v : Point) :
    physical i j x v = ∑ h, B.coeff v h * physical i j x (B.pivot h) := by
  unfold physical
  rw [←read_incidence x (i v) (j v)]
  have expand : (∑ k, indicator (x k) * incidence (i v) (j v) k) =
      ∑ k, indicator (x k) * ∑ h, B.coeff v h * incidence (i (B.pivot h)) (j (B.pivot h)) k :=
    sum_congr rfl fun k _ => congrArg (fun z => indicator (x k)*z) (basis v k)
  rw [expand]
  simp_rw [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro h _
  simp_rw [mul_left_comm (indicator (x _)) (B.coeff v h)]
  rw [←mul_sum,read_incidence]

def Basis.gradient {d : ℕ} (B : Basis d) (c : Point → Bool) (s : Fin d → Bool) (v : Point) : ℤ :=
  ∑ h, B.coeff v h * (if c (B.pivot h) then (if s h then 1 else -1) else 0)

theorem Basis.true_gradient {d n : ℕ} (B : Basis d) (i j : Point → Fin n)
    (basis : B.represents i j) (x : Word n) :
    B.gradient (active i j x) (fun h => x (i (B.pivot h))) = physical i j x := by
  funext v
  rw [B.reconstructs i j basis x v]
  apply sum_congr rfl
  intro h _
  congr 1
  exact (by decide : ∀ p q : Bool, (if p != q then (if p then (1:ℤ) else -1) else 0) =
      indicator p - indicator q) _ _

def correctSupport (c : Point → Bool) (g : Point → ℤ) : Prop :=
  ∀ v, if c v then g v=1 ∨ g v = -1 else g v=0

private theorem physical_support {n : ℕ} (i j : Point → Fin n) (x : Word n) :
    correctSupport (active i j x) (physical i j x) := by
  intro v
  exact (by decide : ∀ p q : Bool, if p != q then
      indicator p-indicator q=1 ∨ indicator p-indicator q = -1
    else indicator p-indicator q=0) _ _

def positive (g : ℤ) (phase : Bool) : ℤ :=
  if phase then (if g = -1 then 1 else 0) else (if g=1 then 1 else 0)

def hits (w : Point → ℕ) (g : Point → ℤ) (t : Four) : ℤ :=
  ∑ v, edgeWeight w v * positive (g v) (member t v)

private theorem hits_physical {n : ℕ} (w : Point → ℕ) (i j : Point → Fin n) (x : Word n) (t : Four) :
    hitsAt w i j x t = hits w (physical i j x) t := by
  apply sum_congr rfl
  intro v _
  congr 1
  exact (by decide : ∀ p q s : Bool, positiveHit p q s=positive (indicator p-indicator q) s) _ _ _

noncomputable def spread (w : Point → ℕ) (g : Point → ℤ) : ℤ :=
  univ.sup' univ_nonempty (hits w g) - univ.inf' univ_nonempty (hits w g)

noncomputable def Basis.cap {d : ℕ} (B : Basis d) (w : Point → ℕ) (c : Point → Bool) : ℤ :=
  univ.sup' univ_nonempty (fun s : Fin d → Bool =>
    if correctSupport c (B.gradient c s) then spread w (B.gradient c s) else 0)

/-- The strict weighted threshold for a high physical chart survives
the maximization over signed gradients at each binary cut. -/
theorem high_requires_gradient {d n : ℕ} (B : Basis d) (i j : Point → Fin n)
    (basis : B.represents i j) (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f)
    (w : Point → ℕ) (pos : ∃ t,0<w t) :
    16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, (w t : ℤ)) <
      5*rangeSum (cutMap i j) (fun c => B.cap w (bits c)) := by
  apply cut_space_screen w pos i j f high
  intro x a b
  let c := active i j x
  let g := physical i j x
  let s := fun h => x (i (B.pivot h))
  have same : B.gradient c s=g := B.true_gradient i j basis x
  have ok : correctSupport c g := physical_support i j x
  have best := le_sup' (f:=fun u : Fin d → Bool =>
    if correctSupport c (B.gradient c u) then spread w (B.gradient c u) else 0) (mem_univ s)
  rw [same,if_pos ok] at best
  rw [hits_physical,hits_physical]
  exact (sub_le_sub (le_sup' (f:=hits w g) (mem_univ a))
    (inf'_le (hits w g) (mem_univ b))).trans best

end Levine.GradientScreen
