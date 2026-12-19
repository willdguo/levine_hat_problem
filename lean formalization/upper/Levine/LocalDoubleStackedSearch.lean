import Levine.LocalDoubleStacked
import Levine.LocalDoubleRosterSearch

/-! Stacking before evaluating occupancy preserves each contraction
test. For frames the surviving lifts intersect across all projections.
For one- and two-edge pivots, a failure counts only when the selected
pivot matrix is invertible. -/
namespace Levine.LocalDoubleCut

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphicMinor.Codes (Code fromNat)
open private scan from Levine.LocalDoubleFull
open private force from Levine.ChartWalshSparse
open private full from Levine.LocalDoubleFullMasks


open private intersect from Levine.LocalDoubleFrameBatch
open Full.Stacked (Columns reject joint joint_at reject_eq intersect_iff intersect_high)

namespace Contraction

open private Full.wrong Full.occurs Full.union from Levine.LocalDoubleFullMasks
open private Full.Stacked.occurs union_at from Levine.LocalDoubleStacked
open private Contraction.fits from Levine.LocalDoubleFrames
open private wrong_bit from Levine.LocalDoubleFullMasks

variable {q d : ℕ}

private def columns (t : Frame q d) : Columns := fun e => Full.wrong t.table e 0

private theorem projected (t : Frame q d) (x : Code d) :
    (Full.Stacked.pass (full d) (columns t)).testBit x.val = t.permitted.testBit x.val := by
  rw [Full.Stacked.pass,Full.Roster.sparse_false,Frame.permitted]
  apply union_at
  intro m
  rw [Contraction.fits,Nat.testBit_xor,Nat.testBit_xor]
  congr 1
  apply union_at
  intro s
  by_cases test : m.testBit s.val = false
  · simp only [if_pos test,Full.Stacked.occurs,Full.occurs]
    apply union_at
    intro e
    rw [Nat.testBit_xor,Nat.testBit_xor]
    congr 1
    apply union_at
    intro u
    have zero : (0 : Code 4).val = 0 := rfl
    cases h : s.val.testBit u.val <;>
      simp [h,columns,Nat.testBit_xor,wrong_bit,zero,full,Nat.testBit_two_pow_sub_one,x.isLt]
  · simp [test]

private def stackedRetain (d : ℕ) (ts : List (Frame q d)) :=
  intersect d ts.length (joint d ts columns)

private theorem retain_iff (ts : List (Frame q d)) (x : Code d) :
    (retain d ts).testBit x.val = true ↔ ∀ t ∈ ts, t.permitted.testBit x.val = true := by
  induction ts with
  | nil => simp [retain,Nat.testBit_two_pow_sub_one,x.isLt]
  | cons t ts ih => simp [retain,Nat.testBit_and,ih]

private theorem stackedRetain_eq (d : ℕ) (ts : List (Frame q d)) :
    stackedRetain d ts = retain d ts := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases low : i < 2^d
  · let x : Code d := ⟨i,low⟩
    change (intersect d ts.length _).testBit x.val = (retain d ts).testBit x.val
    rw [Bool.eq_iff_iff,intersect_iff,retain_iff]
    constructor
    · intro h t mem
      obtain ⟨a,ha,rfl⟩ := List.mem_iff_getElem.mp mem
      rw [←projected,←joint_at ts columns x a ha]
      exact h a ha
    · intro h a ha
      rw [joint_at _ _ _ _ ha,projected]
      exact h _ (List.getElem_mem ha)
  · rw [stackedRetain,intersect_high _ _ _ _ (Nat.le_of_not_lt low)]
    induction ts with
    | nil => simp [retain,Nat.testBit_two_pow_sub_one,low]
    | cons t ts ih => rw [retain,Nat.testBit_and,←ih,Bool.and_false]

def stackedRemaining (rot : List (Move (4+4))) (ts : List (Frame q d)) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := Full.gather d (Bundle.union rot e.scheme prices)
  stackedRetain d ts ^^^ (stackedRetain d ts &&& paid)

