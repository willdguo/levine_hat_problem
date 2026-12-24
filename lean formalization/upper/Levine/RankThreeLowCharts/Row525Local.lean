import Levine.RankThreeLowCharts.Chart525PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart525PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart525PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart525PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart525PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart525PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart525PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart525PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart525PublishedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0525

namespace Levine.RankThreeLowCharts.Chart525
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 525 0 = 83059 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 525 = 83123 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 525 id < 116067)
    (h : address 525 id < RankThreeLowData.upper 525) :
    moveTest (address 525 id) = true ∧
    let t := target (flat (address 525 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 525 id = address 525 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 83059 = true ∧ _
    rw [target83059]
    exact ⟨move83059, price32307⟩
  · change moveTest 83060 = true ∧ _
    rw [target83060]
    exact ⟨move83060, price32306⟩
  · change moveTest 83061 = true ∧ _
    rw [target83061]
    exact ⟨move83061, price32306⟩
  · change moveTest 83062 = true ∧ _
    rw [target83062]
    exact ⟨move83062, price32307⟩
  · change moveTest 83063 = true ∧ _
    rw [target83063]
    exact ⟨move83063, price32305⟩
  · change moveTest 83064 = true ∧ _
    rw [target83064]
    exact ⟨move83064, price32310⟩
  · change moveTest 83065 = true ∧ _
    rw [target83065]
    exact ⟨move83065, price32311⟩
  · change moveTest 83066 = true ∧ _
    rw [target83066]
    exact ⟨move83066, price32311⟩
  · change moveTest 83067 = true ∧ _
    rw [target83067]
    exact ⟨move83067, price32310⟩
  · change moveTest 83068 = true ∧ _
    rw [target83068]
    exact ⟨move83068, price32305⟩
  · change moveTest 83069 = true ∧ _
    rw [target83069]
    exact ⟨move83069, price32304⟩
  · change moveTest 83070 = true ∧ _
    rw [target83070]
    exact ⟨move83070, price32309⟩
  · change moveTest 83071 = true ∧ _
    rw [target83071]
    exact ⟨move83071, price32290⟩
  · change moveTest 83072 = true ∧ _
    rw [target83072]
    exact ⟨move83072, price32295⟩
  · change moveTest 83073 = true ∧ _
    rw [target83073]
    exact ⟨move83073, price32318⟩
  · change moveTest 83074 = true ∧ _
    rw [target83074]
    exact ⟨move83074, price32312⟩
  · change moveTest 83075 = true ∧ _
    rw [target83075]
    exact ⟨move83075, price32303⟩
  · change moveTest 83076 = true ∧ _
    rw [target83076]
    exact ⟨move83076, price32289⟩
  · change moveTest 83077 = true ∧ _
    rw [target83077]
    exact ⟨move83077, price32294⟩
  · change moveTest 83078 = true ∧ _
    rw [target83078]
    exact ⟨move83078, price32317⟩
  · change moveTest 83079 = true ∧ _
    rw [target83079]
    exact ⟨move83079, price32308⟩
  · change moveTest 83080 = true ∧ _
    rw [target83080]
    exact ⟨move83080, price32303⟩
  · change moveTest 83081 = true ∧ _
    rw [target83081]
    exact ⟨move83081, price32289⟩
  · change moveTest 83082 = true ∧ _
    rw [target83082]
    exact ⟨move83082, price32294⟩
  · change moveTest 83083 = true ∧ _
    rw [target83083]
    exact ⟨move83083, price32317⟩
  · change moveTest 83084 = true ∧ _
    rw [target83084]
    exact ⟨move83084, price32308⟩
  · change moveTest 83085 = true ∧ _
    rw [target83085]
    exact ⟨move83085, price32290⟩
  · change moveTest 83086 = true ∧ _
    rw [target83086]
    exact ⟨move83086, price32295⟩
  · change moveTest 83087 = true ∧ _
    rw [target83087]
    exact ⟨move83087, price32318⟩
  · change moveTest 83088 = true ∧ _
    rw [target83088]
    exact ⟨move83088, price32312⟩
  · change moveTest 83089 = true ∧ _
    rw [target83089]
    exact ⟨move83089, price32309⟩
  · change moveTest 83090 = true ∧ _
    rw [target83090]
    exact ⟨move83090, price32304⟩
  · change moveTest 83091 = true ∧ _
    rw [target83091]
    exact ⟨move83091, price32300⟩
  · change moveTest 83092 = true ∧ _
    rw [target83092]
    exact ⟨move83092, price32299⟩
  · change moveTest 83093 = true ∧ _
    rw [target83093]
    exact ⟨move83093, price32299⟩
  · change moveTest 83094 = true ∧ _
    rw [target83094]
    exact ⟨move83094, price32300⟩
  · change moveTest 83095 = true ∧ _
    rw [target83095]
    exact ⟨move83095, price32298⟩
  · change moveTest 83096 = true ∧ _
    rw [target83096]
    exact ⟨move83096, price32314⟩
  · change moveTest 83097 = true ∧ _
    rw [target83097]
    exact ⟨move83097, price32315⟩
  · change moveTest 83098 = true ∧ _
    rw [target83098]
    exact ⟨move83098, price32315⟩
  · change moveTest 83099 = true ∧ _
    rw [target83099]
    exact ⟨move83099, price32314⟩
  · change moveTest 83100 = true ∧ _
    rw [target83100]
    exact ⟨move83100, price32298⟩
  · change moveTest 83101 = true ∧ _
    rw [target83101]
    exact ⟨move83101, price32297⟩
  · change moveTest 83102 = true ∧ _
    rw [target83102]
    exact ⟨move83102, price32313⟩
  · change moveTest 83103 = true ∧ _
    rw [target83103]
    exact ⟨move83103, price32291⟩
  · change moveTest 83104 = true ∧ _
    rw [target83104]
    exact ⟨move83104, price32293⟩
  · change moveTest 83105 = true ∧ _
    rw [target83105]
    exact ⟨move83105, price32319⟩
  · change moveTest 83106 = true ∧ _
    rw [target83106]
    exact ⟨move83106, price32316⟩
  · change moveTest 83107 = true ∧ _
    rw [target83107]
    exact ⟨move83107, price32296⟩
  · change moveTest 83108 = true ∧ _
    rw [target83108]
    exact ⟨move83108, price32288⟩
  · change moveTest 83109 = true ∧ _
    rw [target83109]
    exact ⟨move83109, price32292⟩
  · change moveTest 83110 = true ∧ _
    rw [target83110]
    exact ⟨move83110, price32301⟩
  · change moveTest 83111 = true ∧ _
    rw [target83111]
    exact ⟨move83111, price32302⟩
  · change moveTest 83112 = true ∧ _
    rw [target83112]
    exact ⟨move83112, price32296⟩
  · change moveTest 83113 = true ∧ _
    rw [target83113]
    exact ⟨move83113, price32288⟩
  · change moveTest 83114 = true ∧ _
    rw [target83114]
    exact ⟨move83114, price32292⟩
  · change moveTest 83115 = true ∧ _
    rw [target83115]
    exact ⟨move83115, price32302⟩
  · change moveTest 83116 = true ∧ _
    rw [target83116]
    exact ⟨move83116, price32301⟩
  · change moveTest 83117 = true ∧ _
    rw [target83117]
    exact ⟨move83117, price32291⟩
  · change moveTest 83118 = true ∧ _
    rw [target83118]
    exact ⟨move83118, price32293⟩
  · change moveTest 83119 = true ∧ _
    rw [target83119]
    exact ⟨move83119, price32316⟩
  · change moveTest 83120 = true ∧ _
    rw [target83120]
    exact ⟨move83120, price32319⟩
  · change moveTest 83121 = true ∧ _
    rw [target83121]
    exact ⟨move83121, price32313⟩
  · change moveTest 83122 = true ∧ _
    rw [target83122]
    exact ⟨move83122, price32297⟩

theorem checked525Local : Checked (Archive.basis 3 525) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row525.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 525 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal525
    (row525.sound (by decide) tags525 terminal525 replay525) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index525.hits (RankThreeLowData.stars 525) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index525.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 525 localChecks id ordered f high


#print axioms checked525Local

end Levine.RankThreeLowCharts.Chart525
