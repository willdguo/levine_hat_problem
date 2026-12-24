import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p6_0 : Holds (test 6) 0 12 := @tile (test 6) 0 12 (by kernel_check_true)
private theorem p6_12 : Holds (test 6) 12 24 := @tile (test 6) 12 12 (by kernel_check_true)
private theorem p6_24 : Holds (test 6) 24 36 := @tile (test 6) 24 12 (by kernel_check_true)
private theorem p6_36 : Holds (test 6) 36 48 := @tile (test 6) 36 12 (by kernel_check_true)
private theorem p6_48 : Holds (test 6) 48 60 := @tile (test 6) 48 12 (by kernel_check_true)
private theorem p6_60 : Holds (test 6) 60 72 := @tile (test 6) 60 12 (by kernel_check_true)
private theorem p6_72 : Holds (test 6) 72 84 := @tile (test 6) 72 12 (by kernel_check_true)
private theorem p6_84 : Holds (test 6) 84 96 := @tile (test 6) 84 12 (by kernel_check_true)
private theorem p6_96 : Holds (test 6) 96 108 := @tile (test 6) 96 12 (by kernel_check_true)
private theorem p6_108 : Holds (test 6) 108 120 := @tile (test 6) 108 12 (by kernel_check_true)
private theorem p6_120 : Holds (test 6) 120 132 := @tile (test 6) 120 12 (by kernel_check_true)
private theorem p6_132 : Holds (test 6) 132 144 := @tile (test 6) 132 12 (by kernel_check_true)
private theorem p6_144 : Holds (test 6) 144 156 := @tile (test 6) 144 12 (by kernel_check_true)
private theorem p6_156 : Holds (test 6) 156 168 := @tile (test 6) 156 12 (by kernel_check_true)
private theorem p6_168 : Holds (test 6) 168 180 := @tile (test 6) 168 12 (by kernel_check_true)
private theorem p6_180 : Holds (test 6) 180 192 := @tile (test 6) 180 12 (by kernel_check_true)
private theorem p6_192 : Holds (test 6) 192 204 := @tile (test 6) 192 12 (by kernel_check_true)
private theorem p6_204 : Holds (test 6) 204 216 := @tile (test 6) 204 12 (by kernel_check_true)
private theorem p6_216 : Holds (test 6) 216 228 := @tile (test 6) 216 12 (by kernel_check_true)
private theorem p6_228 : Holds (test 6) 228 240 := @tile (test 6) 228 12 (by kernel_check_true)
private theorem p6_240 : Holds (test 6) 240 252 := @tile (test 6) 240 12 (by kernel_check_true)
private theorem p6_252 : Holds (test 6) 252 256 := @tile (test 6) 252 4 (by kernel_check_true)

theorem segment6_0 : Holds (test 6) 0 256 := (join (join (join (join p6_0 p6_12) (join p6_24 (join p6_36 p6_48))) (join (join p6_60 (join p6_72 p6_84)) (join p6_96 (join p6_108 p6_120)))) (join (join (join p6_132 p6_144) (join p6_156 (join p6_168 p6_180))) (join (join p6_192 (join p6_204 p6_216)) (join p6_228 (join p6_240 p6_252)))))

end Levine.SmallCutTests
