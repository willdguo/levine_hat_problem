import Levine.GraphSpanFlatPrice
import Batteries.Tactic.OpenPrivate

/-! A finished edge can receive no further vertex. For each slot the
packed columns bound the labels of stars missing that slot. Intersecting
the columns for finished edges therefore bounds every remaining star.
If all subspaces in the resulting interval have a price, the proof
discharges every continuation of the current search node at once. -/
namespace Levine.GraphCutSpan.Kernel.Table

open private hole available minStar first_clear star_info from Levine.GraphSpanFlat
open Interval

private def column (d packed j : Nat) := (packed >>> (2^d*j)) % 2^(2^d)

private def restrict (d packed c j m : Nat) :=
  if c.testBit j then column d packed j &&& m else m

private def spare (d packed c : Nat) :=
  (List.range 15).foldr (restrict d packed c) (2^(2^d)-1)

variable {r : Nat} (t : Table r)

def validColumns (packed : Nat) :=
  (List.range 15).all fun e => (t.bucket e).all fun p =>
    (List.range 15).all fun j => p.1.testBit j || (column (r+4) packed j).testBit p.2.val

private def Contains (c n : Nat) := ∀ e, e < 15 → ∀ p ∈ t.bucket e,
  p.1 &&& c = 0 → n.testBit p.2.val = true

private theorem spare_contains {packed : Nat} (valid : t.validColumns packed = true) (c : Nat) :
    t.Contains c (spare (r+4) packed c) := by
  intro e he p hp disjoint
  have row := List.all_eq_true.mp (List.all_eq_true.mp valid e (List.mem_range.mpr he)) p hp
  unfold spare
  have all (xs : List Nat) (bound : ∀ j ∈ xs, j < 15) :
      (xs.foldr (restrict (r+4) packed c) (2^(2^(r+4))-1)).testBit p.2.val = true := by
    induction xs with
    | nil =>
      rw [List.foldr_nil, Nat.testBit_two_pow_sub_one]
      exact decide_eq_true p.2.isLt
    | cons j xs ih =>
      have rest := ih (fun i h => bound i (List.mem_cons_of_mem j h))
      rw [List.foldr_cons,restrict]
      split
      · rename_i shut
        have bit := congrArg (fun n : Nat => n.testBit j) disjoint
        simp only [Nat.testBit_and, shut, Bool.and_true, Nat.zero_testBit] at bit
        have hit := List.all_eq_true.mp row j (List.mem_range.mpr (bound j List.mem_cons_self))
        simp only [bit, Bool.false_or] at hit
        rw [Nat.testBit_and, rest, hit, Bool.and_true]
      · exact rest
  exact all _ (fun _ h => List.mem_range.mp h)

private theorem inherited {n c o u : Nat} (inside : t.Contains c n) :
    t.Contains (c ||| (o &&& u)) n := by
  intro e he p hp fits
  apply inside _ he _ hp
  apply Nat.eq_of_testBit_eq
  intro i
  have h := congrArg (fun z : Nat => z.testBit i) fits
  simp only [Nat.testBit_and,Nat.testBit_or,Nat.zero_testBit] at h ⊢
  cases a : p.1.testBit i <;> cases b : c.testBit i <;> simp [a,b] at h ⊢

private theorem forced (n : Nat) (f : Nat → Bool) : withNat n f = f n := by cases n <;> rfl

private theorem finished (terminal : Nat → List Nat → Bool) {m : Nat} (s : List Nat)
    (ok : paid t.chart m = true) :
    withNat m (fun z => t.chart.stop terminal z s) = true := by
  rw [forced]
  exact Bool.or_eq_true_iff.mpr (Or.inl ok)

private theorem interval (hd : r+4 ≤ 8) (good : t.wellFormed = true)
    (terminal : Nat → List Nat → Bool) (k o c lower m n : Nat) (s : List Nat)
    (small : c < 2^15) (availableLabels : t.Contains c n)
    (sm : Space (r+4) m) (sn : Space (r+4) n) (sub : Interval.Subset m n)
    (all : ∀ w, Space (r+4) w → Interval.Subset m w → Interval.Subset w n → paid t.chart w = true) :
    t.pruned t.flats (fun z xs => withNat z (fun y => t.chart.stop terminal y xs))
      k o c lower m s = true := by
  induction k generalizing o c lower m s with
  | zero => exact t.finished terminal s (all _ sm (fun _ h => h) sub)
  | succ k ih =>
    rw [pruned]
    by_cases full : c = 32767
    · rw [if_pos full]
      exact t.finished terminal s (all _ sm (fun _ h => h) sub)
    rw [if_neg full]
    apply List.all_eq_true.mpr
    intro p mem
    obtain ⟨hp,clear⟩ := List.mem_filter.mp mem
    have e := (first_clear small full).1
    have size : c ||| (o &&& p.1) < 2^15 := Nat.or_lt_two_pow small
      (Nat.lt_of_le_of_lt Nat.and_le_right (star_info t good e hp).2.1)
    have label := availableLabels _ e _ hp (beq_iff_eq.mp clear)
    simp only [forced] at ih ⊢
    split
    · split
      · apply ih _ _ _ (grow m p.2.val) _ size (t.inherited availableLabels)
          (space_grow hd sm p.2.isLt) (lift hd sm sn sub label)
        intro w sw lo hi
        exact all w sw ((includes _ _).trans lo) hi
      · rfl
    · rfl


