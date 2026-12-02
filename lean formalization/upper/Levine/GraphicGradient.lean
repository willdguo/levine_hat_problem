import Levine.GradientTransport

/-! A full collection of checked cycle equations fixes a signed
realization of the binary support, up to row and column signs. The
physical parity law supplies each equation on the realized matrix.
The remaining column signs are the orientations in the cut test. -/

namespace Levine.GraphicGradient

open Anchor CutSpace FiniteGame GradientBasis GradientSwitch QuotientBridge
open scoped BigOperators Classical

abbrev Support {m : ℕ} (rows : Fin m → Point → Bit) := {a : Fin m × Point // rows a.1 a.2 ≠ 0}

structure Cycle {m : ℕ} (rows : Fin m → Point → Bit) where
  size : ℕ
  row : Fin size ↪ Fin m
  col : Fin size → Point
  next : Fin size ≃ Fin size
  distinct : ∀ t, t ≠ next t
  cells : ∀ t u, rows (row t) (col u) = if t = u ∨ t = next u then 1 else 0

def Cycle.atLeft {m : ℕ} {rows : Fin m → Point → Bit} (q : Cycle rows) (t : Fin q.size) : Support rows :=
  ⟨(q.row t, q.col t), by simp [q.cells]⟩

def Cycle.atRight {m : ℕ} {rows : Fin m → Point → Bit} (q : Cycle rows) (t : Fin q.size) : Support rows :=
  ⟨(q.row (q.next t), q.col t), by simp [q.cells]⟩

def left {m : ℕ} {rows : Fin m → Point → Bit} (e : Support rows) := e.val.1
def right {m : ℕ} {rows : Fin m → Point → Bit} (e : Support rows) := e.val.2

def Spans {m : ℕ} {rows : Fin m → Point → Bit} {I : Type*} (q : I → Cycle rows) :=
  (LinearMap.range (switch (@left m rows) (@right m rows))).dualAnnihilator ≤
    Submodule.span Bit (Set.range fun h => equation (q h).atLeft (q h).atRight)

def Cycle.product {m : ℕ} {rows : Fin m → Point → Bit} (q : Cycle rows) (B : Fin m → Point → ℤ) :=
  ∏ t, B (q.row t) (q.col t) * B (q.row (q.next t)) (q.col t)

/-- On a fixed binary matrix, it suffices to verify a spanning family
of cycle relations and their products on the proposed reference matrix. -/
theorem transport {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0)
    {I : Type*} (q : I → Cycle (fun t => (b t).val)) (full : Spans q)
    (B : Fin m → Point → ℤ) (support : ∀ t v, |B t v| = level ((b t).val v))
    (tests : ∀ h, (q h).product B = (-1)^(q h).size) :
    ∃ (A : Fin m → Point → ℤ) (s : Fin m → Bit) (o : Point → Bit),
      Signed i j piv (fun t => (b t).val) A ∧ ∀ t v, A t v = character (s t)*B t v*character (o v) := by
  obtain ⟨A, physical⟩ := GradientBasis.physical i j piv b sys
  let E := Support fun t => (b t).val
  let eval (C : Fin m → Point → ℤ) (e : E) := C (left e) (right e)
  have valOne (e : E) : level ((b (left e)).val (right e)) = 1 :=
    (by decide : ∀ y : Bit, y ≠ 0 → level y = 1) _ e.property
  have aOne (e : E) : |eval A e| = 1 := (physical.support _ _).trans (valOne e)
  have bOne (e : E) : |eval B e| = 1 := (support _ _).trans (valOne e)
  have equal (h : I) : (q h).product A = (q h).product B := by
    rw [tests]
    exact chordless i j piv b sys physical (q h).row (q h).col (q h).next (q h).distinct (q h).cells
  obtain ⟨s, o, he⟩ := GradientSwitch.signs (@left m (fun t => (b t).val)) right
    (fun h => (q h).size) (fun h => (q h).atLeft) (fun h => (q h).atRight)
    (eval A) (eval B) aOne bOne full equal
  refine ⟨A, s, o, physical, fun t v => ?_⟩
  by_cases hn : (b t).val v ≠ 0
  · exact he ⟨(t,v), hn⟩
  · have hz : (b t).val v = 0 := not_not.mp hn
    have az : |A t v| = 0 := by simp [physical.support, hz, level]
    have bz : |B t v| = 0 := by simp [support, hz, level]
    simp [abs_eq_zero.mp az, abs_eq_zero.mp bz]

/-- The same reference orientation must pass every choice of nonzero
nonnegative exterior weights for a high physical graph. -/
theorem high_requires_orientation {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0)
    {I : Type*} (q : I → Cycle (fun t => (b t).val)) (full : Spans q)
    (B : Fin m → Point → ℤ) (support : ∀ t v, |B t v| = level ((b t).val v))
    (tests : ∀ h, (q h).product B = (-1)^(q h).size) :
    ∃ o : Point → Bit, ∀ (w : Point → ℕ), (∃ t, 0<w t) →
      ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f →
        16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, (w t : ℤ)) <
          5*rangeSum (cutMap i j) (fun c => (GradientTransport.oriented piv B o).cap w (bits c)) := by
  obtain ⟨A, s, o, physical, hs⟩ := transport i j piv b sys q full B support tests
  exact ⟨o, fun w pos f high => GradientTransport.screen i j piv _ A B physical s o hs w pos f high⟩

end Levine.GraphicGradient
