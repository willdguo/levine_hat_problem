import Levine.RankThreeLowCharts.Chart1051SharedShards.Input
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup003

namespace Levine.RankThreeLowCharts.Chart1051
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move108127 : moveTest 108127 = true := by kernel_check_true
private theorem target108127 : target (flat 108127) = 45468 := of_decide_eq_true (by kernel_check_true)

private theorem move108128 : moveTest 108128 = true := by kernel_check_true
private theorem target108128 : target (flat 108128) = 45475 := of_decide_eq_true (by kernel_check_true)

private theorem move108129 : moveTest 108129 = true := by kernel_check_true
private theorem target108129 : target (flat 108129) = 45481 := of_decide_eq_true (by kernel_check_true)

private theorem move108130 : moveTest 108130 = true := by kernel_check_true
private theorem target108130 : target (flat 108130) = 45476 := of_decide_eq_true (by kernel_check_true)

private theorem move108131 : moveTest 108131 = true := by kernel_check_true
private theorem target108131 : target (flat 108131) = 45456 := of_decide_eq_true (by kernel_check_true)

private theorem move108132 : moveTest 108132 = true := by kernel_check_true
private theorem target108132 : target (flat 108132) = 45471 := of_decide_eq_true (by kernel_check_true)

private theorem move108133 : moveTest 108133 = true := by kernel_check_true
private theorem target108133 : target (flat 108133) = 45486 := of_decide_eq_true (by kernel_check_true)

private theorem move108134 : moveTest 108134 = true := by kernel_check_true
private theorem target108134 : target (flat 108134) = 45472 := of_decide_eq_true (by kernel_check_true)

private theorem move108135 : moveTest 108135 = true := by kernel_check_true
private theorem target108135 : target (flat 108135) = 45447 := of_decide_eq_true (by kernel_check_true)

private theorem move108136 : moveTest 108136 = true := by kernel_check_true
private theorem target108136 : target (flat 108136) = 45478 := of_decide_eq_true (by kernel_check_true)

private theorem move108137 : moveTest 108137 = true := by kernel_check_true
private theorem target108137 : target (flat 108137) = 45452 := of_decide_eq_true (by kernel_check_true)

private theorem move108138 : moveTest 108138 = true := by kernel_check_true
private theorem target108138 : target (flat 108138) = 45448 := of_decide_eq_true (by kernel_check_true)

private theorem move108139 : moveTest 108139 = true := by kernel_check_true
private theorem target108139 : target (flat 108139) = 45445 := of_decide_eq_true (by kernel_check_true)

private theorem move108140 : moveTest 108140 = true := by kernel_check_true
private theorem target108140 : target (flat 108140) = 45463 := of_decide_eq_true (by kernel_check_true)

private theorem move108141 : moveTest 108141 = true := by kernel_check_true
private theorem target108141 : target (flat 108141) = 45467 := of_decide_eq_true (by kernel_check_true)

