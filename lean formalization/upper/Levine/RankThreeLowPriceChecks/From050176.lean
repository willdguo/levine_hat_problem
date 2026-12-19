import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile50176 : Holds test 50176 50180 :=
  @tile test 50176 4 (by kernel_check_true)

private theorem tile50180 : Holds test 50180 50184 :=
  @tile test 50180 4 (by kernel_check_true)

private theorem tile50184 : Holds test 50184 50188 :=
  @tile test 50184 4 (by kernel_check_true)

private theorem tile50188 : Holds test 50188 50192 :=
  @tile test 50188 4 (by kernel_check_true)

private theorem tile50192 : Holds test 50192 50196 :=
  @tile test 50192 4 (by kernel_check_true)

private theorem tile50196 : Holds test 50196 50200 :=
  @tile test 50196 4 (by kernel_check_true)

private theorem tile50200 : Holds test 50200 50204 :=
  @tile test 50200 4 (by kernel_check_true)

private theorem tile50204 : Holds test 50204 50208 :=
  @tile test 50204 4 (by kernel_check_true)

private theorem tile50208 : Holds test 50208 50212 :=
  @tile test 50208 4 (by kernel_check_true)

private theorem tile50212 : Holds test 50212 50216 :=
  @tile test 50212 4 (by kernel_check_true)

private theorem tile50216 : Holds test 50216 50220 :=
  @tile test 50216 4 (by kernel_check_true)

private theorem tile50220 : Holds test 50220 50224 :=
  @tile test 50220 4 (by kernel_check_true)

private theorem tile50224 : Holds test 50224 50228 :=
  @tile test 50224 4 (by kernel_check_true)

private theorem tile50228 : Holds test 50228 50232 :=
  @tile test 50228 4 (by kernel_check_true)

private theorem tile50232 : Holds test 50232 50236 :=
  @tile test 50232 4 (by kernel_check_true)

private theorem tile50236 : Holds test 50236 50240 :=
  @tile test 50236 4 (by kernel_check_true)

private theorem tile50240 : Holds test 50240 50244 :=
  @tile test 50240 4 (by kernel_check_true)

private theorem tile50244 : Holds test 50244 50248 :=
  @tile test 50244 4 (by kernel_check_true)

private theorem tile50248 : Holds test 50248 50252 :=
  @tile test 50248 4 (by kernel_check_true)

private theorem tile50252 : Holds test 50252 50256 :=
  @tile test 50252 4 (by kernel_check_true)

private theorem tile50256 : Holds test 50256 50260 :=
  @tile test 50256 4 (by kernel_check_true)

private theorem tile50260 : Holds test 50260 50264 :=
  @tile test 50260 4 (by kernel_check_true)

private theorem tile50264 : Holds test 50264 50268 :=
  @tile test 50264 4 (by kernel_check_true)

private theorem tile50268 : Holds test 50268 50272 :=
  @tile test 50268 4 (by kernel_check_true)

private theorem tile50272 : Holds test 50272 50276 :=
  @tile test 50272 4 (by kernel_check_true)

private theorem tile50276 : Holds test 50276 50280 :=
  @tile test 50276 4 (by kernel_check_true)

private theorem tile50280 : Holds test 50280 50284 :=
  @tile test 50280 4 (by kernel_check_true)

private theorem tile50284 : Holds test 50284 50288 :=
  @tile test 50284 4 (by kernel_check_true)

private theorem tile50288 : Holds test 50288 50292 :=
  @tile test 50288 4 (by kernel_check_true)

private theorem tile50292 : Holds test 50292 50296 :=
  @tile test 50292 4 (by kernel_check_true)

private theorem tile50296 : Holds test 50296 50300 :=
  @tile test 50296 4 (by kernel_check_true)

private theorem tile50300 : Holds test 50300 50304 :=
  @tile test 50300 4 (by kernel_check_true)

private theorem tile50304 : Holds test 50304 50308 :=
  @tile test 50304 4 (by kernel_check_true)

private theorem tile50308 : Holds test 50308 50312 :=
  @tile test 50308 4 (by kernel_check_true)

private theorem tile50312 : Holds test 50312 50316 :=
  @tile test 50312 4 (by kernel_check_true)

private theorem tile50316 : Holds test 50316 50320 :=
  @tile test 50316 4 (by kernel_check_true)

private theorem tile50320 : Holds test 50320 50324 :=
  @tile test 50320 4 (by kernel_check_true)

