import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile83968 : Holds moveTest 83968 84000 :=
  @tile moveTest 83968 32 (by kernel_check_true)

private theorem tile84000 : Holds moveTest 84000 84032 :=
  @tile moveTest 84000 32 (by kernel_check_true)

private theorem tile84032 : Holds moveTest 84032 84064 :=
  @tile moveTest 84032 32 (by kernel_check_true)

private theorem tile84064 : Holds moveTest 84064 84096 :=
  @tile moveTest 84064 32 (by kernel_check_true)

private theorem tile84096 : Holds moveTest 84096 84128 :=
  @tile moveTest 84096 32 (by kernel_check_true)

private theorem tile84128 : Holds moveTest 84128 84160 :=
  @tile moveTest 84128 32 (by kernel_check_true)

private theorem tile84160 : Holds moveTest 84160 84192 :=
  @tile moveTest 84160 32 (by kernel_check_true)

private theorem tile84192 : Holds moveTest 84192 84224 :=
  @tile moveTest 84192 32 (by kernel_check_true)

private theorem tile84224 : Holds moveTest 84224 84256 :=
  @tile moveTest 84224 32 (by kernel_check_true)

private theorem tile84256 : Holds moveTest 84256 84288 :=
  @tile moveTest 84256 32 (by kernel_check_true)

private theorem tile84288 : Holds moveTest 84288 84320 :=
  @tile moveTest 84288 32 (by kernel_check_true)

private theorem tile84320 : Holds moveTest 84320 84352 :=
  @tile moveTest 84320 32 (by kernel_check_true)

private theorem tile84352 : Holds moveTest 84352 84384 :=
  @tile moveTest 84352 32 (by kernel_check_true)

private theorem tile84384 : Holds moveTest 84384 84416 :=
  @tile moveTest 84384 32 (by kernel_check_true)

private theorem tile84416 : Holds moveTest 84416 84448 :=
  @tile moveTest 84416 32 (by kernel_check_true)

private theorem tile84448 : Holds moveTest 84448 84480 :=
  @tile moveTest 84448 32 (by kernel_check_true)

private theorem tile84480 : Holds moveTest 84480 84512 :=
  @tile moveTest 84480 32 (by kernel_check_true)

private theorem tile84512 : Holds moveTest 84512 84544 :=
  @tile moveTest 84512 32 (by kernel_check_true)

private theorem tile84544 : Holds moveTest 84544 84576 :=
  @tile moveTest 84544 32 (by kernel_check_true)

private theorem tile84576 : Holds moveTest 84576 84608 :=
  @tile moveTest 84576 32 (by kernel_check_true)

private theorem tile84608 : Holds moveTest 84608 84640 :=
  @tile moveTest 84608 32 (by kernel_check_true)

private theorem tile84640 : Holds moveTest 84640 84672 :=
  @tile moveTest 84640 32 (by kernel_check_true)

private theorem tile84672 : Holds moveTest 84672 84704 :=
  @tile moveTest 84672 32 (by kernel_check_true)

private theorem tile84704 : Holds moveTest 84704 84736 :=
  @tile moveTest 84704 32 (by kernel_check_true)

private theorem tile84736 : Holds moveTest 84736 84768 :=
  @tile moveTest 84736 32 (by kernel_check_true)

private theorem tile84768 : Holds moveTest 84768 84800 :=
  @tile moveTest 84768 32 (by kernel_check_true)

private theorem tile84800 : Holds moveTest 84800 84832 :=
  @tile moveTest 84800 32 (by kernel_check_true)

private theorem tile84832 : Holds moveTest 84832 84864 :=
  @tile moveTest 84832 32 (by kernel_check_true)

private theorem tile84864 : Holds moveTest 84864 84896 :=
  @tile moveTest 84864 32 (by kernel_check_true)

private theorem tile84896 : Holds moveTest 84896 84928 :=
  @tile moveTest 84896 32 (by kernel_check_true)

private theorem tile84928 : Holds moveTest 84928 84960 :=
  @tile moveTest 84928 32 (by kernel_check_true)

private theorem tile84960 : Holds moveTest 84960 84992 :=
  @tile moveTest 84960 32 (by kernel_check_true)

private theorem tile84992 : Holds moveTest 84992 85024 :=
  @tile moveTest 84992 32 (by kernel_check_true)

private theorem tile85024 : Holds moveTest 85024 85056 :=
  @tile moveTest 85024 32 (by kernel_check_true)

private theorem tile85056 : Holds moveTest 85056 85088 :=
  @tile moveTest 85056 32 (by kernel_check_true)

private theorem tile85088 : Holds moveTest 85088 85120 :=
  @tile moveTest 85088 32 (by kernel_check_true)

private theorem tile85120 : Holds moveTest 85120 85152 :=
  @tile moveTest 85120 32 (by kernel_check_true)

