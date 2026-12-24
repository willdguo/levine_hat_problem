import Levine.RankThreeLowCharts.Chart300PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart300PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart300PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart300PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart300PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart300PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart300PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart300PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart300PublishedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0300

namespace Levine.RankThreeLowCharts.Chart300
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 300 0 = 58854 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 300 = 58914 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 300 id < 116067)
    (h : address 300 id < RankThreeLowData.upper 300) :
    moveTest (address 300 id) = true ∧
    let t := target (flat (address 300 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 300 id = address 300 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 58854 = true ∧ _
    rw [target58854]
    exact ⟨move58854, price19271⟩
  · change moveTest 58855 = true ∧ _
    rw [target58855]
    exact ⟨move58855, price19279⟩
  · change moveTest 58856 = true ∧ _
    rw [target58856]
    exact ⟨move58856, price19274⟩
  · change moveTest 58857 = true ∧ _
    rw [target58857]
    exact ⟨move58857, price19270⟩
  · change moveTest 58858 = true ∧ _
    rw [target58858]
    exact ⟨move58858, price19276⟩
  · change moveTest 58859 = true ∧ _
    rw [target58859]
    exact ⟨move58859, price19262⟩
  · change moveTest 58860 = true ∧ _
    rw [target58860]
    exact ⟨move58860, price19287⟩
  · change moveTest 58861 = true ∧ _
    rw [target58861]
    exact ⟨move58861, price19278⟩
  · change moveTest 58862 = true ∧ _
    rw [target58862]
    exact ⟨move58862, price19281⟩
  · change moveTest 58863 = true ∧ _
    rw [target58863]
    exact ⟨move58863, price19277⟩
  · change moveTest 58864 = true ∧ _
    rw [target58864]
    exact ⟨move58864, price19264⟩
  · change moveTest 58865 = true ∧ _
    rw [target58865]
    exact ⟨move58865, price19289⟩
  · change moveTest 58866 = true ∧ _
    rw [target58866]
    exact ⟨move58866, price19274⟩
  · change moveTest 58867 = true ∧ _
    rw [target58867]
    exact ⟨move58867, price19275⟩
  · change moveTest 58868 = true ∧ _
    rw [target58868]
    exact ⟨move58868, price19271⟩
  · change moveTest 58869 = true ∧ _
    rw [target58869]
    exact ⟨move58869, price19276⟩
  · change moveTest 58870 = true ∧ _
    rw [target58870]
    exact ⟨move58870, price19270⟩
  · change moveTest 58871 = true ∧ _
    rw [target58871]
    exact ⟨move58871, price19262⟩
  · change moveTest 58872 = true ∧ _
    rw [target58872]
    exact ⟨move58872, price19287⟩
  · change moveTest 58873 = true ∧ _
    rw [target58873]
    exact ⟨move58873, price19273⟩
  · change moveTest 58874 = true ∧ _
    rw [target58874]
    exact ⟨move58874, price19280⟩
  · change moveTest 58875 = true ∧ _
    rw [target58875]
    exact ⟨move58875, price19272⟩
  · change moveTest 58876 = true ∧ _
    rw [target58876]
    exact ⟨move58876, price19263⟩
  · change moveTest 58877 = true ∧ _
    rw [target58877]
    exact ⟨move58877, price19288⟩
  · change moveTest 58878 = true ∧ _
    rw [target58878]
    exact ⟨move58878, price19273⟩
  · change moveTest 58879 = true ∧ _
    rw [target58879]
    exact ⟨move58879, price19283⟩
  · change moveTest 58880 = true ∧ _
    rw [target58880]
    exact ⟨move58880, price19267⟩
  · change moveTest 58881 = true ∧ _
    rw [target58881]
    exact ⟨move58881, price19275⟩
  · change moveTest 58882 = true ∧ _
    rw [target58882]
    exact ⟨move58882, price19272⟩
  · change moveTest 58883 = true ∧ _
    rw [target58883]
    exact ⟨move58883, price19280⟩
  · change moveTest 58884 = true ∧ _
    rw [target58884]
    exact ⟨move58884, price19263⟩
  · change moveTest 58885 = true ∧ _
    rw [target58885]
    exact ⟨move58885, price19288⟩
  · change moveTest 58886 = true ∧ _
    rw [target58886]
    exact ⟨move58886, price19284⟩
  · change moveTest 58887 = true ∧ _
    rw [target58887]
    exact ⟨move58887, price19268⟩
  · change moveTest 58888 = true ∧ _
    rw [target58888]
    exact ⟨move58888, price19282⟩
  · change moveTest 58889 = true ∧ _
    rw [target58889]
    exact ⟨move58889, price19285⟩
  · change moveTest 58890 = true ∧ _
    rw [target58890]
    exact ⟨move58890, price19265⟩
  · change moveTest 58891 = true ∧ _
    rw [target58891]
    exact ⟨move58891, price19290⟩
  · change moveTest 58892 = true ∧ _
    rw [target58892]
    exact ⟨move58892, price19266⟩
  · change moveTest 58893 = true ∧ _
    rw [target58893]
    exact ⟨move58893, price19269⟩
  · change moveTest 58894 = true ∧ _
    rw [target58894]
    exact ⟨move58894, price19261⟩
  · change moveTest 58895 = true ∧ _
    rw [target58895]
    exact ⟨move58895, price19286⟩
  · change moveTest 58896 = true ∧ _
    rw [target58896]
    exact ⟨move58896, price19278⟩
  · change moveTest 58897 = true ∧ _
    rw [target58897]
    exact ⟨move58897, price19284⟩
  · change moveTest 58898 = true ∧ _
    rw [target58898]
    exact ⟨move58898, price19268⟩
  · change moveTest 58899 = true ∧ _
    rw [target58899]
    exact ⟨move58899, price19279⟩
  · change moveTest 58900 = true ∧ _
    rw [target58900]
    exact ⟨move58900, price19277⟩
  · change moveTest 58901 = true ∧ _
    rw [target58901]
    exact ⟨move58901, price19281⟩
  · change moveTest 58902 = true ∧ _
    rw [target58902]
    exact ⟨move58902, price19264⟩
  · change moveTest 58903 = true ∧ _
    rw [target58903]
    exact ⟨move58903, price19289⟩
  · change moveTest 58904 = true ∧ _
    rw [target58904]
    exact ⟨move58904, price19283⟩
  · change moveTest 58905 = true ∧ _
    rw [target58905]
    exact ⟨move58905, price19267⟩
  · change moveTest 58906 = true ∧ _
    rw [target58906]
    exact ⟨move58906, price19285⟩
  · change moveTest 58907 = true ∧ _
    rw [target58907]
    exact ⟨move58907, price19282⟩
  · change moveTest 58908 = true ∧ _
    rw [target58908]
    exact ⟨move58908, price19265⟩
  · change moveTest 58909 = true ∧ _
    rw [target58909]
    exact ⟨move58909, price19290⟩
  · change moveTest 58910 = true ∧ _
    rw [target58910]
    exact ⟨move58910, price19269⟩
  · change moveTest 58911 = true ∧ _
    rw [target58911]
    exact ⟨move58911, price19266⟩
  · change moveTest 58912 = true ∧ _
    rw [target58912]
    exact ⟨move58912, price19261⟩
  · change moveTest 58913 = true ∧ _
    rw [target58913]
    exact ⟨move58913, price19286⟩

theorem checked300Local : Checked (Archive.basis 3 300) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row300.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 300 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal300
    (row300.sound (by decide) tags300 terminal300 replay300) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index300.hits (RankThreeLowData.stars 300) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index300.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 300 localChecks id ordered f high


#print axioms checked300Local

end Levine.RankThreeLowCharts.Chart300
