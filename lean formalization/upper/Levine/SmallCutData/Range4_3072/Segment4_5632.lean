import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_5632 : Holds (test 4) 5632 5644 := @tile (test 4) 5632 12 (by kernel_check_true)
private theorem p4_5644 : Holds (test 4) 5644 5656 := @tile (test 4) 5644 12 (by kernel_check_true)
private theorem p4_5656 : Holds (test 4) 5656 5668 := @tile (test 4) 5656 12 (by kernel_check_true)
private theorem p4_5668 : Holds (test 4) 5668 5680 := @tile (test 4) 5668 12 (by kernel_check_true)
private theorem p4_5680 : Holds (test 4) 5680 5692 := @tile (test 4) 5680 12 (by kernel_check_true)
private theorem p4_5692 : Holds (test 4) 5692 5704 := @tile (test 4) 5692 12 (by kernel_check_true)
private theorem p4_5704 : Holds (test 4) 5704 5716 := @tile (test 4) 5704 12 (by kernel_check_true)
private theorem p4_5716 : Holds (test 4) 5716 5728 := @tile (test 4) 5716 12 (by kernel_check_true)
private theorem p4_5728 : Holds (test 4) 5728 5740 := @tile (test 4) 5728 12 (by kernel_check_true)
private theorem p4_5740 : Holds (test 4) 5740 5752 := @tile (test 4) 5740 12 (by kernel_check_true)
private theorem p4_5752 : Holds (test 4) 5752 5764 := @tile (test 4) 5752 12 (by kernel_check_true)
private theorem p4_5764 : Holds (test 4) 5764 5776 := @tile (test 4) 5764 12 (by kernel_check_true)
private theorem p4_5776 : Holds (test 4) 5776 5788 := @tile (test 4) 5776 12 (by kernel_check_true)
private theorem p4_5788 : Holds (test 4) 5788 5800 := @tile (test 4) 5788 12 (by kernel_check_true)
private theorem p4_5800 : Holds (test 4) 5800 5812 := @tile (test 4) 5800 12 (by kernel_check_true)
private theorem p4_5812 : Holds (test 4) 5812 5824 := @tile (test 4) 5812 12 (by kernel_check_true)
private theorem p4_5824 : Holds (test 4) 5824 5836 := @tile (test 4) 5824 12 (by kernel_check_true)
private theorem p4_5836 : Holds (test 4) 5836 5848 := @tile (test 4) 5836 12 (by kernel_check_true)
private theorem p4_5848 : Holds (test 4) 5848 5860 := @tile (test 4) 5848 12 (by kernel_check_true)
private theorem p4_5860 : Holds (test 4) 5860 5872 := @tile (test 4) 5860 12 (by kernel_check_true)
private theorem p4_5872 : Holds (test 4) 5872 5884 := @tile (test 4) 5872 12 (by kernel_check_true)
private theorem p4_5884 : Holds (test 4) 5884 5888 := @tile (test 4) 5884 4 (by kernel_check_true)

theorem segment4_5632 : Holds (test 4) 5632 5888 := (join (join (join (join p4_5632 p4_5644) (join p4_5656 (join p4_5668 p4_5680))) (join (join p4_5692 (join p4_5704 p4_5716)) (join p4_5728 (join p4_5740 p4_5752)))) (join (join (join p4_5764 p4_5776) (join p4_5788 (join p4_5800 p4_5812))) (join (join p4_5824 (join p4_5836 p4_5848)) (join p4_5860 (join p4_5872 p4_5884)))))

end Levine.SmallCutTests
