import Levine.RankThreeLowCharts.Chart526PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart526PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart526PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart526PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart526PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart526PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart526PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart526PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart526PublishedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0526

namespace Levine.RankThreeLowCharts.Chart526
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 526 0 = 83123 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 526 = 83185 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 526 id < 116067)
    (h : address 526 id < RankThreeLowData.upper 526) :
    moveTest (address 526 id) = true ∧
    let t := target (flat (address 526 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 526 id = address 526 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 83123 = true ∧ _
    rw [target83123]
    exact ⟨move83123, price32328⟩
  · change moveTest 83124 = true ∧ _
    rw [target83124]
    exact ⟨move83124, price32330⟩
  · change moveTest 83125 = true ∧ _
    rw [target83125]
    exact ⟨move83125, price32331⟩
  · change moveTest 83126 = true ∧ _
    rw [target83126]
    exact ⟨move83126, price32333⟩
  · change moveTest 83127 = true ∧ _
    rw [target83127]
    exact ⟨move83127, price32345⟩
  · change moveTest 83128 = true ∧ _
    rw [target83128]
    exact ⟨move83128, price32344⟩
  · change moveTest 83129 = true ∧ _
    rw [target83129]
    exact ⟨move83129, price32341⟩
  · change moveTest 83130 = true ∧ _
    rw [target83130]
    exact ⟨move83130, price32329⟩
  · change moveTest 83131 = true ∧ _
    rw [target83131]
    exact ⟨move83131, price32340⟩
  · change moveTest 83132 = true ∧ _
    rw [target83132]
    exact ⟨move83132, price32332⟩
  · change moveTest 83133 = true ∧ _
    rw [target83133]
    exact ⟨move83133, price32346⟩
  · change moveTest 83134 = true ∧ _
    rw [target83134]
    exact ⟨move83134, price32343⟩
  · change moveTest 83135 = true ∧ _
    rw [target83135]
    exact ⟨move83135, price32328⟩
  · change moveTest 83136 = true ∧ _
    rw [target83136]
    exact ⟨move83136, price32330⟩
  · change moveTest 83137 = true ∧ _
    rw [target83137]
    exact ⟨move83137, price32329⟩
  · change moveTest 83138 = true ∧ _
    rw [target83138]
    exact ⟨move83138, price32332⟩
  · change moveTest 83139 = true ∧ _
    rw [target83139]
    exact ⟨move83139, price32340⟩
  · change moveTest 83140 = true ∧ _
    rw [target83140]
    exact ⟨move83140, price32343⟩
  · change moveTest 83141 = true ∧ _
    rw [target83141]
    exact ⟨move83141, price32346⟩
  · change moveTest 83142 = true ∧ _
    rw [target83142]
    exact ⟨move83142, price32331⟩
  · change moveTest 83143 = true ∧ _
    rw [target83143]
    exact ⟨move83143, price32333⟩
  · change moveTest 83144 = true ∧ _
    rw [target83144]
    exact ⟨move83144, price32344⟩
  · change moveTest 83145 = true ∧ _
    rw [target83145]
    exact ⟨move83145, price32345⟩
  · change moveTest 83146 = true ∧ _
    rw [target83146]
    exact ⟨move83146, price32341⟩
  · change moveTest 83147 = true ∧ _
    rw [target83147]
    exact ⟨move83147, price32323⟩
  · change moveTest 83148 = true ∧ _
    rw [target83148]
    exact ⟨move83148, price32321⟩
  · change moveTest 83149 = true ∧ _
    rw [target83149]
    exact ⟨move83149, price32326⟩
  · change moveTest 83150 = true ∧ _
    rw [target83150]
    exact ⟨move83150, price32350⟩
  · change moveTest 83151 = true ∧ _
    rw [target83151]
    exact ⟨move83151, price32338⟩
  · change moveTest 83152 = true ∧ _
    rw [target83152]
    exact ⟨move83152, price32327⟩
  · change moveTest 83153 = true ∧ _
    rw [target83153]
    exact ⟨move83153, price32349⟩
  · change moveTest 83154 = true ∧ _
    rw [target83154]
    exact ⟨move83154, price32339⟩
  · change moveTest 83155 = true ∧ _
    rw [target83155]
    exact ⟨move83155, price32335⟩
  · change moveTest 83156 = true ∧ _
    rw [target83156]
    exact ⟨move83156, price32321⟩
  · change moveTest 83157 = true ∧ _
    rw [target83157]
    exact ⟨move83157, price32323⟩
  · change moveTest 83158 = true ∧ _
    rw [target83158]
    exact ⟨move83158, price32335⟩
  · change moveTest 83159 = true ∧ _
    rw [target83159]
    exact ⟨move83159, price32327⟩
  · change moveTest 83160 = true ∧ _
    rw [target83160]
    exact ⟨move83160, price32339⟩
  · change moveTest 83161 = true ∧ _
    rw [target83161]
    exact ⟨move83161, price32349⟩
  · change moveTest 83162 = true ∧ _
    rw [target83162]
    exact ⟨move83162, price32326⟩
  · change moveTest 83163 = true ∧ _
    rw [target83163]
    exact ⟨move83163, price32338⟩
  · change moveTest 83164 = true ∧ _
    rw [target83164]
    exact ⟨move83164, price32350⟩
  · change moveTest 83165 = true ∧ _
    rw [target83165]
    exact ⟨move83165, price32320⟩
  · change moveTest 83166 = true ∧ _
    rw [target83166]
    exact ⟨move83166, price32334⟩
  · change moveTest 83167 = true ∧ _
    rw [target83167]
    exact ⟨move83167, price32325⟩
  · change moveTest 83168 = true ∧ _
    rw [target83168]
    exact ⟨move83168, price32337⟩
  · change moveTest 83169 = true ∧ _
    rw [target83169]
    exact ⟨move83169, price32347⟩
  · change moveTest 83170 = true ∧ _
    rw [target83170]
    exact ⟨move83170, price32320⟩
  · change moveTest 83171 = true ∧ _
    rw [target83171]
    exact ⟨move83171, price32325⟩
  · change moveTest 83172 = true ∧ _
    rw [target83172]
    exact ⟨move83172, price32347⟩
  · change moveTest 83173 = true ∧ _
    rw [target83173]
    exact ⟨move83173, price32337⟩
  · change moveTest 83174 = true ∧ _
    rw [target83174]
    exact ⟨move83174, price32334⟩
  · change moveTest 83175 = true ∧ _
    rw [target83175]
    exact ⟨move83175, price32322⟩
  · change moveTest 83176 = true ∧ _
    rw [target83176]
    exact ⟨move83176, price32324⟩
  · change moveTest 83177 = true ∧ _
    rw [target83177]
    exact ⟨move83177, price32336⟩
  · change moveTest 83178 = true ∧ _
    rw [target83178]
    exact ⟨move83178, price32348⟩
  · change moveTest 83179 = true ∧ _
    rw [target83179]
    exact ⟨move83179, price32342⟩
  · change moveTest 83180 = true ∧ _
    rw [target83180]
    exact ⟨move83180, price32322⟩
  · change moveTest 83181 = true ∧ _
    rw [target83181]
    exact ⟨move83181, price32342⟩
  · change moveTest 83182 = true ∧ _
    rw [target83182]
    exact ⟨move83182, price32324⟩
  · change moveTest 83183 = true ∧ _
    rw [target83183]
    exact ⟨move83183, price32348⟩
  · change moveTest 83184 = true ∧ _
    rw [target83184]
    exact ⟨move83184, price32336⟩

theorem checked526Local : Checked (Archive.basis 3 526) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row526.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 526 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal526
    (row526.sound (by decide) tags526 terminal526 replay526) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index526.hits (RankThreeLowData.stars 526) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index526.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 526 localChecks id ordered f high


#print axioms checked526Local

end Levine.RankThreeLowCharts.Chart526
