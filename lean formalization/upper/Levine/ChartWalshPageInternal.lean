import Levine.ChartWalshPageSix
import Levine.ChartWalshOrbitClosure

/-! On a fixed page an affine symmetry acts by a linear permutation
of the low coordinates followed by a page-dependent translation.
One test on the coordinate vectors suffices for every page. -/
namespace Levine.GraphCutSpan.Fixed.Symmetry

open GraphicMinor.Codes (Code fromNat xor unit)
open LocalDoubleCut.Grid ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
open ChartWalshPrice.Adaptive
open private sample same_of_sample toggle_aff toggle from Levine.ChartWalshAffine
open private high_xor from Levine.ChartWalshPageDescent
open private turn turn_bit back back_bit from Levine.ChartWalshOrbitClosure

variable {r k d D b : ℕ}

structure PageLift (r D d b : ℕ) where
  outer : PageMove r D b
  moves : List (Move d)
  shift : List (Fin b × Fin d)
  origin : List (Fin d)

private def choose (y : Code b) (ps : List (Fin b × Fin d)) :=
  ps.filterMap fun q => if y.val.testBit q.1.val then some q.2 else none

private def applyOne (j : Fin b × Fin d) (y : Code b) (x : Code d) :=
  if y.val.testBit j.1.val then xor x (unit j.2) else x

private theorem applyOne_xor (j : Fin b × Fin d) (x y : Code b) (u v : Code d) :
    applyOne j (xor x y) (xor u v) = xor (applyOne j x u) (applyOne j y v) := by
  have test (i : Code b) (z : Code d) (k : ℕ) :
      (applyOne j i z).val.testBit k =
        (z.val.testBit k ^^ (i.val.testBit j.1.val && (unit j.2).val.testBit k)) := by
    cases h : i.val.testBit j.1.val <;> simp [applyOne,h,GraphicMinor.Codes.xor,Nat.testBit_xor]
  have bit {n : ℕ} (a c : Code n) (k : ℕ) :
      (xor a c).val.testBit k = (a.val.testBit k ^^ c.val.testBit k) := Nat.testBit_xor _ _ _
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro k
  simp only [test,bit]
  exact (by decide : ∀ a b c d e : Bool, ((a ^^ b) ^^ ((c ^^ d) && e)) =
    ((a ^^ (c && e)) ^^ (b ^^ (d && e)))) _ _ _ _ _

private theorem choose_xor (x y : Code b) (u v : Code d) (ps : List (Fin b × Fin d)) :
    toggle (choose (xor x y) ps) (xor u v) =
      xor (toggle (choose x ps) u) (toggle (choose y ps) v) := by
  induction ps generalizing u v with
  | nil => rfl
  | cons j ps ih =>
    have step (x : Code b) (z : Code d) :
        toggle (choose x (j::ps)) z = toggle (choose x ps) (applyOne j x z) := by
      cases h : x.val.testBit j.1.val <;> simp [toggle,choose,applyOne,h]
    rw [step,step,step,applyOne_xor,ih]

def PageLift.localAction (s : PageLift r D d b) (y : Code b) : Lift r d :=
  ⟨s.outer.lift.action,s.moves,choose y s.shift ++ s.origin⟩

def PageLift.test (l : Pages.Layout D d) (s : PageLift r D d b) :=
  sample (fun x => l.low (s.outer.lift.map x)) ==
  sample (fun x => (s.localAction (l.high b x)).map (l.low x))

def PageLift.valid (k : ℕ) (l : Pages.Layout D d) (sc : Scheme D) (s : PageLift r D d b) :=
  s.outer.valid k l sc && s.test l

theorem valid_from_outer {bank : List (PageLift r D d b)} {l : Pages.Layout D d}
    {sc : Scheme D} {steps : List (PageMove r D b)} (eq : bank.map PageLift.outer = steps)
    (ok : steps.all (PageMove.valid k l sc) = true)
    (test : bank.all (PageLift.test l) = true) : bank.all (PageLift.valid k l sc) = true := by
  rw [←eq] at ok
  exact List.all_eq_true.mpr fun s hs => Bool.and_eq_true_iff.mpr
    ⟨List.all_eq_true.mp ok _ (List.mem_map.mpr ⟨s,hs,rfl⟩),List.all_eq_true.mp test s hs⟩

private theorem low_xor (l : Pages.Layout D d) (x y : Code D) :
    l.low (xor x y) = xor (l.low x) (l.low y) := by
  simpa only [Pages.Layout.low,perm_xor,Nat.shiftRight_zero] using
    slice_xor d 0 (perm l.moves x) (perm l.moves y)

