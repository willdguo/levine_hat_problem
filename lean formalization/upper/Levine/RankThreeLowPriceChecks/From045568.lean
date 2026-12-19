import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile45568 : Holds test 45568 45572 :=
  @tile test 45568 4 (by kernel_check_true)

private theorem tile45572 : Holds test 45572 45576 :=
  @tile test 45572 4 (by kernel_check_true)

private theorem tile45576 : Holds test 45576 45580 :=
  @tile test 45576 4 (by kernel_check_true)

private theorem tile45580 : Holds test 45580 45584 :=
  @tile test 45580 4 (by kernel_check_true)

private theorem tile45584 : Holds test 45584 45588 :=
  @tile test 45584 4 (by kernel_check_true)

private theorem tile45588 : Holds test 45588 45592 :=
  @tile test 45588 4 (by kernel_check_true)

private theorem tile45592 : Holds test 45592 45596 :=
  @tile test 45592 4 (by kernel_check_true)

private theorem tile45596 : Holds test 45596 45600 :=
  @tile test 45596 4 (by kernel_check_true)

private theorem tile45600 : Holds test 45600 45604 :=
  @tile test 45600 4 (by kernel_check_true)

private theorem tile45604 : Holds test 45604 45608 :=
  @tile test 45604 4 (by kernel_check_true)

private theorem tile45608 : Holds test 45608 45612 :=
  @tile test 45608 4 (by kernel_check_true)

private theorem tile45612 : Holds test 45612 45616 :=
  @tile test 45612 4 (by kernel_check_true)

private theorem tile45616 : Holds test 45616 45620 :=
  @tile test 45616 4 (by kernel_check_true)

private theorem tile45620 : Holds test 45620 45624 :=
  @tile test 45620 4 (by kernel_check_true)

private theorem tile45624 : Holds test 45624 45628 :=
  @tile test 45624 4 (by kernel_check_true)

private theorem tile45628 : Holds test 45628 45632 :=
  @tile test 45628 4 (by kernel_check_true)

private theorem tile45632 : Holds test 45632 45636 :=
  @tile test 45632 4 (by kernel_check_true)

private theorem tile45636 : Holds test 45636 45640 :=
  @tile test 45636 4 (by kernel_check_true)

private theorem tile45640 : Holds test 45640 45644 :=
  @tile test 45640 4 (by kernel_check_true)

private theorem tile45644 : Holds test 45644 45648 :=
  @tile test 45644 4 (by kernel_check_true)

private theorem tile45648 : Holds test 45648 45652 :=
  @tile test 45648 4 (by kernel_check_true)

private theorem tile45652 : Holds test 45652 45656 :=
  @tile test 45652 4 (by kernel_check_true)

private theorem tile45656 : Holds test 45656 45660 :=
  @tile test 45656 4 (by kernel_check_true)

private theorem tile45660 : Holds test 45660 45664 :=
  @tile test 45660 4 (by kernel_check_true)

private theorem tile45664 : Holds test 45664 45668 :=
  @tile test 45664 4 (by kernel_check_true)

private theorem tile45668 : Holds test 45668 45672 :=
  @tile test 45668 4 (by kernel_check_true)

private theorem tile45672 : Holds test 45672 45676 :=
  @tile test 45672 4 (by kernel_check_true)

private theorem tile45676 : Holds test 45676 45680 :=
  @tile test 45676 4 (by kernel_check_true)

private theorem tile45680 : Holds test 45680 45684 :=
  @tile test 45680 4 (by kernel_check_true)

private theorem tile45684 : Holds test 45684 45688 :=
  @tile test 45684 4 (by kernel_check_true)

private theorem tile45688 : Holds test 45688 45692 :=
  @tile test 45688 4 (by kernel_check_true)

private theorem tile45692 : Holds test 45692 45696 :=
  @tile test 45692 4 (by kernel_check_true)

private theorem tile45696 : Holds test 45696 45700 :=
  @tile test 45696 4 (by kernel_check_true)

private theorem tile45700 : Holds test 45700 45704 :=
  @tile test 45700 4 (by kernel_check_true)

private theorem tile45704 : Holds test 45704 45708 :=
  @tile test 45704 4 (by kernel_check_true)

private theorem tile45708 : Holds test 45708 45712 :=
  @tile test 45708 4 (by kernel_check_true)

private theorem tile45712 : Holds test 45712 45716 :=
  @tile test 45712 4 (by kernel_check_true)

