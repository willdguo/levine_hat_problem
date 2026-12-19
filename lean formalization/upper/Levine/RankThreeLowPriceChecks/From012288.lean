import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile12288 : Holds test 12288 12292 :=
  @tile test 12288 4 (by kernel_check_true)

private theorem tile12292 : Holds test 12292 12296 :=
  @tile test 12292 4 (by kernel_check_true)

private theorem tile12296 : Holds test 12296 12300 :=
  @tile test 12296 4 (by kernel_check_true)

private theorem tile12300 : Holds test 12300 12304 :=
  @tile test 12300 4 (by kernel_check_true)

private theorem tile12304 : Holds test 12304 12308 :=
  @tile test 12304 4 (by kernel_check_true)

private theorem tile12308 : Holds test 12308 12312 :=
  @tile test 12308 4 (by kernel_check_true)

private theorem tile12312 : Holds test 12312 12316 :=
  @tile test 12312 4 (by kernel_check_true)

private theorem tile12316 : Holds test 12316 12320 :=
  @tile test 12316 4 (by kernel_check_true)

private theorem tile12320 : Holds test 12320 12324 :=
  @tile test 12320 4 (by kernel_check_true)

private theorem tile12324 : Holds test 12324 12328 :=
  @tile test 12324 4 (by kernel_check_true)

private theorem tile12328 : Holds test 12328 12332 :=
  @tile test 12328 4 (by kernel_check_true)

private theorem tile12332 : Holds test 12332 12336 :=
  @tile test 12332 4 (by kernel_check_true)

private theorem tile12336 : Holds test 12336 12340 :=
  @tile test 12336 4 (by kernel_check_true)

private theorem tile12340 : Holds test 12340 12344 :=
  @tile test 12340 4 (by kernel_check_true)

private theorem tile12344 : Holds test 12344 12348 :=
  @tile test 12344 4 (by kernel_check_true)

private theorem tile12348 : Holds test 12348 12352 :=
  @tile test 12348 4 (by kernel_check_true)

private theorem tile12352 : Holds test 12352 12356 :=
  @tile test 12352 4 (by kernel_check_true)

private theorem tile12356 : Holds test 12356 12360 :=
  @tile test 12356 4 (by kernel_check_true)

private theorem tile12360 : Holds test 12360 12364 :=
  @tile test 12360 4 (by kernel_check_true)

private theorem tile12364 : Holds test 12364 12368 :=
  @tile test 12364 4 (by kernel_check_true)

private theorem tile12368 : Holds test 12368 12372 :=
  @tile test 12368 4 (by kernel_check_true)

private theorem tile12372 : Holds test 12372 12376 :=
  @tile test 12372 4 (by kernel_check_true)

private theorem tile12376 : Holds test 12376 12380 :=
  @tile test 12376 4 (by kernel_check_true)

private theorem tile12380 : Holds test 12380 12384 :=
  @tile test 12380 4 (by kernel_check_true)

private theorem tile12384 : Holds test 12384 12388 :=
  @tile test 12384 4 (by kernel_check_true)

private theorem tile12388 : Holds test 12388 12392 :=
  @tile test 12388 4 (by kernel_check_true)

private theorem tile12392 : Holds test 12392 12396 :=
  @tile test 12392 4 (by kernel_check_true)

private theorem tile12396 : Holds test 12396 12400 :=
  @tile test 12396 4 (by kernel_check_true)

private theorem tile12400 : Holds test 12400 12404 :=
  @tile test 12400 4 (by kernel_check_true)

private theorem tile12404 : Holds test 12404 12408 :=
  @tile test 12404 4 (by kernel_check_true)

private theorem tile12408 : Holds test 12408 12412 :=
  @tile test 12408 4 (by kernel_check_true)

private theorem tile12412 : Holds test 12412 12416 :=
  @tile test 12412 4 (by kernel_check_true)

private theorem tile12416 : Holds test 12416 12420 :=
  @tile test 12416 4 (by kernel_check_true)

private theorem tile12420 : Holds test 12420 12424 :=
  @tile test 12420 4 (by kernel_check_true)

private theorem tile12424 : Holds test 12424 12428 :=
  @tile test 12424 4 (by kernel_check_true)

private theorem tile12428 : Holds test 12428 12432 :=
  @tile test 12428 4 (by kernel_check_true)

private theorem tile12432 : Holds test 12432 12436 :=
  @tile test 12432 4 (by kernel_check_true)

private theorem tile12436 : Holds test 12436 12440 :=
  @tile test 12436 4 (by kernel_check_true)

private theorem tile12440 : Holds test 12440 12444 :=
  @tile test 12440 4 (by kernel_check_true)