private theorem tile50324 : Holds test 50324 50328 :=
  @tile test 50324 4 (by kernel_check_true)

private theorem tile50328 : Holds test 50328 50332 :=
  @tile test 50328 4 (by kernel_check_true)

private theorem tile50332 : Holds test 50332 50336 :=
  @tile test 50332 4 (by kernel_check_true)

private theorem tile50336 : Holds test 50336 50340 :=
  @tile test 50336 4 (by kernel_check_true)

private theorem tile50340 : Holds test 50340 50344 :=
  @tile test 50340 4 (by kernel_check_true)

private theorem tile50344 : Holds test 50344 50348 :=
  @tile test 50344 4 (by kernel_check_true)

private theorem tile50348 : Holds test 50348 50352 :=
  @tile test 50348 4 (by kernel_check_true)

private theorem tile50352 : Holds test 50352 50356 :=
  @tile test 50352 4 (by kernel_check_true)

private theorem tile50356 : Holds test 50356 50360 :=
  @tile test 50356 4 (by kernel_check_true)

private theorem tile50360 : Holds test 50360 50364 :=
  @tile test 50360 4 (by kernel_check_true)

private theorem tile50364 : Holds test 50364 50368 :=
  @tile test 50364 4 (by kernel_check_true)

private theorem tile50368 : Holds test 50368 50372 :=
  @tile test 50368 4 (by kernel_check_true)

private theorem tile50372 : Holds test 50372 50376 :=
  @tile test 50372 4 (by kernel_check_true)

private theorem tile50376 : Holds test 50376 50380 :=
  @tile test 50376 4 (by kernel_check_true)

private theorem tile50380 : Holds test 50380 50384 :=
  @tile test 50380 4 (by kernel_check_true)

private theorem tile50384 : Holds test 50384 50388 :=
  @tile test 50384 4 (by kernel_check_true)

private theorem tile50388 : Holds test 50388 50392 :=
  @tile test 50388 4 (by kernel_check_true)

private theorem tile50392 : Holds test 50392 50396 :=
  @tile test 50392 4 (by kernel_check_true)

private theorem tile50396 : Holds test 50396 50400 :=
  @tile test 50396 4 (by kernel_check_true)

private theorem tile50400 : Holds test 50400 50404 :=
  @tile test 50400 4 (by kernel_check_true)

private theorem tile50404 : Holds test 50404 50408 :=
  @tile test 50404 4 (by kernel_check_true)

private theorem tile50408 : Holds test 50408 50412 :=
  @tile test 50408 4 (by kernel_check_true)

private theorem tile50412 : Holds test 50412 50416 :=
  @tile test 50412 4 (by kernel_check_true)

private theorem tile50416 : Holds test 50416 50420 :=
  @tile test 50416 4 (by kernel_check_true)

private theorem tile50420 : Holds test 50420 50424 :=
  @tile test 50420 4 (by kernel_check_true)

private theorem tile50424 : Holds test 50424 50428 :=
  @tile test 50424 4 (by kernel_check_true)

private theorem tile50428 : Holds test 50428 50432 :=
  @tile test 50428 4 (by kernel_check_true)

theorem rows50176 : Holds test 50176 50432 :=
  (join (join (join (join (join (join tile50176 tile50180) (join tile50184 tile50188)) (join (join tile50192 tile50196) (join tile50200 tile50204))) (join (join (join tile50208 tile50212) (join tile50216 tile50220)) (join (join tile50224 tile50228) (join tile50232 tile50236)))) (join (join (join (join tile50240 tile50244) (join tile50248 tile50252)) (join (join tile50256 tile50260) (join tile50264 tile50268))) (join (join (join tile50272 tile50276) (join tile50280 tile50284)) (join (join tile50288 tile50292) (join tile50296 tile50300))))) (join (join (join (join (join tile50304 tile50308) (join tile50312 tile50316)) (join (join tile50320 tile50324) (join tile50328 tile50332))) (join (join (join tile50336 tile50340) (join tile50344 tile50348)) (join (join tile50352 tile50356) (join tile50360 tile50364)))) (join (join (join (join tile50368 tile50372) (join tile50376 tile50380)) (join (join tile50384 tile50388) (join tile50392 tile50396))) (join (join (join tile50400 tile50404) (join tile50408 tile50412)) (join (join tile50416 tile50420) (join tile50424 tile50428))))))

end Levine.RankThreeLowModel
