import Levine.RankThreeLowCharts.Chart265SharedShards.Input
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup003

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move55389 : moveTest 55389 = true := by kernel_check_true
private theorem target55389 : target (flat 55389) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55390 : moveTest 55390 = true := by kernel_check_true
private theorem target55390 : target (flat 55390) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55391 : moveTest 55391 = true := by kernel_check_true
private theorem target55391 : target (flat 55391) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55392 : moveTest 55392 = true := by kernel_check_true
private theorem target55392 : target (flat 55392) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55393 : moveTest 55393 = true := by kernel_check_true
private theorem target55393 : target (flat 55393) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55394 : moveTest 55394 = true := by kernel_check_true
private theorem target55394 : target (flat 55394) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55395 : moveTest 55395 = true := by kernel_check_true
private theorem target55395 : target (flat 55395) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55396 : moveTest 55396 = true := by kernel_check_true
private theorem target55396 : target (flat 55396) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55397 : moveTest 55397 = true := by kernel_check_true
private theorem target55397 : target (flat 55397) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55398 : moveTest 55398 = true := by kernel_check_true
private theorem target55398 : target (flat 55398) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55399 : moveTest 55399 = true := by kernel_check_true
private theorem target55399 : target (flat 55399) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55400 : moveTest 55400 = true := by kernel_check_true
private theorem target55400 : target (flat 55400) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55401 : moveTest 55401 = true := by kernel_check_true
private theorem target55401 : target (flat 55401) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55402 : moveTest 55402 = true := by kernel_check_true
private theorem target55402 : target (flat 55402) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55403 : moveTest 55403 = true := by kernel_check_true
private theorem target55403 : target (flat 55403) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55404 : moveTest 55404 = true := by kernel_check_true
private theorem target55404 : target (flat 55404) = 18289 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 55389 ≤ a) (hi : a < 55405) :
    CheckedAddress a := by
  have choice : a = 55389 ∨ a = 55390 ∨ a = 55391 ∨ a = 55392 ∨ a = 55393 ∨ a = 55394 ∨ a = 55395 ∨ a = 55396 ∨ a = 55397 ∨ a = 55398 ∨ a = 55399 ∨ a = 55400 ∨ a = 55401 ∨ a = 55402 ∨ a = 55403 ∨ a = 55404 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55389]
    exact ⟨move55389, price18300⟩
  · unfold CheckedAddress
    rw [target55390]
    exact ⟨move55390, price18271⟩
  · unfold CheckedAddress
    rw [target55391]
    exact ⟨move55391, price18286⟩
  · unfold CheckedAddress
    rw [target55392]
    exact ⟨move55392, price18307⟩
  · unfold CheckedAddress
    rw [target55393]
    exact ⟨move55393, price18304⟩
  · unfold CheckedAddress
    rw [target55394]
    exact ⟨move55394, price18265⟩
  · unfold CheckedAddress
    rw [target55395]
    exact ⟨move55395, price18289⟩
  · unfold CheckedAddress
    rw [target55396]
    exact ⟨move55396, price18293⟩
  · unfold CheckedAddress
    rw [target55397]
    exact ⟨move55397, price18295⟩
  · unfold CheckedAddress
    rw [target55398]
    exact ⟨move55398, price18304⟩
  · unfold CheckedAddress
    rw [target55399]
    exact ⟨move55399, price18271⟩
  · unfold CheckedAddress
    rw [target55400]
    exact ⟨move55400, price18265⟩
  · unfold CheckedAddress
    rw [target55401]
    exact ⟨move55401, price18307⟩
  · unfold CheckedAddress
    rw [target55402]
    exact ⟨move55402, price18300⟩
  · unfold CheckedAddress
    rw [target55403]
    exact ⟨move55403, price18286⟩
  · unfold CheckedAddress
    rw [target55404]
    exact ⟨move55404, price18289⟩

