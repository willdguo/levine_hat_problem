import Levine.RankThreeLowCharts.Chart265SharedShards.Input
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup000

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move55453 : moveTest 55453 = true := by kernel_check_true
private theorem target55453 : target (flat 55453) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55454 : moveTest 55454 = true := by kernel_check_true
private theorem target55454 : target (flat 55454) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55455 : moveTest 55455 = true := by kernel_check_true
private theorem target55455 : target (flat 55455) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55456 : moveTest 55456 = true := by kernel_check_true
private theorem target55456 : target (flat 55456) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55457 : moveTest 55457 = true := by kernel_check_true
private theorem target55457 : target (flat 55457) = 18296 := of_decide_eq_true (by kernel_check_true)

private theorem move55458 : moveTest 55458 = true := by kernel_check_true
private theorem target55458 : target (flat 55458) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55459 : moveTest 55459 = true := by kernel_check_true
private theorem target55459 : target (flat 55459) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55460 : moveTest 55460 = true := by kernel_check_true
private theorem target55460 : target (flat 55460) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55461 : moveTest 55461 = true := by kernel_check_true
private theorem target55461 : target (flat 55461) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55462 : moveTest 55462 = true := by kernel_check_true
private theorem target55462 : target (flat 55462) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55463 : moveTest 55463 = true := by kernel_check_true
private theorem target55463 : target (flat 55463) = 18306 := of_decide_eq_true (by kernel_check_true)

private theorem move55464 : moveTest 55464 = true := by kernel_check_true
private theorem target55464 : target (flat 55464) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55465 : moveTest 55465 = true := by kernel_check_true
private theorem target55465 : target (flat 55465) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55466 : moveTest 55466 = true := by kernel_check_true
private theorem target55466 : target (flat 55466) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55467 : moveTest 55467 = true := by kernel_check_true
private theorem target55467 : target (flat 55467) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55468 : moveTest 55468 = true := by kernel_check_true
private theorem target55468 : target (flat 55468) = 18307 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 55453 ≤ a) (hi : a < 55469) :
    CheckedAddress a := by
  have choice : a = 55453 ∨ a = 55454 ∨ a = 55455 ∨ a = 55456 ∨ a = 55457 ∨ a = 55458 ∨ a = 55459 ∨ a = 55460 ∨ a = 55461 ∨ a = 55462 ∨ a = 55463 ∨ a = 55464 ∨ a = 55465 ∨ a = 55466 ∨ a = 55467 ∨ a = 55468 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55453]
    exact ⟨move55453, price18299⟩
  · unfold CheckedAddress
    rw [target55454]
    exact ⟨move55454, price18298⟩
  · unfold CheckedAddress
    rw [target55455]
    exact ⟨move55455, price18279⟩
  · unfold CheckedAddress
    rw [target55456]
    exact ⟨move55456, price18303⟩
  · unfold CheckedAddress
    rw [target55457]
    exact ⟨move55457, price18296⟩
  · unfold CheckedAddress
    rw [target55458]
    exact ⟨move55458, price18291⟩
  · unfold CheckedAddress
    rw [target55459]
    exact ⟨move55459, price18313⟩
  · unfold CheckedAddress
    rw [target55460]
    exact ⟨move55460, price18308⟩
  · unfold CheckedAddress
    rw [target55461]
    exact ⟨move55461, price18287⟩
  · unfold CheckedAddress
    rw [target55462]
    exact ⟨move55462, price18294⟩
  · unfold CheckedAddress
    rw [target55463]
    exact ⟨move55463, price18306⟩
  · unfold CheckedAddress
    rw [target55464]
    exact ⟨move55464, price18298⟩
  · unfold CheckedAddress
    rw [target55465]
    exact ⟨move55465, price18281⟩
  · unfold CheckedAddress
    rw [target55466]
    exact ⟨move55466, price18291⟩
  · unfold CheckedAddress
    rw [target55467]
    exact ⟨move55467, price18294⟩
  · unfold CheckedAddress
    rw [target55468]
    exact ⟨move55468, price18307⟩

