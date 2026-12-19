import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile32512 : Holds test 32512 32516 :=
  @tile test 32512 4 (by kernel_check_true)

private theorem tile32516 : Holds test 32516 32520 :=
  @tile test 32516 4 (by kernel_check_true)

private theorem tile32520 : Holds test 32520 32524 :=
  @tile test 32520 4 (by kernel_check_true)

private theorem tile32524 : Holds test 32524 32528 :=
  @tile test 32524 4 (by kernel_check_true)

private theorem tile32528 : Holds test 32528 32532 :=
  @tile test 32528 4 (by kernel_check_true)

private theorem tile32532 : Holds test 32532 32536 :=
  @tile test 32532 4 (by kernel_check_true)

private theorem tile32536 : Holds test 32536 32540 :=
  @tile test 32536 4 (by kernel_check_true)

private theorem tile32540 : Holds test 32540 32544 :=
  @tile test 32540 4 (by kernel_check_true)

private theorem tile32544 : Holds test 32544 32548 :=
  @tile test 32544 4 (by kernel_check_true)

private theorem tile32548 : Holds test 32548 32552 :=
  @tile test 32548 4 (by kernel_check_true)

private theorem tile32552 : Holds test 32552 32556 :=
  @tile test 32552 4 (by kernel_check_true)

private theorem tile32556 : Holds test 32556 32560 :=
  @tile test 32556 4 (by kernel_check_true)

private theorem tile32560 : Holds test 32560 32564 :=
  @tile test 32560 4 (by kernel_check_true)

private theorem tile32564 : Holds test 32564 32568 :=
  @tile test 32564 4 (by kernel_check_true)

private theorem tile32568 : Holds test 32568 32572 :=
  @tile test 32568 4 (by kernel_check_true)

private theorem tile32572 : Holds test 32572 32576 :=
  @tile test 32572 4 (by kernel_check_true)

private theorem tile32576 : Holds test 32576 32580 :=
  @tile test 32576 4 (by kernel_check_true)

private theorem tile32580 : Holds test 32580 32584 :=
  @tile test 32580 4 (by kernel_check_true)

private theorem tile32584 : Holds test 32584 32588 :=
  @tile test 32584 4 (by kernel_check_true)

private theorem tile32588 : Holds test 32588 32592 :=
  @tile test 32588 4 (by kernel_check_true)

private theorem tile32592 : Holds test 32592 32596 :=
  @tile test 32592 4 (by kernel_check_true)

private theorem tile32596 : Holds test 32596 32600 :=
  @tile test 32596 4 (by kernel_check_true)

private theorem tile32600 : Holds test 32600 32604 :=
  @tile test 32600 4 (by kernel_check_true)

private theorem tile32604 : Holds test 32604 32608 :=
  @tile test 32604 4 (by kernel_check_true)

private theorem tile32608 : Holds test 32608 32612 :=
  @tile test 32608 4 (by kernel_check_true)

private theorem tile32612 : Holds test 32612 32616 :=
  @tile test 32612 4 (by kernel_check_true)

private theorem tile32616 : Holds test 32616 32620 :=
  @tile test 32616 4 (by kernel_check_true)

private theorem tile32620 : Holds test 32620 32624 :=
  @tile test 32620 4 (by kernel_check_true)

private theorem tile32624 : Holds test 32624 32628 :=
  @tile test 32624 4 (by kernel_check_true)

private theorem tile32628 : Holds test 32628 32632 :=
  @tile test 32628 4 (by kernel_check_true)

private theorem tile32632 : Holds test 32632 32636 :=
  @tile test 32632 4 (by kernel_check_true)

private theorem tile32636 : Holds test 32636 32640 :=
  @tile test 32636 4 (by kernel_check_true)

private theorem tile32640 : Holds test 32640 32644 :=
  @tile test 32640 4 (by kernel_check_true)

private theorem tile32644 : Holds test 32644 32648 :=
  @tile test 32644 4 (by kernel_check_true)

private theorem tile32648 : Holds test 32648 32652 :=
  @tile test 32648 4 (by kernel_check_true)

private theorem tile32652 : Holds test 32652 32656 :=
  @tile test 32652 4 (by kernel_check_true)

private theorem tile32656 : Holds test 32656 32660 :=
  @tile test 32656 4 (by kernel_check_true)

