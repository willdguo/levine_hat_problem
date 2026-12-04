import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile30720 : Holds moveTest 30720 30752 :=
  @tile moveTest 30720 32 (by kernel_check_true)

private theorem tile30752 : Holds moveTest 30752 30784 :=
  @tile moveTest 30752 32 (by kernel_check_true)

private theorem tile30784 : Holds moveTest 30784 30816 :=
  @tile moveTest 30784 32 (by kernel_check_true)

private theorem tile30816 : Holds moveTest 30816 30848 :=
  @tile moveTest 30816 32 (by kernel_check_true)

private theorem tile30848 : Holds moveTest 30848 30880 :=
  @tile moveTest 30848 32 (by kernel_check_true)

private theorem tile30880 : Holds moveTest 30880 30912 :=
  @tile moveTest 30880 32 (by kernel_check_true)

private theorem tile30912 : Holds moveTest 30912 30944 :=
  @tile moveTest 30912 32 (by kernel_check_true)

private theorem tile30944 : Holds moveTest 30944 30976 :=
  @tile moveTest 30944 32 (by kernel_check_true)

private theorem tile30976 : Holds moveTest 30976 31008 :=
  @tile moveTest 30976 32 (by kernel_check_true)

private theorem tile31008 : Holds moveTest 31008 31040 :=
  @tile moveTest 31008 32 (by kernel_check_true)

private theorem tile31040 : Holds moveTest 31040 31072 :=
  @tile moveTest 31040 32 (by kernel_check_true)

private theorem tile31072 : Holds moveTest 31072 31104 :=
  @tile moveTest 31072 32 (by kernel_check_true)

private theorem tile31104 : Holds moveTest 31104 31136 :=
  @tile moveTest 31104 32 (by kernel_check_true)

private theorem tile31136 : Holds moveTest 31136 31168 :=
  @tile moveTest 31136 32 (by kernel_check_true)

private theorem tile31168 : Holds moveTest 31168 31200 :=
  @tile moveTest 31168 32 (by kernel_check_true)

private theorem tile31200 : Holds moveTest 31200 31232 :=
  @tile moveTest 31200 32 (by kernel_check_true)

private theorem tile31232 : Holds moveTest 31232 31264 :=
  @tile moveTest 31232 32 (by kernel_check_true)

private theorem tile31264 : Holds moveTest 31264 31296 :=
  @tile moveTest 31264 32 (by kernel_check_true)

private theorem tile31296 : Holds moveTest 31296 31328 :=
  @tile moveTest 31296 32 (by kernel_check_true)

private theorem tile31328 : Holds moveTest 31328 31360 :=
  @tile moveTest 31328 32 (by kernel_check_true)

private theorem tile31360 : Holds moveTest 31360 31392 :=
  @tile moveTest 31360 32 (by kernel_check_true)

private theorem tile31392 : Holds moveTest 31392 31424 :=
  @tile moveTest 31392 32 (by kernel_check_true)

private theorem tile31424 : Holds moveTest 31424 31456 :=
  @tile moveTest 31424 32 (by kernel_check_true)

private theorem tile31456 : Holds moveTest 31456 31488 :=
  @tile moveTest 31456 32 (by kernel_check_true)

private theorem tile31488 : Holds moveTest 31488 31520 :=
  @tile moveTest 31488 32 (by kernel_check_true)

private theorem tile31520 : Holds moveTest 31520 31552 :=
  @tile moveTest 31520 32 (by kernel_check_true)

private theorem tile31552 : Holds moveTest 31552 31584 :=
  @tile moveTest 31552 32 (by kernel_check_true)

private theorem tile31584 : Holds moveTest 31584 31616 :=
  @tile moveTest 31584 32 (by kernel_check_true)

private theorem tile31616 : Holds moveTest 31616 31648 :=
  @tile moveTest 31616 32 (by kernel_check_true)

private theorem tile31648 : Holds moveTest 31648 31680 :=
  @tile moveTest 31648 32 (by kernel_check_true)

private theorem tile31680 : Holds moveTest 31680 31712 :=
  @tile moveTest 31680 32 (by kernel_check_true)

private theorem tile31712 : Holds moveTest 31712 31744 :=
  @tile moveTest 31712 32 (by kernel_check_true)

private theorem tile31744 : Holds moveTest 31744 31776 :=
  @tile moveTest 31744 32 (by kernel_check_true)

private theorem tile31776 : Holds moveTest 31776 31808 :=
  @tile moveTest 31776 32 (by kernel_check_true)

private theorem tile31808 : Holds moveTest 31808 31840 :=
  @tile moveTest 31808 32 (by kernel_check_true)

private theorem tile31840 : Holds moveTest 31840 31872 :=
  @tile moveTest 31840 32 (by kernel_check_true)

private theorem tile31872 : Holds moveTest 31872 31904 :=
  @tile moveTest 31872 32 (by kernel_check_true)

