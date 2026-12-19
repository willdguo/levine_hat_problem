import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile43008 : Holds test 43008 43012 :=
  @tile test 43008 4 (by kernel_check_true)

private theorem tile43012 : Holds test 43012 43016 :=
  @tile test 43012 4 (by kernel_check_true)

private theorem tile43016 : Holds test 43016 43020 :=
  @tile test 43016 4 (by kernel_check_true)

private theorem tile43020 : Holds test 43020 43024 :=
  @tile test 43020 4 (by kernel_check_true)

private theorem tile43024 : Holds test 43024 43028 :=
  @tile test 43024 4 (by kernel_check_true)

private theorem tile43028 : Holds test 43028 43032 :=
  @tile test 43028 4 (by kernel_check_true)

private theorem tile43032 : Holds test 43032 43036 :=
  @tile test 43032 4 (by kernel_check_true)

private theorem tile43036 : Holds test 43036 43040 :=
  @tile test 43036 4 (by kernel_check_true)

private theorem tile43040 : Holds test 43040 43044 :=
  @tile test 43040 4 (by kernel_check_true)

private theorem tile43044 : Holds test 43044 43048 :=
  @tile test 43044 4 (by kernel_check_true)

private theorem tile43048 : Holds test 43048 43052 :=
  @tile test 43048 4 (by kernel_check_true)

private theorem tile43052 : Holds test 43052 43056 :=
  @tile test 43052 4 (by kernel_check_true)

private theorem tile43056 : Holds test 43056 43060 :=
  @tile test 43056 4 (by kernel_check_true)

private theorem tile43060 : Holds test 43060 43064 :=
  @tile test 43060 4 (by kernel_check_true)

private theorem tile43064 : Holds test 43064 43068 :=
  @tile test 43064 4 (by kernel_check_true)

private theorem tile43068 : Holds test 43068 43072 :=
  @tile test 43068 4 (by kernel_check_true)

private theorem tile43072 : Holds test 43072 43076 :=
  @tile test 43072 4 (by kernel_check_true)

private theorem tile43076 : Holds test 43076 43080 :=
  @tile test 43076 4 (by kernel_check_true)

private theorem tile43080 : Holds test 43080 43084 :=
  @tile test 43080 4 (by kernel_check_true)

private theorem tile43084 : Holds test 43084 43088 :=
  @tile test 43084 4 (by kernel_check_true)

private theorem tile43088 : Holds test 43088 43092 :=
  @tile test 43088 4 (by kernel_check_true)

private theorem tile43092 : Holds test 43092 43096 :=
  @tile test 43092 4 (by kernel_check_true)

private theorem tile43096 : Holds test 43096 43100 :=
  @tile test 43096 4 (by kernel_check_true)

private theorem tile43100 : Holds test 43100 43104 :=
  @tile test 43100 4 (by kernel_check_true)

private theorem tile43104 : Holds test 43104 43108 :=
  @tile test 43104 4 (by kernel_check_true)

private theorem tile43108 : Holds test 43108 43112 :=
  @tile test 43108 4 (by kernel_check_true)

private theorem tile43112 : Holds test 43112 43116 :=
  @tile test 43112 4 (by kernel_check_true)

private theorem tile43116 : Holds test 43116 43120 :=
  @tile test 43116 4 (by kernel_check_true)

private theorem tile43120 : Holds test 43120 43124 :=
  @tile test 43120 4 (by kernel_check_true)

private theorem tile43124 : Holds test 43124 43128 :=
  @tile test 43124 4 (by kernel_check_true)

private theorem tile43128 : Holds test 43128 43132 :=
  @tile test 43128 4 (by kernel_check_true)

private theorem tile43132 : Holds test 43132 43136 :=
  @tile test 43132 4 (by kernel_check_true)

private theorem tile43136 : Holds test 43136 43140 :=
  @tile test 43136 4 (by kernel_check_true)

private theorem tile43140 : Holds test 43140 43144 :=
  @tile test 43140 4 (by kernel_check_true)

private theorem tile43144 : Holds test 43144 43148 :=
  @tile test 43144 4 (by kernel_check_true)

private theorem tile43148 : Holds test 43148 43152 :=
  @tile test 43148 4 (by kernel_check_true)

private theorem tile43152 : Holds test 43152 43156 :=
  @tile test 43152 4 (by kernel_check_true)

