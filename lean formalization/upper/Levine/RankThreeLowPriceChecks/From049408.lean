import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile49408 : Holds test 49408 49412 :=
  @tile test 49408 4 (by kernel_check_true)

private theorem tile49412 : Holds test 49412 49416 :=
  @tile test 49412 4 (by kernel_check_true)

private theorem tile49416 : Holds test 49416 49420 :=
  @tile test 49416 4 (by kernel_check_true)

private theorem tile49420 : Holds test 49420 49424 :=
  @tile test 49420 4 (by kernel_check_true)

private theorem tile49424 : Holds test 49424 49428 :=
  @tile test 49424 4 (by kernel_check_true)

private theorem tile49428 : Holds test 49428 49432 :=
  @tile test 49428 4 (by kernel_check_true)

private theorem tile49432 : Holds test 49432 49436 :=
  @tile test 49432 4 (by kernel_check_true)

private theorem tile49436 : Holds test 49436 49440 :=
  @tile test 49436 4 (by kernel_check_true)

private theorem tile49440 : Holds test 49440 49444 :=
  @tile test 49440 4 (by kernel_check_true)

private theorem tile49444 : Holds test 49444 49448 :=
  @tile test 49444 4 (by kernel_check_true)

private theorem tile49448 : Holds test 49448 49452 :=
  @tile test 49448 4 (by kernel_check_true)

private theorem tile49452 : Holds test 49452 49456 :=
  @tile test 49452 4 (by kernel_check_true)

private theorem tile49456 : Holds test 49456 49460 :=
  @tile test 49456 4 (by kernel_check_true)

private theorem tile49460 : Holds test 49460 49464 :=
  @tile test 49460 4 (by kernel_check_true)

private theorem tile49464 : Holds test 49464 49468 :=
  @tile test 49464 4 (by kernel_check_true)

private theorem tile49468 : Holds test 49468 49472 :=
  @tile test 49468 4 (by kernel_check_true)

private theorem tile49472 : Holds test 49472 49476 :=
  @tile test 49472 4 (by kernel_check_true)

private theorem tile49476 : Holds test 49476 49480 :=
  @tile test 49476 4 (by kernel_check_true)

private theorem tile49480 : Holds test 49480 49484 :=
  @tile test 49480 4 (by kernel_check_true)

private theorem tile49484 : Holds test 49484 49488 :=
  @tile test 49484 4 (by kernel_check_true)

private theorem tile49488 : Holds test 49488 49492 :=
  @tile test 49488 4 (by kernel_check_true)

private theorem tile49492 : Holds test 49492 49496 :=
  @tile test 49492 4 (by kernel_check_true)

private theorem tile49496 : Holds test 49496 49500 :=
  @tile test 49496 4 (by kernel_check_true)

private theorem tile49500 : Holds test 49500 49504 :=
  @tile test 49500 4 (by kernel_check_true)

private theorem tile49504 : Holds test 49504 49508 :=
  @tile test 49504 4 (by kernel_check_true)

private theorem tile49508 : Holds test 49508 49512 :=
  @tile test 49508 4 (by kernel_check_true)

private theorem tile49512 : Holds test 49512 49516 :=
  @tile test 49512 4 (by kernel_check_true)

private theorem tile49516 : Holds test 49516 49520 :=
  @tile test 49516 4 (by kernel_check_true)

private theorem tile49520 : Holds test 49520 49524 :=
  @tile test 49520 4 (by kernel_check_true)

private theorem tile49524 : Holds test 49524 49528 :=
  @tile test 49524 4 (by kernel_check_true)

private theorem tile49528 : Holds test 49528 49532 :=
  @tile test 49528 4 (by kernel_check_true)

private theorem tile49532 : Holds test 49532 49536 :=
  @tile test 49532 4 (by kernel_check_true)

private theorem tile49536 : Holds test 49536 49540 :=
  @tile test 49536 4 (by kernel_check_true)

private theorem tile49540 : Holds test 49540 49544 :=
  @tile test 49540 4 (by kernel_check_true)

private theorem tile49544 : Holds test 49544 49548 :=
  @tile test 49544 4 (by kernel_check_true)

private theorem tile49548 : Holds test 49548 49552 :=
  @tile test 49548 4 (by kernel_check_true)

private theorem tile49552 : Holds test 49552 49556 :=
  @tile test 49552 4 (by kernel_check_true)

