import Levine.RankFourLocalTest
import Levine.LocalStarPrice
import Levine.RankFourMarked
import Levine.MarkedCutTests

/-! A quotient of mass at least 54 leaves just the full cut space and
the hyperplanes. Each physical space receives its own price. -/
namespace Levine.RankFourLocal
open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalChartRanks PhysicalCutMasks
open RankSeven LocalStarPrice SingleCutMasks
open private lookupCost lookup_eq from Levine.RankFiveMass
open private low_dimension from Levine.RankFourMarked
open private combine from Levine.WeightedStarCriteria
open scoped BigOperators

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem half_bit : ∀ s : Normal, s ≠ 0 → ∀ u : GraphicMinor.Codes.Code 4,
    needed.testBit (32*(normalIndex (r:=4) s u).val+31) = true := by decide +kernel

private theorem card_table : ∀ b : Cells 4,
    Fintype.card (Members 4 (SingleCutMatrix4.pattern b)) = (if b = 0 then 256 else 128) := by
  decide +kernel

private theorem zero_bit : ∀ b : Cells 4, (SingleCutMatrix4.pattern b).testBit 0 = true := by decide +kernel

private theorem find_price {k j : ℕ} (zs : List Price) (h : (halves k zs).testBit j = true) :
    ∃ z∈zs, (table k 7 16 z).testBit j = true := by
  induction zs with
  | nil => simp [halves] at h
  | cons z zs ih =>
    simp only [halves, List.map_cons, List.foldr_cons, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with h|h
    · exact ⟨z,List.mem_cons_self,h⟩
    · obtain ⟨y,hy,ok⟩ := ih h
      exact ⟨y,List.mem_cons_of_mem _ hy,ok⟩

theorem checked {k : ℕ} (rk : Archive.rankTest 4 k=true) (w : Certificate) (ok : test k w = true) :
    Checked (Archive.basis 4 k) := by
  intro n i j nonloop odd image f high
  exfalso
  simp only [test, Bool.and_eq_true, decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨massTest,fullValid⟩,fullPass⟩,halfValid⟩,paid⟩ := ok
  rw [lookup_eq, ← Packed.cost_value] at massTest
  have massFloor : (54:ℤ) ≤ mass (decode (Archive.basis 4 k)) := by
    rw [PhysicalLeaderMass.packed_mass rk]
    exact_mod_cast massTest
  have rank := Archive.dim_of_rank rk
  obtain ⟨b, validB, rep⟩ := SingleCutMasks.high i j nonloop odd SingleCutMatrix4.normal
    SingleCutMatrix4.columns SingleCutMatrix4.zero image rank 54 massFloor low_dimension f high
  let p : ℕ := if b=0 then 8 else 7
  let q : ℕ := if b=0 then 32 else 16
  have dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = p := by
    apply Nat.pow_right_injective (a:=2) (by decide)
    have card : Fintype.card (LinearMap.range (cutMap i j)) =
        Fintype.card Bit ^ Module.finrank Bit (LinearMap.range (cutMap i j)) :=
      Module.card_eq_pow_finrank
    rw [show Fintype.card Bit = 2 by decide] at card
    change 2 ^ Module.finrank Bit (LinearMap.range (cutMap i j)) = 2 ^ p
    rw [← card]
    rw [← Fintype.card_congr (cuts rep image rank)]
    change Fintype.card (Members 4 (SingleCutMatrix4.pattern b)) = 2 ^ p
    rw [card_table]
    by_cases h:b=0 <;> simp [p,h]
  have choose : ∃ z, valid p q z = true ∧ (table k p q z).testBit (32*b.val+31) = true := by
    by_cases h : b=0
    · subst b
      exact ⟨w.full,fullValid,fullPass⟩
    · have flag : needed.testBit (32*b.val+31) = true := by
        rcases validB with eq|⟨s,hs,u,rfl⟩
        · exact (h eq).elim
        · exact half_bit s hs u
      have part := congrArg (fun x : ℕ => x.testBit (32*b.val+31)) (beq_iff_eq.mp paid)
      dsimp only at part
      rw [Nat.testBit_and,flag,Bool.and_true] at part
      obtain ⟨z,mem,hz⟩ := find_price w.half part
      exact ⟨z,by simpa [p,q,h] using List.all_eq_true.mp halfValid z mem,
        by simpa [p,q,h] using hz⟩
  obtain ⟨z, good, bit⟩ := choose
  have credit := nonnegative (r:=4) SingleCutMatrix4.pattern SingleCutMatrix4.matrix SingleCutMatrix4.entries
    _ 8192 (by decide) (small_adjusted z good (field (r:=4) k)) (by decide) b bit
  have lower := sound rep nonloop odd image rank _ (field_read _) (field_small _) MarkedCutTable.all_words
    p q dim (by by_cases h : b=0 <;> simp [q,h]) (by by_cases h : b=0 <;> simp [q,h])
    (zero_bit b) z credit f high
  have upper := strict_cost i j f (FullCutCharts.high_total high)
  dsimp only at upper
  rw [image, rank, dim] at upper
  have num : 7*((2^p:ℕ):ℤ) ≤ 2*(((2^(p-4):ℕ):ℤ)*54+(q:ℤ)) := by
    by_cases h : b=0 <;> norm_num [p,q,h]
  exact combine (fun y : LinearMap.range (cutMap i j) => penalty (bits y.val))
    _ _ _ _ _ _ _ lower upper massFloor (by positivity) num

end Levine.RankFourLocal
