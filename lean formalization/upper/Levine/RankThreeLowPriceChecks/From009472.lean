import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile9472 : Holds test 9472 9476 :=
  @tile test 9472 4 (by kernel_check_true)

private theorem tile9476 : Holds test 9476 9480 :=
  @tile test 9476 4 (by kernel_check_true)

private theorem tile9480 : Holds test 9480 9484 :=
  @tile test 9480 4 (by kernel_check_true)

private theorem tile9484 : Holds test 9484 9488 :=
  @tile test 9484 4 (by kernel_check_true)

private theorem tile9488 : Holds test 9488 9492 :=
  @tile test 9488 4 (by kernel_check_true)

private theorem tile9492 : Holds test 9492 9496 :=
  @tile test 9492 4 (by kernel_check_true)

private theorem tile9496 : Holds test 9496 9500 :=
  @tile test 9496 4 (by kernel_check_true)

private theorem tile9500 : Holds test 9500 9504 :=
  @tile test 9500 4 (by kernel_check_true)

private theorem tile9504 : Holds test 9504 9508 :=
  @tile test 9504 4 (by kernel_check_true)

private theorem tile9508 : Holds test 9508 9512 :=
  @tile test 9508 4 (by kernel_check_true)

private theorem tile9512 : Holds test 9512 9516 :=
  @tile test 9512 4 (by kernel_check_true)

private theorem tile9516 : Holds test 9516 9520 :=
  @tile test 9516 4 (by kernel_check_true)

private theorem tile9520 : Holds test 9520 9524 :=
  @tile test 9520 4 (by kernel_check_true)

private theorem tile9524 : Holds test 9524 9528 :=
  @tile test 9524 4 (by kernel_check_true)

private theorem tile9528 : Holds test 9528 9532 :=
  @tile test 9528 4 (by kernel_check_true)

private theorem tile9532 : Holds test 9532 9536 :=
  @tile test 9532 4 (by kernel_check_true)

private theorem tile9536 : Holds test 9536 9540 :=
  @tile test 9536 4 (by kernel_check_true)

private theorem tile9540 : Holds test 9540 9544 :=
  @tile test 9540 4 (by kernel_check_true)

private theorem tile9544 : Holds test 9544 9548 :=
  @tile test 9544 4 (by kernel_check_true)

private theorem tile9548 : Holds test 9548 9552 :=
  @tile test 9548 4 (by kernel_check_true)

private theorem tile9552 : Holds test 9552 9556 :=
  @tile test 9552 4 (by kernel_check_true)

private theorem tile9556 : Holds test 9556 9560 :=
  @tile test 9556 4 (by kernel_check_true)

private theorem tile9560 : Holds test 9560 9564 :=
  @tile test 9560 4 (by kernel_check_true)

private theorem tile9564 : Holds test 9564 9568 :=
  @tile test 9564 4 (by kernel_check_true)

private theorem tile9568 : Holds test 9568 9572 :=
  @tile test 9568 4 (by kernel_check_true)

private theorem tile9572 : Holds test 9572 9576 :=
  @tile test 9572 4 (by kernel_check_true)

private theorem tile9576 : Holds test 9576 9580 :=
  @tile test 9576 4 (by kernel_check_true)

private theorem tile9580 : Holds test 9580 9584 :=
  @tile test 9580 4 (by kernel_check_true)

private theorem tile9584 : Holds test 9584 9588 :=
  @tile test 9584 4 (by kernel_check_true)

private theorem tile9588 : Holds test 9588 9592 :=
  @tile test 9588 4 (by kernel_check_true)

private theorem tile9592 : Holds test 9592 9596 :=
  @tile test 9592 4 (by kernel_check_true)

private theorem tile9596 : Holds test 9596 9600 :=
  @tile test 9596 4 (by kernel_check_true)

private theorem tile9600 : Holds test 9600 9604 :=
  @tile test 9600 4 (by kernel_check_true)

private theorem tile9604 : Holds test 9604 9608 :=
  @tile test 9604 4 (by kernel_check_true)

private theorem tile9608 : Holds test 9608 9612 :=
  @tile test 9608 4 (by kernel_check_true)

private theorem tile9612 : Holds test 9612 9616 :=
  @tile test 9612 4 (by kernel_check_true)

private theorem tile9616 : Holds test 9616 9620 :=
  @tile test 9616 4 (by kernel_check_true)

