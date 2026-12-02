import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t6144 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6144 6176 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6144 32 (by kernel_check_true)
private theorem t6176 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6176 6208 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6176 32 (by kernel_check_true)
private theorem t6208 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6208 6240 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6208 32 (by kernel_check_true)
private theorem t6240 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6240 6272 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6240 32 (by kernel_check_true)
private theorem t6272 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6272 6304 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6272 32 (by kernel_check_true)
private theorem t6304 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6304 6336 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6304 32 (by kernel_check_true)
private theorem t6336 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6336 6368 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6336 32 (by kernel_check_true)
private theorem t6368 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6368 6400 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6368 32 (by kernel_check_true)
private theorem t6400 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6400 6432 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6400 32 (by kernel_check_true)
private theorem t6432 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6432 6464 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6432 32 (by kernel_check_true)
private theorem t6464 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6464 6496 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6464 32 (by kernel_check_true)
private theorem t6496 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6496 6528 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6496 32 (by kernel_check_true)
private theorem t6528 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6528 6560 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6528 32 (by kernel_check_true)
private theorem t6560 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6560 6592 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6560 32 (by kernel_check_true)
private theorem t6592 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6592 6624 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6592 32 (by kernel_check_true)
private theorem t6624 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6624 6656 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6624 32 (by kernel_check_true)

theorem right6144 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6144 6656 :=
  (join (join (join (join t6144 t6176) (join t6208 t6240)) (join (join t6272 t6304) (join t6336 t6368))) (join (join (join t6400 t6432) (join t6464 t6496)) (join (join t6528 t6560) (join t6592 t6624))))

end Levine.Mixed.WordLoss5
