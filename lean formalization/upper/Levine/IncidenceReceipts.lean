import Levine.UpperIncidenceCensus
import Levine.SmallCutData.Checks4_0
import Levine.SmallCutData.Checks4_256
import Levine.SmallCutData.Range4_512
import Levine.SmallCutData.Range4_1536
import Levine.SmallCutData.Range4_3072
import Levine.WeightedStarData.Checks3_0
import Levine.WeightedStarData.Checks3_192
import Levine.WeightedStarData.Range3_384
import Levine.WeightedStarData.Range3_1152
import Levine.WeightedStarData.Range4_0
import Levine.WeightedStarData.Range4_1152
import Levine.WeightedStarData.Range4_2304
import Levine.WeightedStarData.Range4_5760

/-! Each selected row below has a checked numerical certificate as well
as the geometric theorem transferring that certificate to physical hats. -/
namespace Levine.IncidenceReceipts
open SpaceCensus SpaceCensus.CensusTable

private theorem short4 : Holds (SmallCutTests.test 4) 0 5952 := (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join SmallCutTests.segment4_0 (SpaceCensus.CensusTable.join SmallCutTests.segment4_256 SmallCutTests.segment4_512)) (SpaceCensus.CensusTable.join SmallCutTests.segment4_768 (SpaceCensus.CensusTable.join SmallCutTests.segment4_1024 SmallCutTests.segment4_1280))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join SmallCutTests.segment4_1536 (SpaceCensus.CensusTable.join SmallCutTests.segment4_1792 SmallCutTests.segment4_2048)) (SpaceCensus.CensusTable.join SmallCutTests.segment4_2304 (SpaceCensus.CensusTable.join SmallCutTests.segment4_2560 SmallCutTests.segment4_2816)))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join SmallCutTests.segment4_3072 (SpaceCensus.CensusTable.join SmallCutTests.segment4_3328 SmallCutTests.segment4_3584)) (SpaceCensus.CensusTable.join SmallCutTests.segment4_3840 (SpaceCensus.CensusTable.join SmallCutTests.segment4_4096 SmallCutTests.segment4_4352))) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join SmallCutTests.segment4_4608 (SpaceCensus.CensusTable.join SmallCutTests.segment4_4864 SmallCutTests.segment4_5120)) (SpaceCensus.CensusTable.join SmallCutTests.segment4_5376 (SpaceCensus.CensusTable.join SmallCutTests.segment4_5632 SmallCutTests.segment4_5888)))))

private theorem short6 : Holds (SmallCutTests.test 6) 0 648 := (SpaceCensus.CensusTable.join SmallCutTests.segment6_0 (SpaceCensus.CensusTable.join SmallCutTests.segment6_256 SmallCutTests.segment6_512))

def short (r k : ℕ) : Bool := ((r==4 && decide (k<5952)) || (r==6 && decide (k<648))) && SmallCutTests.selected r k

theorem short_sound {r k : ℕ} (h : short r k=true) : IncidenceCensus.shortCut r k=true := by
  simp only [short,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  obtain ⟨w,sel⟩ := h
  rcases w with ⟨rfl,lt⟩ | ⟨rfl,lt⟩
  · simp [IncidenceCensus.shortCut,sel,short4 k (Nat.zero_le _) lt]
  · simp [IncidenceCensus.shortCut,sel,short6 k (Nat.zero_le _) lt]

private theorem star3 : Holds (WeightedStarTests.test 3) 0 1522 := (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join WeightedStarTests.segment3_0 WeightedStarTests.segment3_192) (SpaceCensus.CensusTable.join WeightedStarTests.segment3_384 WeightedStarTests.segment3_576)) (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join WeightedStarTests.segment3_768 WeightedStarTests.segment3_960) (SpaceCensus.CensusTable.join WeightedStarTests.segment3_1152 WeightedStarTests.segment3_1344)))

private theorem star4 : Holds (WeightedStarTests.test 4) 0 1152 := (SpaceCensus.CensusTable.join (SpaceCensus.CensusTable.join WeightedStarTests.segment4_0 (SpaceCensus.CensusTable.join WeightedStarTests.segment4_192 WeightedStarTests.segment4_384)) (SpaceCensus.CensusTable.join WeightedStarTests.segment4_576 (SpaceCensus.CensusTable.join WeightedStarTests.segment4_768 WeightedStarTests.segment4_960)))

private theorem star4Through3456 : Holds (WeightedStarTests.test 4) 0 3456 :=
  join star4 (join
    (join (join WeightedStarTests.segment4_1152 (join WeightedStarTests.segment4_1344 WeightedStarTests.segment4_1536))
      (join WeightedStarTests.segment4_1728 (join WeightedStarTests.segment4_1920 WeightedStarTests.segment4_2112)))
    (join (join WeightedStarTests.segment4_2304 (join WeightedStarTests.segment4_2496 WeightedStarTests.segment4_2688))
      (join WeightedStarTests.segment4_2880 (join WeightedStarTests.segment4_3072 WeightedStarTests.segment4_3264))))

def star (r k : ℕ) : Bool :=
  ((r==3 && decide (k<1522)) || (r==4 && decide (k<3456 ∨ 5760≤k ∧ k<5952))) &&
    WeightedStarData.selected r k

theorem star_sound {r k : ℕ} (h : star r k=true) : IncidenceCensus.weightedStar r k=true := by
  simp only [star,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  obtain ⟨w,sel⟩ := h
  rcases w with ⟨rfl,lt⟩ | ⟨rfl,lt | ⟨lo,hi⟩⟩
  · simp [IncidenceCensus.weightedStar,sel,star3 k (Nat.zero_le _) lt]
  · simp [IncidenceCensus.weightedStar,sel,star4Through3456 k (Nat.zero_le _) lt]
  · simp [IncidenceCensus.weightedStar,sel,WeightedStarTests.segment4_5760 k lo hi]

def passed (r k : ℕ) := short r k || star r k

theorem survives {r k : ℕ} (h : IncidenceCensus.remaining r k=true) : passed r k=false := by
  simp only [IncidenceCensus.remaining,Bool.and_eq_true,Bool.not_eq_true'] at h
  cases hs : short r k with
  | true => rw [short_sound hs] at h; simp at h
  | false =>
    cases hw : star r k with
    | true => rw [star_sound hw] at h; simp at h
    | false => simp [passed,hs,hw]

end Levine.IncidenceReceipts
