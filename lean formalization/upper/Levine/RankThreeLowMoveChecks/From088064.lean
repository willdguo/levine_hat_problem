import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile88064 : Holds moveTest 88064 88096 :=
  @tile moveTest 88064 32 (by kernel_check_true)

private theorem tile88096 : Holds moveTest 88096 88128 :=
  @tile moveTest 88096 32 (by kernel_check_true)

private theorem tile88128 : Holds moveTest 88128 88160 :=
  @tile moveTest 88128 32 (by kernel_check_true)

private theorem tile88160 : Holds moveTest 88160 88192 :=
  @tile moveTest 88160 32 (by kernel_check_true)

private theorem tile88192 : Holds moveTest 88192 88224 :=
  @tile moveTest 88192 32 (by kernel_check_true)

private theorem tile88224 : Holds moveTest 88224 88256 :=
  @tile moveTest 88224 32 (by kernel_check_true)

private theorem tile88256 : Holds moveTest 88256 88288 :=
  @tile moveTest 88256 32 (by kernel_check_true)

private theorem tile88288 : Holds moveTest 88288 88320 :=
  @tile moveTest 88288 32 (by kernel_check_true)

private theorem tile88320 : Holds moveTest 88320 88352 :=
  @tile moveTest 88320 32 (by kernel_check_true)

private theorem tile88352 : Holds moveTest 88352 88384 :=
  @tile moveTest 88352 32 (by kernel_check_true)

private theorem tile88384 : Holds moveTest 88384 88416 :=
  @tile moveTest 88384 32 (by kernel_check_true)

private theorem tile88416 : Holds moveTest 88416 88448 :=
  @tile moveTest 88416 32 (by kernel_check_true)

private theorem tile88448 : Holds moveTest 88448 88480 :=
  @tile moveTest 88448 32 (by kernel_check_true)

private theorem tile88480 : Holds moveTest 88480 88512 :=
  @tile moveTest 88480 32 (by kernel_check_true)

private theorem tile88512 : Holds moveTest 88512 88544 :=
  @tile moveTest 88512 32 (by kernel_check_true)

private theorem tile88544 : Holds moveTest 88544 88576 :=
  @tile moveTest 88544 32 (by kernel_check_true)

private theorem tile88576 : Holds moveTest 88576 88608 :=
  @tile moveTest 88576 32 (by kernel_check_true)

private theorem tile88608 : Holds moveTest 88608 88640 :=
  @tile moveTest 88608 32 (by kernel_check_true)

private theorem tile88640 : Holds moveTest 88640 88672 :=
  @tile moveTest 88640 32 (by kernel_check_true)

private theorem tile88672 : Holds moveTest 88672 88704 :=
  @tile moveTest 88672 32 (by kernel_check_true)

private theorem tile88704 : Holds moveTest 88704 88736 :=
  @tile moveTest 88704 32 (by kernel_check_true)

private theorem tile88736 : Holds moveTest 88736 88768 :=
  @tile moveTest 88736 32 (by kernel_check_true)

private theorem tile88768 : Holds moveTest 88768 88800 :=
  @tile moveTest 88768 32 (by kernel_check_true)

private theorem tile88800 : Holds moveTest 88800 88832 :=
  @tile moveTest 88800 32 (by kernel_check_true)

private theorem tile88832 : Holds moveTest 88832 88864 :=
  @tile moveTest 88832 32 (by kernel_check_true)

private theorem tile88864 : Holds moveTest 88864 88896 :=
  @tile moveTest 88864 32 (by kernel_check_true)

private theorem tile88896 : Holds moveTest 88896 88928 :=
  @tile moveTest 88896 32 (by kernel_check_true)

private theorem tile88928 : Holds moveTest 88928 88960 :=
  @tile moveTest 88928 32 (by kernel_check_true)

private theorem tile88960 : Holds moveTest 88960 88992 :=
  @tile moveTest 88960 32 (by kernel_check_true)

private theorem tile88992 : Holds moveTest 88992 89024 :=
  @tile moveTest 88992 32 (by kernel_check_true)

private theorem tile89024 : Holds moveTest 89024 89056 :=
  @tile moveTest 89024 32 (by kernel_check_true)

private theorem tile89056 : Holds moveTest 89056 89088 :=
  @tile moveTest 89056 32 (by kernel_check_true)

private theorem tile89088 : Holds moveTest 89088 89120 :=
  @tile moveTest 89088 32 (by kernel_check_true)

private theorem tile89120 : Holds moveTest 89120 89152 :=
  @tile moveTest 89120 32 (by kernel_check_true)

private theorem tile89152 : Holds moveTest 89152 89184 :=
  @tile moveTest 89152 32 (by kernel_check_true)

private theorem tile89184 : Holds moveTest 89184 89216 :=
  @tile moveTest 89184 32 (by kernel_check_true)

