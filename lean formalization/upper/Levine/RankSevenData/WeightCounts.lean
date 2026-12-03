import Levine.RankSevenData.WeightedCoreScore

/-! Two short tables suffice for the weight of every fifteen-bit mask. The
test on the low table has 256 entries and the high table has 128. -/

namespace Levine.RankSeven.WeightedCore

open Anchor Quotient CutSpace QuotientBridge GradientMask WeightedCuts Finset
open scoped BigOperators Classical

def low (e : Fin 15→ℕ) (c : Fin 256) := ∑ j : Fin 15,
  if j.val<8 ∧ c.val.testBit j.val=true then e j else 0

def high (e : Fin 15→ℕ) (c : Fin 128) := ∑ j : Fin 15,
  if 8≤j.val ∧ c.val.testBit (j.val-8)=true then e j else 0

def byHalves (lo : Fin 256→ℕ) (hi : Fin 128→ℕ) (v : ℕ) :=
  lo (Fin.ofNat 256 v) + hi (Fin.ofNat 128 (v/256))

theorem table_correct (w : Point→ℕ) (e : Fin 15→ℕ)
    (edge : ∀ j,edgeWeight w (numbered j)=e j) (lo : Fin 256→ℕ) (hi : Fin 128→ℕ)
    (l : ∀ v,lo v=low e v) (h : ∀ v,hi v=high e v) (mask : ℕ) :
    (byHalves lo hi mask:ℤ)=count w mask := by
  rw [count,←numbered.sum_comp (fun v=>edgeWeight w v*indicator (cutBits mask v))]
  simp only [byHalves,l,h,low,high,Nat.cast_add,Nat.cast_sum,←sum_add_distrib,edge,cutBits,numbered.symm_apply_apply]
  apply sum_congr rfl
  intro j _
  change (↑(if j.val<8 ∧ (mask % 2^8).testBit j.val=true then e j else 0):ℤ)+
    ↑(if 8≤j.val ∧ ((mask/2^8)%2^7).testBit (j.val-8)=true then e j else 0)=_
  rw [Nat.testBit_mod_two_pow,Nat.testBit_mod_two_pow,Nat.testBit_div_two_pow]
  have hj:=j.isLt
  by_cases small:j.val<8
  · have large : ¬8≤j.val := by omega
    cases flag:mask.testBit j.val <;> simp [small,large,flag,indicator]
  · have large : 8≤j.val := by omega
    have first : j.val-8<7 := by omega
    have idx : j.val-8+8=j.val := by omega
    cases flag:mask.testBit j.val <;>
      simp [small,large,first,idx,flag,indicator]

end Levine.RankSeven.WeightedCore
