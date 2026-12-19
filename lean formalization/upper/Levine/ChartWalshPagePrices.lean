import Levine.ChartWalshPageInternal
import Levine.LocalDoublePriceUnion

/-! A page can need dozens of prices. Evaluate the Walsh calculations
in small groups. The intermediate data are just one bit per address,
so the kernel can release the much larger coefficient tables after
each group. -/
namespace Levine.LocalDoubleCut.Six.Page.Prices

open LocalDoubleCut.Grid PhysicalCutMasks.Exterior
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle GraphCutSpan.Kernel GraphCutSpan.Fixed.Symmetry
open GraphicMinor.Codes (Code fromNat)
open private gather_or from Levine.LocalDoublePriceUnion
open private scan from Levine.LocalDoubleFull

private theorem union_append (rot : List (Move (4+4))) (layout : Pages.Layout 24 16)
    (sc : Scheme 24) (y : Code 8) (xs ys : List Certificate) :
    Pages.union 6 rot layout sc y (xs ++ ys) =
      Pages.union 6 rot layout sc y xs ||| Pages.union 6 rot layout sc y ys := by
  induction xs with
  | nil => simp [Pages.union]
  | cons x xs ih => rw [List.cons_append,Pages.union,Pages.union,ih,Nat.or_assoc]

def ready (rot : List (Move (4+4))) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (y : ℕ) (indices : List ℕ) (v : ℕ) :=
  let cs := indices.filterMap (fun j => w.prices[j]?)
  Full.gather 16 (Pages.union 6 rot l sc (fromNat 8 y) cs) == v

variable {rot : List (Move (4+4))} {l : Pages.Layout 24 16}
    {sc : Scheme 24} {w : Plan} {y v : ℕ}

theorem append {xs ys : List ℕ} {a b : ℕ}
    (ha : ready rot l sc w y xs a = true) (hb : ready rot l sc w y ys b = true) :
    ready rot l sc w y (xs ++ ys) (a ||| b) = true := by
  simp only [ready,beq_iff_eq] at *
  rw [List.filterMap_append,union_append,gather_or,ha,hb]

theorem reindex {indices : List ℕ}
    (proof : ready rot l sc w y indices v = true)
    (target : List ℕ) (same : indices = target) : ready rot l sc w y target v = true := by
  rw [←same]
  exact proof

def balance (t : Full.Table 6 24) (l : Pages.Layout 24 16) (sc : Scheme 24)
    (ps : ℕ → List Pivot) (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    (actions : List (PageLift 6 24 16 8)) (path : ℕ → List ℕ) (y v : ℕ) :=
  let u := fromNat 8 y
  let keep := stackedPermitted 16 (planes t l u) (ps y)
  let z := keep ^^^ (keep &&& v)
  let closed := fillPage actions (path y) u z
  scan (Pages.inspect 6 l sc guard addr y) 16 0 ((2^(2^16)-1) ^^^ closed)

set_option maxRecDepth 16384
set_option maxHeartbeats 800000
set_option exponentiation.threshold 65536

theorem checked {t : Full.Table 6 24} {ps : ℕ → List Pivot} {bank : ℕ → List ℕ}
    {guard : ℕ → ℕ → Bool} {addr : ℕ → ℕ → ℕ}
    {steps : List (PageMove 6 24 8)} {actions : List (PageLift 6 24 16 8)}
    {path : ℕ → List ℕ} (bound : y < 256) (paid : ready rot l sc w y (bank y) v = true)
    (ok : balance t l sc ps guard addr actions path y v = true) :
    Segment (dispatch steps (orbitTest rot t l sc w bank ps guard addr actions path))
      y (y+1) := by
  intro i lo hi
  have eq : i = y := by omega
  subst i
  rw [dispatch,Bool.or_eq_true]
  refine Or.inr ?_
  simp only [ready,beq_iff_eq] at paid
  have hy : (fromNat 8 y).val = y := Nat.mod_eq_of_lt bound
  simpa only [orbitTest,stackedRemaining,balance,hy,paid] using ok

end Levine.LocalDoubleCut.Six.Page.Prices
