import Levine.RankFourMarked
import Levine.MarkedCutTests

namespace Levine.RankFourMarked
open SpaceCensus SpaceCensus.CensusTable PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4464 : Holds test 4464 4488 := @tile test 4464 24 (by kernel_check_true)
private theorem p4488 : Holds test 4488 4512 := @tile test 4488 24 (by kernel_check_true)
private theorem p4512 : Holds test 4512 4536 := @tile test 4512 24 (by kernel_check_true)
private theorem p4536 : Holds test 4536 4560 := @tile test 4536 24 (by kernel_check_true)
private theorem p4560 : Holds test 4560 4584 := @tile test 4560 24 (by kernel_check_true)
private theorem p4584 : Holds test 4584 4608 := @tile test 4584 24 (by kernel_check_true)
private theorem p4608 : Holds test 4608 4632 := @tile test 4608 24 (by kernel_check_true)
private theorem p4632 : Holds test 4632 4656 := @tile test 4632 24 (by kernel_check_true)
private theorem p4656 : Holds test 4656 4680 := @tile test 4656 24 (by kernel_check_true)
private theorem p4680 : Holds test 4680 4704 := @tile test 4680 24 (by kernel_check_true)
private theorem p4704 : Holds test 4704 4728 := @tile test 4704 24 (by kernel_check_true)
private theorem p4728 : Holds test 4728 4752 := @tile test 4728 24 (by kernel_check_true)
private theorem p4752 : Holds test 4752 4776 := @tile test 4752 24 (by kernel_check_true)
private theorem p4776 : Holds test 4776 4800 := @tile test 4776 24 (by kernel_check_true)
private theorem p4800 : Holds test 4800 4824 := @tile test 4800 24 (by kernel_check_true)
private theorem p4824 : Holds test 4824 4848 := @tile test 4824 24 (by kernel_check_true)
private theorem p4848 : Holds test 4848 4872 := @tile test 4848 24 (by kernel_check_true)
private theorem p4872 : Holds test 4872 4896 := @tile test 4872 24 (by kernel_check_true)
private theorem p4896 : Holds test 4896 4920 := @tile test 4896 24 (by kernel_check_true)
private theorem p4920 : Holds test 4920 4944 := @tile test 4920 24 (by kernel_check_true)
private theorem p4944 : Holds test 4944 4968 := @tile test 4944 24 (by kernel_check_true)
private theorem p4968 : Holds test 4968 4992 := @tile test 4968 24 (by kernel_check_true)
private theorem p4992 : Holds test 4992 5016 := @tile test 4992 24 (by kernel_check_true)
private theorem p5016 : Holds test 5016 5040 := @tile test 5016 24 (by kernel_check_true)
private theorem p5040 : Holds test 5040 5064 := @tile test 5040 24 (by kernel_check_true)
private theorem p5064 : Holds test 5064 5088 := @tile test 5064 24 (by kernel_check_true)
private theorem p5088 : Holds test 5088 5112 := @tile test 5088 24 (by kernel_check_true)
private theorem p5112 : Holds test 5112 5136 := @tile test 5112 24 (by kernel_check_true)
private theorem p5136 : Holds test 5136 5160 := @tile test 5136 24 (by kernel_check_true)
private theorem p5160 : Holds test 5160 5184 := @tile test 5160 24 (by kernel_check_true)
private theorem p5184 : Holds test 5184 5208 := @tile test 5184 24 (by kernel_check_true)

theorem markedFrom4464 : Holds test 4464 5208 :=
  (join (join (join (join p4464 (join p4488 p4512)) (join (join p4536 p4560) (join p4584 p4608))) (join (join (join p4632 p4656) (join p4680 p4704)) (join (join p4728 p4752) (join p4776 p4800)))) (join (join (join (join p4824 p4848) (join p4872 p4896)) (join (join p4920 p4944) (join p4968 p4992))) (join (join (join p5016 p5040) (join p5064 p5088)) (join (join p5112 p5136) (join p5160 p5184)))))

end Levine.RankFourMarked
