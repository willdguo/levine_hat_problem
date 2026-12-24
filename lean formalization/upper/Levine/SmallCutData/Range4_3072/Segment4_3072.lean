import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_3072 : Holds (test 4) 3072 3084 := @tile (test 4) 3072 12 (by kernel_check_true)
private theorem p4_3084 : Holds (test 4) 3084 3096 := @tile (test 4) 3084 12 (by kernel_check_true)
private theorem p4_3096 : Holds (test 4) 3096 3108 := @tile (test 4) 3096 12 (by kernel_check_true)
private theorem p4_3108 : Holds (test 4) 3108 3120 := @tile (test 4) 3108 12 (by kernel_check_true)
private theorem p4_3120 : Holds (test 4) 3120 3132 := @tile (test 4) 3120 12 (by kernel_check_true)
private theorem p4_3132 : Holds (test 4) 3132 3144 := @tile (test 4) 3132 12 (by kernel_check_true)
private theorem p4_3144 : Holds (test 4) 3144 3156 := @tile (test 4) 3144 12 (by kernel_check_true)
private theorem p4_3156 : Holds (test 4) 3156 3168 := @tile (test 4) 3156 12 (by kernel_check_true)
private theorem p4_3168 : Holds (test 4) 3168 3180 := @tile (test 4) 3168 12 (by kernel_check_true)
private theorem p4_3180 : Holds (test 4) 3180 3192 := @tile (test 4) 3180 12 (by kernel_check_true)
private theorem p4_3192 : Holds (test 4) 3192 3204 := @tile (test 4) 3192 12 (by kernel_check_true)
private theorem p4_3204 : Holds (test 4) 3204 3216 := @tile (test 4) 3204 12 (by kernel_check_true)
private theorem p4_3216 : Holds (test 4) 3216 3228 := @tile (test 4) 3216 12 (by kernel_check_true)
private theorem p4_3228 : Holds (test 4) 3228 3240 := @tile (test 4) 3228 12 (by kernel_check_true)
private theorem p4_3240 : Holds (test 4) 3240 3252 := @tile (test 4) 3240 12 (by kernel_check_true)
private theorem p4_3252 : Holds (test 4) 3252 3264 := @tile (test 4) 3252 12 (by kernel_check_true)
private theorem p4_3264 : Holds (test 4) 3264 3276 := @tile (test 4) 3264 12 (by kernel_check_true)
private theorem p4_3276 : Holds (test 4) 3276 3288 := @tile (test 4) 3276 12 (by kernel_check_true)
private theorem p4_3288 : Holds (test 4) 3288 3300 := @tile (test 4) 3288 12 (by kernel_check_true)
private theorem p4_3300 : Holds (test 4) 3300 3312 := @tile (test 4) 3300 12 (by kernel_check_true)
private theorem p4_3312 : Holds (test 4) 3312 3324 := @tile (test 4) 3312 12 (by kernel_check_true)
private theorem p4_3324 : Holds (test 4) 3324 3328 := @tile (test 4) 3324 4 (by kernel_check_true)

theorem segment4_3072 : Holds (test 4) 3072 3328 := (join (join (join (join p4_3072 p4_3084) (join p4_3096 (join p4_3108 p4_3120))) (join (join p4_3132 (join p4_3144 p4_3156)) (join p4_3168 (join p4_3180 p4_3192)))) (join (join (join p4_3204 p4_3216) (join p4_3228 (join p4_3240 p4_3252))) (join (join p4_3264 (join p4_3276 p4_3288)) (join p4_3300 (join p4_3312 p4_3324)))))

end Levine.SmallCutTests
