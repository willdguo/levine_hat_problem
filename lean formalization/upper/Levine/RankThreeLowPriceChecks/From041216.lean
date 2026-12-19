import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile41216 : Holds test 41216 41220 :=
  @tile test 41216 4 (by kernel_check_true)

private theorem tile41220 : Holds test 41220 41224 :=
  @tile test 41220 4 (by kernel_check_true)

private theorem tile41224 : Holds test 41224 41228 :=
  @tile test 41224 4 (by kernel_check_true)

private theorem tile41228 : Holds test 41228 41232 :=
  @tile test 41228 4 (by kernel_check_true)

private theorem tile41232 : Holds test 41232 41236 :=
  @tile test 41232 4 (by kernel_check_true)

private theorem tile41236 : Holds test 41236 41240 :=
  @tile test 41236 4 (by kernel_check_true)

private theorem tile41240 : Holds test 41240 41244 :=
  @tile test 41240 4 (by kernel_check_true)

private theorem tile41244 : Holds test 41244 41248 :=
  @tile test 41244 4 (by kernel_check_true)

private theorem tile41248 : Holds test 41248 41252 :=
  @tile test 41248 4 (by kernel_check_true)

private theorem tile41252 : Holds test 41252 41256 :=
  @tile test 41252 4 (by kernel_check_true)

private theorem tile41256 : Holds test 41256 41260 :=
  @tile test 41256 4 (by kernel_check_true)

private theorem tile41260 : Holds test 41260 41264 :=
  @tile test 41260 4 (by kernel_check_true)

private theorem tile41264 : Holds test 41264 41268 :=
  @tile test 41264 4 (by kernel_check_true)

private theorem tile41268 : Holds test 41268 41272 :=
  @tile test 41268 4 (by kernel_check_true)

private theorem tile41272 : Holds test 41272 41276 :=
  @tile test 41272 4 (by kernel_check_true)

private theorem tile41276 : Holds test 41276 41280 :=
  @tile test 41276 4 (by kernel_check_true)

private theorem tile41280 : Holds test 41280 41284 :=
  @tile test 41280 4 (by kernel_check_true)

private theorem tile41284 : Holds test 41284 41288 :=
  @tile test 41284 4 (by kernel_check_true)

private theorem tile41288 : Holds test 41288 41292 :=
  @tile test 41288 4 (by kernel_check_true)

private theorem tile41292 : Holds test 41292 41296 :=
  @tile test 41292 4 (by kernel_check_true)

private theorem tile41296 : Holds test 41296 41300 :=
  @tile test 41296 4 (by kernel_check_true)

private theorem tile41300 : Holds test 41300 41304 :=
  @tile test 41300 4 (by kernel_check_true)

private theorem tile41304 : Holds test 41304 41308 :=
  @tile test 41304 4 (by kernel_check_true)

private theorem tile41308 : Holds test 41308 41312 :=
  @tile test 41308 4 (by kernel_check_true)

private theorem tile41312 : Holds test 41312 41316 :=
  @tile test 41312 4 (by kernel_check_true)

private theorem tile41316 : Holds test 41316 41320 :=
  @tile test 41316 4 (by kernel_check_true)

private theorem tile41320 : Holds test 41320 41324 :=
  @tile test 41320 4 (by kernel_check_true)

private theorem tile41324 : Holds test 41324 41328 :=
  @tile test 41324 4 (by kernel_check_true)

private theorem tile41328 : Holds test 41328 41332 :=
  @tile test 41328 4 (by kernel_check_true)

private theorem tile41332 : Holds test 41332 41336 :=
  @tile test 41332 4 (by kernel_check_true)

private theorem tile41336 : Holds test 41336 41340 :=
  @tile test 41336 4 (by kernel_check_true)

private theorem tile41340 : Holds test 41340 41344 :=
  @tile test 41340 4 (by kernel_check_true)

private theorem tile41344 : Holds test 41344 41348 :=
  @tile test 41344 4 (by kernel_check_true)

private theorem tile41348 : Holds test 41348 41352 :=
  @tile test 41348 4 (by kernel_check_true)

private theorem tile41352 : Holds test 41352 41356 :=
  @tile test 41352 4 (by kernel_check_true)

private theorem tile41356 : Holds test 41356 41360 :=
  @tile test 41356 4 (by kernel_check_true)

private theorem tile41360 : Holds test 41360 41364 :=
  @tile test 41360 4 (by kernel_check_true)

