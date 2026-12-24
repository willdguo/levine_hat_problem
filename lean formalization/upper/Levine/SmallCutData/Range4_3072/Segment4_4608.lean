import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_4608 : Holds (test 4) 4608 4620 := @tile (test 4) 4608 12 (by kernel_check_true)
private theorem p4_4620 : Holds (test 4) 4620 4632 := @tile (test 4) 4620 12 (by kernel_check_true)
private theorem p4_4632 : Holds (test 4) 4632 4644 := @tile (test 4) 4632 12 (by kernel_check_true)
private theorem p4_4644 : Holds (test 4) 4644 4656 := @tile (test 4) 4644 12 (by kernel_check_true)
private theorem p4_4656 : Holds (test 4) 4656 4668 := @tile (test 4) 4656 12 (by kernel_check_true)
private theorem p4_4668 : Holds (test 4) 4668 4680 := @tile (test 4) 4668 12 (by kernel_check_true)
private theorem p4_4680 : Holds (test 4) 4680 4692 := @tile (test 4) 4680 12 (by kernel_check_true)
private theorem p4_4692 : Holds (test 4) 4692 4704 := @tile (test 4) 4692 12 (by kernel_check_true)
private theorem p4_4704 : Holds (test 4) 4704 4716 := @tile (test 4) 4704 12 (by kernel_check_true)
private theorem p4_4716 : Holds (test 4) 4716 4728 := @tile (test 4) 4716 12 (by kernel_check_true)
private theorem p4_4728 : Holds (test 4) 4728 4740 := @tile (test 4) 4728 12 (by kernel_check_true)
private theorem p4_4740 : Holds (test 4) 4740 4752 := @tile (test 4) 4740 12 (by kernel_check_true)
private theorem p4_4752 : Holds (test 4) 4752 4764 := @tile (test 4) 4752 12 (by kernel_check_true)
private theorem p4_4764 : Holds (test 4) 4764 4776 := @tile (test 4) 4764 12 (by kernel_check_true)
private theorem p4_4776 : Holds (test 4) 4776 4788 := @tile (test 4) 4776 12 (by kernel_check_true)
private theorem p4_4788 : Holds (test 4) 4788 4800 := @tile (test 4) 4788 12 (by kernel_check_true)
private theorem p4_4800 : Holds (test 4) 4800 4812 := @tile (test 4) 4800 12 (by kernel_check_true)
private theorem p4_4812 : Holds (test 4) 4812 4824 := @tile (test 4) 4812 12 (by kernel_check_true)
private theorem p4_4824 : Holds (test 4) 4824 4836 := @tile (test 4) 4824 12 (by kernel_check_true)
private theorem p4_4836 : Holds (test 4) 4836 4848 := @tile (test 4) 4836 12 (by kernel_check_true)
private theorem p4_4848 : Holds (test 4) 4848 4860 := @tile (test 4) 4848 12 (by kernel_check_true)
private theorem p4_4860 : Holds (test 4) 4860 4864 := @tile (test 4) 4860 4 (by kernel_check_true)

theorem segment4_4608 : Holds (test 4) 4608 4864 := (join (join (join (join p4_4608 p4_4620) (join p4_4632 (join p4_4644 p4_4656))) (join (join p4_4668 (join p4_4680 p4_4692)) (join p4_4704 (join p4_4716 p4_4728)))) (join (join (join p4_4740 p4_4752) (join p4_4764 (join p4_4776 p4_4788))) (join (join p4_4800 (join p4_4812 p4_4824)) (join p4_4836 (join p4_4848 p4_4860)))))

end Levine.SmallCutTests
