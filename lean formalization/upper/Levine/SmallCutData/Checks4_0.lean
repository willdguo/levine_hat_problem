import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_0 : Holds (test 4) 0 12 := @tile (test 4) 0 12 (by kernel_check_true)
private theorem p4_12 : Holds (test 4) 12 24 := @tile (test 4) 12 12 (by kernel_check_true)
private theorem p4_24 : Holds (test 4) 24 36 := @tile (test 4) 24 12 (by kernel_check_true)
private theorem p4_36 : Holds (test 4) 36 48 := @tile (test 4) 36 12 (by kernel_check_true)
private theorem p4_48 : Holds (test 4) 48 60 := @tile (test 4) 48 12 (by kernel_check_true)
private theorem p4_60 : Holds (test 4) 60 72 := @tile (test 4) 60 12 (by kernel_check_true)
private theorem p4_72 : Holds (test 4) 72 84 := @tile (test 4) 72 12 (by kernel_check_true)
private theorem p4_84 : Holds (test 4) 84 96 := @tile (test 4) 84 12 (by kernel_check_true)
private theorem p4_96 : Holds (test 4) 96 108 := @tile (test 4) 96 12 (by kernel_check_true)
private theorem p4_108 : Holds (test 4) 108 120 := @tile (test 4) 108 12 (by kernel_check_true)
private theorem p4_120 : Holds (test 4) 120 132 := @tile (test 4) 120 12 (by kernel_check_true)
private theorem p4_132 : Holds (test 4) 132 144 := @tile (test 4) 132 12 (by kernel_check_true)
private theorem p4_144 : Holds (test 4) 144 156 := @tile (test 4) 144 12 (by kernel_check_true)
private theorem p4_156 : Holds (test 4) 156 168 := @tile (test 4) 156 12 (by kernel_check_true)
private theorem p4_168 : Holds (test 4) 168 180 := @tile (test 4) 168 12 (by kernel_check_true)
private theorem p4_180 : Holds (test 4) 180 192 := @tile (test 4) 180 12 (by kernel_check_true)
private theorem p4_192 : Holds (test 4) 192 204 := @tile (test 4) 192 12 (by kernel_check_true)
private theorem p4_204 : Holds (test 4) 204 216 := @tile (test 4) 204 12 (by kernel_check_true)
private theorem p4_216 : Holds (test 4) 216 228 := @tile (test 4) 216 12 (by kernel_check_true)
private theorem p4_228 : Holds (test 4) 228 240 := @tile (test 4) 228 12 (by kernel_check_true)
private theorem p4_240 : Holds (test 4) 240 252 := @tile (test 4) 240 12 (by kernel_check_true)
private theorem p4_252 : Holds (test 4) 252 256 := @tile (test 4) 252 4 (by kernel_check_true)

theorem segment4_0 : Holds (test 4) 0 256 := (join (join (join (join p4_0 p4_12) (join p4_24 (join p4_36 p4_48))) (join (join p4_60 (join p4_72 p4_84)) (join p4_96 (join p4_108 p4_120)))) (join (join (join p4_132 p4_144) (join p4_156 (join p4_168 p4_180))) (join (join p4_192 (join p4_204 p4_216)) (join p4_228 (join p4_240 p4_252)))))

end Levine.SmallCutTests
