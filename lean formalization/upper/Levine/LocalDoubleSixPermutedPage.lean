import Levine.ChartWalshPageSix

/-! A coordinate permutation is chosen independently for each pair of
pivot edges.  Moving any two coordinates to the final two positions
does not change the cut pairing.  Thus each determinant-gated
four-coordinate graphic obstruction remains sound.  The existing
affine page descent is unchanged. -/
namespace Levine.LocalDoubleCut.Six.Page.Permuted

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphCutSpan.Fixed GraphCutSpan.Fixed.Symmetry
open GraphicMinor.Codes (Code fromNat vector)
open OneExtra (Matrix read)
open private used from Levine.ChartWalshPageCoverage
open private scan scan_sound from Levine.LocalDoubleFull
open private force_eq from Levine.ChartWalshSparse
open private union union_bit full bit_full from Levine.LocalDoubleFullMasks
open private bad not_bad loops no_loops from Levine.LocalDoubleSixMasks
open scoped Classical BigOperators

variable {k : ℕ}

/-- The last two positions of this permutation select the minor whose
determinant must be one. All six coordinates are still retained. -/
structure Hint where
  pivot : Six.Pivot
  perm : Equiv.Perm (Fin 6)

def permute (v : Matrix 6) (p : Equiv.Perm (Fin 6)) : Matrix 6 :=
  fun e u => v e (p u)

@[simp] theorem read_permute (v : Matrix 6) (p : Equiv.Perm (Fin 6))
    (a : ℕ) (e : Fin 15) :
    read (permute v p) a e = (read v a e) ∘ p := rfl

private theorem pairing_perm (p : Equiv.Perm (Fin 6))
    (a b : Quotient.Cube 6) :
    pairing (a ∘ p) (b ∘ p) = pairing a b := by
  change (∑ u, a (p u) * b (p u)) = ∑ u, a u * b u
  exact Equiv.sum_comp p (fun u => a u * b u)

/-- Each hint removes only the assignments for which its chosen
two-by-two determinant is nonzero and the quotient roster is impossible.
The original full-image cut columns must also be nonzero. -/
def permitted (d : ℕ) (v : Matrix 6) (ps : List Hint) :=
  full d ^^^ (loops d v ||| union (fun h => bad d (permute v h.perm) h.pivot) ps)

theorem permitted_of_fits {d n : ℕ} {i j : Point → Fin n} {x : Code d}
    {v : Matrix 6} (distinct : ∀ a, i a ≠ j a)
    (rank : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6)
    (fit : ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (read v x.val e) y)
    (ps : List Hint) : (permitted d v ps).testBit x.val = true := by
  have pivots : (union (fun h : Hint => bad d (permute v h.perm) h.pivot) ps).testBit x.val = false := by
    apply Bool.eq_false_iff.mpr
    intro hit
    obtain ⟨h,_,hh⟩ := (union_bit _ _ _).mp hit
    have fit' : ∀ X, ∃ y, ∀ e,
        cutMap i j X (numbered e) = pairing (read (permute v h.perm) x.val e) y := by
      intro X
      obtain ⟨y,eq⟩ := fit X
      refine ⟨y ∘ h.perm,fun e => (eq e).trans ?_⟩
      rw [read_permute, pairing_perm]
    exact not_bad rank fit' h.pivot hh
  rw [permitted,Nat.testBit_xor,Nat.testBit_or,bit_full,pivots,
    Bool.eq_false_iff.mpr (no_loops (x:=x) distinct fit)]
  rfl

