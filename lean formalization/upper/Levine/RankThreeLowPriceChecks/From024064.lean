import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile24064 : Holds test 24064 24068 :=
  @tile test 24064 4 (by kernel_check_true)

private theorem tile24068 : Holds test 24068 24072 :=
  @tile test 24068 4 (by kernel_check_true)

private theorem tile24072 : Holds test 24072 24076 :=
  @tile test 24072 4 (by kernel_check_true)

private theorem tile24076 : Holds test 24076 24080 :=
  @tile test 24076 4 (by kernel_check_true)

private theorem tile24080 : Holds test 24080 24084 :=
  @tile test 24080 4 (by kernel_check_true)

private theorem tile24084 : Holds test 24084 24088 :=
  @tile test 24084 4 (by kernel_check_true)

private theorem tile24088 : Holds test 24088 24092 :=
  @tile test 24088 4 (by kernel_check_true)

private theorem tile24092 : Holds test 24092 24096 :=
  @tile test 24092 4 (by kernel_check_true)

private theorem tile24096 : Holds test 24096 24100 :=
  @tile test 24096 4 (by kernel_check_true)

private theorem tile24100 : Holds test 24100 24104 :=
  @tile test 24100 4 (by kernel_check_true)

private theorem tile24104 : Holds test 24104 24108 :=
  @tile test 24104 4 (by kernel_check_true)

private theorem tile24108 : Holds test 24108 24112 :=
  @tile test 24108 4 (by kernel_check_true)

private theorem tile24112 : Holds test 24112 24116 :=
  @tile test 24112 4 (by kernel_check_true)

private theorem tile24116 : Holds test 24116 24120 :=
  @tile test 24116 4 (by kernel_check_true)

private theorem tile24120 : Holds test 24120 24124 :=
  @tile test 24120 4 (by kernel_check_true)

private theorem tile24124 : Holds test 24124 24128 :=
  @tile test 24124 4 (by kernel_check_true)

private theorem tile24128 : Holds test 24128 24132 :=
  @tile test 24128 4 (by kernel_check_true)

private theorem tile24132 : Holds test 24132 24136 :=
  @tile test 24132 4 (by kernel_check_true)

private theorem tile24136 : Holds test 24136 24140 :=
  @tile test 24136 4 (by kernel_check_true)

private theorem tile24140 : Holds test 24140 24144 :=
  @tile test 24140 4 (by kernel_check_true)

private theorem tile24144 : Holds test 24144 24148 :=
  @tile test 24144 4 (by kernel_check_true)

private theorem tile24148 : Holds test 24148 24152 :=
  @tile test 24148 4 (by kernel_check_true)

private theorem tile24152 : Holds test 24152 24156 :=
  @tile test 24152 4 (by kernel_check_true)

private theorem tile24156 : Holds test 24156 24160 :=
  @tile test 24156 4 (by kernel_check_true)

private theorem tile24160 : Holds test 24160 24164 :=
  @tile test 24160 4 (by kernel_check_true)

private theorem tile24164 : Holds test 24164 24168 :=
  @tile test 24164 4 (by kernel_check_true)

private theorem tile24168 : Holds test 24168 24172 :=
  @tile test 24168 4 (by kernel_check_true)

private theorem tile24172 : Holds test 24172 24176 :=
  @tile test 24172 4 (by kernel_check_true)

private theorem tile24176 : Holds test 24176 24180 :=
  @tile test 24176 4 (by kernel_check_true)

private theorem tile24180 : Holds test 24180 24184 :=
  @tile test 24180 4 (by kernel_check_true)

private theorem tile24184 : Holds test 24184 24188 :=
  @tile test 24184 4 (by kernel_check_true)

private theorem tile24188 : Holds test 24188 24192 :=
  @tile test 24188 4 (by kernel_check_true)

private theorem tile24192 : Holds test 24192 24196 :=
  @tile test 24192 4 (by kernel_check_true)

private theorem tile24196 : Holds test 24196 24200 :=
  @tile test 24196 4 (by kernel_check_true)

private theorem tile24200 : Holds test 24200 24204 :=
  @tile test 24200 4 (by kernel_check_true)

private theorem tile24204 : Holds test 24204 24208 :=
  @tile test 24204 4 (by kernel_check_true)

private theorem tile24208 : Holds test 24208 24212 :=
  @tile test 24208 4 (by kernel_check_true)

