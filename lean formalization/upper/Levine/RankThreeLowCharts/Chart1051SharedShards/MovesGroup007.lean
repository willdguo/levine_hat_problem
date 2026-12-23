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

private theorem move108255 : moveTest 108255 = true := by kernel_check_true
private theorem target108255 : target (flat 108255) = 45447 := of_decide_eq_true (by kernel_check_true)

private theorem move108256 : moveTest 108256 = true := by kernel_check_true
private theorem target108256 : target (flat 108256) = 45444 := of_decide_eq_true (by kernel_check_true)

private theorem move108257 : moveTest 108257 = true := by kernel_check_true
private theorem target108257 : target (flat 108257) = 45452 := of_decide_eq_true (by kernel_check_true)

private theorem move108258 : moveTest 108258 = true := by kernel_check_true
private theorem target108258 : target (flat 108258) = 45452 := of_decide_eq_true (by kernel_check_true)

private theorem move108259 : moveTest 108259 = true := by kernel_check_true
private theorem target108259 : target (flat 108259) = 45448 := of_decide_eq_true (by kernel_check_true)

private theorem move108260 : moveTest 108260 = true := by kernel_check_true
private theorem target108260 : target (flat 108260) = 45445 := of_decide_eq_true (by kernel_check_true)

private theorem move108261 : moveTest 108261 = true := by kernel_check_true
private theorem target108261 : target (flat 108261) = 45445 := of_decide_eq_true (by kernel_check_true)

private theorem move108262 : moveTest 108262 = true := by kernel_check_true
private theorem target108262 : target (flat 108262) = 45467 := of_decide_eq_true (by kernel_check_true)

private theorem move108263 : moveTest 108263 = true := by kernel_check_true
private theorem target108263 : target (flat 108263) = 45463 := of_decide_eq_true (by kernel_check_true)

private theorem move108264 : moveTest 108264 = true := by kernel_check_true
private theorem target108264 : target (flat 108264) = 45463 := of_decide_eq_true (by kernel_check_true)

private theorem move108265 : moveTest 108265 = true := by kernel_check_true
private theorem target108265 : target (flat 108265) = 45448 := of_decide_eq_true (by kernel_check_true)

private theorem move108266 : moveTest 108266 = true := by kernel_check_true
private theorem target108266 : target (flat 108266) = 45478 := of_decide_eq_true (by kernel_check_true)

private theorem move108267 : moveTest 108267 = true := by kernel_check_true
private theorem target108267 : target (flat 108267) = 45478 := of_decide_eq_true (by kernel_check_true)

private theorem move108268 : moveTest 108268 = true := by kernel_check_true
private theorem target108268 : target (flat 108268) = 45467 := of_decide_eq_true (by kernel_check_true)

private theorem move108269 : moveTest 108269 = true := by kernel_check_true
private theorem target108269 : target (flat 108269) = 45454 := of_decide_eq_true (by kernel_check_true)

private theorem move108270 : moveTest 108270 = true := by kernel_check_true
private theorem target108270 : target (flat 108270) = 45481 := of_decide_eq_true (by kernel_check_true)

