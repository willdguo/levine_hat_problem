import Levine.MixedLayout
import Levine.MixedVertices
import Levine.SevenProductShape
import Levine.SevenProductFrameRead

/-! Recover the compact numeric placement from the two old coordinate
frames and the exact coincidences of their physical hats. -/

namespace Levine.Mixed

open Anchor CutSpace FiniteGame OldProfile CorePrices
open SevenProduct (Code Gauge Frame Square Triple encode encode_eq encode_decode oldShift shift
  firstFrame secondFrame preferred preferred_onto second_onto common_embedding first_coordinate
  reads_cover Reads first second tripleAt tripleAt_frame)
open scoped BigOperators Classical

set_option maxHeartbeats 2000000
set_option maxRecDepth 8192

def pack (base : ℕ) : (n : ℕ) → (Fin n → ℕ) → ℕ
  | 0,_ => 0
  | n+1,f => f 0 + base*pack base n (Fin.tail f)

private theorem digit_pack (base : ℕ) (hp : 0<base) (n : ℕ) (f : Fin n → ℕ)
    (small : ∀ i,f i<base) (i : Fin n) : (pack base n f/base^i.val)%base=f i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [pack,Nat.mod_eq_of_lt (small 0)]
    · change ((f 0+base*pack base n (Fin.tail f))/base^(j.val+1))%base=Fin.tail f j
      rw [pow_succ',← Nat.div_div_eq_div_mul,Nat.add_mul_div_left _ _ hp,
        Nat.div_eq_of_lt (small 0),zero_add]
      exact ih (Fin.tail f) (fun t => small t.succ) j

def read (f : Frame) (s r : Code) : Code :=
  ((List.finRange 16).find? (fun w => f.readCode w == SevenProduct.xor r s)).getD 0

private theorem encode_injective : Function.Injective encode := by
  intro a b h
  rw [encode_eq,encode_eq] at h
  rw [←Triangle.decode_label a,h,Triangle.decode_label]

theorem read_spec (f : Frame) (onto : Function.Surjective f.map) (s r : Code) :
    (Triangle.decode (read f s r)).comp f.map = Triangle.decode r+Triangle.decode s := by
  let E := LinearEquiv.ofBijective f.map ⟨(Finite.injective_iff_surjective).mpr onto,onto⟩
  let l := Triangle.decode r+Triangle.decode s
  let z := SevenPhysical.label (l.comp E.symm.toLinearMap)
  have eq : f.readCode z=SevenProduct.xor r s := by
    rw [Frame.readCode_eq,←SevenProduct.encode_add_code]
    apply congrArg encode
    rw [show Triangle.decode z=l.comp E.symm.toLinearMap from Triangle.decode_label _]
    apply LinearMap.ext
    intro x
    change l (E.symm (E x))=l x
    rw [E.symm_apply_apply]
  let good (w : Code) := f.readCode w == SevenProduct.xor r s
  change (Triangle.decode (((List.finRange 16).find? good).getD 0)).comp f.map=l
  cases h : (List.finRange 16).find? good with
  | none => exact ((List.find?_eq_none.mp h) z (List.mem_finRange z) (beq_iff_eq.mpr eq)).elim
  | some w =>
    change (Triangle.decode w).comp f.map=l
    apply encode_injective
    rw [←Frame.readCode_eq,SevenProduct.encode_add_code]
    exact beq_iff_eq.mp (List.find?_some (p:=good) h)

def shiftCode (s : Square) : Code := ⟨s.val,lt_trans s.isLt (by decide)⟩

def frame (t : Triple) (l : Terminal.Slot) : Frame := ⟨tripleAt t,(preferred l).last⟩

theorem real_frame (a b : GraphRelabel.Change) :
    frame (secondFrame a b).triple (Triangle.oldSlot b)=secondFrame a b := by
  have old : tripleAt (secondFrame a b).triple=(secondFrame a b).old := funext (tripleAt_frame _)
  simp only [frame,old]
  rfl

def normalized (c : Fin 10) (f h : Frame) (s : Square) (rev : Bool) (r : Overlap (coreScreen c).size) : Layout :=
  ⟨c,(outside r).card,pack 32 _ (fun i => (secondHat r i).val),
    pack 16 16 (fun i => (read f 0 i).val),pack 16 16 (fun i => (read h (shiftCode s) i).val),rev⟩

private theorem code_read (f : Code → Code) (i : Code) :
    SevenProduct.nibble (pack 16 16 (fun t => (f t).val)) i.val=f i := by
  apply Fin.ext
  change ((pack 16 16 _ >>> (4*i.val))%16)=(f i).val
  rw [Nat.shiftRight_eq_div_pow,Nat.pow_mul]
  exact digit_pack 16 (by decide) _ _ (fun t => (f t).isLt) i

private theorem hats_read (c : Fin 10) (f h : Frame) (s : Square) (rev : Bool)
    (r : Overlap (coreScreen c).size) (i : Fin (coreScreen c).size) :
    (normalized c f h s rev r).b i=secondHat r i := by
  have size : (coreScreen c).size≤11 := (by decide : ∀ c : Fin 10, (coreScreen c).size≤11) c
  have count : (outside r).card≤(coreScreen c).size := by simpa only [Fintype.card_fin] using Finset.card_le_univ (outside r)
  have small (t : Fin (coreScreen c).size) : (secondHat r t).val<32 := by
    have e := (secondHat r t).isLt
    change (secondHat r t).val < 7+(outside r).card at e
    omega
  apply Fin.ext
  change (((pack 32 _ _ >>> (5*i.val))%32) % (width r))=(secondHat r i).val
  rw [Nat.shiftRight_eq_div_pow,Nat.pow_mul]
  rw [show 2^5=32 by decide,digit_pack 32 (by decide) _ _ small i,Nat.mod_eq_of_lt (secondHat r i).isLt]

theorem realized {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {c : Fin 10} (A : Chart hn g T y 0) (B : Chart hn g T z c)
    (r : Overlap (coreScreen c).size) (hr : Exact r A.hats B.hats) :
    let f := firstFrame A.change
    let h := secondFrame A.change B.change
    (normalized c f h (oldShift A.change B.change f h) (B.change.reverseAll != A.change.reverseAll) r).Matches A B := by
  let f := firstFrame A.change
  let h := secondFrame A.change B.change
  let s := oldShift A.change B.change f h
  let rev := B.change.reverseAll != A.change.reverseAll
  let v := normalized c f h s rev r
  obtain ⟨e,ea,eb⟩ := exact_embedding A.hats B.hats r hr
  change v.Matches A B
  refine ⟨e,ea,fun i => (congrArg e (hats_read c f h s rev r i)).trans (eb i),rfl,?_⟩
  have ontoF := preferred_onto (Triangle.oldSlot A.change)
  have ontoH := second_onto A.change B.change
  apply reads_cover A.change B.change f h (common_embedding _ _) (fun t => first_coordinate A.change (t,0))
    ontoF ontoH v.P v.Q
  · intro a
    have got : v.P.read a=read f 0 a := code_read (read f 0) a
    rw [got]
    have z : Triangle.decode 0=0 := by
      apply LinearMap.ext
      exact (by decide : ∀ x : Four, Triangle.decode 0 x=0)
    simpa only [z] using read_spec f ontoF 0 a
  · intro b
    have got : v.Q.read b=read h (shiftCode s) b := code_read (read h (shiftCode s)) b
    rw [got,read_spec h ontoH]
    have same : shiftCode s=encode (shift A.change B.change f h) := rfl
    rw [same,encode_eq,Triangle.decode_label]

end Levine.Mixed
