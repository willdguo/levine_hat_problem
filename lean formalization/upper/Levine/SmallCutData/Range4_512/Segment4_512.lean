import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_512 : Holds (test 4) 512 524 := @tile (test 4) 512 12 (by kernel_check_true)
private theorem p4_524 : Holds (test 4) 524 536 := @tile (test 4) 524 12 (by kernel_check_true)
private theorem p4_536 : Holds (test 4) 536 548 := @tile (test 4) 536 12 (by kernel_check_true)
private theorem p4_548 : Holds (test 4) 548 560 := @tile (test 4) 548 12 (by kernel_check_true)
private theorem p4_560 : Holds (test 4) 560 572 := @tile (test 4) 560 12 (by kernel_check_true)
private theorem p4_572 : Holds (test 4) 572 584 := @tile (test 4) 572 12 (by kernel_check_true)
private theorem p4_584 : Holds (test 4) 584 596 := @tile (test 4) 584 12 (by kernel_check_true)
private theorem p4_596 : Holds (test 4) 596 608 := @tile (test 4) 596 12 (by kernel_check_true)
private theorem p4_608 : Holds (test 4) 608 620 := @tile (test 4) 608 12 (by kernel_check_true)
private theorem p4_620 : Holds (test 4) 620 632 := @tile (test 4) 620 12 (by kernel_check_true)
private theorem p4_632 : Holds (test 4) 632 644 := @tile (test 4) 632 12 (by kernel_check_true)
private theorem p4_644 : Holds (test 4) 644 656 := @tile (test 4) 644 12 (by kernel_check_true)
private theorem p4_656 : Holds (test 4) 656 668 := @tile (test 4) 656 12 (by kernel_check_true)
private theorem p4_668 : Holds (test 4) 668 680 := @tile (test 4) 668 12 (by kernel_check_true)
private theorem p4_680 : Holds (test 4) 680 692 := @tile (test 4) 680 12 (by kernel_check_true)
private theorem p4_692 : Holds (test 4) 692 704 := @tile (test 4) 692 12 (by kernel_check_true)
private theorem p4_704 : Holds (test 4) 704 716 := @tile (test 4) 704 12 (by kernel_check_true)
private theorem p4_716 : Holds (test 4) 716 728 := @tile (test 4) 716 12 (by kernel_check_true)
private theorem p4_728 : Holds (test 4) 728 740 := @tile (test 4) 728 12 (by kernel_check_true)
private theorem p4_740 : Holds (test 4) 740 752 := @tile (test 4) 740 12 (by kernel_check_true)
private theorem p4_752 : Holds (test 4) 752 764 := @tile (test 4) 752 12 (by kernel_check_true)
private theorem p4_764 : Holds (test 4) 764 768 := @tile (test 4) 764 4 (by kernel_check_true)

theorem segment4_512 : Holds (test 4) 512 768 := (join (join (join (join p4_512 p4_524) (join p4_536 (join p4_548 p4_560))) (join (join p4_572 (join p4_584 p4_596)) (join p4_608 (join p4_620 p4_632)))) (join (join (join p4_644 p4_656) (join p4_668 (join p4_680 p4_692))) (join (join p4_704 (join p4_716 p4_728)) (join p4_740 (join p4_752 p4_764)))))

end Levine.SmallCutTests