private theorem move108142 : moveTest 108142 = true := by kernel_check_true
private theorem target108142 : target (flat 108142) = 45453 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 108127 ≤ a) (hi : a < 108143) :
    CheckedAddress a := by
  have choice : a = 108127 ∨ a = 108128 ∨ a = 108129 ∨ a = 108130 ∨ a = 108131 ∨ a = 108132 ∨ a = 108133 ∨ a = 108134 ∨ a = 108135 ∨ a = 108136 ∨ a = 108137 ∨ a = 108138 ∨ a = 108139 ∨ a = 108140 ∨ a = 108141 ∨ a = 108142 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108127]
    exact ⟨move108127, price45468⟩
  · unfold CheckedAddress
    rw [target108128]
    exact ⟨move108128, price45475⟩
  · unfold CheckedAddress
    rw [target108129]
    exact ⟨move108129, price45481⟩
  · unfold CheckedAddress
    rw [target108130]
    exact ⟨move108130, price45476⟩
  · unfold CheckedAddress
    rw [target108131]
    exact ⟨move108131, price45456⟩
  · unfold CheckedAddress
    rw [target108132]
    exact ⟨move108132, price45471⟩
  · unfold CheckedAddress
    rw [target108133]
    exact ⟨move108133, price45486⟩
  · unfold CheckedAddress
    rw [target108134]
    exact ⟨move108134, price45472⟩
  · unfold CheckedAddress
    rw [target108135]
    exact ⟨move108135, price45447⟩
  · unfold CheckedAddress
    rw [target108136]
    exact ⟨move108136, price45478⟩
  · unfold CheckedAddress
    rw [target108137]
    exact ⟨move108137, price45452⟩
  · unfold CheckedAddress
    rw [target108138]
    exact ⟨move108138, price45448⟩
  · unfold CheckedAddress
    rw [target108139]
    exact ⟨move108139, price45445⟩
  · unfold CheckedAddress
    rw [target108140]
    exact ⟨move108140, price45463⟩
  · unfold CheckedAddress
    rw [target108141]
    exact ⟨move108141, price45467⟩
  · unfold CheckedAddress
    rw [target108142]
    exact ⟨move108142, price45453⟩

private theorem move108143 : moveTest 108143 = true := by kernel_check_true
private theorem target108143 : target (flat 108143) = 45465 := of_decide_eq_true (by kernel_check_true)

private theorem move108144 : moveTest 108144 = true := by kernel_check_true
private theorem target108144 : target (flat 108144) = 45482 := of_decide_eq_true (by kernel_check_true)

private theorem move108145 : moveTest 108145 = true := by kernel_check_true
private theorem target108145 : target (flat 108145) = 45477 := of_decide_eq_true (by kernel_check_true)

private theorem move108146 : moveTest 108146 = true := by kernel_check_true
private theorem target108146 : target (flat 108146) = 45500 := of_decide_eq_true (by kernel_check_true)

private theorem move108147 : moveTest 108147 = true := by kernel_check_true
private theorem target108147 : target (flat 108147) = 45489 := of_decide_eq_true (by kernel_check_true)

private theorem move108148 : moveTest 108148 = true := by kernel_check_true
private theorem target108148 : target (flat 108148) = 45470 := of_decide_eq_true (by kernel_check_true)

private theorem move108149 : moveTest 108149 = true := by kernel_check_true
private theorem target108149 : target (flat 108149) = 45481 := of_decide_eq_true (by kernel_check_true)

private theorem move108150 : moveTest 108150 = true := by kernel_check_true
private theorem target108150 : target (flat 108150) = 45476 := of_decide_eq_true (by kernel_check_true)

private theorem move108151 : moveTest 108151 = true := by kernel_check_true
private theorem target108151 : target (flat 108151) = 45499 := of_decide_eq_true (by kernel_check_true)

private theorem move108152 : moveTest 108152 = true := by kernel_check_true
private theorem target108152 : target (flat 108152) = 45451 := of_decide_eq_true (by kernel_check_true)

private theorem move108153 : moveTest 108153 = true := by kernel_check_true
private theorem target108153 : target (flat 108153) = 45455 := of_decide_eq_true (by kernel_check_true)

private theorem move108154 : moveTest 108154 = true := by kernel_check_true
private theorem target108154 : target (flat 108154) = 45501 := of_decide_eq_true (by kernel_check_true)

private theorem move108155 : moveTest 108155 = true := by kernel_check_true
private theorem target108155 : target (flat 108155) = 45487 := of_decide_eq_true (by kernel_check_true)

private theorem move108156 : moveTest 108156 = true := by kernel_check_true
private theorem target108156 : target (flat 108156) = 45454 := of_decide_eq_true (by kernel_check_true)

private theorem move108157 : moveTest 108157 = true := by kernel_check_true
private theorem target108157 : target (flat 108157) = 45446 := of_decide_eq_true (by kernel_check_true)

