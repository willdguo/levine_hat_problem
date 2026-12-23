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

private theorem move55325 : moveTest 55325 = true := by kernel_check_true
private theorem target55325 : target (flat 55325) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55326 : moveTest 55326 = true := by kernel_check_true
private theorem target55326 : target (flat 55326) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55327 : moveTest 55327 = true := by kernel_check_true
private theorem target55327 : target (flat 55327) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55328 : moveTest 55328 = true := by kernel_check_true
private theorem target55328 : target (flat 55328) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55329 : moveTest 55329 = true := by kernel_check_true
private theorem target55329 : target (flat 55329) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55330 : moveTest 55330 = true := by kernel_check_true
private theorem target55330 : target (flat 55330) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55331 : moveTest 55331 = true := by kernel_check_true
private theorem target55331 : target (flat 55331) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55332 : moveTest 55332 = true := by kernel_check_true
private theorem target55332 : target (flat 55332) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55333 : moveTest 55333 = true := by kernel_check_true
private theorem target55333 : target (flat 55333) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55334 : moveTest 55334 = true := by kernel_check_true
private theorem target55334 : target (flat 55334) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55335 : moveTest 55335 = true := by kernel_check_true
private theorem target55335 : target (flat 55335) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55336 : moveTest 55336 = true := by kernel_check_true
private theorem target55336 : target (flat 55336) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55337 : moveTest 55337 = true := by kernel_check_true
private theorem target55337 : target (flat 55337) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55338 : moveTest 55338 = true := by kernel_check_true
private theorem target55338 : target (flat 55338) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55339 : moveTest 55339 = true := by kernel_check_true
private theorem target55339 : target (flat 55339) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55340 : moveTest 55340 = true := by kernel_check_true
private theorem target55340 : target (flat 55340) = 18279 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 55325 ≤ a) (hi : a < 55341) :
    CheckedAddress a := by
  have choice : a = 55325 ∨ a = 55326 ∨ a = 55327 ∨ a = 55328 ∨ a = 55329 ∨ a = 55330 ∨ a = 55331 ∨ a = 55332 ∨ a = 55333 ∨ a = 55334 ∨ a = 55335 ∨ a = 55336 ∨ a = 55337 ∨ a = 55338 ∨ a = 55339 ∨ a = 55340 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55325]
    exact ⟨move55325, price18302⟩
  · unfold CheckedAddress
    rw [target55326]
    exact ⟨move55326, price18310⟩
  · unfold CheckedAddress
    rw [target55327]
    exact ⟨move55327, price18300⟩
  · unfold CheckedAddress
    rw [target55328]
    exact ⟨move55328, price18265⟩
  · unfold CheckedAddress
    rw [target55329]
    exact ⟨move55329, price18286⟩
  · unfold CheckedAddress
    rw [target55330]
    exact ⟨move55330, price18304⟩
  · unfold CheckedAddress
    rw [target55331]
    exact ⟨move55331, price18289⟩
  · unfold CheckedAddress
    rw [target55332]
    exact ⟨move55332, price18307⟩
  · unfold CheckedAddress
    rw [target55333]
    exact ⟨move55333, price18271⟩
  · unfold CheckedAddress
    rw [target55334]
    exact ⟨move55334, price18293⟩
  · unfold CheckedAddress
    rw [target55335]
    exact ⟨move55335, price18295⟩
  · unfold CheckedAddress
    rw [target55336]
    exact ⟨move55336, price18308⟩
  · unfold CheckedAddress
    rw [target55337]
    exact ⟨move55337, price18308⟩
  · unfold CheckedAddress
    rw [target55338]
    exact ⟨move55338, price18298⟩
  · unfold CheckedAddress
    rw [target55339]
    exact ⟨move55339, price18287⟩
  · unfold CheckedAddress
    rw [target55340]
    exact ⟨move55340, price18279⟩

