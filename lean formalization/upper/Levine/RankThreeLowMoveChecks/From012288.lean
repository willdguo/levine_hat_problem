import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile12288 : Holds moveTest 12288 12320 :=
  @tile moveTest 12288 32 (by kernel_check_true)

private theorem tile12320 : Holds moveTest 12320 12352 :=
  @tile moveTest 12320 32 (by kernel_check_true)

private theorem tile12352 : Holds moveTest 12352 12384 :=
  @tile moveTest 12352 32 (by kernel_check_true)

private theorem tile12384 : Holds moveTest 12384 12416 :=
  @tile moveTest 12384 32 (by kernel_check_true)

private theorem tile12416 : Holds moveTest 12416 12448 :=
  @tile moveTest 12416 32 (by kernel_check_true)

private theorem tile12448 : Holds moveTest 12448 12480 :=
  @tile moveTest 12448 32 (by kernel_check_true)

private theorem tile12480 : Holds moveTest 12480 12512 :=
  @tile moveTest 12480 32 (by kernel_check_true)

private theorem tile12512 : Holds moveTest 12512 12544 :=
  @tile moveTest 12512 32 (by kernel_check_true)

private theorem tile12544 : Holds moveTest 12544 12576 :=
  @tile moveTest 12544 32 (by kernel_check_true)

private theorem tile12576 : Holds moveTest 12576 12608 :=
  @tile moveTest 12576 32 (by kernel_check_true)

private theorem tile12608 : Holds moveTest 12608 12640 :=
  @tile moveTest 12608 32 (by kernel_check_true)

private theorem tile12640 : Holds moveTest 12640 12672 :=
  @tile moveTest 12640 32 (by kernel_check_true)

private theorem tile12672 : Holds moveTest 12672 12704 :=
  @tile moveTest 12672 32 (by kernel_check_true)

private theorem tile12704 : Holds moveTest 12704 12736 :=
  @tile moveTest 12704 32 (by kernel_check_true)

private theorem tile12736 : Holds moveTest 12736 12768 :=
  @tile moveTest 12736 32 (by kernel_check_true)

private theorem tile12768 : Holds moveTest 12768 12800 :=
  @tile moveTest 12768 32 (by kernel_check_true)

private theorem tile12800 : Holds moveTest 12800 12832 :=
  @tile moveTest 12800 32 (by kernel_check_true)

private theorem tile12832 : Holds moveTest 12832 12864 :=
  @tile moveTest 12832 32 (by kernel_check_true)

private theorem tile12864 : Holds moveTest 12864 12896 :=
  @tile moveTest 12864 32 (by kernel_check_true)

private theorem tile12896 : Holds moveTest 12896 12928 :=
  @tile moveTest 12896 32 (by kernel_check_true)

private theorem tile12928 : Holds moveTest 12928 12960 :=
  @tile moveTest 12928 32 (by kernel_check_true)

private theorem tile12960 : Holds moveTest 12960 12992 :=
  @tile moveTest 12960 32 (by kernel_check_true)

private theorem tile12992 : Holds moveTest 12992 13024 :=
  @tile moveTest 12992 32 (by kernel_check_true)

private theorem tile13024 : Holds moveTest 13024 13056 :=
  @tile moveTest 13024 32 (by kernel_check_true)

private theorem tile13056 : Holds moveTest 13056 13088 :=
  @tile moveTest 13056 32 (by kernel_check_true)

private theorem tile13088 : Holds moveTest 13088 13120 :=
  @tile moveTest 13088 32 (by kernel_check_true)

private theorem tile13120 : Holds moveTest 13120 13152 :=
  @tile moveTest 13120 32 (by kernel_check_true)

private theorem tile13152 : Holds moveTest 13152 13184 :=
  @tile moveTest 13152 32 (by kernel_check_true)

private theorem tile13184 : Holds moveTest 13184 13216 :=
  @tile moveTest 13184 32 (by kernel_check_true)

private theorem tile13216 : Holds moveTest 13216 13248 :=
  @tile moveTest 13216 32 (by kernel_check_true)

private theorem tile13248 : Holds moveTest 13248 13280 :=
  @tile moveTest 13248 32 (by kernel_check_true)

private theorem tile13280 : Holds moveTest 13280 13312 :=
  @tile moveTest 13280 32 (by kernel_check_true)

private theorem tile13312 : Holds moveTest 13312 13344 :=
  @tile moveTest 13312 32 (by kernel_check_true)

private theorem tile13344 : Holds moveTest 13344 13376 :=
  @tile moveTest 13344 32 (by kernel_check_true)

private theorem tile13376 : Holds moveTest 13376 13408 :=
  @tile moveTest 13376 32 (by kernel_check_true)

private theorem tile13408 : Holds moveTest 13408 13440 :=
  @tile moveTest 13408 32 (by kernel_check_true)

