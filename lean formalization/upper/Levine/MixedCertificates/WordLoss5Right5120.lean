import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t5120 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5120 5152 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5120 32 (by kernel_check_true)
private theorem t5152 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5152 5184 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5152 32 (by kernel_check_true)
private theorem t5184 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5184 5216 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5184 32 (by kernel_check_true)
private theorem t5216 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5216 5248 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5216 32 (by kernel_check_true)
private theorem t5248 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5248 5280 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5248 32 (by kernel_check_true)
private theorem t5280 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5280 5312 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5280 32 (by kernel_check_true)
private theorem t5312 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5312 5344 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5312 32 (by kernel_check_true)
private theorem t5344 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5344 5376 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5344 32 (by kernel_check_true)
private theorem t5376 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5376 5408 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5376 32 (by kernel_check_true)
private theorem t5408 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5408 5440 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5408 32 (by kernel_check_true)
private theorem t5440 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5440 5472 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5440 32 (by kernel_check_true)
private theorem t5472 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5472 5504 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5472 32 (by kernel_check_true)
private theorem t5504 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5504 5536 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5504 32 (by kernel_check_true)
private theorem t5536 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5536 5568 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5536 32 (by kernel_check_true)
private theorem t5568 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5568 5600 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5568 32 (by kernel_check_true)
private theorem t5600 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5600 5632 := @tile (fun i => (right i).test CorePrices.Tables.core5) 5600 32 (by kernel_check_true)

theorem right5120 : Holds (fun i => (right i).test CorePrices.Tables.core5) 5120 5632 :=
  (join (join (join (join t5120 t5152) (join t5184 t5216)) (join (join t5248 t5280) (join t5312 t5344))) (join (join (join t5376 t5408) (join t5440 t5472)) (join (join t5504 t5536) (join t5568 t5600))))

end Levine.Mixed.WordLoss5
