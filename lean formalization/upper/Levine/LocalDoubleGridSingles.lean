import Levine.LocalDoubleGridTest

/-! With only one nonzero normal x, the pairwise payment condition
reduces to H(x) ≥ fee. One parallel comparison tests every x. The same
selection principle also allows different prices on different pairs
of low-bit labels in the two-normal case. -/
namespace Levine.LocalDoubleCut.Grid.Mixed

open SevenProduct.Packed ChartWalsh PhysicalCutMasks LocalStarPrice Fast SpaceCensus
open private shifted fits small read_shifted digit_constant from Levine.LocalDoubleSpectrumRoute
open private scan scan_sound from Levine.LocalDoubleGridTest
open private marked from Levine.SevenProductPacked
open private force force_eq end_paid from Levine.LocalDoublePruned
open private pointed from Levine.LocalDoubleFast
open private index from Levine.LocalDoubleRouting

set_option maxHeartbeats 850000

abbrev Choices := FourSubspaces.Index → List ℕ

private def testPrice (r p q : ℕ) (z : Price × ℕ) :=
  let c := 1610612736 - fee p q z.1
  if fits (r+4) z.2 && decide (0 ≤ c ∧ c ≤ 3221225472) then
    shifted (r+4) z.2 + c.toNat * ones (2^(r+4))
  else 0

variable {r : ℕ}

private theorem price_ok (p q : ℕ) (z : Price × ℕ) (x : Cells r)
    (ok : (testPrice r p q z).testBit (32*x.val+31) = true) :
    fee p q z.1 ≤ readBudget z.2 x.val := by
  let c := 1610612736 - fee p q z.1
  simp only [testPrice] at ok
  split at ok
  · rename_i h
    obtain ⟨hf,hc⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨lo,hi⟩ := of_decide_eq_true hc
    have lim : c.toNat < wordBase := by unfold c wordBase; omega
    let v := shifted (r+4) z.2
    have safe (j : ℕ) (hj : j ≤ x.val) :
        digit v j + digit (c.toNat * ones (2^(r+4))) j < wordBase := by
      let y : Cells r := ⟨j,lt_of_le_of_lt hj x.isLt⟩
      change digit v y.val + digit _ y.val < _
      rw [digit_constant lim]
      have sm := small hf y
      unfold c v wordBase
      omega
    let w := v + c.toNat * ones (2^(r+4))
    have bit : (digit w x.val).testBit 31 = true := by
      rw [Lanes.digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and]
      exact ok
    have bound : 2^31 ≤ digit w x.val := by
      by_contra! hl
      rw [Nat.testBit_lt_two_pow hl] at bit
      contradiction
    unfold w at bound
    rw [Lanes.digit_add _ _ _ safe, digit_constant lim] at bound
    rw [read_shifted hf]
    unfold c v at bound
    omega
  · simp at ok

private def marks (w : Receipt r) (p q : ℕ) : List ℕ → ℕ
  | [] => 0
  | i::tail => (w.prices[i]?.map (testPrice r p q) |>.getD 0) ||| marks w p q tail

private theorem paid_of_marks (w : Receipt r) (p q : ℕ) (g : Geometry r)
    (x : Cells r) (js : List ℕ) (ok : (marks w p q js).testBit (32*x.val+31) = true) :
    paid g w p q (x,0) = true := by
  induction js with
  | nil => simp [marks] at ok
  | cons i js ih =>
    rw [marks,Nat.testBit_or] at ok
    rcases Bool.or_eq_true_iff.mp ok with now|later
    · cases eq : w.prices[i]? with
      | none => simp [eq] at now
      | some z =>
        simp only [eq,Option.map_some,Option.getD_some] at now
        have good := price_ok p q z x now
        apply Bool.or_eq_true_iff.mpr
        left
        refine List.any_eq_true.mpr ⟨z, List.mem_of_getElem? eq, ?_⟩
        apply decide_eq_true
        have zero : GraphicMinor.Codes.xor x 0 = x := by
          apply Fin.ext
          change x.val ^^^ 0 = x.val
          rw [Nat.xor_zero]
        change 2 * fee p q z.1 + readBudget z.2 0 ≤
          readBudget z.2 x.val + readBudget z.2 0 +
            readBudget z.2 (GraphicMinor.Codes.xor x 0).val
        rw [zero]
        omega
    · exact ih later

