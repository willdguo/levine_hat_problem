import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_5376 : Holds (test 4) 5376 5388 := @tile (test 4) 5376 12 (by kernel_check_true)

private theorem w4_5388 : Holds (test 4) 5388 5400 := @tile (test 4) 5388 12 (by kernel_check_true)

private theorem w4_5400 : Holds (test 4) 5400 5412 := @tile (test 4) 5400 12 (by kernel_check_true)

private theorem w4_5412 : Holds (test 4) 5412 5424 := @tile (test 4) 5412 12 (by kernel_check_true)

private theorem w4_5424 : Holds (test 4) 5424 5436 := @tile (test 4) 5424 12 (by kernel_check_true)

private theorem w4_5436 : Holds (test 4) 5436 5448 := @tile (test 4) 5436 12 (by kernel_check_true)

private theorem w4_5448 : Holds (test 4) 5448 5460 := @tile (test 4) 5448 12 (by kernel_check_true)

private theorem w4_5460 : Holds (test 4) 5460 5472 := @tile (test 4) 5460 12 (by kernel_check_true)

private theorem w4_5472 : Holds (test 4) 5472 5484 := @tile (test 4) 5472 12 (by kernel_check_true)

private theorem w4_5484 : Holds (test 4) 5484 5496 := @tile (test 4) 5484 12 (by kernel_check_true)

private theorem w4_5496 : Holds (test 4) 5496 5508 := @tile (test 4) 5496 12 (by kernel_check_true)

private theorem w4_5508 : Holds (test 4) 5508 5520 := @tile (test 4) 5508 12 (by kernel_check_true)

private theorem w4_5520 : Holds (test 4) 5520 5532 := @tile (test 4) 5520 12 (by kernel_check_true)

private theorem w4_5532 : Holds (test 4) 5532 5544 := @tile (test 4) 5532 12 (by kernel_check_true)

private theorem w4_5544 : Holds (test 4) 5544 5556 := @tile (test 4) 5544 12 (by kernel_check_true)

private theorem w4_5556 : Holds (test 4) 5556 5568 := @tile (test 4) 5556 12 (by kernel_check_true)

theorem segment4_5376 : Holds (test 4) 5376 5568 := (join (join (join (join w4_5376 w4_5388) (join w4_5400 w4_5412)) (join (join w4_5424 w4_5436) (join w4_5448 w4_5460))) (join (join (join w4_5472 w4_5484) (join w4_5496 w4_5508)) (join (join w4_5520 w4_5532) (join w4_5544 w4_5556))))

end Levine.WeightedStarTests
