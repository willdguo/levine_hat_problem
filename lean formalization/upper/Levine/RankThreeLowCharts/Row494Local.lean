import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart494PublishedShards.Prices009
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves010
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves011
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves012
import Levine.RankThreeLowCharts.Chart494PublishedShards.Moves013
import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0494

namespace Levine.RankThreeLowCharts.Chart494
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 494 0 = 78714 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 494 = 78794 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 494 id < 116067)
    (h : address 494 id < RankThreeLowData.upper 494) :
    moveTest (address 494 id) = true ∧
    let t := target (flat (address 494 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 494 id = address 494 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 ∨ id = 67 ∨ id = 68 ∨ id = 69 ∨ id = 70 ∨ id = 71 ∨ id = 72 ∨ id = 73 ∨ id = 74 ∨ id = 75 ∨ id = 76 ∨ id = 77 ∨ id = 78 ∨ id = 79 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 78714 = true ∧ _
    rw [target78714]
    exact ⟨move78714, price30137, caps30137⟩
  · change moveTest 78715 = true ∧ _
    rw [target78715]
    exact ⟨move78715, price30135, caps30135⟩
  · change moveTest 78716 = true ∧ _
    rw [target78716]
    exact ⟨move78716, price30136, caps30136⟩
  · change moveTest 78717 = true ∧ _
    rw [target78717]
    exact ⟨move78717, price30134, caps30134⟩
  · change moveTest 78718 = true ∧ _
    rw [target78718]
    exact ⟨move78718, price30128, caps30128⟩
  · change moveTest 78719 = true ∧ _
    rw [target78719]
    exact ⟨move78719, price30131, caps30131⟩
  · change moveTest 78720 = true ∧ _
    rw [target78720]
    exact ⟨move78720, price30134, caps30134⟩
  · change moveTest 78721 = true ∧ _
    rw [target78721]
    exact ⟨move78721, price30135, caps30135⟩
  · change moveTest 78722 = true ∧ _
    rw [target78722]
    exact ⟨move78722, price30130, caps30130⟩
  · change moveTest 78723 = true ∧ _
    rw [target78723]
    exact ⟨move78723, price30129, caps30129⟩
  · change moveTest 78724 = true ∧ _
    rw [target78724]
    exact ⟨move78724, price30133, caps30133⟩
  · change moveTest 78725 = true ∧ _
    rw [target78725]
    exact ⟨move78725, price30136, caps30136⟩
  · change moveTest 78726 = true ∧ _
    rw [target78726]
    exact ⟨move78726, price30137, caps30137⟩
  · change moveTest 78727 = true ∧ _
    rw [target78727]
    exact ⟨move78727, price30132, caps30132⟩
  · change moveTest 78728 = true ∧ _
    rw [target78728]
    exact ⟨move78728, price30135, caps30135⟩
  · change moveTest 78729 = true ∧ _
    rw [target78729]
    exact ⟨move78729, price30137, caps30137⟩
  · change moveTest 78730 = true ∧ _
    rw [target78730]
    exact ⟨move78730, price30134, caps30134⟩
  · change moveTest 78731 = true ∧ _
    rw [target78731]
    exact ⟨move78731, price30130, caps30130⟩
  · change moveTest 78732 = true ∧ _
    rw [target78732]
    exact ⟨move78732, price30131, caps30131⟩
  · change moveTest 78733 = true ∧ _
    rw [target78733]
    exact ⟨move78733, price30132, caps30132⟩
  · change moveTest 78734 = true ∧ _
    rw [target78734]
    exact ⟨move78734, price30133, caps30133⟩
  · change moveTest 78735 = true ∧ _
    rw [target78735]
    exact ⟨move78735, price30136, caps30136⟩
  · change moveTest 78736 = true ∧ _
    rw [target78736]
    exact ⟨move78736, price30128, caps30128⟩
  · change moveTest 78737 = true ∧ _
    rw [target78737]
    exact ⟨move78737, price30130, caps30130⟩
  · change moveTest 78738 = true ∧ _
    rw [target78738]
    exact ⟨move78738, price30135, caps30135⟩
  · change moveTest 78739 = true ∧ _
    rw [target78739]
    exact ⟨move78739, price30134, caps30134⟩
  · change moveTest 78740 = true ∧ _
    rw [target78740]
    exact ⟨move78740, price30131, caps30131⟩
  · change moveTest 78741 = true ∧ _
    rw [target78741]
    exact ⟨move78741, price30129, caps30129⟩
  · change moveTest 78742 = true ∧ _
    rw [target78742]
    exact ⟨move78742, price30132, caps30132⟩
  · change moveTest 78743 = true ∧ _
    rw [target78743]
    exact ⟨move78743, price30137, caps30137⟩
  · change moveTest 78744 = true ∧ _
    rw [target78744]
    exact ⟨move78744, price30136, caps30136⟩
  · change moveTest 78745 = true ∧ _
    rw [target78745]
    exact ⟨move78745, price30133, caps30133⟩
  · change moveTest 78746 = true ∧ _
    rw [target78746]
    exact ⟨move78746, price30130, caps30130⟩
  · change moveTest 78747 = true ∧ _
    rw [target78747]
    exact ⟨move78747, price30132, caps30132⟩
  · change moveTest 78748 = true ∧ _
    rw [target78748]
    exact ⟨move78748, price30131, caps30131⟩
  · change moveTest 78749 = true ∧ _
    rw [target78749]
    exact ⟨move78749, price30135, caps30135⟩
  · change moveTest 78750 = true ∧ _
    rw [target78750]
    exact ⟨move78750, price30134, caps30134⟩
  · change moveTest 78751 = true ∧ _
    rw [target78751]
    exact ⟨move78751, price30137, caps30137⟩
  · change moveTest 78752 = true ∧ _
    rw [target78752]
    exact ⟨move78752, price30136, caps30136⟩
  · change moveTest 78753 = true ∧ _
    rw [target78753]
    exact ⟨move78753, price30133, caps30133⟩
  · change moveTest 78754 = true ∧ _
    rw [target78754]
    exact ⟨move78754, price30129, caps30129⟩
  · change moveTest 78755 = true ∧ _
    rw [target78755]
    exact ⟨move78755, price30133, caps30133⟩
  · change moveTest 78756 = true ∧ _
    rw [target78756]
    exact ⟨move78756, price30136, caps30136⟩
  · change moveTest 78757 = true ∧ _
    rw [target78757]
    exact ⟨move78757, price30128, caps30128⟩
  · change moveTest 78758 = true ∧ _
    rw [target78758]
    exact ⟨move78758, price30131, caps30131⟩
  · change moveTest 78759 = true ∧ _
    rw [target78759]
    exact ⟨move78759, price30134, caps30134⟩
  · change moveTest 78760 = true ∧ _
    rw [target78760]
    exact ⟨move78760, price30129, caps30129⟩
  · change moveTest 78761 = true ∧ _
    rw [target78761]
    exact ⟨move78761, price30132, caps30132⟩
  · change moveTest 78762 = true ∧ _
    rw [target78762]
    exact ⟨move78762, price30137, caps30137⟩
  · change moveTest 78763 = true ∧ _
    rw [target78763]
    exact ⟨move78763, price30128, caps30128⟩
  · change moveTest 78764 = true ∧ _
    rw [target78764]
    exact ⟨move78764, price30130, caps30130⟩
  · change moveTest 78765 = true ∧ _
    rw [target78765]
    exact ⟨move78765, price30135, caps30135⟩
  · change moveTest 78766 = true ∧ _
    rw [target78766]
    exact ⟨move78766, price30128, caps30128⟩
  · change moveTest 78767 = true ∧ _
    rw [target78767]
    exact ⟨move78767, price30134, caps30134⟩
  · change moveTest 78768 = true ∧ _
    rw [target78768]
    exact ⟨move78768, price30131, caps30131⟩
  · change moveTest 78769 = true ∧ _
    rw [target78769]
    exact ⟨move78769, price30131, caps30131⟩
  · change moveTest 78770 = true ∧ _
    rw [target78770]
    exact ⟨move78770, price30130, caps30130⟩
  · change moveTest 78771 = true ∧ _
    rw [target78771]
    exact ⟨move78771, price30133, caps30133⟩
  · change moveTest 78772 = true ∧ _
    rw [target78772]
    exact ⟨move78772, price30132, caps30132⟩
  · change moveTest 78773 = true ∧ _
    rw [target78773]
    exact ⟨move78773, price30129, caps30129⟩
  · change moveTest 78774 = true ∧ _
    rw [target78774]
    exact ⟨move78774, price30136, caps30136⟩
  · change moveTest 78775 = true ∧ _
    rw [target78775]
    exact ⟨move78775, price30133, caps30133⟩
  · change moveTest 78776 = true ∧ _
    rw [target78776]
    exact ⟨move78776, price30128, caps30128⟩
  · change moveTest 78777 = true ∧ _
    rw [target78777]
    exact ⟨move78777, price30135, caps30135⟩
  · change moveTest 78778 = true ∧ _
    rw [target78778]
    exact ⟨move78778, price30130, caps30130⟩
  · change moveTest 78779 = true ∧ _
    rw [target78779]
    exact ⟨move78779, price30128, caps30128⟩
  · change moveTest 78780 = true ∧ _
    rw [target78780]
    exact ⟨move78780, price30128, caps30128⟩
  · change moveTest 78781 = true ∧ _
    rw [target78781]
    exact ⟨move78781, price30129, caps30129⟩
  · change moveTest 78782 = true ∧ _
    rw [target78782]
    exact ⟨move78782, price30129, caps30129⟩
  · change moveTest 78783 = true ∧ _
    rw [target78783]
    exact ⟨move78783, price30129, caps30129⟩
  · change moveTest 78784 = true ∧ _
    rw [target78784]
    exact ⟨move78784, price30137, caps30137⟩
  · change moveTest 78785 = true ∧ _
    rw [target78785]
    exact ⟨move78785, price30132, caps30132⟩
  · change moveTest 78786 = true ∧ _
    rw [target78786]
    exact ⟨move78786, price30134, caps30134⟩
  · change moveTest 78787 = true ∧ _
    rw [target78787]
    exact ⟨move78787, price30135, caps30135⟩
  · change moveTest 78788 = true ∧ _
    rw [target78788]
    exact ⟨move78788, price30136, caps30136⟩
  · change moveTest 78789 = true ∧ _
    rw [target78789]
    exact ⟨move78789, price30137, caps30137⟩
  · change moveTest 78790 = true ∧ _
    rw [target78790]
    exact ⟨move78790, price30132, caps30132⟩
  · change moveTest 78791 = true ∧ _
    rw [target78791]
    exact ⟨move78791, price30130, caps30130⟩
  · change moveTest 78792 = true ∧ _
    rw [target78792]
    exact ⟨move78792, price30133, caps30133⟩
  · change moveTest 78793 = true ∧ _
    rw [target78793]
    exact ⟨move78793, price30131, caps30131⟩

theorem checked494Local : Checked (Archive.basis 3 494) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row494.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 494 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal494
    (row494.sound (by decide) tags494 terminal494 replay494) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index494.hits (RankThreeLowData.stars 494) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index494.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 494 localChecks id ordered f high


#print axioms checked494Local

end Levine.RankThreeLowCharts.Chart494
