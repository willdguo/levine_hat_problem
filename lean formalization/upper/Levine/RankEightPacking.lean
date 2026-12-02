import Levine.RankEightScores
import Levine.GraphicMinorCodes
import Levine.RankEightIdentification
import Levine.GradientMask

/-! Coordinates for a physical cut on the marked core and its nine
outside edges. The first two or three coordinates record independent
core edges. The remaining coordinates read the exterior directly. -/

namespace Levine.RankEight.Packing

open Anchor CutSpace Quotient QuotientBridge GraphicMinor RankEightIdentification GradientMask
open scoped BigOperators Classical

set_option maxHeartbeats 4000000
set_option maxRecDepth 8192
open private encode_lt from Levine.Quotient.RankOne

def dim (s : Shape) := width s+9

def nodes (s : Shape) := width s+1

def ends : (s : Shape) → Fin 6 → Fin (nodes s) × Fin (nodes s)
  | .tetrahedron => Levine.Tetrahedron.simplex
  | .doubled => Levine.Tetrahedron.doubled

def tap : (s : Shape) → Fin (width s) → Fin 6
  | .tetrahedron => ![0,5,1]
  | .doubled => ![0,1]

def extSlot (i : Fin 9) : Point := numbered ⟨i.val+2,by omega⟩
def lowIndex (s : Shape) (i : Fin (width s)) : Fin (dim s) := ⟨i.val,by dsimp [dim];omega⟩
def extIndex (s : Shape) (i : Fin 9) : Fin (dim s) := ⟨width s+i.val,by dsimp [dim];omega⟩
def low {s : Shape} (x : Cube (dim s)) (i : Fin (width s)) := x (lowIndex s i)

def source (s : Shape) (i : Fin (dim s)) : Point := if h : i.val<width s then slot (tap s ⟨i.val,h⟩)
  else extSlot ⟨i.val-width s,by have hi := i.isLt; dsimp [dim] at hi; omega⟩

def read (s : Shape) : (Point → Bit) →ₗ[Bit] Cube (dim s) := LinearMap.pi (fun i=>LinearMap.proj (source s i))

theorem read_low (s : Shape) (c : Point→Bit) (i : Fin (width s)) :
    read s c (lowIndex s i)=c (slot (tap s i)) := by
  change c (source s (lowIndex s i))=_
  simp [source,lowIndex,i.isLt]

theorem read_ext (s : Shape) (c : Point→Bit) (i : Fin 9) :
    read s c (extIndex s i)=c (extSlot i) := by
  change c (source s (extIndex s i))=_
  simp [source,extIndex]

def pattern (s : Shape) (u : Cube (width s)) (k : Fin 6) : Bit :=
  signBits (coreCut s (encode u)) (slot k)

def color (s : Shape) (x : Cube (nodes s)) (k : Fin 6) : Bit :=
  x (ends s k).1+x (ends s k).2

private def region (p : Point) : Sum (Fin 6) (Fin 9) :=
  (![.inl 0,.inl 5,.inr 0,.inr 1,.inr 2,.inr 3,.inr 4,.inr 5,.inr 6,.inr 7,.inr 8,
    .inl 1,.inl 3,.inl 2,.inl 4] : Fin 15→Sum (Fin 6) (Fin 9)) (numbered.symm p)

private theorem atCore : ∀ k,region (slot k)=.inl k := by decide
private theorem atExt : ∀ k,region (extSlot k)=.inr k := by decide
theorem locations : ∀ p : Point,(∃ k,slot k=p) ∨ ∃ k,extSlot k=p := by decide

def write (s : Shape) (x : Cube (dim s)) (p : Point) : Bit :=
  match region p with
  | .inl k => pattern s (low x) k
  | .inr k => x (extIndex s k)

theorem write_core (s : Shape) (x : Cube (dim s)) (k : Fin 6) :
    write s x (slot k)=pattern s (low x) k := by simp only [write,atCore]
theorem write_ext (s : Shape) (x : Cube (dim s)) (k : Fin 9) :
    write s x (extSlot k)=x (extIndex s k) := by simp only [write,atExt]

theorem pattern_tap (s : Shape) : ∀ (u : Cube (width s)) i,pattern s u (tap s i)=u i := by cases s <;> decide
theorem pattern_color (s : Shape) : ∀ (x : Cube (nodes s)) k,
    pattern s (fun i=>color s x (tap s i)) k=color s x k := by cases s <;> decide
theorem colors_cover (s : Shape) : ∀ u : Cube (width s), ∃ x : Cube (nodes s), ∀ i,color s x (tap s i)=u i := by
  cases s <;> decide
theorem pattern_even (s : Shape) : ∀ u : Cube (width s),
    Levine.Tetrahedron.evenTriangles (fun k=>decide (pattern s u k≠0)) := by
  cases s <;> unfold Levine.Tetrahedron.evenTriangles <;> decide

theorem indices (s : Shape) (i : Fin (dim s)) :
    (∃ k,lowIndex s k=i) ∨ ∃ k,extIndex s k=i := by
  by_cases h:i.val<width s
  · exact Or.inl ⟨⟨i.val,h⟩,rfl⟩
  · have hi := i.isLt
    dsimp [dim] at hi
    exact Or.inr ⟨⟨i.val-width s,by omega⟩,Fin.ext (by change width s+(i.val-width s)=i.val;omega)⟩