private theorem tile89216 : Holds moveTest 89216 89248 :=
  @tile moveTest 89216 32 (by kernel_check_true)

private theorem tile89248 : Holds moveTest 89248 89280 :=
  @tile moveTest 89248 32 (by kernel_check_true)

private theorem tile89280 : Holds moveTest 89280 89312 :=
  @tile moveTest 89280 32 (by kernel_check_true)

private theorem tile89312 : Holds moveTest 89312 89344 :=
  @tile moveTest 89312 32 (by kernel_check_true)

private theorem tile89344 : Holds moveTest 89344 89376 :=
  @tile moveTest 89344 32 (by kernel_check_true)

private theorem tile89376 : Holds moveTest 89376 89408 :=
  @tile moveTest 89376 32 (by kernel_check_true)

private theorem tile89408 : Holds moveTest 89408 89440 :=
  @tile moveTest 89408 32 (by kernel_check_true)

private theorem tile89440 : Holds moveTest 89440 89472 :=
  @tile moveTest 89440 32 (by kernel_check_true)

private theorem tile89472 : Holds moveTest 89472 89504 :=
  @tile moveTest 89472 32 (by kernel_check_true)

private theorem tile89504 : Holds moveTest 89504 89536 :=
  @tile moveTest 89504 32 (by kernel_check_true)

private theorem tile89536 : Holds moveTest 89536 89568 :=
  @tile moveTest 89536 32 (by kernel_check_true)

private theorem tile89568 : Holds moveTest 89568 89600 :=
  @tile moveTest 89568 32 (by kernel_check_true)

private theorem tile89600 : Holds moveTest 89600 89632 :=
  @tile moveTest 89600 32 (by kernel_check_true)

private theorem tile89632 : Holds moveTest 89632 89664 :=
  @tile moveTest 89632 32 (by kernel_check_true)

private theorem tile89664 : Holds moveTest 89664 89696 :=
  @tile moveTest 89664 32 (by kernel_check_true)

private theorem tile89696 : Holds moveTest 89696 89728 :=
  @tile moveTest 89696 32 (by kernel_check_true)

private theorem tile89728 : Holds moveTest 89728 89760 :=
  @tile moveTest 89728 32 (by kernel_check_true)

private theorem tile89760 : Holds moveTest 89760 89792 :=
  @tile moveTest 89760 32 (by kernel_check_true)

private theorem tile89792 : Holds moveTest 89792 89824 :=
  @tile moveTest 89792 32 (by kernel_check_true)

private theorem tile89824 : Holds moveTest 89824 89856 :=
  @tile moveTest 89824 32 (by kernel_check_true)

private theorem tile89856 : Holds moveTest 89856 89888 :=
  @tile moveTest 89856 32 (by kernel_check_true)

private theorem tile89888 : Holds moveTest 89888 89920 :=
  @tile moveTest 89888 32 (by kernel_check_true)

private theorem tile89920 : Holds moveTest 89920 89952 :=
  @tile moveTest 89920 32 (by kernel_check_true)

private theorem tile89952 : Holds moveTest 89952 89984 :=
  @tile moveTest 89952 32 (by kernel_check_true)

private theorem tile89984 : Holds moveTest 89984 90016 :=
  @tile moveTest 89984 32 (by kernel_check_true)

private theorem tile90016 : Holds moveTest 90016 90048 :=
  @tile moveTest 90016 32 (by kernel_check_true)

private theorem tile90048 : Holds moveTest 90048 90080 :=
  @tile moveTest 90048 32 (by kernel_check_true)

private theorem tile90080 : Holds moveTest 90080 90112 :=
  @tile moveTest 90080 32 (by kernel_check_true)

theorem rows88064 : Holds moveTest 88064 90112 :=
  (join (join (join (join (join (join tile88064 tile88096) (join tile88128 tile88160)) (join (join tile88192 tile88224) (join tile88256 tile88288))) (join (join (join tile88320 tile88352) (join tile88384 tile88416)) (join (join tile88448 tile88480) (join tile88512 tile88544)))) (join (join (join (join tile88576 tile88608) (join tile88640 tile88672)) (join (join tile88704 tile88736) (join tile88768 tile88800))) (join (join (join tile88832 tile88864) (join tile88896 tile88928)) (join (join tile88960 tile88992) (join tile89024 tile89056))))) (join (join (join (join (join tile89088 tile89120) (join tile89152 tile89184)) (join (join tile89216 tile89248) (join tile89280 tile89312))) (join (join (join tile89344 tile89376) (join tile89408 tile89440)) (join (join tile89472 tile89504) (join tile89536 tile89568)))) (join (join (join (join tile89600 tile89632) (join tile89664 tile89696)) (join (join tile89728 tile89760) (join tile89792 tile89824))) (join (join (join tile89856 tile89888) (join tile89920 tile89952)) (join (join tile89984 tile90016) (join tile90048 tile90080))))))

end Levine.RankThreeLowData
