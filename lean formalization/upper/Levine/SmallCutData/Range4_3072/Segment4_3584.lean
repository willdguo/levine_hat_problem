import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_3584 : Holds (test 4) 3584 3596 := @tile (test 4) 3584 12 (by kernel_check_true)
private theorem p4_3596 : Holds (test 4) 3596 3608 := @tile (test 4) 3596 12 (by kernel_check_true)
private theorem p4_3608 : Holds (test 4) 3608 3620 := @tile (test 4) 3608 12 (by kernel_check_true)
private theorem p4_3620 : Holds (test 4) 3620 3632 := @tile (test 4) 3620 12 (by kernel_check_true)
private theorem p4_3632 : Holds (test 4) 3632 3644 := @tile (test 4) 3632 12 (by kernel_check_true)
private theorem p4_3644 : Holds (test 4) 3644 3656 := @tile (test 4) 3644 12 (by kernel_check_true)
private theorem p4_3656 : Holds (test 4) 3656 3668 := @tile (test 4) 3656 12 (by kernel_check_true)
private theorem p4_3668 : Holds (test 4) 3668 3680 := @tile (test 4) 3668 12 (by kernel_check_true)
private theorem p4_3680 : Holds (test 4) 3680 3692 := @tile (test 4) 3680 12 (by kernel_check_true)
private theorem p4_3692 : Holds (test 4) 3692 3704 := @tile (test 4) 3692 12 (by kernel_check_true)
private theorem p4_3704 : Holds (test 4) 3704 3716 := @tile (test 4) 3704 12 (by kernel_check_true)
private theorem p4_3716 : Holds (test 4) 3716 3728 := @tile (test 4) 3716 12 (by kernel_check_true)
private theorem p4_3728 : Holds (test 4) 3728 3740 := @tile (test 4) 3728 12 (by kernel_check_true)
private theorem p4_3740 : Holds (test 4) 3740 3752 := @tile (test 4) 3740 12 (by kernel_check_true)
private theorem p4_3752 : Holds (test 4) 3752 3764 := @tile (test 4) 3752 12 (by kernel_check_true)
private theorem p4_3764 : Holds (test 4) 3764 3776 := @tile (test 4) 3764 12 (by kernel_check_true)
private theorem p4_3776 : Holds (test 4) 3776 3788 := @tile (test 4) 3776 12 (by kernel_check_true)
private theorem p4_3788 : Holds (test 4) 3788 3800 := @tile (test 4) 3788 12 (by kernel_check_true)
private theorem p4_3800 : Holds (test 4) 3800 3812 := @tile (test 4) 3800 12 (by kernel_check_true)
private theorem p4_3812 : Holds (test 4) 3812 3824 := @tile (test 4) 3812 12 (by kernel_check_true)
private theorem p4_3824 : Holds (test 4) 3824 3836 := @tile (test 4) 3824 12 (by kernel_check_true)
private theorem p4_3836 : Holds (test 4) 3836 3840 := @tile (test 4) 3836 4 (by kernel_check_true)

theorem segment4_3584 : Holds (test 4) 3584 3840 := (join (join (join (join p4_3584 p4_3596) (join p4_3608 (join p4_3620 p4_3632))) (join (join p4_3644 (join p4_3656 p4_3668)) (join p4_3680 (join p4_3692 p4_3704)))) (join (join (join p4_3716 p4_3728) (join p4_3740 (join p4_3752 p4_3764))) (join (join p4_3776 (join p4_3788 p4_3800)) (join p4_3812 (join p4_3824 p4_3836)))))

end Levine.SmallCutTests
