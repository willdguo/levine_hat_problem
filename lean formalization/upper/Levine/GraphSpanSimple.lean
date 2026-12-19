import Levine.FixedSpaceRoutes

/-! Distinct vertex stars can share labels only for parallel edges. A small
family of actual cuts certifies which edge labels may be treated as distinct.
We discard any partial layout violating this before extending its cut span. -/

namespace Levine.GraphCutSpan.Kernel.Table

open Interval
open private hole available minStar from Levine.GraphSpanFlat

def thin (m : Nat) := m &&& (m-1) == 0

def fits (keep w : Nat) (xs : List Nat) :=
  xs.all fun s => thin (keep &&& w &&& s)

def simple (keep : Nat) : List Nat → Bool
  | [] => true
  | w :: xs => simple keep xs && fits keep w xs

def guarded (keep : Nat) (leaf : List Nat → Bool) (xs : List Nat) :=
  !simple keep xs || leaf xs

private theorem force_bool (n : Nat) (f : Nat → Bool) :
    withNat n f = f n := by cases n <;> rfl

variable {r : Nat} (t : Table r)

def skipSimple (keep allowed : Nat) (accept : Nat → List Nat → Bool) :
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
                skipSimple keep allowed accept k o c (minStar c e p.1)
                  (extendAt (r+4) m p.2.val) (p.1 :: stars)
            else true
        else true

private theorem skip_guard (keep allowed target : Nat) (leaf : List Nat → Bool)
    (k o c lower m : Nat) (xs : List Nat) :
    t.skipKnown allowed (t.chart.stop (onSpan r target (guarded keep leaf))) k o c lower m xs =
      if simple keep xs then
        t.skipSimple keep allowed (t.chart.stop (onSpan r target leaf)) k o c lower m xs
      else true := by
  induction k generalizing o c lower m xs with
  | zero => cases eq : simple keep xs <;> simp [skipKnown, skipSimple, Chart.stop, onSpan, guarded, eq]
  | succ k ih =>
    simp only [skipKnown, skipSimple, force_bool]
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

def simpleSlot (keep allowed target : Nat) (leaf : List Nat → Bool) (j : Nat) :=
  (t.bucket 0)[j]?.all fun p =>
    t.skipSimple keep allowed (fun m xs => withNat m (fun n => t.chart.stop (onSpan r target leaf) n xs))
      29 p.1 0 p.1 (grow 1 p.2.val) [p.1]

theorem run_of_simple_segment (hd : r+4 ≤ 8) (allowed : Nat) (cert : (t.flats == allowed) = true)
    (keep target : Nat) (leaf : List Nat → Bool) {n : Nat}
    (size : (t.bucket 0).length ≤ n) (good : t.wellFormed = true)
    (ok : Segment (t.simpleSlot keep allowed target leaf) 0 n) :
    t.run (onSpan r target (guarded keep leaf)) = true := by
  apply t.run_of_target_segment hd allowed cert _ size good
  have eq : t.targetSlot allowed (onSpan r target (guarded keep leaf)) =
      t.simpleSlot keep allowed target leaf := by
    funext j
    rw [targetSlot, simpleSlot]
    apply congrArg (fun f => Option.all f (t.bucket 0)[j]?)
    funext p
    simp only [force_bool, skip_guard, simple, fits, List.all_nil, Bool.and_true, ↓reduceIte]
  rw [eq]
  exact ok

end Levine.GraphCutSpan.Kernel.Table

namespace Levine.GraphCutSpan.Fixed

open Anchor CutSpace QuotientBridge GraphReduction SpaceCensus PhysicalCutMasks
open ChartWalshPrice.Adaptive.Pivot GraphCutSpan.Kernel
open private reach agree from Levine.ChartWalshFixed
open private fiber_mem from Levine.GraphSpanChart

variable {r k target : ℕ}

/-- The retained edge labels have distinct columns on the indicated cuts. -/
def separates (r k target keep : ℕ) (test : List (ChartWords r)) :=
  decide (keep < 2^15) && (List.finRange 15).all fun a =>
    (List.finRange 15).all fun b =>
      !(keep.testBit a.val && keep.testBit b.val && a != b) ||
        test.any fun x => target.testBit x.val && (field k x).testBit a.val != (field k x).testBit b.val

