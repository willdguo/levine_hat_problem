import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t0 : Holds (fun i => (left i).test CorePrices.Tables.core0) 0 32 := @tile (fun i => (left i).test CorePrices.Tables.core0) 0 32 (by kernel_check_true)
private theorem t32 : Holds (fun i => (left i).test CorePrices.Tables.core0) 32 64 := @tile (fun i => (left i).test CorePrices.Tables.core0) 32 32 (by kernel_check_true)
private theorem t64 : Holds (fun i => (left i).test CorePrices.Tables.core0) 64 70 := @tile (fun i => (left i).test CorePrices.Tables.core0) 64 6 (by kernel_check_true)

theorem left0 : Holds (fun i => (left i).test CorePrices.Tables.core0) 0 70 :=
  (join t0 (join t32 t64))

end Levine.Mixed.WordLoss5