theorem read_write (s : Shape) (x : Cube (dim s)) : read s (write s x)=x := by
  funext i
  rcases indices s i with ⟨k,rfl⟩|⟨k,rfl⟩
  · rw [read_low,write_core,pattern_tap];rfl
  · rw [read_ext,write_ext]

theorem valid_write (s : Shape) (x : Cube (dim s)) : coordinates (write s x)∈SpaceCensus.decode (SpaceCensus.Archive.basis 8 0) := by
  rw [preimage_iff]
  simpa only [bits,write_core] using pattern_even s (low x)

def Colorable (s : Shape) (c : Point→Bit) : Prop := ∃ x : Cube (nodes s), ∀ k,c (slot k)=color s x k

theorem write_read (s : Shape) (c : Point→Bit) (h : Colorable s c) : write s (read s c)=c := by
  obtain ⟨x,hx⟩ := h
  have eq : low (read s c)=fun i=>color s x (tap s i) := funext fun i=>(read_low _ _ i).trans (hx _)
  funext p
  rcases locations p with ⟨k,rfl⟩|⟨k,rfl⟩
  · rw [write_core,eq,pattern_color,hx]
  · rw [write_ext,read_ext]

private theorem low_mod (s : Shape) (x : Cube (dim s)) : encode (low x)=encode x % 2^width s := by
  apply Nat.eq_of_testBit_eq
  intro k
  by_cases h:k<width s
  · let i : Fin (width s) := ⟨k,h⟩
    simpa only [Nat.testBit_mod_two_pow,decide_eq_true h,Bool.true_and] using
      (encode_testBit (low x) i).trans (encode_testBit x (lowIndex s i)).symm
  · have le : 2^(width s)≤2^k := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow ((encode_lt (low x)).trans_le le),Nat.testBit_mod_two_pow,decide_eq_false h,Bool.false_and]

theorem cut_low (s : Shape) (x : Cube (dim s)) : coreCut s (encode x)=coreCut s (encode (low x)) := by
  rw [low_mod]
  cases s
  · change simplexMask (encode x%8) &&& coreMask = simplexMask ((encode x%8)%8) &&& coreMask
    rw [Nat.mod_mod]
  · simp only [coreCut,width,Nat.testBit_mod_two_pow,show decide (0<2)=true by decide,
      show decide (1<2)=true by decide,Bool.true_and]

private theorem outer_clear (u : Fin 512) (k : Fin 6) :
    (u.val <<< 2).testBit (numbered.symm (slot k)).val=false := by
  let j := (numbered.symm (slot k)).val
  change (u.val <<< 2).testBit j=false
  rw [Nat.testBit_shiftLeft]
  by_cases h : 2≤j
  · have outside : ∀ k : Fin 6, 2≤(numbered.symm (slot k)).val → 9≤(numbered.symm (slot k)).val-2 := by decide
    have pow : 2^9≤2^(j-2) := Nat.pow_le_pow_right (by decide) (outside k h)
    rw [Nat.testBit_lt_two_pow (u.isLt.trans_le pow),Bool.and_false]
  · simp [h]
private theorem core_clear (s : Shape) : ∀ (u : Cube (width s)) (k : Fin 9),
    (coreCut s (encode u)).testBit (numbered.symm (extSlot k)).val=false := by cases s <;> decide

theorem numeric (s : Shape) (x : Cube (dim s)) : signBits (RankEight.physicalWord s (encode x))=write s x := by
  have bound : encode x >>> width s <512 := by
    rw [Nat.shiftRight_eq_div_pow,Nat.div_lt_iff_lt_mul (by positivity)]
    have h := encode_lt x
    dsimp [dim] at h
    simpa only [pow_add,mul_comm (2^width s),show (2:ℕ)^9=512 by decide] using h
  funext p
  rcases locations p with ⟨k,rfl⟩|⟨k,rfl⟩
  · rw [write_core]
    simp only [signBits,cutBits,RankEight.physicalWord,Nat.testBit_or,outer_clear ⟨_,bound⟩ k,Bool.or_false,pattern,cut_low]
  · rw [write_ext]
    have mask : (coreCut s (encode x)).testBit (numbered.symm (extSlot k)).val=false := by rw [cut_low,core_clear]
    simp only [signBits,cutBits,RankEight.physicalWord,Nat.testBit_or,mask,Bool.false_or]
    have pos : (numbered.symm (extSlot k)).val=k.val+2 := by simp [extSlot]
    rw [pos]
    simp only [Nat.testBit_shiftLeft,decide_eq_true (by omega : 2≤k.val+2),Bool.true_and,Nat.add_sub_cancel,Nat.testBit_shiftRight]
    have b := encode_testBit x (extIndex s k)
    change (encode x).testBit (width s+k.val)=_ at b
    rw [b]
    rcases bit_cases (x (extIndex s k)) with h|h <;> simp [h]

end Levine.RankEight.Packing
