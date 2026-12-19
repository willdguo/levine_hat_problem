import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile11264 : Holds test 11264 11268 :=
  @tile test 11264 4 (by kernel_check_true)

private theorem tile11268 : Holds test 11268 11272 :=
  @tile test 11268 4 (by kernel_check_true)

private theorem tile11272 : Holds test 11272 11276 :=
  @tile test 11272 4 (by kernel_check_true)

private theorem tile11276 : Holds test 11276 11280 :=
  @tile test 11276 4 (by kernel_check_true)

private theorem tile11280 : Holds test 11280 11284 :=
  @tile test 11280 4 (by kernel_check_true)

private theorem tile11284 : Holds test 11284 11288 :=
  @tile test 11284 4 (by kernel_check_true)

private theorem tile11288 : Holds test 11288 11292 :=
  @tile test 11288 4 (by kernel_check_true)

private theorem tile11292 : Holds test 11292 11296 :=
  @tile test 11292 4 (by kernel_check_true)

private theorem tile11296 : Holds test 11296 11300 :=
  @tile test 11296 4 (by kernel_check_true)

private theorem tile11300 : Holds test 11300 11304 :=
  @tile test 11300 4 (by kernel_check_true)

private theorem tile11304 : Holds test 11304 11308 :=
  @tile test 11304 4 (by kernel_check_true)

private theorem tile11308 : Holds test 11308 11312 :=
  @tile test 11308 4 (by kernel_check_true)

private theorem tile11312 : Holds test 11312 11316 :=
  @tile test 11312 4 (by kernel_check_true)

private theorem tile11316 : Holds test 11316 11320 :=
  @tile test 11316 4 (by kernel_check_true)

private theorem tile11320 : Holds test 11320 11324 :=
  @tile test 11320 4 (by kernel_check_true)

private theorem tile11324 : Holds test 11324 11328 :=
  @tile test 11324 4 (by kernel_check_true)

private theorem tile11328 : Holds test 11328 11332 :=
  @tile test 11328 4 (by kernel_check_true)

private theorem tile11332 : Holds test 11332 11336 :=
  @tile test 11332 4 (by kernel_check_true)

private theorem tile11336 : Holds test 11336 11340 :=
  @tile test 11336 4 (by kernel_check_true)

private theorem tile11340 : Holds test 11340 11344 :=
  @tile test 11340 4 (by kernel_check_true)

private theorem tile11344 : Holds test 11344 11348 :=
  @tile test 11344 4 (by kernel_check_true)

private theorem tile11348 : Holds test 11348 11352 :=
  @tile test 11348 4 (by kernel_check_true)

private theorem tile11352 : Holds test 11352 11356 :=
  @tile test 11352 4 (by kernel_check_true)

private theorem tile11356 : Holds test 11356 11360 :=
  @tile test 11356 4 (by kernel_check_true)

private theorem tile11360 : Holds test 11360 11364 :=
  @tile test 11360 4 (by kernel_check_true)

private theorem tile11364 : Holds test 11364 11368 :=
  @tile test 11364 4 (by kernel_check_true)

private theorem tile11368 : Holds test 11368 11372 :=
  @tile test 11368 4 (by kernel_check_true)

private theorem tile11372 : Holds test 11372 11376 :=
  @tile test 11372 4 (by kernel_check_true)

private theorem tile11376 : Holds test 11376 11380 :=
  @tile test 11376 4 (by kernel_check_true)

private theorem tile11380 : Holds test 11380 11384 :=
  @tile test 11380 4 (by kernel_check_true)

private theorem tile11384 : Holds test 11384 11388 :=
  @tile test 11384 4 (by kernel_check_true)

private theorem tile11388 : Holds test 11388 11392 :=
  @tile test 11388 4 (by kernel_check_true)

private theorem tile11392 : Holds test 11392 11396 :=
  @tile test 11392 4 (by kernel_check_true)

private theorem tile11396 : Holds test 11396 11400 :=
  @tile test 11396 4 (by kernel_check_true)

private theorem tile11400 : Holds test 11400 11404 :=
  @tile test 11400 4 (by kernel_check_true)

private theorem tile11404 : Holds test 11404 11408 :=
  @tile test 11404 4 (by kernel_check_true)

private theorem tile11408 : Holds test 11408 11412 :=
  @tile test 11408 4 (by kernel_check_true)

