import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t4096 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4096 4128 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4096 32 (by kernel_check_true)
private theorem t4128 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4128 4160 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4128 32 (by kernel_check_true)
private theorem t4160 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4160 4192 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4160 32 (by kernel_check_true)
private theorem t4192 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4192 4224 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4192 32 (by kernel_check_true)
private theorem t4224 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4224 4256 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4224 32 (by kernel_check_true)
private theorem t4256 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4256 4288 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4256 32 (by kernel_check_true)
private theorem t4288 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4288 4320 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4288 32 (by kernel_check_true)
private theorem t4320 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4320 4352 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4320 32 (by kernel_check_true)
private theorem t4352 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4352 4384 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4352 32 (by kernel_check_true)
private theorem t4384 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4384 4416 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4384 32 (by kernel_check_true)
private theorem t4416 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4416 4448 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4416 32 (by kernel_check_true)
private theorem t4448 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4448 4480 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4448 32 (by kernel_check_true)
private theorem t4480 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4480 4512 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4480 32 (by kernel_check_true)
private theorem t4512 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4512 4544 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4512 32 (by kernel_check_true)
private theorem t4544 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4544 4576 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4544 32 (by kernel_check_true)
private theorem t4576 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4576 4608 := @tile (fun i => (right i).test CorePrices.Tables.core5) 4576 32 (by kernel_check_true)

theorem right4096 : Holds (fun i => (right i).test CorePrices.Tables.core5) 4096 4608 :=
  (join (join (join (join t4096 t4128) (join t4160 t4192)) (join (join t4224 t4256) (join t4288 t4320))) (join (join (join t4352 t4384) (join t4416 t4448)) (join (join t4480 t4512) (join t4544 t4576))))

end Levine.Mixed.WordLoss5
