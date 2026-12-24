import Levine.RankThreeLowCharts.Chart971PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart971PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart971PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart971PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart971PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart971PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart971PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves010
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves011
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves012
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves013
import Levine.RankThreeLowCharts.Chart971PublishedShards.Moves014
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0971

namespace Levine.RankThreeLowCharts.Chart971
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 971 0 = 101794 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 971 = 101880 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 971 id < 116067)
    (h : address 971 id < RankThreeLowData.upper 971) :
    moveTest (address 971 id) = true ∧
    let t := target (flat (address 971 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 971 id = address 971 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 ∨ id = 67 ∨ id = 68 ∨ id = 69 ∨ id = 70 ∨ id = 71 ∨ id = 72 ∨ id = 73 ∨ id = 74 ∨ id = 75 ∨ id = 76 ∨ id = 77 ∨ id = 78 ∨ id = 79 ∨ id = 80 ∨ id = 81 ∨ id = 82 ∨ id = 83 ∨ id = 84 ∨ id = 85 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 101794 = true ∧ _
    rw [target101794]
    exact ⟨move101794, price43939⟩
  · change moveTest 101795 = true ∧ _
    rw [target101795]
    exact ⟨move101795, price43950⟩
  · change moveTest 101796 = true ∧ _
    rw [target101796]
    exact ⟨move101796, price43940⟩
  · change moveTest 101797 = true ∧ _
    rw [target101797]
    exact ⟨move101797, price43934⟩
  · change moveTest 101798 = true ∧ _
    rw [target101798]
    exact ⟨move101798, price43950⟩
  · change moveTest 101799 = true ∧ _
    rw [target101799]
    exact ⟨move101799, price43933⟩
  · change moveTest 101800 = true ∧ _
    rw [target101800]
    exact ⟨move101800, price43940⟩
  · change moveTest 101801 = true ∧ _
    rw [target101801]
    exact ⟨move101801, price43934⟩
  · change moveTest 101802 = true ∧ _
    rw [target101802]
    exact ⟨move101802, price43933⟩
  · change moveTest 101803 = true ∧ _
    rw [target101803]
    exact ⟨move101803, price43939⟩
  · change moveTest 101804 = true ∧ _
    rw [target101804]
    exact ⟨move101804, price43955⟩
  · change moveTest 101805 = true ∧ _
    rw [target101805]
    exact ⟨move101805, price43958⟩
  · change moveTest 101806 = true ∧ _
    rw [target101806]
    exact ⟨move101806, price43941⟩
  · change moveTest 101807 = true ∧ _
    rw [target101807]
    exact ⟨move101807, price43957⟩
  · change moveTest 101808 = true ∧ _
    rw [target101808]
    exact ⟨move101808, price43957⟩
  · change moveTest 101809 = true ∧ _
    rw [target101809]
    exact ⟨move101809, price43942⟩
  · change moveTest 101810 = true ∧ _
    rw [target101810]
    exact ⟨move101810, price43942⟩
  · change moveTest 101811 = true ∧ _
    rw [target101811]
    exact ⟨move101811, price43951⟩
  · change moveTest 101812 = true ∧ _
    rw [target101812]
    exact ⟨move101812, price43939⟩
  · change moveTest 101813 = true ∧ _
    rw [target101813]
    exact ⟨move101813, price43934⟩
  · change moveTest 101814 = true ∧ _
    rw [target101814]
    exact ⟨move101814, price43950⟩
  · change moveTest 101815 = true ∧ _
    rw [target101815]
    exact ⟨move101815, price43933⟩
  · change moveTest 101816 = true ∧ _
    rw [target101816]
    exact ⟨move101816, price43940⟩
  · change moveTest 101817 = true ∧ _
    rw [target101817]
    exact ⟨move101817, price43954⟩
  · change moveTest 101818 = true ∧ _
    rw [target101818]
    exact ⟨move101818, price43946⟩
  · change moveTest 101819 = true ∧ _
    rw [target101819]
    exact ⟨move101819, price43947⟩
  · change moveTest 101820 = true ∧ _
    rw [target101820]
    exact ⟨move101820, price43953⟩
  · change moveTest 101821 = true ∧ _
    rw [target101821]
    exact ⟨move101821, price43935⟩
  · change moveTest 101822 = true ∧ _
    rw [target101822]
    exact ⟨move101822, price43943⟩
  · change moveTest 101823 = true ∧ _
    rw [target101823]
    exact ⟨move101823, price43952⟩
  · change moveTest 101824 = true ∧ _
    rw [target101824]
    exact ⟨move101824, price43945⟩
  · change moveTest 101825 = true ∧ _
    rw [target101825]
    exact ⟨move101825, price43948⟩
  · change moveTest 101826 = true ∧ _
    rw [target101826]
    exact ⟨move101826, price43956⟩
  · change moveTest 101827 = true ∧ _
    rw [target101827]
    exact ⟨move101827, price43945⟩
  · change moveTest 101828 = true ∧ _
    rw [target101828]
    exact ⟨move101828, price43949⟩
  · change moveTest 101829 = true ∧ _
    rw [target101829]
    exact ⟨move101829, price43951⟩
  · change moveTest 101830 = true ∧ _
    rw [target101830]
    exact ⟨move101830, price43936⟩
  · change moveTest 101831 = true ∧ _
    rw [target101831]
    exact ⟨move101831, price43944⟩
  · change moveTest 101832 = true ∧ _
    rw [target101832]
    exact ⟨move101832, price43955⟩
  · change moveTest 101833 = true ∧ _
    rw [target101833]
    exact ⟨move101833, price43936⟩
  · change moveTest 101834 = true ∧ _
    rw [target101834]
    exact ⟨move101834, price43937⟩
  · change moveTest 101835 = true ∧ _
    rw [target101835]
    exact ⟨move101835, price43956⟩
  · change moveTest 101836 = true ∧ _
    rw [target101836]
    exact ⟨move101836, price43952⟩
  · change moveTest 101837 = true ∧ _
    rw [target101837]
    exact ⟨move101837, price43949⟩
  · change moveTest 101838 = true ∧ _
    rw [target101838]
    exact ⟨move101838, price43937⟩
  · change moveTest 101839 = true ∧ _
    rw [target101839]
    exact ⟨move101839, price43938⟩
  · change moveTest 101840 = true ∧ _
    rw [target101840]
    exact ⟨move101840, price43948⟩
  · change moveTest 101841 = true ∧ _
    rw [target101841]
    exact ⟨move101841, price43944⟩
  · change moveTest 101842 = true ∧ _
    rw [target101842]
    exact ⟨move101842, price43955⟩
  · change moveTest 101843 = true ∧ _
    rw [target101843]
    exact ⟨move101843, price43957⟩
  · change moveTest 101844 = true ∧ _
    rw [target101844]
    exact ⟨move101844, price43957⟩
  · change moveTest 101845 = true ∧ _
    rw [target101845]
    exact ⟨move101845, price43942⟩
  · change moveTest 101846 = true ∧ _
    rw [target101846]
    exact ⟨move101846, price43942⟩
  · change moveTest 101847 = true ∧ _
    rw [target101847]
    exact ⟨move101847, price43958⟩
  · change moveTest 101848 = true ∧ _
    rw [target101848]
    exact ⟨move101848, price43941⟩
  · change moveTest 101849 = true ∧ _
    rw [target101849]
    exact ⟨move101849, price43951⟩
  · change moveTest 101850 = true ∧ _
    rw [target101850]
    exact ⟨move101850, price43953⟩
  · change moveTest 101851 = true ∧ _
    rw [target101851]
    exact ⟨move101851, price43950⟩
  · change moveTest 101852 = true ∧ _
    rw [target101852]
    exact ⟨move101852, price43940⟩
  · change moveTest 101853 = true ∧ _
    rw [target101853]
    exact ⟨move101853, price43934⟩
  · change moveTest 101854 = true ∧ _
    rw [target101854]
    exact ⟨move101854, price43933⟩
  · change moveTest 101855 = true ∧ _
    rw [target101855]
    exact ⟨move101855, price43939⟩
  · change moveTest 101856 = true ∧ _
    rw [target101856]
    exact ⟨move101856, price43952⟩
  · change moveTest 101857 = true ∧ _
    rw [target101857]
    exact ⟨move101857, price43945⟩
  · change moveTest 101858 = true ∧ _
    rw [target101858]
    exact ⟨move101858, price43948⟩
  · change moveTest 101859 = true ∧ _
    rw [target101859]
    exact ⟨move101859, price43956⟩
  · change moveTest 101860 = true ∧ _
    rw [target101860]
    exact ⟨move101860, price43945⟩
  · change moveTest 101861 = true ∧ _
    rw [target101861]
    exact ⟨move101861, price43949⟩
  · change moveTest 101862 = true ∧ _
    rw [target101862]
    exact ⟨move101862, price43951⟩
  · change moveTest 101863 = true ∧ _
    rw [target101863]
    exact ⟨move101863, price43936⟩
  · change moveTest 101864 = true ∧ _
    rw [target101864]
    exact ⟨move101864, price43944⟩
  · change moveTest 101865 = true ∧ _
    rw [target101865]
    exact ⟨move101865, price43955⟩
  · change moveTest 101866 = true ∧ _
    rw [target101866]
    exact ⟨move101866, price43936⟩
  · change moveTest 101867 = true ∧ _
    rw [target101867]
    exact ⟨move101867, price43937⟩
  · change moveTest 101868 = true ∧ _
    rw [target101868]
    exact ⟨move101868, price43946⟩
  · change moveTest 101869 = true ∧ _
    rw [target101869]
    exact ⟨move101869, price43935⟩
  · change moveTest 101870 = true ∧ _
    rw [target101870]
    exact ⟨move101870, price43938⟩
  · change moveTest 101871 = true ∧ _
    rw [target101871]
    exact ⟨move101871, price43956⟩
  · change moveTest 101872 = true ∧ _
    rw [target101872]
    exact ⟨move101872, price43952⟩
  · change moveTest 101873 = true ∧ _
    rw [target101873]
    exact ⟨move101873, price43954⟩
  · change moveTest 101874 = true ∧ _
    rw [target101874]
    exact ⟨move101874, price43949⟩
  · change moveTest 101875 = true ∧ _
    rw [target101875]
    exact ⟨move101875, price43937⟩
  · change moveTest 101876 = true ∧ _
    rw [target101876]
    exact ⟨move101876, price43947⟩
  · change moveTest 101877 = true ∧ _
    rw [target101877]
    exact ⟨move101877, price43943⟩
  · change moveTest 101878 = true ∧ _
    rw [target101878]
    exact ⟨move101878, price43948⟩
  · change moveTest 101879 = true ∧ _
    rw [target101879]
    exact ⟨move101879, price43944⟩

theorem checked971Local : Checked (Archive.basis 3 971) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row971.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 971 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal971
    (row971.sound (by decide) tags971 terminal971 replay971) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index971.hits (RankThreeLowData.stars 971) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index971.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 971 localChecks id ordered f high


#print axioms checked971Local

end Levine.RankThreeLowCharts.Chart971
