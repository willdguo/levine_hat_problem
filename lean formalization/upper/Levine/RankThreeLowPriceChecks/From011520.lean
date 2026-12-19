import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile11520 : Holds test 11520 11524 :=
  @tile test 11520 4 (by kernel_check_true)

private theorem tile11524 : Holds test 11524 11528 :=
  @tile test 11524 4 (by kernel_check_true)

private theorem tile11528 : Holds test 11528 11532 :=
  @tile test 11528 4 (by kernel_check_true)

private theorem tile11532 : Holds test 11532 11536 :=
  @tile test 11532 4 (by kernel_check_true)

private theorem tile11536 : Holds test 11536 11540 :=
  @tile test 11536 4 (by kernel_check_true)

private theorem tile11540 : Holds test 11540 11544 :=
  @tile test 11540 4 (by kernel_check_true)

private theorem tile11544 : Holds test 11544 11548 :=
  @tile test 11544 4 (by kernel_check_true)

private theorem tile11548 : Holds test 11548 11552 :=
  @tile test 11548 4 (by kernel_check_true)

private theorem tile11552 : Holds test 11552 11556 :=
  @tile test 11552 4 (by kernel_check_true)

private theorem tile11556 : Holds test 11556 11560 :=
  @tile test 11556 4 (by kernel_check_true)

private theorem tile11560 : Holds test 11560 11564 :=
  @tile test 11560 4 (by kernel_check_true)

private theorem tile11564 : Holds test 11564 11568 :=
  @tile test 11564 4 (by kernel_check_true)

private theorem tile11568 : Holds test 11568 11572 :=
  @tile test 11568 4 (by kernel_check_true)

private theorem tile11572 : Holds test 11572 11576 :=
  @tile test 11572 4 (by kernel_check_true)

private theorem tile11576 : Holds test 11576 11580 :=
  @tile test 11576 4 (by kernel_check_true)

private theorem tile11580 : Holds test 11580 11584 :=
  @tile test 11580 4 (by kernel_check_true)

private theorem tile11584 : Holds test 11584 11588 :=
  @tile test 11584 4 (by kernel_check_true)

private theorem tile11588 : Holds test 11588 11592 :=
  @tile test 11588 4 (by kernel_check_true)

private theorem tile11592 : Holds test 11592 11596 :=
  @tile test 11592 4 (by kernel_check_true)

private theorem tile11596 : Holds test 11596 11600 :=
  @tile test 11596 4 (by kernel_check_true)

private theorem tile11600 : Holds test 11600 11604 :=
  @tile test 11600 4 (by kernel_check_true)

private theorem tile11604 : Holds test 11604 11608 :=
  @tile test 11604 4 (by kernel_check_true)

private theorem tile11608 : Holds test 11608 11612 :=
  @tile test 11608 4 (by kernel_check_true)

private theorem tile11612 : Holds test 11612 11616 :=
  @tile test 11612 4 (by kernel_check_true)

private theorem tile11616 : Holds test 11616 11620 :=
  @tile test 11616 4 (by kernel_check_true)

private theorem tile11620 : Holds test 11620 11624 :=
  @tile test 11620 4 (by kernel_check_true)

private theorem tile11624 : Holds test 11624 11628 :=
  @tile test 11624 4 (by kernel_check_true)

private theorem tile11628 : Holds test 11628 11632 :=
  @tile test 11628 4 (by kernel_check_true)

private theorem tile11632 : Holds test 11632 11636 :=
  @tile test 11632 4 (by kernel_check_true)

private theorem tile11636 : Holds test 11636 11640 :=
  @tile test 11636 4 (by kernel_check_true)

private theorem tile11640 : Holds test 11640 11644 :=
  @tile test 11640 4 (by kernel_check_true)

private theorem tile11644 : Holds test 11644 11648 :=
  @tile test 11644 4 (by kernel_check_true)

private theorem tile11648 : Holds test 11648 11652 :=
  @tile test 11648 4 (by kernel_check_true)

private theorem tile11652 : Holds test 11652 11656 :=
  @tile test 11652 4 (by kernel_check_true)

private theorem tile11656 : Holds test 11656 11660 :=
  @tile test 11656 4 (by kernel_check_true)

private theorem tile11660 : Holds test 11660 11664 :=
  @tile test 11660 4 (by kernel_check_true)

private theorem tile11664 : Holds test 11664 11668 :=
  @tile test 11664 4 (by kernel_check_true)