private def miss (m : Layout r) (s : Label) (z : ℕ) :=
  let mask := SevenProduct.Packed.guard (2^r)
  mask ^^^ (mask &&& second m z s)

private def finish (w : Receipt r) (t : Routing) (a : FourSubspaces.Index)
    (s : Label) (p q i : ℕ) :=
  let v := (cell s (GraphicMinor.Codes.fromNat r i), (0 : Cells r))
  pointed w (index t a v) p q v

def test (m : Layout r) (L : ℕ) (w : Receipt r) (t : Routing) (bank : Choices)
    (a : FourSubspaces.Index) :=
  match FourSubspaces.basis a with
  | [s] =>
    let p := r+3
    let q := credit r L p
    !PhysicalMaskRanks.allowed r L p ||
      force (miss m s (marks w p q (bank a))) (scan (finish w t a s p q) r 0)
  | _ => Grid.test m L w t (bank a) a

variable {g : Geometry r} {m : Layout r}

private theorem verify (w : Receipt r) (t : Routing) (a : FourSubspaces.Index)
    (p q : ℕ) (s : Label) (js : List ℕ) (agree : Agrees g) (hm : Correct m)
    (ok : scan (finish w t a s p q) r 0 (miss m s (marks w p q js)) = true)
    (i : GraphicMinor.Codes.Code r) : paid g w p q (cell s i, 0) = true := by
  let z := marks w p q js
  have same := second_read hm z s (pair 0 i)
  rw [col_pair] at same
  have pos : (pair 0 i).val = i.val := by simp [pair]
  rw [pos] at same
  have bit := congrArg (fun x : ℕ => x.testBit 31) same
  simp only [Lanes.digit_bit,decide_eq_true (by decide : 31<32),Bool.true_and] at bit
  cases hc : z.testBit (32*(cell s i).val+31) with
  | true => exact paid_of_marks w p q g _ js hc
  | false =>
    have unpaid : (miss m s z).testBit (32*i.val+31) = true := by
      rw [miss,Nat.testBit_xor,Nat.testBit_and,marked _ _ i.isLt,bit,hc]
      rfl
    have yes := scan_sound _ _ _ _ ok i.val i.isLt unpaid
    have eq : GraphicMinor.Codes.fromNat r i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
    rw [Nat.zero_add,finish,eq] at yes
    exact end_paid w t a p q agree _ yes

theorem checked_of_test {k L : ℕ} (agree : Agrees g) (rk : Archive.rankTest r k = true)
    (fits : (2^(r+4) : ℕ)*(4096:ℤ) < SevenProduct.Packed.marker) (ok : conditions r L = true)
    (words : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (w : Receipt r) (t : Routing) (bank : Choices) (hm : Correct m)
    (valid : Fast.data L k w = true) (rows : ∀ a, test m L w t bank a = true) :
    PhysicalChartRanks.Checked (Archive.basis r k) := by
  apply checked g rk fits ok words w ((data_eq agree L k w).symm.trans valid)
  intro a
  have h := rows a
  unfold test at h
  split at h
  · rename_i s eq
    simp only [Bool.or_eq_true,force_eq] at h
    simp only [LocalDoubleCut.row,eq,List.length_cons,List.length_nil,Bool.or_eq_true]
    refine h.imp_right ?_
    intro result
    apply List.all_eq_true.mpr
    intro v member
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp member
    exact verify w t a _ _ s _ agree hm result i
  · exact Grid.row_of_test w t a (bank a) agree hm L h

end Levine.LocalDoubleCut.Grid.Mixed
