import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile86016 : Holds moveTest 86016 86048 :=
  @tile moveTest 86016 32 (by kernel_check_true)

private theorem tile86048 : Holds moveTest 86048 86080 :=
  @tile moveTest 86048 32 (by kernel_check_true)

private theorem tile86080 : Holds moveTest 86080 86112 :=
  @tile moveTest 86080 32 (by kernel_check_true)

private theorem tile86112 : Holds moveTest 86112 86144 :=
  @tile moveTest 86112 32 (by kernel_check_true)

private theorem tile86144 : Holds moveTest 86144 86176 :=
  @tile moveTest 86144 32 (by kernel_check_true)

private theorem tile86176 : Holds moveTest 86176 86208 :=
  @tile moveTest 86176 32 (by kernel_check_true)

private theorem tile86208 : Holds moveTest 86208 86240 :=
  @tile moveTest 86208 32 (by kernel_check_true)

private theorem tile86240 : Holds moveTest 86240 86272 :=
  @tile moveTest 86240 32 (by kernel_check_true)

private theorem tile86272 : Holds moveTest 86272 86304 :=
  @tile moveTest 86272 32 (by kernel_check_true)

private theorem tile86304 : Holds moveTest 86304 86336 :=
  @tile moveTest 86304 32 (by kernel_check_true)

private theorem tile86336 : Holds moveTest 86336 86368 :=
  @tile moveTest 86336 32 (by kernel_check_true)

private theorem tile86368 : Holds moveTest 86368 86400 :=
  @tile moveTest 86368 32 (by kernel_check_true)

private theorem tile86400 : Holds moveTest 86400 86432 :=
  @tile moveTest 86400 32 (by kernel_check_true)

private theorem tile86432 : Holds moveTest 86432 86464 :=
  @tile moveTest 86432 32 (by kernel_check_true)

private theorem tile86464 : Holds moveTest 86464 86496 :=
  @tile moveTest 86464 32 (by kernel_check_true)

private theorem tile86496 : Holds moveTest 86496 86528 :=
  @tile moveTest 86496 32 (by kernel_check_true)

private theorem tile86528 : Holds moveTest 86528 86560 :=
  @tile moveTest 86528 32 (by kernel_check_true)

private theorem tile86560 : Holds moveTest 86560 86592 :=
  @tile moveTest 86560 32 (by kernel_check_true)

private theorem tile86592 : Holds moveTest 86592 86624 :=
  @tile moveTest 86592 32 (by kernel_check_true)

private theorem tile86624 : Holds moveTest 86624 86656 :=
  @tile moveTest 86624 32 (by kernel_check_true)

private theorem tile86656 : Holds moveTest 86656 86688 :=
  @tile moveTest 86656 32 (by kernel_check_true)

private theorem tile86688 : Holds moveTest 86688 86720 :=
  @tile moveTest 86688 32 (by kernel_check_true)

private theorem tile86720 : Holds moveTest 86720 86752 :=
  @tile moveTest 86720 32 (by kernel_check_true)

private theorem tile86752 : Holds moveTest 86752 86784 :=
  @tile moveTest 86752 32 (by kernel_check_true)

private theorem tile86784 : Holds moveTest 86784 86816 :=
  @tile moveTest 86784 32 (by kernel_check_true)

private theorem tile86816 : Holds moveTest 86816 86848 :=
  @tile moveTest 86816 32 (by kernel_check_true)

private theorem tile86848 : Holds moveTest 86848 86880 :=
  @tile moveTest 86848 32 (by kernel_check_true)

private theorem tile86880 : Holds moveTest 86880 86912 :=
  @tile moveTest 86880 32 (by kernel_check_true)

private theorem tile86912 : Holds moveTest 86912 86944 :=
  @tile moveTest 86912 32 (by kernel_check_true)

private theorem tile86944 : Holds moveTest 86944 86976 :=
  @tile moveTest 86944 32 (by kernel_check_true)

private theorem tile86976 : Holds moveTest 86976 87008 :=
  @tile moveTest 86976 32 (by kernel_check_true)

private theorem tile87008 : Holds moveTest 87008 87040 :=
  @tile moveTest 87008 32 (by kernel_check_true)

private theorem tile87040 : Holds moveTest 87040 87072 :=
  @tile moveTest 87040 32 (by kernel_check_true)

private theorem tile87072 : Holds moveTest 87072 87104 :=
  @tile moveTest 87072 32 (by kernel_check_true)

private theorem tile87104 : Holds moveTest 87104 87136 :=
  @tile moveTest 87104 32 (by kernel_check_true)

private theorem tile87136 : Holds moveTest 87136 87168 :=
  @tile moveTest 87136 32 (by kernel_check_true)

private theorem tile87168 : Holds moveTest 87168 87200 :=
  @tile moveTest 87168 32 (by kernel_check_true)

