import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile112640 : Holds moveTest 112640 112672 :=
  @tile moveTest 112640 32 (by kernel_check_true)

private theorem tile112672 : Holds moveTest 112672 112704 :=
  @tile moveTest 112672 32 (by kernel_check_true)

private theorem tile112704 : Holds moveTest 112704 112736 :=
  @tile moveTest 112704 32 (by kernel_check_true)

private theorem tile112736 : Holds moveTest 112736 112768 :=
  @tile moveTest 112736 32 (by kernel_check_true)

private theorem tile112768 : Holds moveTest 112768 112800 :=
  @tile moveTest 112768 32 (by kernel_check_true)

private theorem tile112800 : Holds moveTest 112800 112832 :=
  @tile moveTest 112800 32 (by kernel_check_true)

private theorem tile112832 : Holds moveTest 112832 112864 :=
  @tile moveTest 112832 32 (by kernel_check_true)

private theorem tile112864 : Holds moveTest 112864 112896 :=
  @tile moveTest 112864 32 (by kernel_check_true)

private theorem tile112896 : Holds moveTest 112896 112928 :=
  @tile moveTest 112896 32 (by kernel_check_true)

private theorem tile112928 : Holds moveTest 112928 112960 :=
  @tile moveTest 112928 32 (by kernel_check_true)

private theorem tile112960 : Holds moveTest 112960 112992 :=
  @tile moveTest 112960 32 (by kernel_check_true)

private theorem tile112992 : Holds moveTest 112992 113024 :=
  @tile moveTest 112992 32 (by kernel_check_true)

private theorem tile113024 : Holds moveTest 113024 113056 :=
  @tile moveTest 113024 32 (by kernel_check_true)

private theorem tile113056 : Holds moveTest 113056 113088 :=
  @tile moveTest 113056 32 (by kernel_check_true)

private theorem tile113088 : Holds moveTest 113088 113120 :=
  @tile moveTest 113088 32 (by kernel_check_true)

private theorem tile113120 : Holds moveTest 113120 113152 :=
  @tile moveTest 113120 32 (by kernel_check_true)

private theorem tile113152 : Holds moveTest 113152 113184 :=
  @tile moveTest 113152 32 (by kernel_check_true)

private theorem tile113184 : Holds moveTest 113184 113216 :=
  @tile moveTest 113184 32 (by kernel_check_true)

private theorem tile113216 : Holds moveTest 113216 113248 :=
  @tile moveTest 113216 32 (by kernel_check_true)

private theorem tile113248 : Holds moveTest 113248 113280 :=
  @tile moveTest 113248 32 (by kernel_check_true)

private theorem tile113280 : Holds moveTest 113280 113312 :=
  @tile moveTest 113280 32 (by kernel_check_true)

private theorem tile113312 : Holds moveTest 113312 113344 :=
  @tile moveTest 113312 32 (by kernel_check_true)

private theorem tile113344 : Holds moveTest 113344 113376 :=
  @tile moveTest 113344 32 (by kernel_check_true)

private theorem tile113376 : Holds moveTest 113376 113408 :=
  @tile moveTest 113376 32 (by kernel_check_true)

private theorem tile113408 : Holds moveTest 113408 113440 :=
  @tile moveTest 113408 32 (by kernel_check_true)

private theorem tile113440 : Holds moveTest 113440 113472 :=
  @tile moveTest 113440 32 (by kernel_check_true)

private theorem tile113472 : Holds moveTest 113472 113504 :=
  @tile moveTest 113472 32 (by kernel_check_true)

private theorem tile113504 : Holds moveTest 113504 113536 :=
  @tile moveTest 113504 32 (by kernel_check_true)

private theorem tile113536 : Holds moveTest 113536 113568 :=
  @tile moveTest 113536 32 (by kernel_check_true)

private theorem tile113568 : Holds moveTest 113568 113600 :=
  @tile moveTest 113568 32 (by kernel_check_true)

private theorem tile113600 : Holds moveTest 113600 113632 :=
  @tile moveTest 113600 32 (by kernel_check_true)

private theorem tile113632 : Holds moveTest 113632 113664 :=
  @tile moveTest 113632 32 (by kernel_check_true)

private theorem tile113664 : Holds moveTest 113664 113696 :=
  @tile moveTest 113664 32 (by kernel_check_true)

private theorem tile113696 : Holds moveTest 113696 113728 :=
  @tile moveTest 113696 32 (by kernel_check_true)

private theorem tile113728 : Holds moveTest 113728 113760 :=
  @tile moveTest 113728 32 (by kernel_check_true)

private theorem tile113760 : Holds moveTest 113760 113792 :=
  @tile moveTest 113760 32 (by kernel_check_true)

private theorem tile113792 : Holds moveTest 113792 113824 :=
  @tile moveTest 113792 32 (by kernel_check_true)

