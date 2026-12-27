import Levine.GraphSpanSimple
import Levine.GraphSpanWideTarget

/-!
Restrict a chart search to layouts where every two vertex stars have at
most one common retained edge. The proof of separation already supplied
to FixedSpaces.safeSimple excludes a second common edge in every physical
layout. This version keeps the full eleven-bit span translation, including
for the suffixes checked independently below.
-/
namespace Levine.GraphCutSpan.Kernel.Table

open Interval
open private hole available minStar from Levine.GraphSpanFlat

private theorem force_bool (n : Nat) (f : Nat → Bool) :
    withNat n f = f n := by cases n <;> rfl

variable {r : Nat} (t : Table r)

def wideSkipSimple (keep allowed : Nat) (accept : Nat → List Nat → Bool) :
    Nat → Nat → Nat → Nat → Nat → List Nat → Bool
  | 0, _, _, _, m, stars => accept m stars
  | k+1, once, closed, lower, m, stars =>
    if closed = 32767 then accept m stars else
      let e := hole closed
      (available t closed e).all fun p =>
        if lower ≤ p.1 then
          withNat (closed ||| (once &&& p.1)) fun c =>
            if allowed.testBit c && fits keep p.1 stars then
              withNat (once ^^^ p.1) fun o =>
                wideSkipSimple keep allowed accept k o c (minStar c e p.1)
                  (m ||| shift p.2.val m 11) (p.1 :: stars)
            else true
        else true

private theorem wide_skip_guard (keep allowed target : Nat) (leaf : List Nat → Bool)
    (k o c lower m : Nat) (xs : List Nat) :
    t.pruned allowed (t.chart.stop (onSpan r target (guarded keep leaf))) k o c lower m xs =
      if simple keep xs then
        t.wideSkipSimple keep allowed (t.chart.stop (onSpan r target leaf)) k o c lower m xs
      else true := by
  induction k generalizing o c lower m xs with
  | zero => cases eq : simple keep xs <;> simp [pruned, wideSkipSimple, Chart.stop, onSpan, guarded, eq]
  | succ k ih =>
    simp only [pruned, wideSkipSimple, force_bool]
    by_cases h : c = 32767
    · cases eq : simple keep xs <;> simp [Chart.stop, onSpan, guarded, eq, h]
    simp only [if_neg h]
    cases eq : simple keep xs with
    | false =>
      simp only [Bool.false_eq_true, ↓reduceIte]
      apply List.all_eq_true.mpr
      intro p _
      simp [ih, simple, eq]
    | true =>
      simp only [↓reduceIte]
      apply congrArg (List.all _)
      funext p
      rw [ih]
      simp only [simple, eq, Bool.true_and, Bool.and_eq_true, ite_and]

def wideSimpleSlot (keep allowed target : Nat) (leaf : List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.wideSkipSimple keep allowed (fun m xs => withNat m (fun n => t.chart.stop (onSpan r target leaf) n xs))
      29 p.1 0 p.1 (grow 1 p.2.val) [p.1]

theorem run_of_wideSimple_segment (allowed : Nat) (cert : (t.flats == allowed) = true)
    (keep target : Nat) (leaf : List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (good : t.wellFormed = true)
    (ok : Segment (t.wideSimpleSlot keep allowed target leaf) 0 n) :
    t.run (onSpan r target (guarded keep leaf)) = true := by
  apply t.run_of_wideTarget_segment allowed cert _ size good
  have eq : t.wideTargetSlot allowed (onSpan r target (guarded keep leaf)) =
      t.wideSimpleSlot keep allowed target leaf := by
    funext j
    rw [wideTargetSlot, wideSimpleSlot]
    apply congrArg (fun f => Option.all f (t.bucket 0)[j]?)
    funext p
    simp only [force_bool, wide_skip_guard, simple, fits, List.all_nil, Bool.and_true, ↓reduceIte]
  rw [eq]
  exact ok

/- Check independent groups of suffixes after a short prefix. -/
private structure Partial where
  fuel : Nat
  once : Nat
  closed : Nat
  lower : Nat
  span : Nat
  stars : List Nat

variable (keep allowed : Nat)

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
              (m ||| shift p.2.val m 11) (p.1 :: xs)
          else []
        else []

private def finish (accept : Nat → List Nat → Bool) (s : Partial) :=
  t.wideSkipSimple keep allowed accept s.fuel s.once s.closed s.lower s.span s.stars

private theorem force (n : Nat) (f : Nat → Bool) : withNat n f = f n := by cases n <;> rfl

private theorem suffixes (accept : Nat → List Nat → Bool) (d k o c l m : Nat) (xs : List Nat)
    (pass : ∀ s ∈ t.splitAfter keep allowed d k o c l m xs, t.finish keep allowed accept s = true) :
    t.wideSkipSimple keep allowed accept k o c l m xs = true := by
  induction d generalizing k o c l m xs with
  | zero => exact pass ⟨k,o,c,l,m,xs⟩ (by simp [splitAfter])
  | succ d ih =>
    cases k with
    | zero => exact pass ⟨0,o,c,l,m,xs⟩ (by simp [splitAfter])
    | succ k =>
      by_cases done : c = 32767
      · exact pass ⟨k+1,o,c,l,m,xs⟩ (by simp [splitAfter,done])
      rw [wideSkipSimple,if_neg done]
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

def widePrefixCount (depth j : Nat) := (t.prefixes keep allowed depth j).length

def widePrefixSlot (target : Nat) (leaf : List Nat → Bool) (depth j a : Nat) :=
  (t.prefixes keep allowed depth j)[a]?.all
    (t.finish keep allowed (fun m xs => withNat m (fun n => t.chart.stop (onSpan r target leaf) n xs)))

theorem wideSimple_of_prefixes (target : Nat) (leaf : List Nat → Bool) (depth j n : Nat)
    (size : (t.widePrefixCount keep allowed depth j == n) = true)
    (checks : Segment (t.widePrefixSlot keep allowed target leaf depth j) 0 n) :
    Segment (t.wideSimpleSlot keep allowed target leaf) j (j+1) := by
  intro a lo hi
  have eq : a = j := by omega
  subst a
  rw [wideSimpleSlot]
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
    simpa only [widePrefixSlot,List.getElem?_eq_getElem hb,found,Option.all_some] using verified

end Levine.GraphCutSpan.Kernel.Table
