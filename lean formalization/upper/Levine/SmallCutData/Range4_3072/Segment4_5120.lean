import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_5120 : Holds (test 4) 5120 5132 := @tile (test 4) 5120 12 (by kernel_check_true)
private theorem p4_5132 : Holds (test 4) 5132 5144 := @tile (test 4) 5132 12 (by kernel_check_true)
private theorem p4_5144 : Holds (test 4) 5144 5156 := @tile (test 4) 5144 12 (by kernel_check_true)
private theorem p4_5156 : Holds (test 4) 5156 5168 := @tile (test 4) 5156 12 (by kernel_check_true)
private theorem p4_5168 : Holds (test 4) 5168 5180 := @tile (test 4) 5168 12 (by kernel_check_true)
private theorem p4_5180 : Holds (test 4) 5180 5192 := @tile (test 4) 5180 12 (by kernel_check_true)
private theorem p4_5192 : Holds (test 4) 5192 5204 := @tile (test 4) 5192 12 (by kernel_check_true)
private theorem p4_5204 : Holds (test 4) 5204 5216 := @tile (test 4) 5204 12 (by kernel_check_true)
private theorem p4_5216 : Holds (test 4) 5216 5228 := @tile (test 4) 5216 12 (by kernel_check_true)
private theorem p4_5228 : Holds (test 4) 5228 5240 := @tile (test 4) 5228 12 (by kernel_check_true)
private theorem p4_5240 : Holds (test 4) 5240 5252 := @tile (test 4) 5240 12 (by kernel_check_true)
private theorem p4_5252 : Holds (test 4) 5252 5264 := @tile (test 4) 5252 12 (by kernel_check_true)
private theorem p4_5264 : Holds (test 4) 5264 5276 := @tile (test 4) 5264 12 (by kernel_check_true)
private theorem p4_5276 : Holds (test 4) 5276 5288 := @tile (test 4) 5276 12 (by kernel_check_true)
private theorem p4_5288 : Holds (test 4) 5288 5300 := @tile (test 4) 5288 12 (by kernel_check_true)
private theorem p4_5300 : Holds (test 4) 5300 5312 := @tile (test 4) 5300 12 (by kernel_check_true)
private theorem p4_5312 : Holds (test 4) 5312 5324 := @tile (test 4) 5312 12 (by kernel_check_true)
private theorem p4_5324 : Holds (test 4) 5324 5336 := @tile (test 4) 5324 12 (by kernel_check_true)
private theorem p4_5336 : Holds (test 4) 5336 5348 := @tile (test 4) 5336 12 (by kernel_check_true)
private theorem p4_5348 : Holds (test 4) 5348 5360 := @tile (test 4) 5348 12 (by kernel_check_true)
private theorem p4_5360 : Holds (test 4) 5360 5372 := @tile (test 4) 5360 12 (by kernel_check_true)
private theorem p4_5372 : Holds (test 4) 5372 5376 := @tile (test 4) 5372 4 (by kernel_check_true)

theorem segment4_5120 : Holds (test 4) 5120 5376 := (join (join (join (join p4_5120 p4_5132) (join p4_5144 (join p4_5156 p4_5168))) (join (join p4_5180 (join p4_5192 p4_5204)) (join p4_5216 (join p4_5228 p4_5240)))) (join (join (join p4_5252 p4_5264) (join p4_5276 (join p4_5288 p4_5300))) (join (join p4_5312 (join p4_5324 p4_5336)) (join p4_5348 (join p4_5360 p4_5372)))))

end Levine.SmallCutTests
