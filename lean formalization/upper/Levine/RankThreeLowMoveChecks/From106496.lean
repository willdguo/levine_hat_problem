import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile106496 : Holds moveTest 106496 106528 :=
  @tile moveTest 106496 32 (by kernel_check_true)

private theorem tile106528 : Holds moveTest 106528 106560 :=
  @tile moveTest 106528 32 (by kernel_check_true)

private theorem tile106560 : Holds moveTest 106560 106592 :=
  @tile moveTest 106560 32 (by kernel_check_true)

private theorem tile106592 : Holds moveTest 106592 106624 :=
  @tile moveTest 106592 32 (by kernel_check_true)

private theorem tile106624 : Holds moveTest 106624 106656 :=
  @tile moveTest 106624 32 (by kernel_check_true)

private theorem tile106656 : Holds moveTest 106656 106688 :=
  @tile moveTest 106656 32 (by kernel_check_true)

private theorem tile106688 : Holds moveTest 106688 106720 :=
  @tile moveTest 106688 32 (by kernel_check_true)

private theorem tile106720 : Holds moveTest 106720 106752 :=
  @tile moveTest 106720 32 (by kernel_check_true)

private theorem tile106752 : Holds moveTest 106752 106784 :=
  @tile moveTest 106752 32 (by kernel_check_true)

private theorem tile106784 : Holds moveTest 106784 106816 :=
  @tile moveTest 106784 32 (by kernel_check_true)

private theorem tile106816 : Holds moveTest 106816 106848 :=
  @tile moveTest 106816 32 (by kernel_check_true)

private theorem tile106848 : Holds moveTest 106848 106880 :=
  @tile moveTest 106848 32 (by kernel_check_true)

private theorem tile106880 : Holds moveTest 106880 106912 :=
  @tile moveTest 106880 32 (by kernel_check_true)

private theorem tile106912 : Holds moveTest 106912 106944 :=
  @tile moveTest 106912 32 (by kernel_check_true)

private theorem tile106944 : Holds moveTest 106944 106976 :=
  @tile moveTest 106944 32 (by kernel_check_true)

private theorem tile106976 : Holds moveTest 106976 107008 :=
  @tile moveTest 106976 32 (by kernel_check_true)

private theorem tile107008 : Holds moveTest 107008 107040 :=
  @tile moveTest 107008 32 (by kernel_check_true)

private theorem tile107040 : Holds moveTest 107040 107072 :=
  @tile moveTest 107040 32 (by kernel_check_true)

private theorem tile107072 : Holds moveTest 107072 107104 :=
  @tile moveTest 107072 32 (by kernel_check_true)

private theorem tile107104 : Holds moveTest 107104 107136 :=
  @tile moveTest 107104 32 (by kernel_check_true)

private theorem tile107136 : Holds moveTest 107136 107168 :=
  @tile moveTest 107136 32 (by kernel_check_true)

private theorem tile107168 : Holds moveTest 107168 107200 :=
  @tile moveTest 107168 32 (by kernel_check_true)

private theorem tile107200 : Holds moveTest 107200 107232 :=
  @tile moveTest 107200 32 (by kernel_check_true)

private theorem tile107232 : Holds moveTest 107232 107264 :=
  @tile moveTest 107232 32 (by kernel_check_true)

private theorem tile107264 : Holds moveTest 107264 107296 :=
  @tile moveTest 107264 32 (by kernel_check_true)

private theorem tile107296 : Holds moveTest 107296 107328 :=
  @tile moveTest 107296 32 (by kernel_check_true)

private theorem tile107328 : Holds moveTest 107328 107360 :=
  @tile moveTest 107328 32 (by kernel_check_true)

private theorem tile107360 : Holds moveTest 107360 107392 :=
  @tile moveTest 107360 32 (by kernel_check_true)

private theorem tile107392 : Holds moveTest 107392 107424 :=
  @tile moveTest 107392 32 (by kernel_check_true)

private theorem tile107424 : Holds moveTest 107424 107456 :=
  @tile moveTest 107424 32 (by kernel_check_true)

private theorem tile107456 : Holds moveTest 107456 107488 :=
  @tile moveTest 107456 32 (by kernel_check_true)

private theorem tile107488 : Holds moveTest 107488 107520 :=
  @tile moveTest 107488 32 (by kernel_check_true)

private theorem tile107520 : Holds moveTest 107520 107552 :=
  @tile moveTest 107520 32 (by kernel_check_true)

private theorem tile107552 : Holds moveTest 107552 107584 :=
  @tile moveTest 107552 32 (by kernel_check_true)

private theorem tile107584 : Holds moveTest 107584 107616 :=
  @tile moveTest 107584 32 (by kernel_check_true)

private theorem tile107616 : Holds moveTest 107616 107648 :=
  @tile moveTest 107616 32 (by kernel_check_true)

