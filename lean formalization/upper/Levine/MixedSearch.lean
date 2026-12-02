import Levine.MixedCompletions
import Levine.MixedCoordinates
import Levine.Classification

/-! A finite test for the mixed-family obligation. Its arguments are
directions in a four-dimensional binary space, a three-bit shift, one
reversal, and a list of at most eleven vertex identifications. -/

namespace Levine.Mixed

open Anchor CutSpace FiniteGame OldProfile CorePrices Classification
open SevenProduct (firstFrame secondFrame preferred Triple Square oldShift tripleValid tripleValid_of_onto
  second_onto tripleAt)
open scoped BigOperators Classical

def sameShape (c : Fin 10) (k : Terminal.Slot) (t : Triple) : Prop :=
  ∀ i j, SevenProduct.meet (tripleEdges c t i) (tripleEdges c t j) =
    SevenProduct.meet ((coreScreen 0).edge ((preferred k).slot i)) ((coreScreen 0).edge ((preferred k).slot j))

private theorem equal_shapes {n : ℕ} {c : Fin 10} (k : Terminal.Slot) (h : SevenProduct.Frame)
    (s : Square) (rev : Bool) (r : Overlap (coreScreen c).size)
    (A : Fin 7 ↪ Fin n) (B : Fin (coreScreen c).size ↪ Fin n)
    (old : oriented c (preferred k) h s rev r) (hr : Exact r A B) : sameShape c k h.triple := by
  let u (i : Fin 7) := (coreScreen 0).edge ((preferred k).slot i)
  let v (i : Fin 7) := (coreScreen c).edge (h.slot i)
  let swap (i : Fin 7) := rev != SevenHat.oddDot s.val (i.val+1)
  have head (i : Fin 7) : ((SevenProduct.swapEnds (swap i) (u i)).map A A)=(v i).map B B := by
    have hi := old i
    exact Prod.ext ((hr _ _).mp hi.1).symm ((hr _ _).mp hi.2).symm
  have same (i j : Fin 7) : SevenProduct.meet (u i) (u j)=SevenProduct.meet (v i) (v j) := by
    rw [←SevenProduct.meet_swap (swap i) (swap j),←SevenProduct.meet_embedding A,head i,head j,
      SevenProduct.meet_embedding]
  unfold sameShape
  rw [tripleEdges_frame]
  exact fun i j => (same i j).symm

def fits (t : Triple) (l : Terminal.Slot) : Bool :=
  (List.finRange 3).all fun i => !SevenHat.oddDot (l.val+1) (tripleAt t i).val

private theorem fits_physical (a b : GraphRelabel.Change) : fits (secondFrame a b).triple (Triangle.oldSlot b)=true := by
  have atGen : ∀ (k : Terminal.Slot) (i : Fin 3),
      dot (QuotientBridge.pointOfNat (k.val+1)) (QuotientBridge.pointOfNat ((preferred k).old i).val)=0 := by decide
  have char : ∀ (k : Terminal.Slot) (i : SevenProduct.Code), SevenHat.oddDot (k.val+1) i.val=
      decide (dot (QuotientBridge.pointOfNat (k.val+1)) (QuotientBridge.pointOfNat i.val)≠0) := by decide
  apply List.all_eq_true.mpr
  intro j _
  simp only [SevenProduct.tripleAt_frame,secondFrame,char,SevenProduct.pointCode_spec,SevenProduct.physical_coordinate,
    LinearEquiv.apply_symm_apply]
  rw [← SevenProduct.physical_coordinate]
  simp only [firstFrame,atGen,ne_self_iff_false,decide_false,Bool.not_false]

/-- Each hypothesis here concerns finite tables on at most eighteen
visible hats. The seven old directed pairs determine the forced matches.
Every as-yet-unmatched hat is tested both as a new hat and as a possible
copy of an existing one. -/
def PriceAll (c : Fin 10) : Prop :=
  ∀ k l, (c,k,l)∈CoreGeometry.possible → ∀ (t : Triple), tripleValid t=true → fits t l=true → sameShape c k t →
  ∀ (s : Square) (rev : Bool), Consistent (constraints c k t s rev)=true →
  ∀ w∈completions (constraints c k t s rev),
    (normalized c (preferred k) (frame t l) s rev (assignment (coreScreen c).size w)).failsJoint

theorem exclude_at {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {c : Fin 10} (A : Chart hn g T y 0) (B : Chart hn g T z c)
    (hT : Maximizes (halfRange hn g) T) (checked : PriceAll c)
    (pair : (c,Triangle.oldSlot A.change,Triangle.oldSlot B.change)∈CoreGeometry.possible) :
    exterior (halfRange hn g) T y≤16/5 ∨ exterior (halfRange hn g) T z≤16/5 := by
  let k := Triangle.oldSlot A.change
  let l := Triangle.oldSlot B.change
  let f := firstFrame A.change
  let h := secondFrame A.change B.change
  let s := oldShift A.change B.change f h
  let rev := B.change.reverseAll != A.change.reverseAll
  obtain ⟨r,hr⟩ := actual_overlap A.hats B.hats
  have old : oriented c (preferred k) h s rev r := physical_oriented A B r hr
  have cover := constrained c k h s rev r old
  have consistent := consistent_of_covers A.hats B.hats r hr _ cover
  have cases := mem_completions A.hats B.hats r hr _ cover
  have passed := checked k l pair h.triple (tripleValid_of_onto h (second_onto _ _))
    (fits_physical _ _) (equal_shapes k h s rev r A.hats B.hats old hr) s rev consistent (List.ofFn r) cases
  rw [assigned] at passed
  change (normalized c f (frame (secondFrame A.change B.change).triple (Triangle.oldSlot B.change))
    s rev r).failsJoint at passed
  rw [real_frame] at passed
  exact Layout.excludes _ passed A B hT (realized A B r hr)

theorem mixedSevenExclusion_of_prices (checked : ∀ c, PriceAll c) : MixedSevenExclusion := by
  intro n hn g T hT y z d e c pair ha hb hy hz
  obtain ⟨p,hp⟩ := (coreScreen 0).placement ha
  obtain ⟨q,hq⟩ := (coreScreen c).placement hb
  let A : Chart hn g T y 0 := ⟨d,p,hp⟩
  let B : Chart hn g T z c := ⟨e,q,hq⟩
  rcases exclude_at A B hT (checked c) pair with low|low
  · exact hy.not_ge low
  · exact hz.not_ge low

end Levine.Mixed
