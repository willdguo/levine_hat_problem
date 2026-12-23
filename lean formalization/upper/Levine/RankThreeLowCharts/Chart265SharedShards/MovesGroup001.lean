import Levine.RankThreeLowCharts.Chart265SharedShards.Input
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup003

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move55261 : moveTest 55261 = true := by kernel_check_true
private theorem target55261 : target (flat 55261) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55262 : moveTest 55262 = true := by kernel_check_true
private theorem target55262 : target (flat 55262) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55263 : moveTest 55263 = true := by kernel_check_true
private theorem target55263 : target (flat 55263) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55264 : moveTest 55264 = true := by kernel_check_true
private theorem target55264 : target (flat 55264) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55265 : moveTest 55265 = true := by kernel_check_true
private theorem target55265 : target (flat 55265) = 18312 := of_decide_eq_true (by kernel_check_true)

private theorem move55266 : moveTest 55266 = true := by kernel_check_true
private theorem target55266 : target (flat 55266) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55267 : moveTest 55267 = true := by kernel_check_true
private theorem target55267 : target (flat 55267) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55268 : moveTest 55268 = true := by kernel_check_true
private theorem target55268 : target (flat 55268) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55269 : moveTest 55269 = true := by kernel_check_true
private theorem target55269 : target (flat 55269) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55270 : moveTest 55270 = true := by kernel_check_true
private theorem target55270 : target (flat 55270) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55271 : moveTest 55271 = true := by kernel_check_true
private theorem target55271 : target (flat 55271) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55272 : moveTest 55272 = true := by kernel_check_true
private theorem target55272 : target (flat 55272) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55273 : moveTest 55273 = true := by kernel_check_true
private theorem target55273 : target (flat 55273) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55274 : moveTest 55274 = true := by kernel_check_true
private theorem target55274 : target (flat 55274) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55275 : moveTest 55275 = true := by kernel_check_true
private theorem target55275 : target (flat 55275) = 18311 := of_decide_eq_true (by kernel_check_true)

private theorem move55276 : moveTest 55276 = true := by kernel_check_true
private theorem target55276 : target (flat 55276) = 18308 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 55261 ≤ a) (hi : a < 55277) :
    CheckedAddress a := by
  have choice : a = 55261 ∨ a = 55262 ∨ a = 55263 ∨ a = 55264 ∨ a = 55265 ∨ a = 55266 ∨ a = 55267 ∨ a = 55268 ∨ a = 55269 ∨ a = 55270 ∨ a = 55271 ∨ a = 55272 ∨ a = 55273 ∨ a = 55274 ∨ a = 55275 ∨ a = 55276 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55261]
    exact ⟨move55261, price18291⟩
  · unfold CheckedAddress
    rw [target55262]
    exact ⟨move55262, price18294⟩
  · unfold CheckedAddress
    rw [target55263]
    exact ⟨move55263, price18305⟩
  · unfold CheckedAddress
    rw [target55264]
    exact ⟨move55264, price18305⟩
  · unfold CheckedAddress
    rw [target55265]
    exact ⟨move55265, price18312⟩
  · unfold CheckedAddress
    rw [target55266]
    exact ⟨move55266, price18300⟩
  · unfold CheckedAddress
    rw [target55267]
    exact ⟨move55267, price18286⟩
  · unfold CheckedAddress
    rw [target55268]
    exact ⟨move55268, price18265⟩
  · unfold CheckedAddress
    rw [target55269]
    exact ⟨move55269, price18304⟩
  · unfold CheckedAddress
    rw [target55270]
    exact ⟨move55270, price18271⟩
  · unfold CheckedAddress
    rw [target55271]
    exact ⟨move55271, price18307⟩
  · unfold CheckedAddress
    rw [target55272]
    exact ⟨move55272, price18295⟩
  · unfold CheckedAddress
    rw [target55273]
    exact ⟨move55273, price18293⟩
  · unfold CheckedAddress
    rw [target55274]
    exact ⟨move55274, price18289⟩
  · unfold CheckedAddress
    rw [target55275]
    exact ⟨move55275, price18311⟩
  · unfold CheckedAddress
    rw [target55276]
    exact ⟨move55276, price18308⟩

