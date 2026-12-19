import Levine.GraphSpanDeferred

/-! Prune a partial graph when an unfinished edge has no possible
remaining endpoint. A remaining vertex star must avoid every edge
that already has both endpoints. We test this for all 32768 sets of
finished edges at once. The proof below only needs that every
completable state passes this test. -/
namespace Levine.GraphCutSpan.Kernel.Table

private def hole (c : Nat) := ((c+1) &&& (32767 ^^^ c)).log2

private def available {r : Nat} (t : Table r) (closed e : Nat) :=
  (t.bucket e).filter fun p => (p.1 &&& closed) == 0

private def minStar (closed last w : Nat) :=
  if hole closed = last then w else 0

/-- Bit c is set if c fits in d bits and avoids all bits of w. -/
def disjointBits (w : Nat) : Nat → Nat
  | 0 => 1
  | d+1 =>
    let lo := disjointBits w d
    if w.testBit d then lo else lo ||| (lo <<< (2^d))

private def fullWord : Nat := (1 <<< 32768) - 1

private def possible (xs : List Nat) (e : Nat) :=
  xs.foldr (fun w m => if w.testBit e then disjointBits w 15 ||| m else m)
    (fullWord ^^^ disjointBits (2^e) 15)

variable {r : Nat} (t : Table r)

private def labels := (List.range 15).flatMap fun e => (t.bucket e).map Prod.fst

def flats :=
  (List.range 15).foldr (fun e m => possible t.labels e &&& m) fullWord

def pruned (allowed : Nat) (accept : Nat → List Nat → Bool) :
    Nat → Nat → Nat → Nat → Nat → List Nat → Bool
  | 0, _, _, _, m, stars => accept m stars
  | k+1, once, closed, lower, m, stars =>
    if closed = 32767 then accept m stars else
      let e := hole closed
      (t.available closed e).all fun p =>
        if lower ≤ p.1 then
          withNat (closed ||| (once &&& p.1)) fun c =>
            if allowed.testBit c then
              withNat (once ^^^ p.1) fun o =>
                pruned allowed accept k o c (minStar c e p.1)
                  (m ||| shift p.2.val m 11) (p.1 :: stars)
            else true
        else true

def flatSlot (terminal : Nat → List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.pruned t.flats (fun m xs => withNat m (fun n => t.chart.stop terminal n xs))
      29 p.1 0 p.1 (1 ||| shift p.2.val 1 11) [p.1]

private def clean (w c d : Nat) :=
  ∀ i, i < d → c.testBit i = true → w.testBit i = false

private theorem disjoint_read (w d c : Nat) :
    (disjointBits w d).testBit c = true ↔ c < 2^d ∧ clean w c d := by
  induction d generalizing c with
  | zero =>
    rw [disjointBits,show (1:Nat)=2^0 by rfl,Nat.testBit_two_pow,decide_eq_true_eq]
    have triv : clean w c 0 := fun i hi => (Nat.not_lt_zero i hi).elim
    rw [Nat.pow_zero, and_iff_left triv]
    omega
  | succ d ih =>
    have step (n : Nat) :
        clean w n (d+1) ↔ clean w n d ∧ (n.testBit d = true → w.testBit d = false) := by
      constructor
      · exact fun h => ⟨fun i hi => h i (by omega), h d (by omega)⟩
      · rintro ⟨ha,hb⟩ i hi
        rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hi) with rfl|lt
        · exact hb
        · exact ha i lt
    rw [disjointBits, Nat.pow_succ, step]
    by_cases low : c < 2^d
    · have no : ¬ c ≥ 2^d := by omega
      cases w.testBit d <;>
        simp [Nat.testBit_or, Nat.testBit_shiftLeft, no, Nat.testBit_lt_two_pow low,
          ih,low,show c < 2^d * 2 by omega]
    have ge : c ≥ 2^d := by omega
    have h0 : (disjointBits w d).testBit c = false := by
      cases h : (disjointBits w d).testBit c
      · rfl
      exact (low ((ih c).mp h).1).elim
    by_cases small : c < 2^d * 2
    · have rem : c - 2^d < 2^d := by omega
      have bit (i : Nat) : c.testBit i =
          if i < d then (c-2^d).testBit i else Nat.testBit 1 (i-d) := by
        have eq : c = 2^d * 1 + (c-2^d) := by omega
        exact (congrArg (fun n : Nat => n.testBit i) eq).trans (Nat.testBit_two_pow_mul_add _ rem _)
      have high : c.testBit d = true := by rw [bit,if_neg (Nat.lt_irrefl _),Nat.sub_self]; rfl
      have eq : clean w c d ↔ clean w (c-2^d) d := by
        constructor
        · intro h i hi present
          exact h i hi (by rw [bit,if_pos hi]; exact present)
        · intro h i hi present
          rw [bit,if_pos hi] at present
          exact h i hi present
      cases w.testBit d <;> simp [h0,Nat.testBit_or,Nat.testBit_shiftLeft,ge,ih,rem,small,eq,high]
    · have out : ¬ c-2^d < 2^d := by omega
      cases w.testBit d <;> simp [h0,Nat.testBit_or,Nat.testBit_shiftLeft,ih,small,out]

