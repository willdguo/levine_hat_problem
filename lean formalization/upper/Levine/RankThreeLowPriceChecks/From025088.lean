import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile25088 : Holds test 25088 25092 :=
  @tile test 25088 4 (by kernel_check_true)

private theorem tile25092 : Holds test 25092 25096 :=
  @tile test 25092 4 (by kernel_check_true)

private theorem tile25096 : Holds test 25096 25100 :=
  @tile test 25096 4 (by kernel_check_true)

private theorem tile25100 : Holds test 25100 25104 :=
  @tile test 25100 4 (by kernel_check_true)

private theorem tile25104 : Holds test 25104 25108 :=
  @tile test 25104 4 (by kernel_check_true)

private theorem tile25108 : Holds test 25108 25112 :=
  @tile test 25108 4 (by kernel_check_true)

private theorem tile25112 : Holds test 25112 25116 :=
  @tile test 25112 4 (by kernel_check_true)

private theorem tile25116 : Holds test 25116 25120 :=
  @tile test 25116 4 (by kernel_check_true)

private theorem tile25120 : Holds test 25120 25124 :=
  @tile test 25120 4 (by kernel_check_true)

private theorem tile25124 : Holds test 25124 25128 :=
  @tile test 25124 4 (by kernel_check_true)

private theorem tile25128 : Holds test 25128 25132 :=
  @tile test 25128 4 (by kernel_check_true)

private theorem tile25132 : Holds test 25132 25136 :=
  @tile test 25132 4 (by kernel_check_true)

private theorem tile25136 : Holds test 25136 25140 :=
  @tile test 25136 4 (by kernel_check_true)

private theorem tile25140 : Holds test 25140 25144 :=
  @tile test 25140 4 (by kernel_check_true)

private theorem tile25144 : Holds test 25144 25148 :=
  @tile test 25144 4 (by kernel_check_true)

private theorem tile25148 : Holds test 25148 25152 :=
  @tile test 25148 4 (by kernel_check_true)

private theorem tile25152 : Holds test 25152 25156 :=
  @tile test 25152 4 (by kernel_check_true)

private theorem tile25156 : Holds test 25156 25160 :=
  @tile test 25156 4 (by kernel_check_true)

private theorem tile25160 : Holds test 25160 25164 :=
  @tile test 25160 4 (by kernel_check_true)

private theorem tile25164 : Holds test 25164 25168 :=
  @tile test 25164 4 (by kernel_check_true)

private theorem tile25168 : Holds test 25168 25172 :=
  @tile test 25168 4 (by kernel_check_true)

private theorem tile25172 : Holds test 25172 25176 :=
  @tile test 25172 4 (by kernel_check_true)

private theorem tile25176 : Holds test 25176 25180 :=
  @tile test 25176 4 (by kernel_check_true)

private theorem tile25180 : Holds test 25180 25184 :=
  @tile test 25180 4 (by kernel_check_true)

private theorem tile25184 : Holds test 25184 25188 :=
  @tile test 25184 4 (by kernel_check_true)

private theorem tile25188 : Holds test 25188 25192 :=
  @tile test 25188 4 (by kernel_check_true)

private theorem tile25192 : Holds test 25192 25196 :=
  @tile test 25192 4 (by kernel_check_true)

private theorem tile25196 : Holds test 25196 25200 :=
  @tile test 25196 4 (by kernel_check_true)

private theorem tile25200 : Holds test 25200 25204 :=
  @tile test 25200 4 (by kernel_check_true)

private theorem tile25204 : Holds test 25204 25208 :=
  @tile test 25204 4 (by kernel_check_true)

private theorem tile25208 : Holds test 25208 25212 :=
  @tile test 25208 4 (by kernel_check_true)

private theorem tile25212 : Holds test 25212 25216 :=
  @tile test 25212 4 (by kernel_check_true)

private theorem tile25216 : Holds test 25216 25220 :=
  @tile test 25216 4 (by kernel_check_true)

private theorem tile25220 : Holds test 25220 25224 :=
  @tile test 25220 4 (by kernel_check_true)

private theorem tile25224 : Holds test 25224 25228 :=
  @tile test 25224 4 (by kernel_check_true)

private theorem tile25228 : Holds test 25228 25232 :=
  @tile test 25228 4 (by kernel_check_true)

private theorem tile25232 : Holds test 25232 25236 :=
  @tile test 25232 4 (by kernel_check_true)

