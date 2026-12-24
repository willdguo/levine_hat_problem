import Levine.RankThreeLowCharts.Chart577PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart577PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart577PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart577PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart577PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart577PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart577PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart577PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart577PublishedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0577

namespace Levine.RankThreeLowCharts.Chart577
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 577 0 = 85781 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 577 = 85845 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 577 id < 116067)
    (h : address 577 id < RankThreeLowData.upper 577) :
    moveTest (address 577 id) = true ∧
    let t := target (flat (address 577 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 577 id = address 577 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 85781 = true ∧ _
    rw [target85781]
    exact ⟨move85781, price34577⟩
  · change moveTest 85782 = true ∧ _
    rw [target85782]
    exact ⟨move85782, price34577⟩
  · change moveTest 85783 = true ∧ _
    rw [target85783]
    exact ⟨move85783, price34559⟩
  · change moveTest 85784 = true ∧ _
    rw [target85784]
    exact ⟨move85784, price34559⟩
  · change moveTest 85785 = true ∧ _
    rw [target85785]
    exact ⟨move85785, price34586⟩
  · change moveTest 85786 = true ∧ _
    rw [target85786]
    exact ⟨move85786, price34586⟩
  · change moveTest 85787 = true ∧ _
    rw [target85787]
    exact ⟨move85787, price34576⟩
  · change moveTest 85788 = true ∧ _
    rw [target85788]
    exact ⟨move85788, price34576⟩
  · change moveTest 85789 = true ∧ _
    rw [target85789]
    exact ⟨move85789, price34563⟩
  · change moveTest 85790 = true ∧ _
    rw [target85790]
    exact ⟨move85790, price34575⟩
  · change moveTest 85791 = true ∧ _
    rw [target85791]
    exact ⟨move85791, price34574⟩
  · change moveTest 85792 = true ∧ _
    rw [target85792]
    exact ⟨move85792, price34573⟩
  · change moveTest 85793 = true ∧ _
    rw [target85793]
    exact ⟨move85793, price34584⟩
  · change moveTest 85794 = true ∧ _
    rw [target85794]
    exact ⟨move85794, price34590⟩
  · change moveTest 85795 = true ∧ _
    rw [target85795]
    exact ⟨move85795, price34585⟩
  · change moveTest 85796 = true ∧ _
    rw [target85796]
    exact ⟨move85796, price34560⟩
  · change moveTest 85797 = true ∧ _
    rw [target85797]
    exact ⟨move85797, price34589⟩
  · change moveTest 85798 = true ∧ _
    rw [target85798]
    exact ⟨move85798, price34566⟩
  · change moveTest 85799 = true ∧ _
    rw [target85799]
    exact ⟨move85799, price34567⟩
  · change moveTest 85800 = true ∧ _
    rw [target85800]
    exact ⟨move85800, price34579⟩
  · change moveTest 85801 = true ∧ _
    rw [target85801]
    exact ⟨move85801, price34580⟩
  · change moveTest 85802 = true ∧ _
    rw [target85802]
    exact ⟨move85802, price34578⟩
  · change moveTest 85803 = true ∧ _
    rw [target85803]
    exact ⟨move85803, price34573⟩
  · change moveTest 85804 = true ∧ _
    rw [target85804]
    exact ⟨move85804, price34563⟩
  · change moveTest 85805 = true ∧ _
    rw [target85805]
    exact ⟨move85805, price34574⟩
  · change moveTest 85806 = true ∧ _
    rw [target85806]
    exact ⟨move85806, price34575⟩
  · change moveTest 85807 = true ∧ _
    rw [target85807]
    exact ⟨move85807, price34589⟩
  · change moveTest 85808 = true ∧ _
    rw [target85808]
    exact ⟨move85808, price34560⟩
  · change moveTest 85809 = true ∧ _
    rw [target85809]
    exact ⟨move85809, price34585⟩
  · change moveTest 85810 = true ∧ _
    rw [target85810]
    exact ⟨move85810, price34590⟩
  · change moveTest 85811 = true ∧ _
    rw [target85811]
    exact ⟨move85811, price34567⟩
  · change moveTest 85812 = true ∧ _
    rw [target85812]
    exact ⟨move85812, price34580⟩
  · change moveTest 85813 = true ∧ _
    rw [target85813]
    exact ⟨move85813, price34584⟩
  · change moveTest 85814 = true ∧ _
    rw [target85814]
    exact ⟨move85814, price34566⟩
  · change moveTest 85815 = true ∧ _
    rw [target85815]
    exact ⟨move85815, price34579⟩
  · change moveTest 85816 = true ∧ _
    rw [target85816]
    exact ⟨move85816, price34578⟩
  · change moveTest 85817 = true ∧ _
    rw [target85817]
    exact ⟨move85817, price34564⟩
  · change moveTest 85818 = true ∧ _
    rw [target85818]
    exact ⟨move85818, price34588⟩
  · change moveTest 85819 = true ∧ _
    rw [target85819]
    exact ⟨move85819, price34582⟩
  · change moveTest 85820 = true ∧ _
    rw [target85820]
    exact ⟨move85820, price34565⟩
  · change moveTest 85821 = true ∧ _
    rw [target85821]
    exact ⟨move85821, price34587⟩
  · change moveTest 85822 = true ∧ _
    rw [target85822]
    exact ⟨move85822, price34583⟩
  · change moveTest 85823 = true ∧ _
    rw [target85823]
    exact ⟨move85823, price34581⟩
  · change moveTest 85824 = true ∧ _
    rw [target85824]
    exact ⟨move85824, price34562⟩
  · change moveTest 85825 = true ∧ _
    rw [target85825]
    exact ⟨move85825, price34561⟩
  · change moveTest 85826 = true ∧ _
    rw [target85826]
    exact ⟨move85826, price34581⟩
  · change moveTest 85827 = true ∧ _
    rw [target85827]
    exact ⟨move85827, price34565⟩
  · change moveTest 85828 = true ∧ _
    rw [target85828]
    exact ⟨move85828, price34583⟩
  · change moveTest 85829 = true ∧ _
    rw [target85829]
    exact ⟨move85829, price34587⟩
  · change moveTest 85830 = true ∧ _
    rw [target85830]
    exact ⟨move85830, price34564⟩
  · change moveTest 85831 = true ∧ _
    rw [target85831]
    exact ⟨move85831, price34582⟩
  · change moveTest 85832 = true ∧ _
    rw [target85832]
    exact ⟨move85832, price34588⟩
  · change moveTest 85833 = true ∧ _
    rw [target85833]
    exact ⟨move85833, price34561⟩
  · change moveTest 85834 = true ∧ _
    rw [target85834]
    exact ⟨move85834, price34562⟩
  · change moveTest 85835 = true ∧ _
    rw [target85835]
    exact ⟨move85835, price34572⟩
  · change moveTest 85836 = true ∧ _
    rw [target85836]
    exact ⟨move85836, price34568⟩
  · change moveTest 85837 = true ∧ _
    rw [target85837]
    exact ⟨move85837, price34568⟩
  · change moveTest 85838 = true ∧ _
    rw [target85838]
    exact ⟨move85838, price34572⟩
  · change moveTest 85839 = true ∧ _
    rw [target85839]
    exact ⟨move85839, price34571⟩
  · change moveTest 85840 = true ∧ _
    rw [target85840]
    exact ⟨move85840, price34570⟩
  · change moveTest 85841 = true ∧ _
    rw [target85841]
    exact ⟨move85841, price34569⟩
  · change moveTest 85842 = true ∧ _
    rw [target85842]
    exact ⟨move85842, price34569⟩
  · change moveTest 85843 = true ∧ _
    rw [target85843]
    exact ⟨move85843, price34570⟩
  · change moveTest 85844 = true ∧ _
    rw [target85844]
    exact ⟨move85844, price34571⟩

theorem checked577Local : Checked (Archive.basis 3 577) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row577.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 577 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal577
    (row577.sound (by decide) tags577 terminal577 replay577) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index577.hits (RankThreeLowData.stars 577) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index577.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 577 localChecks id ordered f high


#print axioms checked577Local

end Levine.RankThreeLowCharts.Chart577
