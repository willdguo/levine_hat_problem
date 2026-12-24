import Levine.RankThreeLowCharts.Chart512PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart512PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart512PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart512PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart512PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart512PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart512PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart512PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart512PublishedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 512 0 = 80418 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 512 = 80480 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 512 id < 116067)
    (h : address 512 id < RankThreeLowData.upper 512) :
    moveTest (address 512 id) = true ∧
    let t := target (flat (address 512 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 512 id = address 512 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 80418 = true ∧ _
    rw [target80418]
    exact ⟨move80418, price30794⟩
  · change moveTest 80419 = true ∧ _
    rw [target80419]
    exact ⟨move80419, price30796⟩
  · change moveTest 80420 = true ∧ _
    rw [target80420]
    exact ⟨move80420, price30792⟩
  · change moveTest 80421 = true ∧ _
    rw [target80421]
    exact ⟨move80421, price30793⟩
  · change moveTest 80422 = true ∧ _
    rw [target80422]
    exact ⟨move80422, price30809⟩
  · change moveTest 80423 = true ∧ _
    rw [target80423]
    exact ⟨move80423, price30808⟩
  · change moveTest 80424 = true ∧ _
    rw [target80424]
    exact ⟨move80424, price30811⟩
  · change moveTest 80425 = true ∧ _
    rw [target80425]
    exact ⟨move80425, price30810⟩
  · change moveTest 80426 = true ∧ _
    rw [target80426]
    exact ⟨move80426, price30795⟩
  · change moveTest 80427 = true ∧ _
    rw [target80427]
    exact ⟨move80427, price30797⟩
  · change moveTest 80428 = true ∧ _
    rw [target80428]
    exact ⟨move80428, price30799⟩
  · change moveTest 80429 = true ∧ _
    rw [target80429]
    exact ⟨move80429, price30806⟩
  · change moveTest 80430 = true ∧ _
    rw [target80430]
    exact ⟨move80430, price30790⟩
  · change moveTest 80431 = true ∧ _
    rw [target80431]
    exact ⟨move80431, price30804⟩
  · change moveTest 80432 = true ∧ _
    rw [target80432]
    exact ⟨move80432, price30818⟩
  · change moveTest 80433 = true ∧ _
    rw [target80433]
    exact ⟨move80433, price30791⟩
  · change moveTest 80434 = true ∧ _
    rw [target80434]
    exact ⟨move80434, price30806⟩
  · change moveTest 80435 = true ∧ _
    rw [target80435]
    exact ⟨move80435, price30814⟩
  · change moveTest 80436 = true ∧ _
    rw [target80436]
    exact ⟨move80436, price30815⟩
  · change moveTest 80437 = true ∧ _
    rw [target80437]
    exact ⟨move80437, price30803⟩
  · change moveTest 80438 = true ∧ _
    rw [target80438]
    exact ⟨move80438, price30802⟩
  · change moveTest 80439 = true ∧ _
    rw [target80439]
    exact ⟨move80439, price30789⟩
  · change moveTest 80440 = true ∧ _
    rw [target80440]
    exact ⟨move80440, price30801⟩
  · change moveTest 80441 = true ∧ _
    rw [target80441]
    exact ⟨move80441, price30817⟩
  · change moveTest 80442 = true ∧ _
    rw [target80442]
    exact ⟨move80442, price30788⟩
  · change moveTest 80443 = true ∧ _
    rw [target80443]
    exact ⟨move80443, price30799⟩
  · change moveTest 80444 = true ∧ _
    rw [target80444]
    exact ⟨move80444, price30816⟩
  · change moveTest 80445 = true ∧ _
    rw [target80445]
    exact ⟨move80445, price30813⟩
  · change moveTest 80446 = true ∧ _
    rw [target80446]
    exact ⟨move80446, price30812⟩
  · change moveTest 80447 = true ∧ _
    rw [target80447]
    exact ⟨move80447, price30801⟩
  · change moveTest 80448 = true ∧ _
    rw [target80448]
    exact ⟨move80448, price30804⟩
  · change moveTest 80449 = true ∧ _
    rw [target80449]
    exact ⟨move80449, price30798⟩
  · change moveTest 80450 = true ∧ _
    rw [target80450]
    exact ⟨move80450, price30795⟩
  · change moveTest 80451 = true ∧ _
    rw [target80451]
    exact ⟨move80451, price30802⟩
  · change moveTest 80452 = true ∧ _
    rw [target80452]
    exact ⟨move80452, price30788⟩
  · change moveTest 80453 = true ∧ _
    rw [target80453]
    exact ⟨move80453, price30816⟩
  · change moveTest 80454 = true ∧ _
    rw [target80454]
    exact ⟨move80454, price30792⟩
  · change moveTest 80455 = true ∧ _
    rw [target80455]
    exact ⟨move80455, price30812⟩
  · change moveTest 80456 = true ∧ _
    rw [target80456]
    exact ⟨move80456, price30811⟩
  · change moveTest 80457 = true ∧ _
    rw [target80457]
    exact ⟨move80457, price30794⟩
  · change moveTest 80458 = true ∧ _
    rw [target80458]
    exact ⟨move80458, price30807⟩
  · change moveTest 80459 = true ∧ _
    rw [target80459]
    exact ⟨move80459, price30809⟩
  · change moveTest 80460 = true ∧ _
    rw [target80460]
    exact ⟨move80460, price30791⟩
  · change moveTest 80461 = true ∧ _
    rw [target80461]
    exact ⟨move80461, price30815⟩
  · change moveTest 80462 = true ∧ _
    rw [target80462]
    exact ⟨move80462, price30805⟩
  · change moveTest 80463 = true ∧ _
    rw [target80463]
    exact ⟨move80463, price30807⟩
  · change moveTest 80464 = true ∧ _
    rw [target80464]
    exact ⟨move80464, price30800⟩
  · change moveTest 80465 = true ∧ _
    rw [target80465]
    exact ⟨move80465, price30798⟩
  · change moveTest 80466 = true ∧ _
    rw [target80466]
    exact ⟨move80466, price30800⟩
  · change moveTest 80467 = true ∧ _
    rw [target80467]
    exact ⟨move80467, price30797⟩
  · change moveTest 80468 = true ∧ _
    rw [target80468]
    exact ⟨move80468, price30803⟩
  · change moveTest 80469 = true ∧ _
    rw [target80469]
    exact ⟨move80469, price30789⟩
  · change moveTest 80470 = true ∧ _
    rw [target80470]
    exact ⟨move80470, price30817⟩
  · change moveTest 80471 = true ∧ _
    rw [target80471]
    exact ⟨move80471, price30793⟩
  · change moveTest 80472 = true ∧ _
    rw [target80472]
    exact ⟨move80472, price30813⟩
  · change moveTest 80473 = true ∧ _
    rw [target80473]
    exact ⟨move80473, price30810⟩
  · change moveTest 80474 = true ∧ _
    rw [target80474]
    exact ⟨move80474, price30796⟩
  · change moveTest 80475 = true ∧ _
    rw [target80475]
    exact ⟨move80475, price30805⟩
  · change moveTest 80476 = true ∧ _
    rw [target80476]
    exact ⟨move80476, price30808⟩
  · change moveTest 80477 = true ∧ _
    rw [target80477]
    exact ⟨move80477, price30790⟩
  · change moveTest 80478 = true ∧ _
    rw [target80478]
    exact ⟨move80478, price30818⟩
  · change moveTest 80479 = true ∧ _
    rw [target80479]
    exact ⟨move80479, price30814⟩

theorem checked512Local : Checked (Archive.basis 3 512) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row512.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 512 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal512
    (row512.sound (by decide) tags512 terminal512 replay512) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index512.hits (RankThreeLowData.stars 512) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index512.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 512 localChecks id ordered f high


#print axioms checked512Local

end Levine.RankThreeLowCharts.Chart512
