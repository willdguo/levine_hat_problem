import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile23296 : Holds test 23296 23300 :=
  @tile test 23296 4 (by kernel_check_true)

private theorem tile23300 : Holds test 23300 23304 :=
  @tile test 23300 4 (by kernel_check_true)

private theorem tile23304 : Holds test 23304 23308 :=
  @tile test 23304 4 (by kernel_check_true)

private theorem tile23308 : Holds test 23308 23312 :=
  @tile test 23308 4 (by kernel_check_true)

private theorem tile23312 : Holds test 23312 23316 :=
  @tile test 23312 4 (by kernel_check_true)

private theorem tile23316 : Holds test 23316 23320 :=
  @tile test 23316 4 (by kernel_check_true)

private theorem tile23320 : Holds test 23320 23324 :=
  @tile test 23320 4 (by kernel_check_true)

private theorem tile23324 : Holds test 23324 23328 :=
  @tile test 23324 4 (by kernel_check_true)

private theorem tile23328 : Holds test 23328 23332 :=
  @tile test 23328 4 (by kernel_check_true)

private theorem tile23332 : Holds test 23332 23336 :=
  @tile test 23332 4 (by kernel_check_true)

private theorem tile23336 : Holds test 23336 23340 :=
  @tile test 23336 4 (by kernel_check_true)

private theorem tile23340 : Holds test 23340 23344 :=
  @tile test 23340 4 (by kernel_check_true)

private theorem tile23344 : Holds test 23344 23348 :=
  @tile test 23344 4 (by kernel_check_true)

private theorem tile23348 : Holds test 23348 23352 :=
  @tile test 23348 4 (by kernel_check_true)

private theorem tile23352 : Holds test 23352 23356 :=
  @tile test 23352 4 (by kernel_check_true)

private theorem tile23356 : Holds test 23356 23360 :=
  @tile test 23356 4 (by kernel_check_true)

private theorem tile23360 : Holds test 23360 23364 :=
  @tile test 23360 4 (by kernel_check_true)

private theorem tile23364 : Holds test 23364 23368 :=
  @tile test 23364 4 (by kernel_check_true)

private theorem tile23368 : Holds test 23368 23372 :=
  @tile test 23368 4 (by kernel_check_true)

private theorem tile23372 : Holds test 23372 23376 :=
  @tile test 23372 4 (by kernel_check_true)

private theorem tile23376 : Holds test 23376 23380 :=
  @tile test 23376 4 (by kernel_check_true)

private theorem tile23380 : Holds test 23380 23384 :=
  @tile test 23380 4 (by kernel_check_true)

private theorem tile23384 : Holds test 23384 23388 :=
  @tile test 23384 4 (by kernel_check_true)

private theorem tile23388 : Holds test 23388 23392 :=
  @tile test 23388 4 (by kernel_check_true)

private theorem tile23392 : Holds test 23392 23396 :=
  @tile test 23392 4 (by kernel_check_true)

private theorem tile23396 : Holds test 23396 23400 :=
  @tile test 23396 4 (by kernel_check_true)

private theorem tile23400 : Holds test 23400 23404 :=
  @tile test 23400 4 (by kernel_check_true)

private theorem tile23404 : Holds test 23404 23408 :=
  @tile test 23404 4 (by kernel_check_true)

private theorem tile23408 : Holds test 23408 23412 :=
  @tile test 23408 4 (by kernel_check_true)

private theorem tile23412 : Holds test 23412 23416 :=
  @tile test 23412 4 (by kernel_check_true)

private theorem tile23416 : Holds test 23416 23420 :=
  @tile test 23416 4 (by kernel_check_true)

private theorem tile23420 : Holds test 23420 23424 :=
  @tile test 23420 4 (by kernel_check_true)

private theorem tile23424 : Holds test 23424 23428 :=
  @tile test 23424 4 (by kernel_check_true)

private theorem tile23428 : Holds test 23428 23432 :=
  @tile test 23428 4 (by kernel_check_true)

private theorem tile23432 : Holds test 23432 23436 :=
  @tile test 23432 4 (by kernel_check_true)

private theorem tile23436 : Holds test 23436 23440 :=
  @tile test 23436 4 (by kernel_check_true)

private theorem tile23440 : Holds test 23440 23444 :=
  @tile test 23440 4 (by kernel_check_true)

