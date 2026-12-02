import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t1536 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1536 1568 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1536 32 (by kernel_check_true)
private theorem t1568 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1568 1600 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1568 32 (by kernel_check_true)
private theorem t1600 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1600 1632 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1600 32 (by kernel_check_true)
private theorem t1632 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1632 1664 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1632 32 (by kernel_check_true)
private theorem t1664 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1664 1696 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1664 32 (by kernel_check_true)
private theorem t1696 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1696 1728 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1696 32 (by kernel_check_true)
private theorem t1728 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1728 1760 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1728 32 (by kernel_check_true)
private theorem t1760 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1760 1792 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1760 32 (by kernel_check_true)
private theorem t1792 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1792 1824 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1792 32 (by kernel_check_true)
private theorem t1824 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1824 1856 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1824 32 (by kernel_check_true)
private theorem t1856 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1856 1888 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1856 32 (by kernel_check_true)
private theorem t1888 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1888 1920 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1888 32 (by kernel_check_true)
private theorem t1920 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1920 1952 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1920 32 (by kernel_check_true)
private theorem t1952 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1952 1984 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1952 32 (by kernel_check_true)
private theorem t1984 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1984 2016 := @tile (fun i => (right i).test CorePrices.Tables.core5) 1984 32 (by kernel_check_true)
private theorem t2016 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2016 2048 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2016 32 (by kernel_check_true)

theorem right1536 : Holds (fun i => (right i).test CorePrices.Tables.core5) 1536 2048 :=
  (join (join (join (join t1536 t1568) (join t1600 t1632)) (join (join t1664 t1696) (join t1728 t1760))) (join (join (join t1792 t1824) (join t1856 t1888)) (join (join t1920 t1952) (join t1984 t2016))))

end Levine.Mixed.WordLoss5
