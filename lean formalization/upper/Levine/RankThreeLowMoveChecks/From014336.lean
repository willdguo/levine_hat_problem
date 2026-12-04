import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile14336 : Holds moveTest 14336 14368 :=
  @tile moveTest 14336 32 (by kernel_check_true)

private theorem tile14368 : Holds moveTest 14368 14400 :=
  @tile moveTest 14368 32 (by kernel_check_true)

private theorem tile14400 : Holds moveTest 14400 14432 :=
  @tile moveTest 14400 32 (by kernel_check_true)

private theorem tile14432 : Holds moveTest 14432 14464 :=
  @tile moveTest 14432 32 (by kernel_check_true)

private theorem tile14464 : Holds moveTest 14464 14496 :=
  @tile moveTest 14464 32 (by kernel_check_true)

private theorem tile14496 : Holds moveTest 14496 14528 :=
  @tile moveTest 14496 32 (by kernel_check_true)

private theorem tile14528 : Holds moveTest 14528 14560 :=
  @tile moveTest 14528 32 (by kernel_check_true)

private theorem tile14560 : Holds moveTest 14560 14592 :=
  @tile moveTest 14560 32 (by kernel_check_true)

private theorem tile14592 : Holds moveTest 14592 14624 :=
  @tile moveTest 14592 32 (by kernel_check_true)

private theorem tile14624 : Holds moveTest 14624 14656 :=
  @tile moveTest 14624 32 (by kernel_check_true)

private theorem tile14656 : Holds moveTest 14656 14688 :=
  @tile moveTest 14656 32 (by kernel_check_true)

private theorem tile14688 : Holds moveTest 14688 14720 :=
  @tile moveTest 14688 32 (by kernel_check_true)

private theorem tile14720 : Holds moveTest 14720 14752 :=
  @tile moveTest 14720 32 (by kernel_check_true)

private theorem tile14752 : Holds moveTest 14752 14784 :=
  @tile moveTest 14752 32 (by kernel_check_true)

private theorem tile14784 : Holds moveTest 14784 14816 :=
  @tile moveTest 14784 32 (by kernel_check_true)

private theorem tile14816 : Holds moveTest 14816 14848 :=
  @tile moveTest 14816 32 (by kernel_check_true)

private theorem tile14848 : Holds moveTest 14848 14880 :=
  @tile moveTest 14848 32 (by kernel_check_true)

private theorem tile14880 : Holds moveTest 14880 14912 :=
  @tile moveTest 14880 32 (by kernel_check_true)

private theorem tile14912 : Holds moveTest 14912 14944 :=
  @tile moveTest 14912 32 (by kernel_check_true)

private theorem tile14944 : Holds moveTest 14944 14976 :=
  @tile moveTest 14944 32 (by kernel_check_true)

private theorem tile14976 : Holds moveTest 14976 15008 :=
  @tile moveTest 14976 32 (by kernel_check_true)

private theorem tile15008 : Holds moveTest 15008 15040 :=
  @tile moveTest 15008 32 (by kernel_check_true)

private theorem tile15040 : Holds moveTest 15040 15072 :=
  @tile moveTest 15040 32 (by kernel_check_true)

private theorem tile15072 : Holds moveTest 15072 15104 :=
  @tile moveTest 15072 32 (by kernel_check_true)

private theorem tile15104 : Holds moveTest 15104 15136 :=
  @tile moveTest 15104 32 (by kernel_check_true)

private theorem tile15136 : Holds moveTest 15136 15168 :=
  @tile moveTest 15136 32 (by kernel_check_true)

private theorem tile15168 : Holds moveTest 15168 15200 :=
  @tile moveTest 15168 32 (by kernel_check_true)

private theorem tile15200 : Holds moveTest 15200 15232 :=
  @tile moveTest 15200 32 (by kernel_check_true)

private theorem tile15232 : Holds moveTest 15232 15264 :=
  @tile moveTest 15232 32 (by kernel_check_true)

private theorem tile15264 : Holds moveTest 15264 15296 :=
  @tile moveTest 15264 32 (by kernel_check_true)

private theorem tile15296 : Holds moveTest 15296 15328 :=
  @tile moveTest 15296 32 (by kernel_check_true)

private theorem tile15328 : Holds moveTest 15328 15360 :=
  @tile moveTest 15328 32 (by kernel_check_true)

private theorem tile15360 : Holds moveTest 15360 15392 :=
  @tile moveTest 15360 32 (by kernel_check_true)

private theorem tile15392 : Holds moveTest 15392 15424 :=
  @tile moveTest 15392 32 (by kernel_check_true)

private theorem tile15424 : Holds moveTest 15424 15456 :=
  @tile moveTest 15424 32 (by kernel_check_true)

private theorem tile15456 : Holds moveTest 15456 15488 :=
  @tile moveTest 15456 32 (by kernel_check_true)

