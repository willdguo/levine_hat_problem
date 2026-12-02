import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t512 : Holds (fun i => (right i).test CorePrices.Tables.core5) 512 544 := @tile (fun i => (right i).test CorePrices.Tables.core5) 512 32 (by kernel_check_true)
private theorem t544 : Holds (fun i => (right i).test CorePrices.Tables.core5) 544 576 := @tile (fun i => (right i).test CorePrices.Tables.core5) 544 32 (by kernel_check_true)
private theorem t576 : Holds (fun i => (right i).test CorePrices.Tables.core5) 576 608 := @tile (fun i => (right i).test CorePrices.Tables.core5) 576 32 (by kernel_check_true)
private theorem t608 : Holds (fun i => (right i).test CorePrices.Tables.core5) 608 640 := @tile (fun i => (right i).test CorePrices.Tables.core5) 608 32 (by kernel_check_true)
private theorem t640 : Holds (fun i => (right i).test CorePrices.Tables.core5) 640 672 := @tile (fun i => (right i).test CorePrices.Tables.core5) 640 32 (by kernel_check_true)
private theorem t672 : Holds (fun i => (right i).test CorePrices.Tables.core5) 672 704 := @tile (fun i => (right i).test CorePrices.Tables.core5) 672 32 (by kernel_check_true)
private theorem t704 : Holds (fun i => (right i).test CorePrices.Tables.core5) 704 736 := @tile (fun i => (right i).test CorePrices.Tables.core5) 704 32 (by kernel_check_true)
private theorem t736 : Holds (fun i => (right i).test CorePrices.Tables.core5) 736 768 := @tile (fun i => (right i).test CorePrices.Tables.core5) 736 32 (by kernel_check_true)
private theorem t768 : Holds (fun i => (right i).test CorePrices.Tables.core5) 768 800 := @tile (fun i => (right i).test CorePrices.Tables.core5) 768 32 (by kernel_check_true)
private theorem t800 : Holds (fun i => (right i).test CorePrices.Tables.core5) 800 832 := @tile (fun i => (right i).test CorePrices.Tables.core5) 800 32 (by kernel_check_true)
private theorem t832 : Holds (fun i => (right i).test CorePrices.Tables.core5) 832 864 := @tile (fun i => (right i).test CorePrices.Tables.core5) 832 32 (by kernel_check_true)
private theorem t864 : Holds (fun i => (right i).test CorePrices.Tables.core5) 864 896 := @tile (fun i => (right i).test CorePrices.Tables.core5) 864 32 (by kernel_check_true)
private theorem t896 : Holds (fun i => (right i).test CorePrices.Tables.core5) 896 928 := @tile (fun i => (right i).test CorePrices.Tables.core5) 896 32 (by kernel_check_true)
private theorem t928 : Holds (fun i => (right i).test CorePrices.Tables.core5) 928 960 := @tile (fun i => (right i).test CorePrices.Tables.core5) 928 32 (by kernel_check_true)
private theorem t960 : Holds (fun i => (right i).test CorePrices.Tables.core5) 960 992 := @tile (fun i => (right i).test CorePrices.Tables.core5) 960 32 (by kernel_check_true)
private theorem t992 : Holds (fun i => (right i).test CorePrices.Tables.core5) 992 1024 := @tile (fun i => (right i).test CorePrices.Tables.core5) 992 32 (by kernel_check_true)

theorem right512 : Holds (fun i => (right i).test CorePrices.Tables.core5) 512 1024 :=
  (join (join (join (join t512 t544) (join t576 t608)) (join (join t640 t672) (join t704 t736))) (join (join (join t768 t800) (join t832 t864)) (join (join t896 t928) (join t960 t992))))

end Levine.Mixed.WordLoss5