private theorem thin_of_unique {m : ℕ} (bound : ∀ a, m.testBit a = true → a < 15)
    (unique : ∀ a b : Fin 15, m.testBit a.val = true → m.testBit b.val = true → a = b) :
    Table.thin m = true := by
  by_cases positive : ∃ a, m.testBit a = true
  · obtain ⟨a, ha⟩ := positive
    have eq : m = 2^a := by
      apply Nat.eq_of_testBit_eq
      intro b
      rw [Nat.testBit_two_pow]
      by_cases same : a = b
      · subst b
        simpa using ha
      · have miss : m.testBit b ≠ true := fun h =>
          same (congrArg Fin.val (unique ⟨a,bound a ha⟩ ⟨b,bound b h⟩ ha h))
        simp [same, miss]
    rw [eq, Table.thin, beq_iff_eq]
    apply Nat.eq_of_testBit_eq
    intro j
    rw [Nat.testBit_and, Nat.testBit_two_pow, Nat.testBit_two_pow_sub_one, Nat.zero_testBit]
    by_cases h : a=j
    · subst j
      simp
    · simp [h]
  · have eq : m = 0 := by
      apply Nat.eq_of_testBit_eq
      intro a
      have miss : m.testBit a ≠ true := fun h => positive ⟨a,h⟩
      simp [miss]
    rw [eq]
    rfl

private theorem simple_of_pattern {n : ℕ} {i j : Point → Fin n} {s : List ℕ}
    (rep : Represents r k target i j) (p : LowStarChart.Pattern i j s)
    {keep : ℕ} {test : List (ChartWords r)} (cert : separates r k target keep test = true) :
    Table.simple keep s = true := by
  obtain ⟨small, cert⟩ := Bool.and_eq_true_iff.mp cert
  have bound : keep < 2^15 := of_decide_eq_true small
  have fits (u v : Fin n) (ne : u ≠ v) : Table.thin (keep &&& p.tag u &&& p.tag v) = true := by
    apply thin_of_unique
    · intro a yes
      by_contra! h
      have miss := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le bound
        (Nat.pow_le_pow_right (by decide : 0 < (2:ℕ)) h))
      simp [Nat.testBit_and, miss] at yes
    intro a b ha hb
    simp only [Nat.testBit_and, Bool.and_eq_true, p.reads] at ha hb
    by_contra diff
    have sep := List.all_eq_true.mp (List.all_eq_true.mp cert a (List.mem_finRange _))
      b (List.mem_finRange _)
    simp only [ha.1.1, hb.1.1, bne_iff_ne.mpr diff, Bool.and_self, Bool.not_true,
      Bool.false_or, List.any_eq_true, Bool.and_eq_true, bne_iff_ne] at sep
    obtain ⟨x, _, mem, clash⟩ := sep
    obtain ⟨X, hx⟩ := (rep x).mp mem
    have values (w : Fin 15)
        (hu : (decide (u=i (numbered w)) != decide (u=j (numbered w))) = true)
        (hv : (decide (v=i (numbered w)) != decide (v=j (numbered w))) = true) :
        GradientMask.signBits (field k x) (numbered w) = X u + X v := by
      rw [field_read, ← hx]
      change X (i (numbered w)) + X (j (numbered w)) = _
      have order : (i (numbered w) = u ∧ j (numbered w) = v) ∨
          (i (numbered w) = v ∧ j (numbered w) = u) := by grind
      rcases order with ⟨l,r⟩ | ⟨l,r⟩
      · rw [l, r]
      · rw [l, r, add_comm]
    have eq := (values a ha.1.2 ha.2).trans (values b hb.1.2 hb.2).symm
    simp only [GradientMask.signBits, GradientMask.cutBits, numbered.symm_apply_apply] at eq
    cases ca : (field k x).testBit a.val <;> cases cb : (field k x).testBit b.val <;>
      simp [ca, cb] at eq clash
  rw [← p.names]
  suffices ∀ hats : List (Fin n), hats.Nodup → Table.simple keep (hats.map p.tag) = true from
    this _ p.distinct
  intro hats nd
  induction hats with
  | nil => rfl
  | cons a tail ih =>
    obtain ⟨fresh, nd⟩ := List.nodup_cons.mp nd
    rw [List.map_cons, Table.simple, ih nd, Bool.true_and, Table.fits]
    apply List.all_eq_true.mpr
    intro z hz
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hz
    exact fits a b (fun h => fresh (h.symm ▸ hb))

