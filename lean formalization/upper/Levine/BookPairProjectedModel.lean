import Levine.BookPairRectCube
import Levine.BookPairProjectedStates
import Levine.BookPairPacked

/-! Upper bounds on the two genuine core scores yield a single
pointwise upper bound throughout each sign class. -/
namespace Levine.BookPair.Projected
open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 2400000

theorem fill16_eq (v : ℕ) : fill16 v=v*Packed.ones 16 := by
  have mult (n x : ℕ) : fill n x=x*(1+2^(32*n)) := by rw [fill,Nat.shiftLeft_eq,mul_add,mul_one]
  simp only [fill16,mult,mul_assoc]
  congr 1

theorem flat_eq (m : ℕ) : flat m=Packed.ones ((2^m)*16) := by
  rw [flat,fill16_eq,Rectangular.sparseUnit_eq,Rectangular.ones_eq]

private def arrow (m a b : ℕ) (v : ℤ) := column 16 v m a-column 16 v m b

def chart (D : Diagram) (C : Chart) (b right : Bool) : ℤ :=
  ∑ t : Fin 7,C.weight t*(
    arrow D.count (C.hat D.last 1).val (C.hat D.last (2*(t.val+1))).val
      (characterColumn D.axis b right t false)+
    arrow D.count (C.hat D.last 0).val (C.hat D.last (2*(t.val+1)+1)).val
      (characterColumn D.axis b right t true))

theorem matrix_chart (D : Diagram) (C : Chart) (b right : Bool) :
    Rectangular.matrix (fun w c => C.score (binaryWord D.count w) (Block.label D.axis right (state D.axis b c)))=
      chart D C b right := by
  simp only [Chart.score,chart,Rectangular.intSum,Rectangular.mul,Rectangular.add,Rectangular.matrix_arrow,
    packed_character,arrow]

def rawPlane (D : Diagram) (b : Bool) := chart D D.left b false+chart D D.right b true

theorem matrix_raw (D : Diagram) (b : Bool) :
    Rectangular.matrix (fun w c => D.raw (binaryWord D.count w) (state D.axis b c))=rawPlane D b := by
  change Rectangular.matrix (fun w c => D.left.score _ (Block.label D.axis false (state D.axis b c))+
    D.right.score _ (Block.label D.axis true (state D.axis b c)))=_
  rw [Rectangular.add,matrix_chart,matrix_chart]
  rfl

def classCap (n x : ℕ) (w : Fin (2^n)) (c : Fin 16) : ℤ := (Rectangular.entry x w c:ℤ)-2048

theorem constant (n : ℕ) (v : ℤ) :
    Rectangular.matrix (fun (_ : Fin (2^n)) (_ : Fin 16) => v)=v*(flat n:ℤ) := by
  rw [←Rectangular.flat,Packed.constant,flat_eq]

private theorem matrix_sub {n k : ℕ} (f g : Fin n → Fin k → ℤ) :
    Rectangular.matrix (fun w c => f w c-g w c)=Rectangular.matrix f-Rectangular.matrix g := by
  simp only [Rectangular.matrix,Packed.vector_sub,sub_mul,Finset.sum_sub_distrib]

structure Bounded (D : Diagram) (x : ℕ) : Prop where
  low : ∀ (w : Fin (2^D.count)) (c : Fin 16),|classCap D.count x w c|≤2048
  matrix_eq : Rectangular.matrix (classCap D.count x)=baseline D.count x
  dominates : ∀ (w : Fin (2^D.count)) (c : Fin 16) (b : Bool),
    D.raw (binaryWord D.count w) (state D.axis b c) ≤ classCap D.count x w c

theorem bounded_of_checked (D : Diagram) (x : ℕ) (left right : ℤ)
    (a : left=rawPlane D false) (b : right=rawPlane D true)
    (ok : checked D.count x left right=true) : Bounded D x := by
  obtain ⟨ab,pos⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨mask,neg⟩ := Bool.and_eq_true_iff.mp ab
  have masked := beq_iff_eq.mp mask
  change x &&& (4095*flat D.count)=x at masked
  rw [flat_eq] at masked
  change Rectangular.trunc ((2^D.count)*16) 4095 x=x at masked
  have limit := Rectangular.trunc_lt ((2^D.count)*16) 4095 x (by decide)
  rw [masked] at limit
  have low (w : Fin (2^D.count)) (c : Fin 16) : |classCap D.count x w c|≤2048 := by
    have h := Rectangular.trunc_digit (n:=(2^D.count)*16) (l:=4095) (by decide) x (finProdFinEquiv (w,c))
    rw [masked] at h
    change Packed.digit x (c.val+16*w.val)≤4095 at h
    change |(Packed.digit x (c.val+16*w.val):ℤ)-2048|≤2048
    apply abs_le.mpr
    omega
  have matrix : Rectangular.matrix (classCap D.count x)=baseline D.count x := by
    unfold classCap baseline
    rw [matrix_sub,Rectangular.recover _ limit,constant]
  refine ⟨low,matrix,?_⟩
  intro w c d
  apply Rectangular.dominates (classCap D.count x)
    (fun w c => D.raw (binaryWord D.count w) (state D.axis d c)) _ _ w c
  · intro v t
    have h := abs_le.mp (low v t)
    have rr : |D.raw (binaryWord D.count v) (state D.axis d t)|≤1764 :=
      (abs_add_le _ _).trans (add_le_add (D.left.score_abs _ _) (D.right.score_abs _ _))
    have s := abs_le.mp rr
    dsimp only
    change -(2147483648:ℤ)<_ ∧ _<2147483648
    omega
  · rw [matrix,matrix_raw,Packed.accepted,Rectangular.guard_eq,←flat_eq]
    cases d
    · simpa only [←a,dominates,hi,Packed.marker] using neg
    · simpa only [←b,dominates,hi,Packed.marker] using pos

end Levine.BookPair.Projected