private theorem tile24212 : Holds test 24212 24216 :=
  @tile test 24212 4 (by kernel_check_true)

private theorem tile24216 : Holds test 24216 24220 :=
  @tile test 24216 4 (by kernel_check_true)

private theorem tile24220 : Holds test 24220 24224 :=
  @tile test 24220 4 (by kernel_check_true)

private theorem tile24224 : Holds test 24224 24228 :=
  @tile test 24224 4 (by kernel_check_true)

private theorem tile24228 : Holds test 24228 24232 :=
  @tile test 24228 4 (by kernel_check_true)

private theorem tile24232 : Holds test 24232 24236 :=
  @tile test 24232 4 (by kernel_check_true)

private theorem tile24236 : Holds test 24236 24240 :=
  @tile test 24236 4 (by kernel_check_true)

private theorem tile24240 : Holds test 24240 24244 :=
  @tile test 24240 4 (by kernel_check_true)

private theorem tile24244 : Holds test 24244 24248 :=
  @tile test 24244 4 (by kernel_check_true)

private theorem tile24248 : Holds test 24248 24252 :=
  @tile test 24248 4 (by kernel_check_true)

private theorem tile24252 : Holds test 24252 24256 :=
  @tile test 24252 4 (by kernel_check_true)

private theorem tile24256 : Holds test 24256 24260 :=
  @tile test 24256 4 (by kernel_check_true)

private theorem tile24260 : Holds test 24260 24264 :=
  @tile test 24260 4 (by kernel_check_true)

private theorem tile24264 : Holds test 24264 24268 :=
  @tile test 24264 4 (by kernel_check_true)

private theorem tile24268 : Holds test 24268 24272 :=
  @tile test 24268 4 (by kernel_check_true)

private theorem tile24272 : Holds test 24272 24276 :=
  @tile test 24272 4 (by kernel_check_true)

private theorem tile24276 : Holds test 24276 24280 :=
  @tile test 24276 4 (by kernel_check_true)

private theorem tile24280 : Holds test 24280 24284 :=
  @tile test 24280 4 (by kernel_check_true)

private theorem tile24284 : Holds test 24284 24288 :=
  @tile test 24284 4 (by kernel_check_true)

private theorem tile24288 : Holds test 24288 24292 :=
  @tile test 24288 4 (by kernel_check_true)

private theorem tile24292 : Holds test 24292 24296 :=
  @tile test 24292 4 (by kernel_check_true)

private theorem tile24296 : Holds test 24296 24300 :=
  @tile test 24296 4 (by kernel_check_true)

private theorem tile24300 : Holds test 24300 24304 :=
  @tile test 24300 4 (by kernel_check_true)

private theorem tile24304 : Holds test 24304 24308 :=
  @tile test 24304 4 (by kernel_check_true)

private theorem tile24308 : Holds test 24308 24312 :=
  @tile test 24308 4 (by kernel_check_true)

private theorem tile24312 : Holds test 24312 24316 :=
  @tile test 24312 4 (by kernel_check_true)

private theorem tile24316 : Holds test 24316 24320 :=
  @tile test 24316 4 (by kernel_check_true)

theorem rows24064 : Holds test 24064 24320 :=
  (join (join (join (join (join (join tile24064 tile24068) (join tile24072 tile24076)) (join (join tile24080 tile24084) (join tile24088 tile24092))) (join (join (join tile24096 tile24100) (join tile24104 tile24108)) (join (join tile24112 tile24116) (join tile24120 tile24124)))) (join (join (join (join tile24128 tile24132) (join tile24136 tile24140)) (join (join tile24144 tile24148) (join tile24152 tile24156))) (join (join (join tile24160 tile24164) (join tile24168 tile24172)) (join (join tile24176 tile24180) (join tile24184 tile24188))))) (join (join (join (join (join tile24192 tile24196) (join tile24200 tile24204)) (join (join tile24208 tile24212) (join tile24216 tile24220))) (join (join (join tile24224 tile24228) (join tile24232 tile24236)) (join (join tile24240 tile24244) (join tile24248 tile24252)))) (join (join (join (join tile24256 tile24260) (join tile24264 tile24268)) (join (join tile24272 tile24276) (join tile24280 tile24284))) (join (join (join tile24288 tile24292) (join tile24296 tile24300)) (join (join tile24304 tile24308) (join tile24312 tile24316))))))

end Levine.RankThreeLowModel
