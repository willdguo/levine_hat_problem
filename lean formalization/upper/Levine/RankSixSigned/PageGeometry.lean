import Mathlib.Tactic

/-! A parity relation on three loopless edges gives an actual triangle.
This statement allows all orientations and an arbitrary ambient set of hats. -/
namespace Levine.RankSixSigned

def connects {α : Type*} (p : α × α) (x y : α) : Prop :=
  (p.1 = x ∧ p.2 = y) ∨ (p.1 = y ∧ p.2 = x)

def crosses {α : Type*} [DecidableEq α] (p : α × α) (x : α) : Bool :=
  decide (x = p.1) != decide (x = p.2)

theorem page_of_parity {α : Type*} [DecidableEq α] (a b c d e f : α)
    (hab : a ≠ b) (hcd : c ≠ d) (hef : e ≠ f)
    (even : ∀ x, crosses (a,b) x = (crosses (c,d) x != crosses (e,f) x)) :
    ∃ v, v ≠ a ∧ v ≠ b ∧
      ((connects (c,d) a v ∧ connects (e,f) b v) ∨
        (connects (c,d) b v ∧ connects (e,f) a v)) := by
  by_contra! absent
  have hA := even a
  have hB := even b
  have hC := even c
  have hD := even d
  have hE := even e
  have hF := even f
  have cExcluded := absent c
  have dExcluded := absent d
  have eExcluded := absent e
  have fExcluded := absent f
  clear absent even
  simp only [connects, crosses] at *
  grind

end Levine.RankSixSigned
