import Levine.RankThreeLowCharts.Chart1024PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart1024PublishedShards.Moves008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1024

namespace Levine.RankThreeLowCharts.Chart1024
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1024 0 = 104296 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1024 = 104350 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1024 id < 116067)
    (h : address 1024 id < RankThreeLowData.upper 1024) :
    moveTest (address 1024 id) = true ∧
    let t := target (flat (address 1024 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1024 id = address 1024 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 104296 = true ∧ _
    rw [target104296]
    exact ⟨move104296, price45054⟩
  · change moveTest 104297 = true ∧ _
    rw [target104297]
    exact ⟨move104297, price45057⟩
  · change moveTest 104298 = true ∧ _
    rw [target104298]
    exact ⟨move104298, price45055⟩
  · change moveTest 104299 = true ∧ _
    rw [target104299]
    exact ⟨move104299, price45056⟩
  · change moveTest 104300 = true ∧ _
    rw [target104300]
    exact ⟨move104300, price45046⟩
  · change moveTest 104301 = true ∧ _
    rw [target104301]
    exact ⟨move104301, price45050⟩
  · change moveTest 104302 = true ∧ _
    rw [target104302]
    exact ⟨move104302, price45053⟩
  · change moveTest 104303 = true ∧ _
    rw [target104303]
    exact ⟨move104303, price45051⟩
  · change moveTest 104304 = true ∧ _
    rw [target104304]
    exact ⟨move104304, price45058⟩
  · change moveTest 104305 = true ∧ _
    rw [target104305]
    exact ⟨move104305, price45059⟩
  · change moveTest 104306 = true ∧ _
    rw [target104306]
    exact ⟨move104306, price45037⟩
  · change moveTest 104307 = true ∧ _
    rw [target104307]
    exact ⟨move104307, price45033⟩
  · change moveTest 104308 = true ∧ _
    rw [target104308]
    exact ⟨move104308, price45036⟩
  · change moveTest 104309 = true ∧ _
    rw [target104309]
    exact ⟨move104309, price45050⟩
  · change moveTest 104310 = true ∧ _
    rw [target104310]
    exact ⟨move104310, price45034⟩
  · change moveTest 104311 = true ∧ _
    rw [target104311]
    exact ⟨move104311, price45035⟩
  · change moveTest 104312 = true ∧ _
    rw [target104312]
    exact ⟨move104312, price45049⟩
  · change moveTest 104313 = true ∧ _
    rw [target104313]
    exact ⟨move104313, price45030⟩
  · change moveTest 104314 = true ∧ _
    rw [target104314]
    exact ⟨move104314, price45047⟩
  · change moveTest 104315 = true ∧ _
    rw [target104315]
    exact ⟨move104315, price45043⟩
  · change moveTest 104316 = true ∧ _
    rw [target104316]
    exact ⟨move104316, price45054⟩
  · change moveTest 104317 = true ∧ _
    rw [target104317]
    exact ⟨move104317, price45039⟩
  · change moveTest 104318 = true ∧ _
    rw [target104318]
    exact ⟨move104318, price45042⟩
  · change moveTest 104319 = true ∧ _
    rw [target104319]
    exact ⟨move104319, price45053⟩
  · change moveTest 104320 = true ∧ _
    rw [target104320]
    exact ⟨move104320, price45040⟩
  · change moveTest 104321 = true ∧ _
    rw [target104321]
    exact ⟨move104321, price45041⟩
  · change moveTest 104322 = true ∧ _
    rw [target104322]
    exact ⟨move104322, price45051⟩
  · change moveTest 104323 = true ∧ _
    rw [target104323]
    exact ⟨move104323, price45052⟩
  · change moveTest 104324 = true ∧ _
    rw [target104324]
    exact ⟨move104324, price45031⟩
  · change moveTest 104325 = true ∧ _
    rw [target104325]
    exact ⟨move104325, price45048⟩
  · change moveTest 104326 = true ∧ _
    rw [target104326]
    exact ⟨move104326, price45036⟩
  · change moveTest 104327 = true ∧ _
    rw [target104327]
    exact ⟨move104327, price45042⟩
  · change moveTest 104328 = true ∧ _
    rw [target104328]
    exact ⟨move104328, price45057⟩
  · change moveTest 104329 = true ∧ _
    rw [target104329]
    exact ⟨move104329, price45034⟩
  · change moveTest 104330 = true ∧ _
    rw [target104330]
    exact ⟨move104330, price45040⟩
  · change moveTest 104331 = true ∧ _
    rw [target104331]
    exact ⟨move104331, price45055⟩
  · change moveTest 104332 = true ∧ _
    rw [target104332]
    exact ⟨move104332, price45044⟩
  · change moveTest 104333 = true ∧ _
    rw [target104333]
    exact ⟨move104333, price45045⟩
  · change moveTest 104334 = true ∧ _
    rw [target104334]
    exact ⟨move104334, price45058⟩
  · change moveTest 104335 = true ∧ _
    rw [target104335]
    exact ⟨move104335, price45059⟩
  · change moveTest 104336 = true ∧ _
    rw [target104336]
    exact ⟨move104336, price45033⟩
  · change moveTest 104337 = true ∧ _
    rw [target104337]
    exact ⟨move104337, price45032⟩
  · change moveTest 104338 = true ∧ _
    rw [target104338]
    exact ⟨move104338, price45039⟩
  · change moveTest 104339 = true ∧ _
    rw [target104339]
    exact ⟨move104339, price45038⟩
  · change moveTest 104340 = true ∧ _
    rw [target104340]
    exact ⟨move104340, price45035⟩
  · change moveTest 104341 = true ∧ _
    rw [target104341]
    exact ⟨move104341, price45041⟩
  · change moveTest 104342 = true ∧ _
    rw [target104342]
    exact ⟨move104342, price45056⟩
  · change moveTest 104343 = true ∧ _
    rw [target104343]
    exact ⟨move104343, price45030⟩
  · change moveTest 104344 = true ∧ _
    rw [target104344]
    exact ⟨move104344, price45031⟩
  · change moveTest 104345 = true ∧ _
    rw [target104345]
    exact ⟨move104345, price45047⟩
  · change moveTest 104346 = true ∧ _
    rw [target104346]
    exact ⟨move104346, price45048⟩
  · change moveTest 104347 = true ∧ _
    rw [target104347]
    exact ⟨move104347, price45046⟩
  · change moveTest 104348 = true ∧ _
    rw [target104348]
    exact ⟨move104348, price45049⟩
  · change moveTest 104349 = true ∧ _
    rw [target104349]
    exact ⟨move104349, price45052⟩

theorem checked1024Local : Checked (Archive.basis 3 1024) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1024.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1024 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1024
    (row1024.sound (by decide) tags1024 terminal1024 replay1024) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1024.hits (RankThreeLowData.stars 1024) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1024.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1024 localChecks id ordered f high


#print axioms checked1024Local

end Levine.RankThreeLowCharts.Chart1024
