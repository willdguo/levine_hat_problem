import Levine.SevenProductOldEdges

/-! Intersections of the seven old edge pairs give a basis-sensitive
necessary invariant for an alignment. The physical word size disappears
from this calculation. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

def meet {I : Type*} [DecidableEq I] (e f : I × I) : ℕ :=
  (if e.1=f.1 then 1 else 0)+(if e.1=f.2 then 1 else 0)+
  (if e.2=f.1 then 1 else 0)+(if e.2=f.2 then 1 else 0)

theorem meet_swap {I : Type*} [DecidableEq I] (a b : Bool) (e f : I × I) :
    meet (swapEnds a e) (swapEnds b f)=meet e f := by
  cases a <;> cases b <;> simp [meet,swapEnds] <;> omega

theorem meet_embedding {I J : Type*} [DecidableEq I] [DecidableEq J] (f : I ↪ J) (a b : I×I) :
    meet (a.map f f) (b.map f f)=meet a b := by simp [meet]

def shapeKey (edges : Fin 7 → Fin 7 × Fin 7) : ℕ :=
  ∑ i : Fin 7, ∑ j : Fin 7, (if j < i then 4^(7*i.val+j.val)*meet (edges i) (edges j) else 0)

def Frame.oldEdges (f : Frame) (i : Fin 7) := SevenHat.edge (f.slot i)

theorem equal_keys {n : ℕ} (f h : Frame) (r : Square) (b : Bool) (R : Overlap)
    (A B : Fin 7 ↪ Fin n) (old : oriented f h r b R) (exactR : Exact R A B) :
    shapeKey f.oldEdges=shapeKey h.oldEdges := by
  let rev (i : Fin 7) := b != SevenHat.oddDot r.val (i.val+1)
  have image (i : Fin 7) : ((swapEnds (rev i) (f.oldEdges i)).map A A)=(h.oldEdges i).map B B := by
    have hi := old i
    exact Prod.ext ((exactR _ _).mp hi.1).symm ((exactR _ _).mp hi.2).symm
  have same (i j : Fin 7) : meet (f.oldEdges i) (f.oldEdges j)=meet (h.oldEdges i) (h.oldEdges j) := by
    rw [← meet_swap (rev i) (rev j),← meet_embedding A,image i,image j,meet_embedding]
  simp only [shapeKey,same]

abbrev Triple := Fin 4096

def Frame.triple (f : Frame) : Triple :=
  Fin.ofNat 4096 ((f.old 0).val+16*(f.old 1).val+256*(f.old 2).val)

def tripleAt (t : Triple) (i : Fin 3) : Code := nibble t.val i.val

private theorem decode_three : ∀ (a b c : Code) (i : Fin 3),
    tripleAt (Fin.ofNat 4096 (a.val+16*b.val+256*c.val)) i = ![a,b,c] i := by
  intro a b c i
  have bound : a.val+16*b.val+256*c.val<4096 := by omega
  fin_cases i <;> apply Fin.ext
  · change (((a.val+16*b.val+256*c.val)%4096) >>> 0)%16=a.val
    rw [Nat.mod_eq_of_lt bound,Nat.shiftRight_zero]
    omega
  · change (((a.val+16*b.val+256*c.val)%4096) >>> 4)%16=b.val
    rw [Nat.mod_eq_of_lt bound,Nat.shiftRight_eq_div_pow]
    norm_num
    omega
  · change (((a.val+16*b.val+256*c.val)%4096) >>> 8)%16=c.val
    rw [Nat.mod_eq_of_lt bound,Nat.shiftRight_eq_div_pow]
    norm_num
    omega

theorem tripleAt_frame (f : Frame) (i : Fin 3) : tripleAt f.triple i=f.old i := by
  rw [Frame.triple,decode_three]
  fin_cases i <;> rfl

def xor (a b : Code) : Code := Fin.ofNat 16 (a.val ^^^ b.val)

def oldCode (t : Triple) (i : Fin 7) : Code :=
  let k := i.val+1
  let x (j : Fin 3) := if k.testBit j.val then tripleAt t j else 0
  xor (xor (x 0) (x 1)) (x 2)

def tripleEdges (t : Triple) (i : Fin 7) := SevenHat.edge (Fin.ofNat 15 ((oldCode t i).val-1))

private theorem pt_xor : ∀ a b : Code,
    QuotientBridge.pointOfNat (xor a b).val=QuotientBridge.pointOfNat a.val+QuotientBridge.pointOfNat b.val :=
  by decide

private theorem point_index : ∀ t : Code, pointCode (QuotientBridge.pointOfNat t.val)=t := by decide

theorem frame_code (f : Frame) (i : Fin 7) :
    QuotientBridge.pointOfNat (oldCode f.triple i).val=f.map (oldVector i) := by
  have hi : oldVector i=((oldVector i).1,0) := Prod.ext rfl (oldVector_last i)
  have coordinate : ∀ (k : Fin 7) (j : Fin 3), (oldVector k).1 j =
      (if (k.val+1).testBit j.val then (1:Bit) else 0) := by decide
  rw [hi,f.old_apply,Fin.sum_univ_three]
  simp only [oldCode,pt_xor,tripleAt_frame,coordinate]
  have bit (d : Bool) (j : Code) : QuotientBridge.pointOfNat ((if d then j else 0):Code).val =
      (if d then (1:Bit) else 0) • QuotientBridge.pointOfNat j.val := by
    cases d <;> simp [show QuotientBridge.pointOfNat 0=0 by decide]
  simp only [bit]

theorem tripleEdges_frame (f : Frame) : tripleEdges f.triple = f.oldEdges := by
  funext i
  simp only [tripleEdges,Frame.oldEdges,Frame.slot,← frame_code,point_index]

def tripleValid (t : Triple) : Bool := (List.finRange 7).all fun i => oldCode t i != 0

theorem tripleValid_of_onto (f : Frame) (onto : Function.Surjective f.map) : tripleValid f.triple=true := by
  apply List.all_eq_true.mpr
  intro i _
  apply bne_iff_ne.mpr
  intro eq
  have h := frame_code f i
  rw [eq] at h
  have null : f.map (oldVector i)=f.map 0 := by
    rw [map_zero,← h]
    decide
  exact oldVector_ne _ ((Finite.injective_iff_surjective.mpr onto) null)

end Levine.SevenProduct