private theorem tile9620 : Holds test 9620 9624 :=
  @tile test 9620 4 (by kernel_check_true)

private theorem tile9624 : Holds test 9624 9628 :=
  @tile test 9624 4 (by kernel_check_true)

private theorem tile9628 : Holds test 9628 9632 :=
  @tile test 9628 4 (by kernel_check_true)

private theorem tile9632 : Holds test 9632 9636 :=
  @tile test 9632 4 (by kernel_check_true)

private theorem tile9636 : Holds test 9636 9640 :=
  @tile test 9636 4 (by kernel_check_true)

private theorem tile9640 : Holds test 9640 9644 :=
  @tile test 9640 4 (by kernel_check_true)

private theorem tile9644 : Holds test 9644 9648 :=
  @tile test 9644 4 (by kernel_check_true)

private theorem tile9648 : Holds test 9648 9652 :=
  @tile test 9648 4 (by kernel_check_true)

private theorem tile9652 : Holds test 9652 9656 :=
  @tile test 9652 4 (by kernel_check_true)

private theorem tile9656 : Holds test 9656 9660 :=
  @tile test 9656 4 (by kernel_check_true)

private theorem tile9660 : Holds test 9660 9664 :=
  @tile test 9660 4 (by kernel_check_true)

private theorem tile9664 : Holds test 9664 9668 :=
  @tile test 9664 4 (by kernel_check_true)

private theorem tile9668 : Holds test 9668 9672 :=
  @tile test 9668 4 (by kernel_check_true)

private theorem tile9672 : Holds test 9672 9676 :=
  @tile test 9672 4 (by kernel_check_true)

private theorem tile9676 : Holds test 9676 9680 :=
  @tile test 9676 4 (by kernel_check_true)

private theorem tile9680 : Holds test 9680 9684 :=
  @tile test 9680 4 (by kernel_check_true)

private theorem tile9684 : Holds test 9684 9688 :=
  @tile test 9684 4 (by kernel_check_true)

private theorem tile9688 : Holds test 9688 9692 :=
  @tile test 9688 4 (by kernel_check_true)

private theorem tile9692 : Holds test 9692 9696 :=
  @tile test 9692 4 (by kernel_check_true)

private theorem tile9696 : Holds test 9696 9700 :=
  @tile test 9696 4 (by kernel_check_true)

private theorem tile9700 : Holds test 9700 9704 :=
  @tile test 9700 4 (by kernel_check_true)

private theorem tile9704 : Holds test 9704 9708 :=
  @tile test 9704 4 (by kernel_check_true)

private theorem tile9708 : Holds test 9708 9712 :=
  @tile test 9708 4 (by kernel_check_true)

private theorem tile9712 : Holds test 9712 9716 :=
  @tile test 9712 4 (by kernel_check_true)

private theorem tile9716 : Holds test 9716 9720 :=
  @tile test 9716 4 (by kernel_check_true)

private theorem tile9720 : Holds test 9720 9724 :=
  @tile test 9720 4 (by kernel_check_true)

private theorem tile9724 : Holds test 9724 9728 :=
  @tile test 9724 4 (by kernel_check_true)

theorem rows9472 : Holds test 9472 9728 :=
  (join (join (join (join (join (join tile9472 tile9476) (join tile9480 tile9484)) (join (join tile9488 tile9492) (join tile9496 tile9500))) (join (join (join tile9504 tile9508) (join tile9512 tile9516)) (join (join tile9520 tile9524) (join tile9528 tile9532)))) (join (join (join (join tile9536 tile9540) (join tile9544 tile9548)) (join (join tile9552 tile9556) (join tile9560 tile9564))) (join (join (join tile9568 tile9572) (join tile9576 tile9580)) (join (join tile9584 tile9588) (join tile9592 tile9596))))) (join (join (join (join (join tile9600 tile9604) (join tile9608 tile9612)) (join (join tile9616 tile9620) (join tile9624 tile9628))) (join (join (join tile9632 tile9636) (join tile9640 tile9644)) (join (join tile9648 tile9652) (join tile9656 tile9660)))) (join (join (join (join tile9664 tile9668) (join tile9672 tile9676)) (join (join tile9680 tile9684) (join tile9688 tile9692))) (join (join (join tile9696 tile9700) (join tile9704 tile9708)) (join (join tile9712 tile9716) (join tile9720 tile9724))))))

end Levine.RankThreeLowModel
