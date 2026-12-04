import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile20480 : Holds moveTest 20480 20512 :=
  @tile moveTest 20480 32 (by kernel_check_true)

private theorem tile20512 : Holds moveTest 20512 20544 :=
  @tile moveTest 20512 32 (by kernel_check_true)

private theorem tile20544 : Holds moveTest 20544 20576 :=
  @tile moveTest 20544 32 (by kernel_check_true)

private theorem tile20576 : Holds moveTest 20576 20608 :=
  @tile moveTest 20576 32 (by kernel_check_true)

private theorem tile20608 : Holds moveTest 20608 20640 :=
  @tile moveTest 20608 32 (by kernel_check_true)

private theorem tile20640 : Holds moveTest 20640 20672 :=
  @tile moveTest 20640 32 (by kernel_check_true)

private theorem tile20672 : Holds moveTest 20672 20704 :=
  @tile moveTest 20672 32 (by kernel_check_true)

private theorem tile20704 : Holds moveTest 20704 20736 :=
  @tile moveTest 20704 32 (by kernel_check_true)

private theorem tile20736 : Holds moveTest 20736 20768 :=
  @tile moveTest 20736 32 (by kernel_check_true)

private theorem tile20768 : Holds moveTest 20768 20800 :=
  @tile moveTest 20768 32 (by kernel_check_true)

private theorem tile20800 : Holds moveTest 20800 20832 :=
  @tile moveTest 20800 32 (by kernel_check_true)

private theorem tile20832 : Holds moveTest 20832 20864 :=
  @tile moveTest 20832 32 (by kernel_check_true)

private theorem tile20864 : Holds moveTest 20864 20896 :=
  @tile moveTest 20864 32 (by kernel_check_true)

private theorem tile20896 : Holds moveTest 20896 20928 :=
  @tile moveTest 20896 32 (by kernel_check_true)

private theorem tile20928 : Holds moveTest 20928 20960 :=
  @tile moveTest 20928 32 (by kernel_check_true)

private theorem tile20960 : Holds moveTest 20960 20992 :=
  @tile moveTest 20960 32 (by kernel_check_true)

private theorem tile20992 : Holds moveTest 20992 21024 :=
  @tile moveTest 20992 32 (by kernel_check_true)

private theorem tile21024 : Holds moveTest 21024 21056 :=
  @tile moveTest 21024 32 (by kernel_check_true)

private theorem tile21056 : Holds moveTest 21056 21088 :=
  @tile moveTest 21056 32 (by kernel_check_true)

private theorem tile21088 : Holds moveTest 21088 21120 :=
  @tile moveTest 21088 32 (by kernel_check_true)

private theorem tile21120 : Holds moveTest 21120 21152 :=
  @tile moveTest 21120 32 (by kernel_check_true)

private theorem tile21152 : Holds moveTest 21152 21184 :=
  @tile moveTest 21152 32 (by kernel_check_true)

private theorem tile21184 : Holds moveTest 21184 21216 :=
  @tile moveTest 21184 32 (by kernel_check_true)

private theorem tile21216 : Holds moveTest 21216 21248 :=
  @tile moveTest 21216 32 (by kernel_check_true)

private theorem tile21248 : Holds moveTest 21248 21280 :=
  @tile moveTest 21248 32 (by kernel_check_true)

private theorem tile21280 : Holds moveTest 21280 21312 :=
  @tile moveTest 21280 32 (by kernel_check_true)

private theorem tile21312 : Holds moveTest 21312 21344 :=
  @tile moveTest 21312 32 (by kernel_check_true)

private theorem tile21344 : Holds moveTest 21344 21376 :=
  @tile moveTest 21344 32 (by kernel_check_true)

private theorem tile21376 : Holds moveTest 21376 21408 :=
  @tile moveTest 21376 32 (by kernel_check_true)

private theorem tile21408 : Holds moveTest 21408 21440 :=
  @tile moveTest 21408 32 (by kernel_check_true)

private theorem tile21440 : Holds moveTest 21440 21472 :=
  @tile moveTest 21440 32 (by kernel_check_true)

private theorem tile21472 : Holds moveTest 21472 21504 :=
  @tile moveTest 21472 32 (by kernel_check_true)

private theorem tile21504 : Holds moveTest 21504 21536 :=
  @tile moveTest 21504 32 (by kernel_check_true)

private theorem tile21536 : Holds moveTest 21536 21568 :=
  @tile moveTest 21536 32 (by kernel_check_true)

private theorem tile21568 : Holds moveTest 21568 21600 :=
  @tile moveTest 21568 32 (by kernel_check_true)

private theorem tile21600 : Holds moveTest 21600 21632 :=
  @tile moveTest 21600 32 (by kernel_check_true)

private theorem tile21632 : Holds moveTest 21632 21664 :=
  @tile moveTest 21632 32 (by kernel_check_true)

