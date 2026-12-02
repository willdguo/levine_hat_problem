import Levine.BookOldVertices
import Levine.BookOrbitChecks
import Levine.BookPairCatalogue

/-! The two local charts can share additional hats. A receipt names
the vertices of a catalogue representative in that joint seating and
records the rotations of its two books. The conclusion gives one
physical embedding for the entire representative. -/

namespace Levine.BookPair

open Anchor CutSpace GraphRelabel
open scoped Classical

namespace Seatings

def newList {p q} (r : Matching p q) := (List.finRange q).filter (fun j => (r j).isNone)

private theorem sorted_new {p q} (r : Matching p q) : (fresh r).sort (·≤·)=newList r := by
  apply List.eq_of_perm_of_sorted (r:=fun i j : Fin q => i≤j)
  · apply List.perm_of_nodup_nodup_toFinset_eq ((fresh r).sort_nodup _) ((List.nodup_finRange q).filter _)
    ext i
    cases h : r i <;> simp [fresh,newList,h]
  · exact (fresh r).sort_sorted _
  · exact (List.pairwise_le_finRange q).sublist (List.filter_sublist ..)

def rightNumber {p q} (r : Matching p q) (i : Fin q) : ℕ :=
  match r i with
  | some j => j.val
  | none => p+(newList r).idxOf i

theorem right_number {p q} (r : Matching p q) (i : Fin q) : rightNumber r i=(rightHat r i).val := by
  cases h : r i with
  | some j => simp [rightNumber,rightHat,leftHat,h]
  | none => simp [rightNumber,rightHat,h,Fin.natAdd,Finset.orderIsoOfFin_symm_apply,sorted_new]

theorem new_count {p q} (r : Matching p q) : (newList r).length=(fresh r).card := by
  rw [←sorted_new,Finset.length_sort]

end Seatings

structure MoveFrame where
  axis : Fin 3
  left : RotationCode
  right : RotationCode
  deriving DecidableEq, Repr

def MoveFrame.Valid (F : MoveFrame) : Prop :=
  F.left.Valid ∧ F.right.Valid ∧ RotationCode.frameTest F.axis F.axis F.left F.right=true

instance (F : MoveFrame) : Decidable F.Valid := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

structure SeatedReceipt where
  diagram : Fin 8371
  frame : Fin 288
  hats : ℕ
  deriving DecidableEq, Repr

def SeatedReceipt.name (S : SeatedReceipt) (i : ℕ) : ℕ := (S.hats >>> (5*i))%32

def chartOn (A C : Chart) (s p : ℕ) (name : Fin (s+1) → ℕ) (loc : Fin (p+1) → ℕ) (r : RotationCode) : Bool :=
  (List.finRange 7).all fun t =>
    (A.weight t == C.weight (r.pair t)) && [false,true].all fun b =>
      ((A.testEdge s t b).map name name == (C.testEdge p (r.pair t) b).map loc loc)

def SeatedReceipt.test (S : SeatedReceipt) (F : MoveFrame) (axis : Fin 3) (C E : Chart) (p q : ℕ)
    (r : Seatings.Matching (p+1) (q+1)) : Bool :=
  let D := catalogue S.diagram
  let n := p+1+(Seatings.newList r).length
  (D.axis==axis) && (F.axis==axis) && decide (∀ j : Fin D.count,S.name j.val<n) &&
    decide (Function.Injective (fun j : Fin D.count => S.name j.val)) &&
    chartOn D.left C D.last p (S.name ∘ Fin.val) Fin.val F.left &&
    chartOn D.right E D.last q (S.name ∘ Fin.val) (Seatings.rightNumber r) F.right

private noncomputable def chartOfSeating {m n k c L a C A p s} {f : Fin (p+1) ↪ Fin m}
    (P : ChartMatch k c L a C p f) (U : RotationCode) (hu : U.Valid)
    (g : Fin n ↪ Fin m) (h : Fin (s+1) ↪ Fin n) (loc : Fin (p+1) → Fin n)
    (agreement : ∀ j,g (loc j)=f j)
    (test : chartOn A C s p (Fin.val ∘ h) (Fin.val ∘ loc) U=true) :
    ChartMatch k c (L.trans (Books.rotatePairs (U.equiv hu)).symm) a A s (h.trans g) := by
  let V := U.equiv hu
  let π := rotateIndex V
  have rows (t : Fin 7) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp test t (List.mem_finRange t))
  have atPair (t : Fin 7) : U.pair t=π t := U.pair_eq hu t
  refine ⟨π.trans P.pairs,fun t => (P.weights _).trans ?_,fun t b => ?_,fun t b => ?_⟩
  · rw [←atPair]
    exact (beq_iff_eq.mp (rows t).1).symm
  · change (Books.rotatePairs V).symm (L (c.basis (QuotientBridge.pointOfNat (dir (P.pairs (π t)) b).val)))=_
    rw [P.points,←rotate_dir,LinearEquiv.symm_apply_apply]
  · change (physicalEdge k (P.pairs (π t)) b).map a a=_
    rw [P.edges,←atPair]
    have eq := beq_iff_eq.mp (List.all_eq_true.mp (rows t).2 b (by cases b <;> simp))
    have left := Fin.ext (congrArg Prod.fst eq)
    have right := Fin.ext (congrArg Prod.snd eq)
    exact Prod.ext ((agreement _).symm.trans (congrArg g left.symm))
      ((agreement _).symm.trans (congrArg g right.symm))

