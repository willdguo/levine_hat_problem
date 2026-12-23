import Levine.RankThreeLowCharts.Chart47SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart47SharedShards.Moves017
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0047

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 47 0 = 20016 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 47 = 20304 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 20016 ≤ a) (hi : a < 20304) :
    CheckedAddress a := by
  by_cases h9 : a < 20160
  · by_cases h4 : a < 20080
    · by_cases h2 : a < 20048
      · by_cases h1 : a < 20032
        · exact moves0 _ (by omega) (by omega)
        · exact moves1 _ (by omega) (by omega)
      · by_cases h3 : a < 20064
        · exact moves2 _ (by omega) (by omega)
        · exact moves3 _ (by omega) (by omega)
    · by_cases h6 : a < 20112
      · by_cases h5 : a < 20096
        · exact moves4 _ (by omega) (by omega)
        · exact moves5 _ (by omega) (by omega)
      · by_cases h7 : a < 20128
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 20144
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
  · by_cases h13 : a < 20224
    · by_cases h11 : a < 20192
      · by_cases h10 : a < 20176
        · exact moves9 _ (by omega) (by omega)
        · exact moves10 _ (by omega) (by omega)
      · by_cases h12 : a < 20208
        · exact moves11 _ (by omega) (by omega)
        · exact moves12 _ (by omega) (by omega)
    · by_cases h15 : a < 20256
      · by_cases h14 : a < 20240
        · exact moves13 _ (by omega) (by omega)
        · exact moves14 _ (by omega) (by omega)
      · by_cases h16 : a < 20272
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 20288
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 47 id < 116067)
    (h : address 47 id < RankThreeLowData.upper 47) :
    CheckedAddress (address 47 id) := by
  have eq : address 47 id = address 47 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked47Local : Checked (Archive.basis 3 47) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row47.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 47 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal47
    (row47.sound (by decide) tags47 terminal47 replay47) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index47.hits (RankThreeLowData.stars 47) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index47.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 47 localChecks id ordered f high


#print axioms checked47Local

end Levine.RankThreeLowCharts.Chart47
