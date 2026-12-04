import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile77824 : Holds moveTest 77824 77856 :=
  @tile moveTest 77824 32 (by kernel_check_true)

private theorem tile77856 : Holds moveTest 77856 77888 :=
  @tile moveTest 77856 32 (by kernel_check_true)

private theorem tile77888 : Holds moveTest 77888 77920 :=
  @tile moveTest 77888 32 (by kernel_check_true)

private theorem tile77920 : Holds moveTest 77920 77952 :=
  @tile moveTest 77920 32 (by kernel_check_true)

private theorem tile77952 : Holds moveTest 77952 77984 :=
  @tile moveTest 77952 32 (by kernel_check_true)

private theorem tile77984 : Holds moveTest 77984 78016 :=
  @tile moveTest 77984 32 (by kernel_check_true)

private theorem tile78016 : Holds moveTest 78016 78048 :=
  @tile moveTest 78016 32 (by kernel_check_true)

private theorem tile78048 : Holds moveTest 78048 78080 :=
  @tile moveTest 78048 32 (by kernel_check_true)

private theorem tile78080 : Holds moveTest 78080 78112 :=
  @tile moveTest 78080 32 (by kernel_check_true)

private theorem tile78112 : Holds moveTest 78112 78144 :=
  @tile moveTest 78112 32 (by kernel_check_true)

private theorem tile78144 : Holds moveTest 78144 78176 :=
  @tile moveTest 78144 32 (by kernel_check_true)

private theorem tile78176 : Holds moveTest 78176 78208 :=
  @tile moveTest 78176 32 (by kernel_check_true)

private theorem tile78208 : Holds moveTest 78208 78240 :=
  @tile moveTest 78208 32 (by kernel_check_true)

private theorem tile78240 : Holds moveTest 78240 78272 :=
  @tile moveTest 78240 32 (by kernel_check_true)

private theorem tile78272 : Holds moveTest 78272 78304 :=
  @tile moveTest 78272 32 (by kernel_check_true)

private theorem tile78304 : Holds moveTest 78304 78336 :=
  @tile moveTest 78304 32 (by kernel_check_true)

private theorem tile78336 : Holds moveTest 78336 78368 :=
  @tile moveTest 78336 32 (by kernel_check_true)

private theorem tile78368 : Holds moveTest 78368 78400 :=
  @tile moveTest 78368 32 (by kernel_check_true)

private theorem tile78400 : Holds moveTest 78400 78432 :=
  @tile moveTest 78400 32 (by kernel_check_true)

private theorem tile78432 : Holds moveTest 78432 78464 :=
  @tile moveTest 78432 32 (by kernel_check_true)

private theorem tile78464 : Holds moveTest 78464 78496 :=
  @tile moveTest 78464 32 (by kernel_check_true)

private theorem tile78496 : Holds moveTest 78496 78528 :=
  @tile moveTest 78496 32 (by kernel_check_true)

private theorem tile78528 : Holds moveTest 78528 78560 :=
  @tile moveTest 78528 32 (by kernel_check_true)

private theorem tile78560 : Holds moveTest 78560 78592 :=
  @tile moveTest 78560 32 (by kernel_check_true)

private theorem tile78592 : Holds moveTest 78592 78624 :=
  @tile moveTest 78592 32 (by kernel_check_true)

private theorem tile78624 : Holds moveTest 78624 78656 :=
  @tile moveTest 78624 32 (by kernel_check_true)

private theorem tile78656 : Holds moveTest 78656 78688 :=
  @tile moveTest 78656 32 (by kernel_check_true)

private theorem tile78688 : Holds moveTest 78688 78720 :=
  @tile moveTest 78688 32 (by kernel_check_true)

private theorem tile78720 : Holds moveTest 78720 78752 :=
  @tile moveTest 78720 32 (by kernel_check_true)

private theorem tile78752 : Holds moveTest 78752 78784 :=
  @tile moveTest 78752 32 (by kernel_check_true)

private theorem tile78784 : Holds moveTest 78784 78816 :=
  @tile moveTest 78784 32 (by kernel_check_true)

private theorem tile78816 : Holds moveTest 78816 78848 :=
  @tile moveTest 78816 32 (by kernel_check_true)

private theorem tile78848 : Holds moveTest 78848 78880 :=
  @tile moveTest 78848 32 (by kernel_check_true)

private theorem tile78880 : Holds moveTest 78880 78912 :=
  @tile moveTest 78880 32 (by kernel_check_true)

private theorem tile78912 : Holds moveTest 78912 78944 :=
  @tile moveTest 78912 32 (by kernel_check_true)

private theorem tile78944 : Holds moveTest 78944 78976 :=
  @tile moveTest 78944 32 (by kernel_check_true)

private theorem tile78976 : Holds moveTest 78976 79008 :=
  @tile moveTest 78976 32 (by kernel_check_true)

