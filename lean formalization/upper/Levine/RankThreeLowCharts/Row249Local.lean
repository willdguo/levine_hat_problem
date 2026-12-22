import Levine.RankThreeLowCharts.Chart249SharedShards.Moves000
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves001
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves002
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves003
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves004
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves005
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves006
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves007
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves008
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves009
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves010
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves011
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves012
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves013
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves014
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves015
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves016
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves017
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves018
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves019
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves020
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves021
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves022
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves023
import Levine.RankThreeLowCharts.Chart249SharedShards.Moves024
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0249

namespace Levine.RankThreeLowCharts.Chart249
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 249 0 = 50243 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 249 = 50442 := of_decide_eq_true (by kernel_check_true)

private theorem checkAddress (a : ℕ) (lo : 50243 ≤ a) (hi : a < 50442) :
    CheckedAddress a := by
  by_cases h12 : a < 50339
  · by_cases h6 : a < 50291
    · by_cases h3 : a < 50267
      · by_cases h1 : a < 50251
        · exact moves0 _ (by omega) (by omega)
        · by_cases h2 : a < 50259
          · exact moves1 _ (by omega) (by omega)
          · exact moves2 _ (by omega) (by omega)
      · by_cases h4 : a < 50275
        · exact moves3 _ (by omega) (by omega)
        · by_cases h5 : a < 50283
          · exact moves4 _ (by omega) (by omega)
          · exact moves5 _ (by omega) (by omega)
    · by_cases h9 : a < 50315
      · by_cases h7 : a < 50299
        · exact moves6 _ (by omega) (by omega)
        · by_cases h8 : a < 50307
          · exact moves7 _ (by omega) (by omega)
          · exact moves8 _ (by omega) (by omega)
      · by_cases h10 : a < 50323
        · exact moves9 _ (by omega) (by omega)
        · by_cases h11 : a < 50331
          · exact moves10 _ (by omega) (by omega)
          · exact moves11 _ (by omega) (by omega)
  · by_cases h18 : a < 50387
    · by_cases h15 : a < 50363
      · by_cases h13 : a < 50347
        · exact moves12 _ (by omega) (by omega)
        · by_cases h14 : a < 50355
          · exact moves13 _ (by omega) (by omega)
          · exact moves14 _ (by omega) (by omega)
      · by_cases h16 : a < 50371
        · exact moves15 _ (by omega) (by omega)
        · by_cases h17 : a < 50379
          · exact moves16 _ (by omega) (by omega)
          · exact moves17 _ (by omega) (by omega)
    · by_cases h21 : a < 50411
      · by_cases h19 : a < 50395
        · exact moves18 _ (by omega) (by omega)
        · by_cases h20 : a < 50403
          · exact moves19 _ (by omega) (by omega)
          · exact moves20 _ (by omega) (by omega)
      · by_cases h23 : a < 50427
        · by_cases h22 : a < 50419
          · exact moves21 _ (by omega) (by omega)
          · exact moves22 _ (by omega) (by omega)
        · by_cases h24 : a < 50435
          · exact moves23 _ (by omega) (by omega)
          · exact moves24 _ (by omega) (by omega)

private theorem localChecks (id : ℕ) (_ : address 249 id < 116067)
    (h : address 249 id < RankThreeLowData.upper 249) :
    CheckedAddress (address 249 id) := by
  have eq : address 249 id = address 249 0 + id := by simp only [address, Nat.add_zero]
  apply checkAddress
  · rw [eq, start]
    omega
  · rwa [← stop]

theorem checked249Local : Checked (Archive.basis 3 249) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row249.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 249 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal249
    (row249.sound (by decide) tags249 terminal249 replay249) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index249.hits (RankThreeLowData.stars 249) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index249.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 249 localChecks id ordered f high


#print axioms checked249Local

end Levine.RankThreeLowCharts.Chart249