theorem moves28 (a : ℕ) (lo : 108255 ≤ a) (hi : a < 108271) :
    CheckedAddress a := by
  have choice : a = 108255 ∨ a = 108256 ∨ a = 108257 ∨ a = 108258 ∨ a = 108259 ∨ a = 108260 ∨ a = 108261 ∨ a = 108262 ∨ a = 108263 ∨ a = 108264 ∨ a = 108265 ∨ a = 108266 ∨ a = 108267 ∨ a = 108268 ∨ a = 108269 ∨ a = 108270 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108255]
    exact ⟨move108255, price45447⟩
  · unfold CheckedAddress
    rw [target108256]
    exact ⟨move108256, price45444⟩
  · unfold CheckedAddress
    rw [target108257]
    exact ⟨move108257, price45452⟩
  · unfold CheckedAddress
    rw [target108258]
    exact ⟨move108258, price45452⟩
  · unfold CheckedAddress
    rw [target108259]
    exact ⟨move108259, price45448⟩
  · unfold CheckedAddress
    rw [target108260]
    exact ⟨move108260, price45445⟩
  · unfold CheckedAddress
    rw [target108261]
    exact ⟨move108261, price45445⟩
  · unfold CheckedAddress
    rw [target108262]
    exact ⟨move108262, price45467⟩
  · unfold CheckedAddress
    rw [target108263]
    exact ⟨move108263, price45463⟩
  · unfold CheckedAddress
    rw [target108264]
    exact ⟨move108264, price45463⟩
  · unfold CheckedAddress
    rw [target108265]
    exact ⟨move108265, price45448⟩
  · unfold CheckedAddress
    rw [target108266]
    exact ⟨move108266, price45478⟩
  · unfold CheckedAddress
    rw [target108267]
    exact ⟨move108267, price45478⟩
  · unfold CheckedAddress
    rw [target108268]
    exact ⟨move108268, price45467⟩
  · unfold CheckedAddress
    rw [target108269]
    exact ⟨move108269, price45454⟩
  · unfold CheckedAddress
    rw [target108270]
    exact ⟨move108270, price45481⟩

private theorem move108271 : moveTest 108271 = true := by kernel_check_true
private theorem target108271 : target (flat 108271) = 45477 := of_decide_eq_true (by kernel_check_true)

private theorem move108272 : moveTest 108272 = true := by kernel_check_true
private theorem target108272 : target (flat 108272) = 45466 := of_decide_eq_true (by kernel_check_true)

private theorem move108273 : moveTest 108273 = true := by kernel_check_true
private theorem target108273 : target (flat 108273) = 45453 := of_decide_eq_true (by kernel_check_true)

private theorem move108274 : moveTest 108274 = true := by kernel_check_true
private theorem target108274 : target (flat 108274) = 45482 := of_decide_eq_true (by kernel_check_true)

private theorem move108275 : moveTest 108275 = true := by kernel_check_true
private theorem target108275 : target (flat 108275) = 45462 := of_decide_eq_true (by kernel_check_true)

private theorem move108276 : moveTest 108276 = true := by kernel_check_true
private theorem target108276 : target (flat 108276) = 45465 := of_decide_eq_true (by kernel_check_true)

private theorem move108277 : moveTest 108277 = true := by kernel_check_true
private theorem target108277 : target (flat 108277) = 45501 := of_decide_eq_true (by kernel_check_true)

private theorem move108278 : moveTest 108278 = true := by kernel_check_true
private theorem target108278 : target (flat 108278) = 45500 := of_decide_eq_true (by kernel_check_true)

private theorem move108279 : moveTest 108279 = true := by kernel_check_true
private theorem target108279 : target (flat 108279) = 45489 := of_decide_eq_true (by kernel_check_true)

private theorem move108280 : moveTest 108280 = true := by kernel_check_true
private theorem target108280 : target (flat 108280) = 45473 := of_decide_eq_true (by kernel_check_true)

private theorem move108281 : moveTest 108281 = true := by kernel_check_true
private theorem target108281 : target (flat 108281) = 45470 := of_decide_eq_true (by kernel_check_true)

private theorem move108282 : moveTest 108282 = true := by kernel_check_true
private theorem target108282 : target (flat 108282) = 45499 := of_decide_eq_true (by kernel_check_true)

private theorem move108283 : moveTest 108283 = true := by kernel_check_true
private theorem target108283 : target (flat 108283) = 45499 := of_decide_eq_true (by kernel_check_true)

private theorem move108284 : moveTest 108284 = true := by kernel_check_true
private theorem target108284 : target (flat 108284) = 45451 := of_decide_eq_true (by kernel_check_true)

private theorem move108285 : moveTest 108285 = true := by kernel_check_true
private theorem target108285 : target (flat 108285) = 45451 := of_decide_eq_true (by kernel_check_true)

private theorem move108286 : moveTest 108286 = true := by kernel_check_true
private theorem target108286 : target (flat 108286) = 45455 := of_decide_eq_true (by kernel_check_true)