private theorem tile11668 : Holds test 11668 11672 :=
  @tile test 11668 4 (by kernel_check_true)

private theorem tile11672 : Holds test 11672 11676 :=
  @tile test 11672 4 (by kernel_check_true)

private theorem tile11676 : Holds test 11676 11680 :=
  @tile test 11676 4 (by kernel_check_true)

private theorem tile11680 : Holds test 11680 11684 :=
  @tile test 11680 4 (by kernel_check_true)

private theorem tile11684 : Holds test 11684 11688 :=
  @tile test 11684 4 (by kernel_check_true)

private theorem tile11688 : Holds test 11688 11692 :=
  @tile test 11688 4 (by kernel_check_true)

private theorem tile11692 : Holds test 11692 11696 :=
  @tile test 11692 4 (by kernel_check_true)

private theorem tile11696 : Holds test 11696 11700 :=
  @tile test 11696 4 (by kernel_check_true)

private theorem tile11700 : Holds test 11700 11704 :=
  @tile test 11700 4 (by kernel_check_true)

private theorem tile11704 : Holds test 11704 11708 :=
  @tile test 11704 4 (by kernel_check_true)

private theorem tile11708 : Holds test 11708 11712 :=
  @tile test 11708 4 (by kernel_check_true)

private theorem tile11712 : Holds test 11712 11716 :=
  @tile test 11712 4 (by kernel_check_true)

private theorem tile11716 : Holds test 11716 11720 :=
  @tile test 11716 4 (by kernel_check_true)

private theorem tile11720 : Holds test 11720 11724 :=
  @tile test 11720 4 (by kernel_check_true)

private theorem tile11724 : Holds test 11724 11728 :=
  @tile test 11724 4 (by kernel_check_true)

private theorem tile11728 : Holds test 11728 11732 :=
  @tile test 11728 4 (by kernel_check_true)

private theorem tile11732 : Holds test 11732 11736 :=
  @tile test 11732 4 (by kernel_check_true)

private theorem tile11736 : Holds test 11736 11740 :=
  @tile test 11736 4 (by kernel_check_true)

private theorem tile11740 : Holds test 11740 11744 :=
  @tile test 11740 4 (by kernel_check_true)

private theorem tile11744 : Holds test 11744 11748 :=
  @tile test 11744 4 (by kernel_check_true)

private theorem tile11748 : Holds test 11748 11752 :=
  @tile test 11748 4 (by kernel_check_true)

private theorem tile11752 : Holds test 11752 11756 :=
  @tile test 11752 4 (by kernel_check_true)

private theorem tile11756 : Holds test 11756 11760 :=
  @tile test 11756 4 (by kernel_check_true)

private theorem tile11760 : Holds test 11760 11764 :=
  @tile test 11760 4 (by kernel_check_true)

private theorem tile11764 : Holds test 11764 11768 :=
  @tile test 11764 4 (by kernel_check_true)

private theorem tile11768 : Holds test 11768 11772 :=
  @tile test 11768 4 (by kernel_check_true)

private theorem tile11772 : Holds test 11772 11776 :=
  @tile test 11772 4 (by kernel_check_true)

theorem rows11520 : Holds test 11520 11776 :=
  (join (join (join (join (join (join tile11520 tile11524) (join tile11528 tile11532)) (join (join tile11536 tile11540) (join tile11544 tile11548))) (join (join (join tile11552 tile11556) (join tile11560 tile11564)) (join (join tile11568 tile11572) (join tile11576 tile11580)))) (join (join (join (join tile11584 tile11588) (join tile11592 tile11596)) (join (join tile11600 tile11604) (join tile11608 tile11612))) (join (join (join tile11616 tile11620) (join tile11624 tile11628)) (join (join tile11632 tile11636) (join tile11640 tile11644))))) (join (join (join (join (join tile11648 tile11652) (join tile11656 tile11660)) (join (join tile11664 tile11668) (join tile11672 tile11676))) (join (join (join tile11680 tile11684) (join tile11688 tile11692)) (join (join tile11696 tile11700) (join tile11704 tile11708)))) (join (join (join (join tile11712 tile11716) (join tile11720 tile11724)) (join (join tile11728 tile11732) (join tile11736 tile11740))) (join (join (join tile11744 tile11748) (join tile11752 tile11756)) (join (join tile11760 tile11764) (join tile11768 tile11772))))))

end Levine.RankThreeLowModel