private theorem tile31904 : Holds moveTest 31904 31936 :=
  @tile moveTest 31904 32 (by kernel_check_true)

private theorem tile31936 : Holds moveTest 31936 31968 :=
  @tile moveTest 31936 32 (by kernel_check_true)

private theorem tile31968 : Holds moveTest 31968 32000 :=
  @tile moveTest 31968 32 (by kernel_check_true)

private theorem tile32000 : Holds moveTest 32000 32032 :=
  @tile moveTest 32000 32 (by kernel_check_true)

private theorem tile32032 : Holds moveTest 32032 32064 :=
  @tile moveTest 32032 32 (by kernel_check_true)

private theorem tile32064 : Holds moveTest 32064 32096 :=
  @tile moveTest 32064 32 (by kernel_check_true)

private theorem tile32096 : Holds moveTest 32096 32128 :=
  @tile moveTest 32096 32 (by kernel_check_true)

private theorem tile32128 : Holds moveTest 32128 32160 :=
  @tile moveTest 32128 32 (by kernel_check_true)

private theorem tile32160 : Holds moveTest 32160 32192 :=
  @tile moveTest 32160 32 (by kernel_check_true)

private theorem tile32192 : Holds moveTest 32192 32224 :=
  @tile moveTest 32192 32 (by kernel_check_true)

private theorem tile32224 : Holds moveTest 32224 32256 :=
  @tile moveTest 32224 32 (by kernel_check_true)

private theorem tile32256 : Holds moveTest 32256 32288 :=
  @tile moveTest 32256 32 (by kernel_check_true)

private theorem tile32288 : Holds moveTest 32288 32320 :=
  @tile moveTest 32288 32 (by kernel_check_true)

private theorem tile32320 : Holds moveTest 32320 32352 :=
  @tile moveTest 32320 32 (by kernel_check_true)

private theorem tile32352 : Holds moveTest 32352 32384 :=
  @tile moveTest 32352 32 (by kernel_check_true)

private theorem tile32384 : Holds moveTest 32384 32416 :=
  @tile moveTest 32384 32 (by kernel_check_true)

private theorem tile32416 : Holds moveTest 32416 32448 :=
  @tile moveTest 32416 32 (by kernel_check_true)

private theorem tile32448 : Holds moveTest 32448 32480 :=
  @tile moveTest 32448 32 (by kernel_check_true)

private theorem tile32480 : Holds moveTest 32480 32512 :=
  @tile moveTest 32480 32 (by kernel_check_true)

private theorem tile32512 : Holds moveTest 32512 32544 :=
  @tile moveTest 32512 32 (by kernel_check_true)

private theorem tile32544 : Holds moveTest 32544 32576 :=
  @tile moveTest 32544 32 (by kernel_check_true)

private theorem tile32576 : Holds moveTest 32576 32608 :=
  @tile moveTest 32576 32 (by kernel_check_true)

private theorem tile32608 : Holds moveTest 32608 32640 :=
  @tile moveTest 32608 32 (by kernel_check_true)

private theorem tile32640 : Holds moveTest 32640 32672 :=
  @tile moveTest 32640 32 (by kernel_check_true)

private theorem tile32672 : Holds moveTest 32672 32704 :=
  @tile moveTest 32672 32 (by kernel_check_true)

private theorem tile32704 : Holds moveTest 32704 32736 :=
  @tile moveTest 32704 32 (by kernel_check_true)

private theorem tile32736 : Holds moveTest 32736 32768 :=
  @tile moveTest 32736 32 (by kernel_check_true)

theorem rows30720 : Holds moveTest 30720 32768 :=
  (join (join (join (join (join (join tile30720 tile30752) (join tile30784 tile30816)) (join (join tile30848 tile30880) (join tile30912 tile30944))) (join (join (join tile30976 tile31008) (join tile31040 tile31072)) (join (join tile31104 tile31136) (join tile31168 tile31200)))) (join (join (join (join tile31232 tile31264) (join tile31296 tile31328)) (join (join tile31360 tile31392) (join tile31424 tile31456))) (join (join (join tile31488 tile31520) (join tile31552 tile31584)) (join (join tile31616 tile31648) (join tile31680 tile31712))))) (join (join (join (join (join tile31744 tile31776) (join tile31808 tile31840)) (join (join tile31872 tile31904) (join tile31936 tile31968))) (join (join (join tile32000 tile32032) (join tile32064 tile32096)) (join (join tile32128 tile32160) (join tile32192 tile32224)))) (join (join (join (join tile32256 tile32288) (join tile32320 tile32352)) (join (join tile32384 tile32416) (join tile32448 tile32480))) (join (join (join tile32512 tile32544) (join tile32576 tile32608)) (join (join tile32640 tile32672) (join tile32704 tile32736))))))

end Levine.RankThreeLowData