theorem keep_bit {n : ℕ} {ss : List Label} {i j : Point → Fin n}
    {t : Full.Table 6 24} {l : Pages.Layout 24 16} {x : Code 24}
    (ok : t.valid k ss = true) (routes : routesOk t l = true)
    (model : Models (RankSeven.Ambient.physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 k))
    (distinct : ∀ a, i a ≠ j a)
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6) (ps : List Hint) :
    (permitted 16 (planes t l (l.high 8 x)) ps).testBit (l.low x).val = true := by
  refine permitted_of_fits (x:=l.low x) distinct dim ?_ _
  intro X
  have mem : coordinates (cutMap i j X) ∈ decode (Archive.basis 6 k) := by
    rw [← chart]
    exact LinearMap.mem_range_self (projected i j) X
  obtain ⟨z,he⟩ := (RankSeven.Ambient.packed_range (r:=6) (k:=k) _).mpr mem
  refine ⟨tail z, fun e => ?_⟩
  rw [columns routes x e]
  exact (congrFun he.symm (numbered e)).trans
    (Full.Table.read ok model e z (he.symm ▸ LinearMap.mem_range_self _ _))

def remaining (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Hint) (y : Code 8) :=
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  let paid := Full.gather 16 (Pages.union 6 rot l sc y cs)
  let keep := permitted 16 (planes t l y) (ps y.val)
  keep ^^^ (keep &&& paid)

def test (rot : List (Move (4+4))) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Hint)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  scan (Pages.inspect 6 l sc guard addr y) 16 0
    (remaining rot t l sc w bank ps (fromNat 8 y))

theorem safe_by_descent {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 6) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Hint)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    (tv : t.valid k sc.basis = true) (rv : routesOk t l = true)
    (sv : sc.valid 6 66 = true) (validPage : Pages.valid 6 4 8 l sc = true)
    (inv : l.invertible = true) (basis : readsBasis 6 sc = true)
    (reject : Star.Rejects 6 k w 66) (safe : Pivot.Spaces.Safe 6 k guard)
    (steps : List (PageMove 6 24 8)) (valid : steps.all (PageMove.valid k l sc) = true)
    (yes : Segment (dispatch steps (test rot t l sc w bank ps guard addr)) 0 256) :
    Pivot.Spaces.Safe 6 k (addressGate 6 sc) := by
  intro n
  refine descend patterns valid yes ?_
  intro a paid n i j distinct odd chart rank ptr m rep eq f high
  have same : m = maskAt 6 sc a := beq_iff_eq.mp eq
  subst m
  let T := Ambient.physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨ha,image⟩ := model_of_mask (T:=T) patterns sv basis rep
  have cover := Ambient.covers i j chart rank
  have dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6 :=
    (Star.rank_eq chart rank image).trans (by decide)
  let y := l.high 8 a
  let x := l.low a
  have here : test rot t l sc w bank ps guard addr y.val = true := paid
  unfold test at here
  have ey : fromNat 8 y.val = y := Fin.ext (Nat.mod_eq_of_lt y.isLt)
  rw [ey] at here
  let cs := (bank y.val).filterMap (fun u => w.prices[u]?)
  cases hit : (Pages.union 6 rot l sc y cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,hit⟩ := used 6 rot l sc y cs _ hit
    obtain ⟨_,_,entry⟩ := List.mem_filterMap.mp hc
    exact (reject distinct odd chart high image c (List.mem_of_getElem? entry)
      (Pages.nonnegative ok cover image sv validPage a ha c hit)).elim
  | false =>
    have live : (permitted 16 (planes t l y) (ps y.val)).testBit x.val = true :=
      Permuted.keep_bit tv rv ha chart distinct dim (ps y.val)
    have bit_ok : (remaining rot t l sc w bank ps y).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,Full.gather_bit,live]
      change (true ^^ (true && (Pages.union 6 rot l sc y cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ here x.val x.isLt bit_ok
    have back : l.restore y.val x.val = a := l.restore_eq (b:=8) rfl inv a
    refine safe i j distinct odd chart rank (addr y.val x.val) _ rep ?_ f high
    simpa only [Nat.zero_add, Pages.inspect, force_eq, back] using checked

end Levine.LocalDoubleCut.Six.Page.Permuted
