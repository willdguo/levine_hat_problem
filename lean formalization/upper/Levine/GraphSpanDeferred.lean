import Levine.GraphSpanKernelRoots

/-! Filter the bucket once for each closed edge set. Carry an unevaluated
cut mask until an endpoint is reached, then force it once for all prices.
The comparison with the original traversal holds for every terminal test. -/
namespace Levine.GraphCutSpan.Kernel
namespace Table

private theorem forced (n : Nat) (f : Nat → Bool) : withNat n f = f n := by
  cases n <;> rfl

private def pivot (c : Nat) := ((c+1) &&& (32767 ^^^ c)).log2

private def valid (c e : Nat) :=
  decide (e < 15) && !c.testBit e && decide ((c &&& (2^e-1)) = 2^e-1)

variable {r : Nat} (t : Table r)

private def eligible (closed e : Nat) :=
  (t.bucket e).filter fun p => (p.1 &&& closed) == 0

private def nextLower (closed last w : Nat) :=
  if pivot closed = last then w else 0

private theorem filter_all {α : Type} (xs : List α) (q : α → Bool) (f : α → Bool) :
    (xs.filter q).all f = xs.all (fun a => if q a then f a else true) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases h : q a <;> simp [h,ih]

def delayed (accept : Nat → List Nat → Bool) :
    Nat → Nat → Nat → Nat → Nat → List Nat → Bool
  | 0, _, _, _, m, stars => accept m stars
  | k+1, once, closed, lower, m, stars =>
    if closed = 32767 then accept m stars else
      let e := pivot closed
      valid closed e && (t.eligible closed e).all fun p =>
        if lower ≤ p.1 then
          withNat (once ^^^ p.1) fun o => withNat (closed ||| (once &&& p.1)) fun c =>
            let l := nextLower c e p.1
            delayed accept k o c l (m ||| shift p.2.val m 11) (p.1 :: stars)
        else true

private theorem lower_iff (closed last lo w : Nat) :
    decide (nextLower closed last lo ≤ w) =
      (pivot closed != last || decide (lo ≤ w)) := by
  by_cases h : pivot closed = last <;> simp [nextLower,h]

theorem delayed_eq (accept : Nat → List Nat → Bool) (k once closed last lo m : Nat)
    (stars : List Nat) :
    t.delayed accept k once closed (nextLower closed last lo) m stars =
      t.visit accept k once closed last lo m stars := by
  induction k generalizing once closed last lo m stars with
  | zero => rfl
  | succ k ih =>
    by_cases done : closed = 32767
    · simp [delayed,visit,done]
    rw [delayed,visit,if_neg done,if_neg done]
    simp only [eligible,filter_all,forced]
    apply congrArg (fun a => valid closed (pivot closed) && a)
    apply congrArg (List.all (t.bucket (pivot closed)))
    funext pair
    rcases pair with ⟨w,j⟩
    dsimp only
    have test := lower_iff closed last lo w
    have order : nextLower closed last lo ≤ w ↔
        (pivot closed != last || decide (lo ≤ w)) = true := by rw [← test,decide_eq_true_eq]
    have eq : ((closed+1) &&& (32767 ^^^ closed)).log2 = pivot closed := rfl
    simp only [eq, order]
    by_cases clear : (w &&& closed) == 0
    · simp only [clear,Bool.true_and,if_true]
      split
      · exact ih _ _ _ _ _ _
      · rfl
    · simp [clear]

def quickSlot (terminal : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.delayed (fun m xs => withNat m (fun n => t.chart.stop terminal n xs)) 29 p.1 0 (nextLower 0 0 p.1)
      (1 ||| shift p.2.val 1 11) [p.1]

theorem quickSlot_eq (terminal : Nat → List Nat → Bool) :
    t.quickSlot terminal = t.slot terminal := by
  funext j
  simp only [quickSlot,slot,forced,delayed_eq]
  rfl

theorem run_of_quick_segment (terminal : Nat → List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (ok : Segment (t.quickSlot terminal) 0 n) :
    t.run terminal = true := by
  rw [quickSlot_eq] at ok
  exact t.run_of_segment terminal size ok

end Table
end Levine.GraphCutSpan.Kernel