private theorem tile32660 : Holds test 32660 32664 :=
  @tile test 32660 4 (by kernel_check_true)

private theorem tile32664 : Holds test 32664 32668 :=
  @tile test 32664 4 (by kernel_check_true)

private theorem tile32668 : Holds test 32668 32672 :=
  @tile test 32668 4 (by kernel_check_true)

private theorem tile32672 : Holds test 32672 32676 :=
  @tile test 32672 4 (by kernel_check_true)

private theorem tile32676 : Holds test 32676 32680 :=
  @tile test 32676 4 (by kernel_check_true)

private theorem tile32680 : Holds test 32680 32684 :=
  @tile test 32680 4 (by kernel_check_true)

private theorem tile32684 : Holds test 32684 32688 :=
  @tile test 32684 4 (by kernel_check_true)

private theorem tile32688 : Holds test 32688 32692 :=
  @tile test 32688 4 (by kernel_check_true)

private theorem tile32692 : Holds test 32692 32696 :=
  @tile test 32692 4 (by kernel_check_true)

private theorem tile32696 : Holds test 32696 32700 :=
  @tile test 32696 4 (by kernel_check_true)

private theorem tile32700 : Holds test 32700 32704 :=
  @tile test 32700 4 (by kernel_check_true)

private theorem tile32704 : Holds test 32704 32708 :=
  @tile test 32704 4 (by kernel_check_true)

private theorem tile32708 : Holds test 32708 32712 :=
  @tile test 32708 4 (by kernel_check_true)

private theorem tile32712 : Holds test 32712 32716 :=
  @tile test 32712 4 (by kernel_check_true)

private theorem tile32716 : Holds test 32716 32720 :=
  @tile test 32716 4 (by kernel_check_true)

private theorem tile32720 : Holds test 32720 32724 :=
  @tile test 32720 4 (by kernel_check_true)

private theorem tile32724 : Holds test 32724 32728 :=
  @tile test 32724 4 (by kernel_check_true)

private theorem tile32728 : Holds test 32728 32732 :=
  @tile test 32728 4 (by kernel_check_true)

private theorem tile32732 : Holds test 32732 32736 :=
  @tile test 32732 4 (by kernel_check_true)

private theorem tile32736 : Holds test 32736 32740 :=
  @tile test 32736 4 (by kernel_check_true)

private theorem tile32740 : Holds test 32740 32744 :=
  @tile test 32740 4 (by kernel_check_true)

private theorem tile32744 : Holds test 32744 32748 :=
  @tile test 32744 4 (by kernel_check_true)

private theorem tile32748 : Holds test 32748 32752 :=
  @tile test 32748 4 (by kernel_check_true)

private theorem tile32752 : Holds test 32752 32756 :=
  @tile test 32752 4 (by kernel_check_true)

private theorem tile32756 : Holds test 32756 32760 :=
  @tile test 32756 4 (by kernel_check_true)

private theorem tile32760 : Holds test 32760 32764 :=
  @tile test 32760 4 (by kernel_check_true)

private theorem tile32764 : Holds test 32764 32768 :=
  @tile test 32764 4 (by kernel_check_true)

theorem rows32512 : Holds test 32512 32768 :=
  (join (join (join (join (join (join tile32512 tile32516) (join tile32520 tile32524)) (join (join tile32528 tile32532) (join tile32536 tile32540))) (join (join (join tile32544 tile32548) (join tile32552 tile32556)) (join (join tile32560 tile32564) (join tile32568 tile32572)))) (join (join (join (join tile32576 tile32580) (join tile32584 tile32588)) (join (join tile32592 tile32596) (join tile32600 tile32604))) (join (join (join tile32608 tile32612) (join tile32616 tile32620)) (join (join tile32624 tile32628) (join tile32632 tile32636))))) (join (join (join (join (join tile32640 tile32644) (join tile32648 tile32652)) (join (join tile32656 tile32660) (join tile32664 tile32668))) (join (join (join tile32672 tile32676) (join tile32680 tile32684)) (join (join tile32688 tile32692) (join tile32696 tile32700)))) (join (join (join (join tile32704 tile32708) (join tile32712 tile32716)) (join (join tile32720 tile32724) (join tile32728 tile32732))) (join (join (join tile32736 tile32740) (join tile32744 tile32748)) (join (join tile32752 tile32756) (join tile32760 tile32764))))))

end Levine.RankThreeLowModel
