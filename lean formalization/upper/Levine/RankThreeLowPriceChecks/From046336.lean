import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile46336 : Holds test 46336 46340 :=
  @tile test 46336 4 (by kernel_check_true)

private theorem tile46340 : Holds test 46340 46344 :=
  @tile test 46340 4 (by kernel_check_true)

private theorem tile46344 : Holds test 46344 46348 :=
  @tile test 46344 4 (by kernel_check_true)

private theorem tile46348 : Holds test 46348 46352 :=
  @tile test 46348 4 (by kernel_check_true)

private theorem tile46352 : Holds test 46352 46356 :=
  @tile test 46352 4 (by kernel_check_true)

private theorem tile46356 : Holds test 46356 46360 :=
  @tile test 46356 4 (by kernel_check_true)

private theorem tile46360 : Holds test 46360 46364 :=
  @tile test 46360 4 (by kernel_check_true)

private theorem tile46364 : Holds test 46364 46368 :=
  @tile test 46364 4 (by kernel_check_true)

private theorem tile46368 : Holds test 46368 46372 :=
  @tile test 46368 4 (by kernel_check_true)

private theorem tile46372 : Holds test 46372 46376 :=
  @tile test 46372 4 (by kernel_check_true)

private theorem tile46376 : Holds test 46376 46380 :=
  @tile test 46376 4 (by kernel_check_true)

private theorem tile46380 : Holds test 46380 46384 :=
  @tile test 46380 4 (by kernel_check_true)

private theorem tile46384 : Holds test 46384 46388 :=
  @tile test 46384 4 (by kernel_check_true)

private theorem tile46388 : Holds test 46388 46392 :=
  @tile test 46388 4 (by kernel_check_true)

private theorem tile46392 : Holds test 46392 46396 :=
  @tile test 46392 4 (by kernel_check_true)

private theorem tile46396 : Holds test 46396 46400 :=
  @tile test 46396 4 (by kernel_check_true)

private theorem tile46400 : Holds test 46400 46404 :=
  @tile test 46400 4 (by kernel_check_true)

private theorem tile46404 : Holds test 46404 46408 :=
  @tile test 46404 4 (by kernel_check_true)

private theorem tile46408 : Holds test 46408 46412 :=
  @tile test 46408 4 (by kernel_check_true)

private theorem tile46412 : Holds test 46412 46416 :=
  @tile test 46412 4 (by kernel_check_true)

private theorem tile46416 : Holds test 46416 46420 :=
  @tile test 46416 4 (by kernel_check_true)

private theorem tile46420 : Holds test 46420 46424 :=
  @tile test 46420 4 (by kernel_check_true)

private theorem tile46424 : Holds test 46424 46428 :=
  @tile test 46424 4 (by kernel_check_true)

private theorem tile46428 : Holds test 46428 46432 :=
  @tile test 46428 4 (by kernel_check_true)

private theorem tile46432 : Holds test 46432 46436 :=
  @tile test 46432 4 (by kernel_check_true)

private theorem tile46436 : Holds test 46436 46440 :=
  @tile test 46436 4 (by kernel_check_true)

private theorem tile46440 : Holds test 46440 46444 :=
  @tile test 46440 4 (by kernel_check_true)

private theorem tile46444 : Holds test 46444 46448 :=
  @tile test 46444 4 (by kernel_check_true)

private theorem tile46448 : Holds test 46448 46452 :=
  @tile test 46448 4 (by kernel_check_true)

private theorem tile46452 : Holds test 46452 46456 :=
  @tile test 46452 4 (by kernel_check_true)

private theorem tile46456 : Holds test 46456 46460 :=
  @tile test 46456 4 (by kernel_check_true)

private theorem tile46460 : Holds test 46460 46464 :=
  @tile test 46460 4 (by kernel_check_true)

private theorem tile46464 : Holds test 46464 46468 :=
  @tile test 46464 4 (by kernel_check_true)

private theorem tile46468 : Holds test 46468 46472 :=
  @tile test 46468 4 (by kernel_check_true)

private theorem tile46472 : Holds test 46472 46476 :=
  @tile test 46472 4 (by kernel_check_true)

private theorem tile46476 : Holds test 46476 46480 :=
  @tile test 46476 4 (by kernel_check_true)

private theorem tile46480 : Holds test 46480 46484 :=
  @tile test 46480 4 (by kernel_check_true)

