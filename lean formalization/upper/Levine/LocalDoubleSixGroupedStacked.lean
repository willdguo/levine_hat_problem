import Levine.LocalDoubleSixFrameProposal
import Levine.LocalDoubleSixPermutedPage
import Levine.LocalDoubleStackedSearch

/-! Small groups of permuted contractions share a roster pass.  The
calculation is equal to the union of the individual sound bad masks.
Grouping does not change the checked graph theorem or the set of lifts. -/
namespace Levine.LocalDoubleCut.Six.GroupedStacked

open GraphicMinor.Codes (Code fromNat)
open private union full from Levine.LocalDoubleFullMasks
open private plane bad detBits loops from Levine.LocalDoubleSixMasks
open private scan from Levine.LocalDoubleFull
open Full (gather)

variable {α : Type}

private theorem union_append (f : α → ℕ) (a b : List α) :
    union f (a ++ b) = union f a ||| union f b := by
  induction a with
  | nil => simp [union]
  | cons x xs ih => rw [List.cons_append,union,union,ih,Nat.or_assoc]

/-- Every group can be checked with the existing stacked bit-mask
algorithm; groups are subsequently combined by bitwise OR. -/
def reject (d : ℕ) (groups : List (List α)) (gate : α → ℕ)
    (cols : α → Full.Stacked.Columns) :=
  union (fun ps => Full.Stacked.reject d ps gate cols) groups

theorem reject_eq (d : ℕ) (groups : List (List α)) (gate : α → ℕ)
    (cols : α → Full.Stacked.Columns) :
    reject d groups gate cols =
      union (fun p => gate p &&& (full d ^^^ Full.Stacked.pass (full d) (cols p)))
        groups.flatten := by
  induction groups with
  | nil => rfl
  | cons ps gs ih =>
    change Full.Stacked.reject d ps gate cols ||| reject d gs gate cols =
      union (fun p => gate p &&& (full d ^^^ Full.Stacked.pass (full d) (cols p)))
        (ps ++ gs.flatten)
    rw [Full.Stacked.reject_eq,ih,union_append]


/-- Group a list without changing its order.  This fold formulation
needs no division or well-founded recursion. -/
def groupStep (size : ℕ) (a : α) : List (List α) → List (List α)
  | [] => [[a]]
  | g :: gs => if g.length < size then (a :: g) :: gs else [a] :: g :: gs

def group (size : ℕ) (xs : List α) : List (List α) :=
  xs.foldr (groupStep size) []

private theorem flatten_step (size : ℕ) (a : α) (gs : List (List α)) :
    (groupStep size a gs).flatten = a :: gs.flatten := by
  cases gs with
  | nil => rfl
  | cons g gs =>
    by_cases h : g.length < size <;> simp [groupStep,h,List.flatten]

theorem flatten_group (size : ℕ) (xs : List α) : (group size xs).flatten = xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    change (groupStep size a (group size xs)).flatten = a :: xs
    rw [flatten_step,ih]

end Levine.LocalDoubleCut.Six.GroupedStacked

namespace Levine.LocalDoubleCut.SixFrameProposal

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks GraphCutSpan.Kernel
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse
open GraphicMinor.Codes (Code fromNat)
open private union full from Levine.LocalDoubleFullMasks
open private plane bad detBits from Levine.LocalDoubleSixMasks
open private matrix retain from Levine.LocalDoubleSixFrameProposal
open private scan from Levine.LocalDoubleFull
open private force from Levine.ChartWalshSparse
open Full (gather)

variable {q d k : ℕ}

def groupedRetain (d : ℕ) (ts : List (List (Hint q d))) :=
  full d ^^^ Six.GroupedStacked.reject d ts
    (fun h => detBits (matrix h) h.pivot.1 h.pivot.2)
    (fun h => plane (matrix h) h.pivot)

theorem groupedRetain_eq (d : ℕ) (ts : List (List (Hint q d))) :
    groupedRetain d ts = retain d ts.flatten := by
  rw [groupedRetain,Six.GroupedStacked.reject_eq]
  suffices eq : (fun h : Hint q d => detBits (matrix h) h.pivot.1 h.pivot.2 &&&
      (full d ^^^ Full.Stacked.pass (full d) (plane (matrix h) h.pivot))) =
        (fun h : Hint q d => bad d (matrix h) h.pivot) by
    rw [eq]
    rfl
  funext h
  rw [Full.Stacked.pass,Full.Roster.sparse_eq]
  rfl

