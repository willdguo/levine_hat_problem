import Levine.RankThreeLowCharts.Chart156PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart156PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart156PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart156PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart156PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart156PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart156PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart156PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart156PublishedShards.Moves008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0156

namespace Levine.RankThreeLowCharts.Chart156
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 156 0 = 39683 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 156 = 39737 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 156 id < 116067)
    (h : address 156 id < RankThreeLowData.upper 156) :
    moveTest (address 156 id) = true ∧
    let t := target (flat (address 156 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 156 id = address 156 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 39683 = true ∧ _
    rw [target39683]
    exact ⟨move39683, price12533⟩
  · change moveTest 39684 = true ∧ _
    rw [target39684]
    exact ⟨move39684, price12532⟩
  · change moveTest 39685 = true ∧ _
    rw [target39685]
    exact ⟨move39685, price12532⟩
  · change moveTest 39686 = true ∧ _
    rw [target39686]
    exact ⟨move39686, price12545⟩
  · change moveTest 39687 = true ∧ _
    rw [target39687]
    exact ⟨move39687, price12547⟩
  · change moveTest 39688 = true ∧ _
    rw [target39688]
    exact ⟨move39688, price12545⟩
  · change moveTest 39689 = true ∧ _
    rw [target39689]
    exact ⟨move39689, price12547⟩
  · change moveTest 39690 = true ∧ _
    rw [target39690]
    exact ⟨move39690, price12546⟩
  · change moveTest 39691 = true ∧ _
    rw [target39691]
    exact ⟨move39691, price12543⟩
  · change moveTest 39692 = true ∧ _
    rw [target39692]
    exact ⟨move39692, price12543⟩
  · change moveTest 39693 = true ∧ _
    rw [target39693]
    exact ⟨move39693, price12544⟩
  · change moveTest 39694 = true ∧ _
    rw [target39694]
    exact ⟨move39694, price12544⟩
  · change moveTest 39695 = true ∧ _
    rw [target39695]
    exact ⟨move39695, price12531⟩
  · change moveTest 39696 = true ∧ _
    rw [target39696]
    exact ⟨move39696, price12530⟩
  · change moveTest 39697 = true ∧ _
    rw [target39697]
    exact ⟨move39697, price12530⟩
  · change moveTest 39698 = true ∧ _
    rw [target39698]
    exact ⟨move39698, price12542⟩
  · change moveTest 39699 = true ∧ _
    rw [target39699]
    exact ⟨move39699, price12542⟩
  · change moveTest 39700 = true ∧ _
    rw [target39700]
    exact ⟨move39700, price12541⟩
  · change moveTest 39701 = true ∧ _
    rw [target39701]
    exact ⟨move39701, price12541⟩
  · change moveTest 39702 = true ∧ _
    rw [target39702]
    exact ⟨move39702, price12524⟩
  · change moveTest 39703 = true ∧ _
    rw [target39703]
    exact ⟨move39703, price12523⟩
  · change moveTest 39704 = true ∧ _
    rw [target39704]
    exact ⟨move39704, price12523⟩
  · change moveTest 39705 = true ∧ _
    rw [target39705]
    exact ⟨move39705, price12527⟩
  · change moveTest 39706 = true ∧ _
    rw [target39706]
    exact ⟨move39706, price12529⟩
  · change moveTest 39707 = true ∧ _
    rw [target39707]
    exact ⟨move39707, price12527⟩
  · change moveTest 39708 = true ∧ _
    rw [target39708]
    exact ⟨move39708, price12529⟩
  · change moveTest 39709 = true ∧ _
    rw [target39709]
    exact ⟨move39709, price12528⟩
  · change moveTest 39710 = true ∧ _
    rw [target39710]
    exact ⟨move39710, price12525⟩
  · change moveTest 39711 = true ∧ _
    rw [target39711]
    exact ⟨move39711, price12525⟩
  · change moveTest 39712 = true ∧ _
    rw [target39712]
    exact ⟨move39712, price12526⟩
  · change moveTest 39713 = true ∧ _
    rw [target39713]
    exact ⟨move39713, price12526⟩
  · change moveTest 39714 = true ∧ _
    rw [target39714]
    exact ⟨move39714, price12540⟩
  · change moveTest 39715 = true ∧ _
    rw [target39715]
    exact ⟨move39715, price12537⟩
  · change moveTest 39716 = true ∧ _
    rw [target39716]
    exact ⟨move39716, price12538⟩
  · change moveTest 39717 = true ∧ _
    rw [target39717]
    exact ⟨move39717, price12539⟩
  · change moveTest 39718 = true ∧ _
    rw [target39718]
    exact ⟨move39718, price12537⟩
  · change moveTest 39719 = true ∧ _
    rw [target39719]
    exact ⟨move39719, price12538⟩
  · change moveTest 39720 = true ∧ _
    rw [target39720]
    exact ⟨move39720, price12536⟩
  · change moveTest 39721 = true ∧ _
    rw [target39721]
    exact ⟨move39721, price12539⟩
  · change moveTest 39722 = true ∧ _
    rw [target39722]
    exact ⟨move39722, price12536⟩
  · change moveTest 39723 = true ∧ _
    rw [target39723]
    exact ⟨move39723, price12553⟩
  · change moveTest 39724 = true ∧ _
    rw [target39724]
    exact ⟨move39724, price12553⟩
  · change moveTest 39725 = true ∧ _
    rw [target39725]
    exact ⟨move39725, price12552⟩
  · change moveTest 39726 = true ∧ _
    rw [target39726]
    exact ⟨move39726, price12551⟩
  · change moveTest 39727 = true ∧ _
    rw [target39727]
    exact ⟨move39727, price12551⟩
  · change moveTest 39728 = true ∧ _
    rw [target39728]
    exact ⟨move39728, price12535⟩
  · change moveTest 39729 = true ∧ _
    rw [target39729]
    exact ⟨move39729, price12534⟩
  · change moveTest 39730 = true ∧ _
    rw [target39730]
    exact ⟨move39730, price12534⟩
  · change moveTest 39731 = true ∧ _
    rw [target39731]
    exact ⟨move39731, price12549⟩
  · change moveTest 39732 = true ∧ _
    rw [target39732]
    exact ⟨move39732, price12550⟩
  · change moveTest 39733 = true ∧ _
    rw [target39733]
    exact ⟨move39733, price12549⟩
  · change moveTest 39734 = true ∧ _
    rw [target39734]
    exact ⟨move39734, price12550⟩
  · change moveTest 39735 = true ∧ _
    rw [target39735]
    exact ⟨move39735, price12548⟩
  · change moveTest 39736 = true ∧ _
    rw [target39736]
    exact ⟨move39736, price12548⟩

theorem checked156Local : Checked (Archive.basis 3 156) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row156.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 156 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal156
    (row156.sound (by decide) tags156 terminal156 replay156) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index156.hits (RankThreeLowData.stars 156) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index156.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 156 localChecks id ordered f high


#print axioms checked156Local

end Levine.RankThreeLowCharts.Chart156
