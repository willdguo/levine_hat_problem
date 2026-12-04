import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile96256 : Holds moveTest 96256 96288 :=
  @tile moveTest 96256 32 (by kernel_check_true)

private theorem tile96288 : Holds moveTest 96288 96320 :=
  @tile moveTest 96288 32 (by kernel_check_true)

private theorem tile96320 : Holds moveTest 96320 96352 :=
  @tile moveTest 96320 32 (by kernel_check_true)

private theorem tile96352 : Holds moveTest 96352 96384 :=
  @tile moveTest 96352 32 (by kernel_check_true)

private theorem tile96384 : Holds moveTest 96384 96416 :=
  @tile moveTest 96384 32 (by kernel_check_true)

private theorem tile96416 : Holds moveTest 96416 96448 :=
  @tile moveTest 96416 32 (by kernel_check_true)

private theorem tile96448 : Holds moveTest 96448 96480 :=
  @tile moveTest 96448 32 (by kernel_check_true)

private theorem tile96480 : Holds moveTest 96480 96512 :=
  @tile moveTest 96480 32 (by kernel_check_true)

private theorem tile96512 : Holds moveTest 96512 96544 :=
  @tile moveTest 96512 32 (by kernel_check_true)

private theorem tile96544 : Holds moveTest 96544 96576 :=
  @tile moveTest 96544 32 (by kernel_check_true)

private theorem tile96576 : Holds moveTest 96576 96608 :=
  @tile moveTest 96576 32 (by kernel_check_true)

private theorem tile96608 : Holds moveTest 96608 96640 :=
  @tile moveTest 96608 32 (by kernel_check_true)

private theorem tile96640 : Holds moveTest 96640 96672 :=
  @tile moveTest 96640 32 (by kernel_check_true)

private theorem tile96672 : Holds moveTest 96672 96704 :=
  @tile moveTest 96672 32 (by kernel_check_true)

private theorem tile96704 : Holds moveTest 96704 96736 :=
  @tile moveTest 96704 32 (by kernel_check_true)

private theorem tile96736 : Holds moveTest 96736 96768 :=
  @tile moveTest 96736 32 (by kernel_check_true)

private theorem tile96768 : Holds moveTest 96768 96800 :=
  @tile moveTest 96768 32 (by kernel_check_true)

private theorem tile96800 : Holds moveTest 96800 96832 :=
  @tile moveTest 96800 32 (by kernel_check_true)

private theorem tile96832 : Holds moveTest 96832 96864 :=
  @tile moveTest 96832 32 (by kernel_check_true)

private theorem tile96864 : Holds moveTest 96864 96896 :=
  @tile moveTest 96864 32 (by kernel_check_true)

private theorem tile96896 : Holds moveTest 96896 96928 :=
  @tile moveTest 96896 32 (by kernel_check_true)

private theorem tile96928 : Holds moveTest 96928 96960 :=
  @tile moveTest 96928 32 (by kernel_check_true)

private theorem tile96960 : Holds moveTest 96960 96992 :=
  @tile moveTest 96960 32 (by kernel_check_true)

private theorem tile96992 : Holds moveTest 96992 97024 :=
  @tile moveTest 96992 32 (by kernel_check_true)

private theorem tile97024 : Holds moveTest 97024 97056 :=
  @tile moveTest 97024 32 (by kernel_check_true)

private theorem tile97056 : Holds moveTest 97056 97088 :=
  @tile moveTest 97056 32 (by kernel_check_true)

private theorem tile97088 : Holds moveTest 97088 97120 :=
  @tile moveTest 97088 32 (by kernel_check_true)

private theorem tile97120 : Holds moveTest 97120 97152 :=
  @tile moveTest 97120 32 (by kernel_check_true)

private theorem tile97152 : Holds moveTest 97152 97184 :=
  @tile moveTest 97152 32 (by kernel_check_true)

private theorem tile97184 : Holds moveTest 97184 97216 :=
  @tile moveTest 97184 32 (by kernel_check_true)

private theorem tile97216 : Holds moveTest 97216 97248 :=
  @tile moveTest 97216 32 (by kernel_check_true)

private theorem tile97248 : Holds moveTest 97248 97280 :=
  @tile moveTest 97248 32 (by kernel_check_true)

private theorem tile97280 : Holds moveTest 97280 97312 :=
  @tile moveTest 97280 32 (by kernel_check_true)

private theorem tile97312 : Holds moveTest 97312 97344 :=
  @tile moveTest 97312 32 (by kernel_check_true)

private theorem tile97344 : Holds moveTest 97344 97376 :=
  @tile moveTest 97344 32 (by kernel_check_true)

private theorem tile97376 : Holds moveTest 97376 97408 :=
  @tile moveTest 97376 32 (by kernel_check_true)

private theorem tile97408 : Holds moveTest 97408 97440 :=
  @tile moveTest 97408 32 (by kernel_check_true)