private theorem tile12444 : Holds test 12444 12448 :=
  @tile test 12444 4 (by kernel_check_true)

private theorem tile12448 : Holds test 12448 12452 :=
  @tile test 12448 4 (by kernel_check_true)

private theorem tile12452 : Holds test 12452 12456 :=
  @tile test 12452 4 (by kernel_check_true)

private theorem tile12456 : Holds test 12456 12460 :=
  @tile test 12456 4 (by kernel_check_true)

private theorem tile12460 : Holds test 12460 12464 :=
  @tile test 12460 4 (by kernel_check_true)

private theorem tile12464 : Holds test 12464 12468 :=
  @tile test 12464 4 (by kernel_check_true)

private theorem tile12468 : Holds test 12468 12469 :=
  @tile test 12468 1 (by kernel_check_true)

private theorem tile12469 : Holds test 12469 12470 :=
  @tile test 12469 1 (by kernel_check_true)

private theorem tile12470 : Holds test 12470 12471 :=
  @tile test 12470 1 (by kernel_check_true)

private theorem tile12471 : Holds test 12471 12472 :=
  @tile test 12471 1 (by kernel_check_true)

private theorem tile12472 : Holds test 12472 12476 :=
  @tile test 12472 4 (by kernel_check_true)

private theorem tile12476 : Holds test 12476 12480 :=
  @tile test 12476 4 (by kernel_check_true)

private theorem tile12480 : Holds test 12480 12484 :=
  @tile test 12480 4 (by kernel_check_true)

private theorem tile12484 : Holds test 12484 12488 :=
  @tile test 12484 4 (by kernel_check_true)

private theorem tile12488 : Holds test 12488 12492 :=
  @tile test 12488 4 (by kernel_check_true)

private theorem tile12492 : Holds test 12492 12496 :=
  @tile test 12492 4 (by kernel_check_true)

private theorem tile12496 : Holds test 12496 12500 :=
  @tile test 12496 4 (by kernel_check_true)

private theorem tile12500 : Holds test 12500 12504 :=
  @tile test 12500 4 (by kernel_check_true)

private theorem tile12504 : Holds test 12504 12508 :=
  @tile test 12504 4 (by kernel_check_true)

private theorem tile12508 : Holds test 12508 12512 :=
  @tile test 12508 4 (by kernel_check_true)

private theorem tile12512 : Holds test 12512 12516 :=
  @tile test 12512 4 (by kernel_check_true)

private theorem tile12516 : Holds test 12516 12520 :=
  @tile test 12516 4 (by kernel_check_true)

private theorem tile12520 : Holds test 12520 12524 :=
  @tile test 12520 4 (by kernel_check_true)

private theorem tile12524 : Holds test 12524 12528 :=
  @tile test 12524 4 (by kernel_check_true)

private theorem tile12528 : Holds test 12528 12532 :=
  @tile test 12528 4 (by kernel_check_true)

private theorem tile12532 : Holds test 12532 12536 :=
  @tile test 12532 4 (by kernel_check_true)

private theorem tile12536 : Holds test 12536 12540 :=
  @tile test 12536 4 (by kernel_check_true)

private theorem tile12540 : Holds test 12540 12544 :=
  @tile test 12540 4 (by kernel_check_true)

theorem rows12288 : Holds test 12288 12544 :=
  (join (join (join (join (join (join tile12288 tile12292) (join tile12296 tile12300)) (join (join tile12304 tile12308) (join tile12312 tile12316))) (join (join (join tile12320 tile12324) (join tile12328 tile12332)) (join (join tile12336 tile12340) (join tile12344 tile12348)))) (join (join (join (join tile12352 tile12356) (join tile12360 tile12364)) (join (join tile12368 tile12372) (join tile12376 tile12380))) (join (join (join tile12384 tile12388) (join tile12392 tile12396)) (join (join tile12400 tile12404) (join tile12408 (join tile12412 tile12416)))))) (join (join (join (join (join tile12420 tile12424) (join tile12428 tile12432)) (join (join tile12436 tile12440) (join tile12444 tile12448))) (join (join (join tile12452 tile12456) (join tile12460 tile12464)) (join (join tile12468 tile12469) (join tile12470 (join tile12471 tile12472))))) (join (join (join (join tile12476 tile12480) (join tile12484 tile12488)) (join (join tile12492 tile12496) (join tile12500 tile12504))) (join (join (join tile12508 tile12512) (join tile12516 tile12520)) (join (join tile12524 tile12528) (join tile12532 (join tile12536 tile12540)))))))

end Levine.RankThreeLowModel
