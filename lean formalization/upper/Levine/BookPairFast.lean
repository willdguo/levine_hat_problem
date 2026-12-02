import Levine.BookPairExpand

/-! Repeated copies of a signed character make its endpoint column.
The calculation uses shifts throughout, including the broadcast of a
proposed upper bound into the thirty-two frequency lanes. -/
namespace Levine.BookPair.Block
open SevenProduct
open Books.EdgeSearch (PrefixEdge)
set_option maxRecDepth 8192
set_option exponentiation.threshold 2048
set_option maxHeartbeats 1400000

def spread (z : ℤ) : ℕ → ℤ
  | 0 => z
  | k+1 => intCopy k (spread z k)

def signedColumn (z : ℤ) : ℕ → ℕ → ℤ
  | 0,_ => 0
  | k+1,j => if j<k then intCopy k (signedColumn z k j) else
    if j=k then (spread z k) <<< (1024*2^k) else 0

private theorem intCopy_mul (k : ℕ) (z : ℤ) (x : ℕ) : intCopy k (z*x)=z*(copy k x:ℕ) := by
  rw [intCopy,copy,Nat.cast_add,Int.shiftLeft_eq,Nat.shiftLeft_eq,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
  ring

theorem spread_eq (z : ℤ) (m : ℕ) : spread z m=z*(unitCube m:ℤ) := by
  induction m with
  | zero => simp [spread,unitCube]
  | succ k ih => rw [spread,ih,intCopy_mul,unitCube]

theorem signedColumn_eq (z : ℤ) (m j : ℕ) : signedColumn z m j=z*(column m j:ℤ) := by
  induction m with
  | zero => simp [signedColumn,column]
  | succ k ih =>
    rw [signedColumn,column]
    by_cases h : j<k
    · rw [if_pos h,if_pos h,ih,intCopy_mul]
    · rw [if_neg h,if_neg h]
      by_cases eq : j=k
      · rw [if_pos eq,if_pos eq,spread_eq,Int.shiftLeft_eq,Nat.shiftLeft_eq,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
        ring
      · simp only [if_neg eq,Nat.cast_zero,mul_zero]

def columnEdges (D : Diagram) (ts : List PrefixEdge) : ℤ :=
  let m := PriceSearch.width D ts
  (ts.map (fun t =>
    let v := stateSign D.axis t.slot
    signedColumn v m (PriceSearch.position D ts t.head).val-
    signedColumn v m (PriceSearch.position D ts t.tail).val)).sum

theorem columnEdges_eq (D : Diagram) (ts : List PrefixEdge) : columnEdges D ts=edgesMatrix D ts := by
  dsimp only [columnEdges,edgesMatrix]
  apply congrArg List.sum
  apply List.map_congr_left
  intro t _
  simp only [signedColumn_eq,arrow]
  ring

def fill (n v : ℕ) := v+(v <<< (32*n))

def fill32 (v : ℕ) := fill 16 (fill 8 (fill 4 (fill 2 (fill 1 v))))

theorem fill32_eq (v : ℕ) : fill32 v=v*Packed.ones 32 := by
  have mult (n x : ℕ) : fill n x=x*(1+2^(32*n)) := by
    rw [fill,Nat.shiftLeft_eq,mul_add,mul_one]
  simp only [fill32,mult,mul_assoc]
  congr 1

def fastData (D : Diagram) (raw : ℤ) (ts : List PrefixEdge) (p : ℕ) : ℤ :=
  let m := PriceSearch.width D ts
  (offset:ℤ)*(fill32 (unitCube m):ℕ)+
    (96*columnEdges D ts+(p:ℤ)*repeatCore D.count raw (m-D.count))

theorem fastData_eq (D : Diagram) (ts : List PrefixEdge) (p : ℕ) :
    fastData D (rawMatrix D.count D) ts p=data D ts p := by
  rw [←prepared_eq,preparedData,fastData,fill32_eq,columnEdges_eq,Nat.cast_mul,mul_assoc]

def fastTest (m p : ℕ) (ceiling raw : ℤ) : Bool :=
  let count : ℕ := 2^m
  let u := unitCube m
  let high := Packed.marker*fill32 u
  let x := candidate high raw.toNat
  let peak := x &&& (limit*u)
  let d := (fill32 peak:ℤ)-raw
  decide (0≤d) && ((d.toNat &&& high)==0) &&
    decide (PriceSearch.unit*(5*((foldResult m peak:ℤ)-(offset:ℤ)*count)-1344*(p:ℤ)*count)≤ceiling*count)

theorem fastTest_eq (m p : ℕ) (c r : ℤ) : fastTest m p c r=test m p c r := by
  simp only [fastTest,test,fill32_eq,Nat.cast_mul]

def fastPasses (D : Diagram) (core : ℤ) (ts : List PrefixEdge) (p : ℕ) (c : ℤ) : Bool :=
  let m := PriceSearch.width D ts
  decide (2≤p ∧ p≤128 ∧ ts.length≤8 ∧ m≤16) && fastTest m p c (fastData D core ts p)

theorem fastPasses_eq (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (c : ℤ) :
    fastPasses D (rawMatrix D.count D) ts p c=passes D ts p c := by
  simp only [fastPasses,passes,fastData_eq,fastTest_eq]

end Levine.BookPair.Block
