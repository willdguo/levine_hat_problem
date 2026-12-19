import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile13056 : Holds test 13056 13060 :=
  @tile test 13056 4 (by kernel_check_true)

private theorem tile13060 : Holds test 13060 13064 :=
  @tile test 13060 4 (by kernel_check_true)

private theorem tile13064 : Holds test 13064 13068 :=
  @tile test 13064 4 (by kernel_check_true)

private theorem tile13068 : Holds test 13068 13072 :=
  @tile test 13068 4 (by kernel_check_true)

private theorem tile13072 : Holds test 13072 13076 :=
  @tile test 13072 4 (by kernel_check_true)

private theorem tile13076 : Holds test 13076 13080 :=
  @tile test 13076 4 (by kernel_check_true)

private theorem tile13080 : Holds test 13080 13084 :=
  @tile test 13080 4 (by kernel_check_true)

private theorem tile13084 : Holds test 13084 13088 :=
  @tile test 13084 4 (by kernel_check_true)

private theorem tile13088 : Holds test 13088 13092 :=
  @tile test 13088 4 (by kernel_check_true)

private theorem tile13092 : Holds test 13092 13096 :=
  @tile test 13092 4 (by kernel_check_true)

private theorem tile13096 : Holds test 13096 13100 :=
  @tile test 13096 4 (by kernel_check_true)

private theorem tile13100 : Holds test 13100 13104 :=
  @tile test 13100 4 (by kernel_check_true)

private theorem tile13104 : Holds test 13104 13108 :=
  @tile test 13104 4 (by kernel_check_true)

private theorem tile13108 : Holds test 13108 13112 :=
  @tile test 13108 4 (by kernel_check_true)

private theorem tile13112 : Holds test 13112 13116 :=
  @tile test 13112 4 (by kernel_check_true)

private theorem tile13116 : Holds test 13116 13120 :=
  @tile test 13116 4 (by kernel_check_true)

private theorem tile13120 : Holds test 13120 13124 :=
  @tile test 13120 4 (by kernel_check_true)

private theorem tile13124 : Holds test 13124 13128 :=
  @tile test 13124 4 (by kernel_check_true)

private theorem tile13128 : Holds test 13128 13132 :=
  @tile test 13128 4 (by kernel_check_true)

private theorem tile13132 : Holds test 13132 13136 :=
  @tile test 13132 4 (by kernel_check_true)

private theorem tile13136 : Holds test 13136 13140 :=
  @tile test 13136 4 (by kernel_check_true)

private theorem tile13140 : Holds test 13140 13144 :=
  @tile test 13140 4 (by kernel_check_true)

private theorem tile13144 : Holds test 13144 13148 :=
  @tile test 13144 4 (by kernel_check_true)

private theorem tile13148 : Holds test 13148 13152 :=
  @tile test 13148 4 (by kernel_check_true)

private theorem tile13152 : Holds test 13152 13156 :=
  @tile test 13152 4 (by kernel_check_true)

private theorem tile13156 : Holds test 13156 13160 :=
  @tile test 13156 4 (by kernel_check_true)

private theorem tile13160 : Holds test 13160 13164 :=
  @tile test 13160 4 (by kernel_check_true)

private theorem tile13164 : Holds test 13164 13168 :=
  @tile test 13164 4 (by kernel_check_true)

private theorem tile13168 : Holds test 13168 13172 :=
  @tile test 13168 4 (by kernel_check_true)

private theorem tile13172 : Holds test 13172 13176 :=
  @tile test 13172 4 (by kernel_check_true)

private theorem tile13176 : Holds test 13176 13180 :=
  @tile test 13176 4 (by kernel_check_true)

private theorem tile13180 : Holds test 13180 13184 :=
  @tile test 13180 4 (by kernel_check_true)

private theorem tile13184 : Holds test 13184 13188 :=
  @tile test 13184 4 (by kernel_check_true)

private theorem tile13188 : Holds test 13188 13192 :=
  @tile test 13188 4 (by kernel_check_true)

private theorem tile13192 : Holds test 13192 13196 :=
  @tile test 13192 4 (by kernel_check_true)

private theorem tile13196 : Holds test 13196 13200 :=
  @tile test 13196 4 (by kernel_check_true)

private theorem tile13200 : Holds test 13200 13204 :=
  @tile test 13200 4 (by kernel_check_true)

