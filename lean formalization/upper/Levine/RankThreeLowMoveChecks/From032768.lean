import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile32768 : Holds moveTest 32768 32800 :=
  @tile moveTest 32768 32 (by kernel_check_true)

private theorem tile32800 : Holds moveTest 32800 32832 :=
  @tile moveTest 32800 32 (by kernel_check_true)

private theorem tile32832 : Holds moveTest 32832 32864 :=
  @tile moveTest 32832 32 (by kernel_check_true)

private theorem tile32864 : Holds moveTest 32864 32896 :=
  @tile moveTest 32864 32 (by kernel_check_true)

private theorem tile32896 : Holds moveTest 32896 32928 :=
  @tile moveTest 32896 32 (by kernel_check_true)

private theorem tile32928 : Holds moveTest 32928 32960 :=
  @tile moveTest 32928 32 (by kernel_check_true)

private theorem tile32960 : Holds moveTest 32960 32992 :=
  @tile moveTest 32960 32 (by kernel_check_true)

private theorem tile32992 : Holds moveTest 32992 33024 :=
  @tile moveTest 32992 32 (by kernel_check_true)

private theorem tile33024 : Holds moveTest 33024 33056 :=
  @tile moveTest 33024 32 (by kernel_check_true)

private theorem tile33056 : Holds moveTest 33056 33088 :=
  @tile moveTest 33056 32 (by kernel_check_true)

private theorem tile33088 : Holds moveTest 33088 33120 :=
  @tile moveTest 33088 32 (by kernel_check_true)

private theorem tile33120 : Holds moveTest 33120 33152 :=
  @tile moveTest 33120 32 (by kernel_check_true)

private theorem tile33152 : Holds moveTest 33152 33184 :=
  @tile moveTest 33152 32 (by kernel_check_true)

private theorem tile33184 : Holds moveTest 33184 33216 :=
  @tile moveTest 33184 32 (by kernel_check_true)

private theorem tile33216 : Holds moveTest 33216 33248 :=
  @tile moveTest 33216 32 (by kernel_check_true)

private theorem tile33248 : Holds moveTest 33248 33280 :=
  @tile moveTest 33248 32 (by kernel_check_true)

private theorem tile33280 : Holds moveTest 33280 33312 :=
  @tile moveTest 33280 32 (by kernel_check_true)

private theorem tile33312 : Holds moveTest 33312 33344 :=
  @tile moveTest 33312 32 (by kernel_check_true)

private theorem tile33344 : Holds moveTest 33344 33376 :=
  @tile moveTest 33344 32 (by kernel_check_true)

private theorem tile33376 : Holds moveTest 33376 33408 :=
  @tile moveTest 33376 32 (by kernel_check_true)

private theorem tile33408 : Holds moveTest 33408 33440 :=
  @tile moveTest 33408 32 (by kernel_check_true)

private theorem tile33440 : Holds moveTest 33440 33472 :=
  @tile moveTest 33440 32 (by kernel_check_true)

private theorem tile33472 : Holds moveTest 33472 33504 :=
  @tile moveTest 33472 32 (by kernel_check_true)

private theorem tile33504 : Holds moveTest 33504 33536 :=
  @tile moveTest 33504 32 (by kernel_check_true)

private theorem tile33536 : Holds moveTest 33536 33568 :=
  @tile moveTest 33536 32 (by kernel_check_true)

private theorem tile33568 : Holds moveTest 33568 33600 :=
  @tile moveTest 33568 32 (by kernel_check_true)

private theorem tile33600 : Holds moveTest 33600 33632 :=
  @tile moveTest 33600 32 (by kernel_check_true)

private theorem tile33632 : Holds moveTest 33632 33664 :=
  @tile moveTest 33632 32 (by kernel_check_true)

private theorem tile33664 : Holds moveTest 33664 33696 :=
  @tile moveTest 33664 32 (by kernel_check_true)

private theorem tile33696 : Holds moveTest 33696 33728 :=
  @tile moveTest 33696 32 (by kernel_check_true)

private theorem tile33728 : Holds moveTest 33728 33760 :=
  @tile moveTest 33728 32 (by kernel_check_true)

private theorem tile33760 : Holds moveTest 33760 33792 :=
  @tile moveTest 33760 32 (by kernel_check_true)

private theorem tile33792 : Holds moveTest 33792 33824 :=
  @tile moveTest 33792 32 (by kernel_check_true)

private theorem tile33824 : Holds moveTest 33824 33856 :=
  @tile moveTest 33824 32 (by kernel_check_true)

private theorem tile33856 : Holds moveTest 33856 33888 :=
  @tile moveTest 33856 32 (by kernel_check_true)

private theorem tile33888 : Holds moveTest 33888 33920 :=
  @tile moveTest 33888 32 (by kernel_check_true)

private theorem tile33920 : Holds moveTest 33920 33952 :=
  @tile moveTest 33920 32 (by kernel_check_true)