private theorem move55341 : moveTest 55341 = true := by kernel_check_true
private theorem target55341 : target (flat 55341) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55342 : moveTest 55342 = true := by kernel_check_true
private theorem target55342 : target (flat 55342) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55343 : moveTest 55343 = true := by kernel_check_true
private theorem target55343 : target (flat 55343) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55344 : moveTest 55344 = true := by kernel_check_true
private theorem target55344 : target (flat 55344) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55345 : moveTest 55345 = true := by kernel_check_true
private theorem target55345 : target (flat 55345) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55346 : moveTest 55346 = true := by kernel_check_true
private theorem target55346 : target (flat 55346) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55347 : moveTest 55347 = true := by kernel_check_true
private theorem target55347 : target (flat 55347) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55348 : moveTest 55348 = true := by kernel_check_true
private theorem target55348 : target (flat 55348) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55349 : moveTest 55349 = true := by kernel_check_true
private theorem target55349 : target (flat 55349) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55350 : moveTest 55350 = true := by kernel_check_true
private theorem target55350 : target (flat 55350) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55351 : moveTest 55351 = true := by kernel_check_true
private theorem target55351 : target (flat 55351) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55352 : moveTest 55352 = true := by kernel_check_true
private theorem target55352 : target (flat 55352) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55353 : moveTest 55353 = true := by kernel_check_true
private theorem target55353 : target (flat 55353) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55354 : moveTest 55354 = true := by kernel_check_true
private theorem target55354 : target (flat 55354) = 18314 := of_decide_eq_true (by kernel_check_true)

private theorem move55355 : moveTest 55355 = true := by kernel_check_true
private theorem target55355 : target (flat 55355) = 18311 := of_decide_eq_true (by kernel_check_true)

private theorem move55356 : moveTest 55356 = true := by kernel_check_true
private theorem target55356 : target (flat 55356) = 18288 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 55341 ≤ a) (hi : a < 55357) :
    CheckedAddress a := by
  have choice : a = 55341 ∨ a = 55342 ∨ a = 55343 ∨ a = 55344 ∨ a = 55345 ∨ a = 55346 ∨ a = 55347 ∨ a = 55348 ∨ a = 55349 ∨ a = 55350 ∨ a = 55351 ∨ a = 55352 ∨ a = 55353 ∨ a = 55354 ∨ a = 55355 ∨ a = 55356 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55341]
    exact ⟨move55341, price18281⟩
  · unfold CheckedAddress
    rw [target55342]
    exact ⟨move55342, price18313⟩
  · unfold CheckedAddress
    rw [target55343]
    exact ⟨move55343, price18279⟩
  · unfold CheckedAddress
    rw [target55344]
    exact ⟨move55344, price18287⟩
  · unfold CheckedAddress
    rw [target55345]
    exact ⟨move55345, price18313⟩
  · unfold CheckedAddress
    rw [target55346]
    exact ⟨move55346, price18281⟩
  · unfold CheckedAddress
    rw [target55347]
    exact ⟨move55347, price18298⟩
  · unfold CheckedAddress
    rw [target55348]
    exact ⟨move55348, price18303⟩
  · unfold CheckedAddress
    rw [target55349]
    exact ⟨move55349, price18303⟩
  · unfold CheckedAddress
    rw [target55350]
    exact ⟨move55350, price18280⟩
  · unfold CheckedAddress
    rw [target55351]
    exact ⟨move55351, price18299⟩
  · unfold CheckedAddress
    rw [target55352]
    exact ⟨move55352, price18294⟩
  · unfold CheckedAddress
    rw [target55353]
    exact ⟨move55353, price18291⟩
  · unfold CheckedAddress
    rw [target55354]
    exact ⟨move55354, price18314⟩
  · unfold CheckedAddress
    rw [target55355]
    exact ⟨move55355, price18311⟩
  · unfold CheckedAddress
    rw [target55356]
    exact ⟨move55356, price18288⟩

private theorem move55357 : moveTest 55357 = true := by kernel_check_true
private theorem target55357 : target (flat 55357) = 18296 := of_decide_eq_true (by kernel_check_true)

private theorem move55358 : moveTest 55358 = true := by kernel_check_true
private theorem target55358 : target (flat 55358) = 18306 := of_decide_eq_true (by kernel_check_true)

