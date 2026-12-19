import Levine.GraphSpanFlatInterval

/-! Check an entire interval of possible final spans using at most five
prices. The upper space may be an overestimate. Only containment of the
remaining star labels needs to be verified. -/
namespace Levine.GraphCutSpan.Kernel.Interval

variable {r : Nat}

def paid (t : Chart r) (m : Nat) := !fibers r m || t.bipartite m || t.scored m

def covers (n u : Nat) := (n &&& u) == u

theorem subset {n u : Nat} (h : covers n u = true) : Subset u n := by
  intro x hx
  have same := congrArg (fun z : Nat => z.testBit x) (beq_iff_eq.mp h)
  simpa only [Nat.testBit_and,hx,Bool.and_true] using same

private def next (d u m : Nat) := ((u ^^^ (u &&& m)).log2) % 2^d

def narrow (t : Chart r) (m u : Nat) : Bool :=
  if covers m u then paid t m else
    let a := next (r+4) u m
    let s := grow m a
    if covers s u then paid t m && paid t s else
      let b := next (r+4) u s
      let top := grow s b
      covers top u && paid t m && paid t s && paid t top &&
        paid t (grow m b) && paid t (grow m (a ^^^ b))

theorem sound {t : Chart r} {m u : Nat} (hd : r + 4 ≤ 8)
    (sm : Space (r+4) m) (ok : narrow t m u = true) :
    ∃ n, Space (r+4) n ∧ Subset m n ∧ Subset u n ∧
      ∀ w, Space (r+4) w → Subset m w → Subset w n → paid t w = true := by
  rw [narrow] at ok
  split at ok
  · rename_i all
    refine ⟨m,sm,fun _ h => h,subset all,?_⟩
    intro w _ lo hi
    rwa [hi.antisymm lo]
  let a := next (r+4) u m
  let s := grow m a
  have ha : a < 2^(r+4) := Nat.mod_lt _ (Nat.two_pow_pos _)
  have ss : Space (r+4) s := space_grow hd sm ha
  by_cases one : covers s u = true
  · have both : (paid t m && paid t s) = true := by
      simpa only [a,s,one,if_true] using ok
    obtain ⟨base,top⟩ := Bool.and_eq_true_iff.mp both
    refine ⟨s,ss,includes m a,subset one,?_⟩
    intro w sw lo hi
    rcases dichotomy hd sm sw ha lo hi with e | e
    · rwa [e]
    · rwa [e]
  let b := next (r+4) u s
  let top := grow s b
  have hb : b < 2^(r+4) := Nat.mod_lt _ (Nat.two_pow_pos _)
  have all : (covers top u && paid t m && paid t s && paid t top &&
      paid t (grow m b) && paid t (grow m (a ^^^ b))) = true := by
    change (if covers s u then _ else _) = true at ok
    rw [if_neg one] at ok
    exact ok
  simp only [Bool.and_eq_true] at all
  obtain ⟨⟨⟨⟨⟨cover,base⟩,left⟩,both⟩,right⟩,diag⟩ := all
  refine ⟨top,space_grow hd ss hb,(includes m a).trans (includes s b),subset cover,?_⟩
  intro w sw lo hi
  rcases five hd sm sw ha hb lo hi with e | e | e | e | e
  · rwa [e]
  · rwa [e]
  · rwa [e]
  · rwa [e]
  · rwa [e]

end Levine.GraphCutSpan.Kernel.Interval
