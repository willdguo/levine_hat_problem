import Levine.GraphSpanWideSimple

/-!
A wide simple search can have one expensive continuation among many short
ones. A path records successive indices into the surviving children, with
the most recent index first. Each split checks the child count in Lean.
At a terminal the sole child is the unchanged terminal, so a split alone
can never turn an unpaid leaf into an empty list.
-/
namespace Levine.GraphCutSpan.Kernel.Table

open Interval
open private hole available minStar from Levine.GraphSpanFlat

private structure Stage where
  fuel : Nat
  once : Nat
  closed : Nat
  lower : Nat
  span : Nat
  stars : List Nat

variable {r : Nat} (t : Table r) (keep allowed : Nat)

private def children : Nat → Nat → Nat → Nat → Nat → List Nat → List Stage
  | 0, o, c, l, m, xs => [⟨0,o,c,l,m,xs⟩]
  | k+1, o, c, l, m, xs =>
    if c = 32767 then [⟨k+1,o,c,l,m,xs⟩] else
      let e := hole c
      (available t c e).flatMap fun p =>
        if l ≤ p.1 then
          let z := c ||| (o &&& p.1)
          if allowed.testBit z && fits keep p.1 xs then
            [⟨k, o ^^^ p.1, z, minStar z e p.1, m ||| shift p.2.val m 11, p.1 :: xs⟩]
          else []
        else []

private def finishStage (accept : Nat → List Nat → Bool) (s : Stage) :=
  t.wideSkipSimple keep allowed accept s.fuel s.once s.closed s.lower s.span s.stars

private theorem forceStep (n : Nat) (f : Nat → Bool) : withNat n f = f n := by cases n <;> rfl

private theorem of_children (accept : Nat → List Nat → Bool) (k o c l m : Nat) (xs : List Nat)
    (pass : ∀ s ∈ t.children keep allowed k o c l m xs,
      t.finishStage keep allowed accept s = true) :
    t.wideSkipSimple keep allowed accept k o c l m xs = true := by
  cases k with
  | zero => exact pass ⟨0,o,c,l,m,xs⟩ (by simp [children])
  | succ k =>
    by_cases done : c = 32767
    · exact pass ⟨k+1,o,c,l,m,xs⟩ (by simp [children,done])
    rw [wideSkipSimple,if_neg done]
    apply List.all_eq_true.mpr
    intro p hp
    simp only [forceStep]
    split
    · rename_i order
      split
      · rename_i eligible
        exact pass ⟨k, o ^^^ p.1, c ||| (o &&& p.1), minStar (c ||| (o &&& p.1)) (hole c) p.1,
          m ||| shift p.2.val m 11, p.1 :: xs⟩ (by
            rw [children,if_neg done]
            apply List.mem_flatMap.mpr
            exact ⟨p,hp,by simp [order,eligible]⟩)
      · rfl
    · rfl

private def stages (j : Nat) : List Nat → List Stage
  | [] => ((t.bucket 0)[j]?.toList).map fun p => ⟨29,p.1,0,p.1,grow 1 p.2.val,[p.1]⟩
  | i :: path =>
    ((stages j path)[i]?).toList.flatMap fun s =>
      t.children keep allowed s.fuel s.once s.closed s.lower s.span s.stars

def stageCount (j : Nat) (path : List Nat) := (t.stages keep allowed j path).length

def stageSlot (target : Nat) (leaf : List Nat → Bool) (j : Nat) (path : List Nat) (a : Nat) :=
  (t.stages keep allowed j path)[a]?.all
    (t.finishStage keep allowed (fun m xs => withNat m (fun n => t.chart.stop (onSpan r target leaf) n xs)))

theorem stage_of_children (target : Nat) (leaf : List Nat → Bool) (j : Nat)
    (path : List Nat) (i n : Nat)
    (size : (t.stageCount keep allowed j (i :: path) == n) = true)
    (checks : Segment (t.stageSlot keep allowed target leaf j (i :: path)) 0 n) :
    Segment (t.stageSlot keep allowed target leaf j path) i (i+1) := by
  intro a lo hi
  have eq : a = i := by omega
  subst a
  rw [stageSlot]
  cases h : (t.stages keep allowed j path)[i]? with
  | none => rfl
  | some s =>
    rw [Option.all_some,finishStage]
    apply t.of_children keep allowed
    intro q hq
    have member : q ∈ t.stages keep allowed j (i :: path) := by
      rw [stages,h]
      exact List.mem_flatMap.mpr ⟨s,by simp,hq⟩
    obtain ⟨b,hb,found⟩ := List.mem_iff_getElem.mp member
    have verified := checks b (Nat.zero_le _) (by rw [← beq_iff_eq.mp size]; exact hb)
    simpa only [stageSlot,List.getElem?_eq_getElem hb,found,Option.all_some] using verified

theorem wideSimple_of_stage (target : Nat) (leaf : List Nat → Bool) (j : Nat)
    (checked : Segment (t.stageSlot keep allowed target leaf j []) 0 1) :
    Segment (t.wideSimpleSlot keep allowed target leaf) j (j+1) := by
  intro a lo hi
  have eq : a = j := by omega
  subst a
  have proof := checked 0 (by decide) (by decide)
  rw [stageSlot,stages] at proof
  rw [wideSimpleSlot]
  cases h : (t.bucket 0)[j]? with
  | none => rfl
  | some p =>
    rw [h] at proof
    exact proof

end Levine.GraphCutSpan.Kernel.Table
