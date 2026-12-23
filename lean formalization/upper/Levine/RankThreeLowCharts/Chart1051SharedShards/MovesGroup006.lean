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

private theorem move108191 : moveTest 108191 = true := by kernel_check_true
private theorem target108191 : target (flat 108191) = 45463 := of_decide_eq_true (by kernel_check_true)

private theorem move108192 : moveTest 108192 = true := by kernel_check_true
private theorem target108192 : target (flat 108192) = 45445 := of_decide_eq_true (by kernel_check_true)

private theorem move108193 : moveTest 108193 = true := by kernel_check_true
private theorem target108193 : target (flat 108193) = 45463 := of_decide_eq_true (by kernel_check_true)

private theorem move108194 : moveTest 108194 = true := by kernel_check_true
private theorem target108194 : target (flat 108194) = 45467 := of_decide_eq_true (by kernel_check_true)

private theorem move108195 : moveTest 108195 = true := by kernel_check_true
private theorem target108195 : target (flat 108195) = 45462 := of_decide_eq_true (by kernel_check_true)

private theorem move108196 : moveTest 108196 = true := by kernel_check_true
private theorem target108196 : target (flat 108196) = 45453 := of_decide_eq_true (by kernel_check_true)

private theorem move108197 : moveTest 108197 = true := by kernel_check_true
private theorem target108197 : target (flat 108197) = 45465 := of_decide_eq_true (by kernel_check_true)

private theorem move108198 : moveTest 108198 = true := by kernel_check_true
private theorem target108198 : target (flat 108198) = 45482 := of_decide_eq_true (by kernel_check_true)

private theorem move108199 : moveTest 108199 = true := by kernel_check_true
private theorem target108199 : target (flat 108199) = 45454 := of_decide_eq_true (by kernel_check_true)

private theorem move108200 : moveTest 108200 = true := by kernel_check_true
private theorem target108200 : target (flat 108200) = 45466 := of_decide_eq_true (by kernel_check_true)

private theorem move108201 : moveTest 108201 = true := by kernel_check_true
private theorem target108201 : target (flat 108201) = 45481 := of_decide_eq_true (by kernel_check_true)

private theorem move108202 : moveTest 108202 = true := by kernel_check_true
private theorem target108202 : target (flat 108202) = 45477 := of_decide_eq_true (by kernel_check_true)

private theorem move108203 : moveTest 108203 = true := by kernel_check_true
private theorem target108203 : target (flat 108203) = 45501 := of_decide_eq_true (by kernel_check_true)

private theorem move108204 : moveTest 108204 = true := by kernel_check_true
private theorem target108204 : target (flat 108204) = 45473 := of_decide_eq_true (by kernel_check_true)

private theorem move108205 : moveTest 108205 = true := by kernel_check_true
private theorem target108205 : target (flat 108205) = 45489 := of_decide_eq_true (by kernel_check_true)

private theorem move108206 : moveTest 108206 = true := by kernel_check_true
private theorem target108206 : target (flat 108206) = 45500 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 108191 ≤ a) (hi : a < 108207) :
    CheckedAddress a := by
  have choice : a = 108191 ∨ a = 108192 ∨ a = 108193 ∨ a = 108194 ∨ a = 108195 ∨ a = 108196 ∨ a = 108197 ∨ a = 108198 ∨ a = 108199 ∨ a = 108200 ∨ a = 108201 ∨ a = 108202 ∨ a = 108203 ∨ a = 108204 ∨ a = 108205 ∨ a = 108206 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108191]
    exact ⟨move108191, price45463⟩
  · unfold CheckedAddress
    rw [target108192]
    exact ⟨move108192, price45445⟩
  · unfold CheckedAddress
    rw [target108193]
    exact ⟨move108193, price45463⟩
  · unfold CheckedAddress
    rw [target108194]
    exact ⟨move108194, price45467⟩
  · unfold CheckedAddress
    rw [target108195]
    exact ⟨move108195, price45462⟩
  · unfold CheckedAddress
    rw [target108196]
    exact ⟨move108196, price45453⟩
  · unfold CheckedAddress
    rw [target108197]
    exact ⟨move108197, price45465⟩
  · unfold CheckedAddress
    rw [target108198]
    exact ⟨move108198, price45482⟩
  · unfold CheckedAddress
    rw [target108199]
    exact ⟨move108199, price45454⟩
  · unfold CheckedAddress
    rw [target108200]
    exact ⟨move108200, price45466⟩
  · unfold CheckedAddress
    rw [target108201]
    exact ⟨move108201, price45481⟩
  · unfold CheckedAddress
    rw [target108202]
    exact ⟨move108202, price45477⟩
  · unfold CheckedAddress
    rw [target108203]
    exact ⟨move108203, price45501⟩
  · unfold CheckedAddress
    rw [target108204]
    exact ⟨move108204, price45473⟩
  · unfold CheckedAddress
    rw [target108205]
    exact ⟨move108205, price45489⟩
  · unfold CheckedAddress
    rw [target108206]
    exact ⟨move108206, price45500⟩

