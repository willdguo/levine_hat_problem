import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile35072 : Holds test 35072 35076 :=
  @tile test 35072 4 (by kernel_check_true)

private theorem tile35076 : Holds test 35076 35080 :=
  @tile test 35076 4 (by kernel_check_true)

private theorem tile35080 : Holds test 35080 35084 :=
  @tile test 35080 4 (by kernel_check_true)

private theorem tile35084 : Holds test 35084 35088 :=
  @tile test 35084 4 (by kernel_check_true)

private theorem tile35088 : Holds test 35088 35092 :=
  @tile test 35088 4 (by kernel_check_true)

private theorem tile35092 : Holds test 35092 35096 :=
  @tile test 35092 4 (by kernel_check_true)

private theorem tile35096 : Holds test 35096 35100 :=
  @tile test 35096 4 (by kernel_check_true)

private theorem tile35100 : Holds test 35100 35104 :=
  @tile test 35100 4 (by kernel_check_true)

private theorem tile35104 : Holds test 35104 35108 :=
  @tile test 35104 4 (by kernel_check_true)

private theorem tile35108 : Holds test 35108 35112 :=
  @tile test 35108 4 (by kernel_check_true)

private theorem tile35112 : Holds test 35112 35116 :=
  @tile test 35112 4 (by kernel_check_true)

private theorem tile35116 : Holds test 35116 35120 :=
  @tile test 35116 4 (by kernel_check_true)

private theorem tile35120 : Holds test 35120 35124 :=
  @tile test 35120 4 (by kernel_check_true)

private theorem tile35124 : Holds test 35124 35128 :=
  @tile test 35124 4 (by kernel_check_true)

private theorem tile35128 : Holds test 35128 35132 :=
  @tile test 35128 4 (by kernel_check_true)

private theorem tile35132 : Holds test 35132 35136 :=
  @tile test 35132 4 (by kernel_check_true)

private theorem tile35136 : Holds test 35136 35140 :=
  @tile test 35136 4 (by kernel_check_true)

private theorem tile35140 : Holds test 35140 35144 :=
  @tile test 35140 4 (by kernel_check_true)

private theorem tile35144 : Holds test 35144 35148 :=
  @tile test 35144 4 (by kernel_check_true)

private theorem tile35148 : Holds test 35148 35152 :=
  @tile test 35148 4 (by kernel_check_true)

private theorem tile35152 : Holds test 35152 35156 :=
  @tile test 35152 4 (by kernel_check_true)

private theorem tile35156 : Holds test 35156 35160 :=
  @tile test 35156 4 (by kernel_check_true)

private theorem tile35160 : Holds test 35160 35164 :=
  @tile test 35160 4 (by kernel_check_true)

private theorem tile35164 : Holds test 35164 35168 :=
  @tile test 35164 4 (by kernel_check_true)

private theorem tile35168 : Holds test 35168 35172 :=
  @tile test 35168 4 (by kernel_check_true)

private theorem tile35172 : Holds test 35172 35176 :=
  @tile test 35172 4 (by kernel_check_true)

private theorem tile35176 : Holds test 35176 35180 :=
  @tile test 35176 4 (by kernel_check_true)

private theorem tile35180 : Holds test 35180 35184 :=
  @tile test 35180 4 (by kernel_check_true)

private theorem tile35184 : Holds test 35184 35188 :=
  @tile test 35184 4 (by kernel_check_true)

private theorem tile35188 : Holds test 35188 35192 :=
  @tile test 35188 4 (by kernel_check_true)

private theorem tile35192 : Holds test 35192 35196 :=
  @tile test 35192 4 (by kernel_check_true)

private theorem tile35196 : Holds test 35196 35200 :=
  @tile test 35196 4 (by kernel_check_true)

private theorem tile35200 : Holds test 35200 35204 :=
  @tile test 35200 4 (by kernel_check_true)

private theorem tile35204 : Holds test 35204 35208 :=
  @tile test 35204 4 (by kernel_check_true)

private theorem tile35208 : Holds test 35208 35212 :=
  @tile test 35208 4 (by kernel_check_true)

private theorem tile35212 : Holds test 35212 35216 :=
  @tile test 35212 4 (by kernel_check_true)

private theorem tile35216 : Holds test 35216 35220 :=
  @tile test 35216 4 (by kernel_check_true)

