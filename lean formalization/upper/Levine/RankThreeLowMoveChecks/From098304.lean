import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile98304 : Holds moveTest 98304 98336 :=
  @tile moveTest 98304 32 (by kernel_check_true)

private theorem tile98336 : Holds moveTest 98336 98368 :=
  @tile moveTest 98336 32 (by kernel_check_true)

private theorem tile98368 : Holds moveTest 98368 98400 :=
  @tile moveTest 98368 32 (by kernel_check_true)

private theorem tile98400 : Holds moveTest 98400 98432 :=
  @tile moveTest 98400 32 (by kernel_check_true)

private theorem tile98432 : Holds moveTest 98432 98464 :=
  @tile moveTest 98432 32 (by kernel_check_true)

private theorem tile98464 : Holds moveTest 98464 98496 :=
  @tile moveTest 98464 32 (by kernel_check_true)

private theorem tile98496 : Holds moveTest 98496 98528 :=
  @tile moveTest 98496 32 (by kernel_check_true)

private theorem tile98528 : Holds moveTest 98528 98560 :=
  @tile moveTest 98528 32 (by kernel_check_true)

private theorem tile98560 : Holds moveTest 98560 98592 :=
  @tile moveTest 98560 32 (by kernel_check_true)

private theorem tile98592 : Holds moveTest 98592 98624 :=
  @tile moveTest 98592 32 (by kernel_check_true)

private theorem tile98624 : Holds moveTest 98624 98656 :=
  @tile moveTest 98624 32 (by kernel_check_true)

private theorem tile98656 : Holds moveTest 98656 98688 :=
  @tile moveTest 98656 32 (by kernel_check_true)

private theorem tile98688 : Holds moveTest 98688 98720 :=
  @tile moveTest 98688 32 (by kernel_check_true)

private theorem tile98720 : Holds moveTest 98720 98752 :=
  @tile moveTest 98720 32 (by kernel_check_true)

private theorem tile98752 : Holds moveTest 98752 98784 :=
  @tile moveTest 98752 32 (by kernel_check_true)

private theorem tile98784 : Holds moveTest 98784 98816 :=
  @tile moveTest 98784 32 (by kernel_check_true)

private theorem tile98816 : Holds moveTest 98816 98848 :=
  @tile moveTest 98816 32 (by kernel_check_true)

private theorem tile98848 : Holds moveTest 98848 98880 :=
  @tile moveTest 98848 32 (by kernel_check_true)

private theorem tile98880 : Holds moveTest 98880 98912 :=
  @tile moveTest 98880 32 (by kernel_check_true)

private theorem tile98912 : Holds moveTest 98912 98944 :=
  @tile moveTest 98912 32 (by kernel_check_true)

private theorem tile98944 : Holds moveTest 98944 98976 :=
  @tile moveTest 98944 32 (by kernel_check_true)

private theorem tile98976 : Holds moveTest 98976 99008 :=
  @tile moveTest 98976 32 (by kernel_check_true)

private theorem tile99008 : Holds moveTest 99008 99040 :=
  @tile moveTest 99008 32 (by kernel_check_true)

private theorem tile99040 : Holds moveTest 99040 99072 :=
  @tile moveTest 99040 32 (by kernel_check_true)

private theorem tile99072 : Holds moveTest 99072 99104 :=
  @tile moveTest 99072 32 (by kernel_check_true)

private theorem tile99104 : Holds moveTest 99104 99136 :=
  @tile moveTest 99104 32 (by kernel_check_true)

private theorem tile99136 : Holds moveTest 99136 99168 :=
  @tile moveTest 99136 32 (by kernel_check_true)

private theorem tile99168 : Holds moveTest 99168 99200 :=
  @tile moveTest 99168 32 (by kernel_check_true)

private theorem tile99200 : Holds moveTest 99200 99232 :=
  @tile moveTest 99200 32 (by kernel_check_true)

private theorem tile99232 : Holds moveTest 99232 99264 :=
  @tile moveTest 99232 32 (by kernel_check_true)

private theorem tile99264 : Holds moveTest 99264 99296 :=
  @tile moveTest 99264 32 (by kernel_check_true)

private theorem tile99296 : Holds moveTest 99296 99328 :=
  @tile moveTest 99296 32 (by kernel_check_true)

private theorem tile99328 : Holds moveTest 99328 99360 :=
  @tile moveTest 99328 32 (by kernel_check_true)

private theorem tile99360 : Holds moveTest 99360 99392 :=
  @tile moveTest 99360 32 (by kernel_check_true)

private theorem tile99392 : Holds moveTest 99392 99424 :=
  @tile moveTest 99392 32 (by kernel_check_true)

private theorem tile99424 : Holds moveTest 99424 99456 :=
  @tile moveTest 99424 32 (by kernel_check_true)

private theorem tile99456 : Holds moveTest 99456 99488 :=
  @tile moveTest 99456 32 (by kernel_check_true)