private theorem move108207 : moveTest 108207 = true := by kernel_check_true
private theorem target108207 : target (flat 108207) = 45470 := of_decide_eq_true (by kernel_check_true)

private theorem move108208 : moveTest 108208 = true := by kernel_check_true
private theorem target108208 : target (flat 108208) = 45469 := of_decide_eq_true (by kernel_check_true)

private theorem move108209 : moveTest 108209 = true := by kernel_check_true
private theorem target108209 : target (flat 108209) = 45487 := of_decide_eq_true (by kernel_check_true)

private theorem move108210 : moveTest 108210 = true := by kernel_check_true
private theorem target108210 : target (flat 108210) = 45499 := of_decide_eq_true (by kernel_check_true)

private theorem move108211 : moveTest 108211 = true := by kernel_check_true
private theorem target108211 : target (flat 108211) = 45451 := of_decide_eq_true (by kernel_check_true)

private theorem move108212 : moveTest 108212 = true := by kernel_check_true
private theorem target108212 : target (flat 108212) = 45456 := of_decide_eq_true (by kernel_check_true)

private theorem move108213 : moveTest 108213 = true := by kernel_check_true
private theorem target108213 : target (flat 108213) = 45500 := of_decide_eq_true (by kernel_check_true)

private theorem move108214 : moveTest 108214 = true := by kernel_check_true
private theorem target108214 : target (flat 108214) = 45453 := of_decide_eq_true (by kernel_check_true)

private theorem move108215 : moveTest 108215 = true := by kernel_check_true
private theorem target108215 : target (flat 108215) = 45443 := of_decide_eq_true (by kernel_check_true)

private theorem move108216 : moveTest 108216 = true := by kernel_check_true
private theorem target108216 : target (flat 108216) = 45470 := of_decide_eq_true (by kernel_check_true)

private theorem move108217 : moveTest 108217 = true := by kernel_check_true
private theorem target108217 : target (flat 108217) = 45454 := of_decide_eq_true (by kernel_check_true)

private theorem move108218 : moveTest 108218 = true := by kernel_check_true
private theorem target108218 : target (flat 108218) = 45446 := of_decide_eq_true (by kernel_check_true)

private theorem move108219 : moveTest 108219 = true := by kernel_check_true
private theorem target108219 : target (flat 108219) = 45499 := of_decide_eq_true (by kernel_check_true)

private theorem move108220 : moveTest 108220 = true := by kernel_check_true
private theorem target108220 : target (flat 108220) = 45451 := of_decide_eq_true (by kernel_check_true)

private theorem move108221 : moveTest 108221 = true := by kernel_check_true
private theorem target108221 : target (flat 108221) = 45455 := of_decide_eq_true (by kernel_check_true)

