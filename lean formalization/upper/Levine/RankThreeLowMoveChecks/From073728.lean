import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile73728 : Holds moveTest 73728 73760 :=
  @tile moveTest 73728 32 (by kernel_check_true)

private theorem tile73760 : Holds moveTest 73760 73792 :=
  @tile moveTest 73760 32 (by kernel_check_true)

private theorem tile73792 : Holds moveTest 73792 73824 :=
  @tile moveTest 73792 32 (by kernel_check_true)

private theorem tile73824 : Holds moveTest 73824 73856 :=
  @tile moveTest 73824 32 (by kernel_check_true)

private theorem tile73856 : Holds moveTest 73856 73888 :=
  @tile moveTest 73856 32 (by kernel_check_true)

private theorem tile73888 : Holds moveTest 73888 73920 :=
  @tile moveTest 73888 32 (by kernel_check_true)

private theorem tile73920 : Holds moveTest 73920 73952 :=
  @tile moveTest 73920 32 (by kernel_check_true)

private theorem tile73952 : Holds moveTest 73952 73984 :=
  @tile moveTest 73952 32 (by kernel_check_true)

private theorem tile73984 : Holds moveTest 73984 74016 :=
  @tile moveTest 73984 32 (by kernel_check_true)

private theorem tile74016 : Holds moveTest 74016 74048 :=
  @tile moveTest 74016 32 (by kernel_check_true)

private theorem tile74048 : Holds moveTest 74048 74080 :=
  @tile moveTest 74048 32 (by kernel_check_true)

private theorem tile74080 : Holds moveTest 74080 74112 :=
  @tile moveTest 74080 32 (by kernel_check_true)

private theorem tile74112 : Holds moveTest 74112 74144 :=
  @tile moveTest 74112 32 (by kernel_check_true)

private theorem tile74144 : Holds moveTest 74144 74176 :=
  @tile moveTest 74144 32 (by kernel_check_true)

private theorem tile74176 : Holds moveTest 74176 74208 :=
  @tile moveTest 74176 32 (by kernel_check_true)

private theorem tile74208 : Holds moveTest 74208 74240 :=
  @tile moveTest 74208 32 (by kernel_check_true)

private theorem tile74240 : Holds moveTest 74240 74272 :=
  @tile moveTest 74240 32 (by kernel_check_true)

private theorem tile74272 : Holds moveTest 74272 74304 :=
  @tile moveTest 74272 32 (by kernel_check_true)

private theorem tile74304 : Holds moveTest 74304 74336 :=
  @tile moveTest 74304 32 (by kernel_check_true)

private theorem tile74336 : Holds moveTest 74336 74368 :=
  @tile moveTest 74336 32 (by kernel_check_true)

private theorem tile74368 : Holds moveTest 74368 74400 :=
  @tile moveTest 74368 32 (by kernel_check_true)

private theorem tile74400 : Holds moveTest 74400 74432 :=
  @tile moveTest 74400 32 (by kernel_check_true)

private theorem tile74432 : Holds moveTest 74432 74464 :=
  @tile moveTest 74432 32 (by kernel_check_true)

private theorem tile74464 : Holds moveTest 74464 74496 :=
  @tile moveTest 74464 32 (by kernel_check_true)

private theorem tile74496 : Holds moveTest 74496 74528 :=
  @tile moveTest 74496 32 (by kernel_check_true)

private theorem tile74528 : Holds moveTest 74528 74560 :=
  @tile moveTest 74528 32 (by kernel_check_true)

private theorem tile74560 : Holds moveTest 74560 74592 :=
  @tile moveTest 74560 32 (by kernel_check_true)

private theorem tile74592 : Holds moveTest 74592 74624 :=
  @tile moveTest 74592 32 (by kernel_check_true)

private theorem tile74624 : Holds moveTest 74624 74656 :=
  @tile moveTest 74624 32 (by kernel_check_true)

private theorem tile74656 : Holds moveTest 74656 74688 :=
  @tile moveTest 74656 32 (by kernel_check_true)

private theorem tile74688 : Holds moveTest 74688 74720 :=
  @tile moveTest 74688 32 (by kernel_check_true)

private theorem tile74720 : Holds moveTest 74720 74752 :=
  @tile moveTest 74720 32 (by kernel_check_true)

private theorem tile74752 : Holds moveTest 74752 74784 :=
  @tile moveTest 74752 32 (by kernel_check_true)

private theorem tile74784 : Holds moveTest 74784 74816 :=
  @tile moveTest 74784 32 (by kernel_check_true)

private theorem tile74816 : Holds moveTest 74816 74848 :=
  @tile moveTest 74816 32 (by kernel_check_true)

private theorem tile74848 : Holds moveTest 74848 74880 :=
  @tile moveTest 74848 32 (by kernel_check_true)

private theorem tile74880 : Holds moveTest 74880 74912 :=
  @tile moveTest 74880 32 (by kernel_check_true)

