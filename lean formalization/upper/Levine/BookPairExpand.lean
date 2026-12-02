import Levine.BookPairArithmetic

/-! Extra endpoint labels extend both book scores by copying the same
core coefficients into the two possible values of each additional hat. -/
namespace Levine.BookPair.Block
open SevenProduct Finset
open Books.EdgeSearch (PrefixEdge)
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 1600000

private def factor (m : ℕ) : ℤ := 1+2^(1024*2^m)

def intCopy (m : ℕ) (z : ℤ) := z+(z <<< (1024*2^m))

private theorem intCopy_eq (m : ℕ) (z : ℤ) : intCopy m z=z*factor m := by
  rw [intCopy,Int.shiftLeft_eq,factor,mul_add,mul_one]

private theorem nextCol (m a : ℕ) (h : a<m) :
    (column (m+1) a:ℤ)=(column m a:ℤ)*factor m := by
  rw [column,if_pos h,copy,Nat.shiftLeft_eq,Nat.cast_add,Nat.cast_mul,Nat.cast_pow]
  simp only [factor,mul_add,mul_one,Nat.cast_ofNat]

private theorem nextArrow {m a b : ℕ} (h : a<m) (g : b<m) (v : ℤ) :
    arrow (m+1) a b v=arrow m a b v*factor m := by
  rw [arrow,arrow,nextCol m a h,nextCol m b g]
  ring

private theorem nextChart (m last : ℕ) (a : Fin 3) (right : Bool) (C : Chart)
    (bound : last+1≤m) : chartMatrix (m+1) last a right C=chartMatrix m last a right C*factor m := by
  simp only [chartMatrix,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro t _
  rw [nextArrow ((C.hat last 1).isLt.trans_le bound) ((C.hat last (2*(t.val+1))).isLt.trans_le bound),
    nextArrow ((C.hat last 0).isLt.trans_le bound) ((C.hat last (2*(t.val+1)+1)).isLt.trans_le bound)]
  ring

private theorem raw_succ (D : Diagram) (m : ℕ) (size : D.count≤m) :
    rawMatrix (m+1) D=intCopy m (rawMatrix m D) := by
  rw [rawMatrix,rawMatrix,intCopy_eq,nextChart _ _ _ _ _ size,nextChart _ _ _ _ _ size,add_mul]

def repeatCore (base : ℕ) (z : ℤ) : ℕ → ℤ
  | 0 => z
  | k+1 => intCopy (base+k) (repeatCore base z k)

theorem repeated_matrix (D : Diagram) (k : ℕ) :
    repeatCore D.count (rawMatrix D.count D) k=rawMatrix (D.count+k) D := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [repeatCore,ih,←Nat.add_assoc,raw_succ D (D.count+k) (by omega)]

/-- The raw matrix may be computed once on the smallest cube of the
placement. Each new endpoint then uses a single shift and addition. -/
def preparedData (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (raw : ℤ) : ℤ :=
  let m := PriceSearch.width D ts
  (offset:ℤ)*(unitCube m:ℤ)*(Packed.ones 32:ℤ)+
    (96*edgesMatrix D ts+(p:ℤ)*repeatCore D.count raw (m-D.count))

theorem prepared_eq (D : Diagram) (ts : List PrefixEdge) (p : ℕ) :
    preparedData D ts p (rawMatrix D.count D)=data D ts p := by
  simp only [preparedData,data,repeated_matrix]
  rw [Nat.add_sub_of_le (PriceSearch.core_le D ts)]

def preparedPasses (D : Diagram) (raw : ℤ) (ts : List PrefixEdge) (price : ℕ) (ceiling : ℤ) : Bool :=
  let m := PriceSearch.width D ts
  decide (2≤price ∧ price≤128 ∧ ts.length≤8 ∧ m≤16) && test m price ceiling (preparedData D ts price raw)

theorem prepared_sound (D : Diagram) (raw : ℤ) (h : raw=rawMatrix D.count D) (ts : List PrefixEdge)
    (p : ℕ) (c : ℤ) (ok : preparedPasses D raw ts p c=true) : PriceSearch.Supported D ts p c := by
  rw [h,preparedPasses,prepared_eq] at ok
  exact passes_sound _ _ _ _ ok

end Levine.BookPair.Block