private theorem move108222 : moveTest 108222 = true := by kernel_check_true
private theorem target108222 : target (flat 108222) = 45501 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 108207 ≤ a) (hi : a < 108223) :
    CheckedAddress a := by
  have choice : a = 108207 ∨ a = 108208 ∨ a = 108209 ∨ a = 108210 ∨ a = 108211 ∨ a = 108212 ∨ a = 108213 ∨ a = 108214 ∨ a = 108215 ∨ a = 108216 ∨ a = 108217 ∨ a = 108218 ∨ a = 108219 ∨ a = 108220 ∨ a = 108221 ∨ a = 108222 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108207]
    exact ⟨move108207, price45470⟩
  · unfold CheckedAddress
    rw [target108208]
    exact ⟨move108208, price45469⟩
  · unfold CheckedAddress
    rw [target108209]
    exact ⟨move108209, price45487⟩
  · unfold CheckedAddress
    rw [target108210]
    exact ⟨move108210, price45499⟩
  · unfold CheckedAddress
    rw [target108211]
    exact ⟨move108211, price45451⟩
  · unfold CheckedAddress
    rw [target108212]
    exact ⟨move108212, price45456⟩
  · unfold CheckedAddress
    rw [target108213]
    exact ⟨move108213, price45500⟩
  · unfold CheckedAddress
    rw [target108214]
    exact ⟨move108214, price45453⟩
  · unfold CheckedAddress
    rw [target108215]
    exact ⟨move108215, price45443⟩
  · unfold CheckedAddress
    rw [target108216]
    exact ⟨move108216, price45470⟩
  · unfold CheckedAddress
    rw [target108217]
    exact ⟨move108217, price45454⟩
  · unfold CheckedAddress
    rw [target108218]
    exact ⟨move108218, price45446⟩
  · unfold CheckedAddress
    rw [target108219]
    exact ⟨move108219, price45499⟩
  · unfold CheckedAddress
    rw [target108220]
    exact ⟨move108220, price45451⟩
  · unfold CheckedAddress
    rw [target108221]
    exact ⟨move108221, price45455⟩
  · unfold CheckedAddress
    rw [target108222]
    exact ⟨move108222, price45501⟩

private theorem move108223 : moveTest 108223 = true := by kernel_check_true
private theorem target108223 : target (flat 108223) = 45447 := of_decide_eq_true (by kernel_check_true)

private theorem move108224 : moveTest 108224 = true := by kernel_check_true
private theorem target108224 : target (flat 108224) = 45446 := of_decide_eq_true (by kernel_check_true)

private theorem move108225 : moveTest 108225 = true := by kernel_check_true
private theorem target108225 : target (flat 108225) = 45482 := of_decide_eq_true (by kernel_check_true)

private theorem move108226 : moveTest 108226 = true := by kernel_check_true
private theorem target108226 : target (flat 108226) = 45464 := of_decide_eq_true (by kernel_check_true)

private theorem move108227 : moveTest 108227 = true := by kernel_check_true
private theorem target108227 : target (flat 108227) = 45477 := of_decide_eq_true (by kernel_check_true)

private theorem move108228 : moveTest 108228 = true := by kernel_check_true
private theorem target108228 : target (flat 108228) = 45489 := of_decide_eq_true (by kernel_check_true)

private theorem move108229 : moveTest 108229 = true := by kernel_check_true
private theorem target108229 : target (flat 108229) = 45487 := of_decide_eq_true (by kernel_check_true)

private theorem move108230 : moveTest 108230 = true := by kernel_check_true
private theorem target108230 : target (flat 108230) = 45472 := of_decide_eq_true (by kernel_check_true)

private theorem move108231 : moveTest 108231 = true := by kernel_check_true
private theorem target108231 : target (flat 108231) = 45476 := of_decide_eq_true (by kernel_check_true)

private theorem move108232 : moveTest 108232 = true := by kernel_check_true
private theorem target108232 : target (flat 108232) = 45486 := of_decide_eq_true (by kernel_check_true)

private theorem move108233 : moveTest 108233 = true := by kernel_check_true
private theorem target108233 : target (flat 108233) = 45481 := of_decide_eq_true (by kernel_check_true)

