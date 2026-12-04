import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile110592 : Holds moveTest 110592 110624 :=
  @tile moveTest 110592 32 (by kernel_check_true)

private theorem tile110624 : Holds moveTest 110624 110656 :=
  @tile moveTest 110624 32 (by kernel_check_true)

private theorem tile110656 : Holds moveTest 110656 110688 :=
  @tile moveTest 110656 32 (by kernel_check_true)

private theorem tile110688 : Holds moveTest 110688 110720 :=
  @tile moveTest 110688 32 (by kernel_check_true)

private theorem tile110720 : Holds moveTest 110720 110752 :=
  @tile moveTest 110720 32 (by kernel_check_true)

private theorem tile110752 : Holds moveTest 110752 110784 :=
  @tile moveTest 110752 32 (by kernel_check_true)

private theorem tile110784 : Holds moveTest 110784 110816 :=
  @tile moveTest 110784 32 (by kernel_check_true)

private theorem tile110816 : Holds moveTest 110816 110848 :=
  @tile moveTest 110816 32 (by kernel_check_true)

private theorem tile110848 : Holds moveTest 110848 110880 :=
  @tile moveTest 110848 32 (by kernel_check_true)

private theorem tile110880 : Holds moveTest 110880 110912 :=
  @tile moveTest 110880 32 (by kernel_check_true)

private theorem tile110912 : Holds moveTest 110912 110944 :=
  @tile moveTest 110912 32 (by kernel_check_true)

private theorem tile110944 : Holds moveTest 110944 110976 :=
  @tile moveTest 110944 32 (by kernel_check_true)

private theorem tile110976 : Holds moveTest 110976 111008 :=
  @tile moveTest 110976 32 (by kernel_check_true)

private theorem tile111008 : Holds moveTest 111008 111040 :=
  @tile moveTest 111008 32 (by kernel_check_true)

private theorem tile111040 : Holds moveTest 111040 111072 :=
  @tile moveTest 111040 32 (by kernel_check_true)

private theorem tile111072 : Holds moveTest 111072 111104 :=
  @tile moveTest 111072 32 (by kernel_check_true)

private theorem tile111104 : Holds moveTest 111104 111136 :=
  @tile moveTest 111104 32 (by kernel_check_true)

private theorem tile111136 : Holds moveTest 111136 111168 :=
  @tile moveTest 111136 32 (by kernel_check_true)

private theorem tile111168 : Holds moveTest 111168 111200 :=
  @tile moveTest 111168 32 (by kernel_check_true)

private theorem tile111200 : Holds moveTest 111200 111232 :=
  @tile moveTest 111200 32 (by kernel_check_true)

private theorem tile111232 : Holds moveTest 111232 111264 :=
  @tile moveTest 111232 32 (by kernel_check_true)

private theorem tile111264 : Holds moveTest 111264 111296 :=
  @tile moveTest 111264 32 (by kernel_check_true)

private theorem tile111296 : Holds moveTest 111296 111328 :=
  @tile moveTest 111296 32 (by kernel_check_true)

private theorem tile111328 : Holds moveTest 111328 111360 :=
  @tile moveTest 111328 32 (by kernel_check_true)

private theorem tile111360 : Holds moveTest 111360 111392 :=
  @tile moveTest 111360 32 (by kernel_check_true)

private theorem tile111392 : Holds moveTest 111392 111424 :=
  @tile moveTest 111392 32 (by kernel_check_true)

private theorem tile111424 : Holds moveTest 111424 111456 :=
  @tile moveTest 111424 32 (by kernel_check_true)

private theorem tile111456 : Holds moveTest 111456 111488 :=
  @tile moveTest 111456 32 (by kernel_check_true)

private theorem tile111488 : Holds moveTest 111488 111520 :=
  @tile moveTest 111488 32 (by kernel_check_true)

private theorem tile111520 : Holds moveTest 111520 111552 :=
  @tile moveTest 111520 32 (by kernel_check_true)

private theorem tile111552 : Holds moveTest 111552 111584 :=
  @tile moveTest 111552 32 (by kernel_check_true)

private theorem tile111584 : Holds moveTest 111584 111616 :=
  @tile moveTest 111584 32 (by kernel_check_true)

private theorem tile111616 : Holds moveTest 111616 111648 :=
  @tile moveTest 111616 32 (by kernel_check_true)

private theorem tile111648 : Holds moveTest 111648 111680 :=
  @tile moveTest 111648 32 (by kernel_check_true)

private theorem tile111680 : Holds moveTest 111680 111712 :=
  @tile moveTest 111680 32 (by kernel_check_true)

private theorem tile111712 : Holds moveTest 111712 111744 :=
  @tile moveTest 111712 32 (by kernel_check_true)

private theorem tile111744 : Holds moveTest 111744 111776 :=
  @tile moveTest 111744 32 (by kernel_check_true)

