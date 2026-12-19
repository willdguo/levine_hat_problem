import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile17408 : Holds test 17408 17412 :=
  @tile test 17408 4 (by kernel_check_true)

private theorem tile17412 : Holds test 17412 17416 :=
  @tile test 17412 4 (by kernel_check_true)

private theorem tile17416 : Holds test 17416 17420 :=
  @tile test 17416 4 (by kernel_check_true)

private theorem tile17420 : Holds test 17420 17424 :=
  @tile test 17420 4 (by kernel_check_true)

private theorem tile17424 : Holds test 17424 17428 :=
  @tile test 17424 4 (by kernel_check_true)

private theorem tile17428 : Holds test 17428 17432 :=
  @tile test 17428 4 (by kernel_check_true)

private theorem tile17432 : Holds test 17432 17436 :=
  @tile test 17432 4 (by kernel_check_true)

private theorem tile17436 : Holds test 17436 17440 :=
  @tile test 17436 4 (by kernel_check_true)

private theorem tile17440 : Holds test 17440 17444 :=
  @tile test 17440 4 (by kernel_check_true)

private theorem tile17444 : Holds test 17444 17448 :=
  @tile test 17444 4 (by kernel_check_true)

private theorem tile17448 : Holds test 17448 17452 :=
  @tile test 17448 4 (by kernel_check_true)

private theorem tile17452 : Holds test 17452 17456 :=
  @tile test 17452 4 (by kernel_check_true)

private theorem tile17456 : Holds test 17456 17460 :=
  @tile test 17456 4 (by kernel_check_true)

private theorem tile17460 : Holds test 17460 17464 :=
  @tile test 17460 4 (by kernel_check_true)

private theorem tile17464 : Holds test 17464 17468 :=
  @tile test 17464 4 (by kernel_check_true)

private theorem tile17468 : Holds test 17468 17472 :=
  @tile test 17468 4 (by kernel_check_true)

private theorem tile17472 : Holds test 17472 17476 :=
  @tile test 17472 4 (by kernel_check_true)

private theorem tile17476 : Holds test 17476 17480 :=
  @tile test 17476 4 (by kernel_check_true)

private theorem tile17480 : Holds test 17480 17484 :=
  @tile test 17480 4 (by kernel_check_true)

private theorem tile17484 : Holds test 17484 17488 :=
  @tile test 17484 4 (by kernel_check_true)

private theorem tile17488 : Holds test 17488 17492 :=
  @tile test 17488 4 (by kernel_check_true)

private theorem tile17492 : Holds test 17492 17496 :=
  @tile test 17492 4 (by kernel_check_true)

private theorem tile17496 : Holds test 17496 17500 :=
  @tile test 17496 4 (by kernel_check_true)

private theorem tile17500 : Holds test 17500 17504 :=
  @tile test 17500 4 (by kernel_check_true)

private theorem tile17504 : Holds test 17504 17508 :=
  @tile test 17504 4 (by kernel_check_true)

private theorem tile17508 : Holds test 17508 17512 :=
  @tile test 17508 4 (by kernel_check_true)

private theorem tile17512 : Holds test 17512 17516 :=
  @tile test 17512 4 (by kernel_check_true)

private theorem tile17516 : Holds test 17516 17520 :=
  @tile test 17516 4 (by kernel_check_true)

private theorem tile17520 : Holds test 17520 17524 :=
  @tile test 17520 4 (by kernel_check_true)

private theorem tile17524 : Holds test 17524 17528 :=
  @tile test 17524 4 (by kernel_check_true)

private theorem tile17528 : Holds test 17528 17532 :=
  @tile test 17528 4 (by kernel_check_true)

private theorem tile17532 : Holds test 17532 17536 :=
  @tile test 17532 4 (by kernel_check_true)

private theorem tile17536 : Holds test 17536 17540 :=
  @tile test 17536 4 (by kernel_check_true)

private theorem tile17540 : Holds test 17540 17544 :=
  @tile test 17540 4 (by kernel_check_true)

private theorem tile17544 : Holds test 17544 17548 :=
  @tile test 17544 4 (by kernel_check_true)

private theorem tile17548 : Holds test 17548 17552 :=
  @tile test 17548 4 (by kernel_check_true)

private theorem tile17552 : Holds test 17552 17556 :=
  @tile test 17552 4 (by kernel_check_true)