private theorem move108234 : moveTest 108234 = true := by kernel_check_true
private theorem target108234 : target (flat 108234) = 45476 := of_decide_eq_true (by kernel_check_true)

private theorem move108235 : moveTest 108235 = true := by kernel_check_true
private theorem target108235 : target (flat 108235) = 45465 := of_decide_eq_true (by kernel_check_true)

private theorem move108236 : moveTest 108236 = true := by kernel_check_true
private theorem target108236 : target (flat 108236) = 45461 := of_decide_eq_true (by kernel_check_true)

private theorem move108237 : moveTest 108237 = true := by kernel_check_true
private theorem target108237 : target (flat 108237) = 45471 := of_decide_eq_true (by kernel_check_true)

private theorem move108238 : moveTest 108238 = true := by kernel_check_true
private theorem target108238 : target (flat 108238) = 45444 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 108223 ≤ a) (hi : a < 108239) :
    CheckedAddress a := by
  have choice : a = 108223 ∨ a = 108224 ∨ a = 108225 ∨ a = 108226 ∨ a = 108227 ∨ a = 108228 ∨ a = 108229 ∨ a = 108230 ∨ a = 108231 ∨ a = 108232 ∨ a = 108233 ∨ a = 108234 ∨ a = 108235 ∨ a = 108236 ∨ a = 108237 ∨ a = 108238 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108223]
    exact ⟨move108223, price45447⟩
  · unfold CheckedAddress
    rw [target108224]
    exact ⟨move108224, price45446⟩
  · unfold CheckedAddress
    rw [target108225]
    exact ⟨move108225, price45482⟩
  · unfold CheckedAddress
    rw [target108226]
    exact ⟨move108226, price45464⟩
  · unfold CheckedAddress
    rw [target108227]
    exact ⟨move108227, price45477⟩
  · unfold CheckedAddress
    rw [target108228]
    exact ⟨move108228, price45489⟩
  · unfold CheckedAddress
    rw [target108229]
    exact ⟨move108229, price45487⟩
  · unfold CheckedAddress
    rw [target108230]
    exact ⟨move108230, price45472⟩
  · unfold CheckedAddress
    rw [target108231]
    exact ⟨move108231, price45476⟩
  · unfold CheckedAddress
    rw [target108232]
    exact ⟨move108232, price45486⟩
  · unfold CheckedAddress
    rw [target108233]
    exact ⟨move108233, price45481⟩
  · unfold CheckedAddress
    rw [target108234]
    exact ⟨move108234, price45476⟩
  · unfold CheckedAddress
    rw [target108235]
    exact ⟨move108235, price45465⟩
  · unfold CheckedAddress
    rw [target108236]
    exact ⟨move108236, price45461⟩
  · unfold CheckedAddress
    rw [target108237]
    exact ⟨move108237, price45471⟩
  · unfold CheckedAddress
    rw [target108238]
    exact ⟨move108238, price45444⟩

private theorem move108239 : moveTest 108239 = true := by kernel_check_true
private theorem target108239 : target (flat 108239) = 45443 := of_decide_eq_true (by kernel_check_true)

private theorem move108240 : moveTest 108240 = true := by kernel_check_true
private theorem target108240 : target (flat 108240) = 45462 := of_decide_eq_true (by kernel_check_true)

private theorem move108241 : moveTest 108241 = true := by kernel_check_true
private theorem target108241 : target (flat 108241) = 45461 := of_decide_eq_true (by kernel_check_true)

private theorem move108242 : moveTest 108242 = true := by kernel_check_true
private theorem target108242 : target (flat 108242) = 45466 := of_decide_eq_true (by kernel_check_true)

private theorem move108243 : moveTest 108243 = true := by kernel_check_true
private theorem target108243 : target (flat 108243) = 45473 := of_decide_eq_true (by kernel_check_true)

private theorem move108244 : moveTest 108244 = true := by kernel_check_true
private theorem target108244 : target (flat 108244) = 45469 := of_decide_eq_true (by kernel_check_true)