def stackedTest (rot : List (Move (4+4))) (k : ℕ) (ts : List (Frame q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  decide ((4+4)-(FourSubspaces.basis p).length = 4+q) &&
    ts.all (Frame.valid k e.scheme.basis) && e.scheme.valid 4 p &&
    scan (fun a => force (Basic.reduced 4 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (stackedRemaining rot ts e w)


theorem test_of_stacked {rot : List (Move (4+4))} {k : ℕ} {ts : List (Frame q d)}
    {e : Entry d} {w : Plan} {guard : ℕ → ℕ → Bool} {p : FourSubspaces.Index}
    (ok : stackedTest rot k ts e w guard p = true) : test rot k ts e w guard p = true := by
  simpa only [stackedTest,stackedRemaining,stackedRetain_eq,test,remaining] using ok

end Contraction

namespace Five

open private Full.union from Levine.LocalDoubleFullMasks
open private plane bad conflict loops from Levine.LocalDoubleFiveMasks

variable {d : ℕ}

def stackedPermitted (d : ℕ) (v : Matrix) (ps : List Pivot) :=
  full d ^^^ (loops d v ||| reject d ps (fun p => v p.1 p.2) (plane v))

theorem stackedPermitted_eq (d : ℕ) (v : Matrix) (ps : List Pivot) :
    stackedPermitted d v ps = permitted d v ps := by
  rw [stackedPermitted,reject_eq]
  suffices eq : (fun p : Pivot => v p.1 p.2 &&&
      (full d ^^^ Full.Stacked.pass (full d) (plane v p))) = bad d v by rw [eq];rfl
  funext p
  rw [Full.Stacked.pass,Full.Roster.sparse_eq]
  rfl

def stackedRemaining (rot : List (Move (4+4))) (t : Table d) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := Full.gather d (Bundle.union rot e.scheme prices)
  let live := stackedPermitted d t.planes t.pivots
  live ^^^ (live &&& paid)

def stackedTest (rot : List (Move (4+4))) (k : ℕ) (t : Table d) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  t.valid k e.scheme.basis && e.scheme.valid 4 p &&
    decide (4+4-(FourSubspaces.basis p).length = 5) &&
    scan (fun a => force (Basic.reduced 4 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (stackedRemaining rot t e w)

theorem test_of_stacked {rot : List (Move (4+4))} {k : ℕ} {t : Table d}
    {e : Entry d} {w : Plan} {guard : ℕ → ℕ → Bool} {p : FourSubspaces.Index}
    (ok : stackedTest rot k t e w guard p = true) : test rot k t e w guard p = true := by
  simpa only [stackedTest,stackedRemaining,stackedPermitted_eq,test,remaining] using ok

namespace Page

def stackedRemaining (rot : List (Move (4+4))) (t : Full.Table 5 20) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot) (y : Code 4) :=
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  let paid := Full.gather 16 (Pages.union 5 rot l sc y cs)
  let keep := stackedPermitted 16 (table t l y).planes (ps y.val)
  keep ^^^ (keep &&& paid)

def stackedTest (rot : List (Move (4+4))) (t : Full.Table 5 20) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  scan (Pages.inspect 5 l sc guard addr y) 16 0
    (stackedRemaining rot t l sc w bank ps (fromNat 4 y))

theorem covered_of_stacked {rot : List (Move (4+4))} {t : Full.Table 5 20}
    {l : Pages.Layout 20 16} {sc : Scheme 20} {w : Plan} {bank : ℕ → List ℕ}
    {ps : ℕ → List Pivot} {guard : ℕ → ℕ → Bool} {addr : ℕ → ℕ → ℕ}
    (ok : Segment (stackedTest rot t l sc w bank ps guard addr) 0 16) :
    Segment (test rot t l sc w bank ps guard addr) 0 16 := by
  intro y lo hi
  simpa only [stackedTest,stackedRemaining,stackedPermitted_eq,test,remaining] using ok y lo hi

end Page

end Five

namespace Six

open OneExtra (Table Matrix)
open private Full.union from Levine.LocalDoubleFullMasks
open private plane bad conflict loops detBits from Levine.LocalDoubleSixMasks

variable {d : ℕ}

def stackedPermitted (d : ℕ) (v : Matrix 6) (ps : List Pivot) :=
  full d ^^^ (loops d v ||| reject d ps (fun p => detBits v p.1 p.2) (plane v))

theorem stackedPermitted_eq (d : ℕ) (v : Matrix 6) (ps : List Pivot) :
    stackedPermitted d v ps = permitted d v ps := by
  rw [stackedPermitted,reject_eq]
  suffices eq : (fun p : Pivot => detBits v p.1 p.2 &&&
      (full d ^^^ Full.Stacked.pass (full d) (plane v p))) = bad d v by rw [eq];rfl
  funext p
  rw [Full.Stacked.pass,Full.Roster.sparse_eq]
  rfl

def stackedRemaining (rot : List (Move (5+4))) (t : Table 5 d) (ps : List Pivot) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := Full.gather d (Bundle.union rot e.scheme prices)
  let live := stackedPermitted d t.planes ps
  live ^^^ (live &&& paid)

def stackedTest (rot : List (Move (5+4))) (k : ℕ) (t : Table 5 d) (ps : List Pivot) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  t.valid k e.scheme.basis && e.scheme.valid 5 p &&
    decide (5+4-(FourSubspaces.basis p).length = 6) &&
    scan (fun a => force (Basic.reduced 5 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (stackedRemaining rot t ps e w)

theorem test_of_stacked {rot : List (Move (5+4))} {k : ℕ} {t : OneExtra.Table 5 d} {ps : List Pivot}
    {e : Entry d} {w : Plan} {guard : ℕ → ℕ → Bool} {p : FourSubspaces.Index}
    (ok : stackedTest rot k t ps e w guard p = true) : test rot k t ps e w guard p = true := by
  simpa only [stackedTest,stackedRemaining,stackedPermitted_eq,test,remaining] using ok

namespace Page

def stackedRemaining (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot) (y : Code 8) :=
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  let paid := Full.gather 16 (Pages.union 6 rot l sc y cs)
  let keep := stackedPermitted 16 (planes t l y) (ps y.val)
  keep ^^^ (keep &&& paid)

def stackedTest (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  scan (Pages.inspect 6 l sc guard addr y) 16 0
    (stackedRemaining rot t l sc w bank ps (fromNat 8 y))

theorem covered_of_stacked {rot : List (Move (4+4))} {t : Full.Table 6 24}
    {l : Pages.Layout 24 16} {sc : Scheme 24} {w : Plan} {bank : ℕ → List ℕ}
    {ps : ℕ → List Pivot} {guard : ℕ → ℕ → Bool} {addr : ℕ → ℕ → ℕ}
    (ok : Segment (stackedTest rot t l sc w bank ps guard addr) 0 256) :
    Segment (test rot t l sc w bank ps guard addr) 0 256 := by
  intro y lo hi
  simpa only [stackedTest,stackedRemaining,stackedPermitted_eq,test,remaining] using ok y lo hi

end Page

end Six

end Levine.LocalDoubleCut