private theorem tile45716 : Holds test 45716 45720 :=
  @tile test 45716 4 (by kernel_check_true)

private theorem tile45720 : Holds test 45720 45724 :=
  @tile test 45720 4 (by kernel_check_true)

private theorem tile45724 : Holds test 45724 45728 :=
  @tile test 45724 4 (by kernel_check_true)

private theorem tile45728 : Holds test 45728 45732 :=
  @tile test 45728 4 (by kernel_check_true)

private theorem tile45732 : Holds test 45732 45736 :=
  @tile test 45732 4 (by kernel_check_true)

private theorem tile45736 : Holds test 45736 45740 :=
  @tile test 45736 4 (by kernel_check_true)

private theorem tile45740 : Holds test 45740 45744 :=
  @tile test 45740 4 (by kernel_check_true)

private theorem tile45744 : Holds test 45744 45748 :=
  @tile test 45744 4 (by kernel_check_true)

private theorem tile45748 : Holds test 45748 45752 :=
  @tile test 45748 4 (by kernel_check_true)

private theorem tile45752 : Holds test 45752 45756 :=
  @tile test 45752 4 (by kernel_check_true)

private theorem tile45756 : Holds test 45756 45760 :=
  @tile test 45756 4 (by kernel_check_true)

private theorem tile45760 : Holds test 45760 45764 :=
  @tile test 45760 4 (by kernel_check_true)

private theorem tile45764 : Holds test 45764 45768 :=
  @tile test 45764 4 (by kernel_check_true)

private theorem tile45768 : Holds test 45768 45772 :=
  @tile test 45768 4 (by kernel_check_true)

private theorem tile45772 : Holds test 45772 45776 :=
  @tile test 45772 4 (by kernel_check_true)

private theorem tile45776 : Holds test 45776 45780 :=
  @tile test 45776 4 (by kernel_check_true)

private theorem tile45780 : Holds test 45780 45784 :=
  @tile test 45780 4 (by kernel_check_true)

private theorem tile45784 : Holds test 45784 45788 :=
  @tile test 45784 4 (by kernel_check_true)

private theorem tile45788 : Holds test 45788 45792 :=
  @tile test 45788 4 (by kernel_check_true)

private theorem tile45792 : Holds test 45792 45796 :=
  @tile test 45792 4 (by kernel_check_true)

private theorem tile45796 : Holds test 45796 45800 :=
  @tile test 45796 4 (by kernel_check_true)

private theorem tile45800 : Holds test 45800 45804 :=
  @tile test 45800 4 (by kernel_check_true)

private theorem tile45804 : Holds test 45804 45808 :=
  @tile test 45804 4 (by kernel_check_true)

private theorem tile45808 : Holds test 45808 45812 :=
  @tile test 45808 4 (by kernel_check_true)

private theorem tile45812 : Holds test 45812 45816 :=
  @tile test 45812 4 (by kernel_check_true)

private theorem tile45816 : Holds test 45816 45820 :=
  @tile test 45816 4 (by kernel_check_true)

private theorem tile45820 : Holds test 45820 45824 :=
  @tile test 45820 4 (by kernel_check_true)

theorem rows45568 : Holds test 45568 45824 :=
  (join (join (join (join (join (join tile45568 tile45572) (join tile45576 tile45580)) (join (join tile45584 tile45588) (join tile45592 tile45596))) (join (join (join tile45600 tile45604) (join tile45608 tile45612)) (join (join tile45616 tile45620) (join tile45624 tile45628)))) (join (join (join (join tile45632 tile45636) (join tile45640 tile45644)) (join (join tile45648 tile45652) (join tile45656 tile45660))) (join (join (join tile45664 tile45668) (join tile45672 tile45676)) (join (join tile45680 tile45684) (join tile45688 tile45692))))) (join (join (join (join (join tile45696 tile45700) (join tile45704 tile45708)) (join (join tile45712 tile45716) (join tile45720 tile45724))) (join (join (join tile45728 tile45732) (join tile45736 tile45740)) (join (join tile45744 tile45748) (join tile45752 tile45756)))) (join (join (join (join tile45760 tile45764) (join tile45768 tile45772)) (join (join tile45776 tile45780) (join tile45784 tile45788))) (join (join (join tile45792 tile45796) (join tile45800 tile45804)) (join (join tile45808 tile45812) (join tile45816 tile45820))))))

end Levine.RankThreeLowModel