private theorem move55277 : moveTest 55277 = true := by kernel_check_true
private theorem target55277 : target (flat 55277) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55278 : moveTest 55278 = true := by kernel_check_true
private theorem target55278 : target (flat 55278) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55279 : moveTest 55279 = true := by kernel_check_true
private theorem target55279 : target (flat 55279) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55280 : moveTest 55280 = true := by kernel_check_true
private theorem target55280 : target (flat 55280) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55281 : moveTest 55281 = true := by kernel_check_true
private theorem target55281 : target (flat 55281) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55282 : moveTest 55282 = true := by kernel_check_true
private theorem target55282 : target (flat 55282) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55283 : moveTest 55283 = true := by kernel_check_true
private theorem target55283 : target (flat 55283) = 18288 := of_decide_eq_true (by kernel_check_true)

private theorem move55284 : moveTest 55284 = true := by kernel_check_true
private theorem target55284 : target (flat 55284) = 18314 := of_decide_eq_true (by kernel_check_true)

private theorem move55285 : moveTest 55285 = true := by kernel_check_true
private theorem target55285 : target (flat 55285) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55286 : moveTest 55286 = true := by kernel_check_true
private theorem target55286 : target (flat 55286) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55287 : moveTest 55287 = true := by kernel_check_true
private theorem target55287 : target (flat 55287) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55288 : moveTest 55288 = true := by kernel_check_true
private theorem target55288 : target (flat 55288) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55289 : moveTest 55289 = true := by kernel_check_true
private theorem target55289 : target (flat 55289) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55290 : moveTest 55290 = true := by kernel_check_true
private theorem target55290 : target (flat 55290) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55291 : moveTest 55291 = true := by kernel_check_true
private theorem target55291 : target (flat 55291) = 18296 := of_decide_eq_true (by kernel_check_true)

private theorem move55292 : moveTest 55292 = true := by kernel_check_true
private theorem target55292 : target (flat 55292) = 18291 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 55277 ≤ a) (hi : a < 55293) :
    CheckedAddress a := by
  have choice : a = 55277 ∨ a = 55278 ∨ a = 55279 ∨ a = 55280 ∨ a = 55281 ∨ a = 55282 ∨ a = 55283 ∨ a = 55284 ∨ a = 55285 ∨ a = 55286 ∨ a = 55287 ∨ a = 55288 ∨ a = 55289 ∨ a = 55290 ∨ a = 55291 ∨ a = 55292 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55277]
    exact ⟨move55277, price18299⟩
  · unfold CheckedAddress
    rw [target55278]
    exact ⟨move55278, price18287⟩
  · unfold CheckedAddress
    rw [target55279]
    exact ⟨move55279, price18281⟩
  · unfold CheckedAddress
    rw [target55280]
    exact ⟨move55280, price18279⟩
  · unfold CheckedAddress
    rw [target55281]
    exact ⟨move55281, price18313⟩
  · unfold CheckedAddress
    rw [target55282]
    exact ⟨move55282, price18280⟩
  · unfold CheckedAddress
    rw [target55283]
    exact ⟨move55283, price18288⟩
  · unfold CheckedAddress
    rw [target55284]
    exact ⟨move55284, price18314⟩
  · unfold CheckedAddress
    rw [target55285]
    exact ⟨move55285, price18280⟩
  · unfold CheckedAddress
    rw [target55286]
    exact ⟨move55286, price18303⟩
  · unfold CheckedAddress
    rw [target55287]
    exact ⟨move55287, price18299⟩
  · unfold CheckedAddress
    rw [target55288]
    exact ⟨move55288, price18298⟩
  · unfold CheckedAddress
    rw [target55289]
    exact ⟨move55289, price18279⟩
  · unfold CheckedAddress
    rw [target55290]
    exact ⟨move55290, price18303⟩
  · unfold CheckedAddress
    rw [target55291]
    exact ⟨move55291, price18296⟩
  · unfold CheckedAddress
    rw [target55292]
    exact ⟨move55292, price18291⟩

