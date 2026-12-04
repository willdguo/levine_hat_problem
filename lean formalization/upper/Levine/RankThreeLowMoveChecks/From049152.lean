import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile49152 : Holds moveTest 49152 49184 :=
  @tile moveTest 49152 32 (by kernel_check_true)

private theorem tile49184 : Holds moveTest 49184 49216 :=
  @tile moveTest 49184 32 (by kernel_check_true)

private theorem tile49216 : Holds moveTest 49216 49248 :=
  @tile moveTest 49216 32 (by kernel_check_true)

private theorem tile49248 : Holds moveTest 49248 49280 :=
  @tile moveTest 49248 32 (by kernel_check_true)

private theorem tile49280 : Holds moveTest 49280 49312 :=
  @tile moveTest 49280 32 (by kernel_check_true)

private theorem tile49312 : Holds moveTest 49312 49344 :=
  @tile moveTest 49312 32 (by kernel_check_true)

private theorem tile49344 : Holds moveTest 49344 49376 :=
  @tile moveTest 49344 32 (by kernel_check_true)

private theorem tile49376 : Holds moveTest 49376 49408 :=
  @tile moveTest 49376 32 (by kernel_check_true)

private theorem tile49408 : Holds moveTest 49408 49440 :=
  @tile moveTest 49408 32 (by kernel_check_true)

private theorem tile49440 : Holds moveTest 49440 49472 :=
  @tile moveTest 49440 32 (by kernel_check_true)

private theorem tile49472 : Holds moveTest 49472 49504 :=
  @tile moveTest 49472 32 (by kernel_check_true)

private theorem tile49504 : Holds moveTest 49504 49536 :=
  @tile moveTest 49504 32 (by kernel_check_true)

private theorem tile49536 : Holds moveTest 49536 49568 :=
  @tile moveTest 49536 32 (by kernel_check_true)

private theorem tile49568 : Holds moveTest 49568 49600 :=
  @tile moveTest 49568 32 (by kernel_check_true)

private theorem tile49600 : Holds moveTest 49600 49632 :=
  @tile moveTest 49600 32 (by kernel_check_true)

private theorem tile49632 : Holds moveTest 49632 49664 :=
  @tile moveTest 49632 32 (by kernel_check_true)

private theorem tile49664 : Holds moveTest 49664 49696 :=
  @tile moveTest 49664 32 (by kernel_check_true)

private theorem tile49696 : Holds moveTest 49696 49728 :=
  @tile moveTest 49696 32 (by kernel_check_true)

private theorem tile49728 : Holds moveTest 49728 49760 :=
  @tile moveTest 49728 32 (by kernel_check_true)

private theorem tile49760 : Holds moveTest 49760 49792 :=
  @tile moveTest 49760 32 (by kernel_check_true)

private theorem tile49792 : Holds moveTest 49792 49824 :=
  @tile moveTest 49792 32 (by kernel_check_true)

private theorem tile49824 : Holds moveTest 49824 49856 :=
  @tile moveTest 49824 32 (by kernel_check_true)

private theorem tile49856 : Holds moveTest 49856 49888 :=
  @tile moveTest 49856 32 (by kernel_check_true)

private theorem tile49888 : Holds moveTest 49888 49920 :=
  @tile moveTest 49888 32 (by kernel_check_true)

private theorem tile49920 : Holds moveTest 49920 49952 :=
  @tile moveTest 49920 32 (by kernel_check_true)

private theorem tile49952 : Holds moveTest 49952 49984 :=
  @tile moveTest 49952 32 (by kernel_check_true)

private theorem tile49984 : Holds moveTest 49984 50016 :=
  @tile moveTest 49984 32 (by kernel_check_true)

private theorem tile50016 : Holds moveTest 50016 50048 :=
  @tile moveTest 50016 32 (by kernel_check_true)

private theorem tile50048 : Holds moveTest 50048 50080 :=
  @tile moveTest 50048 32 (by kernel_check_true)

private theorem tile50080 : Holds moveTest 50080 50112 :=
  @tile moveTest 50080 32 (by kernel_check_true)

private theorem tile50112 : Holds moveTest 50112 50144 :=
  @tile moveTest 50112 32 (by kernel_check_true)

private theorem tile50144 : Holds moveTest 50144 50176 :=
  @tile moveTest 50144 32 (by kernel_check_true)

private theorem tile50176 : Holds moveTest 50176 50208 :=
  @tile moveTest 50176 32 (by kernel_check_true)

private theorem tile50208 : Holds moveTest 50208 50240 :=
  @tile moveTest 50208 32 (by kernel_check_true)

private theorem tile50240 : Holds moveTest 50240 50272 :=
  @tile moveTest 50240 32 (by kernel_check_true)

private theorem tile50272 : Holds moveTest 50272 50304 :=
  @tile moveTest 50272 32 (by kernel_check_true)

