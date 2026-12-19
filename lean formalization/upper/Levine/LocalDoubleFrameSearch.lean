import Levine.LocalDoubleFrames
import Levine.LocalDoubleFull

/-! Use several contractions, each covering an entire table of lifts.
An actual graph survives every contraction independently. -/
namespace Levine.LocalDoubleCut.Contraction

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven LocalDoubleCut.Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse
open GraphicMinor.Codes (Code vector fromNat)
open private used from Levine.ChartWalshCombined
open private force force_eq from Levine.ChartWalshSparse

open private scan scan_sound from Levine.LocalDoubleFull
open Full (gather gather_bit)
open SpaceCensus

variable {q d k : ℕ}

def retain (d : ℕ) : List (Frame q d) → ℕ
  | [] => 2^(2^d)-1
  | t :: ts => t.permitted &&& retain d ts

theorem retain_bit {n : ℕ} {i j : Point → Fin n}
    {ss : List Label} {x : Code d} {ts : List (Frame q d)}
    (ok : ts.all (Frame.valid k ss) = true)
    (model : Models (Ambient.physicalSpace (r:=4) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 4 k))
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 4+q) :
    (retain d ts).testBit x.val = true := by
  induction ts with
  | nil => simp [retain, Nat.testBit_two_pow_sub_one, x.isLt]
  | cons t ts ih =>
    rw [List.all_cons] at ok
    obtain ⟨ht,rest⟩ := Bool.and_eq_true_iff.mp ok
    rw [retain, Nat.testBit_and, Frame.live ht model chart dim, ih rest]
    rfl

def remaining (rot : List (Move (4+4))) (ts : List (Frame q d)) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := gather d (Bundle.union rot e.scheme prices)
  retain d ts ^^^ (retain d ts &&& paid)

def test (rot : List (Move (4+4))) (k : ℕ) (ts : List (Frame q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  decide ((4+4)-(FourSubspaces.basis p).length = 4+q) &&
    ts.all (Frame.valid k e.scheme.basis) && e.scheme.valid 4 p &&
    scan (fun a => force (Basic.reduced 4 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (remaining rot ts e w)

theorem resolved {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 4) (ts : List (Frame q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (yes : test rot k ts e w guard p = true) : Star.Resolved 4 k w guard p := by
  intro n i j distinct _ chart rank T image
  obtain ⟨inputs,checks⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨both,sv⟩ := Bool.and_eq_true_iff.mp inputs
  obtain ⟨size,tv⟩ := Bool.and_eq_true_iff.mp both
  obtain ⟨x,hx⟩ := index_of_valid image sv
  have full := Ambient.covers i j chart rank
  have dim := Star.rank_eq chart rank image
  rw [of_decide_eq_true size] at dim
  have live := retain_bit tv hx chart dim
  let cs := e.indices.filterMap (fun i => w.prices[i]?)
  cases hit : (Bundle.union rot e.scheme cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,h⟩ := used rot e.scheme cs _ hit
    obtain ⟨a,_,mem⟩ := List.mem_filterMap.mp hc
    exact Or.inl ⟨c,List.mem_of_getElem? mem,nonnegative ok full image sv x hx c h⟩
  | false =>
    refine Or.inr ⟨e.address x.val,maskAt 4 e.scheme x,
      maskAt_iff patterns full image sv x hx,?_⟩
    have bit : (remaining rot ts e w).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,gather_bit,live]
      change (true ^^ (true && (Bundle.union rot e.scheme cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ checks x.val x.isLt bit
    simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
      show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using checked

end Levine.LocalDoubleCut.Contraction