private theorem move108158 : moveTest 108158 = true := by kernel_check_true
private theorem target108158 : target (flat 108158) = 45444 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 108143 ≤ a) (hi : a < 108159) :
    CheckedAddress a := by
  have choice : a = 108143 ∨ a = 108144 ∨ a = 108145 ∨ a = 108146 ∨ a = 108147 ∨ a = 108148 ∨ a = 108149 ∨ a = 108150 ∨ a = 108151 ∨ a = 108152 ∨ a = 108153 ∨ a = 108154 ∨ a = 108155 ∨ a = 108156 ∨ a = 108157 ∨ a = 108158 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108143]
    exact ⟨move108143, price45465⟩
  · unfold CheckedAddress
    rw [target108144]
    exact ⟨move108144, price45482⟩
  · unfold CheckedAddress
    rw [target108145]
    exact ⟨move108145, price45477⟩
  · unfold CheckedAddress
    rw [target108146]
    exact ⟨move108146, price45500⟩
  · unfold CheckedAddress
    rw [target108147]
    exact ⟨move108147, price45489⟩
  · unfold CheckedAddress
    rw [target108148]
    exact ⟨move108148, price45470⟩
  · unfold CheckedAddress
    rw [target108149]
    exact ⟨move108149, price45481⟩
  · unfold CheckedAddress
    rw [target108150]
    exact ⟨move108150, price45476⟩
  · unfold CheckedAddress
    rw [target108151]
    exact ⟨move108151, price45499⟩
  · unfold CheckedAddress
    rw [target108152]
    exact ⟨move108152, price45451⟩
  · unfold CheckedAddress
    rw [target108153]
    exact ⟨move108153, price45455⟩
  · unfold CheckedAddress
    rw [target108154]
    exact ⟨move108154, price45501⟩
  · unfold CheckedAddress
    rw [target108155]
    exact ⟨move108155, price45487⟩
  · unfold CheckedAddress
    rw [target108156]
    exact ⟨move108156, price45454⟩
  · unfold CheckedAddress
    rw [target108157]
    exact ⟨move108157, price45446⟩
  · unfold CheckedAddress
    rw [target108158]
    exact ⟨move108158, price45444⟩

private theorem move108159 : moveTest 108159 = true := by kernel_check_true
private theorem target108159 : target (flat 108159) = 45443 := of_decide_eq_true (by kernel_check_true)

private theorem move108160 : moveTest 108160 = true := by kernel_check_true
private theorem target108160 : target (flat 108160) = 45462 := of_decide_eq_true (by kernel_check_true)

private theorem move108161 : moveTest 108161 = true := by kernel_check_true
private theorem target108161 : target (flat 108161) = 45461 := of_decide_eq_true (by kernel_check_true)

private theorem move108162 : moveTest 108162 = true := by kernel_check_true
private theorem target108162 : target (flat 108162) = 45466 := of_decide_eq_true (by kernel_check_true)

private theorem move108163 : moveTest 108163 = true := by kernel_check_true
private theorem target108163 : target (flat 108163) = 45473 := of_decide_eq_true (by kernel_check_true)

private theorem move108164 : moveTest 108164 = true := by kernel_check_true
private theorem target108164 : target (flat 108164) = 45469 := of_decide_eq_true (by kernel_check_true)

private theorem move108165 : moveTest 108165 = true := by kernel_check_true
private theorem target108165 : target (flat 108165) = 45468 := of_decide_eq_true (by kernel_check_true)

private theorem move108166 : moveTest 108166 = true := by kernel_check_true
private theorem target108166 : target (flat 108166) = 45464 := of_decide_eq_true (by kernel_check_true)

private theorem move108167 : moveTest 108167 = true := by kernel_check_true
private theorem target108167 : target (flat 108167) = 45474 := of_decide_eq_true (by kernel_check_true)

private theorem move108168 : moveTest 108168 = true := by kernel_check_true
private theorem target108168 : target (flat 108168) = 45475 := of_decide_eq_true (by kernel_check_true)

private theorem move108169 : moveTest 108169 = true := by kernel_check_true
private theorem target108169 : target (flat 108169) = 45502 := of_decide_eq_true (by kernel_check_true)

