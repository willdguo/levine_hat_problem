import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_4352 : Holds (test 4) 4352 4364 := @tile (test 4) 4352 12 (by kernel_check_true)
private theorem p4_4364 : Holds (test 4) 4364 4376 := @tile (test 4) 4364 12 (by kernel_check_true)
private theorem p4_4376 : Holds (test 4) 4376 4388 := @tile (test 4) 4376 12 (by kernel_check_true)
private theorem p4_4388 : Holds (test 4) 4388 4400 := @tile (test 4) 4388 12 (by kernel_check_true)
private theorem p4_4400 : Holds (test 4) 4400 4412 := @tile (test 4) 4400 12 (by kernel_check_true)
private theorem p4_4412 : Holds (test 4) 4412 4424 := @tile (test 4) 4412 12 (by kernel_check_true)
private theorem p4_4424 : Holds (test 4) 4424 4436 := @tile (test 4) 4424 12 (by kernel_check_true)
private theorem p4_4436 : Holds (test 4) 4436 4448 := @tile (test 4) 4436 12 (by kernel_check_true)
private theorem p4_4448 : Holds (test 4) 4448 4460 := @tile (test 4) 4448 12 (by kernel_check_true)
private theorem p4_4460 : Holds (test 4) 4460 4472 := @tile (test 4) 4460 12 (by kernel_check_true)
private theorem p4_4472 : Holds (test 4) 4472 4484 := @tile (test 4) 4472 12 (by kernel_check_true)
private theorem p4_4484 : Holds (test 4) 4484 4496 := @tile (test 4) 4484 12 (by kernel_check_true)
private theorem p4_4496 : Holds (test 4) 4496 4508 := @tile (test 4) 4496 12 (by kernel_check_true)
private theorem p4_4508 : Holds (test 4) 4508 4520 := @tile (test 4) 4508 12 (by kernel_check_true)
private theorem p4_4520 : Holds (test 4) 4520 4532 := @tile (test 4) 4520 12 (by kernel_check_true)
private theorem p4_4532 : Holds (test 4) 4532 4544 := @tile (test 4) 4532 12 (by kernel_check_true)
private theorem p4_4544 : Holds (test 4) 4544 4556 := @tile (test 4) 4544 12 (by kernel_check_true)
private theorem p4_4556 : Holds (test 4) 4556 4568 := @tile (test 4) 4556 12 (by kernel_check_true)
private theorem p4_4568 : Holds (test 4) 4568 4580 := @tile (test 4) 4568 12 (by kernel_check_true)
private theorem p4_4580 : Holds (test 4) 4580 4592 := @tile (test 4) 4580 12 (by kernel_check_true)
private theorem p4_4592 : Holds (test 4) 4592 4604 := @tile (test 4) 4592 12 (by kernel_check_true)
private theorem p4_4604 : Holds (test 4) 4604 4608 := @tile (test 4) 4604 4 (by kernel_check_true)

theorem segment4_4352 : Holds (test 4) 4352 4608 := (join (join (join (join p4_4352 p4_4364) (join p4_4376 (join p4_4388 p4_4400))) (join (join p4_4412 (join p4_4424 p4_4436)) (join p4_4448 (join p4_4460 p4_4472)))) (join (join (join p4_4484 p4_4496) (join p4_4508 (join p4_4520 p4_4532))) (join (join p4_4544 (join p4_4556 p4_4568)) (join p4_4580 (join p4_4592 p4_4604)))))

end Levine.SmallCutTests
