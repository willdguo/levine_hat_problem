import Levine.MixedCertificates.WordLoss9Tables

namespace Levine.Mixed.WordLoss9

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t4608 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4608 4640 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4608 32 (by kernel_check_true)
private theorem t4640 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4640 4672 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4640 32 (by kernel_check_true)
private theorem t4672 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4672 4704 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4672 32 (by kernel_check_true)
private theorem t4704 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4704 4736 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4704 32 (by kernel_check_true)
private theorem t4736 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4736 4768 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4736 32 (by kernel_check_true)
private theorem t4768 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4768 4800 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4768 32 (by kernel_check_true)
private theorem t4800 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4800 4832 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4800 32 (by kernel_check_true)
private theorem t4832 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4832 4864 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4832 32 (by kernel_check_true)
private theorem t4864 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4864 4896 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4864 32 (by kernel_check_true)
private theorem t4896 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4896 4928 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4896 32 (by kernel_check_true)
private theorem t4928 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4928 4960 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4928 32 (by kernel_check_true)
private theorem t4960 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4960 4992 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4960 32 (by kernel_check_true)
private theorem t4992 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4992 5024 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4992 32 (by kernel_check_true)
private theorem t5024 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5024 5056 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5024 32 (by kernel_check_true)
private theorem t5056 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5056 5088 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5056 32 (by kernel_check_true)
private theorem t5088 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5088 5120 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5088 32 (by kernel_check_true)

theorem right4608 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4608 5120 :=
  (join (join (join (join t4608 t4640) (join t4672 t4704)) (join (join t4736 t4768) (join t4800 t4832))) (join (join (join t4864 t4896) (join t4928 t4960)) (join (join t4992 t5024) (join t5056 t5088))))

end Levine.Mixed.WordLoss9
