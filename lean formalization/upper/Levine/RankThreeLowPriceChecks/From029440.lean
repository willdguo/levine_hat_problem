import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile29440 : Holds test 29440 29444 :=
  @tile test 29440 4 (by kernel_check_true)

private theorem tile29444 : Holds test 29444 29448 :=
  @tile test 29444 4 (by kernel_check_true)

private theorem tile29448 : Holds test 29448 29452 :=
  @tile test 29448 4 (by kernel_check_true)

private theorem tile29452 : Holds test 29452 29456 :=
  @tile test 29452 4 (by kernel_check_true)

private theorem tile29456 : Holds test 29456 29460 :=
  @tile test 29456 4 (by kernel_check_true)

private theorem tile29460 : Holds test 29460 29464 :=
  @tile test 29460 4 (by kernel_check_true)

private theorem tile29464 : Holds test 29464 29468 :=
  @tile test 29464 4 (by kernel_check_true)

private theorem tile29468 : Holds test 29468 29472 :=
  @tile test 29468 4 (by kernel_check_true)

private theorem tile29472 : Holds test 29472 29476 :=
  @tile test 29472 4 (by kernel_check_true)

private theorem tile29476 : Holds test 29476 29480 :=
  @tile test 29476 4 (by kernel_check_true)

private theorem tile29480 : Holds test 29480 29484 :=
  @tile test 29480 4 (by kernel_check_true)

private theorem tile29484 : Holds test 29484 29488 :=
  @tile test 29484 4 (by kernel_check_true)

private theorem tile29488 : Holds test 29488 29492 :=
  @tile test 29488 4 (by kernel_check_true)

private theorem tile29492 : Holds test 29492 29496 :=
  @tile test 29492 4 (by kernel_check_true)

private theorem tile29496 : Holds test 29496 29500 :=
  @tile test 29496 4 (by kernel_check_true)

private theorem tile29500 : Holds test 29500 29504 :=
  @tile test 29500 4 (by kernel_check_true)

private theorem tile29504 : Holds test 29504 29508 :=
  @tile test 29504 4 (by kernel_check_true)

private theorem tile29508 : Holds test 29508 29512 :=
  @tile test 29508 4 (by kernel_check_true)

private theorem tile29512 : Holds test 29512 29516 :=
  @tile test 29512 4 (by kernel_check_true)

private theorem tile29516 : Holds test 29516 29520 :=
  @tile test 29516 4 (by kernel_check_true)

private theorem tile29520 : Holds test 29520 29524 :=
  @tile test 29520 4 (by kernel_check_true)

private theorem tile29524 : Holds test 29524 29528 :=
  @tile test 29524 4 (by kernel_check_true)

private theorem tile29528 : Holds test 29528 29532 :=
  @tile test 29528 4 (by kernel_check_true)

private theorem tile29532 : Holds test 29532 29536 :=
  @tile test 29532 4 (by kernel_check_true)

private theorem tile29536 : Holds test 29536 29540 :=
  @tile test 29536 4 (by kernel_check_true)

private theorem tile29540 : Holds test 29540 29544 :=
  @tile test 29540 4 (by kernel_check_true)

private theorem tile29544 : Holds test 29544 29548 :=
  @tile test 29544 4 (by kernel_check_true)

private theorem tile29548 : Holds test 29548 29552 :=
  @tile test 29548 4 (by kernel_check_true)

private theorem tile29552 : Holds test 29552 29556 :=
  @tile test 29552 4 (by kernel_check_true)

private theorem tile29556 : Holds test 29556 29560 :=
  @tile test 29556 4 (by kernel_check_true)

private theorem tile29560 : Holds test 29560 29564 :=
  @tile test 29560 4 (by kernel_check_true)

private theorem tile29564 : Holds test 29564 29568 :=
  @tile test 29564 4 (by kernel_check_true)

private theorem tile29568 : Holds test 29568 29572 :=
  @tile test 29568 4 (by kernel_check_true)

private theorem tile29572 : Holds test 29572 29576 :=
  @tile test 29572 4 (by kernel_check_true)

private theorem tile29576 : Holds test 29576 29580 :=
  @tile test 29576 4 (by kernel_check_true)

private theorem tile29580 : Holds test 29580 29584 :=
  @tile test 29580 4 (by kernel_check_true)

private theorem tile29584 : Holds test 29584 29588 :=
  @tile test 29584 4 (by kernel_check_true)