private theorem move55359 : moveTest 55359 = true := by kernel_check_true
private theorem target55359 : target (flat 55359) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55360 : moveTest 55360 = true := by kernel_check_true
private theorem target55360 : target (flat 55360) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55361 : moveTest 55361 = true := by kernel_check_true
private theorem target55361 : target (flat 55361) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55362 : moveTest 55362 = true := by kernel_check_true
private theorem target55362 : target (flat 55362) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55363 : moveTest 55363 = true := by kernel_check_true
private theorem target55363 : target (flat 55363) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55364 : moveTest 55364 = true := by kernel_check_true
private theorem target55364 : target (flat 55364) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55365 : moveTest 55365 = true := by kernel_check_true
private theorem target55365 : target (flat 55365) = 18312 := of_decide_eq_true (by kernel_check_true)

private theorem move55366 : moveTest 55366 = true := by kernel_check_true
private theorem target55366 : target (flat 55366) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55367 : moveTest 55367 = true := by kernel_check_true
private theorem target55367 : target (flat 55367) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55368 : moveTest 55368 = true := by kernel_check_true
private theorem target55368 : target (flat 55368) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55369 : moveTest 55369 = true := by kernel_check_true
private theorem target55369 : target (flat 55369) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55370 : moveTest 55370 = true := by kernel_check_true
private theorem target55370 : target (flat 55370) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55371 : moveTest 55371 = true := by kernel_check_true
private theorem target55371 : target (flat 55371) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55372 : moveTest 55372 = true := by kernel_check_true
private theorem target55372 : target (flat 55372) = 18295 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 55357 ≤ a) (hi : a < 55373) :
    CheckedAddress a := by
  have choice : a = 55357 ∨ a = 55358 ∨ a = 55359 ∨ a = 55360 ∨ a = 55361 ∨ a = 55362 ∨ a = 55363 ∨ a = 55364 ∨ a = 55365 ∨ a = 55366 ∨ a = 55367 ∨ a = 55368 ∨ a = 55369 ∨ a = 55370 ∨ a = 55371 ∨ a = 55372 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55357]
    exact ⟨move55357, price18296⟩
  · unfold CheckedAddress
    rw [target55358]
    exact ⟨move55358, price18306⟩
  · unfold CheckedAddress
    rw [target55359]
    exact ⟨move55359, price18299⟩
  · unfold CheckedAddress
    rw [target55360]
    exact ⟨move55360, price18280⟩
  · unfold CheckedAddress
    rw [target55361]
    exact ⟨move55361, price18291⟩
  · unfold CheckedAddress
    rw [target55362]
    exact ⟨move55362, price18294⟩
  · unfold CheckedAddress
    rw [target55363]
    exact ⟨move55363, price18305⟩
  · unfold CheckedAddress
    rw [target55364]
    exact ⟨move55364, price18305⟩
  · unfold CheckedAddress
    rw [target55365]
    exact ⟨move55365, price18312⟩
  · unfold CheckedAddress
    rw [target55366]
    exact ⟨move55366, price18300⟩
  · unfold CheckedAddress
    rw [target55367]
    exact ⟨move55367, price18286⟩
  · unfold CheckedAddress
    rw [target55368]
    exact ⟨move55368, price18265⟩
  · unfold CheckedAddress
    rw [target55369]
    exact ⟨move55369, price18304⟩
  · unfold CheckedAddress
    rw [target55370]
    exact ⟨move55370, price18271⟩
  · unfold CheckedAddress
    rw [target55371]
    exact ⟨move55371, price18307⟩
  · unfold CheckedAddress
    rw [target55372]
    exact ⟨move55372, price18295⟩

private theorem move55373 : moveTest 55373 = true := by kernel_check_true
private theorem target55373 : target (flat 55373) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55374 : moveTest 55374 = true := by kernel_check_true
private theorem target55374 : target (flat 55374) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55375 : moveTest 55375 = true := by kernel_check_true
private theorem target55375 : target (flat 55375) = 18270 := of_decide_eq_true (by kernel_check_true)

private theorem move55376 : moveTest 55376 = true := by kernel_check_true
private theorem target55376 : target (flat 55376) = 18309 := of_decide_eq_true (by kernel_check_true)

