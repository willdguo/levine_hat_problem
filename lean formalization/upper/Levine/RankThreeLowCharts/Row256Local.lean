import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices009
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices010
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices011
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices012
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices013
import Levine.RankThreeLowCharts.Chart256PublishedShards.Prices014
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart256PublishedShards.Moves008
import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 256 0 = 51274 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 256 = 51328 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 256 id < 116067)
    (h : address 256 id < RankThreeLowData.upper 256) :
    moveTest (address 256 id) = true ∧
    let t := target (flat (address 256 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 256 id = address 256 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 51274 = true ∧ _
    rw [target51274]
    exact ⟨move51274, price17574, caps17574⟩
  · change moveTest 51275 = true ∧ _
    rw [target51275]
    exact ⟨move51275, price17574, caps17574⟩
  · change moveTest 51276 = true ∧ _
    rw [target51276]
    exact ⟨move51276, price17568, caps17568⟩
  · change moveTest 51277 = true ∧ _
    rw [target51277]
    exact ⟨move51277, price17575, caps17575⟩
  · change moveTest 51278 = true ∧ _
    rw [target51278]
    exact ⟨move51278, price17574, caps17574⟩
  · change moveTest 51279 = true ∧ _
    rw [target51279]
    exact ⟨move51279, price17568, caps17568⟩
  · change moveTest 51280 = true ∧ _
    rw [target51280]
    exact ⟨move51280, price17569, caps17569⟩
  · change moveTest 51281 = true ∧ _
    rw [target51281]
    exact ⟨move51281, price17576, caps17576⟩
  · change moveTest 51282 = true ∧ _
    rw [target51282]
    exact ⟨move51282, price17570, caps17570⟩
  · change moveTest 51283 = true ∧ _
    rw [target51283]
    exact ⟨move51283, price17564, caps17564⟩
  · change moveTest 51284 = true ∧ _
    rw [target51284]
    exact ⟨move51284, price17566, caps17566⟩
  · change moveTest 51285 = true ∧ _
    rw [target51285]
    exact ⟨move51285, price17578, caps17578⟩
  · change moveTest 51286 = true ∧ _
    rw [target51286]
    exact ⟨move51286, price17568, caps17568⟩
  · change moveTest 51287 = true ∧ _
    rw [target51287]
    exact ⟨move51287, price17575, caps17575⟩
  · change moveTest 51288 = true ∧ _
    rw [target51288]
    exact ⟨move51288, price17574, caps17574⟩
  · change moveTest 51289 = true ∧ _
    rw [target51289]
    exact ⟨move51289, price17569, caps17569⟩
  · change moveTest 51290 = true ∧ _
    rw [target51290]
    exact ⟨move51290, price17568, caps17568⟩
  · change moveTest 51291 = true ∧ _
    rw [target51291]
    exact ⟨move51291, price17576, caps17576⟩
  · change moveTest 51292 = true ∧ _
    rw [target51292]
    exact ⟨move51292, price17578, caps17578⟩
  · change moveTest 51293 = true ∧ _
    rw [target51293]
    exact ⟨move51293, price17564, caps17564⟩
  · change moveTest 51294 = true ∧ _
    rw [target51294]
    exact ⟨move51294, price17566, caps17566⟩
  · change moveTest 51295 = true ∧ _
    rw [target51295]
    exact ⟨move51295, price17570, caps17570⟩
  · change moveTest 51296 = true ∧ _
    rw [target51296]
    exact ⟨move51296, price17576, caps17576⟩
  · change moveTest 51297 = true ∧ _
    rw [target51297]
    exact ⟨move51297, price17575, caps17575⟩
  · change moveTest 51298 = true ∧ _
    rw [target51298]
    exact ⟨move51298, price17576, caps17576⟩
  · change moveTest 51299 = true ∧ _
    rw [target51299]
    exact ⟨move51299, price17575, caps17575⟩
  · change moveTest 51300 = true ∧ _
    rw [target51300]
    exact ⟨move51300, price17577, caps17577⟩
  · change moveTest 51301 = true ∧ _
    rw [target51301]
    exact ⟨move51301, price17577, caps17577⟩
  · change moveTest 51302 = true ∧ _
    rw [target51302]
    exact ⟨move51302, price17572, caps17572⟩
  · change moveTest 51303 = true ∧ _
    rw [target51303]
    exact ⟨move51303, price17572, caps17572⟩
  · change moveTest 51304 = true ∧ _
    rw [target51304]
    exact ⟨move51304, price17570, caps17570⟩
  · change moveTest 51305 = true ∧ _
    rw [target51305]
    exact ⟨move51305, price17578, caps17578⟩
  · change moveTest 51306 = true ∧ _
    rw [target51306]
    exact ⟨move51306, price17571, caps17571⟩
  · change moveTest 51307 = true ∧ _
    rw [target51307]
    exact ⟨move51307, price17573, caps17573⟩
  · change moveTest 51308 = true ∧ _
    rw [target51308]
    exact ⟨move51308, price17564, caps17564⟩
  · change moveTest 51309 = true ∧ _
    rw [target51309]
    exact ⟨move51309, price17577, caps17577⟩
  · change moveTest 51310 = true ∧ _
    rw [target51310]
    exact ⟨move51310, price17565, caps17565⟩
  · change moveTest 51311 = true ∧ _
    rw [target51311]
    exact ⟨move51311, price17571, caps17571⟩
  · change moveTest 51312 = true ∧ _
    rw [target51312]
    exact ⟨move51312, price17564, caps17564⟩
  · change moveTest 51313 = true ∧ _
    rw [target51313]
    exact ⟨move51313, price17577, caps17577⟩
  · change moveTest 51314 = true ∧ _
    rw [target51314]
    exact ⟨move51314, price17571, caps17571⟩
  · change moveTest 51315 = true ∧ _
    rw [target51315]
    exact ⟨move51315, price17565, caps17565⟩
  · change moveTest 51316 = true ∧ _
    rw [target51316]
    exact ⟨move51316, price17566, caps17566⟩
  · change moveTest 51317 = true ∧ _
    rw [target51317]
    exact ⟨move51317, price17572, caps17572⟩
  · change moveTest 51318 = true ∧ _
    rw [target51318]
    exact ⟨move51318, price17567, caps17567⟩
  · change moveTest 51319 = true ∧ _
    rw [target51319]
    exact ⟨move51319, price17573, caps17573⟩
  · change moveTest 51320 = true ∧ _
    rw [target51320]
    exact ⟨move51320, price17566, caps17566⟩
  · change moveTest 51321 = true ∧ _
    rw [target51321]
    exact ⟨move51321, price17572, caps17572⟩
  · change moveTest 51322 = true ∧ _
    rw [target51322]
    exact ⟨move51322, price17573, caps17573⟩
  · change moveTest 51323 = true ∧ _
    rw [target51323]
    exact ⟨move51323, price17567, caps17567⟩
  · change moveTest 51324 = true ∧ _
    rw [target51324]
    exact ⟨move51324, price17578, caps17578⟩
  · change moveTest 51325 = true ∧ _
    rw [target51325]
    exact ⟨move51325, price17570, caps17570⟩
  · change moveTest 51326 = true ∧ _
    rw [target51326]
    exact ⟨move51326, price17571, caps17571⟩
  · change moveTest 51327 = true ∧ _
    rw [target51327]
    exact ⟨move51327, price17573, caps17573⟩

theorem checked256Local : Checked (Archive.basis 3 256) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row256.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 256 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal256
    (row256.sound (by decide) tags256 terminal256 replay256) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index256.hits (RankThreeLowData.stars 256) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index256.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 256 localChecks id ordered f high


#print axioms checked256Local

end Levine.RankThreeLowCharts.Chart256