private theorem tile49556 : Holds test 49556 49560 :=
  @tile test 49556 4 (by kernel_check_true)

private theorem tile49560 : Holds test 49560 49564 :=
  @tile test 49560 4 (by kernel_check_true)

private theorem tile49564 : Holds test 49564 49568 :=
  @tile test 49564 4 (by kernel_check_true)

private theorem tile49568 : Holds test 49568 49572 :=
  @tile test 49568 4 (by kernel_check_true)

private theorem tile49572 : Holds test 49572 49576 :=
  @tile test 49572 4 (by kernel_check_true)

private theorem tile49576 : Holds test 49576 49580 :=
  @tile test 49576 4 (by kernel_check_true)

private theorem tile49580 : Holds test 49580 49584 :=
  @tile test 49580 4 (by kernel_check_true)

private theorem tile49584 : Holds test 49584 49588 :=
  @tile test 49584 4 (by kernel_check_true)

private theorem tile49588 : Holds test 49588 49592 :=
  @tile test 49588 4 (by kernel_check_true)

private theorem tile49592 : Holds test 49592 49596 :=
  @tile test 49592 4 (by kernel_check_true)

private theorem tile49596 : Holds test 49596 49600 :=
  @tile test 49596 4 (by kernel_check_true)

private theorem tile49600 : Holds test 49600 49604 :=
  @tile test 49600 4 (by kernel_check_true)

private theorem tile49604 : Holds test 49604 49608 :=
  @tile test 49604 4 (by kernel_check_true)

private theorem tile49608 : Holds test 49608 49612 :=
  @tile test 49608 4 (by kernel_check_true)

private theorem tile49612 : Holds test 49612 49616 :=
  @tile test 49612 4 (by kernel_check_true)

private theorem tile49616 : Holds test 49616 49620 :=
  @tile test 49616 4 (by kernel_check_true)

private theorem tile49620 : Holds test 49620 49624 :=
  @tile test 49620 4 (by kernel_check_true)

private theorem tile49624 : Holds test 49624 49628 :=
  @tile test 49624 4 (by kernel_check_true)

private theorem tile49628 : Holds test 49628 49632 :=
  @tile test 49628 4 (by kernel_check_true)

private theorem tile49632 : Holds test 49632 49636 :=
  @tile test 49632 4 (by kernel_check_true)

private theorem tile49636 : Holds test 49636 49640 :=
  @tile test 49636 4 (by kernel_check_true)

private theorem tile49640 : Holds test 49640 49644 :=
  @tile test 49640 4 (by kernel_check_true)

private theorem tile49644 : Holds test 49644 49648 :=
  @tile test 49644 4 (by kernel_check_true)

private theorem tile49648 : Holds test 49648 49652 :=
  @tile test 49648 4 (by kernel_check_true)

private theorem tile49652 : Holds test 49652 49656 :=
  @tile test 49652 4 (by kernel_check_true)

private theorem tile49656 : Holds test 49656 49660 :=
  @tile test 49656 4 (by kernel_check_true)

private theorem tile49660 : Holds test 49660 49664 :=
  @tile test 49660 4 (by kernel_check_true)

theorem rows49408 : Holds test 49408 49664 :=
  (join (join (join (join (join (join tile49408 tile49412) (join tile49416 tile49420)) (join (join tile49424 tile49428) (join tile49432 tile49436))) (join (join (join tile49440 tile49444) (join tile49448 tile49452)) (join (join tile49456 tile49460) (join tile49464 tile49468)))) (join (join (join (join tile49472 tile49476) (join tile49480 tile49484)) (join (join tile49488 tile49492) (join tile49496 tile49500))) (join (join (join tile49504 tile49508) (join tile49512 tile49516)) (join (join tile49520 tile49524) (join tile49528 tile49532))))) (join (join (join (join (join tile49536 tile49540) (join tile49544 tile49548)) (join (join tile49552 tile49556) (join tile49560 tile49564))) (join (join (join tile49568 tile49572) (join tile49576 tile49580)) (join (join tile49584 tile49588) (join tile49592 tile49596)))) (join (join (join (join tile49600 tile49604) (join tile49608 tile49612)) (join (join tile49616 tile49620) (join tile49624 tile49628))) (join (join (join tile49632 tile49636) (join tile49640 tile49644)) (join (join tile49648 tile49652) (join tile49656 tile49660))))))

end Levine.RankThreeLowModel
