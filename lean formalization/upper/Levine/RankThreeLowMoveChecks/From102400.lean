import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile102400 : Holds moveTest 102400 102432 :=
  @tile moveTest 102400 32 (by kernel_check_true)

private theorem tile102432 : Holds moveTest 102432 102464 :=
  @tile moveTest 102432 32 (by kernel_check_true)

private theorem tile102464 : Holds moveTest 102464 102496 :=
  @tile moveTest 102464 32 (by kernel_check_true)

private theorem tile102496 : Holds moveTest 102496 102528 :=
  @tile moveTest 102496 32 (by kernel_check_true)

private theorem tile102528 : Holds moveTest 102528 102560 :=
  @tile moveTest 102528 32 (by kernel_check_true)

private theorem tile102560 : Holds moveTest 102560 102592 :=
  @tile moveTest 102560 32 (by kernel_check_true)

private theorem tile102592 : Holds moveTest 102592 102624 :=
  @tile moveTest 102592 32 (by kernel_check_true)

private theorem tile102624 : Holds moveTest 102624 102656 :=
  @tile moveTest 102624 32 (by kernel_check_true)

private theorem tile102656 : Holds moveTest 102656 102688 :=
  @tile moveTest 102656 32 (by kernel_check_true)

private theorem tile102688 : Holds moveTest 102688 102720 :=
  @tile moveTest 102688 32 (by kernel_check_true)

private theorem tile102720 : Holds moveTest 102720 102752 :=
  @tile moveTest 102720 32 (by kernel_check_true)

private theorem tile102752 : Holds moveTest 102752 102784 :=
  @tile moveTest 102752 32 (by kernel_check_true)

private theorem tile102784 : Holds moveTest 102784 102816 :=
  @tile moveTest 102784 32 (by kernel_check_true)

private theorem tile102816 : Holds moveTest 102816 102848 :=
  @tile moveTest 102816 32 (by kernel_check_true)

private theorem tile102848 : Holds moveTest 102848 102880 :=
  @tile moveTest 102848 32 (by kernel_check_true)

private theorem tile102880 : Holds moveTest 102880 102912 :=
  @tile moveTest 102880 32 (by kernel_check_true)

private theorem tile102912 : Holds moveTest 102912 102944 :=
  @tile moveTest 102912 32 (by kernel_check_true)

private theorem tile102944 : Holds moveTest 102944 102976 :=
  @tile moveTest 102944 32 (by kernel_check_true)

private theorem tile102976 : Holds moveTest 102976 103008 :=
  @tile moveTest 102976 32 (by kernel_check_true)

private theorem tile103008 : Holds moveTest 103008 103040 :=
  @tile moveTest 103008 32 (by kernel_check_true)

private theorem tile103040 : Holds moveTest 103040 103072 :=
  @tile moveTest 103040 32 (by kernel_check_true)

private theorem tile103072 : Holds moveTest 103072 103104 :=
  @tile moveTest 103072 32 (by kernel_check_true)

private theorem tile103104 : Holds moveTest 103104 103136 :=
  @tile moveTest 103104 32 (by kernel_check_true)

private theorem tile103136 : Holds moveTest 103136 103168 :=
  @tile moveTest 103136 32 (by kernel_check_true)

private theorem tile103168 : Holds moveTest 103168 103200 :=
  @tile moveTest 103168 32 (by kernel_check_true)

private theorem tile103200 : Holds moveTest 103200 103232 :=
  @tile moveTest 103200 32 (by kernel_check_true)

private theorem tile103232 : Holds moveTest 103232 103264 :=
  @tile moveTest 103232 32 (by kernel_check_true)

private theorem tile103264 : Holds moveTest 103264 103296 :=
  @tile moveTest 103264 32 (by kernel_check_true)

private theorem tile103296 : Holds moveTest 103296 103328 :=
  @tile moveTest 103296 32 (by kernel_check_true)

private theorem tile103328 : Holds moveTest 103328 103360 :=
  @tile moveTest 103328 32 (by kernel_check_true)

private theorem tile103360 : Holds moveTest 103360 103392 :=
  @tile moveTest 103360 32 (by kernel_check_true)

private theorem tile103392 : Holds moveTest 103392 103424 :=
  @tile moveTest 103392 32 (by kernel_check_true)

private theorem tile103424 : Holds moveTest 103424 103456 :=
  @tile moveTest 103424 32 (by kernel_check_true)

private theorem tile103456 : Holds moveTest 103456 103488 :=
  @tile moveTest 103456 32 (by kernel_check_true)

private theorem tile103488 : Holds moveTest 103488 103520 :=
  @tile moveTest 103488 32 (by kernel_check_true)

private theorem tile103520 : Holds moveTest 103520 103552 :=
  @tile moveTest 103520 32 (by kernel_check_true)

private theorem tile103552 : Holds moveTest 103552 103584 :=
  @tile moveTest 103552 32 (by kernel_check_true)