private theorem move55469 : moveTest 55469 = true := by kernel_check_true
private theorem target55469 : target (flat 55469) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55470 : moveTest 55470 = true := by kernel_check_true
private theorem target55470 : target (flat 55470) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55471 : moveTest 55471 = true := by kernel_check_true
private theorem target55471 : target (flat 55471) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55472 : moveTest 55472 = true := by kernel_check_true
private theorem target55472 : target (flat 55472) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55473 : moveTest 55473 = true := by kernel_check_true
private theorem target55473 : target (flat 55473) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55474 : moveTest 55474 = true := by kernel_check_true
private theorem target55474 : target (flat 55474) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55475 : moveTest 55475 = true := by kernel_check_true
private theorem target55475 : target (flat 55475) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55476 : moveTest 55476 = true := by kernel_check_true
private theorem target55476 : target (flat 55476) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55477 : moveTest 55477 = true := by kernel_check_true
private theorem target55477 : target (flat 55477) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55478 : moveTest 55478 = true := by kernel_check_true
private theorem target55478 : target (flat 55478) = 18312 := of_decide_eq_true (by kernel_check_true)

private theorem move55479 : moveTest 55479 = true := by kernel_check_true
private theorem target55479 : target (flat 55479) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55480 : moveTest 55480 = true := by kernel_check_true
private theorem target55480 : target (flat 55480) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55481 : moveTest 55481 = true := by kernel_check_true
private theorem target55481 : target (flat 55481) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55482 : moveTest 55482 = true := by kernel_check_true
private theorem target55482 : target (flat 55482) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55483 : moveTest 55483 = true := by kernel_check_true
private theorem target55483 : target (flat 55483) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55484 : moveTest 55484 = true := by kernel_check_true
private theorem target55484 : target (flat 55484) = 18295 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 55469 ≤ a) (hi : a < 55485) :
    CheckedAddress a := by
  have choice : a = 55469 ∨ a = 55470 ∨ a = 55471 ∨ a = 55472 ∨ a = 55473 ∨ a = 55474 ∨ a = 55475 ∨ a = 55476 ∨ a = 55477 ∨ a = 55478 ∨ a = 55479 ∨ a = 55480 ∨ a = 55481 ∨ a = 55482 ∨ a = 55483 ∨ a = 55484 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55469]
    exact ⟨move55469, price18265⟩
  · unfold CheckedAddress
    rw [target55470]
    exact ⟨move55470, price18271⟩
  · unfold CheckedAddress
    rw [target55471]
    exact ⟨move55471, price18304⟩
  · unfold CheckedAddress
    rw [target55472]
    exact ⟨move55472, price18293⟩
  · unfold CheckedAddress
    rw [target55473]
    exact ⟨move55473, price18300⟩
  · unfold CheckedAddress
    rw [target55474]
    exact ⟨move55474, price18286⟩
  · unfold CheckedAddress
    rw [target55475]
    exact ⟨move55475, price18289⟩
  · unfold CheckedAddress
    rw [target55476]
    exact ⟨move55476, price18295⟩
  · unfold CheckedAddress
    rw [target55477]
    exact ⟨move55477, price18305⟩
  · unfold CheckedAddress
    rw [target55478]
    exact ⟨move55478, price18312⟩
  · unfold CheckedAddress
    rw [target55479]
    exact ⟨move55479, price18305⟩
  · unfold CheckedAddress
    rw [target55480]
    exact ⟨move55480, price18300⟩
  · unfold CheckedAddress
    rw [target55481]
    exact ⟨move55481, price18286⟩
  · unfold CheckedAddress
    rw [target55482]
    exact ⟨move55482, price18271⟩
  · unfold CheckedAddress
    rw [target55483]
    exact ⟨move55483, price18307⟩
  · unfold CheckedAddress
    rw [target55484]
    exact ⟨move55484, price18295⟩