private theorem tile35220 : Holds test 35220 35224 :=
  @tile test 35220 4 (by kernel_check_true)

private theorem tile35224 : Holds test 35224 35228 :=
  @tile test 35224 4 (by kernel_check_true)

private theorem tile35228 : Holds test 35228 35232 :=
  @tile test 35228 4 (by kernel_check_true)

private theorem tile35232 : Holds test 35232 35236 :=
  @tile test 35232 4 (by kernel_check_true)

private theorem tile35236 : Holds test 35236 35240 :=
  @tile test 35236 4 (by kernel_check_true)

private theorem tile35240 : Holds test 35240 35244 :=
  @tile test 35240 4 (by kernel_check_true)

private theorem tile35244 : Holds test 35244 35248 :=
  @tile test 35244 4 (by kernel_check_true)

private theorem tile35248 : Holds test 35248 35252 :=
  @tile test 35248 4 (by kernel_check_true)

private theorem tile35252 : Holds test 35252 35256 :=
  @tile test 35252 4 (by kernel_check_true)

private theorem tile35256 : Holds test 35256 35260 :=
  @tile test 35256 4 (by kernel_check_true)

private theorem tile35260 : Holds test 35260 35264 :=
  @tile test 35260 4 (by kernel_check_true)

private theorem tile35264 : Holds test 35264 35268 :=
  @tile test 35264 4 (by kernel_check_true)

private theorem tile35268 : Holds test 35268 35272 :=
  @tile test 35268 4 (by kernel_check_true)

private theorem tile35272 : Holds test 35272 35276 :=
  @tile test 35272 4 (by kernel_check_true)

private theorem tile35276 : Holds test 35276 35280 :=
  @tile test 35276 4 (by kernel_check_true)

private theorem tile35280 : Holds test 35280 35284 :=
  @tile test 35280 4 (by kernel_check_true)

private theorem tile35284 : Holds test 35284 35288 :=
  @tile test 35284 4 (by kernel_check_true)

private theorem tile35288 : Holds test 35288 35292 :=
  @tile test 35288 4 (by kernel_check_true)

private theorem tile35292 : Holds test 35292 35296 :=
  @tile test 35292 4 (by kernel_check_true)

private theorem tile35296 : Holds test 35296 35300 :=
  @tile test 35296 4 (by kernel_check_true)

private theorem tile35300 : Holds test 35300 35304 :=
  @tile test 35300 4 (by kernel_check_true)

private theorem tile35304 : Holds test 35304 35308 :=
  @tile test 35304 4 (by kernel_check_true)

private theorem tile35308 : Holds test 35308 35312 :=
  @tile test 35308 4 (by kernel_check_true)

private theorem tile35312 : Holds test 35312 35316 :=
  @tile test 35312 4 (by kernel_check_true)

private theorem tile35316 : Holds test 35316 35320 :=
  @tile test 35316 4 (by kernel_check_true)

private theorem tile35320 : Holds test 35320 35324 :=
  @tile test 35320 4 (by kernel_check_true)

private theorem tile35324 : Holds test 35324 35328 :=
  @tile test 35324 4 (by kernel_check_true)

theorem rows35072 : Holds test 35072 35328 :=
  (join (join (join (join (join (join tile35072 tile35076) (join tile35080 tile35084)) (join (join tile35088 tile35092) (join tile35096 tile35100))) (join (join (join tile35104 tile35108) (join tile35112 tile35116)) (join (join tile35120 tile35124) (join tile35128 tile35132)))) (join (join (join (join tile35136 tile35140) (join tile35144 tile35148)) (join (join tile35152 tile35156) (join tile35160 tile35164))) (join (join (join tile35168 tile35172) (join tile35176 tile35180)) (join (join tile35184 tile35188) (join tile35192 tile35196))))) (join (join (join (join (join tile35200 tile35204) (join tile35208 tile35212)) (join (join tile35216 tile35220) (join tile35224 tile35228))) (join (join (join tile35232 tile35236) (join tile35240 tile35244)) (join (join tile35248 tile35252) (join tile35256 tile35260)))) (join (join (join (join tile35264 tile35268) (join tile35272 tile35276)) (join (join tile35280 tile35284) (join tile35288 tile35292))) (join (join (join tile35296 tile35300) (join tile35304 tile35308)) (join (join tile35312 tile35316) (join tile35320 tile35324))))))

end Levine.RankThreeLowModel
