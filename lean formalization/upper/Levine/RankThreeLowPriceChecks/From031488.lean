import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile31488 : Holds test 31488 31492 :=
  @tile test 31488 4 (by kernel_check_true)

private theorem tile31492 : Holds test 31492 31496 :=
  @tile test 31492 4 (by kernel_check_true)

private theorem tile31496 : Holds test 31496 31500 :=
  @tile test 31496 4 (by kernel_check_true)

private theorem tile31500 : Holds test 31500 31504 :=
  @tile test 31500 4 (by kernel_check_true)

private theorem tile31504 : Holds test 31504 31508 :=
  @tile test 31504 4 (by kernel_check_true)

private theorem tile31508 : Holds test 31508 31512 :=
  @tile test 31508 4 (by kernel_check_true)

private theorem tile31512 : Holds test 31512 31516 :=
  @tile test 31512 4 (by kernel_check_true)

private theorem tile31516 : Holds test 31516 31520 :=
  @tile test 31516 4 (by kernel_check_true)

private theorem tile31520 : Holds test 31520 31524 :=
  @tile test 31520 4 (by kernel_check_true)

private theorem tile31524 : Holds test 31524 31528 :=
  @tile test 31524 4 (by kernel_check_true)

private theorem tile31528 : Holds test 31528 31532 :=
  @tile test 31528 4 (by kernel_check_true)

private theorem tile31532 : Holds test 31532 31536 :=
  @tile test 31532 4 (by kernel_check_true)

private theorem tile31536 : Holds test 31536 31540 :=
  @tile test 31536 4 (by kernel_check_true)

private theorem tile31540 : Holds test 31540 31544 :=
  @tile test 31540 4 (by kernel_check_true)

private theorem tile31544 : Holds test 31544 31548 :=
  @tile test 31544 4 (by kernel_check_true)

private theorem tile31548 : Holds test 31548 31552 :=
  @tile test 31548 4 (by kernel_check_true)

private theorem tile31552 : Holds test 31552 31556 :=
  @tile test 31552 4 (by kernel_check_true)

private theorem tile31556 : Holds test 31556 31560 :=
  @tile test 31556 4 (by kernel_check_true)

private theorem tile31560 : Holds test 31560 31564 :=
  @tile test 31560 4 (by kernel_check_true)

private theorem tile31564 : Holds test 31564 31568 :=
  @tile test 31564 4 (by kernel_check_true)

private theorem tile31568 : Holds test 31568 31572 :=
  @tile test 31568 4 (by kernel_check_true)

private theorem tile31572 : Holds test 31572 31576 :=
  @tile test 31572 4 (by kernel_check_true)

private theorem tile31576 : Holds test 31576 31580 :=
  @tile test 31576 4 (by kernel_check_true)

private theorem tile31580 : Holds test 31580 31584 :=
  @tile test 31580 4 (by kernel_check_true)

private theorem tile31584 : Holds test 31584 31588 :=
  @tile test 31584 4 (by kernel_check_true)

private theorem tile31588 : Holds test 31588 31592 :=
  @tile test 31588 4 (by kernel_check_true)

private theorem tile31592 : Holds test 31592 31596 :=
  @tile test 31592 4 (by kernel_check_true)

private theorem tile31596 : Holds test 31596 31600 :=
  @tile test 31596 4 (by kernel_check_true)

private theorem tile31600 : Holds test 31600 31604 :=
  @tile test 31600 4 (by kernel_check_true)

private theorem tile31604 : Holds test 31604 31608 :=
  @tile test 31604 4 (by kernel_check_true)

private theorem tile31608 : Holds test 31608 31612 :=
  @tile test 31608 4 (by kernel_check_true)

private theorem tile31612 : Holds test 31612 31616 :=
  @tile test 31612 4 (by kernel_check_true)

private theorem tile31616 : Holds test 31616 31620 :=
  @tile test 31616 4 (by kernel_check_true)

private theorem tile31620 : Holds test 31620 31624 :=
  @tile test 31620 4 (by kernel_check_true)

private theorem tile31624 : Holds test 31624 31628 :=
  @tile test 31624 4 (by kernel_check_true)

private theorem tile31628 : Holds test 31628 31632 :=
  @tile test 31628 4 (by kernel_check_true)

private theorem tile31632 : Holds test 31632 31636 :=
  @tile test 31632 4 (by kernel_check_true)

