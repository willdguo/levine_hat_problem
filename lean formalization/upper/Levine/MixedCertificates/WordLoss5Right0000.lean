import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t0 : Holds (fun i => (right i).test CorePrices.Tables.core5) 0 32 := @tile (fun i => (right i).test CorePrices.Tables.core5) 0 32 (by kernel_check_true)
private theorem t32 : Holds (fun i => (right i).test CorePrices.Tables.core5) 32 64 := @tile (fun i => (right i).test CorePrices.Tables.core5) 32 32 (by kernel_check_true)
private theorem t64 : Holds (fun i => (right i).test CorePrices.Tables.core5) 64 96 := @tile (fun i => (right i).test CorePrices.Tables.core5) 64 32 (by kernel_check_true)
private theorem t96 : Holds (fun i => (right i).test CorePrices.Tables.core5) 96 128 := @tile (fun i => (right i).test CorePrices.Tables.core5) 96 32 (by kernel_check_true)
private theorem t128 : Holds (fun i => (right i).test CorePrices.Tables.core5) 128 160 := @tile (fun i => (right i).test CorePrices.Tables.core5) 128 32 (by kernel_check_true)
private theorem t160 : Holds (fun i => (right i).test CorePrices.Tables.core5) 160 192 := @tile (fun i => (right i).test CorePrices.Tables.core5) 160 32 (by kernel_check_true)
private theorem t192 : Holds (fun i => (right i).test CorePrices.Tables.core5) 192 224 := @tile (fun i => (right i).test CorePrices.Tables.core5) 192 32 (by kernel_check_true)
private theorem t224 : Holds (fun i => (right i).test CorePrices.Tables.core5) 224 256 := @tile (fun i => (right i).test CorePrices.Tables.core5) 224 32 (by kernel_check_true)
private theorem t256 : Holds (fun i => (right i).test CorePrices.Tables.core5) 256 288 := @tile (fun i => (right i).test CorePrices.Tables.core5) 256 32 (by kernel_check_true)
private theorem t288 : Holds (fun i => (right i).test CorePrices.Tables.core5) 288 320 := @tile (fun i => (right i).test CorePrices.Tables.core5) 288 32 (by kernel_check_true)
private theorem t320 : Holds (fun i => (right i).test CorePrices.Tables.core5) 320 352 := @tile (fun i => (right i).test CorePrices.Tables.core5) 320 32 (by kernel_check_true)
private theorem t352 : Holds (fun i => (right i).test CorePrices.Tables.core5) 352 384 := @tile (fun i => (right i).test CorePrices.Tables.core5) 352 32 (by kernel_check_true)
private theorem t384 : Holds (fun i => (right i).test CorePrices.Tables.core5) 384 416 := @tile (fun i => (right i).test CorePrices.Tables.core5) 384 32 (by kernel_check_true)
private theorem t416 : Holds (fun i => (right i).test CorePrices.Tables.core5) 416 448 := @tile (fun i => (right i).test CorePrices.Tables.core5) 416 32 (by kernel_check_true)
private theorem t448 : Holds (fun i => (right i).test CorePrices.Tables.core5) 448 480 := @tile (fun i => (right i).test CorePrices.Tables.core5) 448 32 (by kernel_check_true)
private theorem t480 : Holds (fun i => (right i).test CorePrices.Tables.core5) 480 512 := @tile (fun i => (right i).test CorePrices.Tables.core5) 480 32 (by kernel_check_true)

theorem right0 : Holds (fun i => (right i).test CorePrices.Tables.core5) 0 512 :=
  (join (join (join (join t0 t32) (join t64 t96)) (join (join t128 t160) (join t192 t224))) (join (join (join t256 t288) (join t320 t352)) (join (join t384 t416) (join t448 t480))))

end Levine.Mixed.WordLoss5