set_option exponentiation.threshold 32768 in
private theorem full_bit (c : Nat) (small : c < 2^15) : fullWord.testBit c = true := by
  rw [fullWord,Nat.shiftLeft_eq,Nat.one_mul]
  exact (Nat.testBit_two_pow_sub_one 32768 c).trans (decide_eq_true small)

private theorem possible_bit (xs : List Nat) (c e : Nat) (he : e < 15) (small : c < 2^15)
    (live : c.testBit e = false → ∃ w ∈ xs, w.testBit e = true ∧ w &&& c = 0) :
    (possible xs e).testBit c = true := by
  induction xs with
  | nil =>
    have hit : c.testBit e = true := by
      cases h : c.testBit e
      · obtain ⟨w,hw,_⟩ := live h
        contradiction
      rfl
    have miss : (disjointBits (2^e) 15).testBit c = false := by
      cases h : (disjointBits (2^e) 15).testBit c
      · rfl
      have fail := ((disjoint_read _ _ _).mp h).2 e he hit
      simp at fail
    simp [possible,Nat.testBit_xor,full_bit c small,miss]
  | cons w xs ih =>
    change (if w.testBit e then disjointBits w 15 ||| possible xs e else possible xs e).testBit c = true
    by_cases ok : w.testBit e = true ∧ w &&& c = 0
    · rw [if_pos ok.1,Nat.testBit_or,Bool.or_eq_true]
      refine .inl ((disjoint_read _ _ _).mpr ⟨small,?_⟩)
      intro i _ hi
      have h := congrArg (fun m : Nat => m.testBit i) ok.2
      simpa only [Nat.testBit_and,hi,Bool.and_true,Nat.zero_testBit] using h
    · have rest := ih (by
        intro h
        obtain ⟨a,ha,good⟩ := live h
        rcases List.mem_cons.mp ha with rfl|mem
        · exact (ok good).elim
        exact ⟨_,mem,good⟩)
      cases w.testBit e <;> simp [rest,Nat.testBit_or]

private def Live (c : Nat) := ∀ e, e < 15 → c.testBit e = false →
  ∃ w ∈ t.labels, w.testBit e = true ∧ w &&& c = 0

