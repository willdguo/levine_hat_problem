import Levine.RankSevenBitScores
import Levine.RankSevenSpectrum
import Levine.GraphRankOnePlanes

/-! A finite certificate compares every Fourier coefficient in a
nonzero syndrome fiber to its signed upper bound at once. The zero
syndrome contributes exactly its origin, by injectivity of the
restriction on the physical annihilator. -/

namespace Levine.RankSeven.Caps

open Anchor Quotient QuotientBridge SpaceCensus Finset
open SpaceCensus.Packed
open scoped BigOperators

def bitMask (s : Fin 16) (j : Fin 4) :=
  if s.val.testBit j.val then highMask j.val else fullMask ^^^ highMask j.val

def scope (s : Fin 16) := bitMask s 0 &&& bitMask s 1 &&& bitMask s 2 &&& bitMask s 3

private theorem low_bit (x : Q) (j : Fin 4) :
    (highMask j.val).testBit (encoded x).val=decide (Ambient.digit (Ambient.low (r:=7) x) j≠0) := by
  change (highMask (Ambient.lowIndex 7 j).val).testBit (encoded x).val=_
  rw [high_bit (Ambient.lowIndex 7 j) (encoded x)]
  change (encode x).testBit (Ambient.lowIndex 7 j).val=_
  rw [encode_testBit]
  fin_cases j <;> rfl

private theorem bitMask_at (s : Fin 16) (j : Fin 4) (x : Q) :
    (bitMask s j).testBit (encoded x).val=
      (s.val.testBit j.val==decide (Ambient.digit (Ambient.low (r:=7) x) j≠0)) := by
  unfold bitMask
  split <;> simp_all [Nat.testBit_xor,at_fullMask,low_bit]

theorem scope_at (s : Fin 16) (x : Q) :
    (scope s).testBit (encoded x).val=decide (Ambient.syndrome (r:=7) x=s) := by
  simp only [scope,Nat.testBit_and,bitMask_at,Ambient.syndrome]
  exact (by decide : ∀ (a : Four) (s : Fin 16),
    ((s.val.testBit 0==decide (Ambient.digit a 0≠0)) &&
     (s.val.testBit 1==decide (Ambient.digit a 1≠0)) &&
     (s.val.testBit 2==decide (Ambient.digit a 2≠0)) &&
     (s.val.testBit 3==decide (Ambient.digit a 3≠0)))=decide (Ambient.fourCode a=s)) _ _

def constant : ℕ→ℕ→List ℕ
  | 0,_ => []
  | h+1,n => (if n%2=1 then fullMask else 0)::constant h (n/2)

theorem constant_at (h n : ℕ) (w : Code) (small : n<2^h) : value (constant h n) w=n := by
  induction h generalizing n with
  | zero => simp at small; subst n;rfl
  | succ h ih =>
    rw [pow_succ] at small
    change bitVal ((if n%2=1 then fullMask else 0).testBit w.val)+2*value (constant h (n/2)) w=_
    rw [ih _ (by omega)]
    by_cases z:n%2=1
    · simp only [z,if_true,at_fullMask,bitVal];omega
    · simp only [z,if_false,Nat.zero_testBit,bitVal];omega

private theorem read_value (l : List ℕ) (w : Code) :
    GraphPlanes.read w.val l=value l w := by
  induction l with
  | nil => rfl
  | cons a xs ih => cases e:a.testBit w.val <;> simp [GraphPlanes.read,value,bitVal,e,ih]

def compare (p : Walsh.Tables) (c : ℤ) : ℕ :=
  GraphPlanes.leMask fullMask (GradientPacked.plus p.1 (constant 18 (-c).toNat))
    (GradientPacked.plus p.2 (constant 18 c.toNat))

theorem compare_at (p : Walsh.Tables) (c : ℤ) (w : Code)
    (hi : c.toNat<2^18) (lo : (-c).toNat<2^18) :
    (compare p c).testBit w.val=true ↔ (value p.1 w:ℤ)-value p.2 w≤c := by
  rw [compare,GraphPlanes.leMask_bit _ _ (at_fullMask w),read_value,read_value,
    GradientPacked.plus_value,GradientPacked.plus_value,constant_at _ _ _ hi,constant_at _ _ _ lo]
  omega

