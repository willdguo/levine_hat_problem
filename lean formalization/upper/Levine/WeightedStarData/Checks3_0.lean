import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w3_0 : Holds (test 3) 0 12 := @tile (test 3) 0 12 (by kernel_check_true)
private theorem w3_12 : Holds (test 3) 12 24 := @tile (test 3) 12 12 (by kernel_check_true)
private theorem w3_24 : Holds (test 3) 24 36 := @tile (test 3) 24 12 (by kernel_check_true)
private theorem w3_36 : Holds (test 3) 36 48 := @tile (test 3) 36 12 (by kernel_check_true)
private theorem w3_48 : Holds (test 3) 48 60 := @tile (test 3) 48 12 (by kernel_check_true)
private theorem w3_60 : Holds (test 3) 60 72 := @tile (test 3) 60 12 (by kernel_check_true)
private theorem w3_72 : Holds (test 3) 72 84 := @tile (test 3) 72 12 (by kernel_check_true)
private theorem w3_84 : Holds (test 3) 84 96 := @tile (test 3) 84 12 (by kernel_check_true)
private theorem w3_96 : Holds (test 3) 96 108 := @tile (test 3) 96 12 (by kernel_check_true)
private theorem w3_108 : Holds (test 3) 108 120 := @tile (test 3) 108 12 (by kernel_check_true)
private theorem w3_120 : Holds (test 3) 120 132 := @tile (test 3) 120 12 (by kernel_check_true)
private theorem w3_132 : Holds (test 3) 132 144 := @tile (test 3) 132 12 (by kernel_check_true)
private theorem w3_144 : Holds (test 3) 144 156 := @tile (test 3) 144 12 (by kernel_check_true)
private theorem w3_156 : Holds (test 3) 156 168 := @tile (test 3) 156 12 (by kernel_check_true)
private theorem w3_168 : Holds (test 3) 168 180 := @tile (test 3) 168 12 (by kernel_check_true)
private theorem w3_180 : Holds (test 3) 180 192 := @tile (test 3) 180 12 (by kernel_check_true)

theorem segment3_0 : Holds (test 3) 0 192 := (join (join (join (join w3_0 w3_12) (join w3_24 w3_36)) (join (join w3_48 w3_60) (join w3_72 w3_84))) (join (join (join w3_96 w3_108) (join w3_120 w3_132)) (join (join w3_144 w3_156) (join w3_168 w3_180))))

end Levine.WeightedStarTests
