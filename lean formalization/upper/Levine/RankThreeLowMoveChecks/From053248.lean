import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile53248 : Holds moveTest 53248 53280 :=
  @tile moveTest 53248 32 (by kernel_check_true)

private theorem tile53280 : Holds moveTest 53280 53312 :=
  @tile moveTest 53280 32 (by kernel_check_true)

private theorem tile53312 : Holds moveTest 53312 53344 :=
  @tile moveTest 53312 32 (by kernel_check_true)

private theorem tile53344 : Holds moveTest 53344 53376 :=
  @tile moveTest 53344 32 (by kernel_check_true)

private theorem tile53376 : Holds moveTest 53376 53408 :=
  @tile moveTest 53376 32 (by kernel_check_true)

private theorem tile53408 : Holds moveTest 53408 53440 :=
  @tile moveTest 53408 32 (by kernel_check_true)

private theorem tile53440 : Holds moveTest 53440 53472 :=
  @tile moveTest 53440 32 (by kernel_check_true)

private theorem tile53472 : Holds moveTest 53472 53504 :=
  @tile moveTest 53472 32 (by kernel_check_true)

private theorem tile53504 : Holds moveTest 53504 53536 :=
  @tile moveTest 53504 32 (by kernel_check_true)

private theorem tile53536 : Holds moveTest 53536 53568 :=
  @tile moveTest 53536 32 (by kernel_check_true)

private theorem tile53568 : Holds moveTest 53568 53600 :=
  @tile moveTest 53568 32 (by kernel_check_true)

private theorem tile53600 : Holds moveTest 53600 53632 :=
  @tile moveTest 53600 32 (by kernel_check_true)

private theorem tile53632 : Holds moveTest 53632 53664 :=
  @tile moveTest 53632 32 (by kernel_check_true)

private theorem tile53664 : Holds moveTest 53664 53696 :=
  @tile moveTest 53664 32 (by kernel_check_true)

private theorem tile53696 : Holds moveTest 53696 53728 :=
  @tile moveTest 53696 32 (by kernel_check_true)

private theorem tile53728 : Holds moveTest 53728 53760 :=
  @tile moveTest 53728 32 (by kernel_check_true)

private theorem tile53760 : Holds moveTest 53760 53792 :=
  @tile moveTest 53760 32 (by kernel_check_true)

private theorem tile53792 : Holds moveTest 53792 53824 :=
  @tile moveTest 53792 32 (by kernel_check_true)

private theorem tile53824 : Holds moveTest 53824 53856 :=
  @tile moveTest 53824 32 (by kernel_check_true)

private theorem tile53856 : Holds moveTest 53856 53888 :=
  @tile moveTest 53856 32 (by kernel_check_true)

private theorem tile53888 : Holds moveTest 53888 53920 :=
  @tile moveTest 53888 32 (by kernel_check_true)

private theorem tile53920 : Holds moveTest 53920 53952 :=
  @tile moveTest 53920 32 (by kernel_check_true)

private theorem tile53952 : Holds moveTest 53952 53984 :=
  @tile moveTest 53952 32 (by kernel_check_true)

private theorem tile53984 : Holds moveTest 53984 54016 :=
  @tile moveTest 53984 32 (by kernel_check_true)

private theorem tile54016 : Holds moveTest 54016 54048 :=
  @tile moveTest 54016 32 (by kernel_check_true)

private theorem tile54048 : Holds moveTest 54048 54080 :=
  @tile moveTest 54048 32 (by kernel_check_true)

private theorem tile54080 : Holds moveTest 54080 54112 :=
  @tile moveTest 54080 32 (by kernel_check_true)

private theorem tile54112 : Holds moveTest 54112 54144 :=
  @tile moveTest 54112 32 (by kernel_check_true)

private theorem tile54144 : Holds moveTest 54144 54176 :=
  @tile moveTest 54144 32 (by kernel_check_true)

private theorem tile54176 : Holds moveTest 54176 54208 :=
  @tile moveTest 54176 32 (by kernel_check_true)

private theorem tile54208 : Holds moveTest 54208 54240 :=
  @tile moveTest 54208 32 (by kernel_check_true)

private theorem tile54240 : Holds moveTest 54240 54272 :=
  @tile moveTest 54240 32 (by kernel_check_true)

private theorem tile54272 : Holds moveTest 54272 54304 :=
  @tile moveTest 54272 32 (by kernel_check_true)

private theorem tile54304 : Holds moveTest 54304 54336 :=
  @tile moveTest 54304 32 (by kernel_check_true)

private theorem tile54336 : Holds moveTest 54336 54368 :=
  @tile moveTest 54336 32 (by kernel_check_true)

private theorem tile54368 : Holds moveTest 54368 54400 :=
  @tile moveTest 54368 32 (by kernel_check_true)

private theorem tile54400 : Holds moveTest 54400 54432 :=
  @tile moveTest 54400 32 (by kernel_check_true)