private theorem tile107648 : Holds moveTest 107648 107680 :=
  @tile moveTest 107648 32 (by kernel_check_true)

private theorem tile107680 : Holds moveTest 107680 107712 :=
  @tile moveTest 107680 32 (by kernel_check_true)

private theorem tile107712 : Holds moveTest 107712 107744 :=
  @tile moveTest 107712 32 (by kernel_check_true)

private theorem tile107744 : Holds moveTest 107744 107776 :=
  @tile moveTest 107744 32 (by kernel_check_true)

private theorem tile107776 : Holds moveTest 107776 107808 :=
  @tile moveTest 107776 32 (by kernel_check_true)

private theorem tile107808 : Holds moveTest 107808 107840 :=
  @tile moveTest 107808 32 (by kernel_check_true)

private theorem tile107840 : Holds moveTest 107840 107872 :=
  @tile moveTest 107840 32 (by kernel_check_true)

private theorem tile107872 : Holds moveTest 107872 107904 :=
  @tile moveTest 107872 32 (by kernel_check_true)

private theorem tile107904 : Holds moveTest 107904 107936 :=
  @tile moveTest 107904 32 (by kernel_check_true)

private theorem tile107936 : Holds moveTest 107936 107968 :=
  @tile moveTest 107936 32 (by kernel_check_true)

private theorem tile107968 : Holds moveTest 107968 108000 :=
  @tile moveTest 107968 32 (by kernel_check_true)

private theorem tile108000 : Holds moveTest 108000 108032 :=
  @tile moveTest 108000 32 (by kernel_check_true)

private theorem tile108032 : Holds moveTest 108032 108064 :=
  @tile moveTest 108032 32 (by kernel_check_true)

private theorem tile108064 : Holds moveTest 108064 108096 :=
  @tile moveTest 108064 32 (by kernel_check_true)

private theorem tile108096 : Holds moveTest 108096 108128 :=
  @tile moveTest 108096 32 (by kernel_check_true)

private theorem tile108128 : Holds moveTest 108128 108160 :=
  @tile moveTest 108128 32 (by kernel_check_true)

private theorem tile108160 : Holds moveTest 108160 108192 :=
  @tile moveTest 108160 32 (by kernel_check_true)

private theorem tile108192 : Holds moveTest 108192 108224 :=
  @tile moveTest 108192 32 (by kernel_check_true)

private theorem tile108224 : Holds moveTest 108224 108256 :=
  @tile moveTest 108224 32 (by kernel_check_true)

private theorem tile108256 : Holds moveTest 108256 108288 :=
  @tile moveTest 108256 32 (by kernel_check_true)

private theorem tile108288 : Holds moveTest 108288 108320 :=
  @tile moveTest 108288 32 (by kernel_check_true)

private theorem tile108320 : Holds moveTest 108320 108352 :=
  @tile moveTest 108320 32 (by kernel_check_true)

private theorem tile108352 : Holds moveTest 108352 108384 :=
  @tile moveTest 108352 32 (by kernel_check_true)

private theorem tile108384 : Holds moveTest 108384 108416 :=
  @tile moveTest 108384 32 (by kernel_check_true)

private theorem tile108416 : Holds moveTest 108416 108448 :=
  @tile moveTest 108416 32 (by kernel_check_true)

private theorem tile108448 : Holds moveTest 108448 108480 :=
  @tile moveTest 108448 32 (by kernel_check_true)

private theorem tile108480 : Holds moveTest 108480 108512 :=
  @tile moveTest 108480 32 (by kernel_check_true)

private theorem tile108512 : Holds moveTest 108512 108544 :=
  @tile moveTest 108512 32 (by kernel_check_true)

theorem rows106496 : Holds moveTest 106496 108544 :=
  (join (join (join (join (join (join tile106496 tile106528) (join tile106560 tile106592)) (join (join tile106624 tile106656) (join tile106688 tile106720))) (join (join (join tile106752 tile106784) (join tile106816 tile106848)) (join (join tile106880 tile106912) (join tile106944 tile106976)))) (join (join (join (join tile107008 tile107040) (join tile107072 tile107104)) (join (join tile107136 tile107168) (join tile107200 tile107232))) (join (join (join tile107264 tile107296) (join tile107328 tile107360)) (join (join tile107392 tile107424) (join tile107456 tile107488))))) (join (join (join (join (join tile107520 tile107552) (join tile107584 tile107616)) (join (join tile107648 tile107680) (join tile107712 tile107744))) (join (join (join tile107776 tile107808) (join tile107840 tile107872)) (join (join tile107904 tile107936) (join tile107968 tile108000)))) (join (join (join (join tile108032 tile108064) (join tile108096 tile108128)) (join (join tile108160 tile108192) (join tile108224 tile108256))) (join (join (join tile108288 tile108320) (join tile108352 tile108384)) (join (join tile108416 tile108448) (join tile108480 tile108512))))))

end Levine.RankThreeLowData
