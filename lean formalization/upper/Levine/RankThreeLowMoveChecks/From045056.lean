import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile45056 : Holds moveTest 45056 45088 :=
  @tile moveTest 45056 32 (by kernel_check_true)

private theorem tile45088 : Holds moveTest 45088 45120 :=
  @tile moveTest 45088 32 (by kernel_check_true)

private theorem tile45120 : Holds moveTest 45120 45152 :=
  @tile moveTest 45120 32 (by kernel_check_true)

private theorem tile45152 : Holds moveTest 45152 45184 :=
  @tile moveTest 45152 32 (by kernel_check_true)

private theorem tile45184 : Holds moveTest 45184 45216 :=
  @tile moveTest 45184 32 (by kernel_check_true)

private theorem tile45216 : Holds moveTest 45216 45248 :=
  @tile moveTest 45216 32 (by kernel_check_true)

private theorem tile45248 : Holds moveTest 45248 45280 :=
  @tile moveTest 45248 32 (by kernel_check_true)

private theorem tile45280 : Holds moveTest 45280 45312 :=
  @tile moveTest 45280 32 (by kernel_check_true)

private theorem tile45312 : Holds moveTest 45312 45344 :=
  @tile moveTest 45312 32 (by kernel_check_true)

private theorem tile45344 : Holds moveTest 45344 45376 :=
  @tile moveTest 45344 32 (by kernel_check_true)

private theorem tile45376 : Holds moveTest 45376 45408 :=
  @tile moveTest 45376 32 (by kernel_check_true)

private theorem tile45408 : Holds moveTest 45408 45440 :=
  @tile moveTest 45408 32 (by kernel_check_true)

private theorem tile45440 : Holds moveTest 45440 45472 :=
  @tile moveTest 45440 32 (by kernel_check_true)

private theorem tile45472 : Holds moveTest 45472 45504 :=
  @tile moveTest 45472 32 (by kernel_check_true)

private theorem tile45504 : Holds moveTest 45504 45536 :=
  @tile moveTest 45504 32 (by kernel_check_true)

private theorem tile45536 : Holds moveTest 45536 45568 :=
  @tile moveTest 45536 32 (by kernel_check_true)

private theorem tile45568 : Holds moveTest 45568 45600 :=
  @tile moveTest 45568 32 (by kernel_check_true)

private theorem tile45600 : Holds moveTest 45600 45632 :=
  @tile moveTest 45600 32 (by kernel_check_true)

private theorem tile45632 : Holds moveTest 45632 45664 :=
  @tile moveTest 45632 32 (by kernel_check_true)

private theorem tile45664 : Holds moveTest 45664 45696 :=
  @tile moveTest 45664 32 (by kernel_check_true)

private theorem tile45696 : Holds moveTest 45696 45728 :=
  @tile moveTest 45696 32 (by kernel_check_true)

private theorem tile45728 : Holds moveTest 45728 45760 :=
  @tile moveTest 45728 32 (by kernel_check_true)

private theorem tile45760 : Holds moveTest 45760 45792 :=
  @tile moveTest 45760 32 (by kernel_check_true)

private theorem tile45792 : Holds moveTest 45792 45824 :=
  @tile moveTest 45792 32 (by kernel_check_true)

private theorem tile45824 : Holds moveTest 45824 45856 :=
  @tile moveTest 45824 32 (by kernel_check_true)

private theorem tile45856 : Holds moveTest 45856 45888 :=
  @tile moveTest 45856 32 (by kernel_check_true)

private theorem tile45888 : Holds moveTest 45888 45920 :=
  @tile moveTest 45888 32 (by kernel_check_true)

private theorem tile45920 : Holds moveTest 45920 45952 :=
  @tile moveTest 45920 32 (by kernel_check_true)

private theorem tile45952 : Holds moveTest 45952 45984 :=
  @tile moveTest 45952 32 (by kernel_check_true)

private theorem tile45984 : Holds moveTest 45984 46016 :=
  @tile moveTest 45984 32 (by kernel_check_true)

private theorem tile46016 : Holds moveTest 46016 46048 :=
  @tile moveTest 46016 32 (by kernel_check_true)

private theorem tile46048 : Holds moveTest 46048 46080 :=
  @tile moveTest 46048 32 (by kernel_check_true)

private theorem tile46080 : Holds moveTest 46080 46112 :=
  @tile moveTest 46080 32 (by kernel_check_true)

private theorem tile46112 : Holds moveTest 46112 46144 :=
  @tile moveTest 46112 32 (by kernel_check_true)

private theorem tile46144 : Holds moveTest 46144 46176 :=
  @tile moveTest 46144 32 (by kernel_check_true)

private theorem tile46176 : Holds moveTest 46176 46208 :=
  @tile moveTest 46176 32 (by kernel_check_true)

private theorem tile46208 : Holds moveTest 46208 46240 :=
  @tile moveTest 46208 32 (by kernel_check_true)