private theorem move108245 : moveTest 108245 = true := by kernel_check_true
private theorem target108245 : target (flat 108245) = 45468 := of_decide_eq_true (by kernel_check_true)

private theorem move108246 : moveTest 108246 = true := by kernel_check_true
private theorem target108246 : target (flat 108246) = 45464 := of_decide_eq_true (by kernel_check_true)

private theorem move108247 : moveTest 108247 = true := by kernel_check_true
private theorem target108247 : target (flat 108247) = 45474 := of_decide_eq_true (by kernel_check_true)

private theorem move108248 : moveTest 108248 = true := by kernel_check_true
private theorem target108248 : target (flat 108248) = 45455 := of_decide_eq_true (by kernel_check_true)

private theorem move108249 : moveTest 108249 = true := by kernel_check_true
private theorem target108249 : target (flat 108249) = 45468 := of_decide_eq_true (by kernel_check_true)

private theorem move108250 : moveTest 108250 = true := by kernel_check_true
private theorem target108250 : target (flat 108250) = 45472 := of_decide_eq_true (by kernel_check_true)

private theorem move108251 : moveTest 108251 = true := by kernel_check_true
private theorem target108251 : target (flat 108251) = 45456 := of_decide_eq_true (by kernel_check_true)

private theorem move108252 : moveTest 108252 = true := by kernel_check_true
private theorem target108252 : target (flat 108252) = 45474 := of_decide_eq_true (by kernel_check_true)

private theorem move108253 : moveTest 108253 = true := by kernel_check_true
private theorem target108253 : target (flat 108253) = 45486 := of_decide_eq_true (by kernel_check_true)

private theorem move108254 : moveTest 108254 = true := by kernel_check_true
private theorem target108254 : target (flat 108254) = 45471 := of_decide_eq_true (by kernel_check_true)

theorem moves27 (a : ℕ) (lo : 108239 ≤ a) (hi : a < 108255) :
    CheckedAddress a := by
  have choice : a = 108239 ∨ a = 108240 ∨ a = 108241 ∨ a = 108242 ∨ a = 108243 ∨ a = 108244 ∨ a = 108245 ∨ a = 108246 ∨ a = 108247 ∨ a = 108248 ∨ a = 108249 ∨ a = 108250 ∨ a = 108251 ∨ a = 108252 ∨ a = 108253 ∨ a = 108254 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108239]
    exact ⟨move108239, price45443⟩
  · unfold CheckedAddress
    rw [target108240]
    exact ⟨move108240, price45462⟩
  · unfold CheckedAddress
    rw [target108241]
    exact ⟨move108241, price45461⟩
  · unfold CheckedAddress
    rw [target108242]
    exact ⟨move108242, price45466⟩
  · unfold CheckedAddress
    rw [target108243]
    exact ⟨move108243, price45473⟩
  · unfold CheckedAddress
    rw [target108244]
    exact ⟨move108244, price45469⟩
  · unfold CheckedAddress
    rw [target108245]
    exact ⟨move108245, price45468⟩
  · unfold CheckedAddress
    rw [target108246]
    exact ⟨move108246, price45464⟩
  · unfold CheckedAddress
    rw [target108247]
    exact ⟨move108247, price45474⟩
  · unfold CheckedAddress
    rw [target108248]
    exact ⟨move108248, price45455⟩
  · unfold CheckedAddress
    rw [target108249]
    exact ⟨move108249, price45468⟩
  · unfold CheckedAddress
    rw [target108250]
    exact ⟨move108250, price45472⟩
  · unfold CheckedAddress
    rw [target108251]
    exact ⟨move108251, price45456⟩
  · unfold CheckedAddress
    rw [target108252]
    exact ⟨move108252, price45474⟩
  · unfold CheckedAddress
    rw [target108253]
    exact ⟨move108253, price45486⟩
  · unfold CheckedAddress
    rw [target108254]
    exact ⟨move108254, price45471⟩

end Levine.RankThreeLowCharts.Chart1051