private theorem move108170 : moveTest 108170 = true := by kernel_check_true
private theorem target108170 : target (flat 108170) = 45488 := of_decide_eq_true (by kernel_check_true)

private theorem move108171 : moveTest 108171 = true := by kernel_check_true
private theorem target108171 : target (flat 108171) = 45472 := of_decide_eq_true (by kernel_check_true)

private theorem move108172 : moveTest 108172 = true := by kernel_check_true
private theorem target108172 : target (flat 108172) = 45486 := of_decide_eq_true (by kernel_check_true)

private theorem move108173 : moveTest 108173 = true := by kernel_check_true
private theorem target108173 : target (flat 108173) = 45456 := of_decide_eq_true (by kernel_check_true)

private theorem move108174 : moveTest 108174 = true := by kernel_check_true
private theorem target108174 : target (flat 108174) = 45471 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 108159 ≤ a) (hi : a < 108175) :
    CheckedAddress a := by
  have choice : a = 108159 ∨ a = 108160 ∨ a = 108161 ∨ a = 108162 ∨ a = 108163 ∨ a = 108164 ∨ a = 108165 ∨ a = 108166 ∨ a = 108167 ∨ a = 108168 ∨ a = 108169 ∨ a = 108170 ∨ a = 108171 ∨ a = 108172 ∨ a = 108173 ∨ a = 108174 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108159]
    exact ⟨move108159, price45443⟩
  · unfold CheckedAddress
    rw [target108160]
    exact ⟨move108160, price45462⟩
  · unfold CheckedAddress
    rw [target108161]
    exact ⟨move108161, price45461⟩
  · unfold CheckedAddress
    rw [target108162]
    exact ⟨move108162, price45466⟩
  · unfold CheckedAddress
    rw [target108163]
    exact ⟨move108163, price45473⟩
  · unfold CheckedAddress
    rw [target108164]
    exact ⟨move108164, price45469⟩
  · unfold CheckedAddress
    rw [target108165]
    exact ⟨move108165, price45468⟩
  · unfold CheckedAddress
    rw [target108166]
    exact ⟨move108166, price45464⟩
  · unfold CheckedAddress
    rw [target108167]
    exact ⟨move108167, price45474⟩
  · unfold CheckedAddress
    rw [target108168]
    exact ⟨move108168, price45475⟩
  · unfold CheckedAddress
    rw [target108169]
    exact ⟨move108169, price45502⟩
  · unfold CheckedAddress
    rw [target108170]
    exact ⟨move108170, price45488⟩
  · unfold CheckedAddress
    rw [target108171]
    exact ⟨move108171, price45472⟩
  · unfold CheckedAddress
    rw [target108172]
    exact ⟨move108172, price45486⟩
  · unfold CheckedAddress
    rw [target108173]
    exact ⟨move108173, price45456⟩
  · unfold CheckedAddress
    rw [target108174]
    exact ⟨move108174, price45471⟩

private theorem move108175 : moveTest 108175 = true := by kernel_check_true
private theorem target108175 : target (flat 108175) = 45502 := of_decide_eq_true (by kernel_check_true)

private theorem move108176 : moveTest 108176 = true := by kernel_check_true
private theorem target108176 : target (flat 108176) = 45502 := of_decide_eq_true (by kernel_check_true)

private theorem move108177 : moveTest 108177 = true := by kernel_check_true
private theorem target108177 : target (flat 108177) = 45488 := of_decide_eq_true (by kernel_check_true)

private theorem move108178 : moveTest 108178 = true := by kernel_check_true
private theorem target108178 : target (flat 108178) = 45475 := of_decide_eq_true (by kernel_check_true)

private theorem move108179 : moveTest 108179 = true := by kernel_check_true
private theorem target108179 : target (flat 108179) = 45475 := of_decide_eq_true (by kernel_check_true)