theorem moves29 (a : ℕ) (lo : 108271 ≤ a) (hi : a < 108287) :
    CheckedAddress a := by
  have choice : a = 108271 ∨ a = 108272 ∨ a = 108273 ∨ a = 108274 ∨ a = 108275 ∨ a = 108276 ∨ a = 108277 ∨ a = 108278 ∨ a = 108279 ∨ a = 108280 ∨ a = 108281 ∨ a = 108282 ∨ a = 108283 ∨ a = 108284 ∨ a = 108285 ∨ a = 108286 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108271]
    exact ⟨move108271, price45477⟩
  · unfold CheckedAddress
    rw [target108272]
    exact ⟨move108272, price45466⟩
  · unfold CheckedAddress
    rw [target108273]
    exact ⟨move108273, price45453⟩
  · unfold CheckedAddress
    rw [target108274]
    exact ⟨move108274, price45482⟩
  · unfold CheckedAddress
    rw [target108275]
    exact ⟨move108275, price45462⟩
  · unfold CheckedAddress
    rw [target108276]
    exact ⟨move108276, price45465⟩
  · unfold CheckedAddress
    rw [target108277]
    exact ⟨move108277, price45501⟩
  · unfold CheckedAddress
    rw [target108278]
    exact ⟨move108278, price45500⟩
  · unfold CheckedAddress
    rw [target108279]
    exact ⟨move108279, price45489⟩
  · unfold CheckedAddress
    rw [target108280]
    exact ⟨move108280, price45473⟩
  · unfold CheckedAddress
    rw [target108281]
    exact ⟨move108281, price45470⟩
  · unfold CheckedAddress
    rw [target108282]
    exact ⟨move108282, price45499⟩
  · unfold CheckedAddress
    rw [target108283]
    exact ⟨move108283, price45499⟩
  · unfold CheckedAddress
    rw [target108284]
    exact ⟨move108284, price45451⟩
  · unfold CheckedAddress
    rw [target108285]
    exact ⟨move108285, price45451⟩
  · unfold CheckedAddress
    rw [target108286]
    exact ⟨move108286, price45455⟩

private theorem move108287 : moveTest 108287 = true := by kernel_check_true
private theorem target108287 : target (flat 108287) = 45456 := of_decide_eq_true (by kernel_check_true)

private theorem move108288 : moveTest 108288 = true := by kernel_check_true
private theorem target108288 : target (flat 108288) = 45500 := of_decide_eq_true (by kernel_check_true)

private theorem move108289 : moveTest 108289 = true := by kernel_check_true
private theorem target108289 : target (flat 108289) = 45501 := of_decide_eq_true (by kernel_check_true)

private theorem move108290 : moveTest 108290 = true := by kernel_check_true
private theorem target108290 : target (flat 108290) = 45487 := of_decide_eq_true (by kernel_check_true)

private theorem move108291 : moveTest 108291 = true := by kernel_check_true
private theorem target108291 : target (flat 108291) = 45469 := of_decide_eq_true (by kernel_check_true)

private theorem move108292 : moveTest 108292 = true := by kernel_check_true
private theorem target108292 : target (flat 108292) = 45453 := of_decide_eq_true (by kernel_check_true)

private theorem move108293 : moveTest 108293 = true := by kernel_check_true
private theorem target108293 : target (flat 108293) = 45454 := of_decide_eq_true (by kernel_check_true)

private theorem move108294 : moveTest 108294 = true := by kernel_check_true
private theorem target108294 : target (flat 108294) = 45446 := of_decide_eq_true (by kernel_check_true)

private theorem move108295 : moveTest 108295 = true := by kernel_check_true
private theorem target108295 : target (flat 108295) = 45443 := of_decide_eq_true (by kernel_check_true)

private theorem move108296 : moveTest 108296 = true := by kernel_check_true
private theorem target108296 : target (flat 108296) = 45470 := of_decide_eq_true (by kernel_check_true)

private theorem move108297 : moveTest 108297 = true := by kernel_check_true
private theorem target108297 : target (flat 108297) = 45444 := of_decide_eq_true (by kernel_check_true)

