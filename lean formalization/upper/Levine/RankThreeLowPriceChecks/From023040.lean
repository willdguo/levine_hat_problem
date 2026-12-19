import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile23040 : Holds test 23040 23044 :=
  @tile test 23040 4 (by kernel_check_true)

private theorem tile23044 : Holds test 23044 23048 :=
  @tile test 23044 4 (by kernel_check_true)

private theorem tile23048 : Holds test 23048 23052 :=
  @tile test 23048 4 (by kernel_check_true)

private theorem tile23052 : Holds test 23052 23056 :=
  @tile test 23052 4 (by kernel_check_true)

private theorem tile23056 : Holds test 23056 23060 :=
  @tile test 23056 4 (by kernel_check_true)

private theorem tile23060 : Holds test 23060 23064 :=
  @tile test 23060 4 (by kernel_check_true)

private theorem tile23064 : Holds test 23064 23068 :=
  @tile test 23064 4 (by kernel_check_true)

private theorem tile23068 : Holds test 23068 23072 :=
  @tile test 23068 4 (by kernel_check_true)

private theorem tile23072 : Holds test 23072 23076 :=
  @tile test 23072 4 (by kernel_check_true)

private theorem tile23076 : Holds test 23076 23080 :=
  @tile test 23076 4 (by kernel_check_true)

private theorem tile23080 : Holds test 23080 23084 :=
  @tile test 23080 4 (by kernel_check_true)

private theorem tile23084 : Holds test 23084 23088 :=
  @tile test 23084 4 (by kernel_check_true)

private theorem tile23088 : Holds test 23088 23092 :=
  @tile test 23088 4 (by kernel_check_true)

private theorem tile23092 : Holds test 23092 23096 :=
  @tile test 23092 4 (by kernel_check_true)

private theorem tile23096 : Holds test 23096 23100 :=
  @tile test 23096 4 (by kernel_check_true)

private theorem tile23100 : Holds test 23100 23104 :=
  @tile test 23100 4 (by kernel_check_true)

private theorem tile23104 : Holds test 23104 23108 :=
  @tile test 23104 4 (by kernel_check_true)

private theorem tile23108 : Holds test 23108 23112 :=
  @tile test 23108 4 (by kernel_check_true)

private theorem tile23112 : Holds test 23112 23116 :=
  @tile test 23112 4 (by kernel_check_true)

private theorem tile23116 : Holds test 23116 23120 :=
  @tile test 23116 4 (by kernel_check_true)

private theorem tile23120 : Holds test 23120 23124 :=
  @tile test 23120 4 (by kernel_check_true)

private theorem tile23124 : Holds test 23124 23128 :=
  @tile test 23124 4 (by kernel_check_true)

private theorem tile23128 : Holds test 23128 23132 :=
  @tile test 23128 4 (by kernel_check_true)

private theorem tile23132 : Holds test 23132 23136 :=
  @tile test 23132 4 (by kernel_check_true)

private theorem tile23136 : Holds test 23136 23140 :=
  @tile test 23136 4 (by kernel_check_true)

private theorem tile23140 : Holds test 23140 23144 :=
  @tile test 23140 4 (by kernel_check_true)

private theorem tile23144 : Holds test 23144 23148 :=
  @tile test 23144 4 (by kernel_check_true)

private theorem tile23148 : Holds test 23148 23152 :=
  @tile test 23148 4 (by kernel_check_true)

private theorem tile23152 : Holds test 23152 23156 :=
  @tile test 23152 4 (by kernel_check_true)

private theorem tile23156 : Holds test 23156 23160 :=
  @tile test 23156 4 (by kernel_check_true)

private theorem tile23160 : Holds test 23160 23164 :=
  @tile test 23160 4 (by kernel_check_true)

private theorem tile23164 : Holds test 23164 23168 :=
  @tile test 23164 4 (by kernel_check_true)

private theorem tile23168 : Holds test 23168 23172 :=
  @tile test 23168 4 (by kernel_check_true)

private theorem tile23172 : Holds test 23172 23176 :=
  @tile test 23172 4 (by kernel_check_true)

private theorem tile23176 : Holds test 23176 23180 :=
  @tile test 23176 4 (by kernel_check_true)

private theorem tile23180 : Holds test 23180 23184 :=
  @tile test 23180 4 (by kernel_check_true)

private theorem tile23184 : Holds test 23184 23188 :=
  @tile test 23184 4 (by kernel_check_true)