private theorem tile13204 : Holds test 13204 13208 :=
  @tile test 13204 4 (by kernel_check_true)

private theorem tile13208 : Holds test 13208 13212 :=
  @tile test 13208 4 (by kernel_check_true)

private theorem tile13212 : Holds test 13212 13216 :=
  @tile test 13212 4 (by kernel_check_true)

private theorem tile13216 : Holds test 13216 13220 :=
  @tile test 13216 4 (by kernel_check_true)

private theorem tile13220 : Holds test 13220 13224 :=
  @tile test 13220 4 (by kernel_check_true)

private theorem tile13224 : Holds test 13224 13228 :=
  @tile test 13224 4 (by kernel_check_true)

private theorem tile13228 : Holds test 13228 13232 :=
  @tile test 13228 4 (by kernel_check_true)

private theorem tile13232 : Holds test 13232 13236 :=
  @tile test 13232 4 (by kernel_check_true)

private theorem tile13236 : Holds test 13236 13240 :=
  @tile test 13236 4 (by kernel_check_true)

private theorem tile13240 : Holds test 13240 13244 :=
  @tile test 13240 4 (by kernel_check_true)

private theorem tile13244 : Holds test 13244 13248 :=
  @tile test 13244 4 (by kernel_check_true)

private theorem tile13248 : Holds test 13248 13252 :=
  @tile test 13248 4 (by kernel_check_true)

private theorem tile13252 : Holds test 13252 13256 :=
  @tile test 13252 4 (by kernel_check_true)

private theorem tile13256 : Holds test 13256 13260 :=
  @tile test 13256 4 (by kernel_check_true)

private theorem tile13260 : Holds test 13260 13264 :=
  @tile test 13260 4 (by kernel_check_true)

private theorem tile13264 : Holds test 13264 13268 :=
  @tile test 13264 4 (by kernel_check_true)

private theorem tile13268 : Holds test 13268 13272 :=
  @tile test 13268 4 (by kernel_check_true)

private theorem tile13272 : Holds test 13272 13276 :=
  @tile test 13272 4 (by kernel_check_true)

private theorem tile13276 : Holds test 13276 13280 :=
  @tile test 13276 4 (by kernel_check_true)

private theorem tile13280 : Holds test 13280 13284 :=
  @tile test 13280 4 (by kernel_check_true)

private theorem tile13284 : Holds test 13284 13288 :=
  @tile test 13284 4 (by kernel_check_true)

private theorem tile13288 : Holds test 13288 13292 :=
  @tile test 13288 4 (by kernel_check_true)

private theorem tile13292 : Holds test 13292 13296 :=
  @tile test 13292 4 (by kernel_check_true)

private theorem tile13296 : Holds test 13296 13300 :=
  @tile test 13296 4 (by kernel_check_true)

private theorem tile13300 : Holds test 13300 13304 :=
  @tile test 13300 4 (by kernel_check_true)

private theorem tile13304 : Holds test 13304 13308 :=
  @tile test 13304 4 (by kernel_check_true)

private theorem tile13308 : Holds test 13308 13312 :=
  @tile test 13308 4 (by kernel_check_true)

theorem rows13056 : Holds test 13056 13312 :=
  (join (join (join (join (join (join tile13056 tile13060) (join tile13064 tile13068)) (join (join tile13072 tile13076) (join tile13080 tile13084))) (join (join (join tile13088 tile13092) (join tile13096 tile13100)) (join (join tile13104 tile13108) (join tile13112 tile13116)))) (join (join (join (join tile13120 tile13124) (join tile13128 tile13132)) (join (join tile13136 tile13140) (join tile13144 tile13148))) (join (join (join tile13152 tile13156) (join tile13160 tile13164)) (join (join tile13168 tile13172) (join tile13176 tile13180))))) (join (join (join (join (join tile13184 tile13188) (join tile13192 tile13196)) (join (join tile13200 tile13204) (join tile13208 tile13212))) (join (join (join tile13216 tile13220) (join tile13224 tile13228)) (join (join tile13232 tile13236) (join tile13240 tile13244)))) (join (join (join (join tile13248 tile13252) (join tile13256 tile13260)) (join (join tile13264 tile13268) (join tile13272 tile13276))) (join (join (join tile13280 tile13284) (join tile13288 tile13292)) (join (join tile13296 tile13300) (join tile13304 tile13308))))))

end Levine.RankThreeLowModel