private theorem tile31636 : Holds test 31636 31640 :=
  @tile test 31636 4 (by kernel_check_true)

private theorem tile31640 : Holds test 31640 31644 :=
  @tile test 31640 4 (by kernel_check_true)

private theorem tile31644 : Holds test 31644 31648 :=
  @tile test 31644 4 (by kernel_check_true)

private theorem tile31648 : Holds test 31648 31652 :=
  @tile test 31648 4 (by kernel_check_true)

private theorem tile31652 : Holds test 31652 31656 :=
  @tile test 31652 4 (by kernel_check_true)

private theorem tile31656 : Holds test 31656 31660 :=
  @tile test 31656 4 (by kernel_check_true)

private theorem tile31660 : Holds test 31660 31664 :=
  @tile test 31660 4 (by kernel_check_true)

private theorem tile31664 : Holds test 31664 31668 :=
  @tile test 31664 4 (by kernel_check_true)

private theorem tile31668 : Holds test 31668 31672 :=
  @tile test 31668 4 (by kernel_check_true)

private theorem tile31672 : Holds test 31672 31676 :=
  @tile test 31672 4 (by kernel_check_true)

private theorem tile31676 : Holds test 31676 31680 :=
  @tile test 31676 4 (by kernel_check_true)

private theorem tile31680 : Holds test 31680 31684 :=
  @tile test 31680 4 (by kernel_check_true)

private theorem tile31684 : Holds test 31684 31688 :=
  @tile test 31684 4 (by kernel_check_true)

private theorem tile31688 : Holds test 31688 31692 :=
  @tile test 31688 4 (by kernel_check_true)

private theorem tile31692 : Holds test 31692 31696 :=
  @tile test 31692 4 (by kernel_check_true)

private theorem tile31696 : Holds test 31696 31700 :=
  @tile test 31696 4 (by kernel_check_true)

private theorem tile31700 : Holds test 31700 31704 :=
  @tile test 31700 4 (by kernel_check_true)

private theorem tile31704 : Holds test 31704 31708 :=
  @tile test 31704 4 (by kernel_check_true)

private theorem tile31708 : Holds test 31708 31712 :=
  @tile test 31708 4 (by kernel_check_true)

private theorem tile31712 : Holds test 31712 31716 :=
  @tile test 31712 4 (by kernel_check_true)

private theorem tile31716 : Holds test 31716 31720 :=
  @tile test 31716 4 (by kernel_check_true)

private theorem tile31720 : Holds test 31720 31724 :=
  @tile test 31720 4 (by kernel_check_true)

private theorem tile31724 : Holds test 31724 31728 :=
  @tile test 31724 4 (by kernel_check_true)

private theorem tile31728 : Holds test 31728 31732 :=
  @tile test 31728 4 (by kernel_check_true)

private theorem tile31732 : Holds test 31732 31736 :=
  @tile test 31732 4 (by kernel_check_true)

private theorem tile31736 : Holds test 31736 31740 :=
  @tile test 31736 4 (by kernel_check_true)

private theorem tile31740 : Holds test 31740 31744 :=
  @tile test 31740 4 (by kernel_check_true)

theorem rows31488 : Holds test 31488 31744 :=
  (join (join (join (join (join (join tile31488 tile31492) (join tile31496 tile31500)) (join (join tile31504 tile31508) (join tile31512 tile31516))) (join (join (join tile31520 tile31524) (join tile31528 tile31532)) (join (join tile31536 tile31540) (join tile31544 tile31548)))) (join (join (join (join tile31552 tile31556) (join tile31560 tile31564)) (join (join tile31568 tile31572) (join tile31576 tile31580))) (join (join (join tile31584 tile31588) (join tile31592 tile31596)) (join (join tile31600 tile31604) (join tile31608 tile31612))))) (join (join (join (join (join tile31616 tile31620) (join tile31624 tile31628)) (join (join tile31632 tile31636) (join tile31640 tile31644))) (join (join (join tile31648 tile31652) (join tile31656 tile31660)) (join (join tile31664 tile31668) (join tile31672 tile31676)))) (join (join (join (join tile31680 tile31684) (join tile31688 tile31692)) (join (join tile31696 tile31700) (join tile31704 tile31708))) (join (join (join tile31712 tile31716) (join tile31720 tile31724)) (join (join tile31728 tile31732) (join tile31736 tile31740))))))

end Levine.RankThreeLowModel