private theorem live_flat {c : Nat} (small : c < 2^15) (h : t.Live c) :
    t.flats.testBit c = true := by
  suffices ∀ es : List Nat, (∀ e ∈ es, e < 15) →
      (es.foldr (fun e m => possible t.labels e &&& m) fullWord).testBit c = true from
    this _ (fun _ he => List.mem_range.mp he)
  intro es
  induction es with
  | nil => exact fun _ => full_bit c small
  | cons e es ih =>
    intro all
    have he := all e (by simp)
    rw [List.foldr_cons,Nat.testBit_and,possible_bit t.labels c e he small (h e he),Bool.true_and]
    exact ih (fun a ha => all a (List.mem_cons_of_mem _ ha))

/-- Adding one sets the first clear bit and clears every lower bit.
Induction on the width avoids enumerating all the masks. -/
private theorem carry (d c : Nat) (small : c < 2^d - 1) :
    ∃ e < d, (c+1) &&& ((2^d-1) ^^^ c) = 2^e ∧ c.testBit e = false ∧
      ∀ j < e, c.testBit j = true := by
  induction d generalizing c with
  | zero => simp at small
  | succ d ih =>
    have pos : 0 < 2^d := Nat.two_pow_pos d
    have ub := small
    rw [Nat.pow_succ] at ub
    by_cases even : c % 2 = 0
    · refine ⟨0,Nat.zero_lt_succ _,?_,?_,fun j hj => (Nat.not_lt_zero _ hj).elim⟩
      · apply Nat.eq_of_testBit_eq
        intro j
        rw [Nat.testBit_and, Nat.testBit_xor, Nat.testBit_two_pow_sub_one, Nat.testBit_two_pow]
        cases j with
        | zero =>
          have odd : (c+1)%2 = 1 := by omega
          simp [Nat.testBit_zero,even,odd]
        | succ j =>
          by_cases low : j+1 < d+1
          · rw [Nat.testBit_succ, Nat.testBit_succ, show (c+1)/2=c/2 by omega]
            cases (c/2).testBit j <;> simp [low]
          · have enough : c+1 < 2^(j+1) :=
              Nat.lt_of_lt_of_le (by omega : c+1 < 2^(d+1)) (Nat.pow_le_pow_right (by decide) (by omega))
            simp [Nat.testBit_lt_two_pow enough]
      · simp [Nat.testBit_zero,even]
    obtain ⟨e,he,eq,miss,prev⟩ := ih (c/2) (by omega)
    refine ⟨e+1,by omega,?_,by rw [Nat.testBit_succ]; exact miss,?_⟩
    · apply Nat.eq_of_testBit_eq
      intro j
      rw [Nat.testBit_and, Nat.testBit_xor, Nat.testBit_two_pow_sub_one, Nat.testBit_two_pow]
      cases j with
      | zero =>
        have pair : (c+1)%2 = 0 := by omega
        simp [Nat.testBit_zero,pair]
      | succ j =>
        have h := congrArg (fun n : Nat => n.testBit j) eq
        rw [Nat.testBit_succ, Nat.testBit_succ, show (c+1)/2=c/2+1 by omega]
        simpa only [Nat.testBit_and,Nat.testBit_xor,Nat.testBit_two_pow_sub_one,
          Nat.testBit_two_pow,Nat.succ_lt_succ_iff,Nat.succ.injEq] using h
    · intro j hj
      cases j with
      | zero =>
        rw [Nat.testBit_zero, decide_eq_true_eq]
        omega
      | succ j => rw [Nat.testBit_succ]; exact prev j (by omega)

private theorem first_clear {c : Nat} (small : c < 2^15) (openEdge : c ≠ 32767) :
    hole c < 15 ∧ c.testBit (hole c) = false ∧ c &&& (2^(hole c)-1) = 2^(hole c)-1 := by
  obtain ⟨e,he,h0,miss,prev⟩ := carry 15 c (by omega)
  have h : hole c = e := by
    change ((c+1) &&& ((2^15-1) ^^^ c)).log2 = e
    rw [h0, Nat.log2_two_pow]
  rw [h]
  refine ⟨he, miss, Nat.eq_of_testBit_eq ?_⟩
  intro j
  rw [Nat.testBit_and,Nat.testBit_two_pow_sub_one]
  by_cases low : j < e
  · simp [prev j low]
  · simp [low]

