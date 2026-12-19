import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile3072 : Holds test 3072 3076 :=
  @tile test 3072 4 (by kernel_check_true)

private theorem tile3076 : Holds test 3076 3080 :=
  @tile test 3076 4 (by kernel_check_true)

private theorem tile3080 : Holds test 3080 3084 :=
  @tile test 3080 4 (by kernel_check_true)

private theorem tile3084 : Holds test 3084 3088 :=
  @tile test 3084 4 (by kernel_check_true)

private theorem tile3088 : Holds test 3088 3092 :=
  @tile test 3088 4 (by kernel_check_true)

private theorem tile3092 : Holds test 3092 3096 :=
  @tile test 3092 4 (by kernel_check_true)

private theorem tile3096 : Holds test 3096 3100 :=
  @tile test 3096 4 (by kernel_check_true)

private theorem tile3100 : Holds test 3100 3104 :=
  @tile test 3100 4 (by kernel_check_true)

private theorem tile3104 : Holds test 3104 3108 :=
  @tile test 3104 4 (by kernel_check_true)

private theorem tile3108 : Holds test 3108 3112 :=
  @tile test 3108 4 (by kernel_check_true)

private theorem tile3112 : Holds test 3112 3116 :=
  @tile test 3112 4 (by kernel_check_true)

private theorem tile3116 : Holds test 3116 3120 :=
  @tile test 3116 4 (by kernel_check_true)

private theorem tile3120 : Holds test 3120 3124 :=
  @tile test 3120 4 (by kernel_check_true)

private theorem tile3124 : Holds test 3124 3128 :=
  @tile test 3124 4 (by kernel_check_true)

private theorem tile3128 : Holds test 3128 3132 :=
  @tile test 3128 4 (by kernel_check_true)

private theorem tile3132 : Holds test 3132 3136 :=
  @tile test 3132 4 (by kernel_check_true)

private theorem tile3136 : Holds test 3136 3140 :=
  @tile test 3136 4 (by kernel_check_true)

private theorem tile3140 : Holds test 3140 3144 :=
  @tile test 3140 4 (by kernel_check_true)

private theorem tile3144 : Holds test 3144 3148 :=
  @tile test 3144 4 (by kernel_check_true)

private theorem tile3148 : Holds test 3148 3152 :=
  @tile test 3148 4 (by kernel_check_true)

private theorem tile3152 : Holds test 3152 3156 :=
  @tile test 3152 4 (by kernel_check_true)

private theorem tile3156 : Holds test 3156 3160 :=
  @tile test 3156 4 (by kernel_check_true)

private theorem tile3160 : Holds test 3160 3164 :=
  @tile test 3160 4 (by kernel_check_true)

private theorem tile3164 : Holds test 3164 3168 :=
  @tile test 3164 4 (by kernel_check_true)

private theorem tile3168 : Holds test 3168 3172 :=
  @tile test 3168 4 (by kernel_check_true)

private theorem tile3172 : Holds test 3172 3176 :=
  @tile test 3172 4 (by kernel_check_true)

private theorem tile3176 : Holds test 3176 3180 :=
  @tile test 3176 4 (by kernel_check_true)

private theorem tile3180 : Holds test 3180 3184 :=
  @tile test 3180 4 (by kernel_check_true)

private theorem tile3184 : Holds test 3184 3188 :=
  @tile test 3184 4 (by kernel_check_true)

private theorem tile3188 : Holds test 3188 3192 :=
  @tile test 3188 4 (by kernel_check_true)

private theorem tile3192 : Holds test 3192 3196 :=
  @tile test 3192 4 (by kernel_check_true)

private theorem tile3196 : Holds test 3196 3200 :=
  @tile test 3196 4 (by kernel_check_true)

private theorem tile3200 : Holds test 3200 3204 :=
  @tile test 3200 4 (by kernel_check_true)

private theorem tile3204 : Holds test 3204 3208 :=
  @tile test 3204 4 (by kernel_check_true)

private theorem tile3208 : Holds test 3208 3212 :=
  @tile test 3208 4 (by kernel_check_true)

private theorem tile3212 : Holds test 3212 3216 :=
  @tile test 3212 4 (by kernel_check_true)

private theorem tile3216 : Holds test 3216 3220 :=
  @tile test 3216 4 (by kernel_check_true)

private theorem tile3220 : Holds test 3220 3224 :=
  @tile test 3220 4 (by kernel_check_true)

private theorem tile3224 : Holds test 3224 3228 :=
  @tile test 3224 4 (by kernel_check_true)

