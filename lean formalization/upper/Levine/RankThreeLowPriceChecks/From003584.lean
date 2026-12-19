import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile3584 : Holds test 3584 3588 :=
  @tile test 3584 4 (by kernel_check_true)

private theorem tile3588 : Holds test 3588 3592 :=
  @tile test 3588 4 (by kernel_check_true)

private theorem tile3592 : Holds test 3592 3596 :=
  @tile test 3592 4 (by kernel_check_true)

private theorem tile3596 : Holds test 3596 3600 :=
  @tile test 3596 4 (by kernel_check_true)

private theorem tile3600 : Holds test 3600 3604 :=
  @tile test 3600 4 (by kernel_check_true)

private theorem tile3604 : Holds test 3604 3608 :=
  @tile test 3604 4 (by kernel_check_true)

private theorem tile3608 : Holds test 3608 3612 :=
  @tile test 3608 4 (by kernel_check_true)

private theorem tile3612 : Holds test 3612 3616 :=
  @tile test 3612 4 (by kernel_check_true)

private theorem tile3616 : Holds test 3616 3620 :=
  @tile test 3616 4 (by kernel_check_true)

private theorem tile3620 : Holds test 3620 3624 :=
  @tile test 3620 4 (by kernel_check_true)

private theorem tile3624 : Holds test 3624 3628 :=
  @tile test 3624 4 (by kernel_check_true)

private theorem tile3628 : Holds test 3628 3632 :=
  @tile test 3628 4 (by kernel_check_true)

private theorem tile3632 : Holds test 3632 3636 :=
  @tile test 3632 4 (by kernel_check_true)

private theorem tile3636 : Holds test 3636 3640 :=
  @tile test 3636 4 (by kernel_check_true)

private theorem tile3640 : Holds test 3640 3644 :=
  @tile test 3640 4 (by kernel_check_true)

private theorem tile3644 : Holds test 3644 3648 :=
  @tile test 3644 4 (by kernel_check_true)

private theorem tile3648 : Holds test 3648 3652 :=
  @tile test 3648 4 (by kernel_check_true)

private theorem tile3652 : Holds test 3652 3656 :=
  @tile test 3652 4 (by kernel_check_true)

private theorem tile3656 : Holds test 3656 3660 :=
  @tile test 3656 4 (by kernel_check_true)

private theorem tile3660 : Holds test 3660 3664 :=
  @tile test 3660 4 (by kernel_check_true)

private theorem tile3664 : Holds test 3664 3668 :=
  @tile test 3664 4 (by kernel_check_true)

private theorem tile3668 : Holds test 3668 3672 :=
  @tile test 3668 4 (by kernel_check_true)

private theorem tile3672 : Holds test 3672 3676 :=
  @tile test 3672 4 (by kernel_check_true)

private theorem tile3676 : Holds test 3676 3680 :=
  @tile test 3676 4 (by kernel_check_true)

private theorem tile3680 : Holds test 3680 3684 :=
  @tile test 3680 4 (by kernel_check_true)

private theorem tile3684 : Holds test 3684 3688 :=
  @tile test 3684 4 (by kernel_check_true)

private theorem tile3688 : Holds test 3688 3692 :=
  @tile test 3688 4 (by kernel_check_true)

private theorem tile3692 : Holds test 3692 3696 :=
  @tile test 3692 4 (by kernel_check_true)

private theorem tile3696 : Holds test 3696 3700 :=
  @tile test 3696 4 (by kernel_check_true)

private theorem tile3700 : Holds test 3700 3704 :=
  @tile test 3700 4 (by kernel_check_true)

private theorem tile3704 : Holds test 3704 3708 :=
  @tile test 3704 4 (by kernel_check_true)

private theorem tile3708 : Holds test 3708 3712 :=
  @tile test 3708 4 (by kernel_check_true)

private theorem tile3712 : Holds test 3712 3716 :=
  @tile test 3712 4 (by kernel_check_true)

private theorem tile3716 : Holds test 3716 3720 :=
  @tile test 3716 4 (by kernel_check_true)

private theorem tile3720 : Holds test 3720 3724 :=
  @tile test 3720 4 (by kernel_check_true)

private theorem tile3724 : Holds test 3724 3728 :=
  @tile test 3724 4 (by kernel_check_true)

private theorem tile3728 : Holds test 3728 3732 :=
  @tile test 3728 4 (by kernel_check_true)