private theorem move55405 : moveTest 55405 = true := by kernel_check_true
private theorem target55405 : target (flat 55405) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55406 : moveTest 55406 = true := by kernel_check_true
private theorem target55406 : target (flat 55406) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55407 : moveTest 55407 = true := by kernel_check_true
private theorem target55407 : target (flat 55407) = 18312 := of_decide_eq_true (by kernel_check_true)

private theorem move55408 : moveTest 55408 = true := by kernel_check_true
private theorem target55408 : target (flat 55408) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55409 : moveTest 55409 = true := by kernel_check_true
private theorem target55409 : target (flat 55409) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55410 : moveTest 55410 = true := by kernel_check_true
private theorem target55410 : target (flat 55410) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55411 : moveTest 55411 = true := by kernel_check_true
private theorem target55411 : target (flat 55411) = 18311 := of_decide_eq_true (by kernel_check_true)

private theorem move55412 : moveTest 55412 = true := by kernel_check_true
private theorem target55412 : target (flat 55412) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55413 : moveTest 55413 = true := by kernel_check_true
private theorem target55413 : target (flat 55413) = 18288 := of_decide_eq_true (by kernel_check_true)

private theorem move55414 : moveTest 55414 = true := by kernel_check_true
private theorem target55414 : target (flat 55414) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55415 : moveTest 55415 = true := by kernel_check_true
private theorem target55415 : target (flat 55415) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55416 : moveTest 55416 = true := by kernel_check_true
private theorem target55416 : target (flat 55416) = 18314 := of_decide_eq_true (by kernel_check_true)

private theorem move55417 : moveTest 55417 = true := by kernel_check_true
private theorem target55417 : target (flat 55417) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55418 : moveTest 55418 = true := by kernel_check_true
private theorem target55418 : target (flat 55418) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55419 : moveTest 55419 = true := by kernel_check_true
private theorem target55419 : target (flat 55419) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55420 : moveTest 55420 = true := by kernel_check_true
private theorem target55420 : target (flat 55420) = 18279 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 55405 ≤ a) (hi : a < 55421) :
    CheckedAddress a := by
  have choice : a = 55405 ∨ a = 55406 ∨ a = 55407 ∨ a = 55408 ∨ a = 55409 ∨ a = 55410 ∨ a = 55411 ∨ a = 55412 ∨ a = 55413 ∨ a = 55414 ∨ a = 55415 ∨ a = 55416 ∨ a = 55417 ∨ a = 55418 ∨ a = 55419 ∨ a = 55420 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55405]
    exact ⟨move55405, price18295⟩
  · unfold CheckedAddress
    rw [target55406]
    exact ⟨move55406, price18293⟩
  · unfold CheckedAddress
    rw [target55407]
    exact ⟨move55407, price18312⟩
  · unfold CheckedAddress
    rw [target55408]
    exact ⟨move55408, price18305⟩
  · unfold CheckedAddress
    rw [target55409]
    exact ⟨move55409, price18305⟩
  · unfold CheckedAddress
    rw [target55410]
    exact ⟨move55410, price18308⟩
  · unfold CheckedAddress
    rw [target55411]
    exact ⟨move55411, price18311⟩
  · unfold CheckedAddress
    rw [target55412]
    exact ⟨move55412, price18303⟩
  · unfold CheckedAddress
    rw [target55413]
    exact ⟨move55413, price18288⟩
  · unfold CheckedAddress
    rw [target55414]
    exact ⟨move55414, price18280⟩
  · unfold CheckedAddress
    rw [target55415]
    exact ⟨move55415, price18280⟩
  · unfold CheckedAddress
    rw [target55416]
    exact ⟨move55416, price18314⟩
  · unfold CheckedAddress
    rw [target55417]
    exact ⟨move55417, price18281⟩
  · unfold CheckedAddress
    rw [target55418]
    exact ⟨move55418, price18287⟩
  · unfold CheckedAddress
    rw [target55419]
    exact ⟨move55419, price18313⟩
  · unfold CheckedAddress
    rw [target55420]
    exact ⟨move55420, price18279⟩

