import Levine.GraphSpanSimple

/-! The largest first stars may admit thousands of completions. Compute all
surviving prefixes of a chosen depth, then check the suffixes in separate
kernel computations. Terminal states are carried along unchanged, so the
choice of depth does not limit the permitted layouts. -/
namespace Levine.GraphCutSpan.Kernel.Table

open Interval
open private hole available minStar from Levine.GraphSpanFlat

private structure Partial where
  fuel : Nat
  once : Nat
  closed : Nat
  lower : Nat
  span : Nat
  stars : List Nat

variable {r : Nat} (t : Table r) (keep allowed : Nat)

private def splitAfter : Nat → Nat → Nat → Nat → Nat → Nat → List Nat → List Partial
  | 0, k, o, c, l, m, xs => [⟨k,o,c,l,m,xs⟩]
  | _+1, 0, o, c, l, m, xs => [⟨0,o,c,l,m,xs⟩]
  | d+1, k+1, o, c, l, m, xs =>
    if c = 32767 then [⟨k+1,o,c,l,m,xs⟩] else
      let e := hole c
      (available t c e).flatMap fun p =>
        if l ≤ p.1 then
          let z := c ||| (o &&& p.1)
          if allowed.testBit z && fits keep p.1 xs then
            splitAfter d k (o ^^^ p.1) z (minStar z e p.1)
              (extendAt (r+4) m p.2.val) (p.1 :: xs)
          else []
        else []

private def finish (accept : Nat → List Nat → Bool) (s : Partial) :=
  t.skipSimple keep allowed accept s.fuel s.once s.closed s.lower s.span s.stars

private theorem force (n : Nat) (f : Nat → Bool) : withNat n f = f n := by cases n <;> rfl

private theorem suffixes (accept : Nat → List Nat → Bool) (d k o c l m : Nat) (xs : List Nat)
    (pass : ∀ s ∈ t.splitAfter keep allowed d k o c l m xs, t.finish keep allowed accept s = true) :
    t.skipSimple keep allowed accept k o c l m xs = true := by
  induction d generalizing k o c l m xs with
  | zero => exact pass ⟨k,o,c,l,m,xs⟩ (by simp [splitAfter])
  | succ d ih =>
    cases k with
    | zero => exact pass ⟨0,o,c,l,m,xs⟩ (by simp [splitAfter])
    | succ k =>
      by_cases done : c = 32767
      · exact pass ⟨k+1,o,c,l,m,xs⟩ (by simp [splitAfter,done])
      rw [skipSimple,if_neg done]
      apply List.all_eq_true.mpr
      intro p hp
      simp only [force]
      split
      · rename_i order
        split
        · rename_i eligible
          apply ih
          intro s hs
          apply pass
          rw [splitAfter,if_neg done]
          apply List.mem_flatMap.mpr
          exact ⟨p,hp,by simpa only [if_pos order, if_pos eligible] using hs⟩
        · rfl
      · rfl

private def prefixes (depth j : Nat) :=
  ((t.bucket 0)[j]?.toList).flatMap fun p =>
    t.splitAfter keep allowed depth 29 p.1 0 p.1 (grow 1 p.2.val) [p.1]

def prefixCount (depth j : Nat) := (t.prefixes keep allowed depth j).length

def prefixSlot (target : Nat) (leaf : List Nat → Bool) (depth j a : Nat) :=
  (t.prefixes keep allowed depth j)[a]?.all
    (t.finish keep allowed (fun m xs => withNat m (fun n => t.chart.stop (onSpan r target leaf) n xs)))

theorem simple_of_prefixes (target : Nat) (leaf : List Nat → Bool) (depth j n : Nat)
    (size : (t.prefixCount keep allowed depth j == n) = true)
    (checks : Segment (t.prefixSlot keep allowed target leaf depth j) 0 n) :
    Segment (t.simpleSlot keep allowed target leaf) j (j+1) := by
  intro a lo hi
  have eq : a = j := by omega
  subst a
  rw [simpleSlot]
  cases h : (t.bucket 0)[j]? with
  | none => rfl
  | some p =>
    rw [Option.all_some]
    apply t.suffixes keep allowed _ depth
    intro s hs
    have member : s ∈ t.prefixes keep allowed depth j := by
      rw [prefixes,h]
      exact List.mem_flatMap.mpr ⟨p,by simp,hs⟩
    obtain ⟨b,hb,found⟩ := List.mem_iff_getElem.mp member
    have verified := checks b (Nat.zero_le _) (by rw [← beq_iff_eq.mp size]; exact hb)
    simpa only [prefixSlot,List.getElem?_eq_getElem hb,found,Option.all_some] using verified

end Levine.GraphCutSpan.Kernel.Table
