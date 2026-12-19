import Levine.ChartWalshOrbitClosure
import Levine.ChartWalshPageDescent

/-! A price that succeeds on any lift of an orbit suffices. First
certify the masks hit by a batch of prices. Add any other addresses
verified by the guard, then close the union under affine changes. -/
namespace Levine.GraphCutSpan.Fixed.Symmetry

open Anchor Quotient QuotientBridge RankSeven LocalDoubleCut.Grid
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse PhysicalCutMasks LocalDoubleCut.Full
open GraphicMinor.Codes (Code vector fromNat)
open private scan scan_sound from Levine.LocalDoubleFull
open private used from Levine.ChartWalshCombined
open private force force_eq from Levine.ChartWalshSparse
open private Safe grow_safe from Levine.ChartWalshOrbitClosure

variable {r k d : ℕ} {sc : Scheme d} {p : FourSubspaces.Index} {w : Plan}

def Sealed (r k : ℕ) (sc : Scheme d) (z : ℕ) := Safe r k sc z

theorem join {z a : ℕ} (left : Sealed r k sc z) (right : Sealed r k sc a) :
    Sealed r k sc (z ||| a) := by
  intro x hit n
  rw [Nat.testBit_or,Bool.or_eq_true] at hit
  exact hit.elim (fun h => left x h) (fun h => right x h)

def earned (rot : List (Move (r+4))) (sc : Scheme d) (w : Plan)
    (indices : List ℕ) (z : ℕ) :=
  gather d (Bundle.union rot sc (indices.filterMap (fun i => w.prices[i]?))) == z

theorem seal_price {rot : List (Move (r+4))} (ok : Rotates rot)
    (patterns : Patterns r) (sv : sc.valid r p = true) (all : readsBasis r sc = true)
    (reject : Star.Rejects r k w p)
    {indices : List ℕ} {z : ℕ} (yes : earned rot sc w indices z = true) :
    Sealed r k sc z := by
  intro x hit n i j distinct odd chart rank _ m rep eq f high
  have same : m = maskAt r sc x := beq_iff_eq.mp eq
  subst m
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨model,image⟩ := model_of_mask_at (T:=T) patterns sv all rep
  have cover := Ambient.covers i j chart rank
  rw [←beq_iff_eq.mp yes,gather_bit] at hit
  obtain ⟨c,hc,paid⟩ := used _ _ _ _ hit
  obtain ⟨_,_,entry⟩ := List.mem_filterMap.mp hc
  exact (reject distinct odd chart high image c (List.mem_of_getElem? entry)
    (nonnegative ok cover image sv x model c paid)).elim

def checked (r : ℕ) (sc : Scheme d) (guard : ℕ → ℕ → Bool)
    (addr : ℕ → ℕ) (depth start z : ℕ) :=
  scan (fun a => force (Basic.reduced r sc (fromNat d a)) (guard (addr a))) depth start z

theorem combine {guard : ℕ → ℕ → Bool} {addr : ℕ → ℕ} {depth start z : ℕ}
    (left : checked r sc guard addr depth start (z % 2^(2^depth)) = true)
    (right : checked r sc guard addr depth (start+2^depth) (z >>> (2^depth)) = true) :
    checked r sc guard addr (depth+1) start z = true := by
  rw [checked,scan,Bool.or_eq_true]
  exact .inr (Bool.and_eq_true_iff.mpr ⟨left,right⟩)

theorem seal_guard {guard : ℕ → ℕ → Bool} {addr : ℕ → ℕ} {z : ℕ}
    (patterns : Patterns r) (safe : Pivot.Spaces.Safe r k guard)
    (ok : checked r sc guard addr d 0 z = true) : Sealed r k sc z := by
  intro x hit n i j distinct odd image rank _ m rep eq
  have yes := scan_sound _ _ _ _ ok x.val x.isLt hit
  have same : m = maskAt r sc x := beq_iff_eq.mp eq
  subst m
  apply safe i j distinct odd image rank (addr x.val) _ rep
  simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
    show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using yes

def complete (z : ℕ) (steps : List (Lift r d)) :=
  ((2^(2^d)-1) &&& steps.foldl grow z) == 2^(2^d)-1

theorem redirect {z : ℕ} (patterns : Patterns r) (sv : sc.valid r p = true)
    (initial : Sealed r k sc z) {steps : List (Lift r d)}
    (ok : steps.all (Lift.valid k sc) = true)
    (yes : complete z steps = true) : Star.Redirect r k w p := by
  refine Star.Redirect.other (guard:=addressGate r sc) ?_ ?_
  · intro n i j distinct odd chart rank ptr m rep eq
    let x := fromNat d ptr
    have hit := congrArg (fun v : ℕ => v.testBit x.val) (beq_iff_eq.mp yes)
    simp only [Nat.testBit_and,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt,
      Bool.true_and] at hit
    exact grow_safe patterns ok initial x hit i j distinct odd chart rank 0 m rep eq
  · intro n i j _ _ chart rank T image
    obtain ⟨a,ha⟩ := index_of_valid image sv
    refine Or.inr ⟨a.val,maskAt r sc a,maskAt_iff patterns
      (Ambient.covers i j chart rank) image sv a ha,?_⟩
    rw [addressGate,show fromNat d a.val = a from Fin.ext (Nat.mod_eq_of_lt a.isLt)]
    exact beq_iff_eq.mpr rfl

end Levine.GraphCutSpan.Fixed.Symmetry
