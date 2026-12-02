import Levine.MixedCertificates.WordLoss9Tables

namespace Levine.Mixed.WordLoss9

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t5632 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5632 5664 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5632 32 (by kernel_check_true)
private theorem t5664 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5664 5696 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5664 32 (by kernel_check_true)
private theorem t5696 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5696 5728 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5696 32 (by kernel_check_true)
private theorem t5728 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5728 5760 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5728 32 (by kernel_check_true)
private theorem t5760 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5760 5792 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5760 32 (by kernel_check_true)
private theorem t5792 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5792 5824 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5792 32 (by kernel_check_true)
private theorem t5824 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5824 5856 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5824 32 (by kernel_check_true)
private theorem t5856 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5856 5888 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5856 32 (by kernel_check_true)
private theorem t5888 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5888 5920 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5888 32 (by kernel_check_true)
private theorem t5920 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5920 5952 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5920 32 (by kernel_check_true)
private theorem t5952 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5952 5984 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5952 32 (by kernel_check_true)
private theorem t5984 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5984 6016 := @tile (fun i => (right i).test CorePrices.Tables.core9) 5984 32 (by kernel_check_true)
private theorem t6016 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6016 6048 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6016 32 (by kernel_check_true)
private theorem t6048 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6048 6080 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6048 32 (by kernel_check_true)
private theorem t6080 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6080 6112 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6080 32 (by kernel_check_true)
private theorem t6112 : Holds (fun i => (right i).test CorePrices.Tables.core9) 6112 6144 := @tile (fun i => (right i).test CorePrices.Tables.core9) 6112 32 (by kernel_check_true)

theorem right5632 : Holds (fun i => (right i).test CorePrices.Tables.core9) 5632 6144 :=
  (join (join (join (join t5632 t5664) (join t5696 t5728)) (join (join t5760 t5792) (join t5824 t5856))) (join (join (join t5888 t5920) (join t5952 t5984)) (join (join t6016 t6048) (join t6080 t6112))))

end Levine.Mixed.WordLoss9