private theorem tile41364 : Holds test 41364 41368 :=
  @tile test 41364 4 (by kernel_check_true)

private theorem tile41368 : Holds test 41368 41372 :=
  @tile test 41368 4 (by kernel_check_true)

private theorem tile41372 : Holds test 41372 41376 :=
  @tile test 41372 4 (by kernel_check_true)

private theorem tile41376 : Holds test 41376 41380 :=
  @tile test 41376 4 (by kernel_check_true)

private theorem tile41380 : Holds test 41380 41384 :=
  @tile test 41380 4 (by kernel_check_true)

private theorem tile41384 : Holds test 41384 41388 :=
  @tile test 41384 4 (by kernel_check_true)

private theorem tile41388 : Holds test 41388 41392 :=
  @tile test 41388 4 (by kernel_check_true)

private theorem tile41392 : Holds test 41392 41396 :=
  @tile test 41392 4 (by kernel_check_true)

private theorem tile41396 : Holds test 41396 41400 :=
  @tile test 41396 4 (by kernel_check_true)

private theorem tile41400 : Holds test 41400 41404 :=
  @tile test 41400 4 (by kernel_check_true)

private theorem tile41404 : Holds test 41404 41408 :=
  @tile test 41404 4 (by kernel_check_true)

private theorem tile41408 : Holds test 41408 41412 :=
  @tile test 41408 4 (by kernel_check_true)

private theorem tile41412 : Holds test 41412 41416 :=
  @tile test 41412 4 (by kernel_check_true)

private theorem tile41416 : Holds test 41416 41420 :=
  @tile test 41416 4 (by kernel_check_true)

private theorem tile41420 : Holds test 41420 41424 :=
  @tile test 41420 4 (by kernel_check_true)

private theorem tile41424 : Holds test 41424 41428 :=
  @tile test 41424 4 (by kernel_check_true)

private theorem tile41428 : Holds test 41428 41432 :=
  @tile test 41428 4 (by kernel_check_true)

private theorem tile41432 : Holds test 41432 41436 :=
  @tile test 41432 4 (by kernel_check_true)

private theorem tile41436 : Holds test 41436 41440 :=
  @tile test 41436 4 (by kernel_check_true)

private theorem tile41440 : Holds test 41440 41444 :=
  @tile test 41440 4 (by kernel_check_true)

private theorem tile41444 : Holds test 41444 41448 :=
  @tile test 41444 4 (by kernel_check_true)

private theorem tile41448 : Holds test 41448 41452 :=
  @tile test 41448 4 (by kernel_check_true)

private theorem tile41452 : Holds test 41452 41456 :=
  @tile test 41452 4 (by kernel_check_true)

private theorem tile41456 : Holds test 41456 41460 :=
  @tile test 41456 4 (by kernel_check_true)

private theorem tile41460 : Holds test 41460 41464 :=
  @tile test 41460 4 (by kernel_check_true)

private theorem tile41464 : Holds test 41464 41468 :=
  @tile test 41464 4 (by kernel_check_true)

private theorem tile41468 : Holds test 41468 41472 :=
  @tile test 41468 4 (by kernel_check_true)

theorem rows41216 : Holds test 41216 41472 :=
  (join (join (join (join (join (join tile41216 tile41220) (join tile41224 tile41228)) (join (join tile41232 tile41236) (join tile41240 tile41244))) (join (join (join tile41248 tile41252) (join tile41256 tile41260)) (join (join tile41264 tile41268) (join tile41272 tile41276)))) (join (join (join (join tile41280 tile41284) (join tile41288 tile41292)) (join (join tile41296 tile41300) (join tile41304 tile41308))) (join (join (join tile41312 tile41316) (join tile41320 tile41324)) (join (join tile41328 tile41332) (join tile41336 tile41340))))) (join (join (join (join (join tile41344 tile41348) (join tile41352 tile41356)) (join (join tile41360 tile41364) (join tile41368 tile41372))) (join (join (join tile41376 tile41380) (join tile41384 tile41388)) (join (join tile41392 tile41396) (join tile41400 tile41404)))) (join (join (join (join tile41408 tile41412) (join tile41416 tile41420)) (join (join tile41424 tile41428) (join tile41432 tile41436))) (join (join (join tile41440 tile41444) (join tile41448 tile41452)) (join (join tile41456 tile41460) (join tile41464 tile41468))))))

end Levine.RankThreeLowModel