theorem PageLift.low {s : PageLift r D d b} {l : Pages.Layout D d} {sc : Scheme D}
    (ok : s.valid k l sc = true) (x : Code D) :
    l.low (s.outer.lift.map x) = (s.localAction (l.high b x)).map (l.low x) := by
  refine congrFun (same_of_sample (fun x => l.low (s.outer.lift.map x))
    (fun x => (s.localAction (l.high b x)).map (l.low x)) ?_ ?_
    (beq_iff_eq.mp (Bool.and_eq_true_iff.mp ok).2)) x
  · intro x y z
    simp only [Lift.map]
    rw [perm_xor,perm_xor,toggle_aff,low_xor,low_xor]
  · intro x y z
    have eq (a : Code D) : (s.localAction (l.high b a)).map (l.low a) =
        toggle s.origin (toggle (choose (l.high b a) s.shift) (perm s.moves (l.low a))) :=
      by simp only [Lift.map,localAction,toggle,List.foldl_append]
    simp only [eq]
    rw [high_xor,high_xor,low_xor,low_xor,perm_xor,perm_xor,
      choose_xor,choose_xor,toggle_aff]

def innerSteps (bank : List (PageLift r D d b)) (ids : List ℕ) (y : Code b) :=
  ids.filterMap fun i => (bank[i]?).bind fun s =>
    if s.outer.map y = y then some (s.localAction y) else none

def fillPage (bank : List (PageLift r D d b)) (ids : List ℕ) (y : Code b) (misses : ℕ) :=
  (innerSteps bank ids y).foldl grow ((2^(2^d)-1) ^^^ misses)

private def PageSafe (r k : ℕ) (l : Pages.Layout D d) (sc : Scheme D)
    (y : Code b) (z : ℕ) :=
  ∀ a : Code D, l.high b a = y → z.testBit (l.low a).val = true →
    Pivot.Spaces.Safe r k (gate (maskAt r sc a))

theorem fillPage_safe {bank : List (PageLift r D d b)} {l : Pages.Layout D d}
    {sc : Scheme D} (patterns : Patterns r) (ok : bank.all (PageLift.valid k l sc) = true)
    (ids : List ℕ) (y : Code b) (misses : ℕ)
    (ready : ∀ a : Code D, l.high b a = y → misses.testBit (l.low a).val = false →
      Pivot.Spaces.Safe r k (gate (maskAt r sc a))) :
    ∀ a : Code D, l.high b a = y → (fillPage bank ids y misses).testBit (l.low a).val = true →
      Pivot.Spaces.Safe r k (gate (maskAt r sc a)) := by
  have one (u : Lift r d) (hu : u ∈ innerSteps bank ids y) (z : ℕ)
      (start : PageSafe r k l sc y z) : PageSafe r k l sc y (grow z u) := by
    obtain ⟨i,_,mem⟩ := List.mem_filterMap.mp hu
    cases hx : bank[i]? with
    | none => simp [hx] at mem
    | some s =>
      have valid := List.all_eq_true.mp ok s (List.mem_of_getElem? hx)
      by_cases eq : s.outer.map y = y
      · simp [hx,eq] at mem
        subst u
        intro a page hit n
        rw [grow,Nat.testBit_or,Bool.or_eq_true,back_bit,turn_bit] at hit
        rcases hit with left|right
        · exact start a page left
        · apply Lift.transfer patterns (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp valid).1).1 a
          apply start
          · rw [PageMove.high (Bool.and_eq_true_iff.mp valid).1,page,eq]
          · rw [PageLift.low valid,page]
            exact right
      · simp [hx,eq] at mem
  have many (xs : List (Lift r d)) (mem : ∀ u ∈ xs, u ∈ innerSteps bank ids y)
      (z : ℕ) (start : PageSafe r k l sc y z) : PageSafe r k l sc y (xs.foldl grow z) := by
    induction xs generalizing z with
    | nil => exact start
    | cons u us ih =>
      exact ih (fun v h => mem v (List.mem_cons_of_mem _ h)) _ (one u (mem u List.mem_cons_self) z start)
  refine many _ (fun _ h => h) _ ?_
  intro a ha hit
  rw [Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true (l.low a).isLt] at hit
  exact ready a ha (by simpa using hit)

end Levine.GraphCutSpan.Fixed.Symmetry

