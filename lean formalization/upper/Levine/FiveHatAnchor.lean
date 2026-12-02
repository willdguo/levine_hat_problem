import Levine.SevenHat

/-! The competing-endpoint exclusion for the fourth five-hat record.
At slot 5 the first endpoint is hat 0. Its actual score is at least
that of hat 3. Three normal prices use this extra inequality. -/

namespace Levine.FiveHatAnchor

open Finset Certificate
open scoped BigOperators

abbrev Word := Fin 32
abbrev Head := Fin 5
abbrev Label := Fin 16
abbrev Slot := Fin 15

def edge : Slot → Head × Head :=
  ![(0,1),(3,2),(3,1),(3,4),(0,4),(4,2),(0,1),(1,4),
    (0,4),(1,2),(0,2),(1,3),(0,3),(1,2),(0,2)]

def sign (r : Label) (v : ℕ) : ℤ := if SevenHat.oddDot r.val v then -1 else 1
def bit (x : Word) (i : Head) : ℤ := if x.val.testBit i.val then 1 else 0

def cost (x : Word) (r : Label) (v : Slot) : ℤ :=
  (bit x (edge v).1 - bit x (edge v).2) * sign r (v.val+1)

def comparison (x : Word) (r : Label) : ℤ := (bit x 0 - bit x 3) * sign r 5

def exterior (t : Slot) (x : Word) (r : Label) : ℤ :=
  ∑ v, if SevenHat.inside t v then cost x r v else 0

def normal : Slot → ℤ := ![0,0,0,4,0,0,0,0,0,0,0,4,2,0,0]
def weight : Slot → ℤ := ![2,0,2,10,8,10,8,6,4,6,4,4,6,4,6]
def cap : Word → ℤ := ![0,40,32,48,30,34,38,42,20,40,44,48,30,30,34,38,
  38,38,38,30,28,28,28,20,22,22,50,30,32,32,40,0]

private theorem weights : ∀ v, (∑ t, if SevenHat.inside t v then normal t else 0) = weight v :=
  by decide

private theorem aggregate (x : Word) (r : Label) :
    (∑ t, normal t * exterior t x r) = ∑ v, weight v * cost x r v := by
  unfold exterior
  rw [sum_exterior_weights]
  simp only [weights]

set_option maxRecDepth 32768 in
set_option maxHeartbeats 8000000 in
private theorem support : ∀ x r,
    (∑ v, weight v * cost x r v) + 2 * comparison x r ≤ cap x := by decide

private theorem total : ∑ x, cap x = 1024 := by decide

def uniform (_ : Word) : ℚ := 1/32

/-- For this graph, being a true maximizing endpoint already excludes
a strict high, regardless of how the player randomizes the common label
after the five observed hats are fixed. -/
theorem excludes (p : Decoder Word Label ℚ) (B : ℚ)
    (hB : ∀ t, B ≤ expectation uniform p (fun x r => (exterior t x r : ℚ)))
    (hhead : 0 ≤ expectation uniform p (fun x r => (comparison x r : ℚ))) :
    B ≤ 16/5 := by
  have hn : ∀ t, 0 ≤ normal t := by decide
  have h := weighted_exterior_le uniform (by intro x; norm_num [uniform]) p
    (fun t => (normal t : ℚ)) (fun t => by dsimp only; exact_mod_cast hn t)
    (fun t x r => (exterior t x r : ℚ)) B hB (fun x => (cap x : ℚ))
    (fun x r => (-2 : ℚ) * (comparison x r : ℚ)) (by
      intro x r
      dsimp only
      have hs := support x r
      rw [← aggregate] at hs
      have ht : (∑ t, normal t * exterior t x r) ≤ cap x + (-2) * comparison x r := by omega
      exact_mod_cast ht)
  have hw : (∑ t, (normal t : ℚ)) = 10 := by exact_mod_cast (by decide : (∑ t, normal t) = 10)
  have hc : (∑ x, uniform x * (cap x : ℚ)) = 32 := by
    simp only [uniform, ← Finset.mul_sum, ← Int.cast_sum, total]
    norm_num
  rw [hw,hc,expectation_scale] at h
  linarith

end Levine.FiveHatAnchor