private theorem tile111776 : Holds moveTest 111776 111808 :=
  @tile moveTest 111776 32 (by kernel_check_true)

private theorem tile111808 : Holds moveTest 111808 111840 :=
  @tile moveTest 111808 32 (by kernel_check_true)

private theorem tile111840 : Holds moveTest 111840 111872 :=
  @tile moveTest 111840 32 (by kernel_check_true)

private theorem tile111872 : Holds moveTest 111872 111904 :=
  @tile moveTest 111872 32 (by kernel_check_true)

private theorem tile111904 : Holds moveTest 111904 111936 :=
  @tile moveTest 111904 32 (by kernel_check_true)

private theorem tile111936 : Holds moveTest 111936 111968 :=
  @tile moveTest 111936 32 (by kernel_check_true)

private theorem tile111968 : Holds moveTest 111968 112000 :=
  @tile moveTest 111968 32 (by kernel_check_true)

private theorem tile112000 : Holds moveTest 112000 112032 :=
  @tile moveTest 112000 32 (by kernel_check_true)

private theorem tile112032 : Holds moveTest 112032 112064 :=
  @tile moveTest 112032 32 (by kernel_check_true)

private theorem tile112064 : Holds moveTest 112064 112096 :=
  @tile moveTest 112064 32 (by kernel_check_true)

private theorem tile112096 : Holds moveTest 112096 112128 :=
  @tile moveTest 112096 32 (by kernel_check_true)

private theorem tile112128 : Holds moveTest 112128 112160 :=
  @tile moveTest 112128 32 (by kernel_check_true)

private theorem tile112160 : Holds moveTest 112160 112192 :=
  @tile moveTest 112160 32 (by kernel_check_true)

private theorem tile112192 : Holds moveTest 112192 112224 :=
  @tile moveTest 112192 32 (by kernel_check_true)

private theorem tile112224 : Holds moveTest 112224 112256 :=
  @tile moveTest 112224 32 (by kernel_check_true)

private theorem tile112256 : Holds moveTest 112256 112288 :=
  @tile moveTest 112256 32 (by kernel_check_true)

private theorem tile112288 : Holds moveTest 112288 112320 :=
  @tile moveTest 112288 32 (by kernel_check_true)

private theorem tile112320 : Holds moveTest 112320 112352 :=
  @tile moveTest 112320 32 (by kernel_check_true)

private theorem tile112352 : Holds moveTest 112352 112384 :=
  @tile moveTest 112352 32 (by kernel_check_true)

private theorem tile112384 : Holds moveTest 112384 112416 :=
  @tile moveTest 112384 32 (by kernel_check_true)

private theorem tile112416 : Holds moveTest 112416 112448 :=
  @tile moveTest 112416 32 (by kernel_check_true)

private theorem tile112448 : Holds moveTest 112448 112480 :=
  @tile moveTest 112448 32 (by kernel_check_true)

private theorem tile112480 : Holds moveTest 112480 112512 :=
  @tile moveTest 112480 32 (by kernel_check_true)

private theorem tile112512 : Holds moveTest 112512 112544 :=
  @tile moveTest 112512 32 (by kernel_check_true)

private theorem tile112544 : Holds moveTest 112544 112576 :=
  @tile moveTest 112544 32 (by kernel_check_true)

private theorem tile112576 : Holds moveTest 112576 112608 :=
  @tile moveTest 112576 32 (by kernel_check_true)

private theorem tile112608 : Holds moveTest 112608 112640 :=
  @tile moveTest 112608 32 (by kernel_check_true)

theorem rows110592 : Holds moveTest 110592 112640 :=
  (join (join (join (join (join (join tile110592 tile110624) (join tile110656 tile110688)) (join (join tile110720 tile110752) (join tile110784 tile110816))) (join (join (join tile110848 tile110880) (join tile110912 tile110944)) (join (join tile110976 tile111008) (join tile111040 tile111072)))) (join (join (join (join tile111104 tile111136) (join tile111168 tile111200)) (join (join tile111232 tile111264) (join tile111296 tile111328))) (join (join (join tile111360 tile111392) (join tile111424 tile111456)) (join (join tile111488 tile111520) (join tile111552 tile111584))))) (join (join (join (join (join tile111616 tile111648) (join tile111680 tile111712)) (join (join tile111744 tile111776) (join tile111808 tile111840))) (join (join (join tile111872 tile111904) (join tile111936 tile111968)) (join (join tile112000 tile112032) (join tile112064 tile112096)))) (join (join (join (join tile112128 tile112160) (join tile112192 tile112224)) (join (join tile112256 tile112288) (join tile112320 tile112352))) (join (join (join tile112384 tile112416) (join tile112448 tile112480)) (join (join tile112512 tile112544) (join tile112576 tile112608))))))

end Levine.RankThreeLowData