private theorem tile3732 : Holds test 3732 3736 :=
  @tile test 3732 4 (by kernel_check_true)

private theorem tile3736 : Holds test 3736 3740 :=
  @tile test 3736 4 (by kernel_check_true)

private theorem tile3740 : Holds test 3740 3744 :=
  @tile test 3740 4 (by kernel_check_true)

private theorem tile3744 : Holds test 3744 3748 :=
  @tile test 3744 4 (by kernel_check_true)

private theorem tile3748 : Holds test 3748 3752 :=
  @tile test 3748 4 (by kernel_check_true)

private theorem tile3752 : Holds test 3752 3756 :=
  @tile test 3752 4 (by kernel_check_true)

private theorem tile3756 : Holds test 3756 3760 :=
  @tile test 3756 4 (by kernel_check_true)

private theorem tile3760 : Holds test 3760 3764 :=
  @tile test 3760 4 (by kernel_check_true)

private theorem tile3764 : Holds test 3764 3768 :=
  @tile test 3764 4 (by kernel_check_true)

private theorem tile3768 : Holds test 3768 3772 :=
  @tile test 3768 4 (by kernel_check_true)

private theorem tile3772 : Holds test 3772 3776 :=
  @tile test 3772 4 (by kernel_check_true)

private theorem tile3776 : Holds test 3776 3780 :=
  @tile test 3776 4 (by kernel_check_true)

private theorem tile3780 : Holds test 3780 3784 :=
  @tile test 3780 4 (by kernel_check_true)

private theorem tile3784 : Holds test 3784 3788 :=
  @tile test 3784 4 (by kernel_check_true)

private theorem tile3788 : Holds test 3788 3792 :=
  @tile test 3788 4 (by kernel_check_true)

private theorem tile3792 : Holds test 3792 3796 :=
  @tile test 3792 4 (by kernel_check_true)

private theorem tile3796 : Holds test 3796 3800 :=
  @tile test 3796 4 (by kernel_check_true)

private theorem tile3800 : Holds test 3800 3804 :=
  @tile test 3800 4 (by kernel_check_true)

private theorem tile3804 : Holds test 3804 3808 :=
  @tile test 3804 4 (by kernel_check_true)

private theorem tile3808 : Holds test 3808 3812 :=
  @tile test 3808 4 (by kernel_check_true)

private theorem tile3812 : Holds test 3812 3816 :=
  @tile test 3812 4 (by kernel_check_true)

private theorem tile3816 : Holds test 3816 3820 :=
  @tile test 3816 4 (by kernel_check_true)

private theorem tile3820 : Holds test 3820 3824 :=
  @tile test 3820 4 (by kernel_check_true)

private theorem tile3824 : Holds test 3824 3828 :=
  @tile test 3824 4 (by kernel_check_true)

private theorem tile3828 : Holds test 3828 3832 :=
  @tile test 3828 4 (by kernel_check_true)

private theorem tile3832 : Holds test 3832 3836 :=
  @tile test 3832 4 (by kernel_check_true)

private theorem tile3836 : Holds test 3836 3840 :=
  @tile test 3836 4 (by kernel_check_true)

theorem rows3584 : Holds test 3584 3840 :=
  (join (join (join (join (join (join tile3584 tile3588) (join tile3592 tile3596)) (join (join tile3600 tile3604) (join tile3608 tile3612))) (join (join (join tile3616 tile3620) (join tile3624 tile3628)) (join (join tile3632 tile3636) (join tile3640 tile3644)))) (join (join (join (join tile3648 tile3652) (join tile3656 tile3660)) (join (join tile3664 tile3668) (join tile3672 tile3676))) (join (join (join tile3680 tile3684) (join tile3688 tile3692)) (join (join tile3696 tile3700) (join tile3704 tile3708))))) (join (join (join (join (join tile3712 tile3716) (join tile3720 tile3724)) (join (join tile3728 tile3732) (join tile3736 tile3740))) (join (join (join tile3744 tile3748) (join tile3752 tile3756)) (join (join tile3760 tile3764) (join tile3768 tile3772)))) (join (join (join (join tile3776 tile3780) (join tile3784 tile3788)) (join (join tile3792 tile3796) (join tile3800 tile3804))) (join (join (join tile3808 tile3812) (join tile3816 tile3820)) (join (join tile3824 tile3828) (join tile3832 tile3836))))))

end Levine.RankThreeLowModel
