import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_5376 : Holds (test 4) 5376 5388 := @tile (test 4) 5376 12 (by kernel_check_true)
private theorem p4_5388 : Holds (test 4) 5388 5400 := @tile (test 4) 5388 12 (by kernel_check_true)
private theorem p4_5400 : Holds (test 4) 5400 5412 := @tile (test 4) 5400 12 (by kernel_check_true)
private theorem p4_5412 : Holds (test 4) 5412 5424 := @tile (test 4) 5412 12 (by kernel_check_true)
private theorem p4_5424 : Holds (test 4) 5424 5436 := @tile (test 4) 5424 12 (by kernel_check_true)
private theorem p4_5436 : Holds (test 4) 5436 5448 := @tile (test 4) 5436 12 (by kernel_check_true)
private theorem p4_5448 : Holds (test 4) 5448 5460 := @tile (test 4) 5448 12 (by kernel_check_true)
private theorem p4_5460 : Holds (test 4) 5460 5472 := @tile (test 4) 5460 12 (by kernel_check_true)
private theorem p4_5472 : Holds (test 4) 5472 5484 := @tile (test 4) 5472 12 (by kernel_check_true)
private theorem p4_5484 : Holds (test 4) 5484 5496 := @tile (test 4) 5484 12 (by kernel_check_true)
private theorem p4_5496 : Holds (test 4) 5496 5508 := @tile (test 4) 5496 12 (by kernel_check_true)
private theorem p4_5508 : Holds (test 4) 5508 5520 := @tile (test 4) 5508 12 (by kernel_check_true)
private theorem p4_5520 : Holds (test 4) 5520 5532 := @tile (test 4) 5520 12 (by kernel_check_true)
private theorem p4_5532 : Holds (test 4) 5532 5544 := @tile (test 4) 5532 12 (by kernel_check_true)
private theorem p4_5544 : Holds (test 4) 5544 5556 := @tile (test 4) 5544 12 (by kernel_check_true)
private theorem p4_5556 : Holds (test 4) 5556 5568 := @tile (test 4) 5556 12 (by kernel_check_true)
private theorem p4_5568 : Holds (test 4) 5568 5580 := @tile (test 4) 5568 12 (by kernel_check_true)
private theorem p4_5580 : Holds (test 4) 5580 5592 := @tile (test 4) 5580 12 (by kernel_check_true)
private theorem p4_5592 : Holds (test 4) 5592 5604 := @tile (test 4) 5592 12 (by kernel_check_true)
private theorem p4_5604 : Holds (test 4) 5604 5616 := @tile (test 4) 5604 12 (by kernel_check_true)
private theorem p4_5616 : Holds (test 4) 5616 5628 := @tile (test 4) 5616 12 (by kernel_check_true)
private theorem p4_5628 : Holds (test 4) 5628 5632 := @tile (test 4) 5628 4 (by kernel_check_true)

theorem segment4_5376 : Holds (test 4) 5376 5632 := (join (join (join (join p4_5376 p4_5388) (join p4_5400 (join p4_5412 p4_5424))) (join (join p4_5436 (join p4_5448 p4_5460)) (join p4_5472 (join p4_5484 p4_5496)))) (join (join (join p4_5508 p4_5520) (join p4_5532 (join p4_5544 p4_5556))) (join (join p4_5568 (join p4_5580 p4_5592)) (join p4_5604 (join p4_5616 p4_5628)))))

end Levine.SmallCutTests