private theorem tile79008 : Holds moveTest 79008 79040 :=
  @tile moveTest 79008 32 (by kernel_check_true)

private theorem tile79040 : Holds moveTest 79040 79072 :=
  @tile moveTest 79040 32 (by kernel_check_true)

private theorem tile79072 : Holds moveTest 79072 79104 :=
  @tile moveTest 79072 32 (by kernel_check_true)

private theorem tile79104 : Holds moveTest 79104 79136 :=
  @tile moveTest 79104 32 (by kernel_check_true)

private theorem tile79136 : Holds moveTest 79136 79168 :=
  @tile moveTest 79136 32 (by kernel_check_true)

private theorem tile79168 : Holds moveTest 79168 79200 :=
  @tile moveTest 79168 32 (by kernel_check_true)

private theorem tile79200 : Holds moveTest 79200 79232 :=
  @tile moveTest 79200 32 (by kernel_check_true)

private theorem tile79232 : Holds moveTest 79232 79264 :=
  @tile moveTest 79232 32 (by kernel_check_true)

private theorem tile79264 : Holds moveTest 79264 79296 :=
  @tile moveTest 79264 32 (by kernel_check_true)

private theorem tile79296 : Holds moveTest 79296 79328 :=
  @tile moveTest 79296 32 (by kernel_check_true)

private theorem tile79328 : Holds moveTest 79328 79360 :=
  @tile moveTest 79328 32 (by kernel_check_true)

private theorem tile79360 : Holds moveTest 79360 79392 :=
  @tile moveTest 79360 32 (by kernel_check_true)

private theorem tile79392 : Holds moveTest 79392 79424 :=
  @tile moveTest 79392 32 (by kernel_check_true)

private theorem tile79424 : Holds moveTest 79424 79456 :=
  @tile moveTest 79424 32 (by kernel_check_true)

private theorem tile79456 : Holds moveTest 79456 79488 :=
  @tile moveTest 79456 32 (by kernel_check_true)

private theorem tile79488 : Holds moveTest 79488 79520 :=
  @tile moveTest 79488 32 (by kernel_check_true)

private theorem tile79520 : Holds moveTest 79520 79552 :=
  @tile moveTest 79520 32 (by kernel_check_true)

private theorem tile79552 : Holds moveTest 79552 79584 :=
  @tile moveTest 79552 32 (by kernel_check_true)

private theorem tile79584 : Holds moveTest 79584 79616 :=
  @tile moveTest 79584 32 (by kernel_check_true)

private theorem tile79616 : Holds moveTest 79616 79648 :=
  @tile moveTest 79616 32 (by kernel_check_true)

private theorem tile79648 : Holds moveTest 79648 79680 :=
  @tile moveTest 79648 32 (by kernel_check_true)

private theorem tile79680 : Holds moveTest 79680 79712 :=
  @tile moveTest 79680 32 (by kernel_check_true)

private theorem tile79712 : Holds moveTest 79712 79744 :=
  @tile moveTest 79712 32 (by kernel_check_true)

private theorem tile79744 : Holds moveTest 79744 79776 :=
  @tile moveTest 79744 32 (by kernel_check_true)

private theorem tile79776 : Holds moveTest 79776 79808 :=
  @tile moveTest 79776 32 (by kernel_check_true)

private theorem tile79808 : Holds moveTest 79808 79840 :=
  @tile moveTest 79808 32 (by kernel_check_true)

private theorem tile79840 : Holds moveTest 79840 79872 :=
  @tile moveTest 79840 32 (by kernel_check_true)

theorem rows77824 : Holds moveTest 77824 79872 :=
  (join (join (join (join (join (join tile77824 tile77856) (join tile77888 tile77920)) (join (join tile77952 tile77984) (join tile78016 tile78048))) (join (join (join tile78080 tile78112) (join tile78144 tile78176)) (join (join tile78208 tile78240) (join tile78272 tile78304)))) (join (join (join (join tile78336 tile78368) (join tile78400 tile78432)) (join (join tile78464 tile78496) (join tile78528 tile78560))) (join (join (join tile78592 tile78624) (join tile78656 tile78688)) (join (join tile78720 tile78752) (join tile78784 tile78816))))) (join (join (join (join (join tile78848 tile78880) (join tile78912 tile78944)) (join (join tile78976 tile79008) (join tile79040 tile79072))) (join (join (join tile79104 tile79136) (join tile79168 tile79200)) (join (join tile79232 tile79264) (join tile79296 tile79328)))) (join (join (join (join tile79360 tile79392) (join tile79424 tile79456)) (join (join tile79488 tile79520) (join tile79552 tile79584))) (join (join (join tile79616 tile79648) (join tile79680 tile79712)) (join (join tile79744 tile79776) (join tile79808 tile79840))))))

end Levine.RankThreeLowData