private theorem tile46240 : Holds moveTest 46240 46272 :=
  @tile moveTest 46240 32 (by kernel_check_true)

private theorem tile46272 : Holds moveTest 46272 46304 :=
  @tile moveTest 46272 32 (by kernel_check_true)

private theorem tile46304 : Holds moveTest 46304 46336 :=
  @tile moveTest 46304 32 (by kernel_check_true)

private theorem tile46336 : Holds moveTest 46336 46368 :=
  @tile moveTest 46336 32 (by kernel_check_true)

private theorem tile46368 : Holds moveTest 46368 46400 :=
  @tile moveTest 46368 32 (by kernel_check_true)

private theorem tile46400 : Holds moveTest 46400 46432 :=
  @tile moveTest 46400 32 (by kernel_check_true)

private theorem tile46432 : Holds moveTest 46432 46464 :=
  @tile moveTest 46432 32 (by kernel_check_true)

private theorem tile46464 : Holds moveTest 46464 46496 :=
  @tile moveTest 46464 32 (by kernel_check_true)

private theorem tile46496 : Holds moveTest 46496 46528 :=
  @tile moveTest 46496 32 (by kernel_check_true)

private theorem tile46528 : Holds moveTest 46528 46560 :=
  @tile moveTest 46528 32 (by kernel_check_true)

private theorem tile46560 : Holds moveTest 46560 46592 :=
  @tile moveTest 46560 32 (by kernel_check_true)

private theorem tile46592 : Holds moveTest 46592 46624 :=
  @tile moveTest 46592 32 (by kernel_check_true)

private theorem tile46624 : Holds moveTest 46624 46656 :=
  @tile moveTest 46624 32 (by kernel_check_true)

private theorem tile46656 : Holds moveTest 46656 46688 :=
  @tile moveTest 46656 32 (by kernel_check_true)

private theorem tile46688 : Holds moveTest 46688 46720 :=
  @tile moveTest 46688 32 (by kernel_check_true)

private theorem tile46720 : Holds moveTest 46720 46752 :=
  @tile moveTest 46720 32 (by kernel_check_true)

private theorem tile46752 : Holds moveTest 46752 46784 :=
  @tile moveTest 46752 32 (by kernel_check_true)

private theorem tile46784 : Holds moveTest 46784 46816 :=
  @tile moveTest 46784 32 (by kernel_check_true)

private theorem tile46816 : Holds moveTest 46816 46848 :=
  @tile moveTest 46816 32 (by kernel_check_true)

private theorem tile46848 : Holds moveTest 46848 46880 :=
  @tile moveTest 46848 32 (by kernel_check_true)

private theorem tile46880 : Holds moveTest 46880 46912 :=
  @tile moveTest 46880 32 (by kernel_check_true)

private theorem tile46912 : Holds moveTest 46912 46944 :=
  @tile moveTest 46912 32 (by kernel_check_true)

private theorem tile46944 : Holds moveTest 46944 46976 :=
  @tile moveTest 46944 32 (by kernel_check_true)

private theorem tile46976 : Holds moveTest 46976 47008 :=
  @tile moveTest 46976 32 (by kernel_check_true)

private theorem tile47008 : Holds moveTest 47008 47040 :=
  @tile moveTest 47008 32 (by kernel_check_true)

private theorem tile47040 : Holds moveTest 47040 47072 :=
  @tile moveTest 47040 32 (by kernel_check_true)

private theorem tile47072 : Holds moveTest 47072 47104 :=
  @tile moveTest 47072 32 (by kernel_check_true)

theorem rows45056 : Holds moveTest 45056 47104 :=
  (join (join (join (join (join (join tile45056 tile45088) (join tile45120 tile45152)) (join (join tile45184 tile45216) (join tile45248 tile45280))) (join (join (join tile45312 tile45344) (join tile45376 tile45408)) (join (join tile45440 tile45472) (join tile45504 tile45536)))) (join (join (join (join tile45568 tile45600) (join tile45632 tile45664)) (join (join tile45696 tile45728) (join tile45760 tile45792))) (join (join (join tile45824 tile45856) (join tile45888 tile45920)) (join (join tile45952 tile45984) (join tile46016 tile46048))))) (join (join (join (join (join tile46080 tile46112) (join tile46144 tile46176)) (join (join tile46208 tile46240) (join tile46272 tile46304))) (join (join (join tile46336 tile46368) (join tile46400 tile46432)) (join (join tile46464 tile46496) (join tile46528 tile46560)))) (join (join (join (join tile46592 tile46624) (join tile46656 tile46688)) (join (join tile46720 tile46752) (join tile46784 tile46816))) (join (join (join tile46848 tile46880) (join tile46912 tile46944)) (join (join tile46976 tile47008) (join tile47040 tile47072))))))

end Levine.RankThreeLowData