private theorem tile97440 : Holds moveTest 97440 97472 :=
  @tile moveTest 97440 32 (by kernel_check_true)

private theorem tile97472 : Holds moveTest 97472 97504 :=
  @tile moveTest 97472 32 (by kernel_check_true)

private theorem tile97504 : Holds moveTest 97504 97536 :=
  @tile moveTest 97504 32 (by kernel_check_true)

private theorem tile97536 : Holds moveTest 97536 97568 :=
  @tile moveTest 97536 32 (by kernel_check_true)

private theorem tile97568 : Holds moveTest 97568 97600 :=
  @tile moveTest 97568 32 (by kernel_check_true)

private theorem tile97600 : Holds moveTest 97600 97632 :=
  @tile moveTest 97600 32 (by kernel_check_true)

private theorem tile97632 : Holds moveTest 97632 97664 :=
  @tile moveTest 97632 32 (by kernel_check_true)

private theorem tile97664 : Holds moveTest 97664 97696 :=
  @tile moveTest 97664 32 (by kernel_check_true)

private theorem tile97696 : Holds moveTest 97696 97728 :=
  @tile moveTest 97696 32 (by kernel_check_true)

private theorem tile97728 : Holds moveTest 97728 97760 :=
  @tile moveTest 97728 32 (by kernel_check_true)

private theorem tile97760 : Holds moveTest 97760 97792 :=
  @tile moveTest 97760 32 (by kernel_check_true)

private theorem tile97792 : Holds moveTest 97792 97824 :=
  @tile moveTest 97792 32 (by kernel_check_true)

private theorem tile97824 : Holds moveTest 97824 97856 :=
  @tile moveTest 97824 32 (by kernel_check_true)

private theorem tile97856 : Holds moveTest 97856 97888 :=
  @tile moveTest 97856 32 (by kernel_check_true)

private theorem tile97888 : Holds moveTest 97888 97920 :=
  @tile moveTest 97888 32 (by kernel_check_true)

private theorem tile97920 : Holds moveTest 97920 97952 :=
  @tile moveTest 97920 32 (by kernel_check_true)

private theorem tile97952 : Holds moveTest 97952 97984 :=
  @tile moveTest 97952 32 (by kernel_check_true)

private theorem tile97984 : Holds moveTest 97984 98016 :=
  @tile moveTest 97984 32 (by kernel_check_true)

private theorem tile98016 : Holds moveTest 98016 98048 :=
  @tile moveTest 98016 32 (by kernel_check_true)

private theorem tile98048 : Holds moveTest 98048 98080 :=
  @tile moveTest 98048 32 (by kernel_check_true)

private theorem tile98080 : Holds moveTest 98080 98112 :=
  @tile moveTest 98080 32 (by kernel_check_true)

private theorem tile98112 : Holds moveTest 98112 98144 :=
  @tile moveTest 98112 32 (by kernel_check_true)

private theorem tile98144 : Holds moveTest 98144 98176 :=
  @tile moveTest 98144 32 (by kernel_check_true)

private theorem tile98176 : Holds moveTest 98176 98208 :=
  @tile moveTest 98176 32 (by kernel_check_true)

private theorem tile98208 : Holds moveTest 98208 98240 :=
  @tile moveTest 98208 32 (by kernel_check_true)

private theorem tile98240 : Holds moveTest 98240 98272 :=
  @tile moveTest 98240 32 (by kernel_check_true)

private theorem tile98272 : Holds moveTest 98272 98304 :=
  @tile moveTest 98272 32 (by kernel_check_true)

theorem rows96256 : Holds moveTest 96256 98304 :=
  (join (join (join (join (join (join tile96256 tile96288) (join tile96320 tile96352)) (join (join tile96384 tile96416) (join tile96448 tile96480))) (join (join (join tile96512 tile96544) (join tile96576 tile96608)) (join (join tile96640 tile96672) (join tile96704 tile96736)))) (join (join (join (join tile96768 tile96800) (join tile96832 tile96864)) (join (join tile96896 tile96928) (join tile96960 tile96992))) (join (join (join tile97024 tile97056) (join tile97088 tile97120)) (join (join tile97152 tile97184) (join tile97216 tile97248))))) (join (join (join (join (join tile97280 tile97312) (join tile97344 tile97376)) (join (join tile97408 tile97440) (join tile97472 tile97504))) (join (join (join tile97536 tile97568) (join tile97600 tile97632)) (join (join tile97664 tile97696) (join tile97728 tile97760)))) (join (join (join (join tile97792 tile97824) (join tile97856 tile97888)) (join (join tile97920 tile97952) (join tile97984 tile98016))) (join (join (join tile98048 tile98080) (join tile98112 tile98144)) (join (join tile98176 tile98208) (join tile98240 tile98272))))))

end Levine.RankThreeLowData