private theorem tile13440 : Holds moveTest 13440 13472 :=
  @tile moveTest 13440 32 (by kernel_check_true)

private theorem tile13472 : Holds moveTest 13472 13504 :=
  @tile moveTest 13472 32 (by kernel_check_true)

private theorem tile13504 : Holds moveTest 13504 13536 :=
  @tile moveTest 13504 32 (by kernel_check_true)

private theorem tile13536 : Holds moveTest 13536 13568 :=
  @tile moveTest 13536 32 (by kernel_check_true)

private theorem tile13568 : Holds moveTest 13568 13600 :=
  @tile moveTest 13568 32 (by kernel_check_true)

private theorem tile13600 : Holds moveTest 13600 13632 :=
  @tile moveTest 13600 32 (by kernel_check_true)

private theorem tile13632 : Holds moveTest 13632 13664 :=
  @tile moveTest 13632 32 (by kernel_check_true)

private theorem tile13664 : Holds moveTest 13664 13696 :=
  @tile moveTest 13664 32 (by kernel_check_true)

private theorem tile13696 : Holds moveTest 13696 13728 :=
  @tile moveTest 13696 32 (by kernel_check_true)

private theorem tile13728 : Holds moveTest 13728 13760 :=
  @tile moveTest 13728 32 (by kernel_check_true)

private theorem tile13760 : Holds moveTest 13760 13792 :=
  @tile moveTest 13760 32 (by kernel_check_true)

private theorem tile13792 : Holds moveTest 13792 13824 :=
  @tile moveTest 13792 32 (by kernel_check_true)

private theorem tile13824 : Holds moveTest 13824 13856 :=
  @tile moveTest 13824 32 (by kernel_check_true)

private theorem tile13856 : Holds moveTest 13856 13888 :=
  @tile moveTest 13856 32 (by kernel_check_true)

private theorem tile13888 : Holds moveTest 13888 13920 :=
  @tile moveTest 13888 32 (by kernel_check_true)

private theorem tile13920 : Holds moveTest 13920 13952 :=
  @tile moveTest 13920 32 (by kernel_check_true)

private theorem tile13952 : Holds moveTest 13952 13984 :=
  @tile moveTest 13952 32 (by kernel_check_true)

private theorem tile13984 : Holds moveTest 13984 14016 :=
  @tile moveTest 13984 32 (by kernel_check_true)

private theorem tile14016 : Holds moveTest 14016 14048 :=
  @tile moveTest 14016 32 (by kernel_check_true)

private theorem tile14048 : Holds moveTest 14048 14080 :=
  @tile moveTest 14048 32 (by kernel_check_true)

private theorem tile14080 : Holds moveTest 14080 14112 :=
  @tile moveTest 14080 32 (by kernel_check_true)

private theorem tile14112 : Holds moveTest 14112 14144 :=
  @tile moveTest 14112 32 (by kernel_check_true)

private theorem tile14144 : Holds moveTest 14144 14176 :=
  @tile moveTest 14144 32 (by kernel_check_true)

private theorem tile14176 : Holds moveTest 14176 14208 :=
  @tile moveTest 14176 32 (by kernel_check_true)

private theorem tile14208 : Holds moveTest 14208 14240 :=
  @tile moveTest 14208 32 (by kernel_check_true)

private theorem tile14240 : Holds moveTest 14240 14272 :=
  @tile moveTest 14240 32 (by kernel_check_true)

private theorem tile14272 : Holds moveTest 14272 14304 :=
  @tile moveTest 14272 32 (by kernel_check_true)

private theorem tile14304 : Holds moveTest 14304 14336 :=
  @tile moveTest 14304 32 (by kernel_check_true)

theorem rows12288 : Holds moveTest 12288 14336 :=
  (join (join (join (join (join (join tile12288 tile12320) (join tile12352 tile12384)) (join (join tile12416 tile12448) (join tile12480 tile12512))) (join (join (join tile12544 tile12576) (join tile12608 tile12640)) (join (join tile12672 tile12704) (join tile12736 tile12768)))) (join (join (join (join tile12800 tile12832) (join tile12864 tile12896)) (join (join tile12928 tile12960) (join tile12992 tile13024))) (join (join (join tile13056 tile13088) (join tile13120 tile13152)) (join (join tile13184 tile13216) (join tile13248 tile13280))))) (join (join (join (join (join tile13312 tile13344) (join tile13376 tile13408)) (join (join tile13440 tile13472) (join tile13504 tile13536))) (join (join (join tile13568 tile13600) (join tile13632 tile13664)) (join (join tile13696 tile13728) (join tile13760 tile13792)))) (join (join (join (join tile13824 tile13856) (join tile13888 tile13920)) (join (join tile13952 tile13984) (join tile14016 tile14048))) (join (join (join tile14080 tile14112) (join tile14144 tile14176)) (join (join tile14208 tile14240) (join tile14272 tile14304))))))

end Levine.RankThreeLowData