private theorem tile15488 : Holds moveTest 15488 15520 :=
  @tile moveTest 15488 32 (by kernel_check_true)

private theorem tile15520 : Holds moveTest 15520 15552 :=
  @tile moveTest 15520 32 (by kernel_check_true)

private theorem tile15552 : Holds moveTest 15552 15584 :=
  @tile moveTest 15552 32 (by kernel_check_true)

private theorem tile15584 : Holds moveTest 15584 15616 :=
  @tile moveTest 15584 32 (by kernel_check_true)

private theorem tile15616 : Holds moveTest 15616 15648 :=
  @tile moveTest 15616 32 (by kernel_check_true)

private theorem tile15648 : Holds moveTest 15648 15680 :=
  @tile moveTest 15648 32 (by kernel_check_true)

private theorem tile15680 : Holds moveTest 15680 15712 :=
  @tile moveTest 15680 32 (by kernel_check_true)

private theorem tile15712 : Holds moveTest 15712 15744 :=
  @tile moveTest 15712 32 (by kernel_check_true)

private theorem tile15744 : Holds moveTest 15744 15776 :=
  @tile moveTest 15744 32 (by kernel_check_true)

private theorem tile15776 : Holds moveTest 15776 15808 :=
  @tile moveTest 15776 32 (by kernel_check_true)

private theorem tile15808 : Holds moveTest 15808 15840 :=
  @tile moveTest 15808 32 (by kernel_check_true)

private theorem tile15840 : Holds moveTest 15840 15872 :=
  @tile moveTest 15840 32 (by kernel_check_true)

private theorem tile15872 : Holds moveTest 15872 15904 :=
  @tile moveTest 15872 32 (by kernel_check_true)

private theorem tile15904 : Holds moveTest 15904 15936 :=
  @tile moveTest 15904 32 (by kernel_check_true)

private theorem tile15936 : Holds moveTest 15936 15968 :=
  @tile moveTest 15936 32 (by kernel_check_true)

private theorem tile15968 : Holds moveTest 15968 16000 :=
  @tile moveTest 15968 32 (by kernel_check_true)

private theorem tile16000 : Holds moveTest 16000 16032 :=
  @tile moveTest 16000 32 (by kernel_check_true)

private theorem tile16032 : Holds moveTest 16032 16064 :=
  @tile moveTest 16032 32 (by kernel_check_true)

private theorem tile16064 : Holds moveTest 16064 16096 :=
  @tile moveTest 16064 32 (by kernel_check_true)

private theorem tile16096 : Holds moveTest 16096 16128 :=
  @tile moveTest 16096 32 (by kernel_check_true)

private theorem tile16128 : Holds moveTest 16128 16160 :=
  @tile moveTest 16128 32 (by kernel_check_true)

private theorem tile16160 : Holds moveTest 16160 16192 :=
  @tile moveTest 16160 32 (by kernel_check_true)

private theorem tile16192 : Holds moveTest 16192 16224 :=
  @tile moveTest 16192 32 (by kernel_check_true)

private theorem tile16224 : Holds moveTest 16224 16256 :=
  @tile moveTest 16224 32 (by kernel_check_true)

private theorem tile16256 : Holds moveTest 16256 16288 :=
  @tile moveTest 16256 32 (by kernel_check_true)

private theorem tile16288 : Holds moveTest 16288 16320 :=
  @tile moveTest 16288 32 (by kernel_check_true)

private theorem tile16320 : Holds moveTest 16320 16352 :=
  @tile moveTest 16320 32 (by kernel_check_true)

private theorem tile16352 : Holds moveTest 16352 16384 :=
  @tile moveTest 16352 32 (by kernel_check_true)

theorem rows14336 : Holds moveTest 14336 16384 :=
  (join (join (join (join (join (join tile14336 tile14368) (join tile14400 tile14432)) (join (join tile14464 tile14496) (join tile14528 tile14560))) (join (join (join tile14592 tile14624) (join tile14656 tile14688)) (join (join tile14720 tile14752) (join tile14784 tile14816)))) (join (join (join (join tile14848 tile14880) (join tile14912 tile14944)) (join (join tile14976 tile15008) (join tile15040 tile15072))) (join (join (join tile15104 tile15136) (join tile15168 tile15200)) (join (join tile15232 tile15264) (join tile15296 tile15328))))) (join (join (join (join (join tile15360 tile15392) (join tile15424 tile15456)) (join (join tile15488 tile15520) (join tile15552 tile15584))) (join (join (join tile15616 tile15648) (join tile15680 tile15712)) (join (join tile15744 tile15776) (join tile15808 tile15840)))) (join (join (join (join tile15872 tile15904) (join tile15936 tile15968)) (join (join tile16000 tile16032) (join tile16064 tile16096))) (join (join (join tile16128 tile16160) (join tile16192 tile16224)) (join (join tile16256 tile16288) (join tile16320 tile16352))))))

end Levine.RankThreeLowData