private theorem tile74912 : Holds moveTest 74912 74944 :=
  @tile moveTest 74912 32 (by kernel_check_true)

private theorem tile74944 : Holds moveTest 74944 74976 :=
  @tile moveTest 74944 32 (by kernel_check_true)

private theorem tile74976 : Holds moveTest 74976 75008 :=
  @tile moveTest 74976 32 (by kernel_check_true)

private theorem tile75008 : Holds moveTest 75008 75040 :=
  @tile moveTest 75008 32 (by kernel_check_true)

private theorem tile75040 : Holds moveTest 75040 75072 :=
  @tile moveTest 75040 32 (by kernel_check_true)

private theorem tile75072 : Holds moveTest 75072 75104 :=
  @tile moveTest 75072 32 (by kernel_check_true)

private theorem tile75104 : Holds moveTest 75104 75136 :=
  @tile moveTest 75104 32 (by kernel_check_true)

private theorem tile75136 : Holds moveTest 75136 75168 :=
  @tile moveTest 75136 32 (by kernel_check_true)

private theorem tile75168 : Holds moveTest 75168 75200 :=
  @tile moveTest 75168 32 (by kernel_check_true)

private theorem tile75200 : Holds moveTest 75200 75232 :=
  @tile moveTest 75200 32 (by kernel_check_true)

private theorem tile75232 : Holds moveTest 75232 75264 :=
  @tile moveTest 75232 32 (by kernel_check_true)

private theorem tile75264 : Holds moveTest 75264 75296 :=
  @tile moveTest 75264 32 (by kernel_check_true)

private theorem tile75296 : Holds moveTest 75296 75328 :=
  @tile moveTest 75296 32 (by kernel_check_true)

private theorem tile75328 : Holds moveTest 75328 75360 :=
  @tile moveTest 75328 32 (by kernel_check_true)

private theorem tile75360 : Holds moveTest 75360 75392 :=
  @tile moveTest 75360 32 (by kernel_check_true)

private theorem tile75392 : Holds moveTest 75392 75424 :=
  @tile moveTest 75392 32 (by kernel_check_true)

private theorem tile75424 : Holds moveTest 75424 75456 :=
  @tile moveTest 75424 32 (by kernel_check_true)

private theorem tile75456 : Holds moveTest 75456 75488 :=
  @tile moveTest 75456 32 (by kernel_check_true)

private theorem tile75488 : Holds moveTest 75488 75520 :=
  @tile moveTest 75488 32 (by kernel_check_true)

private theorem tile75520 : Holds moveTest 75520 75552 :=
  @tile moveTest 75520 32 (by kernel_check_true)

private theorem tile75552 : Holds moveTest 75552 75584 :=
  @tile moveTest 75552 32 (by kernel_check_true)

private theorem tile75584 : Holds moveTest 75584 75616 :=
  @tile moveTest 75584 32 (by kernel_check_true)

private theorem tile75616 : Holds moveTest 75616 75648 :=
  @tile moveTest 75616 32 (by kernel_check_true)

private theorem tile75648 : Holds moveTest 75648 75680 :=
  @tile moveTest 75648 32 (by kernel_check_true)

private theorem tile75680 : Holds moveTest 75680 75712 :=
  @tile moveTest 75680 32 (by kernel_check_true)

private theorem tile75712 : Holds moveTest 75712 75744 :=
  @tile moveTest 75712 32 (by kernel_check_true)

private theorem tile75744 : Holds moveTest 75744 75776 :=
  @tile moveTest 75744 32 (by kernel_check_true)

theorem rows73728 : Holds moveTest 73728 75776 :=
  (join (join (join (join (join (join tile73728 tile73760) (join tile73792 tile73824)) (join (join tile73856 tile73888) (join tile73920 tile73952))) (join (join (join tile73984 tile74016) (join tile74048 tile74080)) (join (join tile74112 tile74144) (join tile74176 tile74208)))) (join (join (join (join tile74240 tile74272) (join tile74304 tile74336)) (join (join tile74368 tile74400) (join tile74432 tile74464))) (join (join (join tile74496 tile74528) (join tile74560 tile74592)) (join (join tile74624 tile74656) (join tile74688 tile74720))))) (join (join (join (join (join tile74752 tile74784) (join tile74816 tile74848)) (join (join tile74880 tile74912) (join tile74944 tile74976))) (join (join (join tile75008 tile75040) (join tile75072 tile75104)) (join (join tile75136 tile75168) (join tile75200 tile75232)))) (join (join (join (join tile75264 tile75296) (join tile75328 tile75360)) (join (join tile75392 tile75424) (join tile75456 tile75488))) (join (join (join tile75520 tile75552) (join tile75584 tile75616)) (join (join tile75648 tile75680) (join tile75712 tile75744))))))

end Levine.RankThreeLowData
