import Levine.RankThreeLowCharts.Chart1139PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves010
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves011
import Levine.RankThreeLowCharts.Chart1139PublishedShards.Moves012
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1139

namespace Levine.RankThreeLowCharts.Chart1139
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1139 0 = 109629 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1139 = 109703 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1139 id < 116067)
    (h : address 1139 id < RankThreeLowData.upper 1139) :
    moveTest (address 1139 id) = true ∧
    let t := target (flat (address 1139 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1139 id = address 1139 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 ∨ id = 67 ∨ id = 68 ∨ id = 69 ∨ id = 70 ∨ id = 71 ∨ id = 72 ∨ id = 73 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 109629 = true ∧ _
    rw [target109629]
    exact ⟨move109629, price46157⟩
  · change moveTest 109630 = true ∧ _
    rw [target109630]
    exact ⟨move109630, price46157⟩
  · change moveTest 109631 = true ∧ _
    rw [target109631]
    exact ⟨move109631, price46152⟩
  · change moveTest 109632 = true ∧ _
    rw [target109632]
    exact ⟨move109632, price46152⟩
  · change moveTest 109633 = true ∧ _
    rw [target109633]
    exact ⟨move109633, price46164⟩
  · change moveTest 109634 = true ∧ _
    rw [target109634]
    exact ⟨move109634, price46158⟩
  · change moveTest 109635 = true ∧ _
    rw [target109635]
    exact ⟨move109635, price46158⟩
  · change moveTest 109636 = true ∧ _
    rw [target109636]
    exact ⟨move109636, price46164⟩
  · change moveTest 109637 = true ∧ _
    rw [target109637]
    exact ⟨move109637, price46153⟩
  · change moveTest 109638 = true ∧ _
    rw [target109638]
    exact ⟨move109638, price46153⟩
  · change moveTest 109639 = true ∧ _
    rw [target109639]
    exact ⟨move109639, price46168⟩
  · change moveTest 109640 = true ∧ _
    rw [target109640]
    exact ⟨move109640, price46160⟩
  · change moveTest 109641 = true ∧ _
    rw [target109641]
    exact ⟨move109641, price46166⟩
  · change moveTest 109642 = true ∧ _
    rw [target109642]
    exact ⟨move109642, price46160⟩
  · change moveTest 109643 = true ∧ _
    rw [target109643]
    exact ⟨move109643, price46161⟩
  · change moveTest 109644 = true ∧ _
    rw [target109644]
    exact ⟨move109644, price46161⟩
  · change moveTest 109645 = true ∧ _
    rw [target109645]
    exact ⟨move109645, price46166⟩
  · change moveTest 109646 = true ∧ _
    rw [target109646]
    exact ⟨move109646, price46151⟩
  · change moveTest 109647 = true ∧ _
    rw [target109647]
    exact ⟨move109647, price46149⟩
  · change moveTest 109648 = true ∧ _
    rw [target109648]
    exact ⟨move109648, price46150⟩
  · change moveTest 109649 = true ∧ _
    rw [target109649]
    exact ⟨move109649, price46162⟩
  · change moveTest 109650 = true ∧ _
    rw [target109650]
    exact ⟨move109650, price46154⟩
  · change moveTest 109651 = true ∧ _
    rw [target109651]
    exact ⟨move109651, price46155⟩
  · change moveTest 109652 = true ∧ _
    rw [target109652]
    exact ⟨move109652, price46150⟩
  · change moveTest 109653 = true ∧ _
    rw [target109653]
    exact ⟨move109653, price46151⟩
  · change moveTest 109654 = true ∧ _
    rw [target109654]
    exact ⟨move109654, price46165⟩
  · change moveTest 109655 = true ∧ _
    rw [target109655]
    exact ⟨move109655, price46149⟩
  · change moveTest 109656 = true ∧ _
    rw [target109656]
    exact ⟨move109656, price46159⟩
  · change moveTest 109657 = true ∧ _
    rw [target109657]
    exact ⟨move109657, price46155⟩
  · change moveTest 109658 = true ∧ _
    rw [target109658]
    exact ⟨move109658, price46156⟩
  · change moveTest 109659 = true ∧ _
    rw [target109659]
    exact ⟨move109659, price46154⟩
  · change moveTest 109660 = true ∧ _
    rw [target109660]
    exact ⟨move109660, price46163⟩
  · change moveTest 109661 = true ∧ _
    rw [target109661]
    exact ⟨move109661, price46162⟩
  · change moveTest 109662 = true ∧ _
    rw [target109662]
    exact ⟨move109662, price46163⟩
  · change moveTest 109663 = true ∧ _
    rw [target109663]
    exact ⟨move109663, price46156⟩
  · change moveTest 109664 = true ∧ _
    rw [target109664]
    exact ⟨move109664, price46159⟩
  · change moveTest 109665 = true ∧ _
    rw [target109665]
    exact ⟨move109665, price46165⟩
  · change moveTest 109666 = true ∧ _
    rw [target109666]
    exact ⟨move109666, price46160⟩
  · change moveTest 109667 = true ∧ _
    rw [target109667]
    exact ⟨move109667, price46160⟩
  · change moveTest 109668 = true ∧ _
    rw [target109668]
    exact ⟨move109668, price46152⟩
  · change moveTest 109669 = true ∧ _
    rw [target109669]
    exact ⟨move109669, price46152⟩
  · change moveTest 109670 = true ∧ _
    rw [target109670]
    exact ⟨move109670, price46164⟩
  · change moveTest 109671 = true ∧ _
    rw [target109671]
    exact ⟨move109671, price46157⟩
  · change moveTest 109672 = true ∧ _
    rw [target109672]
    exact ⟨move109672, price46167⟩
  · change moveTest 109673 = true ∧ _
    rw [target109673]
    exact ⟨move109673, price46158⟩
  · change moveTest 109674 = true ∧ _
    rw [target109674]
    exact ⟨move109674, price46157⟩
  · change moveTest 109675 = true ∧ _
    rw [target109675]
    exact ⟨move109675, price46158⟩
  · change moveTest 109676 = true ∧ _
    rw [target109676]
    exact ⟨move109676, price46164⟩
  · change moveTest 109677 = true ∧ _
    rw [target109677]
    exact ⟨move109677, price46153⟩
  · change moveTest 109678 = true ∧ _
    rw [target109678]
    exact ⟨move109678, price46153⟩
  · change moveTest 109679 = true ∧ _
    rw [target109679]
    exact ⟨move109679, price46166⟩
  · change moveTest 109680 = true ∧ _
    rw [target109680]
    exact ⟨move109680, price46161⟩
  · change moveTest 109681 = true ∧ _
    rw [target109681]
    exact ⟨move109681, price46161⟩
  · change moveTest 109682 = true ∧ _
    rw [target109682]
    exact ⟨move109682, price46166⟩
  · change moveTest 109683 = true ∧ _
    rw [target109683]
    exact ⟨move109683, price46150⟩
  · change moveTest 109684 = true ∧ _
    rw [target109684]
    exact ⟨move109684, price46151⟩
  · change moveTest 109685 = true ∧ _
    rw [target109685]
    exact ⟨move109685, price46149⟩
  · change moveTest 109686 = true ∧ _
    rw [target109686]
    exact ⟨move109686, price46155⟩
  · change moveTest 109687 = true ∧ _
    rw [target109687]
    exact ⟨move109687, price46154⟩
  · change moveTest 109688 = true ∧ _
    rw [target109688]
    exact ⟨move109688, price46162⟩
  · change moveTest 109689 = true ∧ _
    rw [target109689]
    exact ⟨move109689, price46165⟩
  · change moveTest 109690 = true ∧ _
    rw [target109690]
    exact ⟨move109690, price46159⟩
  · change moveTest 109691 = true ∧ _
    rw [target109691]
    exact ⟨move109691, price46156⟩
  · change moveTest 109692 = true ∧ _
    rw [target109692]
    exact ⟨move109692, price46163⟩
  · change moveTest 109693 = true ∧ _
    rw [target109693]
    exact ⟨move109693, price46151⟩
  · change moveTest 109694 = true ∧ _
    rw [target109694]
    exact ⟨move109694, price46149⟩
  · change moveTest 109695 = true ∧ _
    rw [target109695]
    exact ⟨move109695, price46150⟩
  · change moveTest 109696 = true ∧ _
    rw [target109696]
    exact ⟨move109696, price46163⟩
  · change moveTest 109697 = true ∧ _
    rw [target109697]
    exact ⟨move109697, price46162⟩
  · change moveTest 109698 = true ∧ _
    rw [target109698]
    exact ⟨move109698, price46154⟩
  · change moveTest 109699 = true ∧ _
    rw [target109699]
    exact ⟨move109699, price46156⟩
  · change moveTest 109700 = true ∧ _
    rw [target109700]
    exact ⟨move109700, price46159⟩
  · change moveTest 109701 = true ∧ _
    rw [target109701]
    exact ⟨move109701, price46155⟩
  · change moveTest 109702 = true ∧ _
    rw [target109702]
    exact ⟨move109702, price46165⟩

theorem checked1139Local : Checked (Archive.basis 3 1139) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1139.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1139 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1139
    (row1139.sound (by decide) tags1139 terminal1139 replay1139) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1139.hits (RankThreeLowData.stars 1139) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1139.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1139 localChecks id ordered f high


#print axioms checked1139Local

end Levine.RankThreeLowCharts.Chart1139