private theorem move55421 : moveTest 55421 = true := by kernel_check_true
private theorem target55421 : target (flat 55421) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55422 : moveTest 55422 = true := by kernel_check_true
private theorem target55422 : target (flat 55422) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55423 : moveTest 55423 = true := by kernel_check_true
private theorem target55423 : target (flat 55423) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55424 : moveTest 55424 = true := by kernel_check_true
private theorem target55424 : target (flat 55424) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55425 : moveTest 55425 = true := by kernel_check_true
private theorem target55425 : target (flat 55425) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55426 : moveTest 55426 = true := by kernel_check_true
private theorem target55426 : target (flat 55426) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55427 : moveTest 55427 = true := by kernel_check_true
private theorem target55427 : target (flat 55427) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55428 : moveTest 55428 = true := by kernel_check_true
private theorem target55428 : target (flat 55428) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55429 : moveTest 55429 = true := by kernel_check_true
private theorem target55429 : target (flat 55429) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55430 : moveTest 55430 = true := by kernel_check_true
private theorem target55430 : target (flat 55430) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55431 : moveTest 55431 = true := by kernel_check_true
private theorem target55431 : target (flat 55431) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55432 : moveTest 55432 = true := by kernel_check_true
private theorem target55432 : target (flat 55432) = 18306 := of_decide_eq_true (by kernel_check_true)

private theorem move55433 : moveTest 55433 = true := by kernel_check_true
private theorem target55433 : target (flat 55433) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55434 : moveTest 55434 = true := by kernel_check_true
private theorem target55434 : target (flat 55434) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55435 : moveTest 55435 = true := by kernel_check_true
private theorem target55435 : target (flat 55435) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55436 : moveTest 55436 = true := by kernel_check_true
private theorem target55436 : target (flat 55436) = 18296 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 55421 ≤ a) (hi : a < 55437) :
    CheckedAddress a := by
  have choice : a = 55421 ∨ a = 55422 ∨ a = 55423 ∨ a = 55424 ∨ a = 55425 ∨ a = 55426 ∨ a = 55427 ∨ a = 55428 ∨ a = 55429 ∨ a = 55430 ∨ a = 55431 ∨ a = 55432 ∨ a = 55433 ∨ a = 55434 ∨ a = 55435 ∨ a = 55436 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55421]
    exact ⟨move55421, price18299⟩
  · unfold CheckedAddress
    rw [target55422]
    exact ⟨move55422, price18298⟩
  · unfold CheckedAddress
    rw [target55423]
    exact ⟨move55423, price18299⟩
  · unfold CheckedAddress
    rw [target55424]
    exact ⟨move55424, price18281⟩
  · unfold CheckedAddress
    rw [target55425]
    exact ⟨move55425, price18298⟩
  · unfold CheckedAddress
    rw [target55426]
    exact ⟨move55426, price18294⟩
  · unfold CheckedAddress
    rw [target55427]
    exact ⟨move55427, price18291⟩
  · unfold CheckedAddress
    rw [target55428]
    exact ⟨move55428, price18313⟩
  · unfold CheckedAddress
    rw [target55429]
    exact ⟨move55429, price18308⟩
  · unfold CheckedAddress
    rw [target55430]
    exact ⟨move55430, price18287⟩
  · unfold CheckedAddress
    rw [target55431]
    exact ⟨move55431, price18294⟩
  · unfold CheckedAddress
    rw [target55432]
    exact ⟨move55432, price18306⟩
  · unfold CheckedAddress
    rw [target55433]
    exact ⟨move55433, price18303⟩
  · unfold CheckedAddress
    rw [target55434]
    exact ⟨move55434, price18279⟩
  · unfold CheckedAddress
    rw [target55435]
    exact ⟨move55435, price18291⟩
  · unfold CheckedAddress
    rw [target55436]
    exact ⟨move55436, price18296⟩

