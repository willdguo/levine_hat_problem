import Levine.LocalDoubleSixGroupedStacked
import Levine.LocalDoublePriceUnion

/-! Check small groups of expensive bit masks independently, then use
literal masks for the final page test. All literals are untrusted:
each exact equality is separately checked, and list identities account
for every original hint and price. -/
namespace Levine.LocalDoubleCut.Six.Page.Permuted.Literals

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphCutSpan.Fixed GraphCutSpan.Fixed.Symmetry
open GraphicMinor.Codes (Code fromNat)
open OneExtra (Matrix)
open private union full from Levine.LocalDoubleFullMasks
open private plane bad detBits loops from Levine.LocalDoubleSixMasks
open private scan from Levine.LocalDoubleFull
open private gather_or from Levine.LocalDoublePriceUnion

private theorem union_append {α : Type} (f : α → ℕ) (a b : List α) :
    union f (a ++ b) = union f a ||| union f b := by
  induction a with
  | nil =>
    change union f b = 0 ||| union f b
    simp
  | cons x xs ih =>
    change (f x ||| union f (xs ++ b)) = (f x ||| union f xs) ||| union f b
    rw [ih,Nat.or_assoc]

/-- The expensive rejection calculation is only performed on a small
group; rejectReady is its exact semantic mask. -/
def rejectMask (d : ℕ) (v : Matrix 6) (ps : List Hint) :=
  union (fun h => bad d (permute v h.perm) h.pivot) ps

def rejectReady (d : ℕ) (v : Matrix 6) (ps : List Hint) (z : ℕ) :=
  rejectMask d v ps == z

def rejectCheck (d : ℕ) (v : Matrix 6) (ps : List Hint) (z : ℕ) :=
  Full.Stacked.reject d ps
    (fun h => detBits (permute v h.perm) h.pivot.1 h.pivot.2)
    (fun h => plane (permute v h.perm) h.pivot) == z

theorem reject_of_check {d : ℕ} {v : Matrix 6} {ps : List Hint} {z : ℕ}
    (yes : rejectCheck d v ps z = true) : rejectReady d v ps z = true := by
  rw [rejectCheck,Full.Stacked.reject_eq] at yes
  suffices eq : (fun h : Hint => detBits (permute v h.perm) h.pivot.1 h.pivot.2 &&&
      (full d ^^^ Full.Stacked.pass (full d) (plane (permute v h.perm) h.pivot))) =
        (fun h : Hint => bad d (permute v h.perm) h.pivot) by
    rw [eq] at yes
    exact yes
  funext h
  rw [Full.Stacked.pass,Full.Roster.sparse_eq]
  rfl

theorem reject_append {d : ℕ} {v : Matrix 6} {a b : List Hint} {x y : ℕ}
    (ha : rejectReady d v a x = true) (hb : rejectReady d v b y = true) :
    rejectReady d v (a ++ b) (x ||| y) = true := by
  rw [rejectReady,rejectMask,union_append]
  change ((rejectMask d v a ||| rejectMask d v b) == (x ||| y)) = true
  rw [beq_iff_eq.mp ha,beq_iff_eq.mp hb]
  exact beq_iff_eq.mpr rfl

theorem reject_reindex {d : ℕ} {v : Matrix 6} {ps : List Hint} {z : ℕ}
    (h : rejectReady d v ps z = true) (target : List Hint) (same : ps = target) :
    rejectReady d v target z = true := by
  rw [← same]
  exact h

def loopReady (d : ℕ) (v : Matrix 6) (z : ℕ) := loops d v == z

/-- Check an exact contiguous marker mask for only these price indices. -/
def priceMask (rot : List (Move (4+4))) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (y : Code 8) (indices : List ℕ) :=
  Full.gather 16 (Pages.union 6 rot l sc y (indices.filterMap (fun j => w.prices[j]?)))

def priceReady (rot : List (Move (4+4))) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (y : Code 8) (indices : List ℕ) (z : ℕ) :=
  priceMask rot l sc w y indices == z