theorem safeSimple (keep : ℕ) (testCuts : List (ChartWords r)) (sep : separates r k target keep testCuts = true)
    (small : r+4 ≤ 11) (t : Table r) (tags : t.agrees = true)
    (good : valid t.chart k target = true) (leaf : List ℕ → Bool)
    (run : t.run (Table.onSpan r target (Table.guarded keep leaf)) = true)
    (ends : ∀ s, leaf s = true → ∀ {n : ℕ} {i j : Point → Fin n},
      LowStarChart.Pattern i j s → ∀ f : FiniteGame.Word n → Four →ₗ[Bit] Bit,
      GraphRelabel.High i j f → VisibleCensus.Listed i j) :
    Spaces.Safe r k (gate target) := by
  intro n i j distinct _ image rank _ b given picked f high
  have eq : b = target := beq_iff_eq.mp picked
  subst b
  simp only [valid, Bool.and_eq_true] at good
  obtain ⟨⟨⟨addresses, slots⟩, empty⟩, unused⟩ := good
  have cover (s : ℕ) (hs : s ∈ starWords target (field (r := r) k)) (e : ℕ) (he : e < 15)
      (hit : s.testBit e = true) (least : s &&& (2^e-1) = 0) : s ∈ t.chart.family e := by
    have ok := List.all_eq_true.mp (List.all_eq_true.mp slots s hs) e (List.mem_range.mpr he)
    simpa only [hit, least, beq_self_eq_true, Bool.and_self, Bool.not_true, Bool.false_or, decide_eq_true_eq] using ok
  obtain ⟨s, stop, ⟨pattern⟩, inside⟩ := reach distinct image rank given t.chart cover _
    (t.sound small tags _ run)
  have rep : Represents r k (mask t.chart.tag s) i j := represented small pattern rank t.chart.tag (by
    intro w hw
    have same := beq_iff_eq.mp (List.all_eq_true.mp addresses w (inside w hw))
    change GradientMask.signBits w = _
    exact (congrArg GradientMask.signBits same.symm).trans (field_read k _))
  have noFull : t.chart.full = none := by simpa using empty
  have noMarks : t.chart.marks = [] := by simpa using unused
  change t.chart.stop (Table.onSpan r target (Table.guarded keep leaf)) (mask t.chart.tag s) s = true at stop
  have paid : leaf s = true := by
    simpa [Chart.stop, Chart.bipartite, Chart.scored, fiber_mem image rank rep, noFull, noMarks,
      Table.onSpan, agree rep given, Table.guarded, simple_of_pattern given pattern sep] using stop
  exact ends s paid pattern f high

end Levine.GraphCutSpan.Fixed

namespace Levine.FixedSpaces

open Anchor CutSpace FiniteGame GraphRankOne GraphRelabel PhysicalCutMasks
open GraphCutSpan GraphCutSpan.Kernel ChartWalshPrice.Adaptive.Pivot

theorem safeSimple {r k target : ℕ} (keep : ℕ) (testCuts : List (ChartWords r)) (sep : Fixed.separates r k target keep testCuts = true)
    (small : r+4 ≤ 11)
    (t : Table r) (tags : t.agrees = true) (good : Fixed.valid t.chart k target = true)
    (leaf : List ℕ → Bool) (run : t.run (Table.onSpan r target (Table.guarded keep leaf)) = true)
    (rows : Array (List ℕ)) (locate : List ℕ → ℕ)
    (exactRow : ∀ s, leaf s = true → rows[locate s]?.getD [] = s)
    (route : ℕ → Route) (lookup : ℕ → Destination)
    (checked : Segment (test rows route lookup) 0 rows.size) :
    Spaces.Safe r k (Fixed.gate target) := by
  apply Fixed.safeSimple keep testCuts sep small t tags good leaf run
  intro s pass n i j p f high
  have eq := exactRow s pass
  have bound : locate s < rows.size := by
    by_contra outside
    rw [Array.getElem?_eq_none (Nat.le_of_not_lt outside)] at eq
    have noHats : p.hats = [] := List.map_eq_nil_iff.mp (p.names.trans eq.symm)
    have h := (p.ends (QuotientBridge.numbered 0)).1
    simp [noHats] at h
  have verified := checked (locate s) (Nat.zero_le _) bound
  unfold test at verified
  rw [eq] at verified
  exact (lookup (route (locate s)).target).listed
    (PhysicalWideMoves.transport verified) p.carries f high

end Levine.FixedSpaces