private theorem move55485 : moveTest 55485 = true := by kernel_check_true
private theorem target55485 : target (flat 55485) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55486 : moveTest 55486 = true := by kernel_check_true
private theorem target55486 : target (flat 55486) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55487 : moveTest 55487 = true := by kernel_check_true
private theorem target55487 : target (flat 55487) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55488 : moveTest 55488 = true := by kernel_check_true
private theorem target55488 : target (flat 55488) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55489 : moveTest 55489 = true := by kernel_check_true
private theorem target55489 : target (flat 55489) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55490 : moveTest 55490 = true := by kernel_check_true
private theorem target55490 : target (flat 55490) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55491 : moveTest 55491 = true := by kernel_check_true
private theorem target55491 : target (flat 55491) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55492 : moveTest 55492 = true := by kernel_check_true
private theorem target55492 : target (flat 55492) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55493 : moveTest 55493 = true := by kernel_check_true
private theorem target55493 : target (flat 55493) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55494 : moveTest 55494 = true := by kernel_check_true
private theorem target55494 : target (flat 55494) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55495 : moveTest 55495 = true := by kernel_check_true
private theorem target55495 : target (flat 55495) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55496 : moveTest 55496 = true := by kernel_check_true
private theorem target55496 : target (flat 55496) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55497 : moveTest 55497 = true := by kernel_check_true
private theorem target55497 : target (flat 55497) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55498 : moveTest 55498 = true := by kernel_check_true
private theorem target55498 : target (flat 55498) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55499 : moveTest 55499 = true := by kernel_check_true
private theorem target55499 : target (flat 55499) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55500 : moveTest 55500 = true := by kernel_check_true
private theorem target55500 : target (flat 55500) = 18265 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 55485 ≤ a) (hi : a < 55501) :
    CheckedAddress a := by
  have choice : a = 55485 ∨ a = 55486 ∨ a = 55487 ∨ a = 55488 ∨ a = 55489 ∨ a = 55490 ∨ a = 55491 ∨ a = 55492 ∨ a = 55493 ∨ a = 55494 ∨ a = 55495 ∨ a = 55496 ∨ a = 55497 ∨ a = 55498 ∨ a = 55499 ∨ a = 55500 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55485]
    exact ⟨move55485, price18265⟩
  · unfold CheckedAddress
    rw [target55486]
    exact ⟨move55486, price18304⟩
  · unfold CheckedAddress
    rw [target55487]
    exact ⟨move55487, price18293⟩
  · unfold CheckedAddress
    rw [target55488]
    exact ⟨move55488, price18289⟩
  · unfold CheckedAddress
    rw [target55489]
    exact ⟨move55489, price18300⟩
  · unfold CheckedAddress
    rw [target55490]
    exact ⟨move55490, price18271⟩
  · unfold CheckedAddress
    rw [target55491]
    exact ⟨move55491, price18286⟩
  · unfold CheckedAddress
    rw [target55492]
    exact ⟨move55492, price18307⟩
  · unfold CheckedAddress
    rw [target55493]
    exact ⟨move55493, price18304⟩
  · unfold CheckedAddress
    rw [target55494]
    exact ⟨move55494, price18265⟩
  · unfold CheckedAddress
    rw [target55495]
    exact ⟨move55495, price18289⟩
  · unfold CheckedAddress
    rw [target55496]
    exact ⟨move55496, price18293⟩
  · unfold CheckedAddress
    rw [target55497]
    exact ⟨move55497, price18295⟩
  · unfold CheckedAddress
    rw [target55498]
    exact ⟨move55498, price18304⟩
  · unfold CheckedAddress
    rw [target55499]
    exact ⟨move55499, price18271⟩
  · unfold CheckedAddress
    rw [target55500]
    exact ⟨move55500, price18265⟩