private theorem move55293 : moveTest 55293 = true := by kernel_check_true
private theorem target55293 : target (flat 55293) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55294 : moveTest 55294 = true := by kernel_check_true
private theorem target55294 : target (flat 55294) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55295 : moveTest 55295 = true := by kernel_check_true
private theorem target55295 : target (flat 55295) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55296 : moveTest 55296 = true := by kernel_check_true
private theorem target55296 : target (flat 55296) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55297 : moveTest 55297 = true := by kernel_check_true
private theorem target55297 : target (flat 55297) = 18306 := of_decide_eq_true (by kernel_check_true)

private theorem move55298 : moveTest 55298 = true := by kernel_check_true
private theorem target55298 : target (flat 55298) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55299 : moveTest 55299 = true := by kernel_check_true
private theorem target55299 : target (flat 55299) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55300 : moveTest 55300 = true := by kernel_check_true
private theorem target55300 : target (flat 55300) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55301 : moveTest 55301 = true := by kernel_check_true
private theorem target55301 : target (flat 55301) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55302 : moveTest 55302 = true := by kernel_check_true
private theorem target55302 : target (flat 55302) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55303 : moveTest 55303 = true := by kernel_check_true
private theorem target55303 : target (flat 55303) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55304 : moveTest 55304 = true := by kernel_check_true
private theorem target55304 : target (flat 55304) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55305 : moveTest 55305 = true := by kernel_check_true
private theorem target55305 : target (flat 55305) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55306 : moveTest 55306 = true := by kernel_check_true
private theorem target55306 : target (flat 55306) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55307 : moveTest 55307 = true := by kernel_check_true
private theorem target55307 : target (flat 55307) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55308 : moveTest 55308 = true := by kernel_check_true
private theorem target55308 : target (flat 55308) = 18286 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 55293 ≤ a) (hi : a < 55309) :
    CheckedAddress a := by
  have choice : a = 55293 ∨ a = 55294 ∨ a = 55295 ∨ a = 55296 ∨ a = 55297 ∨ a = 55298 ∨ a = 55299 ∨ a = 55300 ∨ a = 55301 ∨ a = 55302 ∨ a = 55303 ∨ a = 55304 ∨ a = 55305 ∨ a = 55306 ∨ a = 55307 ∨ a = 55308 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55293]
    exact ⟨move55293, price18313⟩
  · unfold CheckedAddress
    rw [target55294]
    exact ⟨move55294, price18308⟩
  · unfold CheckedAddress
    rw [target55295]
    exact ⟨move55295, price18287⟩
  · unfold CheckedAddress
    rw [target55296]
    exact ⟨move55296, price18294⟩
  · unfold CheckedAddress
    rw [target55297]
    exact ⟨move55297, price18306⟩
  · unfold CheckedAddress
    rw [target55298]
    exact ⟨move55298, price18298⟩
  · unfold CheckedAddress
    rw [target55299]
    exact ⟨move55299, price18281⟩
  · unfold CheckedAddress
    rw [target55300]
    exact ⟨move55300, price18291⟩
  · unfold CheckedAddress
    rw [target55301]
    exact ⟨move55301, price18294⟩
  · unfold CheckedAddress
    rw [target55302]
    exact ⟨move55302, price18307⟩
  · unfold CheckedAddress
    rw [target55303]
    exact ⟨move55303, price18265⟩
  · unfold CheckedAddress
    rw [target55304]
    exact ⟨move55304, price18271⟩
  · unfold CheckedAddress
    rw [target55305]
    exact ⟨move55305, price18304⟩
  · unfold CheckedAddress
    rw [target55306]
    exact ⟨move55306, price18293⟩
  · unfold CheckedAddress
    rw [target55307]
    exact ⟨move55307, price18300⟩
  · unfold CheckedAddress
    rw [target55308]
    exact ⟨move55308, price18286⟩