private theorem tile103584 : Holds moveTest 103584 103616 :=
  @tile moveTest 103584 32 (by kernel_check_true)

private theorem tile103616 : Holds moveTest 103616 103648 :=
  @tile moveTest 103616 32 (by kernel_check_true)

private theorem tile103648 : Holds moveTest 103648 103680 :=
  @tile moveTest 103648 32 (by kernel_check_true)

private theorem tile103680 : Holds moveTest 103680 103712 :=
  @tile moveTest 103680 32 (by kernel_check_true)

private theorem tile103712 : Holds moveTest 103712 103744 :=
  @tile moveTest 103712 32 (by kernel_check_true)

private theorem tile103744 : Holds moveTest 103744 103776 :=
  @tile moveTest 103744 32 (by kernel_check_true)

private theorem tile103776 : Holds moveTest 103776 103808 :=
  @tile moveTest 103776 32 (by kernel_check_true)

private theorem tile103808 : Holds moveTest 103808 103840 :=
  @tile moveTest 103808 32 (by kernel_check_true)

private theorem tile103840 : Holds moveTest 103840 103872 :=
  @tile moveTest 103840 32 (by kernel_check_true)

private theorem tile103872 : Holds moveTest 103872 103904 :=
  @tile moveTest 103872 32 (by kernel_check_true)

private theorem tile103904 : Holds moveTest 103904 103936 :=
  @tile moveTest 103904 32 (by kernel_check_true)

private theorem tile103936 : Holds moveTest 103936 103968 :=
  @tile moveTest 103936 32 (by kernel_check_true)

private theorem tile103968 : Holds moveTest 103968 104000 :=
  @tile moveTest 103968 32 (by kernel_check_true)

private theorem tile104000 : Holds moveTest 104000 104032 :=
  @tile moveTest 104000 32 (by kernel_check_true)

private theorem tile104032 : Holds moveTest 104032 104064 :=
  @tile moveTest 104032 32 (by kernel_check_true)

private theorem tile104064 : Holds moveTest 104064 104096 :=
  @tile moveTest 104064 32 (by kernel_check_true)

private theorem tile104096 : Holds moveTest 104096 104128 :=
  @tile moveTest 104096 32 (by kernel_check_true)

private theorem tile104128 : Holds moveTest 104128 104160 :=
  @tile moveTest 104128 32 (by kernel_check_true)

private theorem tile104160 : Holds moveTest 104160 104192 :=
  @tile moveTest 104160 32 (by kernel_check_true)

private theorem tile104192 : Holds moveTest 104192 104224 :=
  @tile moveTest 104192 32 (by kernel_check_true)

private theorem tile104224 : Holds moveTest 104224 104256 :=
  @tile moveTest 104224 32 (by kernel_check_true)

private theorem tile104256 : Holds moveTest 104256 104288 :=
  @tile moveTest 104256 32 (by kernel_check_true)

private theorem tile104288 : Holds moveTest 104288 104320 :=
  @tile moveTest 104288 32 (by kernel_check_true)

private theorem tile104320 : Holds moveTest 104320 104352 :=
  @tile moveTest 104320 32 (by kernel_check_true)

private theorem tile104352 : Holds moveTest 104352 104384 :=
  @tile moveTest 104352 32 (by kernel_check_true)

private theorem tile104384 : Holds moveTest 104384 104416 :=
  @tile moveTest 104384 32 (by kernel_check_true)

private theorem tile104416 : Holds moveTest 104416 104448 :=
  @tile moveTest 104416 32 (by kernel_check_true)

theorem rows102400 : Holds moveTest 102400 104448 :=
  (join (join (join (join (join (join tile102400 tile102432) (join tile102464 tile102496)) (join (join tile102528 tile102560) (join tile102592 tile102624))) (join (join (join tile102656 tile102688) (join tile102720 tile102752)) (join (join tile102784 tile102816) (join tile102848 tile102880)))) (join (join (join (join tile102912 tile102944) (join tile102976 tile103008)) (join (join tile103040 tile103072) (join tile103104 tile103136))) (join (join (join tile103168 tile103200) (join tile103232 tile103264)) (join (join tile103296 tile103328) (join tile103360 tile103392))))) (join (join (join (join (join tile103424 tile103456) (join tile103488 tile103520)) (join (join tile103552 tile103584) (join tile103616 tile103648))) (join (join (join tile103680 tile103712) (join tile103744 tile103776)) (join (join tile103808 tile103840) (join tile103872 tile103904)))) (join (join (join (join tile103936 tile103968) (join tile104000 tile104032)) (join (join tile104064 tile104096) (join tile104128 tile104160))) (join (join (join tile104192 tile104224) (join tile104256 tile104288)) (join (join tile104320 tile104352) (join tile104384 tile104416))))))

end Levine.RankThreeLowData