private theorem move108298 : moveTest 108298 = true := by kernel_check_true
private theorem target108298 : target (flat 108298) = 45443 := of_decide_eq_true (by kernel_check_true)

private theorem move108299 : moveTest 108299 = true := by kernel_check_true
private theorem target108299 : target (flat 108299) = 45465 := of_decide_eq_true (by kernel_check_true)

private theorem move108300 : moveTest 108300 = true := by kernel_check_true
private theorem target108300 : target (flat 108300) = 45466 := of_decide_eq_true (by kernel_check_true)

private theorem move108301 : moveTest 108301 = true := by kernel_check_true
private theorem target108301 : target (flat 108301) = 45464 := of_decide_eq_true (by kernel_check_true)

private theorem move108302 : moveTest 108302 = true := by kernel_check_true
private theorem target108302 : target (flat 108302) = 45461 := of_decide_eq_true (by kernel_check_true)

theorem moves30 (a : ℕ) (lo : 108287 ≤ a) (hi : a < 108303) :
    CheckedAddress a := by
  have choice : a = 108287 ∨ a = 108288 ∨ a = 108289 ∨ a = 108290 ∨ a = 108291 ∨ a = 108292 ∨ a = 108293 ∨ a = 108294 ∨ a = 108295 ∨ a = 108296 ∨ a = 108297 ∨ a = 108298 ∨ a = 108299 ∨ a = 108300 ∨ a = 108301 ∨ a = 108302 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108287]
    exact ⟨move108287, price45456⟩
  · unfold CheckedAddress
    rw [target108288]
    exact ⟨move108288, price45500⟩
  · unfold CheckedAddress
    rw [target108289]
    exact ⟨move108289, price45501⟩
  · unfold CheckedAddress
    rw [target108290]
    exact ⟨move108290, price45487⟩
  · unfold CheckedAddress
    rw [target108291]
    exact ⟨move108291, price45469⟩
  · unfold CheckedAddress
    rw [target108292]
    exact ⟨move108292, price45453⟩
  · unfold CheckedAddress
    rw [target108293]
    exact ⟨move108293, price45454⟩
  · unfold CheckedAddress
    rw [target108294]
    exact ⟨move108294, price45446⟩
  · unfold CheckedAddress
    rw [target108295]
    exact ⟨move108295, price45443⟩
  · unfold CheckedAddress
    rw [target108296]
    exact ⟨move108296, price45470⟩
  · unfold CheckedAddress
    rw [target108297]
    exact ⟨move108297, price45444⟩
  · unfold CheckedAddress
    rw [target108298]
    exact ⟨move108298, price45443⟩
  · unfold CheckedAddress
    rw [target108299]
    exact ⟨move108299, price45465⟩
  · unfold CheckedAddress
    rw [target108300]
    exact ⟨move108300, price45466⟩
  · unfold CheckedAddress
    rw [target108301]
    exact ⟨move108301, price45464⟩
  · unfold CheckedAddress
    rw [target108302]
    exact ⟨move108302, price45461⟩

private theorem move108303 : moveTest 108303 = true := by kernel_check_true
private theorem target108303 : target (flat 108303) = 45462 := of_decide_eq_true (by kernel_check_true)

private theorem move108304 : moveTest 108304 = true := by kernel_check_true
private theorem target108304 : target (flat 108304) = 45473 := of_decide_eq_true (by kernel_check_true)

private theorem move108305 : moveTest 108305 = true := by kernel_check_true
private theorem target108305 : target (flat 108305) = 45469 := of_decide_eq_true (by kernel_check_true)

private theorem move108306 : moveTest 108306 = true := by kernel_check_true
private theorem target108306 : target (flat 108306) = 45474 := of_decide_eq_true (by kernel_check_true)

private theorem move108307 : moveTest 108307 = true := by kernel_check_true
private theorem target108307 : target (flat 108307) = 45461 := of_decide_eq_true (by kernel_check_true)

private theorem move108308 : moveTest 108308 = true := by kernel_check_true
private theorem target108308 : target (flat 108308) = 45468 := of_decide_eq_true (by kernel_check_true)

