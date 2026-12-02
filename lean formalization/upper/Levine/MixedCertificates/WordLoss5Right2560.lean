import Levine.MixedCertificates.WordLoss5Tables

namespace Levine.Mixed.WordLoss5

open SpaceCensus.CensusTable

set_option maxRecDepth 32768
set_option maxHeartbeats 10000000

private theorem t2560 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2560 2592 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2560 32 (by kernel_check_true)
private theorem t2592 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2592 2624 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2592 32 (by kernel_check_true)
private theorem t2624 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2624 2656 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2624 32 (by kernel_check_true)
private theorem t2656 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2656 2688 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2656 32 (by kernel_check_true)
private theorem t2688 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2688 2720 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2688 32 (by kernel_check_true)
private theorem t2720 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2720 2752 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2720 32 (by kernel_check_true)
private theorem t2752 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2752 2784 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2752 32 (by kernel_check_true)
private theorem t2784 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2784 2816 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2784 32 (by kernel_check_true)
private theorem t2816 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2816 2848 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2816 32 (by kernel_check_true)
private theorem t2848 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2848 2880 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2848 32 (by kernel_check_true)
private theorem t2880 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2880 2912 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2880 32 (by kernel_check_true)
private theorem t2912 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2912 2944 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2912 32 (by kernel_check_true)
private theorem t2944 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2944 2976 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2944 32 (by kernel_check_true)
private theorem t2976 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2976 3008 := @tile (fun i => (right i).test CorePrices.Tables.core5) 2976 32 (by kernel_check_true)
private theorem t3008 : Holds (fun i => (right i).test CorePrices.Tables.core5) 3008 3040 := @tile (fun i => (right i).test CorePrices.Tables.core5) 3008 32 (by kernel_check_true)
private theorem t3040 : Holds (fun i => (right i).test CorePrices.Tables.core5) 3040 3072 := @tile (fun i => (right i).test CorePrices.Tables.core5) 3040 32 (by kernel_check_true)

theorem right2560 : Holds (fun i => (right i).test CorePrices.Tables.core5) 2560 3072 :=
  (join (join (join (join t2560 t2592) (join t2624 t2656)) (join (join t2688 t2720) (join t2752 t2784))) (join (join (join t2816 t2848) (join t2880 t2912)) (join (join t2944 t2976) (join t3008 t3040))))

end Levine.Mixed.WordLoss5
