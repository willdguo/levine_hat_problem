import Levine.MixedCertificates.WordLoss9Tables

namespace Levine.Mixed.WordLoss9

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t2048 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2048 2080 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2048 32 (by kernel_check_true)
private theorem t2080 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2080 2112 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2080 32 (by kernel_check_true)
private theorem t2112 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2112 2144 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2112 32 (by kernel_check_true)
private theorem t2144 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2144 2176 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2144 32 (by kernel_check_true)
private theorem t2176 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2176 2208 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2176 32 (by kernel_check_true)
private theorem t2208 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2208 2240 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2208 32 (by kernel_check_true)
private theorem t2240 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2240 2272 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2240 32 (by kernel_check_true)
private theorem t2272 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2272 2304 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2272 32 (by kernel_check_true)
private theorem t2304 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2304 2336 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2304 32 (by kernel_check_true)
private theorem t2336 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2336 2368 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2336 32 (by kernel_check_true)
private theorem t2368 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2368 2400 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2368 32 (by kernel_check_true)
private theorem t2400 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2400 2432 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2400 32 (by kernel_check_true)
private theorem t2432 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2432 2464 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2432 32 (by kernel_check_true)
private theorem t2464 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2464 2496 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2464 32 (by kernel_check_true)
private theorem t2496 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2496 2528 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2496 32 (by kernel_check_true)
private theorem t2528 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2528 2560 := @tile (fun i => (right i).test CorePrices.Tables.core9) 2528 32 (by kernel_check_true)

theorem right2048 : Holds (fun i => (right i).test CorePrices.Tables.core9) 2048 2560 :=
  (join (join (join (join t2048 t2080) (join t2112 t2144)) (join (join t2176 t2208) (join t2240 t2272))) (join (join (join t2304 t2336) (join t2368 t2400)) (join (join t2432 t2464) (join t2496 t2528))))

end Levine.Mixed.WordLoss9
