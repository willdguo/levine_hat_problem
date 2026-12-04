import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile65536 : Holds moveTest 65536 65568 :=
  @tile moveTest 65536 32 (by kernel_check_true)

private theorem tile65568 : Holds moveTest 65568 65600 :=
  @tile moveTest 65568 32 (by kernel_check_true)

private theorem tile65600 : Holds moveTest 65600 65632 :=
  @tile moveTest 65600 32 (by kernel_check_true)

private theorem tile65632 : Holds moveTest 65632 65664 :=
  @tile moveTest 65632 32 (by kernel_check_true)

private theorem tile65664 : Holds moveTest 65664 65696 :=
  @tile moveTest 65664 32 (by kernel_check_true)

private theorem tile65696 : Holds moveTest 65696 65728 :=
  @tile moveTest 65696 32 (by kernel_check_true)

private theorem tile65728 : Holds moveTest 65728 65760 :=
  @tile moveTest 65728 32 (by kernel_check_true)

private theorem tile65760 : Holds moveTest 65760 65792 :=
  @tile moveTest 65760 32 (by kernel_check_true)

private theorem tile65792 : Holds moveTest 65792 65824 :=
  @tile moveTest 65792 32 (by kernel_check_true)

private theorem tile65824 : Holds moveTest 65824 65856 :=
  @tile moveTest 65824 32 (by kernel_check_true)

private theorem tile65856 : Holds moveTest 65856 65888 :=
  @tile moveTest 65856 32 (by kernel_check_true)

private theorem tile65888 : Holds moveTest 65888 65920 :=
  @tile moveTest 65888 32 (by kernel_check_true)

private theorem tile65920 : Holds moveTest 65920 65952 :=
  @tile moveTest 65920 32 (by kernel_check_true)

private theorem tile65952 : Holds moveTest 65952 65984 :=
  @tile moveTest 65952 32 (by kernel_check_true)

private theorem tile65984 : Holds moveTest 65984 66016 :=
  @tile moveTest 65984 32 (by kernel_check_true)

private theorem tile66016 : Holds moveTest 66016 66048 :=
  @tile moveTest 66016 32 (by kernel_check_true)

private theorem tile66048 : Holds moveTest 66048 66080 :=
  @tile moveTest 66048 32 (by kernel_check_true)

private theorem tile66080 : Holds moveTest 66080 66112 :=
  @tile moveTest 66080 32 (by kernel_check_true)

private theorem tile66112 : Holds moveTest 66112 66144 :=
  @tile moveTest 66112 32 (by kernel_check_true)

private theorem tile66144 : Holds moveTest 66144 66176 :=
  @tile moveTest 66144 32 (by kernel_check_true)

private theorem tile66176 : Holds moveTest 66176 66208 :=
  @tile moveTest 66176 32 (by kernel_check_true)

private theorem tile66208 : Holds moveTest 66208 66240 :=
  @tile moveTest 66208 32 (by kernel_check_true)

private theorem tile66240 : Holds moveTest 66240 66272 :=
  @tile moveTest 66240 32 (by kernel_check_true)

private theorem tile66272 : Holds moveTest 66272 66304 :=
  @tile moveTest 66272 32 (by kernel_check_true)

private theorem tile66304 : Holds moveTest 66304 66336 :=
  @tile moveTest 66304 32 (by kernel_check_true)

private theorem tile66336 : Holds moveTest 66336 66368 :=
  @tile moveTest 66336 32 (by kernel_check_true)

private theorem tile66368 : Holds moveTest 66368 66400 :=
  @tile moveTest 66368 32 (by kernel_check_true)

private theorem tile66400 : Holds moveTest 66400 66432 :=
  @tile moveTest 66400 32 (by kernel_check_true)

private theorem tile66432 : Holds moveTest 66432 66464 :=
  @tile moveTest 66432 32 (by kernel_check_true)

private theorem tile66464 : Holds moveTest 66464 66496 :=
  @tile moveTest 66464 32 (by kernel_check_true)

private theorem tile66496 : Holds moveTest 66496 66528 :=
  @tile moveTest 66496 32 (by kernel_check_true)

private theorem tile66528 : Holds moveTest 66528 66560 :=
  @tile moveTest 66528 32 (by kernel_check_true)

private theorem tile66560 : Holds moveTest 66560 66592 :=
  @tile moveTest 66560 32 (by kernel_check_true)

private theorem tile66592 : Holds moveTest 66592 66624 :=
  @tile moveTest 66592 32 (by kernel_check_true)

private theorem tile66624 : Holds moveTest 66624 66656 :=
  @tile moveTest 66624 32 (by kernel_check_true)

private theorem tile66656 : Holds moveTest 66656 66688 :=
  @tile moveTest 66656 32 (by kernel_check_true)

private theorem tile66688 : Holds moveTest 66688 66720 :=
  @tile moveTest 66688 32 (by kernel_check_true)