private theorem price_union_append (rot : List (Move (4+4))) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (y : Code 8) (xs ys : List Certificate) :
    Pages.union 6 rot l sc y (xs ++ ys) =
      Pages.union 6 rot l sc y xs ||| Pages.union 6 rot l sc y ys := by
  induction xs with
  | nil => simp [Pages.union]
  | cons x xs ih => rw [List.cons_append,Pages.union,Pages.union,ih,Nat.or_assoc]

theorem price_append {rot : List (Move (4+4))} {l : Pages.Layout 24 16}
    {sc : Scheme 24} {w : Plan} {y : Code 8} {a b : List ℕ} {x z : ℕ}
    (ha : priceReady rot l sc w y a x = true)
    (hb : priceReady rot l sc w y b z = true) :
    priceReady rot l sc w y (a ++ b) (x ||| z) = true := by
  rw [priceReady,priceMask,List.filterMap_append,price_union_append,gather_or]
  change ((priceMask rot l sc w y a ||| priceMask rot l sc w y b) == (x ||| z)) = true
  rw [beq_iff_eq.mp ha,beq_iff_eq.mp hb]
  exact beq_iff_eq.mpr rfl

theorem price_reindex {rot : List (Move (4+4))} {l : Pages.Layout 24 16}
    {sc : Scheme 24} {w : Plan} {y : Code 8} {ps : List ℕ} {z : ℕ}
    (h : priceReady rot l sc w y ps z = true) (target : List ℕ) (same : ps = target) :
    priceReady rot l sc w y target z = true := by
  rw [← same]
  exact h

/-- The final calculation uses only three small literal masks. -/
def literalRemaining (loop reject paid : ℕ) :=
  let keep := full 16 ^^^ (loop ||| reject)
  keep ^^^ (keep &&& paid)

theorem test_of_literals {rot : List (Move (4+4))} {t : Full.Table 6 24}
    {l : Pages.Layout 24 16} {sc : Scheme 24} {w : Plan}
    {bank : ℕ → List ℕ} {ps : ℕ → List Hint}
    {guard : ℕ → ℕ → Bool} {addr : ℕ → ℕ → ℕ} {y loop reject paid : ℕ}
    (hl : loopReady 16 (planes t l (fromNat 8 y)) loop = true)
    (hr : rejectReady 16 (planes t l (fromNat 8 y)) (ps (fromNat 8 y).val) reject = true)
    (hp : priceReady rot l sc w (fromNat 8 y) (bank (fromNat 8 y).val) paid = true)
    (check : scan (Pages.inspect 6 l sc guard addr y) 16 0
      (literalRemaining loop reject paid) = true) :
    test rot t l sc w bank ps guard addr y = true := by
  unfold test remaining permitted
  change scan (Pages.inspect 6 l sc guard addr y) 16 0
    (literalRemaining (loops 16 (planes t l (fromNat 8 y)))
      (rejectMask 16 (planes t l (fromNat 8 y)) (ps (fromNat 8 y).val))
      (priceMask rot l sc w (fromNat 8 y) (bank (fromNat 8 y).val))) = true
  rw [beq_iff_eq.mp hl,beq_iff_eq.mp hr,beq_iff_eq.mp hp]
  exact check

/-- The original affine dispatch can be true on the rest of an interval
without invoking any expensive page calculation. -/
theorem segment_of_head_tail {r D b : ℕ} {steps : List (PageMove r D b)}
    {test : ℕ → Bool} {lo hi : ℕ} (head : test lo = true)
    (tail : Segment (fun n => steps.any fun s => decide ((s.map (fromNat b n)).val < n))
      (lo+1) hi) : Segment (dispatch steps test) lo hi := by
  intro j low high
  by_cases h : j = lo
  · subst j
    rw [dispatch,head,Bool.or_true]
  · have seen := tail j (by omega) high
    change (steps.any fun s => decide ((s.map (fromNat b j)).val < j)) = true at seen
    rw [dispatch,seen,Bool.true_or]

end Levine.LocalDoubleCut.Six.Page.Permuted.Literals
