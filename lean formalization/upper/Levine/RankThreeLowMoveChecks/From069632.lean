import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile69632 : Holds moveTest 69632 69664 :=
  @tile moveTest 69632 32 (by kernel_check_true)

private theorem tile69664 : Holds moveTest 69664 69696 :=
  @tile moveTest 69664 32 (by kernel_check_true)

private theorem tile69696 : Holds moveTest 69696 69728 :=
  @tile moveTest 69696 32 (by kernel_check_true)

private theorem tile69728 : Holds moveTest 69728 69760 :=
  @tile moveTest 69728 32 (by kernel_check_true)

private theorem tile69760 : Holds moveTest 69760 69792 :=
  @tile moveTest 69760 32 (by kernel_check_true)

private theorem tile69792 : Holds moveTest 69792 69824 :=
  @tile moveTest 69792 32 (by kernel_check_true)

private theorem tile69824 : Holds moveTest 69824 69856 :=
  @tile moveTest 69824 32 (by kernel_check_true)

private theorem tile69856 : Holds moveTest 69856 69888 :=
  @tile moveTest 69856 32 (by kernel_check_true)

private theorem tile69888 : Holds moveTest 69888 69920 :=
  @tile moveTest 69888 32 (by kernel_check_true)

private theorem tile69920 : Holds moveTest 69920 69952 :=
  @tile moveTest 69920 32 (by kernel_check_true)

private theorem tile69952 : Holds moveTest 69952 69984 :=
  @tile moveTest 69952 32 (by kernel_check_true)

private theorem tile69984 : Holds moveTest 69984 70016 :=
  @tile moveTest 69984 32 (by kernel_check_true)

private theorem tile70016 : Holds moveTest 70016 70048 :=
  @tile moveTest 70016 32 (by kernel_check_true)

private theorem tile70048 : Holds moveTest 70048 70080 :=
  @tile moveTest 70048 32 (by kernel_check_true)

private theorem tile70080 : Holds moveTest 70080 70112 :=
  @tile moveTest 70080 32 (by kernel_check_true)

private theorem tile70112 : Holds moveTest 70112 70144 :=
  @tile moveTest 70112 32 (by kernel_check_true)

private theorem tile70144 : Holds moveTest 70144 70176 :=
  @tile moveTest 70144 32 (by kernel_check_true)

private theorem tile70176 : Holds moveTest 70176 70208 :=
  @tile moveTest 70176 32 (by kernel_check_true)

private theorem tile70208 : Holds moveTest 70208 70240 :=
  @tile moveTest 70208 32 (by kernel_check_true)

private theorem tile70240 : Holds moveTest 70240 70272 :=
  @tile moveTest 70240 32 (by kernel_check_true)

private theorem tile70272 : Holds moveTest 70272 70304 :=
  @tile moveTest 70272 32 (by kernel_check_true)

private theorem tile70304 : Holds moveTest 70304 70336 :=
  @tile moveTest 70304 32 (by kernel_check_true)

private theorem tile70336 : Holds moveTest 70336 70368 :=
  @tile moveTest 70336 32 (by kernel_check_true)

private theorem tile70368 : Holds moveTest 70368 70400 :=
  @tile moveTest 70368 32 (by kernel_check_true)

private theorem tile70400 : Holds moveTest 70400 70432 :=
  @tile moveTest 70400 32 (by kernel_check_true)

private theorem tile70432 : Holds moveTest 70432 70464 :=
  @tile moveTest 70432 32 (by kernel_check_true)

private theorem tile70464 : Holds moveTest 70464 70496 :=
  @tile moveTest 70464 32 (by kernel_check_true)

private theorem tile70496 : Holds moveTest 70496 70528 :=
  @tile moveTest 70496 32 (by kernel_check_true)

private theorem tile70528 : Holds moveTest 70528 70560 :=
  @tile moveTest 70528 32 (by kernel_check_true)

private theorem tile70560 : Holds moveTest 70560 70592 :=
  @tile moveTest 70560 32 (by kernel_check_true)

private theorem tile70592 : Holds moveTest 70592 70624 :=
  @tile moveTest 70592 32 (by kernel_check_true)

private theorem tile70624 : Holds moveTest 70624 70656 :=
  @tile moveTest 70624 32 (by kernel_check_true)

private theorem tile70656 : Holds moveTest 70656 70688 :=
  @tile moveTest 70656 32 (by kernel_check_true)

private theorem tile70688 : Holds moveTest 70688 70720 :=
  @tile moveTest 70688 32 (by kernel_check_true)

private theorem tile70720 : Holds moveTest 70720 70752 :=
  @tile moveTest 70720 32 (by kernel_check_true)

private theorem tile70752 : Holds moveTest 70752 70784 :=
  @tile moveTest 70752 32 (by kernel_check_true)

private theorem tile70784 : Holds moveTest 70784 70816 :=
  @tile moveTest 70784 32 (by kernel_check_true)