private theorem tile33952 : Holds moveTest 33952 33984 :=
  @tile moveTest 33952 32 (by kernel_check_true)

private theorem tile33984 : Holds moveTest 33984 34016 :=
  @tile moveTest 33984 32 (by kernel_check_true)

private theorem tile34016 : Holds moveTest 34016 34048 :=
  @tile moveTest 34016 32 (by kernel_check_true)

private theorem tile34048 : Holds moveTest 34048 34080 :=
  @tile moveTest 34048 32 (by kernel_check_true)

private theorem tile34080 : Holds moveTest 34080 34112 :=
  @tile moveTest 34080 32 (by kernel_check_true)

private theorem tile34112 : Holds moveTest 34112 34144 :=
  @tile moveTest 34112 32 (by kernel_check_true)

private theorem tile34144 : Holds moveTest 34144 34176 :=
  @tile moveTest 34144 32 (by kernel_check_true)

private theorem tile34176 : Holds moveTest 34176 34208 :=
  @tile moveTest 34176 32 (by kernel_check_true)

private theorem tile34208 : Holds moveTest 34208 34240 :=
  @tile moveTest 34208 32 (by kernel_check_true)

private theorem tile34240 : Holds moveTest 34240 34272 :=
  @tile moveTest 34240 32 (by kernel_check_true)

private theorem tile34272 : Holds moveTest 34272 34304 :=
  @tile moveTest 34272 32 (by kernel_check_true)

private theorem tile34304 : Holds moveTest 34304 34336 :=
  @tile moveTest 34304 32 (by kernel_check_true)

private theorem tile34336 : Holds moveTest 34336 34368 :=
  @tile moveTest 34336 32 (by kernel_check_true)

private theorem tile34368 : Holds moveTest 34368 34400 :=
  @tile moveTest 34368 32 (by kernel_check_true)

private theorem tile34400 : Holds moveTest 34400 34432 :=
  @tile moveTest 34400 32 (by kernel_check_true)

private theorem tile34432 : Holds moveTest 34432 34464 :=
  @tile moveTest 34432 32 (by kernel_check_true)

private theorem tile34464 : Holds moveTest 34464 34496 :=
  @tile moveTest 34464 32 (by kernel_check_true)

private theorem tile34496 : Holds moveTest 34496 34528 :=
  @tile moveTest 34496 32 (by kernel_check_true)

private theorem tile34528 : Holds moveTest 34528 34560 :=
  @tile moveTest 34528 32 (by kernel_check_true)

private theorem tile34560 : Holds moveTest 34560 34592 :=
  @tile moveTest 34560 32 (by kernel_check_true)

private theorem tile34592 : Holds moveTest 34592 34624 :=
  @tile moveTest 34592 32 (by kernel_check_true)

private theorem tile34624 : Holds moveTest 34624 34656 :=
  @tile moveTest 34624 32 (by kernel_check_true)

private theorem tile34656 : Holds moveTest 34656 34688 :=
  @tile moveTest 34656 32 (by kernel_check_true)

private theorem tile34688 : Holds moveTest 34688 34720 :=
  @tile moveTest 34688 32 (by kernel_check_true)

private theorem tile34720 : Holds moveTest 34720 34752 :=
  @tile moveTest 34720 32 (by kernel_check_true)

private theorem tile34752 : Holds moveTest 34752 34784 :=
  @tile moveTest 34752 32 (by kernel_check_true)

private theorem tile34784 : Holds moveTest 34784 34816 :=
  @tile moveTest 34784 32 (by kernel_check_true)

theorem rows32768 : Holds moveTest 32768 34816 :=
  (join (join (join (join (join (join tile32768 tile32800) (join tile32832 tile32864)) (join (join tile32896 tile32928) (join tile32960 tile32992))) (join (join (join tile33024 tile33056) (join tile33088 tile33120)) (join (join tile33152 tile33184) (join tile33216 tile33248)))) (join (join (join (join tile33280 tile33312) (join tile33344 tile33376)) (join (join tile33408 tile33440) (join tile33472 tile33504))) (join (join (join tile33536 tile33568) (join tile33600 tile33632)) (join (join tile33664 tile33696) (join tile33728 tile33760))))) (join (join (join (join (join tile33792 tile33824) (join tile33856 tile33888)) (join (join tile33920 tile33952) (join tile33984 tile34016))) (join (join (join tile34048 tile34080) (join tile34112 tile34144)) (join (join tile34176 tile34208) (join tile34240 tile34272)))) (join (join (join (join tile34304 tile34336) (join tile34368 tile34400)) (join (join tile34432 tile34464) (join tile34496 tile34528))) (join (join (join tile34560 tile34592) (join tile34624 tile34656)) (join (join tile34688 tile34720) (join tile34752 tile34784))))))

end Levine.RankThreeLowData