private theorem move55377 : moveTest 55377 = true := by kernel_check_true
private theorem target55377 : target (flat 55377) = 18301 := of_decide_eq_true (by kernel_check_true)

private theorem move55378 : moveTest 55378 = true := by kernel_check_true
private theorem target55378 : target (flat 55378) = 18264 := of_decide_eq_true (by kernel_check_true)

private theorem move55379 : moveTest 55379 = true := by kernel_check_true
private theorem target55379 : target (flat 55379) = 18290 := of_decide_eq_true (by kernel_check_true)

private theorem move55380 : moveTest 55380 = true := by kernel_check_true
private theorem target55380 : target (flat 55380) = 18292 := of_decide_eq_true (by kernel_check_true)

private theorem move55381 : moveTest 55381 = true := by kernel_check_true
private theorem target55381 : target (flat 55381) = 18297 := of_decide_eq_true (by kernel_check_true)

private theorem move55382 : moveTest 55382 = true := by kernel_check_true
private theorem target55382 : target (flat 55382) = 18264 := of_decide_eq_true (by kernel_check_true)

private theorem move55383 : moveTest 55383 = true := by kernel_check_true
private theorem target55383 : target (flat 55383) = 18301 := of_decide_eq_true (by kernel_check_true)

private theorem move55384 : moveTest 55384 = true := by kernel_check_true
private theorem target55384 : target (flat 55384) = 18290 := of_decide_eq_true (by kernel_check_true)

private theorem move55385 : moveTest 55385 = true := by kernel_check_true
private theorem target55385 : target (flat 55385) = 18309 := of_decide_eq_true (by kernel_check_true)

private theorem move55386 : moveTest 55386 = true := by kernel_check_true
private theorem target55386 : target (flat 55386) = 18270 := of_decide_eq_true (by kernel_check_true)

private theorem move55387 : moveTest 55387 = true := by kernel_check_true
private theorem target55387 : target (flat 55387) = 18292 := of_decide_eq_true (by kernel_check_true)

private theorem move55388 : moveTest 55388 = true := by kernel_check_true
private theorem target55388 : target (flat 55388) = 18297 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 55373 ≤ a) (hi : a < 55389) :
    CheckedAddress a := by
  have choice : a = 55373 ∨ a = 55374 ∨ a = 55375 ∨ a = 55376 ∨ a = 55377 ∨ a = 55378 ∨ a = 55379 ∨ a = 55380 ∨ a = 55381 ∨ a = 55382 ∨ a = 55383 ∨ a = 55384 ∨ a = 55385 ∨ a = 55386 ∨ a = 55387 ∨ a = 55388 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55373]
    exact ⟨move55373, price18293⟩
  · unfold CheckedAddress
    rw [target55374]
    exact ⟨move55374, price18289⟩
  · unfold CheckedAddress
    rw [target55375]
    exact ⟨move55375, price18270⟩
  · unfold CheckedAddress
    rw [target55376]
    exact ⟨move55376, price18309⟩
  · unfold CheckedAddress
    rw [target55377]
    exact ⟨move55377, price18301⟩
  · unfold CheckedAddress
    rw [target55378]
    exact ⟨move55378, price18264⟩
  · unfold CheckedAddress
    rw [target55379]
    exact ⟨move55379, price18290⟩
  · unfold CheckedAddress
    rw [target55380]
    exact ⟨move55380, price18292⟩
  · unfold CheckedAddress
    rw [target55381]
    exact ⟨move55381, price18297⟩
  · unfold CheckedAddress
    rw [target55382]
    exact ⟨move55382, price18264⟩
  · unfold CheckedAddress
    rw [target55383]
    exact ⟨move55383, price18301⟩
  · unfold CheckedAddress
    rw [target55384]
    exact ⟨move55384, price18290⟩
  · unfold CheckedAddress
    rw [target55385]
    exact ⟨move55385, price18309⟩
  · unfold CheckedAddress
    rw [target55386]
    exact ⟨move55386, price18270⟩
  · unfold CheckedAddress
    rw [target55387]
    exact ⟨move55387, price18292⟩
  · unfold CheckedAddress
    rw [target55388]
    exact ⟨move55388, price18297⟩

end Levine.RankThreeLowCharts.Chart265
