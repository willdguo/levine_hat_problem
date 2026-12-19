import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile13312 : Holds test 13312 13316 :=
  @tile test 13312 4 (by kernel_check_true)

private theorem tile13316 : Holds test 13316 13320 :=
  @tile test 13316 4 (by kernel_check_true)

private theorem tile13320 : Holds test 13320 13324 :=
  @tile test 13320 4 (by kernel_check_true)

private theorem tile13324 : Holds test 13324 13328 :=
  @tile test 13324 4 (by kernel_check_true)

private theorem tile13328 : Holds test 13328 13332 :=
  @tile test 13328 4 (by kernel_check_true)

private theorem tile13332 : Holds test 13332 13336 :=
  @tile test 13332 4 (by kernel_check_true)

private theorem tile13336 : Holds test 13336 13340 :=
  @tile test 13336 4 (by kernel_check_true)

private theorem tile13340 : Holds test 13340 13344 :=
  @tile test 13340 4 (by kernel_check_true)

private theorem tile13344 : Holds test 13344 13348 :=
  @tile test 13344 4 (by kernel_check_true)

private theorem tile13348 : Holds test 13348 13352 :=
  @tile test 13348 4 (by kernel_check_true)

private theorem tile13352 : Holds test 13352 13356 :=
  @tile test 13352 4 (by kernel_check_true)

private theorem tile13356 : Holds test 13356 13360 :=
  @tile test 13356 4 (by kernel_check_true)

private theorem tile13360 : Holds test 13360 13364 :=
  @tile test 13360 4 (by kernel_check_true)

private theorem tile13364 : Holds test 13364 13368 :=
  @tile test 13364 4 (by kernel_check_true)

private theorem tile13368 : Holds test 13368 13372 :=
  @tile test 13368 4 (by kernel_check_true)

private theorem tile13372 : Holds test 13372 13376 :=
  @tile test 13372 4 (by kernel_check_true)

private theorem tile13376 : Holds test 13376 13380 :=
  @tile test 13376 4 (by kernel_check_true)

private theorem tile13380 : Holds test 13380 13384 :=
  @tile test 13380 4 (by kernel_check_true)

private theorem tile13384 : Holds test 13384 13388 :=
  @tile test 13384 4 (by kernel_check_true)

private theorem tile13388 : Holds test 13388 13392 :=
  @tile test 13388 4 (by kernel_check_true)

private theorem tile13392 : Holds test 13392 13396 :=
  @tile test 13392 4 (by kernel_check_true)

private theorem tile13396 : Holds test 13396 13400 :=
  @tile test 13396 4 (by kernel_check_true)

private theorem tile13400 : Holds test 13400 13404 :=
  @tile test 13400 4 (by kernel_check_true)

private theorem tile13404 : Holds test 13404 13408 :=
  @tile test 13404 4 (by kernel_check_true)

private theorem tile13408 : Holds test 13408 13412 :=
  @tile test 13408 4 (by kernel_check_true)

private theorem tile13412 : Holds test 13412 13416 :=
  @tile test 13412 4 (by kernel_check_true)

private theorem tile13416 : Holds test 13416 13420 :=
  @tile test 13416 4 (by kernel_check_true)

private theorem tile13420 : Holds test 13420 13424 :=
  @tile test 13420 4 (by kernel_check_true)

private theorem tile13424 : Holds test 13424 13428 :=
  @tile test 13424 4 (by kernel_check_true)

private theorem tile13428 : Holds test 13428 13429 :=
  @tile test 13428 1 (by kernel_check_true)

private theorem tile13429 : Holds test 13429 13430 :=
  @tile test 13429 1 (by kernel_check_true)

private theorem tile13430 : Holds test 13430 13431 :=
  @tile test 13430 1 (by kernel_check_true)

private theorem tile13431 : Holds test 13431 13432 :=
  @tile test 13431 1 (by kernel_check_true)

private theorem tile13432 : Holds test 13432 13436 :=
  @tile test 13432 4 (by kernel_check_true)

private theorem tile13436 : Holds test 13436 13440 :=
  @tile test 13436 4 (by kernel_check_true)

private theorem tile13440 : Holds test 13440 13444 :=
  @tile test 13440 4 (by kernel_check_true)

private theorem tile13444 : Holds test 13444 13448 :=
  @tile test 13444 4 (by kernel_check_true)

private theorem tile13448 : Holds test 13448 13452 :=
  @tile test 13448 4 (by kernel_check_true)

private theorem tile13452 : Holds test 13452 13456 :=
  @tile test 13452 4 (by kernel_check_true)

