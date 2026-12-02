import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t6656 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6656 6688 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6656 32 (by kernel_check_true)
private theorem t6688 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6688 6720 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6688 32 (by kernel_check_true)
private theorem t6720 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6720 6752 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6720 32 (by kernel_check_true)
private theorem t6752 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6752 6784 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6752 32 (by kernel_check_true)
private theorem t6784 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6784 6816 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6784 32 (by kernel_check_true)
private theorem t6816 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6816 6848 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6816 32 (by kernel_check_true)
private theorem t6848 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6848 6880 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6848 32 (by kernel_check_true)
private theorem t6880 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6880 6912 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6880 32 (by kernel_check_true)
private theorem t6912 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6912 6944 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6912 32 (by kernel_check_true)
private theorem t6944 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6944 6976 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6944 32 (by kernel_check_true)
private theorem t6976 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6976 6979 := @tile (fun i => (right i).test CorePrices.Tables.core5) 6976 3 (by kernel_check_true)

theorem right6656 : Holds (fun i => (right i).test CorePrices.Tables.core5) 6656 6979 :=
  (join (join (join t6656 t6688) (join t6720 (join t6752 t6784))) (join (join t6816 (join t6848 t6880)) (join t6912 (join t6944 t6976))))

end Levine.Mixed.WordLoss5