def groupedRemaining (rot : List (Move (6+4))) (ts : List (List (Hint q d)))
    (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := gather d (Bundle.union rot e.scheme prices)
  groupedRetain d ts ^^^ (groupedRetain d ts &&& paid)

def groupedTest (rot : List (Move (6+4))) (k : ℕ) (ts : List (List (Hint q d)))
    (e : Entry d) (w : Plan) (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  decide ((6+4)-(FourSubspaces.basis p).length = 6+q) &&
    ts.flatten.all (fun h => h.frame.valid k e.scheme.basis) && e.scheme.valid 6 p &&
    scan (fun a => force (Basic.reduced 6 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (groupedRemaining rot ts e w)

theorem resolved_grouped {rot : List (Move (6+4))} (ok : Rotates (r:=6) rot)
    (patterns : Patterns 6) (ts : List (List (Hint q d))) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (yes : groupedTest rot k ts e w guard p = true) : Star.Resolved 6 k w guard p := by
  apply resolved ok patterns ts.flatten e w guard p
  simpa only [groupedTest,groupedRemaining,groupedRetain_eq,test,remaining] using yes


/-- The grouped computation is definitionally the original test after
rewriting the exact equality of masks and flattening the groups.  This
allows replacing any individual check without changing its statement. -/
theorem test_group_eq (size : ℕ) (rot : List (Move (6+4))) (k : ℕ)
    (ts : List (Hint q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :
    groupedTest rot k (Six.GroupedStacked.group size ts) e w guard p =
      test rot k ts e w guard p := by
  simp only [groupedTest,groupedRemaining,groupedRetain_eq,
    Six.GroupedStacked.flatten_group,test,remaining]

end Levine.LocalDoubleCut.SixFrameProposal

namespace Levine.LocalDoubleCut.Six.Page.Permuted

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphCutSpan.Fixed GraphCutSpan.Fixed.Symmetry
open GraphicMinor.Codes (Code fromNat)
open private union full from Levine.LocalDoubleFullMasks
open private plane bad detBits loops from Levine.LocalDoubleSixMasks
open private scan from Levine.LocalDoubleFull
open OneExtra (Matrix)

variable {k : ℕ}

def groupedPermitted (d : ℕ) (v : Matrix 6) (ps : List (List Hint)) :=
  full d ^^^ (loops d v ||| Six.GroupedStacked.reject d ps
    (fun h => detBits (permute v h.perm) h.pivot.1 h.pivot.2)
    (fun h => plane (permute v h.perm) h.pivot))

theorem groupedPermitted_eq (d : ℕ) (v : Matrix 6) (ps : List (List Hint)) :
    groupedPermitted d v ps = permitted d v ps.flatten := by
  rw [groupedPermitted,Six.GroupedStacked.reject_eq]
  suffices eq : (fun h : Hint => detBits (permute v h.perm) h.pivot.1 h.pivot.2 &&&
      (full d ^^^ Full.Stacked.pass (full d) (plane (permute v h.perm) h.pivot))) =
        (fun h : Hint => bad d (permute v h.perm) h.pivot) by
    rw [eq]
    rfl
  funext h
  rw [Full.Stacked.pass,Full.Roster.sparse_eq]
  rfl

def groupedRemaining (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List (List Hint)) (y : Code 8) :=
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  let paid := Full.gather 16 (Pages.union 6 rot l sc y cs)
  let keep := groupedPermitted 16 (planes t l y) (ps y.val)
  keep ^^^ (keep &&& paid)

def groupedTest (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List (List Hint))
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  scan (Pages.inspect 6 l sc guard addr y) 16 0
    (groupedRemaining rot t l sc w bank ps (fromNat 8 y))

theorem safe_by_descent_grouped {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 6) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List (List Hint))
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    (tv : t.valid k sc.basis = true) (rv : routesOk t l = true)
    (sv : sc.valid 6 66 = true) (validPage : Pages.valid 6 4 8 l sc = true)
    (inv : l.invertible = true) (basis : readsBasis 6 sc = true)
    (reject : Star.Rejects 6 k w 66) (safe : Pivot.Spaces.Safe 6 k guard)
    (steps : List (PageMove 6 24 8)) (valid : steps.all (PageMove.valid k l sc) = true)
    (yes : Segment (dispatch steps (groupedTest rot t l sc w bank ps guard addr)) 0 256) :
    Pivot.Spaces.Safe 6 k (addressGate 6 sc) := by
  apply safe_by_descent ok patterns t l sc w bank (fun y => (ps y).flatten)
    guard addr tv rv sv validPage inv basis reject safe steps valid
  have same : groupedTest rot t l sc w bank ps guard addr =
      test rot t l sc w bank (fun y => (ps y).flatten) guard addr := by
    funext y
    simp only [groupedTest,groupedRemaining,groupedPermitted_eq,test,remaining]
  simpa only [same] using yes


/-- Exactly the original page test, computed in small groups. This
equality lets an individual Segment proof use the grouped algorithm
without changing checkPage, pivots, or the page-descent theorem. -/
theorem test_group_eq (size : ℕ) (rot : List (Move (4+4))) (t : Full.Table 6 24)
    (l : Pages.Layout 24 16) (sc : Scheme 24) (w : Plan)
    (bank : ℕ → List ℕ) (ps : ℕ → List Hint)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) :
    groupedTest rot t l sc w bank (fun y => Six.GroupedStacked.group size (ps y)) guard addr =
      test rot t l sc w bank ps guard addr := by
  funext y
  simp only [groupedTest,groupedRemaining,groupedPermitted_eq,
    Six.GroupedStacked.flatten_group,test,remaining]

end Levine.LocalDoubleCut.Six.Page.Permuted