private theorem tile21664 : Holds moveTest 21664 21696 :=
  @tile moveTest 21664 32 (by kernel_check_true)

private theorem tile21696 : Holds moveTest 21696 21728 :=
  @tile moveTest 21696 32 (by kernel_check_true)

private theorem tile21728 : Holds moveTest 21728 21760 :=
  @tile moveTest 21728 32 (by kernel_check_true)

private theorem tile21760 : Holds moveTest 21760 21792 :=
  @tile moveTest 21760 32 (by kernel_check_true)

private theorem tile21792 : Holds moveTest 21792 21824 :=
  @tile moveTest 21792 32 (by kernel_check_true)

private theorem tile21824 : Holds moveTest 21824 21856 :=
  @tile moveTest 21824 32 (by kernel_check_true)

private theorem tile21856 : Holds moveTest 21856 21888 :=
  @tile moveTest 21856 32 (by kernel_check_true)

private theorem tile21888 : Holds moveTest 21888 21920 :=
  @tile moveTest 21888 32 (by kernel_check_true)

private theorem tile21920 : Holds moveTest 21920 21952 :=
  @tile moveTest 21920 32 (by kernel_check_true)

private theorem tile21952 : Holds moveTest 21952 21984 :=
  @tile moveTest 21952 32 (by kernel_check_true)

private theorem tile21984 : Holds moveTest 21984 22016 :=
  @tile moveTest 21984 32 (by kernel_check_true)

private theorem tile22016 : Holds moveTest 22016 22048 :=
  @tile moveTest 22016 32 (by kernel_check_true)

private theorem tile22048 : Holds moveTest 22048 22080 :=
  @tile moveTest 22048 32 (by kernel_check_true)

private theorem tile22080 : Holds moveTest 22080 22112 :=
  @tile moveTest 22080 32 (by kernel_check_true)

private theorem tile22112 : Holds moveTest 22112 22144 :=
  @tile moveTest 22112 32 (by kernel_check_true)

private theorem tile22144 : Holds moveTest 22144 22176 :=
  @tile moveTest 22144 32 (by kernel_check_true)

private theorem tile22176 : Holds moveTest 22176 22208 :=
  @tile moveTest 22176 32 (by kernel_check_true)

private theorem tile22208 : Holds moveTest 22208 22240 :=
  @tile moveTest 22208 32 (by kernel_check_true)

private theorem tile22240 : Holds moveTest 22240 22272 :=
  @tile moveTest 22240 32 (by kernel_check_true)

private theorem tile22272 : Holds moveTest 22272 22304 :=
  @tile moveTest 22272 32 (by kernel_check_true)

private theorem tile22304 : Holds moveTest 22304 22336 :=
  @tile moveTest 22304 32 (by kernel_check_true)

private theorem tile22336 : Holds moveTest 22336 22368 :=
  @tile moveTest 22336 32 (by kernel_check_true)

private theorem tile22368 : Holds moveTest 22368 22400 :=
  @tile moveTest 22368 32 (by kernel_check_true)

private theorem tile22400 : Holds moveTest 22400 22432 :=
  @tile moveTest 22400 32 (by kernel_check_true)

private theorem tile22432 : Holds moveTest 22432 22464 :=
  @tile moveTest 22432 32 (by kernel_check_true)

private theorem tile22464 : Holds moveTest 22464 22496 :=
  @tile moveTest 22464 32 (by kernel_check_true)

private theorem tile22496 : Holds moveTest 22496 22528 :=
  @tile moveTest 22496 32 (by kernel_check_true)

theorem rows20480 : Holds moveTest 20480 22528 :=
  (join (join (join (join (join (join tile20480 tile20512) (join tile20544 tile20576)) (join (join tile20608 tile20640) (join tile20672 tile20704))) (join (join (join tile20736 tile20768) (join tile20800 tile20832)) (join (join tile20864 tile20896) (join tile20928 tile20960)))) (join (join (join (join tile20992 tile21024) (join tile21056 tile21088)) (join (join tile21120 tile21152) (join tile21184 tile21216))) (join (join (join tile21248 tile21280) (join tile21312 tile21344)) (join (join tile21376 tile21408) (join tile21440 tile21472))))) (join (join (join (join (join tile21504 tile21536) (join tile21568 tile21600)) (join (join tile21632 tile21664) (join tile21696 tile21728))) (join (join (join tile21760 tile21792) (join tile21824 tile21856)) (join (join tile21888 tile21920) (join tile21952 tile21984)))) (join (join (join (join tile22016 tile22048) (join tile22080 tile22112)) (join (join tile22144 tile22176) (join tile22208 tile22240))) (join (join (join tile22272 tile22304) (join tile22336 tile22368)) (join (join tile22400 tile22432) (join tile22464 tile22496))))))

end Levine.RankThreeLowData