private theorem tile87200 : Holds moveTest 87200 87232 :=
  @tile moveTest 87200 32 (by kernel_check_true)

private theorem tile87232 : Holds moveTest 87232 87264 :=
  @tile moveTest 87232 32 (by kernel_check_true)

private theorem tile87264 : Holds moveTest 87264 87296 :=
  @tile moveTest 87264 32 (by kernel_check_true)

private theorem tile87296 : Holds moveTest 87296 87328 :=
  @tile moveTest 87296 32 (by kernel_check_true)

private theorem tile87328 : Holds moveTest 87328 87360 :=
  @tile moveTest 87328 32 (by kernel_check_true)

private theorem tile87360 : Holds moveTest 87360 87392 :=
  @tile moveTest 87360 32 (by kernel_check_true)

private theorem tile87392 : Holds moveTest 87392 87424 :=
  @tile moveTest 87392 32 (by kernel_check_true)

private theorem tile87424 : Holds moveTest 87424 87456 :=
  @tile moveTest 87424 32 (by kernel_check_true)

private theorem tile87456 : Holds moveTest 87456 87488 :=
  @tile moveTest 87456 32 (by kernel_check_true)

private theorem tile87488 : Holds moveTest 87488 87520 :=
  @tile moveTest 87488 32 (by kernel_check_true)

private theorem tile87520 : Holds moveTest 87520 87552 :=
  @tile moveTest 87520 32 (by kernel_check_true)

private theorem tile87552 : Holds moveTest 87552 87584 :=
  @tile moveTest 87552 32 (by kernel_check_true)

private theorem tile87584 : Holds moveTest 87584 87616 :=
  @tile moveTest 87584 32 (by kernel_check_true)

private theorem tile87616 : Holds moveTest 87616 87648 :=
  @tile moveTest 87616 32 (by kernel_check_true)

private theorem tile87648 : Holds moveTest 87648 87680 :=
  @tile moveTest 87648 32 (by kernel_check_true)

private theorem tile87680 : Holds moveTest 87680 87712 :=
  @tile moveTest 87680 32 (by kernel_check_true)

private theorem tile87712 : Holds moveTest 87712 87744 :=
  @tile moveTest 87712 32 (by kernel_check_true)

private theorem tile87744 : Holds moveTest 87744 87776 :=
  @tile moveTest 87744 32 (by kernel_check_true)

private theorem tile87776 : Holds moveTest 87776 87808 :=
  @tile moveTest 87776 32 (by kernel_check_true)

private theorem tile87808 : Holds moveTest 87808 87840 :=
  @tile moveTest 87808 32 (by kernel_check_true)

private theorem tile87840 : Holds moveTest 87840 87872 :=
  @tile moveTest 87840 32 (by kernel_check_true)

private theorem tile87872 : Holds moveTest 87872 87904 :=
  @tile moveTest 87872 32 (by kernel_check_true)

private theorem tile87904 : Holds moveTest 87904 87936 :=
  @tile moveTest 87904 32 (by kernel_check_true)

private theorem tile87936 : Holds moveTest 87936 87968 :=
  @tile moveTest 87936 32 (by kernel_check_true)

private theorem tile87968 : Holds moveTest 87968 88000 :=
  @tile moveTest 87968 32 (by kernel_check_true)

private theorem tile88000 : Holds moveTest 88000 88032 :=
  @tile moveTest 88000 32 (by kernel_check_true)

private theorem tile88032 : Holds moveTest 88032 88064 :=
  @tile moveTest 88032 32 (by kernel_check_true)

theorem rows86016 : Holds moveTest 86016 88064 :=
  (join (join (join (join (join (join tile86016 tile86048) (join tile86080 tile86112)) (join (join tile86144 tile86176) (join tile86208 tile86240))) (join (join (join tile86272 tile86304) (join tile86336 tile86368)) (join (join tile86400 tile86432) (join tile86464 tile86496)))) (join (join (join (join tile86528 tile86560) (join tile86592 tile86624)) (join (join tile86656 tile86688) (join tile86720 tile86752))) (join (join (join tile86784 tile86816) (join tile86848 tile86880)) (join (join tile86912 tile86944) (join tile86976 tile87008))))) (join (join (join (join (join tile87040 tile87072) (join tile87104 tile87136)) (join (join tile87168 tile87200) (join tile87232 tile87264))) (join (join (join tile87296 tile87328) (join tile87360 tile87392)) (join (join tile87424 tile87456) (join tile87488 tile87520)))) (join (join (join (join tile87552 tile87584) (join tile87616 tile87648)) (join (join tile87680 tile87712) (join tile87744 tile87776))) (join (join (join tile87808 tile87840) (join tile87872 tile87904)) (join (join tile87936 tile87968) (join tile88000 tile88032))))))

end Levine.RankThreeLowData