private theorem move108180 : moveTest 108180 = true := by kernel_check_true
private theorem target108180 : target (flat 108180) = 45488 := of_decide_eq_true (by kernel_check_true)

private theorem move108181 : moveTest 108181 = true := by kernel_check_true
private theorem target108181 : target (flat 108181) = 45444 := of_decide_eq_true (by kernel_check_true)

private theorem move108182 : moveTest 108182 = true := by kernel_check_true
private theorem target108182 : target (flat 108182) = 45447 := of_decide_eq_true (by kernel_check_true)

private theorem move108183 : moveTest 108183 = true := by kernel_check_true
private theorem target108183 : target (flat 108183) = 45452 := of_decide_eq_true (by kernel_check_true)

private theorem move108184 : moveTest 108184 = true := by kernel_check_true
private theorem target108184 : target (flat 108184) = 45445 := of_decide_eq_true (by kernel_check_true)

private theorem move108185 : moveTest 108185 = true := by kernel_check_true
private theorem target108185 : target (flat 108185) = 45448 := of_decide_eq_true (by kernel_check_true)

private theorem move108186 : moveTest 108186 = true := by kernel_check_true
private theorem target108186 : target (flat 108186) = 45452 := of_decide_eq_true (by kernel_check_true)

private theorem move108187 : moveTest 108187 = true := by kernel_check_true
private theorem target108187 : target (flat 108187) = 45448 := of_decide_eq_true (by kernel_check_true)

private theorem move108188 : moveTest 108188 = true := by kernel_check_true
private theorem target108188 : target (flat 108188) = 45467 := of_decide_eq_true (by kernel_check_true)

private theorem move108189 : moveTest 108189 = true := by kernel_check_true
private theorem target108189 : target (flat 108189) = 45478 := of_decide_eq_true (by kernel_check_true)

private theorem move108190 : moveTest 108190 = true := by kernel_check_true
private theorem target108190 : target (flat 108190) = 45478 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 108175 ≤ a) (hi : a < 108191) :
    CheckedAddress a := by
  have choice : a = 108175 ∨ a = 108176 ∨ a = 108177 ∨ a = 108178 ∨ a = 108179 ∨ a = 108180 ∨ a = 108181 ∨ a = 108182 ∨ a = 108183 ∨ a = 108184 ∨ a = 108185 ∨ a = 108186 ∨ a = 108187 ∨ a = 108188 ∨ a = 108189 ∨ a = 108190 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108175]
    exact ⟨move108175, price45502⟩
  · unfold CheckedAddress
    rw [target108176]
    exact ⟨move108176, price45502⟩
  · unfold CheckedAddress
    rw [target108177]
    exact ⟨move108177, price45488⟩
  · unfold CheckedAddress
    rw [target108178]
    exact ⟨move108178, price45475⟩
  · unfold CheckedAddress
    rw [target108179]
    exact ⟨move108179, price45475⟩
  · unfold CheckedAddress
    rw [target108180]
    exact ⟨move108180, price45488⟩
  · unfold CheckedAddress
    rw [target108181]
    exact ⟨move108181, price45444⟩
  · unfold CheckedAddress
    rw [target108182]
    exact ⟨move108182, price45447⟩
  · unfold CheckedAddress
    rw [target108183]
    exact ⟨move108183, price45452⟩
  · unfold CheckedAddress
    rw [target108184]
    exact ⟨move108184, price45445⟩
  · unfold CheckedAddress
    rw [target108185]
    exact ⟨move108185, price45448⟩
  · unfold CheckedAddress
    rw [target108186]
    exact ⟨move108186, price45452⟩
  · unfold CheckedAddress
    rw [target108187]
    exact ⟨move108187, price45448⟩
  · unfold CheckedAddress
    rw [target108188]
    exact ⟨move108188, price45467⟩
  · unfold CheckedAddress
    rw [target108189]
    exact ⟨move108189, price45478⟩
  · unfold CheckedAddress
    rw [target108190]
    exact ⟨move108190, price45478⟩

end Levine.RankThreeLowCharts.Chart1051