private theorem move55501 : moveTest 55501 = true := by kernel_check_true
private theorem target55501 : target (flat 55501) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55502 : moveTest 55502 = true := by kernel_check_true
private theorem target55502 : target (flat 55502) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55503 : moveTest 55503 = true := by kernel_check_true
private theorem target55503 : target (flat 55503) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55504 : moveTest 55504 = true := by kernel_check_true
private theorem target55504 : target (flat 55504) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55505 : moveTest 55505 = true := by kernel_check_true
private theorem target55505 : target (flat 55505) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55506 : moveTest 55506 = true := by kernel_check_true
private theorem target55506 : target (flat 55506) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55507 : moveTest 55507 = true := by kernel_check_true
private theorem target55507 : target (flat 55507) = 18312 := of_decide_eq_true (by kernel_check_true)

private theorem move55508 : moveTest 55508 = true := by kernel_check_true
private theorem target55508 : target (flat 55508) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55509 : moveTest 55509 = true := by kernel_check_true
private theorem target55509 : target (flat 55509) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55510 : moveTest 55510 = true := by kernel_check_true
private theorem target55510 : target (flat 55510) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55511 : moveTest 55511 = true := by kernel_check_true
private theorem target55511 : target (flat 55511) = 18311 := of_decide_eq_true (by kernel_check_true)

private theorem move55512 : moveTest 55512 = true := by kernel_check_true
private theorem target55512 : target (flat 55512) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55513 : moveTest 55513 = true := by kernel_check_true
private theorem target55513 : target (flat 55513) = 18288 := of_decide_eq_true (by kernel_check_true)

private theorem move55514 : moveTest 55514 = true := by kernel_check_true
private theorem target55514 : target (flat 55514) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55515 : moveTest 55515 = true := by kernel_check_true
private theorem target55515 : target (flat 55515) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55516 : moveTest 55516 = true := by kernel_check_true
private theorem target55516 : target (flat 55516) = 18314 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 55501 ≤ a) (hi : a < 55517) :
    CheckedAddress a := by
  have choice : a = 55501 ∨ a = 55502 ∨ a = 55503 ∨ a = 55504 ∨ a = 55505 ∨ a = 55506 ∨ a = 55507 ∨ a = 55508 ∨ a = 55509 ∨ a = 55510 ∨ a = 55511 ∨ a = 55512 ∨ a = 55513 ∨ a = 55514 ∨ a = 55515 ∨ a = 55516 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55501]
    exact ⟨move55501, price18307⟩
  · unfold CheckedAddress
    rw [target55502]
    exact ⟨move55502, price18300⟩
  · unfold CheckedAddress
    rw [target55503]
    exact ⟨move55503, price18286⟩
  · unfold CheckedAddress
    rw [target55504]
    exact ⟨move55504, price18289⟩
  · unfold CheckedAddress
    rw [target55505]
    exact ⟨move55505, price18295⟩
  · unfold CheckedAddress
    rw [target55506]
    exact ⟨move55506, price18293⟩
  · unfold CheckedAddress
    rw [target55507]
    exact ⟨move55507, price18312⟩
  · unfold CheckedAddress
    rw [target55508]
    exact ⟨move55508, price18305⟩
  · unfold CheckedAddress
    rw [target55509]
    exact ⟨move55509, price18305⟩
  · unfold CheckedAddress
    rw [target55510]
    exact ⟨move55510, price18308⟩
  · unfold CheckedAddress
    rw [target55511]
    exact ⟨move55511, price18311⟩
  · unfold CheckedAddress
    rw [target55512]
    exact ⟨move55512, price18303⟩
  · unfold CheckedAddress
    rw [target55513]
    exact ⟨move55513, price18288⟩
  · unfold CheckedAddress
    rw [target55514]
    exact ⟨move55514, price18280⟩
  · unfold CheckedAddress
    rw [target55515]
    exact ⟨move55515, price18280⟩
  · unfold CheckedAddress
    rw [target55516]
    exact ⟨move55516, price18314⟩

end Levine.RankThreeLowCharts.Chart265
