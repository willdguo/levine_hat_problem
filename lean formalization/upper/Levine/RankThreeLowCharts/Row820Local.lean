import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart820PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves010
import Levine.RankThreeLowCharts.Chart820PublishedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0820

namespace Levine.RankThreeLowCharts.Chart820
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 820 0 = 98359 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 820 = 98427 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 820 id < 116067)
    (h : address 820 id < RankThreeLowData.upper 820) :
    moveTest (address 820 id) = true ∧
    let t := target (flat (address 820 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 820 id = address 820 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 ∨ id = 67 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 98359 = true ∧ _
    rw [target98359]
    exact ⟨move98359, price41883⟩
  · change moveTest 98360 = true ∧ _
    rw [target98360]
    exact ⟨move98360, price41882⟩
  · change moveTest 98361 = true ∧ _
    rw [target98361]
    exact ⟨move98361, price41864⟩
  · change moveTest 98362 = true ∧ _
    rw [target98362]
    exact ⟨move98362, price41871⟩
  · change moveTest 98363 = true ∧ _
    rw [target98363]
    exact ⟨move98363, price41882⟩
  · change moveTest 98364 = true ∧ _
    rw [target98364]
    exact ⟨move98364, price41880⟩
  · change moveTest 98365 = true ∧ _
    rw [target98365]
    exact ⟨move98365, price41883⟩
  · change moveTest 98366 = true ∧ _
    rw [target98366]
    exact ⟨move98366, price41876⟩
  · change moveTest 98367 = true ∧ _
    rw [target98367]
    exact ⟨move98367, price41881⟩
  · change moveTest 98368 = true ∧ _
    rw [target98368]
    exact ⟨move98368, price41883⟩
  · change moveTest 98369 = true ∧ _
    rw [target98369]
    exact ⟨move98369, price41882⟩
  · change moveTest 98370 = true ∧ _
    rw [target98370]
    exact ⟨move98370, price41884⟩
  · change moveTest 98371 = true ∧ _
    rw [target98371]
    exact ⟨move98371, price41864⟩
  · change moveTest 98372 = true ∧ _
    rw [target98372]
    exact ⟨move98372, price41871⟩
  · change moveTest 98373 = true ∧ _
    rw [target98373]
    exact ⟨move98373, price41882⟩
  · change moveTest 98374 = true ∧ _
    rw [target98374]
    exact ⟨move98374, price41880⟩
  · change moveTest 98375 = true ∧ _
    rw [target98375]
    exact ⟨move98375, price41883⟩
  · change moveTest 98376 = true ∧ _
    rw [target98376]
    exact ⟨move98376, price41876⟩
  · change moveTest 98377 = true ∧ _
    rw [target98377]
    exact ⟨move98377, price41881⟩
  · change moveTest 98378 = true ∧ _
    rw [target98378]
    exact ⟨move98378, price41872⟩
  · change moveTest 98379 = true ∧ _
    rw [target98379]
    exact ⟨move98379, price41884⟩
  · change moveTest 98380 = true ∧ _
    rw [target98380]
    exact ⟨move98380, price41870⟩
  · change moveTest 98381 = true ∧ _
    rw [target98381]
    exact ⟨move98381, price41892⟩
  · change moveTest 98382 = true ∧ _
    rw [target98382]
    exact ⟨move98382, price41869⟩
  · change moveTest 98383 = true ∧ _
    rw [target98383]
    exact ⟨move98383, price41891⟩
  · change moveTest 98384 = true ∧ _
    rw [target98384]
    exact ⟨move98384, price41893⟩
  · change moveTest 98385 = true ∧ _
    rw [target98385]
    exact ⟨move98385, price41890⟩
  · change moveTest 98386 = true ∧ _
    rw [target98386]
    exact ⟨move98386, price41868⟩
  · change moveTest 98387 = true ∧ _
    rw [target98387]
    exact ⟨move98387, price41875⟩
  · change moveTest 98388 = true ∧ _
    rw [target98388]
    exact ⟨move98388, price41889⟩
  · change moveTest 98389 = true ∧ _
    rw [target98389]
    exact ⟨move98389, price41887⟩
  · change moveTest 98390 = true ∧ _
    rw [target98390]
    exact ⟨move98390, price41893⟩
  · change moveTest 98391 = true ∧ _
    rw [target98391]
    exact ⟨move98391, price41879⟩
  · change moveTest 98392 = true ∧ _
    rw [target98392]
    exact ⟨move98392, price41888⟩
  · change moveTest 98393 = true ∧ _
    rw [target98393]
    exact ⟨move98393, price41861⟩
  · change moveTest 98394 = true ∧ _
    rw [target98394]
    exact ⟨move98394, price41862⟩
  · change moveTest 98395 = true ∧ _
    rw [target98395]
    exact ⟨move98395, price41867⟩
  · change moveTest 98396 = true ∧ _
    rw [target98396]
    exact ⟨move98396, price41865⟩
  · change moveTest 98397 = true ∧ _
    rw [target98397]
    exact ⟨move98397, price41869⟩
  · change moveTest 98398 = true ∧ _
    rw [target98398]
    exact ⟨move98398, price41870⟩
  · change moveTest 98399 = true ∧ _
    rw [target98399]
    exact ⟨move98399, price41863⟩
  · change moveTest 98400 = true ∧ _
    rw [target98400]
    exact ⟨move98400, price41868⟩
  · change moveTest 98401 = true ∧ _
    rw [target98401]
    exact ⟨move98401, price41874⟩
  · change moveTest 98402 = true ∧ _
    rw [target98402]
    exact ⟨move98402, price41875⟩
  · change moveTest 98403 = true ∧ _
    rw [target98403]
    exact ⟨move98403, price41878⟩
  · change moveTest 98404 = true ∧ _
    rw [target98404]
    exact ⟨move98404, price41891⟩
  · change moveTest 98405 = true ∧ _
    rw [target98405]
    exact ⟨move98405, price41889⟩
  · change moveTest 98406 = true ∧ _
    rw [target98406]
    exact ⟨move98406, price41887⟩
  · change moveTest 98407 = true ∧ _
    rw [target98407]
    exact ⟨move98407, price41879⟩
  · change moveTest 98408 = true ∧ _
    rw [target98408]
    exact ⟨move98408, price41866⟩
  · change moveTest 98409 = true ∧ _
    rw [target98409]
    exact ⟨move98409, price41873⟩
  · change moveTest 98410 = true ∧ _
    rw [target98410]
    exact ⟨move98410, price41886⟩
  · change moveTest 98411 = true ∧ _
    rw [target98411]
    exact ⟨move98411, price41885⟩
  · change moveTest 98412 = true ∧ _
    rw [target98412]
    exact ⟨move98412, price41890⟩
  · change moveTest 98413 = true ∧ _
    rw [target98413]
    exact ⟨move98413, price41892⟩
  · change moveTest 98414 = true ∧ _
    rw [target98414]
    exact ⟨move98414, price41877⟩
  · change moveTest 98415 = true ∧ _
    rw [target98415]
    exact ⟨move98415, price41888⟩
  · change moveTest 98416 = true ∧ _
    rw [target98416]
    exact ⟨move98416, price41892⟩
  · change moveTest 98417 = true ∧ _
    rw [target98417]
    exact ⟨move98417, price41890⟩
  · change moveTest 98418 = true ∧ _
    rw [target98418]
    exact ⟨move98418, price41888⟩
  · change moveTest 98419 = true ∧ _
    rw [target98419]
    exact ⟨move98419, price41866⟩
  · change moveTest 98420 = true ∧ _
    rw [target98420]
    exact ⟨move98420, price41873⟩
  · change moveTest 98421 = true ∧ _
    rw [target98421]
    exact ⟨move98421, price41886⟩
  · change moveTest 98422 = true ∧ _
    rw [target98422]
    exact ⟨move98422, price41885⟩
  · change moveTest 98423 = true ∧ _
    rw [target98423]
    exact ⟨move98423, price41890⟩
  · change moveTest 98424 = true ∧ _
    rw [target98424]
    exact ⟨move98424, price41892⟩
  · change moveTest 98425 = true ∧ _
    rw [target98425]
    exact ⟨move98425, price41877⟩
  · change moveTest 98426 = true ∧ _
    rw [target98426]
    exact ⟨move98426, price41888⟩

theorem checked820Local : Checked (Archive.basis 3 820) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row820.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 820 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal820
    (row820.sound (by decide) tags820 terminal820 replay820) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index820.hits (RankThreeLowData.stars 820) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index820.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 820 localChecks id ordered f high


#print axioms checked820Local

end Levine.RankThreeLowCharts.Chart820
