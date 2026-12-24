import Levine.RankThreeLowCharts.Chart375PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart375PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart375PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart375PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart375PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart375PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart375PublishedShards.Moves008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0375

namespace Levine.RankThreeLowCharts.Chart375
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 375 0 = 65683 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 375 = 65737 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 375 id < 116067)
    (h : address 375 id < RankThreeLowData.upper 375) :
    moveTest (address 375 id) = true ∧
    let t := target (flat (address 375 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 375 id = address 375 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 65683 = true ∧ _
    rw [target65683]
    exact ⟨move65683, price22683⟩
  · change moveTest 65684 = true ∧ _
    rw [target65684]
    exact ⟨move65684, price22683⟩
  · change moveTest 65685 = true ∧ _
    rw [target65685]
    exact ⟨move65685, price22683⟩
  · change moveTest 65686 = true ∧ _
    rw [target65686]
    exact ⟨move65686, price22683⟩
  · change moveTest 65687 = true ∧ _
    rw [target65687]
    exact ⟨move65687, price22692⟩
  · change moveTest 65688 = true ∧ _
    rw [target65688]
    exact ⟨move65688, price22685⟩
  · change moveTest 65689 = true ∧ _
    rw [target65689]
    exact ⟨move65689, price22690⟩
  · change moveTest 65690 = true ∧ _
    rw [target65690]
    exact ⟨move65690, price22692⟩
  · change moveTest 65691 = true ∧ _
    rw [target65691]
    exact ⟨move65691, price22690⟩
  · change moveTest 65692 = true ∧ _
    rw [target65692]
    exact ⟨move65692, price22685⟩
  · change moveTest 65693 = true ∧ _
    rw [target65693]
    exact ⟨move65693, price22687⟩
  · change moveTest 65694 = true ∧ _
    rw [target65694]
    exact ⟨move65694, price22684⟩
  · change moveTest 65695 = true ∧ _
    rw [target65695]
    exact ⟨move65695, price22687⟩
  · change moveTest 65696 = true ∧ _
    rw [target65696]
    exact ⟨move65696, price22684⟩
  · change moveTest 65697 = true ∧ _
    rw [target65697]
    exact ⟨move65697, price22692⟩
  · change moveTest 65698 = true ∧ _
    rw [target65698]
    exact ⟨move65698, price22685⟩
  · change moveTest 65699 = true ∧ _
    rw [target65699]
    exact ⟨move65699, price22690⟩
  · change moveTest 65700 = true ∧ _
    rw [target65700]
    exact ⟨move65700, price22692⟩
  · change moveTest 65701 = true ∧ _
    rw [target65701]
    exact ⟨move65701, price22690⟩
  · change moveTest 65702 = true ∧ _
    rw [target65702]
    exact ⟨move65702, price22685⟩
  · change moveTest 65703 = true ∧ _
    rw [target65703]
    exact ⟨move65703, price22687⟩
  · change moveTest 65704 = true ∧ _
    rw [target65704]
    exact ⟨move65704, price22684⟩
  · change moveTest 65705 = true ∧ _
    rw [target65705]
    exact ⟨move65705, price22687⟩
  · change moveTest 65706 = true ∧ _
    rw [target65706]
    exact ⟨move65706, price22684⟩
  · change moveTest 65707 = true ∧ _
    rw [target65707]
    exact ⟨move65707, price22673⟩
  · change moveTest 65708 = true ∧ _
    rw [target65708]
    exact ⟨move65708, price22675⟩
  · change moveTest 65709 = true ∧ _
    rw [target65709]
    exact ⟨move65709, price22673⟩
  · change moveTest 65710 = true ∧ _
    rw [target65710]
    exact ⟨move65710, price22675⟩
  · change moveTest 65711 = true ∧ _
    rw [target65711]
    exact ⟨move65711, price22674⟩
  · change moveTest 65712 = true ∧ _
    rw [target65712]
    exact ⟨move65712, price22676⟩
  · change moveTest 65713 = true ∧ _
    rw [target65713]
    exact ⟨move65713, price22682⟩
  · change moveTest 65714 = true ∧ _
    rw [target65714]
    exact ⟨move65714, price22679⟩
  · change moveTest 65715 = true ∧ _
    rw [target65715]
    exact ⟨move65715, price22681⟩
  · change moveTest 65716 = true ∧ _
    rw [target65716]
    exact ⟨move65716, price22689⟩
  · change moveTest 65717 = true ∧ _
    rw [target65717]
    exact ⟨move65717, price22691⟩
  · change moveTest 65718 = true ∧ _
    rw [target65718]
    exact ⟨move65718, price22676⟩
  · change moveTest 65719 = true ∧ _
    rw [target65719]
    exact ⟨move65719, price22674⟩
  · change moveTest 65720 = true ∧ _
    rw [target65720]
    exact ⟨move65720, price22682⟩
  · change moveTest 65721 = true ∧ _
    rw [target65721]
    exact ⟨move65721, price22681⟩
  · change moveTest 65722 = true ∧ _
    rw [target65722]
    exact ⟨move65722, price22691⟩
  · change moveTest 65723 = true ∧ _
    rw [target65723]
    exact ⟨move65723, price22689⟩
  · change moveTest 65724 = true ∧ _
    rw [target65724]
    exact ⟨move65724, price22679⟩
  · change moveTest 65725 = true ∧ _
    rw [target65725]
    exact ⟨move65725, price22688⟩
  · change moveTest 65726 = true ∧ _
    rw [target65726]
    exact ⟨move65726, price22688⟩
  · change moveTest 65727 = true ∧ _
    rw [target65727]
    exact ⟨move65727, price22672⟩
  · change moveTest 65728 = true ∧ _
    rw [target65728]
    exact ⟨move65728, price22677⟩
  · change moveTest 65729 = true ∧ _
    rw [target65729]
    exact ⟨move65729, price22680⟩
  · change moveTest 65730 = true ∧ _
    rw [target65730]
    exact ⟨move65730, price22678⟩
  · change moveTest 65731 = true ∧ _
    rw [target65731]
    exact ⟨move65731, price22686⟩
  · change moveTest 65732 = true ∧ _
    rw [target65732]
    exact ⟨move65732, price22672⟩
  · change moveTest 65733 = true ∧ _
    rw [target65733]
    exact ⟨move65733, price22680⟩
  · change moveTest 65734 = true ∧ _
    rw [target65734]
    exact ⟨move65734, price22686⟩
  · change moveTest 65735 = true ∧ _
    rw [target65735]
    exact ⟨move65735, price22677⟩
  · change moveTest 65736 = true ∧ _
    rw [target65736]
    exact ⟨move65736, price22678⟩

theorem checked375Local : Checked (Archive.basis 3 375) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row375.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 375 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal375
    (row375.sound (by decide) tags375 terminal375 replay375) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index375.hits (RankThreeLowData.stars 375) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index375.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 375 localChecks id ordered f high


#print axioms checked375Local

end Levine.RankThreeLowCharts.Chart375