private theorem tile29588 : Holds test 29588 29592 :=
  @tile test 29588 4 (by kernel_check_true)

private theorem tile29592 : Holds test 29592 29596 :=
  @tile test 29592 4 (by kernel_check_true)

private theorem tile29596 : Holds test 29596 29600 :=
  @tile test 29596 4 (by kernel_check_true)

private theorem tile29600 : Holds test 29600 29604 :=
  @tile test 29600 4 (by kernel_check_true)

private theorem tile29604 : Holds test 29604 29608 :=
  @tile test 29604 4 (by kernel_check_true)

private theorem tile29608 : Holds test 29608 29612 :=
  @tile test 29608 4 (by kernel_check_true)

private theorem tile29612 : Holds test 29612 29616 :=
  @tile test 29612 4 (by kernel_check_true)

private theorem tile29616 : Holds test 29616 29620 :=
  @tile test 29616 4 (by kernel_check_true)

private theorem tile29620 : Holds test 29620 29624 :=
  @tile test 29620 4 (by kernel_check_true)

private theorem tile29624 : Holds test 29624 29628 :=
  @tile test 29624 4 (by kernel_check_true)

private theorem tile29628 : Holds test 29628 29632 :=
  @tile test 29628 4 (by kernel_check_true)

private theorem tile29632 : Holds test 29632 29636 :=
  @tile test 29632 4 (by kernel_check_true)

private theorem tile29636 : Holds test 29636 29640 :=
  @tile test 29636 4 (by kernel_check_true)

private theorem tile29640 : Holds test 29640 29644 :=
  @tile test 29640 4 (by kernel_check_true)

private theorem tile29644 : Holds test 29644 29648 :=
  @tile test 29644 4 (by kernel_check_true)

private theorem tile29648 : Holds test 29648 29652 :=
  @tile test 29648 4 (by kernel_check_true)

private theorem tile29652 : Holds test 29652 29656 :=
  @tile test 29652 4 (by kernel_check_true)

private theorem tile29656 : Holds test 29656 29660 :=
  @tile test 29656 4 (by kernel_check_true)

private theorem tile29660 : Holds test 29660 29664 :=
  @tile test 29660 4 (by kernel_check_true)

private theorem tile29664 : Holds test 29664 29668 :=
  @tile test 29664 4 (by kernel_check_true)

private theorem tile29668 : Holds test 29668 29672 :=
  @tile test 29668 4 (by kernel_check_true)

private theorem tile29672 : Holds test 29672 29676 :=
  @tile test 29672 4 (by kernel_check_true)

private theorem tile29676 : Holds test 29676 29680 :=
  @tile test 29676 4 (by kernel_check_true)

private theorem tile29680 : Holds test 29680 29684 :=
  @tile test 29680 4 (by kernel_check_true)

private theorem tile29684 : Holds test 29684 29688 :=
  @tile test 29684 4 (by kernel_check_true)

private theorem tile29688 : Holds test 29688 29692 :=
  @tile test 29688 4 (by kernel_check_true)

private theorem tile29692 : Holds test 29692 29696 :=
  @tile test 29692 4 (by kernel_check_true)

theorem rows29440 : Holds test 29440 29696 :=
  (join (join (join (join (join (join tile29440 tile29444) (join tile29448 tile29452)) (join (join tile29456 tile29460) (join tile29464 tile29468))) (join (join (join tile29472 tile29476) (join tile29480 tile29484)) (join (join tile29488 tile29492) (join tile29496 tile29500)))) (join (join (join (join tile29504 tile29508) (join tile29512 tile29516)) (join (join tile29520 tile29524) (join tile29528 tile29532))) (join (join (join tile29536 tile29540) (join tile29544 tile29548)) (join (join tile29552 tile29556) (join tile29560 tile29564))))) (join (join (join (join (join tile29568 tile29572) (join tile29576 tile29580)) (join (join tile29584 tile29588) (join tile29592 tile29596))) (join (join (join tile29600 tile29604) (join tile29608 tile29612)) (join (join tile29616 tile29620) (join tile29624 tile29628)))) (join (join (join (join tile29632 tile29636) (join tile29640 tile29644)) (join (join tile29648 tile29652) (join tile29656 tile29660))) (join (join (join tile29664 tile29668) (join tile29672 tile29676)) (join (join tile29680 tile29684) (join tile29688 tile29692))))))

end Levine.RankThreeLowModel
