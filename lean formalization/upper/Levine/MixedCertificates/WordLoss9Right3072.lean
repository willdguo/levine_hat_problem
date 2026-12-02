import Levine.MixedCertificates.WordLoss9Tables

namespace Levine.Mixed.WordLoss9

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t3072 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3072 3104 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3072 32 (by kernel_check_true)
private theorem t3104 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3104 3136 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3104 32 (by kernel_check_true)
private theorem t3136 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3136 3168 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3136 32 (by kernel_check_true)
private theorem t3168 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3168 3200 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3168 32 (by kernel_check_true)
private theorem t3200 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3200 3232 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3200 32 (by kernel_check_true)
private theorem t3232 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3232 3264 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3232 32 (by kernel_check_true)
private theorem t3264 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3264 3296 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3264 32 (by kernel_check_true)
private theorem t3296 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3296 3328 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3296 32 (by kernel_check_true)
private theorem t3328 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3328 3360 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3328 32 (by kernel_check_true)
private theorem t3360 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3360 3392 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3360 32 (by kernel_check_true)
private theorem t3392 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3392 3424 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3392 32 (by kernel_check_true)
private theorem t3424 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3424 3456 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3424 32 (by kernel_check_true)
private theorem t3456 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3456 3488 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3456 32 (by kernel_check_true)
private theorem t3488 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3488 3520 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3488 32 (by kernel_check_true)
private theorem t3520 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3520 3552 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3520 32 (by kernel_check_true)
private theorem t3552 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3552 3584 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3552 32 (by kernel_check_true)

theorem right3072 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3072 3584 :=
  (join (join (join (join t3072 t3104) (join t3136 t3168)) (join (join t3200 t3232) (join t3264 t3296))) (join (join (join t3328 t3360) (join t3392 t3424)) (join (join t3456 t3488) (join t3520 t3552))))

end Levine.Mixed.WordLoss9
