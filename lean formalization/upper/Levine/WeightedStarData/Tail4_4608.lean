import Levine.WeightedStarArchiveCheck

namespace Levine.WeightedStarTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem w4_4608 : Holds (test 4) 4608 4620 := @tile (test 4) 4608 12 (by kernel_check_true)

private theorem w4_4620 : Holds (test 4) 4620 4632 := @tile (test 4) 4620 12 (by kernel_check_true)

private theorem w4_4632 : Holds (test 4) 4632 4644 := @tile (test 4) 4632 12 (by kernel_check_true)

private theorem w4_4644 : Holds (test 4) 4644 4656 := @tile (test 4) 4644 12 (by kernel_check_true)

private theorem w4_4656 : Holds (test 4) 4656 4668 := @tile (test 4) 4656 12 (by kernel_check_true)

private theorem w4_4668 : Holds (test 4) 4668 4680 := @tile (test 4) 4668 12 (by kernel_check_true)

private theorem w4_4680 : Holds (test 4) 4680 4692 := @tile (test 4) 4680 12 (by kernel_check_true)

private theorem w4_4692 : Holds (test 4) 4692 4704 := @tile (test 4) 4692 12 (by kernel_check_true)

private theorem w4_4704 : Holds (test 4) 4704 4716 := @tile (test 4) 4704 12 (by kernel_check_true)

private theorem w4_4716 : Holds (test 4) 4716 4728 := @tile (test 4) 4716 12 (by kernel_check_true)

private theorem w4_4728 : Holds (test 4) 4728 4740 := @tile (test 4) 4728 12 (by kernel_check_true)

private theorem w4_4740 : Holds (test 4) 4740 4752 := @tile (test 4) 4740 12 (by kernel_check_true)

private theorem w4_4752 : Holds (test 4) 4752 4764 := @tile (test 4) 4752 12 (by kernel_check_true)

private theorem w4_4764 : Holds (test 4) 4764 4776 := @tile (test 4) 4764 12 (by kernel_check_true)

private theorem w4_4776 : Holds (test 4) 4776 4788 := @tile (test 4) 4776 12 (by kernel_check_true)

private theorem w4_4788 : Holds (test 4) 4788 4800 := @tile (test 4) 4788 12 (by kernel_check_true)

theorem segment4_4608 : Holds (test 4) 4608 4800 := (join (join (join (join w4_4608 w4_4620) (join w4_4632 w4_4644)) (join (join w4_4656 w4_4668) (join w4_4680 w4_4692))) (join (join (join w4_4704 w4_4716) (join w4_4728 w4_4740)) (join (join w4_4752 w4_4764) (join w4_4776 w4_4788))))

end Levine.WeightedStarTests
