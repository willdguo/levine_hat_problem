import Levine.RankThreeLowCharts.Chart242SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves024
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves025
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves026
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves027
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves028
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves029
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves030
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves031
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves032
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves033
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves034
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves035
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves036
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves037
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves038
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves039
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves040
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves041
import Levine.RankThreeLowCharts.Chart242SharedShards.Moves042
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0242

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 242 0 = 49685 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 242 = 50027 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 49685 ≤ a) (hi : a < 50027) :
    CheckedAddress a := by
  by_cases h21 : a < 49853
  · by_cases h10 : a < 49765
    · by_cases h5 : a < 49725
      · by_cases h2 : a < 49701
        · by_cases h1 : a < 49693
          · exact moves0 _ (by omega) (by omega)
          · exact moves1 _ (by omega) (by omega)
        · by_cases h3 : a < 49709
          · exact moves2 _ (by omega) (by omega)
          · by_cases h4 : a < 49717
            · exact moves3 _ (by omega) (by omega)
            · exact moves4 _ (by omega) (by omega)
      · by_cases h7 : a < 49741
        · by_cases h6 : a < 49733
          · exact moves5 _ (by omega) (by omega)
          · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 49749
          · exact moves7 _ (by omega) (by omega)
          · by_cases h9 : a < 49757
            · exact moves8 _ (by omega) (by omega)
            · exact moves9 _ (by omega) (by omega)
    · by_cases h15 : a < 49805
      · by_cases h12 : a < 49781
        · by_cases h11 : a < 49773
          · exact moves10 _ (by omega) (by omega)
          · exact moves11 _ (by omega) (by omega)
        · by_cases h13 : a < 49789
          · exact moves12 _ (by omega) (by omega)
          · by_cases h14 : a < 49797
            · exact moves13 _ (by omega) (by omega)
            · exact moves14 _ (by omega) (by omega)
      · by_cases h18 : a < 49829
        · by_cases h16 : a < 49813
          · exact moves15 _ (by omega) (by omega)
          · by_cases h17 : a < 49821
            · exact moves16 _ (by omega) (by omega)
            · exact moves17 _ (by omega) (by omega)
        · by_cases h19 : a < 49837
          · exact moves18 _ (by omega) (by omega)
          · by_cases h20 : a < 49845
            · exact moves19 _ (by omega) (by omega)
            · exact moves20 _ (by omega) (by omega)
  · by_cases h32 : a < 49941
    · by_cases h26 : a < 49893
      · by_cases h23 : a < 49869
        · by_cases h22 : a < 49861
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)
        · by_cases h24 : a < 49877
          · exact moves23 _ (by omega) (by omega)
          · by_cases h25 : a < 49885
            · exact moves24 _ (by omega) (by omega)
            · exact moves25 _ (by omega) (by omega)
      · by_cases h29 : a < 49917
        · by_cases h27 : a < 49901
          · exact moves26 _ (by omega) (by omega)
          · by_cases h28 : a < 49909
            · exact moves27 _ (by omega) (by omega)
            · exact moves28 _ (by omega) (by omega)
        · by_cases h30 : a < 49925
          · exact moves29 _ (by omega) (by omega)
          · by_cases h31 : a < 49933
            · exact moves30 _ (by omega) (by omega)
            · exact moves31 _ (by omega) (by omega)
    · by_cases h37 : a < 49981
      · by_cases h34 : a < 49957
        · by_cases h33 : a < 49949
          · exact moves32 _ (by omega) (by omega)
          · exact moves33 _ (by omega) (by omega)
        · by_cases h35 : a < 49965
          · exact moves34 _ (by omega) (by omega)
          · by_cases h36 : a < 49973
            · exact moves35 _ (by omega) (by omega)
            · exact moves36 _ (by omega) (by omega)
      · by_cases h40 : a < 50005
        · by_cases h38 : a < 49989
          · exact moves37 _ (by omega) (by omega)
          · by_cases h39 : a < 49997
            · exact moves38 _ (by omega) (by omega)
            · exact moves39 _ (by omega) (by omega)
        · by_cases h41 : a < 50013
          · exact moves40 _ (by omega) (by omega)
          · by_cases h42 : a < 50021
            · exact moves41 _ (by omega) (by omega)
            · exact moves42 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 242 id < 116067)
    (h : address 242 id < RankThreeLowData.upper 242) :
    CheckedAddress (address 242 id) := by
  have eq : address 242 id = address 242 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked242Local : Checked (Archive.basis 3 242) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row242.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 242 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal242
    (row242.sound (by decide) tags242 terminal242 replay242) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index242.hits (RankThreeLowData.stars 242) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index242.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 242 localChecks id ordered f high


#print axioms checked242Local

end Levine.RankThreeLowCharts.Chart242
