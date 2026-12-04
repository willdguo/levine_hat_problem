import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile90112 : Holds moveTest 90112 90144 :=
  @tile moveTest 90112 32 (by kernel_check_true)

private theorem tile90144 : Holds moveTest 90144 90176 :=
  @tile moveTest 90144 32 (by kernel_check_true)

private theorem tile90176 : Holds moveTest 90176 90208 :=
  @tile moveTest 90176 32 (by kernel_check_true)

private theorem tile90208 : Holds moveTest 90208 90240 :=
  @tile moveTest 90208 32 (by kernel_check_true)

private theorem tile90240 : Holds moveTest 90240 90272 :=
  @tile moveTest 90240 32 (by kernel_check_true)

private theorem tile90272 : Holds moveTest 90272 90304 :=
  @tile moveTest 90272 32 (by kernel_check_true)

private theorem tile90304 : Holds moveTest 90304 90336 :=
  @tile moveTest 90304 32 (by kernel_check_true)

private theorem tile90336 : Holds moveTest 90336 90368 :=
  @tile moveTest 90336 32 (by kernel_check_true)

private theorem tile90368 : Holds moveTest 90368 90400 :=
  @tile moveTest 90368 32 (by kernel_check_true)

private theorem tile90400 : Holds moveTest 90400 90432 :=
  @tile moveTest 90400 32 (by kernel_check_true)

private theorem tile90432 : Holds moveTest 90432 90464 :=
  @tile moveTest 90432 32 (by kernel_check_true)

private theorem tile90464 : Holds moveTest 90464 90496 :=
  @tile moveTest 90464 32 (by kernel_check_true)

private theorem tile90496 : Holds moveTest 90496 90528 :=
  @tile moveTest 90496 32 (by kernel_check_true)

private theorem tile90528 : Holds moveTest 90528 90560 :=
  @tile moveTest 90528 32 (by kernel_check_true)

private theorem tile90560 : Holds moveTest 90560 90592 :=
  @tile moveTest 90560 32 (by kernel_check_true)

private theorem tile90592 : Holds moveTest 90592 90624 :=
  @tile moveTest 90592 32 (by kernel_check_true)

private theorem tile90624 : Holds moveTest 90624 90656 :=
  @tile moveTest 90624 32 (by kernel_check_true)

private theorem tile90656 : Holds moveTest 90656 90688 :=
  @tile moveTest 90656 32 (by kernel_check_true)

private theorem tile90688 : Holds moveTest 90688 90720 :=
  @tile moveTest 90688 32 (by kernel_check_true)

private theorem tile90720 : Holds moveTest 90720 90752 :=
  @tile moveTest 90720 32 (by kernel_check_true)

private theorem tile90752 : Holds moveTest 90752 90784 :=
  @tile moveTest 90752 32 (by kernel_check_true)

private theorem tile90784 : Holds moveTest 90784 90816 :=
  @tile moveTest 90784 32 (by kernel_check_true)

private theorem tile90816 : Holds moveTest 90816 90848 :=
  @tile moveTest 90816 32 (by kernel_check_true)

private theorem tile90848 : Holds moveTest 90848 90880 :=
  @tile moveTest 90848 32 (by kernel_check_true)

private theorem tile90880 : Holds moveTest 90880 90912 :=
  @tile moveTest 90880 32 (by kernel_check_true)

private theorem tile90912 : Holds moveTest 90912 90944 :=
  @tile moveTest 90912 32 (by kernel_check_true)

private theorem tile90944 : Holds moveTest 90944 90976 :=
  @tile moveTest 90944 32 (by kernel_check_true)

private theorem tile90976 : Holds moveTest 90976 91008 :=
  @tile moveTest 90976 32 (by kernel_check_true)

private theorem tile91008 : Holds moveTest 91008 91040 :=
  @tile moveTest 91008 32 (by kernel_check_true)

private theorem tile91040 : Holds moveTest 91040 91072 :=
  @tile moveTest 91040 32 (by kernel_check_true)

private theorem tile91072 : Holds moveTest 91072 91104 :=
  @tile moveTest 91072 32 (by kernel_check_true)

private theorem tile91104 : Holds moveTest 91104 91136 :=
  @tile moveTest 91104 32 (by kernel_check_true)

private theorem tile91136 : Holds moveTest 91136 91168 :=
  @tile moveTest 91136 32 (by kernel_check_true)

private theorem tile91168 : Holds moveTest 91168 91200 :=
  @tile moveTest 91168 32 (by kernel_check_true)

private theorem tile91200 : Holds moveTest 91200 91232 :=
  @tile moveTest 91200 32 (by kernel_check_true)

private theorem tile91232 : Holds moveTest 91232 91264 :=
  @tile moveTest 91232 32 (by kernel_check_true)

private theorem tile91264 : Holds moveTest 91264 91296 :=
  @tile moveTest 91264 32 (by kernel_check_true)