private theorem tile54432 : Holds moveTest 54432 54464 :=
  @tile moveTest 54432 32 (by kernel_check_true)

private theorem tile54464 : Holds moveTest 54464 54496 :=
  @tile moveTest 54464 32 (by kernel_check_true)

private theorem tile54496 : Holds moveTest 54496 54528 :=
  @tile moveTest 54496 32 (by kernel_check_true)

private theorem tile54528 : Holds moveTest 54528 54560 :=
  @tile moveTest 54528 32 (by kernel_check_true)

private theorem tile54560 : Holds moveTest 54560 54592 :=
  @tile moveTest 54560 32 (by kernel_check_true)

private theorem tile54592 : Holds moveTest 54592 54624 :=
  @tile moveTest 54592 32 (by kernel_check_true)

private theorem tile54624 : Holds moveTest 54624 54656 :=
  @tile moveTest 54624 32 (by kernel_check_true)

private theorem tile54656 : Holds moveTest 54656 54688 :=
  @tile moveTest 54656 32 (by kernel_check_true)

private theorem tile54688 : Holds moveTest 54688 54720 :=
  @tile moveTest 54688 32 (by kernel_check_true)

private theorem tile54720 : Holds moveTest 54720 54752 :=
  @tile moveTest 54720 32 (by kernel_check_true)

private theorem tile54752 : Holds moveTest 54752 54784 :=
  @tile moveTest 54752 32 (by kernel_check_true)

private theorem tile54784 : Holds moveTest 54784 54816 :=
  @tile moveTest 54784 32 (by kernel_check_true)

private theorem tile54816 : Holds moveTest 54816 54848 :=
  @tile moveTest 54816 32 (by kernel_check_true)

private theorem tile54848 : Holds moveTest 54848 54880 :=
  @tile moveTest 54848 32 (by kernel_check_true)

private theorem tile54880 : Holds moveTest 54880 54912 :=
  @tile moveTest 54880 32 (by kernel_check_true)

private theorem tile54912 : Holds moveTest 54912 54944 :=
  @tile moveTest 54912 32 (by kernel_check_true)

private theorem tile54944 : Holds moveTest 54944 54976 :=
  @tile moveTest 54944 32 (by kernel_check_true)

private theorem tile54976 : Holds moveTest 54976 55008 :=
  @tile moveTest 54976 32 (by kernel_check_true)

private theorem tile55008 : Holds moveTest 55008 55040 :=
  @tile moveTest 55008 32 (by kernel_check_true)

private theorem tile55040 : Holds moveTest 55040 55072 :=
  @tile moveTest 55040 32 (by kernel_check_true)

private theorem tile55072 : Holds moveTest 55072 55104 :=
  @tile moveTest 55072 32 (by kernel_check_true)

private theorem tile55104 : Holds moveTest 55104 55136 :=
  @tile moveTest 55104 32 (by kernel_check_true)

private theorem tile55136 : Holds moveTest 55136 55168 :=
  @tile moveTest 55136 32 (by kernel_check_true)

private theorem tile55168 : Holds moveTest 55168 55200 :=
  @tile moveTest 55168 32 (by kernel_check_true)

private theorem tile55200 : Holds moveTest 55200 55232 :=
  @tile moveTest 55200 32 (by kernel_check_true)

private theorem tile55232 : Holds moveTest 55232 55264 :=
  @tile moveTest 55232 32 (by kernel_check_true)

private theorem tile55264 : Holds moveTest 55264 55296 :=
  @tile moveTest 55264 32 (by kernel_check_true)

theorem rows53248 : Holds moveTest 53248 55296 :=
  (join (join (join (join (join (join tile53248 tile53280) (join tile53312 tile53344)) (join (join tile53376 tile53408) (join tile53440 tile53472))) (join (join (join tile53504 tile53536) (join tile53568 tile53600)) (join (join tile53632 tile53664) (join tile53696 tile53728)))) (join (join (join (join tile53760 tile53792) (join tile53824 tile53856)) (join (join tile53888 tile53920) (join tile53952 tile53984))) (join (join (join tile54016 tile54048) (join tile54080 tile54112)) (join (join tile54144 tile54176) (join tile54208 tile54240))))) (join (join (join (join (join tile54272 tile54304) (join tile54336 tile54368)) (join (join tile54400 tile54432) (join tile54464 tile54496))) (join (join (join tile54528 tile54560) (join tile54592 tile54624)) (join (join tile54656 tile54688) (join tile54720 tile54752)))) (join (join (join (join tile54784 tile54816) (join tile54848 tile54880)) (join (join tile54912 tile54944) (join tile54976 tile55008))) (join (join (join tile55040 tile55072) (join tile55104 tile55136)) (join (join tile55168 tile55200) (join tile55232 tile55264))))))

end Levine.RankThreeLowData
