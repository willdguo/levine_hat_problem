import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart502PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves010
import Levine.RankThreeLowCharts.Chart502PublishedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0502

namespace Levine.RankThreeLowCharts.Chart502
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 502 0 = 79610 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 502 = 79680 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 502 id < 116067)
    (h : address 502 id < RankThreeLowData.upper 502) :
    moveTest (address 502 id) = true ∧
    let t := target (flat (address 502 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 502 id = address 502 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 ∨ id = 67 ∨ id = 68 ∨ id = 69 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 79610 = true ∧ _
    rw [target79610]
    exact ⟨move79610, price30574⟩
  · change moveTest 79611 = true ∧ _
    rw [target79611]
    exact ⟨move79611, price30564⟩
  · change moveTest 79612 = true ∧ _
    rw [target79612]
    exact ⟨move79612, price30584⟩
  · change moveTest 79613 = true ∧ _
    rw [target79613]
    exact ⟨move79613, price30568⟩
  · change moveTest 79614 = true ∧ _
    rw [target79614]
    exact ⟨move79614, price30584⟩
  · change moveTest 79615 = true ∧ _
    rw [target79615]
    exact ⟨move79615, price30568⟩
  · change moveTest 79616 = true ∧ _
    rw [target79616]
    exact ⟨move79616, price30575⟩
  · change moveTest 79617 = true ∧ _
    rw [target79617]
    exact ⟨move79617, price30576⟩
  · change moveTest 79618 = true ∧ _
    rw [target79618]
    exact ⟨move79618, price30571⟩
  · change moveTest 79619 = true ∧ _
    rw [target79619]
    exact ⟨move79619, price30563⟩
  · change moveTest 79620 = true ∧ _
    rw [target79620]
    exact ⟨move79620, price30583⟩
  · change moveTest 79621 = true ∧ _
    rw [target79621]
    exact ⟨move79621, price30567⟩
  · change moveTest 79622 = true ∧ _
    rw [target79622]
    exact ⟨move79622, price30583⟩
  · change moveTest 79623 = true ∧ _
    rw [target79623]
    exact ⟨move79623, price30567⟩
  · change moveTest 79624 = true ∧ _
    rw [target79624]
    exact ⟨move79624, price30587⟩
  · change moveTest 79625 = true ∧ _
    rw [target79625]
    exact ⟨move79625, price30588⟩
  · change moveTest 79626 = true ∧ _
    rw [target79626]
    exact ⟨move79626, price30586⟩
  · change moveTest 79627 = true ∧ _
    rw [target79627]
    exact ⟨move79627, price30562⟩
  · change moveTest 79628 = true ∧ _
    rw [target79628]
    exact ⟨move79628, price30585⟩
  · change moveTest 79629 = true ∧ _
    rw [target79629]
    exact ⟨move79629, price30570⟩
  · change moveTest 79630 = true ∧ _
    rw [target79630]
    exact ⟨move79630, price30561⟩
  · change moveTest 79631 = true ∧ _
    rw [target79631]
    exact ⟨move79631, price30569⟩
  · change moveTest 79632 = true ∧ _
    rw [target79632]
    exact ⟨move79632, price30586⟩
  · change moveTest 79633 = true ∧ _
    rw [target79633]
    exact ⟨move79633, price30570⟩
  · change moveTest 79634 = true ∧ _
    rw [target79634]
    exact ⟨move79634, price30587⟩
  · change moveTest 79635 = true ∧ _
    rw [target79635]
    exact ⟨move79635, price30562⟩
  · change moveTest 79636 = true ∧ _
    rw [target79636]
    exact ⟨move79636, price30588⟩
  · change moveTest 79637 = true ∧ _
    rw [target79637]
    exact ⟨move79637, price30561⟩
  · change moveTest 79638 = true ∧ _
    rw [target79638]
    exact ⟨move79638, price30585⟩
  · change moveTest 79639 = true ∧ _
    rw [target79639]
    exact ⟨move79639, price30569⟩
  · change moveTest 79640 = true ∧ _
    rw [target79640]
    exact ⟨move79640, price30572⟩
  · change moveTest 79641 = true ∧ _
    rw [target79641]
    exact ⟨move79641, price30573⟩
  · change moveTest 79642 = true ∧ _
    rw [target79642]
    exact ⟨move79642, price30573⟩
  · change moveTest 79643 = true ∧ _
    rw [target79643]
    exact ⟨move79643, price30591⟩
  · change moveTest 79644 = true ∧ _
    rw [target79644]
    exact ⟨move79644, price30578⟩
  · change moveTest 79645 = true ∧ _
    rw [target79645]
    exact ⟨move79645, price30581⟩
  · change moveTest 79646 = true ∧ _
    rw [target79646]
    exact ⟨move79646, price30582⟩
  · change moveTest 79647 = true ∧ _
    rw [target79647]
    exact ⟨move79647, price30580⟩
  · change moveTest 79648 = true ∧ _
    rw [target79648]
    exact ⟨move79648, price30566⟩
  · change moveTest 79649 = true ∧ _
    rw [target79649]
    exact ⟨move79649, price30571⟩
  · change moveTest 79650 = true ∧ _
    rw [target79650]
    exact ⟨move79650, price30572⟩
  · change moveTest 79651 = true ∧ _
    rw [target79651]
    exact ⟨move79651, price30563⟩
  · change moveTest 79652 = true ∧ _
    rw [target79652]
    exact ⟨move79652, price30589⟩
  · change moveTest 79653 = true ∧ _
    rw [target79653]
    exact ⟨move79653, price30590⟩
  · change moveTest 79654 = true ∧ _
    rw [target79654]
    exact ⟨move79654, price30577⟩
  · change moveTest 79655 = true ∧ _
    rw [target79655]
    exact ⟨move79655, price30565⟩
  · change moveTest 79656 = true ∧ _
    rw [target79656]
    exact ⟨move79656, price30579⟩
  · change moveTest 79657 = true ∧ _
    rw [target79657]
    exact ⟨move79657, price30576⟩
  · change moveTest 79658 = true ∧ _
    rw [target79658]
    exact ⟨move79658, price30595⟩
  · change moveTest 79659 = true ∧ _
    rw [target79659]
    exact ⟨move79659, price30590⟩
  · change moveTest 79660 = true ∧ _
    rw [target79660]
    exact ⟨move79660, price30593⟩
  · change moveTest 79661 = true ∧ _
    rw [target79661]
    exact ⟨move79661, price30581⟩
  · change moveTest 79662 = true ∧ _
    rw [target79662]
    exact ⟨move79662, price30578⟩
  · change moveTest 79663 = true ∧ _
    rw [target79663]
    exact ⟨move79663, price30579⟩
  · change moveTest 79664 = true ∧ _
    rw [target79664]
    exact ⟨move79664, price30577⟩
  · change moveTest 79665 = true ∧ _
    rw [target79665]
    exact ⟨move79665, price30565⟩
  · change moveTest 79666 = true ∧ _
    rw [target79666]
    exact ⟨move79666, price30574⟩
  · change moveTest 79667 = true ∧ _
    rw [target79667]
    exact ⟨move79667, price30575⟩
  · change moveTest 79668 = true ∧ _
    rw [target79668]
    exact ⟨move79668, price30564⟩
  · change moveTest 79669 = true ∧ _
    rw [target79669]
    exact ⟨move79669, price30594⟩
  · change moveTest 79670 = true ∧ _
    rw [target79670]
    exact ⟨move79670, price30594⟩
  · change moveTest 79671 = true ∧ _
    rw [target79671]
    exact ⟨move79671, price30595⟩
  · change moveTest 79672 = true ∧ _
    rw [target79672]
    exact ⟨move79672, price30592⟩
  · change moveTest 79673 = true ∧ _
    rw [target79673]
    exact ⟨move79673, price30589⟩
  · change moveTest 79674 = true ∧ _
    rw [target79674]
    exact ⟨move79674, price30592⟩
  · change moveTest 79675 = true ∧ _
    rw [target79675]
    exact ⟨move79675, price30591⟩
  · change moveTest 79676 = true ∧ _
    rw [target79676]
    exact ⟨move79676, price30593⟩
  · change moveTest 79677 = true ∧ _
    rw [target79677]
    exact ⟨move79677, price30580⟩
  · change moveTest 79678 = true ∧ _
    rw [target79678]
    exact ⟨move79678, price30566⟩
  · change moveTest 79679 = true ∧ _
    rw [target79679]
    exact ⟨move79679, price30582⟩

theorem checked502Local : Checked (Archive.basis 3 502) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row502.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 502 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal502
    (row502.sound (by decide) tags502 terminal502 replay502) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index502.hits (RankThreeLowData.stars 502) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index502.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 502 localChecks id ordered f high


#print axioms checked502Local

end Levine.RankThreeLowCharts.Chart502