namespace Levine.LocalDoubleCut.Six.Page

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphCutSpan.Fixed GraphCutSpan.Fixed.Symmetry
open GraphicMinor.Codes (Code fromNat)
open private used from Levine.ChartWalshPageCoverage
open private scan scan_sound from Levine.LocalDoubleFull
open private force_eq from Levine.ChartWalshSparse

variable {k : ℕ}
set_option maxHeartbeats 1600000

def orbitTest (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    (actions : List (PageLift 6 24 16 8)) (path : ℕ → List ℕ) (y : ℕ) :=
  let z := stackedRemaining rot t l sc w bank ps (fromNat 8 y)
  let closed := fillPage actions (path y) (fromNat 8 y) z
  scan (Pages.inspect 6 l sc guard addr y) 16 0 ((2^(2^16)-1) ^^^ closed)

theorem safe_by_growth {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 6) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    (tv : t.valid k sc.basis = true) (rv : routesOk t l = true)
    (sv : sc.valid 6 66 = true) (validPage : Pages.valid 6 4 8 l sc = true)
    (inv : l.invertible = true) (basis : readsBasis 6 sc = true)
    (reject : Star.Rejects 6 k w 66) (safe : Pivot.Spaces.Safe 6 k guard)
    (steps : List (PageMove 6 24 8)) (valid : steps.all (PageMove.valid k l sc) = true)
    (actions : List (PageLift 6 24 16 8)) (path : ℕ → List ℕ)
    (legit : actions.all (PageLift.valid k l sc) = true)
    (yes : Segment (dispatch steps (orbitTest rot t l sc w bank ps guard addr actions path)) 0 256) :
    Pivot.Spaces.Safe 6 k (addressGate 6 sc) := by
  intro n
  refine descend patterns valid yes ?_
  intro a paid
  let y := l.high 8 a
  let x := l.low a
  let z := stackedRemaining rot t l sc w bank ps y
  have init (a' : Code 24) (here : l.high 8 a' = y)
      (off : z.testBit (l.low a').val = false) :
      Pivot.Spaces.Safe 6 k (gate (maskAt 6 sc a')) := by
    intro n i j distinct odd chart rank ptr m rep eq f high
    have same : m = maskAt 6 sc a' := beq_iff_eq.mp eq
    subst m
    let T := Ambient.physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))
    obtain ⟨ha,image⟩ := model_of_mask (T:=T) patterns sv basis rep
    have cover := Ambient.covers i j chart rank
    have dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6 :=
      (Star.rank_eq chart rank image).trans (by decide)
    let cs := (bank y.val).filterMap (fun u => w.prices[u]?)
    have live : (permitted 16 (planes t l y) (ps y.val)).testBit (l.low a').val = true := by
      rw [←here]
      exact keep_bit tv rv ha chart distinct dim _
    have hit : (Pages.union 6 rot l sc y cs).testBit (32*(l.low a').val+31) = true := by
      simp only [z,stackedRemaining,stackedPermitted_eq,Nat.testBit_xor,Nat.testBit_and,
        Full.gather_bit,live,Bool.true_and] at off
      simpa using off
    obtain ⟨c,hc,hit⟩ := used 6 rot l sc y cs _ hit
    obtain ⟨_,_,entry⟩ := List.mem_filterMap.mp hc
    rw [←here] at hit
    exact (reject distinct odd chart high image c (List.mem_of_getElem? entry)
      (Pages.nonnegative ok cover image sv validPage a' ha c hit)).elim
  cases hit : (fillPage actions (path y.val) y z).testBit x.val with
  | true =>
    intro n
    exact fillPage_safe patterns legit _ _ z init a rfl hit
  | false =>
    intro n i j distinct odd chart rank ptr m rep eq f high
    have same : m = maskAt 6 sc a := beq_iff_eq.mp eq
    subst m
    change orbitTest rot t l sc w bank ps guard addr actions path y.val = true at paid
    rw [orbitTest,show fromNat 8 y.val = y from Fin.ext (Nat.mod_eq_of_lt y.isLt)] at paid
    have pending : ((2^(2^16)-1) ^^^ fillPage actions (path y.val) y z).testBit x.val = true := by
      rw [Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt,hit]
      rfl
    have checked := scan_sound _ _ _ _ paid x.val x.isLt pending
    have back : l.restore y.val x.val = a := l.restore_eq (b:=8) rfl inv a
    refine safe i j distinct odd chart rank (addr y.val x.val) _ rep ?_ f high
    simpa only [Nat.zero_add, Pages.inspect, force_eq, back] using checked

end Levine.LocalDoubleCut.Six.Page
