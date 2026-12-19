import Levine.ChartWalshWeighted

/-! A weighted loss can require many independent groups of endpoint
equations. Check the groups separately and record the precise mask
to which the verified price applies. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot

open LocalDoubleCut.Polar PhysicalCutMasks.Exterior

variable {r k m : ℕ}

structure Ticket (r k : ℕ) where
  mask : ℕ
  valid : ∃ (p : Certificate) (gs : List (LinearGroup r)), Price.paid k mask p gs = true

def balance (m : ℕ) (c : Certificate) (xs : List (LinearGroup r)) :=
  distinct (xs.map LinearGroup.data) 0 &&
    decide (0 ≤ c.gain (r:=r) m + 5*(((xs.map LinearGroup.data).map Group.loss).sum : ℤ))

theorem paid_of_groups (c : Certificate) (xs : List (LinearGroup r))
    (cap : shape r (fastColumn r k) c = true)
    (valid : xs.all (Price.valid k m c) = true)
    (bound : balance m c xs = true) : Price.paid k m c xs = true := by
  simpa only [Price.paid, cap, valid, Bool.true_and] using bound

theorem valid_cons {α : Type} {f : α → Bool} {x : α} {xs : List α}
    (h : f x = true) (t : xs.all f = true) : (x :: xs).all f = true := by
  simp [h,t]

def paidMask (xs : Array (Ticket r k)) (a m : ℕ) :=
  xs[a]?.any fun t => t.mask == m

theorem paidMask_safe (patterns : Patterns r) (xs : Array (Ticket r k)) :
    Spaces.Safe r k (paidMask xs) := by
  intro n i j _ _ chart rank a m rep ok f high
  unfold paidMask at ok
  cases e : xs[a]? with
  | none => simp [e] at ok
  | some q =>
    simp only [e, Option.any_some, beq_iff_eq] at ok
    subst m
    obtain ⟨p, gs, done⟩ := q.valid
    exact (Price.rejects patterns rep chart rank p gs done high).elim

end Levine.ChartWalshPrice.Adaptive.Pivot