private theorem tile25236 : Holds test 25236 25240 :=
  @tile test 25236 4 (by kernel_check_true)

private theorem tile25240 : Holds test 25240 25244 :=
  @tile test 25240 4 (by kernel_check_true)

private theorem tile25244 : Holds test 25244 25248 :=
  @tile test 25244 4 (by kernel_check_true)

private theorem tile25248 : Holds test 25248 25252 :=
  @tile test 25248 4 (by kernel_check_true)

private theorem tile25252 : Holds test 25252 25256 :=
  @tile test 25252 4 (by kernel_check_true)

private theorem tile25256 : Holds test 25256 25260 :=
  @tile test 25256 4 (by kernel_check_true)

private theorem tile25260 : Holds test 25260 25264 :=
  @tile test 25260 4 (by kernel_check_true)

private theorem tile25264 : Holds test 25264 25268 :=
  @tile test 25264 4 (by kernel_check_true)

private theorem tile25268 : Holds test 25268 25272 :=
  @tile test 25268 4 (by kernel_check_true)

private theorem tile25272 : Holds test 25272 25276 :=
  @tile test 25272 4 (by kernel_check_true)

private theorem tile25276 : Holds test 25276 25280 :=
  @tile test 25276 4 (by kernel_check_true)

private theorem tile25280 : Holds test 25280 25284 :=
  @tile test 25280 4 (by kernel_check_true)

private theorem tile25284 : Holds test 25284 25288 :=
  @tile test 25284 4 (by kernel_check_true)

private theorem tile25288 : Holds test 25288 25292 :=
  @tile test 25288 4 (by kernel_check_true)

private theorem tile25292 : Holds test 25292 25296 :=
  @tile test 25292 4 (by kernel_check_true)

private theorem tile25296 : Holds test 25296 25300 :=
  @tile test 25296 4 (by kernel_check_true)

private theorem tile25300 : Holds test 25300 25304 :=
  @tile test 25300 4 (by kernel_check_true)

private theorem tile25304 : Holds test 25304 25308 :=
  @tile test 25304 4 (by kernel_check_true)

private theorem tile25308 : Holds test 25308 25312 :=
  @tile test 25308 4 (by kernel_check_true)

private theorem tile25312 : Holds test 25312 25316 :=
  @tile test 25312 4 (by kernel_check_true)

private theorem tile25316 : Holds test 25316 25320 :=
  @tile test 25316 4 (by kernel_check_true)

private theorem tile25320 : Holds test 25320 25324 :=
  @tile test 25320 4 (by kernel_check_true)

private theorem tile25324 : Holds test 25324 25328 :=
  @tile test 25324 4 (by kernel_check_true)

private theorem tile25328 : Holds test 25328 25332 :=
  @tile test 25328 4 (by kernel_check_true)

private theorem tile25332 : Holds test 25332 25336 :=
  @tile test 25332 4 (by kernel_check_true)

private theorem tile25336 : Holds test 25336 25340 :=
  @tile test 25336 4 (by kernel_check_true)

private theorem tile25340 : Holds test 25340 25344 :=
  @tile test 25340 4 (by kernel_check_true)

theorem rows25088 : Holds test 25088 25344 :=
  (join (join (join (join (join (join tile25088 tile25092) (join tile25096 tile25100)) (join (join tile25104 tile25108) (join tile25112 tile25116))) (join (join (join tile25120 tile25124) (join tile25128 tile25132)) (join (join tile25136 tile25140) (join tile25144 tile25148)))) (join (join (join (join tile25152 tile25156) (join tile25160 tile25164)) (join (join tile25168 tile25172) (join tile25176 tile25180))) (join (join (join tile25184 tile25188) (join tile25192 tile25196)) (join (join tile25200 tile25204) (join tile25208 tile25212))))) (join (join (join (join (join tile25216 tile25220) (join tile25224 tile25228)) (join (join tile25232 tile25236) (join tile25240 tile25244))) (join (join (join tile25248 tile25252) (join tile25256 tile25260)) (join (join tile25264 tile25268) (join tile25272 tile25276)))) (join (join (join (join tile25280 tile25284) (join tile25288 tile25292)) (join (join tile25296 tile25300) (join tile25304 tile25308))) (join (join (join tile25312 tile25316) (join tile25320 tile25324)) (join (join tile25328 tile25332) (join tile25336 tile25340))))))

end Levine.RankThreeLowModel
