import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile36864 : Holds moveTest 36864 36896 :=
  @tile moveTest 36864 32 (by kernel_check_true)

private theorem tile36896 : Holds moveTest 36896 36928 :=
  @tile moveTest 36896 32 (by kernel_check_true)

private theorem tile36928 : Holds moveTest 36928 36960 :=
  @tile moveTest 36928 32 (by kernel_check_true)

private theorem tile36960 : Holds moveTest 36960 36992 :=
  @tile moveTest 36960 32 (by kernel_check_true)

private theorem tile36992 : Holds moveTest 36992 37024 :=
  @tile moveTest 36992 32 (by kernel_check_true)

private theorem tile37024 : Holds moveTest 37024 37056 :=
  @tile moveTest 37024 32 (by kernel_check_true)

private theorem tile37056 : Holds moveTest 37056 37088 :=
  @tile moveTest 37056 32 (by kernel_check_true)

private theorem tile37088 : Holds moveTest 37088 37120 :=
  @tile moveTest 37088 32 (by kernel_check_true)

private theorem tile37120 : Holds moveTest 37120 37152 :=
  @tile moveTest 37120 32 (by kernel_check_true)

private theorem tile37152 : Holds moveTest 37152 37184 :=
  @tile moveTest 37152 32 (by kernel_check_true)

private theorem tile37184 : Holds moveTest 37184 37216 :=
  @tile moveTest 37184 32 (by kernel_check_true)

private theorem tile37216 : Holds moveTest 37216 37248 :=
  @tile moveTest 37216 32 (by kernel_check_true)

private theorem tile37248 : Holds moveTest 37248 37280 :=
  @tile moveTest 37248 32 (by kernel_check_true)

private theorem tile37280 : Holds moveTest 37280 37312 :=
  @tile moveTest 37280 32 (by kernel_check_true)

private theorem tile37312 : Holds moveTest 37312 37344 :=
  @tile moveTest 37312 32 (by kernel_check_true)

private theorem tile37344 : Holds moveTest 37344 37376 :=
  @tile moveTest 37344 32 (by kernel_check_true)

private theorem tile37376 : Holds moveTest 37376 37408 :=
  @tile moveTest 37376 32 (by kernel_check_true)

private theorem tile37408 : Holds moveTest 37408 37440 :=
  @tile moveTest 37408 32 (by kernel_check_true)

private theorem tile37440 : Holds moveTest 37440 37472 :=
  @tile moveTest 37440 32 (by kernel_check_true)

private theorem tile37472 : Holds moveTest 37472 37504 :=
  @tile moveTest 37472 32 (by kernel_check_true)

private theorem tile37504 : Holds moveTest 37504 37536 :=
  @tile moveTest 37504 32 (by kernel_check_true)

private theorem tile37536 : Holds moveTest 37536 37568 :=
  @tile moveTest 37536 32 (by kernel_check_true)

private theorem tile37568 : Holds moveTest 37568 37600 :=
  @tile moveTest 37568 32 (by kernel_check_true)

private theorem tile37600 : Holds moveTest 37600 37632 :=
  @tile moveTest 37600 32 (by kernel_check_true)

private theorem tile37632 : Holds moveTest 37632 37664 :=
  @tile moveTest 37632 32 (by kernel_check_true)

private theorem tile37664 : Holds moveTest 37664 37696 :=
  @tile moveTest 37664 32 (by kernel_check_true)

private theorem tile37696 : Holds moveTest 37696 37728 :=
  @tile moveTest 37696 32 (by kernel_check_true)

private theorem tile37728 : Holds moveTest 37728 37760 :=
  @tile moveTest 37728 32 (by kernel_check_true)

private theorem tile37760 : Holds moveTest 37760 37792 :=
  @tile moveTest 37760 32 (by kernel_check_true)

private theorem tile37792 : Holds moveTest 37792 37824 :=
  @tile moveTest 37792 32 (by kernel_check_true)

private theorem tile37824 : Holds moveTest 37824 37856 :=
  @tile moveTest 37824 32 (by kernel_check_true)

private theorem tile37856 : Holds moveTest 37856 37888 :=
  @tile moveTest 37856 32 (by kernel_check_true)

private theorem tile37888 : Holds moveTest 37888 37920 :=
  @tile moveTest 37888 32 (by kernel_check_true)

private theorem tile37920 : Holds moveTest 37920 37952 :=
  @tile moveTest 37920 32 (by kernel_check_true)

private theorem tile37952 : Holds moveTest 37952 37984 :=
  @tile moveTest 37952 32 (by kernel_check_true)

private theorem tile37984 : Holds moveTest 37984 38016 :=
  @tile moveTest 37984 32 (by kernel_check_true)

private theorem tile38016 : Holds moveTest 38016 38048 :=
  @tile moveTest 38016 32 (by kernel_check_true)