private theorem tile23188 : Holds test 23188 23192 :=
  @tile test 23188 4 (by kernel_check_true)

private theorem tile23192 : Holds test 23192 23196 :=
  @tile test 23192 4 (by kernel_check_true)

private theorem tile23196 : Holds test 23196 23200 :=
  @tile test 23196 4 (by kernel_check_true)

private theorem tile23200 : Holds test 23200 23204 :=
  @tile test 23200 4 (by kernel_check_true)

private theorem tile23204 : Holds test 23204 23208 :=
  @tile test 23204 4 (by kernel_check_true)

private theorem tile23208 : Holds test 23208 23212 :=
  @tile test 23208 4 (by kernel_check_true)

private theorem tile23212 : Holds test 23212 23216 :=
  @tile test 23212 4 (by kernel_check_true)

private theorem tile23216 : Holds test 23216 23220 :=
  @tile test 23216 4 (by kernel_check_true)

private theorem tile23220 : Holds test 23220 23224 :=
  @tile test 23220 4 (by kernel_check_true)

private theorem tile23224 : Holds test 23224 23228 :=
  @tile test 23224 4 (by kernel_check_true)

private theorem tile23228 : Holds test 23228 23232 :=
  @tile test 23228 4 (by kernel_check_true)

private theorem tile23232 : Holds test 23232 23236 :=
  @tile test 23232 4 (by kernel_check_true)

private theorem tile23236 : Holds test 23236 23240 :=
  @tile test 23236 4 (by kernel_check_true)

private theorem tile23240 : Holds test 23240 23244 :=
  @tile test 23240 4 (by kernel_check_true)

private theorem tile23244 : Holds test 23244 23248 :=
  @tile test 23244 4 (by kernel_check_true)

private theorem tile23248 : Holds test 23248 23252 :=
  @tile test 23248 4 (by kernel_check_true)

private theorem tile23252 : Holds test 23252 23256 :=
  @tile test 23252 4 (by kernel_check_true)

private theorem tile23256 : Holds test 23256 23260 :=
  @tile test 23256 4 (by kernel_check_true)

private theorem tile23260 : Holds test 23260 23264 :=
  @tile test 23260 4 (by kernel_check_true)

private theorem tile23264 : Holds test 23264 23268 :=
  @tile test 23264 4 (by kernel_check_true)

private theorem tile23268 : Holds test 23268 23272 :=
  @tile test 23268 4 (by kernel_check_true)

private theorem tile23272 : Holds test 23272 23276 :=
  @tile test 23272 4 (by kernel_check_true)

private theorem tile23276 : Holds test 23276 23280 :=
  @tile test 23276 4 (by kernel_check_true)

private theorem tile23280 : Holds test 23280 23284 :=
  @tile test 23280 4 (by kernel_check_true)

private theorem tile23284 : Holds test 23284 23288 :=
  @tile test 23284 4 (by kernel_check_true)

private theorem tile23288 : Holds test 23288 23292 :=
  @tile test 23288 4 (by kernel_check_true)

private theorem tile23292 : Holds test 23292 23296 :=
  @tile test 23292 4 (by kernel_check_true)

theorem rows23040 : Holds test 23040 23296 :=
  (join (join (join (join (join (join tile23040 tile23044) (join tile23048 tile23052)) (join (join tile23056 tile23060) (join tile23064 tile23068))) (join (join (join tile23072 tile23076) (join tile23080 tile23084)) (join (join tile23088 tile23092) (join tile23096 tile23100)))) (join (join (join (join tile23104 tile23108) (join tile23112 tile23116)) (join (join tile23120 tile23124) (join tile23128 tile23132))) (join (join (join tile23136 tile23140) (join tile23144 tile23148)) (join (join tile23152 tile23156) (join tile23160 tile23164))))) (join (join (join (join (join tile23168 tile23172) (join tile23176 tile23180)) (join (join tile23184 tile23188) (join tile23192 tile23196))) (join (join (join tile23200 tile23204) (join tile23208 tile23212)) (join (join tile23216 tile23220) (join tile23224 tile23228)))) (join (join (join (join tile23232 tile23236) (join tile23240 tile23244)) (join (join tile23248 tile23252) (join tile23256 tile23260))) (join (join (join tile23264 tile23268) (join tile23272 tile23276)) (join (join tile23280 tile23284) (join tile23288 tile23292))))))

end Levine.RankThreeLowModel
