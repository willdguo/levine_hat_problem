import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p6_512 : Holds (test 6) 512 524 := @tile (test 6) 512 12 (by kernel_check_true)
private theorem p6_524 : Holds (test 6) 524 536 := @tile (test 6) 524 12 (by kernel_check_true)
private theorem p6_536 : Holds (test 6) 536 548 := @tile (test 6) 536 12 (by kernel_check_true)
private theorem p6_548 : Holds (test 6) 548 560 := @tile (test 6) 548 12 (by kernel_check_true)
private theorem p6_560 : Holds (test 6) 560 572 := @tile (test 6) 560 12 (by kernel_check_true)
private theorem p6_572 : Holds (test 6) 572 584 := @tile (test 6) 572 12 (by kernel_check_true)
private theorem p6_584 : Holds (test 6) 584 596 := @tile (test 6) 584 12 (by kernel_check_true)
private theorem p6_596 : Holds (test 6) 596 608 := @tile (test 6) 596 12 (by kernel_check_true)
private theorem p6_608 : Holds (test 6) 608 620 := @tile (test 6) 608 12 (by kernel_check_true)
private theorem p6_620 : Holds (test 6) 620 632 := @tile (test 6) 620 12 (by kernel_check_true)
private theorem p6_632 : Holds (test 6) 632 644 := @tile (test 6) 632 12 (by kernel_check_true)
private theorem p6_644 : Holds (test 6) 644 648 := @tile (test 6) 644 4 (by kernel_check_true)

theorem segment6_512 : Holds (test 6) 512 648 := (join (join (join p6_512 (join p6_524 p6_536)) (join p6_548 (join p6_560 p6_572))) (join (join p6_584 (join p6_596 p6_608)) (join p6_620 (join p6_632 p6_644))))

end Levine.SmallCutTests
