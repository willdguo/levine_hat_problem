import Levine.MixedCertificates.WordLoss9Tables

namespace Levine.Mixed.WordLoss9

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t6144 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6144 6176 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6144 32 (by kernel_check_true)
private theorem t6176 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6176 6208 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6176 32 (by kernel_check_true)
private theorem t6208 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6208 6240 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6208 32 (by kernel_check_true)
private theorem t6240 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6240 6272 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6240 32 (by kernel_check_true)
private theorem t6272 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6272 6284 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6272 12 (by kernel_check_true)

theorem right6144 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6144 6284 :=
  (join (join t6144 t6176) (join t6208 (join t6240 t6272)))

end Levine.Mixed.WordLoss9