/-- A bucket contains stars with the indicated edge. The fuel argument
uses the fact that each choice supplies an endpoint on that edge. -/
def wellFormed :=
  (List.range 15).all fun e => (t.bucket e).all fun p =>
    decide (p.1 < 2^15) && p.1.testBit e

private theorem star_info (good : t.wellFormed = true) {e : Nat} (he : e < 15)
    {p : Nat × Fin (2^(r+4))} (hp : p ∈ t.bucket e) :
    p.1 ∈ t.labels ∧ p.1 < 2^15 ∧ p.1.testBit e = true := by
  have slot := List.mem_range.mpr he
  have h := List.all_eq_true.mp (List.all_eq_true.mp good e slot) p hp
  exact ⟨List.mem_flatMap.mpr ⟨e,slot,List.mem_map.mpr ⟨p,hp,rfl⟩⟩,
    of_decide_eq_true (Bool.and_eq_true_iff.mp h).1, (Bool.and_eq_true_iff.mp h).2⟩

/-- A later completion gives an earlier one by restoring the chosen star. -/
private theorem live_before {c w o : Nat} (mem : w ∈ t.labels) (fits : w &&& c = 0)
    (after : t.Live (c ||| (o &&& w))) : t.Live c := by
  intro e he missing
  cases hit : w.testBit e with
  | true => exact ⟨w,mem,hit,fits⟩
  | false =>
    obtain ⟨a, ha, present, ok⟩ :=
      after e he (by simp [Nat.testBit_or, Nat.testBit_and, missing, hit])
    refine ⟨a,ha,present,Nat.eq_of_testBit_eq ?_⟩
    intro j
    have h := congrArg (fun m : Nat => m.testBit j) ok
    simp only [Nat.testBit_and,Nat.testBit_or,Nat.zero_testBit] at h ⊢
    cases ha' : a.testBit j <;> cases hc' : c.testBit j <;> simp [ha',hc'] at h ⊢

private def Enough (n o c : Nat) :=
  c = 32767 ∨ 30 ≤ n + 2 * hole c + (if o.testBit (hole c) then 1 else 0)