private theorem tile66720 : Holds moveTest 66720 66752 :=
  @tile moveTest 66720 32 (by kernel_check_true)

private theorem tile66752 : Holds moveTest 66752 66784 :=
  @tile moveTest 66752 32 (by kernel_check_true)

private theorem tile66784 : Holds moveTest 66784 66816 :=
  @tile moveTest 66784 32 (by kernel_check_true)

private theorem tile66816 : Holds moveTest 66816 66848 :=
  @tile moveTest 66816 32 (by kernel_check_true)

private theorem tile66848 : Holds moveTest 66848 66880 :=
  @tile moveTest 66848 32 (by kernel_check_true)

private theorem tile66880 : Holds moveTest 66880 66912 :=
  @tile moveTest 66880 32 (by kernel_check_true)

private theorem tile66912 : Holds moveTest 66912 66944 :=
  @tile moveTest 66912 32 (by kernel_check_true)

private theorem tile66944 : Holds moveTest 66944 66976 :=
  @tile moveTest 66944 32 (by kernel_check_true)

private theorem tile66976 : Holds moveTest 66976 67008 :=
  @tile moveTest 66976 32 (by kernel_check_true)

private theorem tile67008 : Holds moveTest 67008 67040 :=
  @tile moveTest 67008 32 (by kernel_check_true)

private theorem tile67040 : Holds moveTest 67040 67072 :=
  @tile moveTest 67040 32 (by kernel_check_true)

private theorem tile67072 : Holds moveTest 67072 67104 :=
  @tile moveTest 67072 32 (by kernel_check_true)

private theorem tile67104 : Holds moveTest 67104 67136 :=
  @tile moveTest 67104 32 (by kernel_check_true)

private theorem tile67136 : Holds moveTest 67136 67168 :=
  @tile moveTest 67136 32 (by kernel_check_true)

private theorem tile67168 : Holds moveTest 67168 67200 :=
  @tile moveTest 67168 32 (by kernel_check_true)

private theorem tile67200 : Holds moveTest 67200 67232 :=
  @tile moveTest 67200 32 (by kernel_check_true)

private theorem tile67232 : Holds moveTest 67232 67264 :=
  @tile moveTest 67232 32 (by kernel_check_true)

private theorem tile67264 : Holds moveTest 67264 67296 :=
  @tile moveTest 67264 32 (by kernel_check_true)

private theorem tile67296 : Holds moveTest 67296 67328 :=
  @tile moveTest 67296 32 (by kernel_check_true)

private theorem tile67328 : Holds moveTest 67328 67360 :=
  @tile moveTest 67328 32 (by kernel_check_true)

private theorem tile67360 : Holds moveTest 67360 67392 :=
  @tile moveTest 67360 32 (by kernel_check_true)

private theorem tile67392 : Holds moveTest 67392 67424 :=
  @tile moveTest 67392 32 (by kernel_check_true)

private theorem tile67424 : Holds moveTest 67424 67456 :=
  @tile moveTest 67424 32 (by kernel_check_true)

private theorem tile67456 : Holds moveTest 67456 67488 :=
  @tile moveTest 67456 32 (by kernel_check_true)

private theorem tile67488 : Holds moveTest 67488 67520 :=
  @tile moveTest 67488 32 (by kernel_check_true)

private theorem tile67520 : Holds moveTest 67520 67552 :=
  @tile moveTest 67520 32 (by kernel_check_true)

private theorem tile67552 : Holds moveTest 67552 67584 :=
  @tile moveTest 67552 32 (by kernel_check_true)

theorem rows65536 : Holds moveTest 65536 67584 :=
  (join (join (join (join (join (join tile65536 tile65568) (join tile65600 tile65632)) (join (join tile65664 tile65696) (join tile65728 tile65760))) (join (join (join tile65792 tile65824) (join tile65856 tile65888)) (join (join tile65920 tile65952) (join tile65984 tile66016)))) (join (join (join (join tile66048 tile66080) (join tile66112 tile66144)) (join (join tile66176 tile66208) (join tile66240 tile66272))) (join (join (join tile66304 tile66336) (join tile66368 tile66400)) (join (join tile66432 tile66464) (join tile66496 tile66528))))) (join (join (join (join (join tile66560 tile66592) (join tile66624 tile66656)) (join (join tile66688 tile66720) (join tile66752 tile66784))) (join (join (join tile66816 tile66848) (join tile66880 tile66912)) (join (join tile66944 tile66976) (join tile67008 tile67040)))) (join (join (join (join tile67072 tile67104) (join tile67136 tile67168)) (join (join tile67200 tile67232) (join tile67264 tile67296))) (join (join (join tile67328 tile67360) (join tile67392 tile67424)) (join (join tile67456 tile67488) (join tile67520 tile67552))))))

end Levine.RankThreeLowData