private theorem tile3228 : Holds test 3228 3232 :=
  @tile test 3228 4 (by kernel_check_true)

private theorem tile3232 : Holds test 3232 3236 :=
  @tile test 3232 4 (by kernel_check_true)

private theorem tile3236 : Holds test 3236 3240 :=
  @tile test 3236 4 (by kernel_check_true)

private theorem tile3240 : Holds test 3240 3244 :=
  @tile test 3240 4 (by kernel_check_true)

private theorem tile3244 : Holds test 3244 3248 :=
  @tile test 3244 4 (by kernel_check_true)

private theorem tile3248 : Holds test 3248 3249 :=
  @tile test 3248 1 (by kernel_check_true)

private theorem tile3249 : Holds test 3249 3250 :=
  @tile test 3249 1 (by kernel_check_true)

private theorem tile3250 : Holds test 3250 3251 :=
  @tile test 3250 1 (by kernel_check_true)

private theorem tile3251 : Holds test 3251 3252 :=
  @tile test 3251 1 (by kernel_check_true)

private theorem tile3252 : Holds test 3252 3256 :=
  @tile test 3252 4 (by kernel_check_true)

private theorem tile3256 : Holds test 3256 3260 :=
  @tile test 3256 4 (by kernel_check_true)

private theorem tile3260 : Holds test 3260 3264 :=
  @tile test 3260 4 (by kernel_check_true)

private theorem tile3264 : Holds test 3264 3268 :=
  @tile test 3264 4 (by kernel_check_true)

private theorem tile3268 : Holds test 3268 3272 :=
  @tile test 3268 4 (by kernel_check_true)

private theorem tile3272 : Holds test 3272 3276 :=
  @tile test 3272 4 (by kernel_check_true)

private theorem tile3276 : Holds test 3276 3280 :=
  @tile test 3276 4 (by kernel_check_true)

private theorem tile3280 : Holds test 3280 3284 :=
  @tile test 3280 4 (by kernel_check_true)

private theorem tile3284 : Holds test 3284 3288 :=
  @tile test 3284 4 (by kernel_check_true)

private theorem tile3288 : Holds test 3288 3292 :=
  @tile test 3288 4 (by kernel_check_true)

private theorem tile3292 : Holds test 3292 3296 :=
  @tile test 3292 4 (by kernel_check_true)

private theorem tile3296 : Holds test 3296 3300 :=
  @tile test 3296 4 (by kernel_check_true)

private theorem tile3300 : Holds test 3300 3304 :=
  @tile test 3300 4 (by kernel_check_true)

private theorem tile3304 : Holds test 3304 3308 :=
  @tile test 3304 4 (by kernel_check_true)

private theorem tile3308 : Holds test 3308 3312 :=
  @tile test 3308 4 (by kernel_check_true)

private theorem tile3312 : Holds test 3312 3316 :=
  @tile test 3312 4 (by kernel_check_true)

private theorem tile3316 : Holds test 3316 3320 :=
  @tile test 3316 4 (by kernel_check_true)

private theorem tile3320 : Holds test 3320 3324 :=
  @tile test 3320 4 (by kernel_check_true)

private theorem tile3324 : Holds test 3324 3328 :=
  @tile test 3324 4 (by kernel_check_true)

theorem rows3072 : Holds test 3072 3328 :=
  (join (join (join (join (join (join tile3072 tile3076) (join tile3080 tile3084)) (join (join tile3088 tile3092) (join tile3096 tile3100))) (join (join (join tile3104 tile3108) (join tile3112 tile3116)) (join (join tile3120 tile3124) (join tile3128 tile3132)))) (join (join (join (join tile3136 tile3140) (join tile3144 tile3148)) (join (join tile3152 tile3156) (join tile3160 tile3164))) (join (join (join tile3168 tile3172) (join tile3176 tile3180)) (join (join tile3184 tile3188) (join tile3192 (join tile3196 tile3200)))))) (join (join (join (join (join tile3204 tile3208) (join tile3212 tile3216)) (join (join tile3220 tile3224) (join tile3228 tile3232))) (join (join (join tile3236 tile3240) (join tile3244 tile3248)) (join (join tile3249 tile3250) (join tile3251 (join tile3252 tile3256))))) (join (join (join (join tile3260 tile3264) (join tile3268 tile3272)) (join (join tile3276 tile3280) (join tile3284 tile3288))) (join (join (join tile3292 tile3296) (join tile3300 tile3304)) (join (join tile3308 tile3312) (join tile3316 (join tile3320 tile3324)))))))

end Levine.RankThreeLowModel
