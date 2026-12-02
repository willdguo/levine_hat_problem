import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t1024 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1024 1056 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1024 32 (by kernel_check_true)
private theorem t1056 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1056 1088 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1056 32 (by kernel_check_true)
private theorem t1088 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1088 1120 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1088 32 (by kernel_check_true)
private theorem t1120 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1120 1152 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1120 32 (by kernel_check_true)
private theorem t1152 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1152 1184 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1152 32 (by kernel_check_true)
private theorem t1184 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1184 1216 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1184 32 (by kernel_check_true)
private theorem t1216 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1216 1248 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1216 32 (by kernel_check_true)
private theorem t1248 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1248 1280 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1248 32 (by kernel_check_true)
private theorem t1280 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1280 1312 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1280 32 (by kernel_check_true)
private theorem t1312 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1312 1344 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1312 32 (by kernel_check_true)
private theorem t1344 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1344 1376 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1344 32 (by kernel_check_true)
private theorem t1376 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1376 1408 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1376 32 (by kernel_check_true)
private theorem t1408 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1408 1440 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1408 32 (by kernel_check_true)
private theorem t1440 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1440 1472 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1440 32 (by kernel_check_true)
private theorem t1472 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1472 1504 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1472 32 (by kernel_check_true)
private theorem t1504 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1504 1536 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1504 32 (by kernel_check_true)

theorem right1024 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1024 1536 :=
  (join (join (join (join t1024 t1056) (join t1088 t1120)) (join (join t1152 t1184) (join t1216 t1248))) (join (join (join t1280 t1312) (join t1344 t1376)) (join (join t1408 t1440) (join t1472 t1504))))

end Levine.Mixed.WordLoss5
