import Levine.MarkedCutTable
import Levine.RankSevenChartPrice

/-! For a marked coordinate the price adds one point on that coordinate.
An exterior that falls short of the ordinary maximum can gain at most
one point. An exterior attaining the maximum can gain that point only
on a coordinate recorded in the union of maximizers. -/
namespace Levine.MarkedCutPrice

open Anchor CutSpace FiniteGame QuotientBridge GradientMask RankSeven.BitScores
open MarkedCutTable SpaceCensus.CensusTable Finset
open private edge_weights from Levine.RankSevenBitScores
open private pop_eq_sum from Levine.QuotientCoding
open scoped BigOperators

def extra (m : Fin 16) (c : ℕ) : ℕ :=
  if m.val=0 then 0 else if c.testBit (m.val-1) then 1 else 0

def upper (m : Fin 16) (c : ℕ) := peak c + extra m (winners c)

private theorem weighted_pop (m : Fin 16) (c : ℕ) :
    (∑ v,weight m v*indicator (cutBits c v)) = (Quotient.pop15 c : ℤ)+(extra m c:ℤ) := by
  rw [←Equiv.sum_comp numbered (fun v => weight m v*indicator (cutBits c v))]
  unfold Quotient.pop15
  rw [pop_eq_sum]
  simp only [cutBits,numbered.symm_apply_apply]
  by_cases zero : m.val=0
  · have base (u : Fin 15) : weight m (numbered u)=1 := by
      simp [weight,zero]
    simp [base,extra,zero]
  · let j : Fin 15 := ⟨m.val-1,by omega⟩
    have base (u : Fin 15) : weight m (numbered u)=1 + (if j=u then (1:ℤ) else 0) := by
      have same : m.val=u.val+1 ↔ j=u := by change _ ↔ (⟨m.val-1,_⟩ : Fin 15)=u;rw [Fin.ext_iff];dsimp;omega
      by_cases e : j=u <;> simp [weight,same,e]
    simp only [base,add_mul,one_mul,sum_add_distrib,ite_mul,zero_mul,Finset.sum_ite_eq,mem_univ,ite_true]
    congr 1
    cases e : c.testBit (m.val-1) <;> simp [extra,zero,e,indicator]

private theorem cap (all : Holds verifiedTest 0 32768) (m : Fin 16) (c : ℕ) (small : c<32768) (a : Fin 16) :
    let h := c &&& Quotient.simplexMask a.val
    Quotient.pop15 h + extra m h ≤ upper m c := by
  let h := c &&& Quotient.simplexMask a.val
  have hsmall : h<32768 := Nat.and_le_left.trans_lt small
  have tc := all c (Nat.zero_le _) small
  have th := all h (Nat.zero_le _) hsmall
  simp only [verifiedTest,Bool.and_eq_true,beq_iff_eq] at tc th
  have result := List.all_eq_true.mp tc.2 a (List.mem_finRange a)
  have hp := th.1
  change (decide (population h<peak c) || (population h==peak c && (h &&& winners c)==h))=true at result
  change Quotient.pop15 h + extra m h ≤ peak c + extra m (winners c)
  simp only [Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at result
  rcases result with low | tie
  · have hlow := of_decide_eq_true low
    have smallExtra : extra m h ≤ 1 := by unfold extra;split;decide;split <;> decide
    omega
  · obtain ⟨p,e⟩ := tie
    rw [←hp,p]
    apply Nat.add_le_add_left
    have bit := congrArg (fun z : ℕ => z.testBit (m.val-1)) e
    simp only [Nat.testBit_and] at bit
    unfold extra
    split; exact le_refl _
    cases x : h.testBit (m.val-1) <;> cases y : (winners c).testBit (m.val-1) <;> simp_all

theorem unsigned_le (all : Holds verifiedTest 0 32768) (m : Fin 16) (c : ℕ) (hc : c<32768) :
    WeightedCuts.unsigned (normals m) (cutBits c) ≤ scale m * (upper m c:ℤ) := by
  apply sup'_le
  intro t _
  let a := RankSeven.Ambient.fourCode t
  have extCode : QuotientBridge.pointOfNat a.val=t := RankSeven.Ambient.point_code t
  let h := c &&& Quotient.simplexMask a.val
  have bit (v : Point) : cutBits h v=(cutBits c v && member t v) := by
    change (c &&& Quotient.simplexMask a.val).testBit (numbered.symm v).val=_
    rw [Nat.testBit_and,simplex_bit,numbered.apply_symm_apply,extCode];rfl
  simp only [edge_weights,mul_assoc,←Finset.mul_sum,←bit,weighted_pop]
  apply mul_le_mul_of_nonneg_left _ (scale_pos m).le
  exact_mod_cast cap all m c hc a

end Levine.MarkedCutPrice