private theorem move55309 : moveTest 55309 = true := by kernel_check_true
private theorem target55309 : target (flat 55309) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55310 : moveTest 55310 = true := by kernel_check_true
private theorem target55310 : target (flat 55310) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55311 : moveTest 55311 = true := by kernel_check_true
private theorem target55311 : target (flat 55311) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55312 : moveTest 55312 = true := by kernel_check_true
private theorem target55312 : target (flat 55312) = 18312 := of_decide_eq_true (by kernel_check_true)

private theorem move55313 : moveTest 55313 = true := by kernel_check_true
private theorem target55313 : target (flat 55313) = 18305 := of_decide_eq_true (by kernel_check_true)

private theorem move55314 : moveTest 55314 = true := by kernel_check_true
private theorem target55314 : target (flat 55314) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55315 : moveTest 55315 = true := by kernel_check_true
private theorem target55315 : target (flat 55315) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55316 : moveTest 55316 = true := by kernel_check_true
private theorem target55316 : target (flat 55316) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55317 : moveTest 55317 = true := by kernel_check_true
private theorem target55317 : target (flat 55317) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55318 : moveTest 55318 = true := by kernel_check_true
private theorem target55318 : target (flat 55318) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55319 : moveTest 55319 = true := by kernel_check_true
private theorem target55319 : target (flat 55319) = 18265 := of_decide_eq_true (by kernel_check_true)

private theorem move55320 : moveTest 55320 = true := by kernel_check_true
private theorem target55320 : target (flat 55320) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55321 : moveTest 55321 = true := by kernel_check_true
private theorem target55321 : target (flat 55321) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55322 : moveTest 55322 = true := by kernel_check_true
private theorem target55322 : target (flat 55322) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55323 : moveTest 55323 = true := by kernel_check_true
private theorem target55323 : target (flat 55323) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55324 : moveTest 55324 = true := by kernel_check_true
private theorem target55324 : target (flat 55324) = 18302 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 55309 ≤ a) (hi : a < 55325) :
    CheckedAddress a := by
  have choice : a = 55309 ∨ a = 55310 ∨ a = 55311 ∨ a = 55312 ∨ a = 55313 ∨ a = 55314 ∨ a = 55315 ∨ a = 55316 ∨ a = 55317 ∨ a = 55318 ∨ a = 55319 ∨ a = 55320 ∨ a = 55321 ∨ a = 55322 ∨ a = 55323 ∨ a = 55324 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55309]
    exact ⟨move55309, price18289⟩
  · unfold CheckedAddress
    rw [target55310]
    exact ⟨move55310, price18295⟩
  · unfold CheckedAddress
    rw [target55311]
    exact ⟨move55311, price18305⟩
  · unfold CheckedAddress
    rw [target55312]
    exact ⟨move55312, price18312⟩
  · unfold CheckedAddress
    rw [target55313]
    exact ⟨move55313, price18305⟩
  · unfold CheckedAddress
    rw [target55314]
    exact ⟨move55314, price18300⟩
  · unfold CheckedAddress
    rw [target55315]
    exact ⟨move55315, price18286⟩
  · unfold CheckedAddress
    rw [target55316]
    exact ⟨move55316, price18271⟩
  · unfold CheckedAddress
    rw [target55317]
    exact ⟨move55317, price18307⟩
  · unfold CheckedAddress
    rw [target55318]
    exact ⟨move55318, price18295⟩
  · unfold CheckedAddress
    rw [target55319]
    exact ⟨move55319, price18265⟩
  · unfold CheckedAddress
    rw [target55320]
    exact ⟨move55320, price18304⟩
  · unfold CheckedAddress
    rw [target55321]
    exact ⟨move55321, price18293⟩
  · unfold CheckedAddress
    rw [target55322]
    exact ⟨move55322, price18289⟩
  · unfold CheckedAddress
    rw [target55323]
    exact ⟨move55323, price18310⟩
  · unfold CheckedAddress
    rw [target55324]
    exact ⟨move55324, price18302⟩

end Levine.RankThreeLowCharts.Chart265
