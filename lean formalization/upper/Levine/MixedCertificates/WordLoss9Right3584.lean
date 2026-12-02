import Levine.MixedCertificates.WordLoss9Tables

namespace Levine.Mixed.WordLoss9

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t3584 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3584 3616 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3584 32 (by kernel_check_true)
private theorem t3616 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3616 3648 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3616 32 (by kernel_check_true)
private theorem t3648 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3648 3680 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3648 32 (by kernel_check_true)
private theorem t3680 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3680 3712 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3680 32 (by kernel_check_true)
private theorem t3712 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3712 3744 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3712 32 (by kernel_check_true)
private theorem t3744 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3744 3776 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3744 32 (by kernel_check_true)
private theorem t3776 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3776 3808 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3776 32 (by kernel_check_true)
private theorem t3808 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3808 3840 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3808 32 (by kernel_check_true)
private theorem t3840 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3840 3872 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3840 32 (by kernel_check_true)
private theorem t3872 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3872 3904 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3872 32 (by kernel_check_true)
private theorem t3904 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3904 3936 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3904 32 (by kernel_check_true)
private theorem t3936 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3936 3968 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3936 32 (by kernel_check_true)
private theorem t3968 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3968 4000 := @tile (fun i => (right i).test CorePrices.Tables.core9) 3968 32 (by kernel_check_true)
private theorem t4000 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4000 4032 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4000 32 (by kernel_check_true)
private theorem t4032 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4032 4064 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4032 32 (by kernel_check_true)
private theorem t4064 : Holds (fun i => (right i).test CorePrices.Tables.core9) 4064 4096 := @tile (fun i => (right i).test CorePrices.Tables.core9) 4064 32 (by kernel_check_true)

theorem right3584 : Holds (fun i => (right i).test CorePrices.Tables.core9) 3584 4096 :=
  (join (join (join (join t3584 t3616) (join t3648 t3680)) (join (join t3712 t3744) (join t3776 t3808))) (join (join (join t3840 t3872) (join t3904 t3936)) (join (join t3968 t4000) (join t4032 t4064))))

end Levine.Mixed.WordLoss9
