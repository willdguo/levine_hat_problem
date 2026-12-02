import Levine.BookPairColumns
import Levine.BookPairCharacters
import Levine.BookPairGroup

/-! The packed value is the linear expansion of the two actual book scores
and of the additional directed edges at their stated prices. -/
namespace Levine.BookPair.Block
open Anchor CutSpace FiniteGame SevenProduct Finset
open Books.EdgeSearch (PrefixEdge)
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 1800000

theorem matrix_add {n : ℕ} (f g : Fin n → Row → ℤ) :
    matrix (fun w i => f w i+g w i)=matrix f+matrix g := by
  simp only [matrix,Packed.vector_add,add_mul,Finset.sum_add_distrib]

theorem matrix_mul {n : ℕ} (c : ℤ) (f : Fin n → Row → ℤ) :
    matrix (fun w i => c*f w i)=c*matrix f := by
  simp only [matrix,Packed.vector_mul,mul_assoc,Finset.mul_sum]

theorem matrix_sum {n : ℕ} {I : Type*} [Fintype I] (f : I → Fin n → Row → ℤ) :
    matrix (fun w i => ∑ t,f t w i)=∑ t,matrix (f t) := by
  simp only [matrix,Packed.vector_sum,Finset.sum_mul]
  exact Finset.sum_comm

theorem matrix_list {n : ℕ} {I : Type*} (ts : List I) (f : I → Fin n → Row → ℤ) :
    matrix (fun w i => (ts.map (fun t => f t w i)).sum)=(ts.map (fun t => matrix (f t))).sum := by
  induction ts with
  | nil => simp [matrix,Packed.vector_zero]
  | cons t ts ih => simp only [List.map_cons,List.sum_cons,matrix_add,ih]

private theorem column_cast (m : ℕ) (a : Fin m) :
    (∑ w : Fin (2^m),indicator (binaryWord m w a)*(radix:ℤ)^w.val)=(column m a.val:ℤ) := by
  have h (w : Fin (2^m)) : indicator (binaryWord m w a)=(bit w.val a.val:ℤ) := by
    simp only [indicator,binaryWord,bit]
    split <;> rfl
  simp only [h,column_eq,sparse,lanes,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow]

def arrow (m a b : ℕ) (v : ℤ) : ℤ := ((column m a:ℤ)-(column m b:ℤ))*v