private theorem tile91296 : Holds moveTest 91296 91328 :=
  @tile moveTest 91296 32 (by kernel_check_true)

private theorem tile91328 : Holds moveTest 91328 91360 :=
  @tile moveTest 91328 32 (by kernel_check_true)

private theorem tile91360 : Holds moveTest 91360 91392 :=
  @tile moveTest 91360 32 (by kernel_check_true)

private theorem tile91392 : Holds moveTest 91392 91424 :=
  @tile moveTest 91392 32 (by kernel_check_true)

private theorem tile91424 : Holds moveTest 91424 91456 :=
  @tile moveTest 91424 32 (by kernel_check_true)

private theorem tile91456 : Holds moveTest 91456 91488 :=
  @tile moveTest 91456 32 (by kernel_check_true)

private theorem tile91488 : Holds moveTest 91488 91520 :=
  @tile moveTest 91488 32 (by kernel_check_true)

private theorem tile91520 : Holds moveTest 91520 91552 :=
  @tile moveTest 91520 32 (by kernel_check_true)

private theorem tile91552 : Holds moveTest 91552 91584 :=
  @tile moveTest 91552 32 (by kernel_check_true)

private theorem tile91584 : Holds moveTest 91584 91616 :=
  @tile moveTest 91584 32 (by kernel_check_true)

private theorem tile91616 : Holds moveTest 91616 91648 :=
  @tile moveTest 91616 32 (by kernel_check_true)

private theorem tile91648 : Holds moveTest 91648 91680 :=
  @tile moveTest 91648 32 (by kernel_check_true)

private theorem tile91680 : Holds moveTest 91680 91712 :=
  @tile moveTest 91680 32 (by kernel_check_true)

private theorem tile91712 : Holds moveTest 91712 91744 :=
  @tile moveTest 91712 32 (by kernel_check_true)

private theorem tile91744 : Holds moveTest 91744 91776 :=
  @tile moveTest 91744 32 (by kernel_check_true)

private theorem tile91776 : Holds moveTest 91776 91808 :=
  @tile moveTest 91776 32 (by kernel_check_true)

private theorem tile91808 : Holds moveTest 91808 91840 :=
  @tile moveTest 91808 32 (by kernel_check_true)

private theorem tile91840 : Holds moveTest 91840 91872 :=
  @tile moveTest 91840 32 (by kernel_check_true)

private theorem tile91872 : Holds moveTest 91872 91904 :=
  @tile moveTest 91872 32 (by kernel_check_true)

private theorem tile91904 : Holds moveTest 91904 91936 :=
  @tile moveTest 91904 32 (by kernel_check_true)

private theorem tile91936 : Holds moveTest 91936 91968 :=
  @tile moveTest 91936 32 (by kernel_check_true)

private theorem tile91968 : Holds moveTest 91968 92000 :=
  @tile moveTest 91968 32 (by kernel_check_true)

private theorem tile92000 : Holds moveTest 92000 92032 :=
  @tile moveTest 92000 32 (by kernel_check_true)

private theorem tile92032 : Holds moveTest 92032 92064 :=
  @tile moveTest 92032 32 (by kernel_check_true)

private theorem tile92064 : Holds moveTest 92064 92096 :=
  @tile moveTest 92064 32 (by kernel_check_true)

private theorem tile92096 : Holds moveTest 92096 92128 :=
  @tile moveTest 92096 32 (by kernel_check_true)

private theorem tile92128 : Holds moveTest 92128 92160 :=
  @tile moveTest 92128 32 (by kernel_check_true)

theorem rows90112 : Holds moveTest 90112 92160 :=
  (join (join (join (join (join (join tile90112 tile90144) (join tile90176 tile90208)) (join (join tile90240 tile90272) (join tile90304 tile90336))) (join (join (join tile90368 tile90400) (join tile90432 tile90464)) (join (join tile90496 tile90528) (join tile90560 tile90592)))) (join (join (join (join tile90624 tile90656) (join tile90688 tile90720)) (join (join tile90752 tile90784) (join tile90816 tile90848))) (join (join (join tile90880 tile90912) (join tile90944 tile90976)) (join (join tile91008 tile91040) (join tile91072 tile91104))))) (join (join (join (join (join tile91136 tile91168) (join tile91200 tile91232)) (join (join tile91264 tile91296) (join tile91328 tile91360))) (join (join (join tile91392 tile91424) (join tile91456 tile91488)) (join (join tile91520 tile91552) (join tile91584 tile91616)))) (join (join (join (join tile91648 tile91680) (join tile91712 tile91744)) (join (join tile91776 tile91808) (join tile91840 tile91872))) (join (join (join tile91904 tile91936) (join tile91968 tile92000)) (join (join tile92032 tile92064) (join tile92096 tile92128))))))

end Levine.RankThreeLowData