private theorem tile38048 : Holds moveTest 38048 38080 :=
  @tile moveTest 38048 32 (by kernel_check_true)

private theorem tile38080 : Holds moveTest 38080 38112 :=
  @tile moveTest 38080 32 (by kernel_check_true)

private theorem tile38112 : Holds moveTest 38112 38144 :=
  @tile moveTest 38112 32 (by kernel_check_true)

private theorem tile38144 : Holds moveTest 38144 38176 :=
  @tile moveTest 38144 32 (by kernel_check_true)

private theorem tile38176 : Holds moveTest 38176 38208 :=
  @tile moveTest 38176 32 (by kernel_check_true)

private theorem tile38208 : Holds moveTest 38208 38240 :=
  @tile moveTest 38208 32 (by kernel_check_true)

private theorem tile38240 : Holds moveTest 38240 38272 :=
  @tile moveTest 38240 32 (by kernel_check_true)

private theorem tile38272 : Holds moveTest 38272 38304 :=
  @tile moveTest 38272 32 (by kernel_check_true)

private theorem tile38304 : Holds moveTest 38304 38336 :=
  @tile moveTest 38304 32 (by kernel_check_true)

private theorem tile38336 : Holds moveTest 38336 38368 :=
  @tile moveTest 38336 32 (by kernel_check_true)

private theorem tile38368 : Holds moveTest 38368 38400 :=
  @tile moveTest 38368 32 (by kernel_check_true)

private theorem tile38400 : Holds moveTest 38400 38432 :=
  @tile moveTest 38400 32 (by kernel_check_true)

private theorem tile38432 : Holds moveTest 38432 38464 :=
  @tile moveTest 38432 32 (by kernel_check_true)

private theorem tile38464 : Holds moveTest 38464 38496 :=
  @tile moveTest 38464 32 (by kernel_check_true)

private theorem tile38496 : Holds moveTest 38496 38528 :=
  @tile moveTest 38496 32 (by kernel_check_true)

private theorem tile38528 : Holds moveTest 38528 38560 :=
  @tile moveTest 38528 32 (by kernel_check_true)

private theorem tile38560 : Holds moveTest 38560 38592 :=
  @tile moveTest 38560 32 (by kernel_check_true)

private theorem tile38592 : Holds moveTest 38592 38624 :=
  @tile moveTest 38592 32 (by kernel_check_true)

private theorem tile38624 : Holds moveTest 38624 38656 :=
  @tile moveTest 38624 32 (by kernel_check_true)

private theorem tile38656 : Holds moveTest 38656 38688 :=
  @tile moveTest 38656 32 (by kernel_check_true)

private theorem tile38688 : Holds moveTest 38688 38720 :=
  @tile moveTest 38688 32 (by kernel_check_true)

private theorem tile38720 : Holds moveTest 38720 38752 :=
  @tile moveTest 38720 32 (by kernel_check_true)

private theorem tile38752 : Holds moveTest 38752 38784 :=
  @tile moveTest 38752 32 (by kernel_check_true)

private theorem tile38784 : Holds moveTest 38784 38816 :=
  @tile moveTest 38784 32 (by kernel_check_true)

private theorem tile38816 : Holds moveTest 38816 38848 :=
  @tile moveTest 38816 32 (by kernel_check_true)

private theorem tile38848 : Holds moveTest 38848 38880 :=
  @tile moveTest 38848 32 (by kernel_check_true)

private theorem tile38880 : Holds moveTest 38880 38912 :=
  @tile moveTest 38880 32 (by kernel_check_true)

theorem rows36864 : Holds moveTest 36864 38912 :=
  (join (join (join (join (join (join tile36864 tile36896) (join tile36928 tile36960)) (join (join tile36992 tile37024) (join tile37056 tile37088))) (join (join (join tile37120 tile37152) (join tile37184 tile37216)) (join (join tile37248 tile37280) (join tile37312 tile37344)))) (join (join (join (join tile37376 tile37408) (join tile37440 tile37472)) (join (join tile37504 tile37536) (join tile37568 tile37600))) (join (join (join tile37632 tile37664) (join tile37696 tile37728)) (join (join tile37760 tile37792) (join tile37824 tile37856))))) (join (join (join (join (join tile37888 tile37920) (join tile37952 tile37984)) (join (join tile38016 tile38048) (join tile38080 tile38112))) (join (join (join tile38144 tile38176) (join tile38208 tile38240)) (join (join tile38272 tile38304) (join tile38336 tile38368)))) (join (join (join (join tile38400 tile38432) (join tile38464 tile38496)) (join (join tile38528 tile38560) (join tile38592 tile38624))) (join (join (join tile38656 tile38688) (join tile38720 tile38752)) (join (join tile38784 tile38816) (join tile38848 tile38880))))))

end Levine.RankThreeLowData
