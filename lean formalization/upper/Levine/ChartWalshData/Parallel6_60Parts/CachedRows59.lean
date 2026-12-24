import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Branch0
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Branch33320
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Branch33864
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Branch1632
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Branch36960
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Branch4680
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Branch5160
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Branch38400

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem row59Branches :
    (choices row59).all (fun a => visit row59 (cachedPays row59) 5 [a]) = true := by
  apply List.all_eq_true.mpr
  intro a ha
  obtain ⟨b, hb, eq⟩ := List.any_eq_true.mp
    (List.all_eq_true.mp row59ChoicesCovered a ha)
  have he : b = a := beq_iff_eq.mp eq
  subst a
  simp [row59Candidates] at hb
  rcases hb with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact branch59_0
  · exact branch59_33320
  · exact branch59_33864
  · exact branch59_1632
  · exact branch59_36960
  · exact branch59_4680
  · exact branch59_5160
  · exact branch59_38400

theorem row59Root : visit row59 (cachedPays row59) 6 [] = true := by
  change (cachedPays row59 [] ||
    (choices row59).all (fun a => visit row59 (cachedPays row59) 5 [a])) = true
  exact Bool.or_eq_true_iff.mpr (Or.inr row59Branches)

theorem cachedRows59 : Holds cachedCoverageBit 59 60 := by
  intro i lo hi
  have h : i = 59 := by omega
  subst i
  unfold cachedCoverageBit
  rw [dif_pos (by decide : 59 < 67)]
  exact Bool.or_eq_true_iff.mpr (Or.inr row59Root)

end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
