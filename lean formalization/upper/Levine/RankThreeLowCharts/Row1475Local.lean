import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves010
import Levine.RankThreeLowCharts.Chart1475PublishedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1475

namespace Levine.RankThreeLowCharts.Chart1475
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1475 0 = 115087 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1475 = 115157 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1475 id < 116067)
    (h : address 1475 id < RankThreeLowData.upper 1475) :
    moveTest (address 1475 id) = true ∧
    let t := target (flat (address 1475 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1475 id = address 1475 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 ∨ id = 67 ∨ id = 68 ∨ id = 69 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 115087 = true ∧ _
    rw [target115087]
    exact ⟨move115087, price50218⟩
  · change moveTest 115088 = true ∧ _
    rw [target115088]
    exact ⟨move115088, price50233⟩
  · change moveTest 115089 = true ∧ _
    rw [target115089]
    exact ⟨move115089, price50237⟩
  · change moveTest 115090 = true ∧ _
    rw [target115090]
    exact ⟨move115090, price50218⟩
  · change moveTest 115091 = true ∧ _
    rw [target115091]
    exact ⟨move115091, price50233⟩
  · change moveTest 115092 = true ∧ _
    rw [target115092]
    exact ⟨move115092, price50237⟩
  · change moveTest 115093 = true ∧ _
    rw [target115093]
    exact ⟨move115093, price50217⟩
  · change moveTest 115094 = true ∧ _
    rw [target115094]
    exact ⟨move115094, price50230⟩
  · change moveTest 115095 = true ∧ _
    rw [target115095]
    exact ⟨move115095, price50219⟩
  · change moveTest 115096 = true ∧ _
    rw [target115096]
    exact ⟨move115096, price50219⟩
  · change moveTest 115097 = true ∧ _
    rw [target115097]
    exact ⟨move115097, price50234⟩
  · change moveTest 115098 = true ∧ _
    rw [target115098]
    exact ⟨move115098, price50234⟩
  · change moveTest 115099 = true ∧ _
    rw [target115099]
    exact ⟨move115099, price50235⟩
  · change moveTest 115100 = true ∧ _
    rw [target115100]
    exact ⟨move115100, price50235⟩
  · change moveTest 115101 = true ∧ _
    rw [target115101]
    exact ⟨move115101, price50244⟩
  · change moveTest 115102 = true ∧ _
    rw [target115102]
    exact ⟨move115102, price50244⟩
  · change moveTest 115103 = true ∧ _
    rw [target115103]
    exact ⟨move115103, price50245⟩
  · change moveTest 115104 = true ∧ _
    rw [target115104]
    exact ⟨move115104, price50245⟩
  · change moveTest 115105 = true ∧ _
    rw [target115105]
    exact ⟨move115105, price50231⟩
  · change moveTest 115106 = true ∧ _
    rw [target115106]
    exact ⟨move115106, price50242⟩
  · change moveTest 115107 = true ∧ _
    rw [target115107]
    exact ⟨move115107, price50232⟩
  · change moveTest 115108 = true ∧ _
    rw [target115108]
    exact ⟨move115108, price50243⟩
  · change moveTest 115109 = true ∧ _
    rw [target115109]
    exact ⟨move115109, price50236⟩
  · change moveTest 115110 = true ∧ _
    rw [target115110]
    exact ⟨move115110, price50236⟩
  · change moveTest 115111 = true ∧ _
    rw [target115111]
    exact ⟨move115111, price50238⟩
  · change moveTest 115112 = true ∧ _
    rw [target115112]
    exact ⟨move115112, price50238⟩
  · change moveTest 115113 = true ∧ _
    rw [target115113]
    exact ⟨move115113, price50239⟩
  · change moveTest 115114 = true ∧ _
    rw [target115114]
    exact ⟨move115114, price50239⟩
  · change moveTest 115115 = true ∧ _
    rw [target115115]
    exact ⟨move115115, price50240⟩
  · change moveTest 115116 = true ∧ _
    rw [target115116]
    exact ⟨move115116, price50240⟩
  · change moveTest 115117 = true ∧ _
    rw [target115117]
    exact ⟨move115117, price50241⟩
  · change moveTest 115118 = true ∧ _
    rw [target115118]
    exact ⟨move115118, price50241⟩
  · change moveTest 115119 = true ∧ _
    rw [target115119]
    exact ⟨move115119, price50247⟩
  · change moveTest 115120 = true ∧ _
    rw [target115120]
    exact ⟨move115120, price50247⟩
  · change moveTest 115121 = true ∧ _
    rw [target115121]
    exact ⟨move115121, price50248⟩
  · change moveTest 115122 = true ∧ _
    rw [target115122]
    exact ⟨move115122, price50248⟩
  · change moveTest 115123 = true ∧ _
    rw [target115123]
    exact ⟨move115123, price50249⟩
  · change moveTest 115124 = true ∧ _
    rw [target115124]
    exact ⟨move115124, price50249⟩
  · change moveTest 115125 = true ∧ _
    rw [target115125]
    exact ⟨move115125, price50250⟩
  · change moveTest 115126 = true ∧ _
    rw [target115126]
    exact ⟨move115126, price50250⟩
  · change moveTest 115127 = true ∧ _
    rw [target115127]
    exact ⟨move115127, price50246⟩
  · change moveTest 115128 = true ∧ _
    rw [target115128]
    exact ⟨move115128, price50246⟩
  · change moveTest 115129 = true ∧ _
    rw [target115129]
    exact ⟨move115129, price50230⟩
  · change moveTest 115130 = true ∧ _
    rw [target115130]
    exact ⟨move115130, price50231⟩
  · change moveTest 115131 = true ∧ _
    rw [target115131]
    exact ⟨move115131, price50242⟩
  · change moveTest 115132 = true ∧ _
    rw [target115132]
    exact ⟨move115132, price50227⟩
  · change moveTest 115133 = true ∧ _
    rw [target115133]
    exact ⟨move115133, price50227⟩
  · change moveTest 115134 = true ∧ _
    rw [target115134]
    exact ⟨move115134, price50228⟩
  · change moveTest 115135 = true ∧ _
    rw [target115135]
    exact ⟨move115135, price50228⟩
  · change moveTest 115136 = true ∧ _
    rw [target115136]
    exact ⟨move115136, price50229⟩
  · change moveTest 115137 = true ∧ _
    rw [target115137]
    exact ⟨move115137, price50229⟩
  · change moveTest 115138 = true ∧ _
    rw [target115138]
    exact ⟨move115138, price50222⟩
  · change moveTest 115139 = true ∧ _
    rw [target115139]
    exact ⟨move115139, price50226⟩
  · change moveTest 115140 = true ∧ _
    rw [target115140]
    exact ⟨move115140, price50222⟩
  · change moveTest 115141 = true ∧ _
    rw [target115141]
    exact ⟨move115141, price50226⟩
  · change moveTest 115142 = true ∧ _
    rw [target115142]
    exact ⟨move115142, price50223⟩
  · change moveTest 115143 = true ∧ _
    rw [target115143]
    exact ⟨move115143, price50223⟩
  · change moveTest 115144 = true ∧ _
    rw [target115144]
    exact ⟨move115144, price50224⟩
  · change moveTest 115145 = true ∧ _
    rw [target115145]
    exact ⟨move115145, price50224⟩
  · change moveTest 115146 = true ∧ _
    rw [target115146]
    exact ⟨move115146, price50221⟩
  · change moveTest 115147 = true ∧ _
    rw [target115147]
    exact ⟨move115147, price50225⟩
  · change moveTest 115148 = true ∧ _
    rw [target115148]
    exact ⟨move115148, price50221⟩
  · change moveTest 115149 = true ∧ _
    rw [target115149]
    exact ⟨move115149, price50225⟩
  · change moveTest 115150 = true ∧ _
    rw [target115150]
    exact ⟨move115150, price50217⟩
  · change moveTest 115151 = true ∧ _
    rw [target115151]
    exact ⟨move115151, price50232⟩
  · change moveTest 115152 = true ∧ _
    rw [target115152]
    exact ⟨move115152, price50243⟩
  · change moveTest 115153 = true ∧ _
    rw [target115153]
    exact ⟨move115153, price50216⟩
  · change moveTest 115154 = true ∧ _
    rw [target115154]
    exact ⟨move115154, price50216⟩
  · change moveTest 115155 = true ∧ _
    rw [target115155]
    exact ⟨move115155, price50220⟩
  · change moveTest 115156 = true ∧ _
    rw [target115156]
    exact ⟨move115156, price50220⟩

theorem checked1475Local : Checked (Archive.basis 3 1475) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1475.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1475 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1475
    (row1475.sound (by decide) tags1475 terminal1475 replay1475) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1475.hits (RankThreeLowData.stars 1475) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1475.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1475 localChecks id ordered f high


#print axioms checked1475Local

end Levine.RankThreeLowCharts.Chart1475
