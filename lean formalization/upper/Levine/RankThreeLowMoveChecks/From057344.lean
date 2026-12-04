import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile57344 : Holds moveTest 57344 57376 :=
  @tile moveTest 57344 32 (by kernel_check_true)

private theorem tile57376 : Holds moveTest 57376 57408 :=
  @tile moveTest 57376 32 (by kernel_check_true)

private theorem tile57408 : Holds moveTest 57408 57440 :=
  @tile moveTest 57408 32 (by kernel_check_true)

private theorem tile57440 : Holds moveTest 57440 57472 :=
  @tile moveTest 57440 32 (by kernel_check_true)

private theorem tile57472 : Holds moveTest 57472 57504 :=
  @tile moveTest 57472 32 (by kernel_check_true)

private theorem tile57504 : Holds moveTest 57504 57536 :=
  @tile moveTest 57504 32 (by kernel_check_true)

private theorem tile57536 : Holds moveTest 57536 57568 :=
  @tile moveTest 57536 32 (by kernel_check_true)

private theorem tile57568 : Holds moveTest 57568 57600 :=
  @tile moveTest 57568 32 (by kernel_check_true)

private theorem tile57600 : Holds moveTest 57600 57632 :=
  @tile moveTest 57600 32 (by kernel_check_true)

private theorem tile57632 : Holds moveTest 57632 57664 :=
  @tile moveTest 57632 32 (by kernel_check_true)

private theorem tile57664 : Holds moveTest 57664 57696 :=
  @tile moveTest 57664 32 (by kernel_check_true)

private theorem tile57696 : Holds moveTest 57696 57728 :=
  @tile moveTest 57696 32 (by kernel_check_true)

private theorem tile57728 : Holds moveTest 57728 57760 :=
  @tile moveTest 57728 32 (by kernel_check_true)

private theorem tile57760 : Holds moveTest 57760 57792 :=
  @tile moveTest 57760 32 (by kernel_check_true)

private theorem tile57792 : Holds moveTest 57792 57824 :=
  @tile moveTest 57792 32 (by kernel_check_true)

private theorem tile57824 : Holds moveTest 57824 57856 :=
  @tile moveTest 57824 32 (by kernel_check_true)

private theorem tile57856 : Holds moveTest 57856 57888 :=
  @tile moveTest 57856 32 (by kernel_check_true)

private theorem tile57888 : Holds moveTest 57888 57920 :=
  @tile moveTest 57888 32 (by kernel_check_true)

private theorem tile57920 : Holds moveTest 57920 57952 :=
  @tile moveTest 57920 32 (by kernel_check_true)

private theorem tile57952 : Holds moveTest 57952 57984 :=
  @tile moveTest 57952 32 (by kernel_check_true)

private theorem tile57984 : Holds moveTest 57984 58016 :=
  @tile moveTest 57984 32 (by kernel_check_true)

private theorem tile58016 : Holds moveTest 58016 58048 :=
  @tile moveTest 58016 32 (by kernel_check_true)

private theorem tile58048 : Holds moveTest 58048 58080 :=
  @tile moveTest 58048 32 (by kernel_check_true)

private theorem tile58080 : Holds moveTest 58080 58112 :=
  @tile moveTest 58080 32 (by kernel_check_true)

private theorem tile58112 : Holds moveTest 58112 58144 :=
  @tile moveTest 58112 32 (by kernel_check_true)

private theorem tile58144 : Holds moveTest 58144 58176 :=
  @tile moveTest 58144 32 (by kernel_check_true)

private theorem tile58176 : Holds moveTest 58176 58208 :=
  @tile moveTest 58176 32 (by kernel_check_true)

private theorem tile58208 : Holds moveTest 58208 58240 :=
  @tile moveTest 58208 32 (by kernel_check_true)

private theorem tile58240 : Holds moveTest 58240 58272 :=
  @tile moveTest 58240 32 (by kernel_check_true)

private theorem tile58272 : Holds moveTest 58272 58304 :=
  @tile moveTest 58272 32 (by kernel_check_true)

private theorem tile58304 : Holds moveTest 58304 58336 :=
  @tile moveTest 58304 32 (by kernel_check_true)

private theorem tile58336 : Holds moveTest 58336 58368 :=
  @tile moveTest 58336 32 (by kernel_check_true)

private theorem tile58368 : Holds moveTest 58368 58400 :=
  @tile moveTest 58368 32 (by kernel_check_true)

private theorem tile58400 : Holds moveTest 58400 58432 :=
  @tile moveTest 58400 32 (by kernel_check_true)

private theorem tile58432 : Holds moveTest 58432 58464 :=
  @tile moveTest 58432 32 (by kernel_check_true)

private theorem tile58464 : Holds moveTest 58464 58496 :=
  @tile moveTest 58464 32 (by kernel_check_true)