private theorem tile23444 : Holds test 23444 23448 :=
  @tile test 23444 4 (by kernel_check_true)

private theorem tile23448 : Holds test 23448 23452 :=
  @tile test 23448 4 (by kernel_check_true)

private theorem tile23452 : Holds test 23452 23456 :=
  @tile test 23452 4 (by kernel_check_true)

private theorem tile23456 : Holds test 23456 23460 :=
  @tile test 23456 4 (by kernel_check_true)

private theorem tile23460 : Holds test 23460 23464 :=
  @tile test 23460 4 (by kernel_check_true)

private theorem tile23464 : Holds test 23464 23468 :=
  @tile test 23464 4 (by kernel_check_true)

private theorem tile23468 : Holds test 23468 23472 :=
  @tile test 23468 4 (by kernel_check_true)

private theorem tile23472 : Holds test 23472 23476 :=
  @tile test 23472 4 (by kernel_check_true)

private theorem tile23476 : Holds test 23476 23480 :=
  @tile test 23476 4 (by kernel_check_true)

private theorem tile23480 : Holds test 23480 23484 :=
  @tile test 23480 4 (by kernel_check_true)

private theorem tile23484 : Holds test 23484 23488 :=
  @tile test 23484 4 (by kernel_check_true)

private theorem tile23488 : Holds test 23488 23492 :=
  @tile test 23488 4 (by kernel_check_true)

private theorem tile23492 : Holds test 23492 23496 :=
  @tile test 23492 4 (by kernel_check_true)

private theorem tile23496 : Holds test 23496 23500 :=
  @tile test 23496 4 (by kernel_check_true)

private theorem tile23500 : Holds test 23500 23504 :=
  @tile test 23500 4 (by kernel_check_true)

private theorem tile23504 : Holds test 23504 23508 :=
  @tile test 23504 4 (by kernel_check_true)

private theorem tile23508 : Holds test 23508 23512 :=
  @tile test 23508 4 (by kernel_check_true)

private theorem tile23512 : Holds test 23512 23516 :=
  @tile test 23512 4 (by kernel_check_true)

private theorem tile23516 : Holds test 23516 23520 :=
  @tile test 23516 4 (by kernel_check_true)

private theorem tile23520 : Holds test 23520 23524 :=
  @tile test 23520 4 (by kernel_check_true)

private theorem tile23524 : Holds test 23524 23528 :=
  @tile test 23524 4 (by kernel_check_true)

private theorem tile23528 : Holds test 23528 23532 :=
  @tile test 23528 4 (by kernel_check_true)

private theorem tile23532 : Holds test 23532 23536 :=
  @tile test 23532 4 (by kernel_check_true)

private theorem tile23536 : Holds test 23536 23540 :=
  @tile test 23536 4 (by kernel_check_true)

private theorem tile23540 : Holds test 23540 23544 :=
  @tile test 23540 4 (by kernel_check_true)

private theorem tile23544 : Holds test 23544 23548 :=
  @tile test 23544 4 (by kernel_check_true)

private theorem tile23548 : Holds test 23548 23552 :=
  @tile test 23548 4 (by kernel_check_true)

theorem rows23296 : Holds test 23296 23552 :=
  (join (join (join (join (join (join tile23296 tile23300) (join tile23304 tile23308)) (join (join tile23312 tile23316) (join tile23320 tile23324))) (join (join (join tile23328 tile23332) (join tile23336 tile23340)) (join (join tile23344 tile23348) (join tile23352 tile23356)))) (join (join (join (join tile23360 tile23364) (join tile23368 tile23372)) (join (join tile23376 tile23380) (join tile23384 tile23388))) (join (join (join tile23392 tile23396) (join tile23400 tile23404)) (join (join tile23408 tile23412) (join tile23416 tile23420))))) (join (join (join (join (join tile23424 tile23428) (join tile23432 tile23436)) (join (join tile23440 tile23444) (join tile23448 tile23452))) (join (join (join tile23456 tile23460) (join tile23464 tile23468)) (join (join tile23472 tile23476) (join tile23480 tile23484)))) (join (join (join (join tile23488 tile23492) (join tile23496 tile23500)) (join (join tile23504 tile23508) (join tile23512 tile23516))) (join (join (join tile23520 tile23524) (join tile23528 tile23532)) (join (join tile23536 tile23540) (join tile23544 tile23548))))))

end Levine.RankThreeLowModel
