import Levine.LocalDoubleSixGroupedStacked
import Levine.LocalDoublePriceUnion

/-! Independent exact masks for a non-full rank-six image. A frame
may create loops, so only determinant-gated non-graphic masks are removed.
All supplied literal masks are untrusted, checked in separate declarations. -/
namespace Levine.LocalDoubleCut.SixFrameProposal.Literals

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
open private gather_or from Levine.LocalDoublePriceUnion
open Full (gather)

variable {q d k : ℕ}

private theorem union_append {α : Type} (f : α → ℕ) (a b : List α) :
    union f (a ++ b) = union f a ||| union f b := by
  induction a with
  | nil =>
    change union f b = 0 ||| union f b
    simp
  | cons x xs ih =>
    change (f x ||| union f (xs ++ b)) = (f x ||| union f xs) ||| union f b
    rw [ih,Nat.or_assoc]

def rejectMask (d : ℕ) (ts : List (Hint q d)) :=
  union (fun h => bad d (matrix h) h.pivot) ts

def rejectReady (d : ℕ) (ts : List (Hint q d)) (z : ℕ) :=
  rejectMask d ts == z

def rejectCheck (d : ℕ) (ts : List (Hint q d)) (z : ℕ) :=
  Full.Stacked.reject d ts
    (fun h => detBits (matrix h) h.pivot.1 h.pivot.2)
    (fun h => plane (matrix h) h.pivot) == z

theorem reject_of_check {ts : List (Hint q d)} {z : ℕ}
    (yes : rejectCheck d ts z = true) : rejectReady d ts z = true := by
  rw [rejectCheck,Full.Stacked.reject_eq] at yes
  suffices eq : (fun h : Hint q d => detBits (matrix h) h.pivot.1 h.pivot.2 &&&
      (full d ^^^ Full.Stacked.pass (full d) (plane (matrix h) h.pivot))) =
        (fun h : Hint q d => bad d (matrix h) h.pivot) by
    rw [eq] at yes
    exact yes
  funext h
  rw [Full.Stacked.pass,Full.Roster.sparse_eq]
  rfl

theorem reject_append {a b : List (Hint q d)} {x y : ℕ}
    (ha : rejectReady d a x = true) (hb : rejectReady d b y = true) :
    rejectReady d (a ++ b) (x ||| y) = true := by
  rw [rejectReady,rejectMask,union_append]
  change ((rejectMask d a ||| rejectMask d b) == (x ||| y)) = true
  rw [beq_iff_eq.mp ha,beq_iff_eq.mp hb]
  exact beq_iff_eq.mpr rfl

theorem reject_reindex {ts : List (Hint q d)} {z : ℕ}
    (h : rejectReady d ts z = true) (target : List (Hint q d)) (same : ts = target) :
    rejectReady d target z = true := by
  rw [← same]
  exact h

def priceMask (rot : List (Move (6+4))) (e : Entry d) (w : Plan) (indices : List ℕ) :=
  gather d (Bundle.union rot e.scheme (indices.filterMap (fun i => w.prices[i]?)))

def priceReady (rot : List (Move (6+4))) (e : Entry d) (w : Plan) (indices : List ℕ) (z : ℕ) :=
  priceMask rot e w indices == z

private theorem price_union_append (rot : List (Move (6+4))) (sc : Scheme d)
    (xs ys : List PhysicalCutMasks.Exterior.Certificate) :
    Bundle.union rot sc (xs ++ ys) = Bundle.union rot sc xs ||| Bundle.union rot sc ys := by
  induction xs with
  | nil => simp [Bundle.union]
  | cons x xs ih => rw [List.cons_append,Bundle.union,Bundle.union,ih,Nat.or_assoc]

theorem price_append {rot : List (Move (6+4))} {e : Entry d} {w : Plan}
    {a b : List ℕ} {x y : ℕ}
    (ha : priceReady rot e w a x = true) (hb : priceReady rot e w b y = true) :
    priceReady rot e w (a ++ b) (x ||| y) = true := by
  rw [priceReady,priceMask,List.filterMap_append,price_union_append,gather_or]
  change ((priceMask rot e w a ||| priceMask rot e w b) == (x ||| y)) = true
  rw [beq_iff_eq.mp ha,beq_iff_eq.mp hb]
  exact beq_iff_eq.mpr rfl

theorem price_reindex {rot : List (Move (6+4))} {e : Entry d} {w : Plan}
    {is : List ℕ} {z : ℕ} (h : priceReady rot e w is z = true)
    (target : List ℕ) (same : is = target) : priceReady rot e w target z = true := by
  rw [← same]
  exact h

def literalRemaining (d reject paid : ℕ) :=
  let keep := full d ^^^ reject
  keep ^^^ (keep &&& paid)

def inputs (k : ℕ) (ts : List (Hint q d)) (e : Entry d) (p : FourSubspaces.Index) :=
  decide ((6+4)-(FourSubspaces.basis p).length = 6+q) &&
    ts.all (fun h => h.frame.valid k e.scheme.basis) && e.scheme.valid 6 p

theorem test_of_literals {rot : List (Move (6+4))} {ts : List (Hint q d)}
    {e : Entry d} {w : Plan} {guard : ℕ → ℕ → Bool} {p : FourSubspaces.Index}
    {reject paid : ℕ}
    (ok : inputs k ts e p = true)
    (hr : rejectReady d ts reject = true)
    (hp : priceReady rot e w e.indices paid = true)
    (check : scan (fun a => force (Basic.reduced 6 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (literalRemaining d reject paid) = true) :
    test rot k ts e w guard p = true := by
  unfold test
  change (inputs k ts e p && scan
    (fun a => force (Basic.reduced 6 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (literalRemaining d (rejectMask d ts) (priceMask rot e w e.indices))) = true
  rw [ok,beq_iff_eq.mp hr,beq_iff_eq.mp hp,Bool.true_and]
  exact check

end Levine.LocalDoubleCut.SixFrameProposal.Literals