def checkFiber (p : Walsh.Tables) (ceil : Fin 16→ℤ) (s : Fin 16) : Bool :=
  decide ((ceil s).toNat<2^18 ∧ (-(ceil s)).toNat<2^18 ∧
    (scope s &&& compare p (ceil s))=scope s)

def check (p : Walsh.Tables) (ceil : Fin 16→ℤ) : Bool :=
  decide ((value p.1 0:ℤ)-value p.2 0≤ceil 0) &&
    (List.finRange 15).all (fun j=>checkFiber p ceil j.succ)

theorem checked (p : Walsh.Tables) (ceil : Fin 16→ℤ) (ok : check p ceil=true) :
    Walsh.readAt p 0≤ceil 0 ∧ ∀ z : Q,Ambient.syndrome (r:=7) z≠0 →
      Walsh.readAt p z≤ceil (Ambient.syndrome (r:=7) z) := by
  obtain ⟨zero,rows⟩ := Bool.and_eq_true_iff.mp ok
  constructor
  · have e : encoded (0:Q)=0 := Fin.ext (by simp [encoded,encode])
    simpa only [Walsh.readAt,e] using of_decide_eq_true zero
  · intro z nz
    let s := Ambient.syndrome (r:=7) z
    have hpos : 0<s.val := by by_contra! hn;apply nz;exact Fin.ext (by change s.val=0;omega)
    let j : Fin 15 := ⟨s.val-1,by omega⟩
    have e : j.succ=s := Fin.ext (by dsimp [j];omega)
    have hh := List.all_eq_true.mp rows j (List.mem_finRange j)
    change checkFiber p ceil j.succ=true at hh
    rw [e] at hh
    obtain ⟨hi,lo,hmask⟩ := of_decide_eq_true hh
    have hb := congrArg (fun a:ℕ=>a.testBit (encoded z).val) hmask
    have present : (scope s).testBit (encoded z).val=true := by rw [scope_at];exact decide_eq_true rfl
    simp only [Nat.testBit_and,present,Bool.true_and] at hb
    exact (compare_at p _ _ hi lo).mp hb

def base (k : ℕ) (m : Fin 16) : Walsh.Tables :=
  (BitScores.planes k m,List.replicate (BitScores.planes k m).length 0)

theorem base_ok (k : ℕ) (m : Fin 16) : Walsh.valid (base k m) := by simp [Walsh.valid,base]

private theorem zero_negative (p : List ℕ) (x : Q) :
    Walsh.readAt (p,List.replicate p.length 0) x=(value p (encoded x):ℤ) := by
  have zeros (n : ℕ) : value (List.replicate n 0) (encoded x)=0 := by
    induction n with
    | zero => rfl
    | succ n ih => simp [List.replicate_succ,value,ih,bitVal]
  change (value p (encoded x):ℤ)-(value (List.replicate p.length 0) (encoded x):ℤ)=_
  rw [zeros,Nat.cast_zero,sub_zero]

theorem base_at (k : ℕ) (m : Fin 16) (x : Q) :
    Walsh.readAt (base k m) x=(value (BitScores.planes k m) (encoded x):ℤ) :=
  zero_negative _ _

theorem spectrum_certificate (k : ℕ) (m : Fin 16) (ceil : Fin 16→ℤ) (p : Walsh.Tables)
    (table : p=Walsh.transform (base k m)) (ok : check p ceil=true) :
    Spectrum.capVerified (fun x=>(value (BitScores.planes k m) (encoded x):ℤ)) ceil := by
  have read (x : Q) : Walsh.readAt p x=coefficient (fun y=>(value (BitScores.planes k m) (encoded y):ℤ)) x := by
    rw [table,Walsh.transform_correct _ (base_ok _ _)]
    exact congrArg (fun f : Q→ℤ=>coefficient f x) (funext (base_at _ _))
  simpa only [Spectrum.capVerified,←read] using checked p ceil ok

end Levine.RankSeven.Caps
