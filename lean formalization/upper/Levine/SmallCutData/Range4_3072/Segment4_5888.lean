import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_5888 : Holds (test 4) 5888 5900 := @tile (test 4) 5888 12 (by kernel_check_true)
private theorem p4_5900 : Holds (test 4) 5900 5912 := @tile (test 4) 5900 12 (by kernel_check_true)
private theorem p4_5912 : Holds (test 4) 5912 5924 := @tile (test 4) 5912 12 (by kernel_check_true)
private theorem p4_5924 : Holds (test 4) 5924 5936 := @tile (test 4) 5924 12 (by kernel_check_true)
private theorem p4_5936 : Holds (test 4) 5936 5948 := @tile (test 4) 5936 12 (by kernel_check_true)
private theorem p4_5948 : Holds (test 4) 5948 5952 := @tile (test 4) 5948 4 (by kernel_check_true)

theorem segment4_5888 : Holds (test 4) 5888 5952 := (join (join p4_5888 (join p4_5900 p4_5912)) (join p4_5924 (join p4_5936 p4_5948)))

end Levine.SmallCutTests