private def bulk (packed allowed : Nat) (terminal : Nat → List Nat → Bool) :
    Nat → Nat → Nat → Nat → Nat → List Nat → Bool
  | 0, _, _, _, m, s => withNat m (fun z => t.chart.stop terminal z s)
  | k+1, o, c, lower, m, s =>
    if c = 32767 then withNat m (fun z => t.chart.stop terminal z s) else
    if narrow t.chart m (spare (r+4) packed c) then true else
      let e := hole c
      (available t c e).all fun p =>
        if lower ≤ p.1 then
          withNat (c ||| (o &&& p.1)) fun c' =>
            if allowed.testBit c' then
              withNat (o ^^^ p.1) fun o' =>
                withNat (grow m p.2.val) fun n =>
                  bulk packed allowed terminal k o' c' (minStar c' e p.1) n (p.1 :: s)
            else true
        else true

def bulkSlot (packed : Nat) (terminal : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.bulk packed t.flats terminal 29 p.1 0 p.1 (grow 1 p.2.val) [p.1]

private theorem bulk_pruned (hd : r+4 ≤ 8) (good : t.wellFormed = true)
    (packed : Nat) (valid : t.validColumns packed = true)
    (terminal : Nat → List Nat → Bool) (k o c lower m : Nat) (s : List Nat)
    (small : c < 2^15) (sm : Space (r+4) m)
    (ok : t.bulk packed t.flats terminal k o c lower m s = true) :
    t.pruned t.flats (fun z xs => withNat z (fun y => t.chart.stop terminal y xs))
      k o c lower m s = true := by
  induction k generalizing o c lower m s with
  | zero => exact ok
  | succ k ih =>
    rw [bulk] at ok
    by_cases full : c = 32767
    · rw [if_pos full] at ok
      rw [pruned,if_pos full]
      exact ok
    rw [if_neg full] at ok
    split at ok
    · rename_i cheap
      obtain ⟨n,sn,sub,cover,all⟩ := Interval.sound hd sm cheap
      refine t.interval hd good terminal _ _ _ _ _ n _ small ?_ sm sn sub all
      intro e he p hp fits
      exact cover _ (t.spare_contains valid c e he p hp fits)
    · rw [pruned,if_neg full]
      apply List.all_eq_true.mpr
      intro p mem
      have child := List.all_eq_true.mp ok p mem
      obtain ⟨hp,_⟩ := List.mem_filter.mp mem
      have e := (first_clear small full).1
      have size : c ||| (o &&& p.1) < 2^15 := Nat.or_lt_two_pow small
        (Nat.lt_of_le_of_lt Nat.and_le_right (star_info t good e hp).2.1)
      simp only [forced] at child ih ⊢
      by_cases order : lower ≤ p.1
      · rw [if_pos order] at child ⊢
        by_cases fits : t.flats.testBit (c ||| (o &&& p.1)) = true
        · rw [if_pos fits] at child ⊢
          exact ih _ _ _ _ _ size (space_grow hd sm p.2.isLt) child
        · rw [if_neg fits]
      · rw [if_neg order]

theorem run_of_bulk_segment (hd : r+4 ≤ 8) (packed : Nat) (terminal : Nat → List Nat → Bool)
    {n : Nat} (size : (t.bucket 0).length ≤ n) (good : t.wellFormed = true)
    (valid : t.validColumns packed = true) (ok : Segment (t.bulkSlot packed terminal) 0 n) :
    t.run terminal = true := by
  apply t.run_of_flat_segment terminal size good
  intro j lo hi
  have paid := ok j lo hi
  rw [bulkSlot] at paid
  rw [flatSlot]
  cases hit : (t.bucket 0)[j]? with
  | none => rfl
  | some p =>
    rw [hit,Option.all_some] at paid
    rw [Option.all_some]
    exact t.bulk_pruned hd good packed valid terminal _ _ _ _ _ _ (by decide)
      (space_grow hd (initial _) p.2.isLt) paid

end Levine.GraphCutSpan.Kernel.Table
