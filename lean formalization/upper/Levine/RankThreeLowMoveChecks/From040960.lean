import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile40960 : Holds moveTest 40960 40992 :=
  @tile moveTest 40960 32 (by kernel_check_true)

private theorem tile40992 : Holds moveTest 40992 41024 :=
  @tile moveTest 40992 32 (by kernel_check_true)

private theorem tile41024 : Holds moveTest 41024 41056 :=
  @tile moveTest 41024 32 (by kernel_check_true)

private theorem tile41056 : Holds moveTest 41056 41088 :=
  @tile moveTest 41056 32 (by kernel_check_true)

private theorem tile41088 : Holds moveTest 41088 41120 :=
  @tile moveTest 41088 32 (by kernel_check_true)

private theorem tile41120 : Holds moveTest 41120 41152 :=
  @tile moveTest 41120 32 (by kernel_check_true)

private theorem tile41152 : Holds moveTest 41152 41184 :=
  @tile moveTest 41152 32 (by kernel_check_true)

private theorem tile41184 : Holds moveTest 41184 41216 :=
  @tile moveTest 41184 32 (by kernel_check_true)

private theorem tile41216 : Holds moveTest 41216 41248 :=
  @tile moveTest 41216 32 (by kernel_check_true)

private theorem tile41248 : Holds moveTest 41248 41280 :=
  @tile moveTest 41248 32 (by kernel_check_true)

private theorem tile41280 : Holds moveTest 41280 41312 :=
  @tile moveTest 41280 32 (by kernel_check_true)

private theorem tile41312 : Holds moveTest 41312 41344 :=
  @tile moveTest 41312 32 (by kernel_check_true)

private theorem tile41344 : Holds moveTest 41344 41376 :=
  @tile moveTest 41344 32 (by kernel_check_true)

private theorem tile41376 : Holds moveTest 41376 41408 :=
  @tile moveTest 41376 32 (by kernel_check_true)

private theorem tile41408 : Holds moveTest 41408 41440 :=
  @tile moveTest 41408 32 (by kernel_check_true)

private theorem tile41440 : Holds moveTest 41440 41472 :=
  @tile moveTest 41440 32 (by kernel_check_true)

private theorem tile41472 : Holds moveTest 41472 41504 :=
  @tile moveTest 41472 32 (by kernel_check_true)

private theorem tile41504 : Holds moveTest 41504 41536 :=
  @tile moveTest 41504 32 (by kernel_check_true)

private theorem tile41536 : Holds moveTest 41536 41568 :=
  @tile moveTest 41536 32 (by kernel_check_true)

private theorem tile41568 : Holds moveTest 41568 41600 :=
  @tile moveTest 41568 32 (by kernel_check_true)

private theorem tile41600 : Holds moveTest 41600 41632 :=
  @tile moveTest 41600 32 (by kernel_check_true)

private theorem tile41632 : Holds moveTest 41632 41664 :=
  @tile moveTest 41632 32 (by kernel_check_true)

private theorem tile41664 : Holds moveTest 41664 41696 :=
  @tile moveTest 41664 32 (by kernel_check_true)

private theorem tile41696 : Holds moveTest 41696 41728 :=
  @tile moveTest 41696 32 (by kernel_check_true)

private theorem tile41728 : Holds moveTest 41728 41760 :=
  @tile moveTest 41728 32 (by kernel_check_true)

private theorem tile41760 : Holds moveTest 41760 41792 :=
  @tile moveTest 41760 32 (by kernel_check_true)

private theorem tile41792 : Holds moveTest 41792 41824 :=
  @tile moveTest 41792 32 (by kernel_check_true)

private theorem tile41824 : Holds moveTest 41824 41856 :=
  @tile moveTest 41824 32 (by kernel_check_true)

private theorem tile41856 : Holds moveTest 41856 41888 :=
  @tile moveTest 41856 32 (by kernel_check_true)

private theorem tile41888 : Holds moveTest 41888 41920 :=
  @tile moveTest 41888 32 (by kernel_check_true)

private theorem tile41920 : Holds moveTest 41920 41952 :=
  @tile moveTest 41920 32 (by kernel_check_true)

private theorem tile41952 : Holds moveTest 41952 41984 :=
  @tile moveTest 41952 32 (by kernel_check_true)

private theorem tile41984 : Holds moveTest 41984 42016 :=
  @tile moveTest 41984 32 (by kernel_check_true)

private theorem tile42016 : Holds moveTest 42016 42048 :=
  @tile moveTest 42016 32 (by kernel_check_true)

private theorem tile42048 : Holds moveTest 42048 42080 :=
  @tile moveTest 42048 32 (by kernel_check_true)

private theorem tile42080 : Holds moveTest 42080 42112 :=
  @tile moveTest 42080 32 (by kernel_check_true)

private theorem tile42112 : Holds moveTest 42112 42144 :=
  @tile moveTest 42112 32 (by kernel_check_true)