private theorem tile50304 : Holds moveTest 50304 50336 :=
  @tile moveTest 50304 32 (by kernel_check_true)

private theorem tile50336 : Holds moveTest 50336 50368 :=
  @tile moveTest 50336 32 (by kernel_check_true)

private theorem tile50368 : Holds moveTest 50368 50400 :=
  @tile moveTest 50368 32 (by kernel_check_true)

private theorem tile50400 : Holds moveTest 50400 50432 :=
  @tile moveTest 50400 32 (by kernel_check_true)

private theorem tile50432 : Holds moveTest 50432 50464 :=
  @tile moveTest 50432 32 (by kernel_check_true)

private theorem tile50464 : Holds moveTest 50464 50496 :=
  @tile moveTest 50464 32 (by kernel_check_true)

private theorem tile50496 : Holds moveTest 50496 50528 :=
  @tile moveTest 50496 32 (by kernel_check_true)

private theorem tile50528 : Holds moveTest 50528 50560 :=
  @tile moveTest 50528 32 (by kernel_check_true)

private theorem tile50560 : Holds moveTest 50560 50592 :=
  @tile moveTest 50560 32 (by kernel_check_true)

private theorem tile50592 : Holds moveTest 50592 50624 :=
  @tile moveTest 50592 32 (by kernel_check_true)

private theorem tile50624 : Holds moveTest 50624 50656 :=
  @tile moveTest 50624 32 (by kernel_check_true)

private theorem tile50656 : Holds moveTest 50656 50688 :=
  @tile moveTest 50656 32 (by kernel_check_true)

private theorem tile50688 : Holds moveTest 50688 50720 :=
  @tile moveTest 50688 32 (by kernel_check_true)

private theorem tile50720 : Holds moveTest 50720 50752 :=
  @tile moveTest 50720 32 (by kernel_check_true)

private theorem tile50752 : Holds moveTest 50752 50784 :=
  @tile moveTest 50752 32 (by kernel_check_true)

private theorem tile50784 : Holds moveTest 50784 50816 :=
  @tile moveTest 50784 32 (by kernel_check_true)

private theorem tile50816 : Holds moveTest 50816 50848 :=
  @tile moveTest 50816 32 (by kernel_check_true)

private theorem tile50848 : Holds moveTest 50848 50880 :=
  @tile moveTest 50848 32 (by kernel_check_true)

private theorem tile50880 : Holds moveTest 50880 50912 :=
  @tile moveTest 50880 32 (by kernel_check_true)

private theorem tile50912 : Holds moveTest 50912 50944 :=
  @tile moveTest 50912 32 (by kernel_check_true)

private theorem tile50944 : Holds moveTest 50944 50976 :=
  @tile moveTest 50944 32 (by kernel_check_true)

private theorem tile50976 : Holds moveTest 50976 51008 :=
  @tile moveTest 50976 32 (by kernel_check_true)

private theorem tile51008 : Holds moveTest 51008 51040 :=
  @tile moveTest 51008 32 (by kernel_check_true)

private theorem tile51040 : Holds moveTest 51040 51072 :=
  @tile moveTest 51040 32 (by kernel_check_true)

private theorem tile51072 : Holds moveTest 51072 51104 :=
  @tile moveTest 51072 32 (by kernel_check_true)

private theorem tile51104 : Holds moveTest 51104 51136 :=
  @tile moveTest 51104 32 (by kernel_check_true)

private theorem tile51136 : Holds moveTest 51136 51168 :=
  @tile moveTest 51136 32 (by kernel_check_true)

private theorem tile51168 : Holds moveTest 51168 51200 :=
  @tile moveTest 51168 32 (by kernel_check_true)

theorem rows49152 : Holds moveTest 49152 51200 :=
  (join (join (join (join (join (join tile49152 tile49184) (join tile49216 tile49248)) (join (join tile49280 tile49312) (join tile49344 tile49376))) (join (join (join tile49408 tile49440) (join tile49472 tile49504)) (join (join tile49536 tile49568) (join tile49600 tile49632)))) (join (join (join (join tile49664 tile49696) (join tile49728 tile49760)) (join (join tile49792 tile49824) (join tile49856 tile49888))) (join (join (join tile49920 tile49952) (join tile49984 tile50016)) (join (join tile50048 tile50080) (join tile50112 tile50144))))) (join (join (join (join (join tile50176 tile50208) (join tile50240 tile50272)) (join (join tile50304 tile50336) (join tile50368 tile50400))) (join (join (join tile50432 tile50464) (join tile50496 tile50528)) (join (join tile50560 tile50592) (join tile50624 tile50656)))) (join (join (join (join tile50688 tile50720) (join tile50752 tile50784)) (join (join tile50816 tile50848) (join tile50880 tile50912))) (join (join (join tile50944 tile50976) (join tile51008 tile51040)) (join (join tile51072 tile51104) (join tile51136 tile51168))))))

end Levine.RankThreeLowData