theorem SeatedReceipt.realizes {m k l} (S : SeatedReceipt) (F : MoveFrame) (vf : F.Valid)
    (c d : Change) (a : Sites k ↪ Fin m) (b : Sites l ↪ Fin m)
    (al : CorePrices.aligned (Books.core k) (Books.core l) c d a b) {C E : Chart} {p q : ℕ}
    (e : Fin (p+1) ↪ Fin m) (f : Fin (q+1) ↪ Fin m) (L R : Four ≃ₗ[Bit] Four) (axis : Fin 3)
    (level : ∀ w,Triangle.decode (normal axis) (L w)=w.2) (old : ∀ u : Three,L (u,0)=R (u,0))
    (P : ChartMatch k c L a C p e) (Q : ChartMatch l d R b E q f)
    (r : Seatings.Matching (p+1) (q+1)) (g : Fin (p+1+(Seatings.fresh r).card) ↪ Fin m)
    (left : ∀ i,g (Seatings.leftHat r i)=e i) (right : ∀ j,g (Seatings.rightHat r j)=f j)
    (checked : S.test F axis C E p q r=true) :
    let x := CorePrices.corePrice (Books.core k)
    let y := CorePrices.corePrice (Books.core l)
    Nonempty (Realizes (catalogue S.diagram) (y.m.normalWeight*x.m.normalWeight)
      (fun w i => (y.m.normalWeight:ℤ)*x.readScore (SevenProduct.Gauge.ofChange c) a w i)
      (fun w i => (x.m.normalWeight:ℤ)*y.readScore (SevenProduct.Gauge.ofChange d) b w i)) := by
  simp only [test,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,Seatings.new_count] at checked
  obtain ⟨⟨⟨⟨⟨da,fa⟩,bounds⟩,injective⟩,ht⟩,kt⟩ := checked
  let D := catalogue S.diagram
  let h : Fin D.count ↪ Fin (p+1+(Seatings.fresh r).card) :=
    ⟨fun j => ⟨S.name j.val,bounds j⟩,fun _ _ eq => injective (congrArg Fin.val eq)⟩
  let U := F.left.equiv vf.1
  let V := F.right.equiv vf.2.1
  let L' := L.trans (Books.rotatePairs U).symm
  let R' := R.trans (Books.rotatePairs V).symm
  have frame := RotationCode.frame_of_test vf.1 vf.2.1 vf.2.2
  have lv (w : Four) : Triangle.decode (normal D.axis) (L' w)=w.2 := by
    change Triangle.decode (normal (catalogue S.diagram).axis) ((Books.rotatePairs U).symm (L w))=w.2
    rw [da,←fa,frame.1,fa,level]
  have both (u : Three) : L' (u,0)=R' (u,0) := by
    change (Books.rotatePairs U).symm (L (u,0))=(Books.rotatePairs V).symm (R (u,0))
    rw [←old u]
    exact frame.2 _ (by rw [fa,level])
  have leftChart := chartOfSeating P F.left vf.1 g h (Seatings.leftHat r) left ht
  have rightTest : chartOn D.right E D.last q (Fin.val ∘ h) (Fin.val ∘ Seatings.rightHat r) F.right=true := by
    have same : (Fin.val ∘ Seatings.rightHat r)=Seatings.rightNumber r :=
      funext (fun j => (Seatings.right_number r j).symm)
    rw [same]
    exact kt
  have rightChart := chartOfSeating Q F.right vf.2.1 g h (Seatings.rightHat r) right rightTest
  have signs := common_book_signs k l c d a b al (normal D.axis) L' R' lv both
  exact ⟨realizesOfMatches D _ _ c d a b (h.trans g) L' R' lv both leftChart rightChart signs.1 signs.2⟩

end Levine.BookPair