theorem matrix_arrow {m : ℕ} (a b : Fin m) (s : Row → ℤ) :
    matrix (fun w i => (indicator (binaryWord m w a)-indicator (binaryWord m w b))*s i)=
      arrow m a.val b.val (Packed.vector s) := by
  unfold matrix arrow
  rw [←column_cast m a,←column_cast m b,←Finset.sum_sub_distrib,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro w _
  rw [Packed.vector_mul]
  ring

def chartMatrix (m last : ℕ) (a : Fin 3) (right : Bool) (C : Chart) : ℤ :=
  ∑ t : Fin 7,C.weight t*(
    arrow m (C.hat last 1).val (C.hat last (2*(t.val+1))).val (stateChar a right t false)+
    arrow m (C.hat last 0).val (C.hat last (2*(t.val+1)+1)).val (stateChar a right t true))

theorem matrix_chart (D : Diagram) (ts : List PrefixEdge) (right : Bool) (C : Chart) :
    matrix (fun w i => C.score (SevenProduct.restrict (PriceSearch.core D ts) (binaryWord (PriceSearch.width D ts) w))
      (label D.axis right i))=chartMatrix (PriceSearch.width D ts) D.last D.axis right C := by
  simp only [Chart.score,chartMatrix,SevenProduct.restrict,matrix_sum,matrix_mul,matrix_add,matrix_arrow,stateChar_eq]
  rfl

def rawMatrix (m : ℕ) (D : Diagram) : ℤ :=
  chartMatrix m D.last D.axis false D.left + chartMatrix m D.last D.axis true D.right

theorem matrix_raw (D : Diagram) (ts : List PrefixEdge) :
    matrix (fun w i => D.raw (SevenProduct.restrict (PriceSearch.core D ts) (binaryWord (PriceSearch.width D ts) w)) i)=
      rawMatrix (PriceSearch.width D ts) D := by
  change matrix (fun w i => D.left.score _ (label D.axis false i)+D.right.score _ (label D.axis true i))=_
  rw [matrix_add,matrix_chart,matrix_chart]
  rfl

def edgesMatrix (D : Diagram) (ts : List PrefixEdge) : ℤ :=
  (ts.map (fun t =>
    arrow (PriceSearch.width D ts) (PriceSearch.position D ts t.head).val
      (PriceSearch.position D ts t.tail).val (stateSign D.axis t.slot))).sum

def offset : ℕ := 262144

def data (D : Diagram) (ts : List PrefixEdge) (p : ℕ) : ℤ :=
  let m := PriceSearch.width D ts
  (offset:ℤ)*(unitCube m:ℤ)*(Packed.ones 32:ℤ)+
  (96*edgesMatrix D ts+(p:ℤ)*rawMatrix m D)

private theorem matrix_offset (m : ℕ) :
    matrix (fun (_ : Fin (2^m)) (_ : Row) => (offset:ℤ))=
      (offset:ℤ)*(unitCube m:ℤ)*(Packed.ones 32:ℤ) := by
  rw [broadcast (fun _ => offset),unitCube_eq]
  congr 1
  simp only [sparse,units,lanes,one_mul,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow,Finset.mul_sum]

theorem matrix_data (D : Diagram) (ts : List PrefixEdge) (p : ℕ) :
    matrix (fun w i => (offset:ℤ)+PriceSearch.localScore D ts p (binaryWord (PriceSearch.width D ts) w) i)=
      data D ts p := by
  unfold data PriceSearch.localScore
  rw [matrix_add,matrix_offset,matrix_add,matrix_mul,matrix_mul,matrix_raw,matrix_list]
  simp only [matrix_arrow,stateSign_eq,edgesMatrix]

private theorem list_abs {I : Type*} (ts : List I) (f : I → ℤ) (h : ∀ t,|f t|≤1) :
    |(ts.map f).sum|≤(ts.length:ℤ) := by
  induction ts with
  | nil => simp
  | cons t ts ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_add,Nat.cast_one]
    exact (abs_add_le _ _).trans (by linarith [h t])

theorem score_small (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (hp : p≤128) (ht : ts.length≤8)
    (w : Word (PriceSearch.width D ts)) (i : State) :
    |(offset:ℤ)+PriceSearch.localScore D ts p w i|≤100000000 := by
  have b := list_abs ts (fun t =>
    (indicator (w (PriceSearch.position D ts t.head))-indicator (w (PriceSearch.position D ts t.tail)))*
      sign D.axis t.slot i) (fun t => by
        rw [abs_mul,sign_abs,mul_one]
        exact (by decide : ∀ x y : Bool,|indicator x-indicator y|≤1) _ _)
  have d : |D.raw (SevenProduct.restrict (PriceSearch.core D ts) w) i|≤1764 :=
    (abs_add_le _ _).trans (add_le_add (D.left.score_abs _ _) (D.right.score_abs _ _))
  have len : (ts.length:ℤ)≤8 := by exact_mod_cast ht
  have pr : (p:ℤ)≤128 := by exact_mod_cast hp
  have mag := mul_le_mul_of_nonneg_left d (Int.natCast_nonneg p)
  unfold PriceSearch.localScore
  apply (abs_add_le _ _).trans
  apply (add_le_add_left (abs_add_le _ _) _).trans
  rw [abs_mul,abs_mul,abs_of_nonneg (Int.natCast_nonneg p)]
  norm_num [offset]
  linarith

end Levine.BookPair.Block