private theorem move108309 : moveTest 108309 = true := by kernel_check_true
private theorem target108309 : target (flat 108309) = 45471 := of_decide_eq_true (by kernel_check_true)

private theorem move108310 : moveTest 108310 = true := by kernel_check_true
private theorem target108310 : target (flat 108310) = 45447 := of_decide_eq_true (by kernel_check_true)

private theorem move108311 : moveTest 108311 = true := by kernel_check_true
private theorem target108311 : target (flat 108311) = 45446 := of_decide_eq_true (by kernel_check_true)

private theorem move108312 : moveTest 108312 = true := by kernel_check_true
private theorem target108312 : target (flat 108312) = 45477 := of_decide_eq_true (by kernel_check_true)

private theorem move108313 : moveTest 108313 = true := by kernel_check_true
private theorem target108313 : target (flat 108313) = 45476 := of_decide_eq_true (by kernel_check_true)

private theorem move108314 : moveTest 108314 = true := by kernel_check_true
private theorem target108314 : target (flat 108314) = 45482 := of_decide_eq_true (by kernel_check_true)

private theorem move108315 : moveTest 108315 = true := by kernel_check_true
private theorem target108315 : target (flat 108315) = 45489 := of_decide_eq_true (by kernel_check_true)

private theorem move108316 : moveTest 108316 = true := by kernel_check_true
private theorem target108316 : target (flat 108316) = 45487 := of_decide_eq_true (by kernel_check_true)

private theorem move108317 : moveTest 108317 = true := by kernel_check_true
private theorem target108317 : target (flat 108317) = 45481 := of_decide_eq_true (by kernel_check_true)

private theorem move108318 : moveTest 108318 = true := by kernel_check_true
private theorem target108318 : target (flat 108318) = 45476 := of_decide_eq_true (by kernel_check_true)

theorem moves31 (a : ℕ) (lo : 108303 ≤ a) (hi : a < 108319) :
    CheckedAddress a := by
  have choice : a = 108303 ∨ a = 108304 ∨ a = 108305 ∨ a = 108306 ∨ a = 108307 ∨ a = 108308 ∨ a = 108309 ∨ a = 108310 ∨ a = 108311 ∨ a = 108312 ∨ a = 108313 ∨ a = 108314 ∨ a = 108315 ∨ a = 108316 ∨ a = 108317 ∨ a = 108318 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108303]
    exact ⟨move108303, price45462⟩
  · unfold CheckedAddress
    rw [target108304]
    exact ⟨move108304, price45473⟩
  · unfold CheckedAddress
    rw [target108305]
    exact ⟨move108305, price45469⟩
  · unfold CheckedAddress
    rw [target108306]
    exact ⟨move108306, price45474⟩
  · unfold CheckedAddress
    rw [target108307]
    exact ⟨move108307, price45461⟩
  · unfold CheckedAddress
    rw [target108308]
    exact ⟨move108308, price45468⟩
  · unfold CheckedAddress
    rw [target108309]
    exact ⟨move108309, price45471⟩
  · unfold CheckedAddress
    rw [target108310]
    exact ⟨move108310, price45447⟩
  · unfold CheckedAddress
    rw [target108311]
    exact ⟨move108311, price45446⟩
  · unfold CheckedAddress
    rw [target108312]
    exact ⟨move108312, price45477⟩
  · unfold CheckedAddress
    rw [target108313]
    exact ⟨move108313, price45476⟩
  · unfold CheckedAddress
    rw [target108314]
    exact ⟨move108314, price45482⟩
  · unfold CheckedAddress
    rw [target108315]
    exact ⟨move108315, price45489⟩
  · unfold CheckedAddress
    rw [target108316]
    exact ⟨move108316, price45487⟩
  · unfold CheckedAddress
    rw [target108317]
    exact ⟨move108317, price45481⟩
  · unfold CheckedAddress
    rw [target108318]
    exact ⟨move108318, price45476⟩

end Levine.RankThreeLowCharts.Chart1051