private theorem tile46484 : Holds test 46484 46488 :=
  @tile test 46484 4 (by kernel_check_true)

private theorem tile46488 : Holds test 46488 46492 :=
  @tile test 46488 4 (by kernel_check_true)

private theorem tile46492 : Holds test 46492 46496 :=
  @tile test 46492 4 (by kernel_check_true)

private theorem tile46496 : Holds test 46496 46500 :=
  @tile test 46496 4 (by kernel_check_true)

private theorem tile46500 : Holds test 46500 46504 :=
  @tile test 46500 4 (by kernel_check_true)

private theorem tile46504 : Holds test 46504 46508 :=
  @tile test 46504 4 (by kernel_check_true)

private theorem tile46508 : Holds test 46508 46512 :=
  @tile test 46508 4 (by kernel_check_true)

private theorem tile46512 : Holds test 46512 46516 :=
  @tile test 46512 4 (by kernel_check_true)

private theorem tile46516 : Holds test 46516 46520 :=
  @tile test 46516 4 (by kernel_check_true)

private theorem tile46520 : Holds test 46520 46524 :=
  @tile test 46520 4 (by kernel_check_true)

private theorem tile46524 : Holds test 46524 46528 :=
  @tile test 46524 4 (by kernel_check_true)

private theorem tile46528 : Holds test 46528 46532 :=
  @tile test 46528 4 (by kernel_check_true)

private theorem tile46532 : Holds test 46532 46536 :=
  @tile test 46532 4 (by kernel_check_true)

private theorem tile46536 : Holds test 46536 46540 :=
  @tile test 46536 4 (by kernel_check_true)

private theorem tile46540 : Holds test 46540 46544 :=
  @tile test 46540 4 (by kernel_check_true)

private theorem tile46544 : Holds test 46544 46548 :=
  @tile test 46544 4 (by kernel_check_true)

private theorem tile46548 : Holds test 46548 46552 :=
  @tile test 46548 4 (by kernel_check_true)

private theorem tile46552 : Holds test 46552 46556 :=
  @tile test 46552 4 (by kernel_check_true)

private theorem tile46556 : Holds test 46556 46560 :=
  @tile test 46556 4 (by kernel_check_true)

private theorem tile46560 : Holds test 46560 46564 :=
  @tile test 46560 4 (by kernel_check_true)

private theorem tile46564 : Holds test 46564 46568 :=
  @tile test 46564 4 (by kernel_check_true)

private theorem tile46568 : Holds test 46568 46572 :=
  @tile test 46568 4 (by kernel_check_true)

private theorem tile46572 : Holds test 46572 46576 :=
  @tile test 46572 4 (by kernel_check_true)

private theorem tile46576 : Holds test 46576 46580 :=
  @tile test 46576 4 (by kernel_check_true)

private theorem tile46580 : Holds test 46580 46584 :=
  @tile test 46580 4 (by kernel_check_true)

private theorem tile46584 : Holds test 46584 46588 :=
  @tile test 46584 4 (by kernel_check_true)

private theorem tile46588 : Holds test 46588 46592 :=
  @tile test 46588 4 (by kernel_check_true)

theorem rows46336 : Holds test 46336 46592 :=
  (join (join (join (join (join (join tile46336 tile46340) (join tile46344 tile46348)) (join (join tile46352 tile46356) (join tile46360 tile46364))) (join (join (join tile46368 tile46372) (join tile46376 tile46380)) (join (join tile46384 tile46388) (join tile46392 tile46396)))) (join (join (join (join tile46400 tile46404) (join tile46408 tile46412)) (join (join tile46416 tile46420) (join tile46424 tile46428))) (join (join (join tile46432 tile46436) (join tile46440 tile46444)) (join (join tile46448 tile46452) (join tile46456 tile46460))))) (join (join (join (join (join tile46464 tile46468) (join tile46472 tile46476)) (join (join tile46480 tile46484) (join tile46488 tile46492))) (join (join (join tile46496 tile46500) (join tile46504 tile46508)) (join (join tile46512 tile46516) (join tile46520 tile46524)))) (join (join (join (join tile46528 tile46532) (join tile46536 tile46540)) (join (join tile46544 tile46548) (join tile46552 tile46556))) (join (join (join tile46560 tile46564) (join tile46568 tile46572)) (join (join tile46576 tile46580) (join tile46584 tile46588))))))

end Levine.RankThreeLowModel