private theorem tile85152 : Holds moveTest 85152 85184 :=
  @tile moveTest 85152 32 (by kernel_check_true)

private theorem tile85184 : Holds moveTest 85184 85216 :=
  @tile moveTest 85184 32 (by kernel_check_true)

private theorem tile85216 : Holds moveTest 85216 85248 :=
  @tile moveTest 85216 32 (by kernel_check_true)

private theorem tile85248 : Holds moveTest 85248 85280 :=
  @tile moveTest 85248 32 (by kernel_check_true)

private theorem tile85280 : Holds moveTest 85280 85312 :=
  @tile moveTest 85280 32 (by kernel_check_true)

private theorem tile85312 : Holds moveTest 85312 85344 :=
  @tile moveTest 85312 32 (by kernel_check_true)

private theorem tile85344 : Holds moveTest 85344 85376 :=
  @tile moveTest 85344 32 (by kernel_check_true)

private theorem tile85376 : Holds moveTest 85376 85408 :=
  @tile moveTest 85376 32 (by kernel_check_true)

private theorem tile85408 : Holds moveTest 85408 85440 :=
  @tile moveTest 85408 32 (by kernel_check_true)

private theorem tile85440 : Holds moveTest 85440 85472 :=
  @tile moveTest 85440 32 (by kernel_check_true)

private theorem tile85472 : Holds moveTest 85472 85504 :=
  @tile moveTest 85472 32 (by kernel_check_true)

private theorem tile85504 : Holds moveTest 85504 85536 :=
  @tile moveTest 85504 32 (by kernel_check_true)

private theorem tile85536 : Holds moveTest 85536 85568 :=
  @tile moveTest 85536 32 (by kernel_check_true)

private theorem tile85568 : Holds moveTest 85568 85600 :=
  @tile moveTest 85568 32 (by kernel_check_true)

private theorem tile85600 : Holds moveTest 85600 85632 :=
  @tile moveTest 85600 32 (by kernel_check_true)

private theorem tile85632 : Holds moveTest 85632 85664 :=
  @tile moveTest 85632 32 (by kernel_check_true)

private theorem tile85664 : Holds moveTest 85664 85696 :=
  @tile moveTest 85664 32 (by kernel_check_true)

private theorem tile85696 : Holds moveTest 85696 85728 :=
  @tile moveTest 85696 32 (by kernel_check_true)

private theorem tile85728 : Holds moveTest 85728 85760 :=
  @tile moveTest 85728 32 (by kernel_check_true)

private theorem tile85760 : Holds moveTest 85760 85792 :=
  @tile moveTest 85760 32 (by kernel_check_true)

private theorem tile85792 : Holds moveTest 85792 85824 :=
  @tile moveTest 85792 32 (by kernel_check_true)

private theorem tile85824 : Holds moveTest 85824 85856 :=
  @tile moveTest 85824 32 (by kernel_check_true)

private theorem tile85856 : Holds moveTest 85856 85888 :=
  @tile moveTest 85856 32 (by kernel_check_true)

private theorem tile85888 : Holds moveTest 85888 85920 :=
  @tile moveTest 85888 32 (by kernel_check_true)

private theorem tile85920 : Holds moveTest 85920 85952 :=
  @tile moveTest 85920 32 (by kernel_check_true)

private theorem tile85952 : Holds moveTest 85952 85984 :=
  @tile moveTest 85952 32 (by kernel_check_true)

private theorem tile85984 : Holds moveTest 85984 86016 :=
  @tile moveTest 85984 32 (by kernel_check_true)

theorem rows83968 : Holds moveTest 83968 86016 :=
  (join (join (join (join (join (join tile83968 tile84000) (join tile84032 tile84064)) (join (join tile84096 tile84128) (join tile84160 tile84192))) (join (join (join tile84224 tile84256) (join tile84288 tile84320)) (join (join tile84352 tile84384) (join tile84416 tile84448)))) (join (join (join (join tile84480 tile84512) (join tile84544 tile84576)) (join (join tile84608 tile84640) (join tile84672 tile84704))) (join (join (join tile84736 tile84768) (join tile84800 tile84832)) (join (join tile84864 tile84896) (join tile84928 tile84960))))) (join (join (join (join (join tile84992 tile85024) (join tile85056 tile85088)) (join (join tile85120 tile85152) (join tile85184 tile85216))) (join (join (join tile85248 tile85280) (join tile85312 tile85344)) (join (join tile85376 tile85408) (join tile85440 tile85472)))) (join (join (join (join tile85504 tile85536) (join tile85568 tile85600)) (join (join tile85632 tile85664) (join tile85696 tile85728))) (join (join (join tile85760 tile85792) (join tile85824 tile85856)) (join (join tile85888 tile85920) (join tile85952 tile85984))))))

end Levine.RankThreeLowData