private theorem tile113824 : Holds moveTest 113824 113856 :=
  @tile moveTest 113824 32 (by kernel_check_true)

private theorem tile113856 : Holds moveTest 113856 113888 :=
  @tile moveTest 113856 32 (by kernel_check_true)

private theorem tile113888 : Holds moveTest 113888 113920 :=
  @tile moveTest 113888 32 (by kernel_check_true)

private theorem tile113920 : Holds moveTest 113920 113952 :=
  @tile moveTest 113920 32 (by kernel_check_true)

private theorem tile113952 : Holds moveTest 113952 113984 :=
  @tile moveTest 113952 32 (by kernel_check_true)

private theorem tile113984 : Holds moveTest 113984 114016 :=
  @tile moveTest 113984 32 (by kernel_check_true)

private theorem tile114016 : Holds moveTest 114016 114048 :=
  @tile moveTest 114016 32 (by kernel_check_true)

private theorem tile114048 : Holds moveTest 114048 114080 :=
  @tile moveTest 114048 32 (by kernel_check_true)

private theorem tile114080 : Holds moveTest 114080 114112 :=
  @tile moveTest 114080 32 (by kernel_check_true)

private theorem tile114112 : Holds moveTest 114112 114144 :=
  @tile moveTest 114112 32 (by kernel_check_true)

private theorem tile114144 : Holds moveTest 114144 114176 :=
  @tile moveTest 114144 32 (by kernel_check_true)

private theorem tile114176 : Holds moveTest 114176 114208 :=
  @tile moveTest 114176 32 (by kernel_check_true)

private theorem tile114208 : Holds moveTest 114208 114240 :=
  @tile moveTest 114208 32 (by kernel_check_true)

private theorem tile114240 : Holds moveTest 114240 114272 :=
  @tile moveTest 114240 32 (by kernel_check_true)

private theorem tile114272 : Holds moveTest 114272 114304 :=
  @tile moveTest 114272 32 (by kernel_check_true)

private theorem tile114304 : Holds moveTest 114304 114336 :=
  @tile moveTest 114304 32 (by kernel_check_true)

private theorem tile114336 : Holds moveTest 114336 114368 :=
  @tile moveTest 114336 32 (by kernel_check_true)

private theorem tile114368 : Holds moveTest 114368 114400 :=
  @tile moveTest 114368 32 (by kernel_check_true)

private theorem tile114400 : Holds moveTest 114400 114432 :=
  @tile moveTest 114400 32 (by kernel_check_true)

private theorem tile114432 : Holds moveTest 114432 114464 :=
  @tile moveTest 114432 32 (by kernel_check_true)

private theorem tile114464 : Holds moveTest 114464 114496 :=
  @tile moveTest 114464 32 (by kernel_check_true)

private theorem tile114496 : Holds moveTest 114496 114528 :=
  @tile moveTest 114496 32 (by kernel_check_true)

private theorem tile114528 : Holds moveTest 114528 114560 :=
  @tile moveTest 114528 32 (by kernel_check_true)

private theorem tile114560 : Holds moveTest 114560 114592 :=
  @tile moveTest 114560 32 (by kernel_check_true)

private theorem tile114592 : Holds moveTest 114592 114624 :=
  @tile moveTest 114592 32 (by kernel_check_true)

private theorem tile114624 : Holds moveTest 114624 114656 :=
  @tile moveTest 114624 32 (by kernel_check_true)

private theorem tile114656 : Holds moveTest 114656 114688 :=
  @tile moveTest 114656 32 (by kernel_check_true)

theorem rows112640 : Holds moveTest 112640 114688 :=
  (join (join (join (join (join (join tile112640 tile112672) (join tile112704 tile112736)) (join (join tile112768 tile112800) (join tile112832 tile112864))) (join (join (join tile112896 tile112928) (join tile112960 tile112992)) (join (join tile113024 tile113056) (join tile113088 tile113120)))) (join (join (join (join tile113152 tile113184) (join tile113216 tile113248)) (join (join tile113280 tile113312) (join tile113344 tile113376))) (join (join (join tile113408 tile113440) (join tile113472 tile113504)) (join (join tile113536 tile113568) (join tile113600 tile113632))))) (join (join (join (join (join tile113664 tile113696) (join tile113728 tile113760)) (join (join tile113792 tile113824) (join tile113856 tile113888))) (join (join (join tile113920 tile113952) (join tile113984 tile114016)) (join (join tile114048 tile114080) (join tile114112 tile114144)))) (join (join (join (join tile114176 tile114208) (join tile114240 tile114272)) (join (join tile114304 tile114336) (join tile114368 tile114400))) (join (join (join tile114432 tile114464) (join tile114496 tile114528)) (join (join tile114560 tile114592) (join tile114624 tile114656))))))

end Levine.RankThreeLowData
