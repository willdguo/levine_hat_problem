import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile16384 : Holds moveTest 16384 16416 :=
  @tile moveTest 16384 32 (by kernel_check_true)

private theorem tile16416 : Holds moveTest 16416 16448 :=
  @tile moveTest 16416 32 (by kernel_check_true)

private theorem tile16448 : Holds moveTest 16448 16480 :=
  @tile moveTest 16448 32 (by kernel_check_true)

private theorem tile16480 : Holds moveTest 16480 16512 :=
  @tile moveTest 16480 32 (by kernel_check_true)

private theorem tile16512 : Holds moveTest 16512 16544 :=
  @tile moveTest 16512 32 (by kernel_check_true)

private theorem tile16544 : Holds moveTest 16544 16576 :=
  @tile moveTest 16544 32 (by kernel_check_true)

private theorem tile16576 : Holds moveTest 16576 16608 :=
  @tile moveTest 16576 32 (by kernel_check_true)

private theorem tile16608 : Holds moveTest 16608 16640 :=
  @tile moveTest 16608 32 (by kernel_check_true)

private theorem tile16640 : Holds moveTest 16640 16672 :=
  @tile moveTest 16640 32 (by kernel_check_true)

private theorem tile16672 : Holds moveTest 16672 16704 :=
  @tile moveTest 16672 32 (by kernel_check_true)

private theorem tile16704 : Holds moveTest 16704 16736 :=
  @tile moveTest 16704 32 (by kernel_check_true)

private theorem tile16736 : Holds moveTest 16736 16768 :=
  @tile moveTest 16736 32 (by kernel_check_true)

private theorem tile16768 : Holds moveTest 16768 16800 :=
  @tile moveTest 16768 32 (by kernel_check_true)

private theorem tile16800 : Holds moveTest 16800 16832 :=
  @tile moveTest 16800 32 (by kernel_check_true)

private theorem tile16832 : Holds moveTest 16832 16864 :=
  @tile moveTest 16832 32 (by kernel_check_true)

private theorem tile16864 : Holds moveTest 16864 16896 :=
  @tile moveTest 16864 32 (by kernel_check_true)

private theorem tile16896 : Holds moveTest 16896 16928 :=
  @tile moveTest 16896 32 (by kernel_check_true)

private theorem tile16928 : Holds moveTest 16928 16960 :=
  @tile moveTest 16928 32 (by kernel_check_true)

private theorem tile16960 : Holds moveTest 16960 16992 :=
  @tile moveTest 16960 32 (by kernel_check_true)

private theorem tile16992 : Holds moveTest 16992 17024 :=
  @tile moveTest 16992 32 (by kernel_check_true)

private theorem tile17024 : Holds moveTest 17024 17056 :=
  @tile moveTest 17024 32 (by kernel_check_true)

private theorem tile17056 : Holds moveTest 17056 17088 :=
  @tile moveTest 17056 32 (by kernel_check_true)

private theorem tile17088 : Holds moveTest 17088 17120 :=
  @tile moveTest 17088 32 (by kernel_check_true)

private theorem tile17120 : Holds moveTest 17120 17152 :=
  @tile moveTest 17120 32 (by kernel_check_true)

private theorem tile17152 : Holds moveTest 17152 17184 :=
  @tile moveTest 17152 32 (by kernel_check_true)

private theorem tile17184 : Holds moveTest 17184 17216 :=
  @tile moveTest 17184 32 (by kernel_check_true)

private theorem tile17216 : Holds moveTest 17216 17248 :=
  @tile moveTest 17216 32 (by kernel_check_true)

private theorem tile17248 : Holds moveTest 17248 17280 :=
  @tile moveTest 17248 32 (by kernel_check_true)

private theorem tile17280 : Holds moveTest 17280 17312 :=
  @tile moveTest 17280 32 (by kernel_check_true)

private theorem tile17312 : Holds moveTest 17312 17344 :=
  @tile moveTest 17312 32 (by kernel_check_true)

private theorem tile17344 : Holds moveTest 17344 17376 :=
  @tile moveTest 17344 32 (by kernel_check_true)

private theorem tile17376 : Holds moveTest 17376 17408 :=
  @tile moveTest 17376 32 (by kernel_check_true)

private theorem tile17408 : Holds moveTest 17408 17440 :=
  @tile moveTest 17408 32 (by kernel_check_true)

private theorem tile17440 : Holds moveTest 17440 17472 :=
  @tile moveTest 17440 32 (by kernel_check_true)

private theorem tile17472 : Holds moveTest 17472 17504 :=
  @tile moveTest 17472 32 (by kernel_check_true)

private theorem tile17504 : Holds moveTest 17504 17536 :=
  @tile moveTest 17504 32 (by kernel_check_true)

private theorem tile17536 : Holds moveTest 17536 17568 :=
  @tile moveTest 17536 32 (by kernel_check_true)