private theorem tile99488 : Holds moveTest 99488 99520 :=
  @tile moveTest 99488 32 (by kernel_check_true)

private theorem tile99520 : Holds moveTest 99520 99552 :=
  @tile moveTest 99520 32 (by kernel_check_true)

private theorem tile99552 : Holds moveTest 99552 99584 :=
  @tile moveTest 99552 32 (by kernel_check_true)

private theorem tile99584 : Holds moveTest 99584 99616 :=
  @tile moveTest 99584 32 (by kernel_check_true)

private theorem tile99616 : Holds moveTest 99616 99648 :=
  @tile moveTest 99616 32 (by kernel_check_true)

private theorem tile99648 : Holds moveTest 99648 99680 :=
  @tile moveTest 99648 32 (by kernel_check_true)

private theorem tile99680 : Holds moveTest 99680 99712 :=
  @tile moveTest 99680 32 (by kernel_check_true)

private theorem tile99712 : Holds moveTest 99712 99744 :=
  @tile moveTest 99712 32 (by kernel_check_true)

private theorem tile99744 : Holds moveTest 99744 99776 :=
  @tile moveTest 99744 32 (by kernel_check_true)

private theorem tile99776 : Holds moveTest 99776 99808 :=
  @tile moveTest 99776 32 (by kernel_check_true)

private theorem tile99808 : Holds moveTest 99808 99840 :=
  @tile moveTest 99808 32 (by kernel_check_true)

private theorem tile99840 : Holds moveTest 99840 99872 :=
  @tile moveTest 99840 32 (by kernel_check_true)

private theorem tile99872 : Holds moveTest 99872 99904 :=
  @tile moveTest 99872 32 (by kernel_check_true)

private theorem tile99904 : Holds moveTest 99904 99936 :=
  @tile moveTest 99904 32 (by kernel_check_true)

private theorem tile99936 : Holds moveTest 99936 99968 :=
  @tile moveTest 99936 32 (by kernel_check_true)

private theorem tile99968 : Holds moveTest 99968 100000 :=
  @tile moveTest 99968 32 (by kernel_check_true)

private theorem tile100000 : Holds moveTest 100000 100032 :=
  @tile moveTest 100000 32 (by kernel_check_true)

private theorem tile100032 : Holds moveTest 100032 100064 :=
  @tile moveTest 100032 32 (by kernel_check_true)

private theorem tile100064 : Holds moveTest 100064 100096 :=
  @tile moveTest 100064 32 (by kernel_check_true)

private theorem tile100096 : Holds moveTest 100096 100128 :=
  @tile moveTest 100096 32 (by kernel_check_true)

private theorem tile100128 : Holds moveTest 100128 100160 :=
  @tile moveTest 100128 32 (by kernel_check_true)

private theorem tile100160 : Holds moveTest 100160 100192 :=
  @tile moveTest 100160 32 (by kernel_check_true)

private theorem tile100192 : Holds moveTest 100192 100224 :=
  @tile moveTest 100192 32 (by kernel_check_true)

private theorem tile100224 : Holds moveTest 100224 100256 :=
  @tile moveTest 100224 32 (by kernel_check_true)

private theorem tile100256 : Holds moveTest 100256 100288 :=
  @tile moveTest 100256 32 (by kernel_check_true)

private theorem tile100288 : Holds moveTest 100288 100320 :=
  @tile moveTest 100288 32 (by kernel_check_true)

private theorem tile100320 : Holds moveTest 100320 100352 :=
  @tile moveTest 100320 32 (by kernel_check_true)

theorem rows98304 : Holds moveTest 98304 100352 :=
  (join (join (join (join (join (join tile98304 tile98336) (join tile98368 tile98400)) (join (join tile98432 tile98464) (join tile98496 tile98528))) (join (join (join tile98560 tile98592) (join tile98624 tile98656)) (join (join tile98688 tile98720) (join tile98752 tile98784)))) (join (join (join (join tile98816 tile98848) (join tile98880 tile98912)) (join (join tile98944 tile98976) (join tile99008 tile99040))) (join (join (join tile99072 tile99104) (join tile99136 tile99168)) (join (join tile99200 tile99232) (join tile99264 tile99296))))) (join (join (join (join (join tile99328 tile99360) (join tile99392 tile99424)) (join (join tile99456 tile99488) (join tile99520 tile99552))) (join (join (join tile99584 tile99616) (join tile99648 tile99680)) (join (join tile99712 tile99744) (join tile99776 tile99808)))) (join (join (join (join tile99840 tile99872) (join tile99904 tile99936)) (join (join tile99968 tile100000) (join tile100032 tile100064))) (join (join (join tile100096 tile100128) (join tile100160 tile100192)) (join (join tile100224 tile100256) (join tile100288 tile100320))))))

end Levine.RankThreeLowData
