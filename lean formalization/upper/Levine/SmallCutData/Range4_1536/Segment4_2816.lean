import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_2816 : Holds (test 4) 2816 2828 := @tile (test 4) 2816 12 (by kernel_check_true)
private theorem p4_2828 : Holds (test 4) 2828 2840 := @tile (test 4) 2828 12 (by kernel_check_true)
private theorem p4_2840 : Holds (test 4) 2840 2852 := @tile (test 4) 2840 12 (by kernel_check_true)
private theorem p4_2852 : Holds (test 4) 2852 2864 := @tile (test 4) 2852 12 (by kernel_check_true)
private theorem p4_2864 : Holds (test 4) 2864 2876 := @tile (test 4) 2864 12 (by kernel_check_true)
private theorem p4_2876 : Holds (test 4) 2876 2888 := @tile (test 4) 2876 12 (by kernel_check_true)
private theorem p4_2888 : Holds (test 4) 2888 2900 := @tile (test 4) 2888 12 (by kernel_check_true)
private theorem p4_2900 : Holds (test 4) 2900 2912 := @tile (test 4) 2900 12 (by kernel_check_true)
private theorem p4_2912 : Holds (test 4) 2912 2924 := @tile (test 4) 2912 12 (by kernel_check_true)
private theorem p4_2924 : Holds (test 4) 2924 2936 := @tile (test 4) 2924 12 (by kernel_check_true)
private theorem p4_2936 : Holds (test 4) 2936 2948 := @tile (test 4) 2936 12 (by kernel_check_true)
private theorem p4_2948 : Holds (test 4) 2948 2960 := @tile (test 4) 2948 12 (by kernel_check_true)
private theorem p4_2960 : Holds (test 4) 2960 2972 := @tile (test 4) 2960 12 (by kernel_check_true)
private theorem p4_2972 : Holds (test 4) 2972 2984 := @tile (test 4) 2972 12 (by kernel_check_true)
private theorem p4_2984 : Holds (test 4) 2984 2996 := @tile (test 4) 2984 12 (by kernel_check_true)
private theorem p4_2996 : Holds (test 4) 2996 3008 := @tile (test 4) 2996 12 (by kernel_check_true)
private theorem p4_3008 : Holds (test 4) 3008 3020 := @tile (test 4) 3008 12 (by kernel_check_true)
private theorem p4_3020 : Holds (test 4) 3020 3032 := @tile (test 4) 3020 12 (by kernel_check_true)
private theorem p4_3032 : Holds (test 4) 3032 3044 := @tile (test 4) 3032 12 (by kernel_check_true)
private theorem p4_3044 : Holds (test 4) 3044 3056 := @tile (test 4) 3044 12 (by kernel_check_true)
private theorem p4_3056 : Holds (test 4) 3056 3068 := @tile (test 4) 3056 12 (by kernel_check_true)
private theorem p4_3068 : Holds (test 4) 3068 3072 := @tile (test 4) 3068 4 (by kernel_check_true)

theorem segment4_2816 : Holds (test 4) 2816 3072 := (join (join (join (join p4_2816 p4_2828) (join p4_2840 (join p4_2852 p4_2864))) (join (join p4_2876 (join p4_2888 p4_2900)) (join p4_2912 (join p4_2924 p4_2936)))) (join (join (join p4_2948 p4_2960) (join p4_2972 (join p4_2984 p4_2996))) (join (join p4_3008 (join p4_3020 p4_3032)) (join p4_3044 (join p4_3056 p4_3068)))))

end Levine.SmallCutTests