private theorem tile17568 : Holds moveTest 17568 17600 :=
  @tile moveTest 17568 32 (by kernel_check_true)

private theorem tile17600 : Holds moveTest 17600 17632 :=
  @tile moveTest 17600 32 (by kernel_check_true)

private theorem tile17632 : Holds moveTest 17632 17664 :=
  @tile moveTest 17632 32 (by kernel_check_true)

private theorem tile17664 : Holds moveTest 17664 17696 :=
  @tile moveTest 17664 32 (by kernel_check_true)

private theorem tile17696 : Holds moveTest 17696 17728 :=
  @tile moveTest 17696 32 (by kernel_check_true)

private theorem tile17728 : Holds moveTest 17728 17760 :=
  @tile moveTest 17728 32 (by kernel_check_true)

private theorem tile17760 : Holds moveTest 17760 17792 :=
  @tile moveTest 17760 32 (by kernel_check_true)

private theorem tile17792 : Holds moveTest 17792 17824 :=
  @tile moveTest 17792 32 (by kernel_check_true)

private theorem tile17824 : Holds moveTest 17824 17856 :=
  @tile moveTest 17824 32 (by kernel_check_true)

private theorem tile17856 : Holds moveTest 17856 17888 :=
  @tile moveTest 17856 32 (by kernel_check_true)

private theorem tile17888 : Holds moveTest 17888 17920 :=
  @tile moveTest 17888 32 (by kernel_check_true)

private theorem tile17920 : Holds moveTest 17920 17952 :=
  @tile moveTest 17920 32 (by kernel_check_true)

private theorem tile17952 : Holds moveTest 17952 17984 :=
  @tile moveTest 17952 32 (by kernel_check_true)

private theorem tile17984 : Holds moveTest 17984 18016 :=
  @tile moveTest 17984 32 (by kernel_check_true)

private theorem tile18016 : Holds moveTest 18016 18048 :=
  @tile moveTest 18016 32 (by kernel_check_true)

private theorem tile18048 : Holds moveTest 18048 18080 :=
  @tile moveTest 18048 32 (by kernel_check_true)

private theorem tile18080 : Holds moveTest 18080 18112 :=
  @tile moveTest 18080 32 (by kernel_check_true)

private theorem tile18112 : Holds moveTest 18112 18144 :=
  @tile moveTest 18112 32 (by kernel_check_true)

private theorem tile18144 : Holds moveTest 18144 18176 :=
  @tile moveTest 18144 32 (by kernel_check_true)

private theorem tile18176 : Holds moveTest 18176 18208 :=
  @tile moveTest 18176 32 (by kernel_check_true)

private theorem tile18208 : Holds moveTest 18208 18240 :=
  @tile moveTest 18208 32 (by kernel_check_true)

private theorem tile18240 : Holds moveTest 18240 18272 :=
  @tile moveTest 18240 32 (by kernel_check_true)

private theorem tile18272 : Holds moveTest 18272 18304 :=
  @tile moveTest 18272 32 (by kernel_check_true)

private theorem tile18304 : Holds moveTest 18304 18336 :=
  @tile moveTest 18304 32 (by kernel_check_true)

private theorem tile18336 : Holds moveTest 18336 18368 :=
  @tile moveTest 18336 32 (by kernel_check_true)

private theorem tile18368 : Holds moveTest 18368 18400 :=
  @tile moveTest 18368 32 (by kernel_check_true)

private theorem tile18400 : Holds moveTest 18400 18432 :=
  @tile moveTest 18400 32 (by kernel_check_true)

theorem rows16384 : Holds moveTest 16384 18432 :=
  (join (join (join (join (join (join tile16384 tile16416) (join tile16448 tile16480)) (join (join tile16512 tile16544) (join tile16576 tile16608))) (join (join (join tile16640 tile16672) (join tile16704 tile16736)) (join (join tile16768 tile16800) (join tile16832 tile16864)))) (join (join (join (join tile16896 tile16928) (join tile16960 tile16992)) (join (join tile17024 tile17056) (join tile17088 tile17120))) (join (join (join tile17152 tile17184) (join tile17216 tile17248)) (join (join tile17280 tile17312) (join tile17344 tile17376))))) (join (join (join (join (join tile17408 tile17440) (join tile17472 tile17504)) (join (join tile17536 tile17568) (join tile17600 tile17632))) (join (join (join tile17664 tile17696) (join tile17728 tile17760)) (join (join tile17792 tile17824) (join tile17856 tile17888)))) (join (join (join (join tile17920 tile17952) (join tile17984 tile18016)) (join (join tile18048 tile18080) (join tile18112 tile18144))) (join (join (join tile18176 tile18208) (join tile18240 tile18272)) (join (join tile18304 tile18336) (join tile18368 tile18400))))))

end Levine.RankThreeLowData