private theorem tile43156 : Holds test 43156 43160 :=
  @tile test 43156 4 (by kernel_check_true)

private theorem tile43160 : Holds test 43160 43164 :=
  @tile test 43160 4 (by kernel_check_true)

private theorem tile43164 : Holds test 43164 43168 :=
  @tile test 43164 4 (by kernel_check_true)

private theorem tile43168 : Holds test 43168 43172 :=
  @tile test 43168 4 (by kernel_check_true)

private theorem tile43172 : Holds test 43172 43176 :=
  @tile test 43172 4 (by kernel_check_true)

private theorem tile43176 : Holds test 43176 43180 :=
  @tile test 43176 4 (by kernel_check_true)

private theorem tile43180 : Holds test 43180 43184 :=
  @tile test 43180 4 (by kernel_check_true)

private theorem tile43184 : Holds test 43184 43188 :=
  @tile test 43184 4 (by kernel_check_true)

private theorem tile43188 : Holds test 43188 43192 :=
  @tile test 43188 4 (by kernel_check_true)

private theorem tile43192 : Holds test 43192 43196 :=
  @tile test 43192 4 (by kernel_check_true)

private theorem tile43196 : Holds test 43196 43200 :=
  @tile test 43196 4 (by kernel_check_true)

private theorem tile43200 : Holds test 43200 43204 :=
  @tile test 43200 4 (by kernel_check_true)

private theorem tile43204 : Holds test 43204 43208 :=
  @tile test 43204 4 (by kernel_check_true)

private theorem tile43208 : Holds test 43208 43212 :=
  @tile test 43208 4 (by kernel_check_true)

private theorem tile43212 : Holds test 43212 43216 :=
  @tile test 43212 4 (by kernel_check_true)

private theorem tile43216 : Holds test 43216 43220 :=
  @tile test 43216 4 (by kernel_check_true)

private theorem tile43220 : Holds test 43220 43224 :=
  @tile test 43220 4 (by kernel_check_true)

private theorem tile43224 : Holds test 43224 43228 :=
  @tile test 43224 4 (by kernel_check_true)

private theorem tile43228 : Holds test 43228 43232 :=
  @tile test 43228 4 (by kernel_check_true)

private theorem tile43232 : Holds test 43232 43236 :=
  @tile test 43232 4 (by kernel_check_true)

private theorem tile43236 : Holds test 43236 43240 :=
  @tile test 43236 4 (by kernel_check_true)

private theorem tile43240 : Holds test 43240 43244 :=
  @tile test 43240 4 (by kernel_check_true)

private theorem tile43244 : Holds test 43244 43248 :=
  @tile test 43244 4 (by kernel_check_true)

private theorem tile43248 : Holds test 43248 43252 :=
  @tile test 43248 4 (by kernel_check_true)

private theorem tile43252 : Holds test 43252 43256 :=
  @tile test 43252 4 (by kernel_check_true)

private theorem tile43256 : Holds test 43256 43260 :=
  @tile test 43256 4 (by kernel_check_true)

private theorem tile43260 : Holds test 43260 43264 :=
  @tile test 43260 4 (by kernel_check_true)

theorem rows43008 : Holds test 43008 43264 :=
  (join (join (join (join (join (join tile43008 tile43012) (join tile43016 tile43020)) (join (join tile43024 tile43028) (join tile43032 tile43036))) (join (join (join tile43040 tile43044) (join tile43048 tile43052)) (join (join tile43056 tile43060) (join tile43064 tile43068)))) (join (join (join (join tile43072 tile43076) (join tile43080 tile43084)) (join (join tile43088 tile43092) (join tile43096 tile43100))) (join (join (join tile43104 tile43108) (join tile43112 tile43116)) (join (join tile43120 tile43124) (join tile43128 tile43132))))) (join (join (join (join (join tile43136 tile43140) (join tile43144 tile43148)) (join (join tile43152 tile43156) (join tile43160 tile43164))) (join (join (join tile43168 tile43172) (join tile43176 tile43180)) (join (join tile43184 tile43188) (join tile43192 tile43196)))) (join (join (join (join tile43200 tile43204) (join tile43208 tile43212)) (join (join tile43216 tile43220) (join tile43224 tile43228))) (join (join (join tile43232 tile43236) (join tile43240 tile43244)) (join (join tile43248 tile43252) (join tile43256 tile43260))))))

end Levine.RankThreeLowModel