private theorem tile58496 : Holds moveTest 58496 58528 :=
  @tile moveTest 58496 32 (by kernel_check_true)

private theorem tile58528 : Holds moveTest 58528 58560 :=
  @tile moveTest 58528 32 (by kernel_check_true)

private theorem tile58560 : Holds moveTest 58560 58592 :=
  @tile moveTest 58560 32 (by kernel_check_true)

private theorem tile58592 : Holds moveTest 58592 58624 :=
  @tile moveTest 58592 32 (by kernel_check_true)

private theorem tile58624 : Holds moveTest 58624 58656 :=
  @tile moveTest 58624 32 (by kernel_check_true)

private theorem tile58656 : Holds moveTest 58656 58688 :=
  @tile moveTest 58656 32 (by kernel_check_true)

private theorem tile58688 : Holds moveTest 58688 58720 :=
  @tile moveTest 58688 32 (by kernel_check_true)

private theorem tile58720 : Holds moveTest 58720 58752 :=
  @tile moveTest 58720 32 (by kernel_check_true)

private theorem tile58752 : Holds moveTest 58752 58784 :=
  @tile moveTest 58752 32 (by kernel_check_true)

private theorem tile58784 : Holds moveTest 58784 58816 :=
  @tile moveTest 58784 32 (by kernel_check_true)

private theorem tile58816 : Holds moveTest 58816 58848 :=
  @tile moveTest 58816 32 (by kernel_check_true)

private theorem tile58848 : Holds moveTest 58848 58880 :=
  @tile moveTest 58848 32 (by kernel_check_true)

private theorem tile58880 : Holds moveTest 58880 58912 :=
  @tile moveTest 58880 32 (by kernel_check_true)

private theorem tile58912 : Holds moveTest 58912 58944 :=
  @tile moveTest 58912 32 (by kernel_check_true)

private theorem tile58944 : Holds moveTest 58944 58976 :=
  @tile moveTest 58944 32 (by kernel_check_true)

private theorem tile58976 : Holds moveTest 58976 59008 :=
  @tile moveTest 58976 32 (by kernel_check_true)

private theorem tile59008 : Holds moveTest 59008 59040 :=
  @tile moveTest 59008 32 (by kernel_check_true)

private theorem tile59040 : Holds moveTest 59040 59072 :=
  @tile moveTest 59040 32 (by kernel_check_true)

private theorem tile59072 : Holds moveTest 59072 59104 :=
  @tile moveTest 59072 32 (by kernel_check_true)

private theorem tile59104 : Holds moveTest 59104 59136 :=
  @tile moveTest 59104 32 (by kernel_check_true)

private theorem tile59136 : Holds moveTest 59136 59168 :=
  @tile moveTest 59136 32 (by kernel_check_true)

private theorem tile59168 : Holds moveTest 59168 59200 :=
  @tile moveTest 59168 32 (by kernel_check_true)

private theorem tile59200 : Holds moveTest 59200 59232 :=
  @tile moveTest 59200 32 (by kernel_check_true)

private theorem tile59232 : Holds moveTest 59232 59264 :=
  @tile moveTest 59232 32 (by kernel_check_true)

private theorem tile59264 : Holds moveTest 59264 59296 :=
  @tile moveTest 59264 32 (by kernel_check_true)

private theorem tile59296 : Holds moveTest 59296 59328 :=
  @tile moveTest 59296 32 (by kernel_check_true)

private theorem tile59328 : Holds moveTest 59328 59360 :=
  @tile moveTest 59328 32 (by kernel_check_true)

private theorem tile59360 : Holds moveTest 59360 59392 :=
  @tile moveTest 59360 32 (by kernel_check_true)

theorem rows57344 : Holds moveTest 57344 59392 :=
  (join (join (join (join (join (join tile57344 tile57376) (join tile57408 tile57440)) (join (join tile57472 tile57504) (join tile57536 tile57568))) (join (join (join tile57600 tile57632) (join tile57664 tile57696)) (join (join tile57728 tile57760) (join tile57792 tile57824)))) (join (join (join (join tile57856 tile57888) (join tile57920 tile57952)) (join (join tile57984 tile58016) (join tile58048 tile58080))) (join (join (join tile58112 tile58144) (join tile58176 tile58208)) (join (join tile58240 tile58272) (join tile58304 tile58336))))) (join (join (join (join (join tile58368 tile58400) (join tile58432 tile58464)) (join (join tile58496 tile58528) (join tile58560 tile58592))) (join (join (join tile58624 tile58656) (join tile58688 tile58720)) (join (join tile58752 tile58784) (join tile58816 tile58848)))) (join (join (join (join tile58880 tile58912) (join tile58944 tile58976)) (join (join tile59008 tile59040) (join tile59072 tile59104))) (join (join (join tile59136 tile59168) (join tile59200 tile59232)) (join (join tile59264 tile59296) (join tile59328 tile59360))))))

end Levine.RankThreeLowData