private theorem tile13456 : Holds test 13456 13460 :=
  @tile test 13456 4 (by kernel_check_true)

private theorem tile13460 : Holds test 13460 13464 :=
  @tile test 13460 4 (by kernel_check_true)

private theorem tile13464 : Holds test 13464 13468 :=
  @tile test 13464 4 (by kernel_check_true)

private theorem tile13468 : Holds test 13468 13472 :=
  @tile test 13468 4 (by kernel_check_true)

private theorem tile13472 : Holds test 13472 13476 :=
  @tile test 13472 4 (by kernel_check_true)

private theorem tile13476 : Holds test 13476 13480 :=
  @tile test 13476 4 (by kernel_check_true)

private theorem tile13480 : Holds test 13480 13484 :=
  @tile test 13480 4 (by kernel_check_true)

private theorem tile13484 : Holds test 13484 13488 :=
  @tile test 13484 4 (by kernel_check_true)

private theorem tile13488 : Holds test 13488 13492 :=
  @tile test 13488 4 (by kernel_check_true)

private theorem tile13492 : Holds test 13492 13496 :=
  @tile test 13492 4 (by kernel_check_true)

private theorem tile13496 : Holds test 13496 13500 :=
  @tile test 13496 4 (by kernel_check_true)

private theorem tile13500 : Holds test 13500 13504 :=
  @tile test 13500 4 (by kernel_check_true)

private theorem tile13504 : Holds test 13504 13508 :=
  @tile test 13504 4 (by kernel_check_true)

private theorem tile13508 : Holds test 13508 13512 :=
  @tile test 13508 4 (by kernel_check_true)

private theorem tile13512 : Holds test 13512 13516 :=
  @tile test 13512 4 (by kernel_check_true)

private theorem tile13516 : Holds test 13516 13520 :=
  @tile test 13516 4 (by kernel_check_true)

private theorem tile13520 : Holds test 13520 13524 :=
  @tile test 13520 4 (by kernel_check_true)

private theorem tile13524 : Holds test 13524 13528 :=
  @tile test 13524 4 (by kernel_check_true)

private theorem tile13528 : Holds test 13528 13532 :=
  @tile test 13528 4 (by kernel_check_true)

private theorem tile13532 : Holds test 13532 13536 :=
  @tile test 13532 4 (by kernel_check_true)

private theorem tile13536 : Holds test 13536 13540 :=
  @tile test 13536 4 (by kernel_check_true)

private theorem tile13540 : Holds test 13540 13544 :=
  @tile test 13540 4 (by kernel_check_true)

private theorem tile13544 : Holds test 13544 13548 :=
  @tile test 13544 4 (by kernel_check_true)

private theorem tile13548 : Holds test 13548 13552 :=
  @tile test 13548 4 (by kernel_check_true)

private theorem tile13552 : Holds test 13552 13556 :=
  @tile test 13552 4 (by kernel_check_true)

private theorem tile13556 : Holds test 13556 13560 :=
  @tile test 13556 4 (by kernel_check_true)

private theorem tile13560 : Holds test 13560 13564 :=
  @tile test 13560 4 (by kernel_check_true)

private theorem tile13564 : Holds test 13564 13568 :=
  @tile test 13564 4 (by kernel_check_true)

theorem rows13312 : Holds test 13312 13568 :=
  (join (join (join (join (join (join tile13312 tile13316) (join tile13320 tile13324)) (join (join tile13328 tile13332) (join tile13336 tile13340))) (join (join (join tile13344 tile13348) (join tile13352 tile13356)) (join (join tile13360 tile13364) (join tile13368 tile13372)))) (join (join (join (join tile13376 tile13380) (join tile13384 tile13388)) (join (join tile13392 tile13396) (join tile13400 tile13404))) (join (join (join tile13408 tile13412) (join tile13416 tile13420)) (join (join tile13424 tile13428) (join tile13429 (join tile13430 tile13431)))))) (join (join (join (join (join tile13432 tile13436) (join tile13440 tile13444)) (join (join tile13448 tile13452) (join tile13456 tile13460))) (join (join (join tile13464 tile13468) (join tile13472 tile13476)) (join (join tile13480 tile13484) (join tile13488 (join tile13492 tile13496))))) (join (join (join (join tile13500 tile13504) (join tile13508 tile13512)) (join (join tile13516 tile13520) (join tile13524 tile13528))) (join (join (join tile13532 tile13536) (join tile13540 tile13544)) (join (join tile13548 tile13552) (join tile13556 (join tile13560 tile13564)))))))

end Levine.RankThreeLowModel