private theorem advance {c o w k : Nat} (small : c < 2^15) (more : c ≠ 32767)
    (budget : Enough (k+1) o c) (hit : w.testBit (hole c) = true) (hw : w < 2^15) :
    Enough k (o ^^^ w) (c ||| (o &&& w)) := by
  let next := c ||| (o &&& w)
  by_cases done : next = 32767
  · exact .inl done
  have small' : next < 2^15 := Nat.or_lt_two_pow small (Nat.lt_of_le_of_lt Nat.and_le_right hw)
  have clear := (first_clear small' done).2.1
  have prev := (first_clear small more).2.2
  have stay : hole c ≤ hole next := by
    apply Nat.le_of_not_lt
    intro below
    have h := congrArg (fun x : Nat => x.testBit (hole next)) prev
    simp only [Nat.testBit_and,Nat.testBit_two_pow_sub_one,decide_eq_true
      (by omega : hole next < hole c),Bool.and_true] at h
    change (c ||| (o &&& w)).testBit (hole next) = false at clear
    simp [Nat.testBit_or,h] at clear
  have prior := budget.resolve_left more
  right
  change 30 ≤ k + 2 * hole next + _
  rcases Nat.eq_or_lt_of_le stay with same|lt
  · change (c ||| (o &&& w)).testBit (hole next) = false at clear
    rw [← same,Nat.testBit_or,Nat.testBit_and,hit,Bool.and_true] at clear
    have first : o.testBit (hole c) = false := (Bool.or_eq_false_iff.mp clear).2
    rw [if_neg (by simp [first])] at prior
    rw [← same,Nat.testBit_xor,first,hit, if_pos (by rfl)]
    omega
  · split <;> split at prior <;> omega

private theorem complete_live : t.Live 32767 := by
  intro e he absent
  have one : Nat.testBit 32767 e = true :=
    (Nat.testBit_two_pow_sub_one 15 e).trans (decide_eq_true he)
  exact (Bool.false_ne_true (absent.symm.trans one)).elim

private theorem force (n : Nat) (f : Nat → Bool) : withNat n f = f n := by
  cases n <;> rfl

/-- Reconstruct the unpruned traversal. Even at an impossible node the
unpruned search must pick a valid edge and have enough fuel. The lower
bound on fuel accounts for both endpoints of each unfinished edge. -/
private theorem restore (good : t.wellFormed = true)
    (accept : Nat → List Nat → Bool) (k o c lower m : Nat) (stars : List Nat)
    (small : c < 2^15) (b : Enough k o c)
    (ok : t.Live c → t.pruned t.flats accept k o c lower m stars = true) :
    t.delayed accept k o c lower m stars = true := by
  induction k generalizing o c lower m stars with
  | zero =>
    have done : c = 32767 := by
      by_cases full : c = 32767
      · exact full
      have h := (first_clear small full).1
      have h' := b.resolve_left full
      split at h' <;> omega
    subst c
    exact ok t.complete_live
  | succ k ih =>
    by_cases done : c = 32767
    · subst c
      have paid := ok t.complete_live
      simpa only [delayed, pruned, if_true] using paid
    obtain ⟨bound, missing, prev⟩ := first_clear small done
    rw [delayed, if_neg done]
    apply Bool.and_eq_true_iff.mpr
    constructor
    · change (decide (hole c < 15) && !c.testBit (hole c) &&
        decide ((c &&& (2^(hole c)-1))=2^(hole c)-1)) = true
      simp [bound,missing,prev]
    apply List.all_eq_true.mpr
    intro p hp
    change p ∈ t.available c (hole c) at hp
    obtain ⟨mem,clear⟩ := List.mem_filter.mp hp
    obtain ⟨label,hw,hit⟩ := t.star_info good bound mem
    dsimp only
    by_cases order : lower ≤ p.1
    · rw [if_pos order]
      simp only [force]
      have size : c ||| (o &&& p.1) < 2^15 := Nat.or_lt_two_pow small (Nat.lt_of_le_of_lt Nat.and_le_right hw)
      refine ih (o ^^^ p.1) (c ||| (o &&& p.1)) (minStar (c ||| (o &&& p.1)) (hole c) p.1)
        _ _ size (advance small done b hit hw) ?_
      intro h
      have reached := ok (t.live_before label (beq_iff_eq.mp clear) h)
      rw [pruned,if_neg done] at reached
      have child := List.all_eq_true.mp reached p hp
      simpa only [order,if_true,force,t.live_flat size h] using child
    · rw [if_neg order]

theorem run_of_flat_segment (terminal : Nat → List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (good : t.wellFormed = true)
    (ok : Segment (t.flatSlot terminal) 0 n) :
    t.run terminal = true := by
  apply t.run_of_first terminal
  intro p hp
  obtain ⟨j,hj,h⟩ := List.mem_iff_getElem.mp hp
  have paid := ok j (Nat.zero_le _) (Nat.lt_of_lt_of_le hj size)
  simp only [flatSlot,List.getElem?_eq_getElem hj,h,Option.all_some] at paid
  have hit := (t.star_info good (by decide : 0 < 15) hp).2.2
  have fuel : Enough 29 p.1 0 := by
    right
    rw [show hole 0 = 0 by rfl,if_pos hit]
    decide
  have start := t.restore good _ 29 p.1 0 p.1 _ _ (by decide) fuel (fun _ => paid)
  simp only [force] at start
  unfold first
  rw [← delayed_eq]
  exact start

end Levine.GraphCutSpan.Kernel.Table