private theorem move55437 : moveTest 55437 = true := by kernel_check_true
private theorem target55437 : target (flat 55437) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55438 : moveTest 55438 = true := by kernel_check_true
private theorem target55438 : target (flat 55438) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55439 : moveTest 55439 = true := by kernel_check_true
private theorem target55439 : target (flat 55439) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55440 : moveTest 55440 = true := by kernel_check_true
private theorem target55440 : target (flat 55440) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55441 : moveTest 55441 = true := by kernel_check_true
private theorem target55441 : target (flat 55441) = 18311 := of_decide_eq_true (by kernel_check_true)

private theorem move55442 : moveTest 55442 = true := by kernel_check_true
private theorem target55442 : target (flat 55442) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55443 : moveTest 55443 = true := by kernel_check_true
private theorem target55443 : target (flat 55443) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55444 : moveTest 55444 = true := by kernel_check_true
private theorem target55444 : target (flat 55444) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55445 : moveTest 55445 = true := by kernel_check_true
private theorem target55445 : target (flat 55445) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55446 : moveTest 55446 = true := by kernel_check_true
private theorem target55446 : target (flat 55446) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55447 : moveTest 55447 = true := by kernel_check_true
private theorem target55447 : target (flat 55447) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55448 : moveTest 55448 = true := by kernel_check_true
private theorem target55448 : target (flat 55448) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55449 : moveTest 55449 = true := by kernel_check_true
private theorem target55449 : target (flat 55449) = 18288 := of_decide_eq_true (by kernel_check_true)

private theorem move55450 : moveTest 55450 = true := by kernel_check_true
private theorem target55450 : target (flat 55450) = 18314 := of_decide_eq_true (by kernel_check_true)

private theorem move55451 : moveTest 55451 = true := by kernel_check_true
private theorem target55451 : target (flat 55451) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55452 : moveTest 55452 = true := by kernel_check_true
private theorem target55452 : target (flat 55452) = 18303 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 55437 ≤ a) (hi : a < 55453) :
    CheckedAddress a := by
  have choice : a = 55437 ∨ a = 55438 ∨ a = 55439 ∨ a = 55440 ∨ a = 55441 ∨ a = 55442 ∨ a = 55443 ∨ a = 55444 ∨ a = 55445 ∨ a = 55446 ∨ a = 55447 ∨ a = 55448 ∨ a = 55449 ∨ a = 55450 ∨ a = 55451 ∨ a = 55452 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55437]
    exact ⟨move55437, price18310⟩
  · unfold CheckedAddress
    rw [target55438]
    exact ⟨move55438, price18302⟩
  · unfold CheckedAddress
    rw [target55439]
    exact ⟨move55439, price18302⟩
  · unfold CheckedAddress
    rw [target55440]
    exact ⟨move55440, price18310⟩
  · unfold CheckedAddress
    rw [target55441]
    exact ⟨move55441, price18311⟩
  · unfold CheckedAddress
    rw [target55442]
    exact ⟨move55442, price18308⟩
  · unfold CheckedAddress
    rw [target55443]
    exact ⟨move55443, price18299⟩
  · unfold CheckedAddress
    rw [target55444]
    exact ⟨move55444, price18287⟩
  · unfold CheckedAddress
    rw [target55445]
    exact ⟨move55445, price18281⟩
  · unfold CheckedAddress
    rw [target55446]
    exact ⟨move55446, price18279⟩
  · unfold CheckedAddress
    rw [target55447]
    exact ⟨move55447, price18313⟩
  · unfold CheckedAddress
    rw [target55448]
    exact ⟨move55448, price18280⟩
  · unfold CheckedAddress
    rw [target55449]
    exact ⟨move55449, price18288⟩
  · unfold CheckedAddress
    rw [target55450]
    exact ⟨move55450, price18314⟩
  · unfold CheckedAddress
    rw [target55451]
    exact ⟨move55451, price18280⟩
  · unfold CheckedAddress
    rw [target55452]
    exact ⟨move55452, price18303⟩

end Levine.RankThreeLowCharts.Chart265
