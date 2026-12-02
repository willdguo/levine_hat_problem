import Levine.GradientSwitch
import Levine.GradientScreen

/-! The integer gradients of a systematic physical cut basis reconstruct
the incidence vector of every edge. When the realized coefficients are
row and column switches of a reference matrix, the row switches can be
absorbed into the freely chosen pivot signs. One column orientation then
works for all cuts in the existing signed-gradient screen. -/

namespace Levine.GradientTransport

open Anchor CutSpace FiniteGame GradientSwitch QuotientBridge
open GradientScreen (correctSupport spread)
open scoped BigOperators Classical

def basis {m : ℕ} (piv : Fin m → Point) (A : Fin m → Point → ℤ) : GradientScreen.Basis m :=
  ⟨piv, fun v t => A t v⟩

def oriented {m : ℕ} (piv : Fin m → Point) (B : Fin m → Point → ℤ) (o : Point → Bit) : GradientScreen.Basis m :=
  basis piv fun t v => B t v * character (o v)

theorem represents {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (row : Fin m → Point → Bit) (A : Fin m → Point → ℤ) (h : GradientBasis.Signed i j piv row A) :
    (basis piv A).represents i j := by
  intro v k
  let z (w : Fin n) : ℤ := if k=w then 1 else 0
  have h' := h.gradient z v
  simpa only [basis, GradientBasis.edge, z, GradientScreen.incidence, mul_comm] using h'

def change (a : Bit) (s : Bool) : Bool := if a = 0 then s else !s

private theorem sign_change : ∀ (a : Bit) (c d : Bool),
    character a * (if c then (if d then (1 : ℤ) else -1) else 0) =
      if c then (if change a d then 1 else -1) else 0 := by decide

theorem gradient_change {m : ℕ} (piv : Fin m → Point) (A B : Fin m → Point → ℤ)
    (s : Fin m → Bit) (o : Point → Bit)
    (hs : ∀ t v, A t v = character (s t) * B t v * character (o v))
    (c : Point → Bool) (d : Fin m → Bool) :
    (basis piv A).gradient c d = (oriented piv B o).gradient c (fun t => change (s t) (d t)) := by
  funext v
  apply Finset.sum_congr rfl
  intro t _
  change A t v * (if c (piv t) then (if d t then 1 else -1) else 0) =
    B t v * character (o v) * (if c (piv t) then (if change (s t) (d t) then 1 else -1) else 0)
  rw [hs, ← sign_change]
  ring

theorem cap_le {m : ℕ} (piv : Fin m → Point) (A B : Fin m → Point → ℤ)
    (s : Fin m → Bit) (o : Point → Bit)
    (hs : ∀ t v, A t v = character (s t) * B t v * character (o v))
    (w : Point → ℕ) (c : Point → Bool) : (basis piv A).cap w c ≤ (oriented piv B o).cap w c := by
  unfold GradientScreen.Basis.cap
  apply Finset.sup'_le
  intro d _
  rw [gradient_change piv A B s o hs c d]
  exact Finset.le_sup' (fun y : Fin m → Bool => if correctSupport c ((oriented piv B o).gradient c y)
    then spread w ((oriented piv B o).gradient c y) else 0) (Finset.mem_univ (fun t => change (s t) (d t)))

/-- After fixing the reference matrix, each realization forces one
orientation to pass the weighted screen on the entire physical cut space. -/
theorem screen {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (row : Fin m → Point → Bit) (A B : Fin m → Point → ℤ) (h : GradientBasis.Signed i j piv row A)
    (s : Fin m → Bit) (o : Point → Bit)
    (hs : ∀ t v, A t v = character (s t) * B t v * character (o v))
    (w : Point → ℕ) (pos : ∃ t, 0<w t) (f : Word n → Four →ₗ[Bit] Bit)
    (high : GraphRelabel.High i j f) :
    16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, (w t : ℤ)) <
      5*rangeSum (cutMap i j) (fun c => (oriented piv B o).cap w (bits c)) := by
  have hh := GradientScreen.high_requires_gradient (basis piv A) i j (represents i j piv row A h) f high w pos
  apply hh.trans_le
  apply mul_le_mul_of_nonneg_left _ (by decide)
  exact Finset.sum_le_sum fun c _ => cap_le piv A B s o hs w (bits c.val)

end Levine.GradientTransport