private theorem tile11412 : Holds test 11412 11416 :=
  @tile test 11412 4 (by kernel_check_true)

private theorem tile11416 : Holds test 11416 11420 :=
  @tile test 11416 4 (by kernel_check_true)

private theorem tile11420 : Holds test 11420 11424 :=
  @tile test 11420 4 (by kernel_check_true)

private theorem tile11424 : Holds test 11424 11428 :=
  @tile test 11424 4 (by kernel_check_true)

private theorem tile11428 : Holds test 11428 11432 :=
  @tile test 11428 4 (by kernel_check_true)

private theorem tile11432 : Holds test 11432 11436 :=
  @tile test 11432 4 (by kernel_check_true)

private theorem tile11436 : Holds test 11436 11440 :=
  @tile test 11436 4 (by kernel_check_true)

private theorem tile11440 : Holds test 11440 11444 :=
  @tile test 11440 4 (by kernel_check_true)

private theorem tile11444 : Holds test 11444 11448 :=
  @tile test 11444 4 (by kernel_check_true)

private theorem tile11448 : Holds test 11448 11452 :=
  @tile test 11448 4 (by kernel_check_true)

private theorem tile11452 : Holds test 11452 11456 :=
  @tile test 11452 4 (by kernel_check_true)

private theorem tile11456 : Holds test 11456 11460 :=
  @tile test 11456 4 (by kernel_check_true)

private theorem tile11460 : Holds test 11460 11464 :=
  @tile test 11460 4 (by kernel_check_true)

private theorem tile11464 : Holds test 11464 11468 :=
  @tile test 11464 4 (by kernel_check_true)

private theorem tile11468 : Holds test 11468 11472 :=
  @tile test 11468 4 (by kernel_check_true)

private theorem tile11472 : Holds test 11472 11476 :=
  @tile test 11472 4 (by kernel_check_true)

private theorem tile11476 : Holds test 11476 11480 :=
  @tile test 11476 4 (by kernel_check_true)

private theorem tile11480 : Holds test 11480 11484 :=
  @tile test 11480 4 (by kernel_check_true)

private theorem tile11484 : Holds test 11484 11488 :=
  @tile test 11484 4 (by kernel_check_true)

private theorem tile11488 : Holds test 11488 11492 :=
  @tile test 11488 4 (by kernel_check_true)

private theorem tile11492 : Holds test 11492 11496 :=
  @tile test 11492 4 (by kernel_check_true)

private theorem tile11496 : Holds test 11496 11500 :=
  @tile test 11496 4 (by kernel_check_true)

private theorem tile11500 : Holds test 11500 11504 :=
  @tile test 11500 4 (by kernel_check_true)

private theorem tile11504 : Holds test 11504 11508 :=
  @tile test 11504 4 (by kernel_check_true)

private theorem tile11508 : Holds test 11508 11512 :=
  @tile test 11508 4 (by kernel_check_true)

private theorem tile11512 : Holds test 11512 11516 :=
  @tile test 11512 4 (by kernel_check_true)

private theorem tile11516 : Holds test 11516 11520 :=
  @tile test 11516 4 (by kernel_check_true)

theorem rows11264 : Holds test 11264 11520 :=
  (join (join (join (join (join (join tile11264 tile11268) (join tile11272 tile11276)) (join (join tile11280 tile11284) (join tile11288 tile11292))) (join (join (join tile11296 tile11300) (join tile11304 tile11308)) (join (join tile11312 tile11316) (join tile11320 tile11324)))) (join (join (join (join tile11328 tile11332) (join tile11336 tile11340)) (join (join tile11344 tile11348) (join tile11352 tile11356))) (join (join (join tile11360 tile11364) (join tile11368 tile11372)) (join (join tile11376 tile11380) (join tile11384 tile11388))))) (join (join (join (join (join tile11392 tile11396) (join tile11400 tile11404)) (join (join tile11408 tile11412) (join tile11416 tile11420))) (join (join (join tile11424 tile11428) (join tile11432 tile11436)) (join (join tile11440 tile11444) (join tile11448 tile11452)))) (join (join (join (join tile11456 tile11460) (join tile11464 tile11468)) (join (join tile11472 tile11476) (join tile11480 tile11484))) (join (join (join tile11488 tile11492) (join tile11496 tile11500)) (join (join tile11504 tile11508) (join tile11512 tile11516))))))

end Levine.RankThreeLowModel