private theorem tile42144 : Holds moveTest 42144 42176 :=
  @tile moveTest 42144 32 (by kernel_check_true)

private theorem tile42176 : Holds moveTest 42176 42208 :=
  @tile moveTest 42176 32 (by kernel_check_true)

private theorem tile42208 : Holds moveTest 42208 42240 :=
  @tile moveTest 42208 32 (by kernel_check_true)

private theorem tile42240 : Holds moveTest 42240 42272 :=
  @tile moveTest 42240 32 (by kernel_check_true)

private theorem tile42272 : Holds moveTest 42272 42304 :=
  @tile moveTest 42272 32 (by kernel_check_true)

private theorem tile42304 : Holds moveTest 42304 42336 :=
  @tile moveTest 42304 32 (by kernel_check_true)

private theorem tile42336 : Holds moveTest 42336 42368 :=
  @tile moveTest 42336 32 (by kernel_check_true)

private theorem tile42368 : Holds moveTest 42368 42400 :=
  @tile moveTest 42368 32 (by kernel_check_true)

private theorem tile42400 : Holds moveTest 42400 42432 :=
  @tile moveTest 42400 32 (by kernel_check_true)

private theorem tile42432 : Holds moveTest 42432 42464 :=
  @tile moveTest 42432 32 (by kernel_check_true)

private theorem tile42464 : Holds moveTest 42464 42496 :=
  @tile moveTest 42464 32 (by kernel_check_true)

private theorem tile42496 : Holds moveTest 42496 42528 :=
  @tile moveTest 42496 32 (by kernel_check_true)

private theorem tile42528 : Holds moveTest 42528 42560 :=
  @tile moveTest 42528 32 (by kernel_check_true)

private theorem tile42560 : Holds moveTest 42560 42592 :=
  @tile moveTest 42560 32 (by kernel_check_true)

private theorem tile42592 : Holds moveTest 42592 42624 :=
  @tile moveTest 42592 32 (by kernel_check_true)

private theorem tile42624 : Holds moveTest 42624 42656 :=
  @tile moveTest 42624 32 (by kernel_check_true)

private theorem tile42656 : Holds moveTest 42656 42688 :=
  @tile moveTest 42656 32 (by kernel_check_true)

private theorem tile42688 : Holds moveTest 42688 42720 :=
  @tile moveTest 42688 32 (by kernel_check_true)

private theorem tile42720 : Holds moveTest 42720 42752 :=
  @tile moveTest 42720 32 (by kernel_check_true)

private theorem tile42752 : Holds moveTest 42752 42784 :=
  @tile moveTest 42752 32 (by kernel_check_true)

private theorem tile42784 : Holds moveTest 42784 42816 :=
  @tile moveTest 42784 32 (by kernel_check_true)

private theorem tile42816 : Holds moveTest 42816 42848 :=
  @tile moveTest 42816 32 (by kernel_check_true)

private theorem tile42848 : Holds moveTest 42848 42880 :=
  @tile moveTest 42848 32 (by kernel_check_true)

private theorem tile42880 : Holds moveTest 42880 42912 :=
  @tile moveTest 42880 32 (by kernel_check_true)

private theorem tile42912 : Holds moveTest 42912 42944 :=
  @tile moveTest 42912 32 (by kernel_check_true)

private theorem tile42944 : Holds moveTest 42944 42976 :=
  @tile moveTest 42944 32 (by kernel_check_true)

private theorem tile42976 : Holds moveTest 42976 43008 :=
  @tile moveTest 42976 32 (by kernel_check_true)

theorem rows40960 : Holds moveTest 40960 43008 :=
  (join (join (join (join (join (join tile40960 tile40992) (join tile41024 tile41056)) (join (join tile41088 tile41120) (join tile41152 tile41184))) (join (join (join tile41216 tile41248) (join tile41280 tile41312)) (join (join tile41344 tile41376) (join tile41408 tile41440)))) (join (join (join (join tile41472 tile41504) (join tile41536 tile41568)) (join (join tile41600 tile41632) (join tile41664 tile41696))) (join (join (join tile41728 tile41760) (join tile41792 tile41824)) (join (join tile41856 tile41888) (join tile41920 tile41952))))) (join (join (join (join (join tile41984 tile42016) (join tile42048 tile42080)) (join (join tile42112 tile42144) (join tile42176 tile42208))) (join (join (join tile42240 tile42272) (join tile42304 tile42336)) (join (join tile42368 tile42400) (join tile42432 tile42464)))) (join (join (join (join tile42496 tile42528) (join tile42560 tile42592)) (join (join tile42624 tile42656) (join tile42688 tile42720))) (join (join (join tile42752 tile42784) (join tile42816 tile42848)) (join (join tile42880 tile42912) (join tile42944 tile42976))))))

end Levine.RankThreeLowData