private theorem tile70816 : Holds moveTest 70816 70848 :=
  @tile moveTest 70816 32 (by kernel_check_true)

private theorem tile70848 : Holds moveTest 70848 70880 :=
  @tile moveTest 70848 32 (by kernel_check_true)

private theorem tile70880 : Holds moveTest 70880 70912 :=
  @tile moveTest 70880 32 (by kernel_check_true)

private theorem tile70912 : Holds moveTest 70912 70944 :=
  @tile moveTest 70912 32 (by kernel_check_true)

private theorem tile70944 : Holds moveTest 70944 70976 :=
  @tile moveTest 70944 32 (by kernel_check_true)

private theorem tile70976 : Holds moveTest 70976 71008 :=
  @tile moveTest 70976 32 (by kernel_check_true)

private theorem tile71008 : Holds moveTest 71008 71040 :=
  @tile moveTest 71008 32 (by kernel_check_true)

private theorem tile71040 : Holds moveTest 71040 71072 :=
  @tile moveTest 71040 32 (by kernel_check_true)

private theorem tile71072 : Holds moveTest 71072 71104 :=
  @tile moveTest 71072 32 (by kernel_check_true)

private theorem tile71104 : Holds moveTest 71104 71136 :=
  @tile moveTest 71104 32 (by kernel_check_true)

private theorem tile71136 : Holds moveTest 71136 71168 :=
  @tile moveTest 71136 32 (by kernel_check_true)

private theorem tile71168 : Holds moveTest 71168 71200 :=
  @tile moveTest 71168 32 (by kernel_check_true)

private theorem tile71200 : Holds moveTest 71200 71232 :=
  @tile moveTest 71200 32 (by kernel_check_true)

private theorem tile71232 : Holds moveTest 71232 71264 :=
  @tile moveTest 71232 32 (by kernel_check_true)

private theorem tile71264 : Holds moveTest 71264 71296 :=
  @tile moveTest 71264 32 (by kernel_check_true)

private theorem tile71296 : Holds moveTest 71296 71328 :=
  @tile moveTest 71296 32 (by kernel_check_true)

private theorem tile71328 : Holds moveTest 71328 71360 :=
  @tile moveTest 71328 32 (by kernel_check_true)

private theorem tile71360 : Holds moveTest 71360 71392 :=
  @tile moveTest 71360 32 (by kernel_check_true)

private theorem tile71392 : Holds moveTest 71392 71424 :=
  @tile moveTest 71392 32 (by kernel_check_true)

private theorem tile71424 : Holds moveTest 71424 71456 :=
  @tile moveTest 71424 32 (by kernel_check_true)

private theorem tile71456 : Holds moveTest 71456 71488 :=
  @tile moveTest 71456 32 (by kernel_check_true)

private theorem tile71488 : Holds moveTest 71488 71520 :=
  @tile moveTest 71488 32 (by kernel_check_true)

private theorem tile71520 : Holds moveTest 71520 71552 :=
  @tile moveTest 71520 32 (by kernel_check_true)

private theorem tile71552 : Holds moveTest 71552 71584 :=
  @tile moveTest 71552 32 (by kernel_check_true)

private theorem tile71584 : Holds moveTest 71584 71616 :=
  @tile moveTest 71584 32 (by kernel_check_true)

private theorem tile71616 : Holds moveTest 71616 71648 :=
  @tile moveTest 71616 32 (by kernel_check_true)

private theorem tile71648 : Holds moveTest 71648 71680 :=
  @tile moveTest 71648 32 (by kernel_check_true)

theorem rows69632 : Holds moveTest 69632 71680 :=
  (join (join (join (join (join (join tile69632 tile69664) (join tile69696 tile69728)) (join (join tile69760 tile69792) (join tile69824 tile69856))) (join (join (join tile69888 tile69920) (join tile69952 tile69984)) (join (join tile70016 tile70048) (join tile70080 tile70112)))) (join (join (join (join tile70144 tile70176) (join tile70208 tile70240)) (join (join tile70272 tile70304) (join tile70336 tile70368))) (join (join (join tile70400 tile70432) (join tile70464 tile70496)) (join (join tile70528 tile70560) (join tile70592 tile70624))))) (join (join (join (join (join tile70656 tile70688) (join tile70720 tile70752)) (join (join tile70784 tile70816) (join tile70848 tile70880))) (join (join (join tile70912 tile70944) (join tile70976 tile71008)) (join (join tile71040 tile71072) (join tile71104 tile71136)))) (join (join (join (join tile71168 tile71200) (join tile71232 tile71264)) (join (join tile71296 tile71328) (join tile71360 tile71392))) (join (join (join tile71424 tile71456) (join tile71488 tile71520)) (join (join tile71552 tile71584) (join tile71616 tile71648))))))

end Levine.RankThreeLowData
