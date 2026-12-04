import Mathlib.Tactic

/-! Gluing one hat from each of two disconnected parts keeps the crossing
mask. A fair relative bit reverses every arrow in one of the parts. The
signed score before gluing is the mean of those two glued scores. -/
namespace Levine.RankSixSigned

open Finset
open scoped BigOperators

def signedObservation {V E : Type*} (F : (E → Bool) → (E → Bool) → ℤ)
    (i j : E → V) (o : E → Bool) (x : V → Bool) : ℤ :=
  F (fun e => x (i e) != x (j e)) (fun e => o e != x (j e))

def glue {V : Type*} [DecidableEq V] (u v : V) (w : V) :=
  if w = u then v else w

/-- The hypothesis says that every edge lies wholly on one side. The labels
`u` and `v` lie on opposite sides. Take `F` to be the width of the sixteen
character sums, or any other function of the crossing and signed masks. -/
theorem sum_glue {V E : Type*} [Fintype V] [DecidableEq V]
    (F : (E → Bool) → (E → Bool) → ℤ) (i j : E → V) (o : E → Bool)
    (side : V → Bool) (u v : V) (hu : side u = true) (hv : side v = false)
    (closed : ∀ e, side (i e) = side (j e)) :
    2 * (∑ x : V → Bool, signedObservation F i j o x) =
      (∑ x : V → Bool, signedObservation F (glue u v ∘ i) (glue u v ∘ j) o x) +
      (∑ x : V → Bool, signedObservation F (glue u v ∘ i) (glue u v ∘ j)
        (fun e => o e != side (j e)) x) := by
  have uv : u ≠ v := by intro eq; simp [eq, hv] at hu
  let tag (x : V → Bool) := x u != x v
  let turn (x : V → Bool) (w : V) := if w=u then x w else x w != (tag x && side w)
  have atU (x) : turn x u = x u := by simp [turn]
  have atV (x) : turn x v = x v := by simp [turn, Ne.symm uv, hv]
  have tagTurn (x) : tag (turn x) = tag x := by simp [tag, atU, atV]
  have invol : Function.Involutive turn := by
    intro x
    funext w
    by_cases h : w=u
    · subst w; rw [atU, atU]
    · change (if w=u then _ else turn x w != (tag (turn x) && side w)) = _
      rw [if_neg h, tagTurn]
      simp only [turn, if_neg h]
      cases x w <;> cases tag x <;> cases side w <;> rfl
  have eval (x) (w : V) : turn x (glue u v w) = (x w != (tag x && side w)) := by
    by_cases h : w=u
    · subst w
      rw [show glue u v u = v by simp [glue], atV, hu, Bool.and_true]
      unfold tag
      cases x u <;> cases x v <;> rfl
    · simp [glue, turn, h]
  let A := signedObservation F (glue u v ∘ i) (glue u v ∘ j) o
  let B := signedObservation F (glue u v ∘ i) (glue u v ∘ j) (fun e => o e != side (j e))
  let pick (x : V → Bool) := if tag x then B x else A x
  have physical (x) : signedObservation F i j o x = pick (turn x) := by
    cases t : tag x <;> simp only [pick, tagTurn, t, Bool.false_eq_true, if_false, if_true,
      A, B, signedObservation, Function.comp_apply, eval, Bool.false_and, Bool.true_and,
      Bool.bne_false] <;> apply congrArg₂ F
    all_goals first | rfl | funext e
    all_goals (try rw [closed e]) <;> cases x (i e) <;> cases x (j e) <;> cases side (j e) <;> cases o e <;> rfl
  have firstSum : (∑ x, signedObservation F i j o x) = ∑ x, pick x := by
    simp_rw [physical]
    exact (⟨turn, turn, invol, invol⟩ : (V → Bool) ≃ (V → Bool)).sum_comp pick
  let toggle (x : V → Bool) (w : V) := if w=u then !(x w) else x w
  have twice : Function.Involutive toggle := by
    intro x; funext w; by_cases h : w=u <;> simp [toggle, h]
  have tg (x) : tag (toggle x) = !(tag x) := by
    unfold tag
    rw [show toggle x u = !(x u) by simp [toggle],
        show toggle x v = x v by simp [toggle, Ne.symm uv]]
    cases x u <;> cases x v <;> rfl
  have fixAt (x) (w : V) : toggle x (glue u v w) = x (glue u v w) := by
    by_cases h : w=u <;> simp [toggle, glue, h, Ne.symm uv]
  have same (x) (orient : E → Bool) : signedObservation F (glue u v ∘ i) (glue u v ∘ j) orient (toggle x) =
      signedObservation F (glue u v ∘ i) (glue u v ∘ j) orient x := by
    simp only [signedObservation, Function.comp_apply, fixAt]
  have pair (x) : pick x + pick (toggle x) = A x + B x := by
    cases t : tag x <;> simp [pick, tg, t, A, B, same, add_comm]
  have flipSum : (∑ x, pick (toggle x)) = ∑ x, pick x :=
    (⟨toggle, toggle, twice, twice⟩ : (V → Bool) ≃ (V → Bool)).sum_comp pick
  rw [firstSum, two_mul]
  calc
    _ = (∑ x, pick x) + ∑ x, pick (toggle x) := by rw [flipSum]
    _ = ∑ x, (pick x + pick (toggle x)) := sum_add_distrib.symm
    _ = ∑ x, (A x+B x) := sum_congr rfl (fun x _ => pair x)
    _ = _ := sum_add_distrib

end Levine.RankSixSigned