private theorem tile17556 : Holds test 17556 17560 :=
  @tile test 17556 4 (by kernel_check_true)

private theorem tile17560 : Holds test 17560 17564 :=
  @tile test 17560 4 (by kernel_check_true)

private theorem tile17564 : Holds test 17564 17568 :=
  @tile test 17564 4 (by kernel_check_true)

private theorem tile17568 : Holds test 17568 17572 :=
  @tile test 17568 4 (by kernel_check_true)

private theorem tile17572 : Holds test 17572 17576 :=
  @tile test 17572 4 (by kernel_check_true)

private theorem tile17576 : Holds test 17576 17580 :=
  @tile test 17576 4 (by kernel_check_true)

private theorem tile17580 : Holds test 17580 17584 :=
  @tile test 17580 4 (by kernel_check_true)

private theorem tile17584 : Holds test 17584 17588 :=
  @tile test 17584 4 (by kernel_check_true)

private theorem tile17588 : Holds test 17588 17592 :=
  @tile test 17588 4 (by kernel_check_true)

private theorem tile17592 : Holds test 17592 17596 :=
  @tile test 17592 4 (by kernel_check_true)

private theorem tile17596 : Holds test 17596 17600 :=
  @tile test 17596 4 (by kernel_check_true)

private theorem tile17600 : Holds test 17600 17604 :=
  @tile test 17600 4 (by kernel_check_true)

private theorem tile17604 : Holds test 17604 17608 :=
  @tile test 17604 4 (by kernel_check_true)

private theorem tile17608 : Holds test 17608 17612 :=
  @tile test 17608 4 (by kernel_check_true)

private theorem tile17612 : Holds test 17612 17616 :=
  @tile test 17612 4 (by kernel_check_true)

private theorem tile17616 : Holds test 17616 17620 :=
  @tile test 17616 4 (by kernel_check_true)

private theorem tile17620 : Holds test 17620 17624 :=
  @tile test 17620 4 (by kernel_check_true)

private theorem tile17624 : Holds test 17624 17628 :=
  @tile test 17624 4 (by kernel_check_true)

private theorem tile17628 : Holds test 17628 17632 :=
  @tile test 17628 4 (by kernel_check_true)

private theorem tile17632 : Holds test 17632 17636 :=
  @tile test 17632 4 (by kernel_check_true)

private theorem tile17636 : Holds test 17636 17640 :=
  @tile test 17636 4 (by kernel_check_true)

private theorem tile17640 : Holds test 17640 17644 :=
  @tile test 17640 4 (by kernel_check_true)

private theorem tile17644 : Holds test 17644 17648 :=
  @tile test 17644 4 (by kernel_check_true)

private theorem tile17648 : Holds test 17648 17652 :=
  @tile test 17648 4 (by kernel_check_true)

private theorem tile17652 : Holds test 17652 17656 :=
  @tile test 17652 4 (by kernel_check_true)

private theorem tile17656 : Holds test 17656 17660 :=
  @tile test 17656 4 (by kernel_check_true)

private theorem tile17660 : Holds test 17660 17664 :=
  @tile test 17660 4 (by kernel_check_true)

theorem rows17408 : Holds test 17408 17664 :=
  (join (join (join (join (join (join tile17408 tile17412) (join tile17416 tile17420)) (join (join tile17424 tile17428) (join tile17432 tile17436))) (join (join (join tile17440 tile17444) (join tile17448 tile17452)) (join (join tile17456 tile17460) (join tile17464 tile17468)))) (join (join (join (join tile17472 tile17476) (join tile17480 tile17484)) (join (join tile17488 tile17492) (join tile17496 tile17500))) (join (join (join tile17504 tile17508) (join tile17512 tile17516)) (join (join tile17520 tile17524) (join tile17528 tile17532))))) (join (join (join (join (join tile17536 tile17540) (join tile17544 tile17548)) (join (join tile17552 tile17556) (join tile17560 tile17564))) (join (join (join tile17568 tile17572) (join tile17576 tile17580)) (join (join tile17584 tile17588) (join tile17592 tile17596)))) (join (join (join (join tile17600 tile17604) (join tile17608 tile17612)) (join (join tile17616 tile17620) (join tile17624 tile17628))) (join (join (join tile17632 tile17636) (join tile17640 tile17644)) (join (join tile17648 tile17652) (join tile17656 tile17660))))))

end Levine.RankThreeLowModel
