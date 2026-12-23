import Levine.RankThreeLowCharts.Chart265SharedShards.Input
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup001

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move55197 : moveTest 55197 = true := by kernel_check_true
private theorem target55197 : target (flat 55197) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55198 : moveTest 55198 = true := by kernel_check_true
private theorem target55198 : target (flat 55198) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55199 : moveTest 55199 = true := by kernel_check_true
private theorem target55199 : target (flat 55199) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55200 : moveTest 55200 = true := by kernel_check_true
private theorem target55200 : target (flat 55200) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55201 : moveTest 55201 = true := by kernel_check_true
private theorem target55201 : target (flat 55201) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55202 : moveTest 55202 = true := by kernel_check_true
private theorem target55202 : target (flat 55202) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55203 : moveTest 55203 = true := by kernel_check_true
private theorem target55203 : target (flat 55203) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55204 : moveTest 55204 = true := by kernel_check_true
private theorem target55204 : target (flat 55204) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55205 : moveTest 55205 = true := by kernel_check_true
private theorem target55205 : target (flat 55205) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55206 : moveTest 55206 = true := by kernel_check_true
private theorem target55206 : target (flat 55206) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55207 : moveTest 55207 = true := by kernel_check_true
private theorem target55207 : target (flat 55207) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55208 : moveTest 55208 = true := by kernel_check_true
private theorem target55208 : target (flat 55208) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55209 : moveTest 55209 = true := by kernel_check_true
private theorem target55209 : target (flat 55209) = 18302 := of_decide_eq_true (by kernel_check_true)

private theorem move55210 : moveTest 55210 = true := by kernel_check_true
private theorem target55210 : target (flat 55210) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55211 : moveTest 55211 = true := by kernel_check_true
private theorem target55211 : target (flat 55211) = 18310 := of_decide_eq_true (by kernel_check_true)

private theorem move55212 : moveTest 55212 = true := by kernel_check_true
private theorem target55212 : target (flat 55212) = 18302 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 55197 ≤ a) (hi : a < 55213) :
    CheckedAddress a := by
  have choice : a = 55197 ∨ a = 55198 ∨ a = 55199 ∨ a = 55200 ∨ a = 55201 ∨ a = 55202 ∨ a = 55203 ∨ a = 55204 ∨ a = 55205 ∨ a = 55206 ∨ a = 55207 ∨ a = 55208 ∨ a = 55209 ∨ a = 55210 ∨ a = 55211 ∨ a = 55212 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55197]
    exact ⟨move55197, price18302⟩
  · unfold CheckedAddress
    rw [target55198]
    exact ⟨move55198, price18310⟩
  · unfold CheckedAddress
    rw [target55199]
    exact ⟨move55199, price18310⟩
  · unfold CheckedAddress
    rw [target55200]
    exact ⟨move55200, price18302⟩
  · unfold CheckedAddress
    rw [target55201]
    exact ⟨move55201, price18310⟩
  · unfold CheckedAddress
    rw [target55202]
    exact ⟨move55202, price18302⟩
  · unfold CheckedAddress
    rw [target55203]
    exact ⟨move55203, price18302⟩
  · unfold CheckedAddress
    rw [target55204]
    exact ⟨move55204, price18310⟩
  · unfold CheckedAddress
    rw [target55205]
    exact ⟨move55205, price18310⟩
  · unfold CheckedAddress
    rw [target55206]
    exact ⟨move55206, price18302⟩
  · unfold CheckedAddress
    rw [target55207]
    exact ⟨move55207, price18302⟩
  · unfold CheckedAddress
    rw [target55208]
    exact ⟨move55208, price18310⟩
  · unfold CheckedAddress
    rw [target55209]
    exact ⟨move55209, price18302⟩
  · unfold CheckedAddress
    rw [target55210]
    exact ⟨move55210, price18310⟩
  · unfold CheckedAddress
    rw [target55211]
    exact ⟨move55211, price18310⟩
  · unfold CheckedAddress
    rw [target55212]
    exact ⟨move55212, price18302⟩

private theorem move55213 : moveTest 55213 = true := by kernel_check_true
private theorem target55213 : target (flat 55213) = 18264 := of_decide_eq_true (by kernel_check_true)

private theorem move55214 : moveTest 55214 = true := by kernel_check_true
private theorem target55214 : target (flat 55214) = 18301 := of_decide_eq_true (by kernel_check_true)

private theorem move55215 : moveTest 55215 = true := by kernel_check_true
private theorem target55215 : target (flat 55215) = 18270 := of_decide_eq_true (by kernel_check_true)

private theorem move55216 : moveTest 55216 = true := by kernel_check_true
private theorem target55216 : target (flat 55216) = 18309 := of_decide_eq_true (by kernel_check_true)

private theorem move55217 : moveTest 55217 = true := by kernel_check_true
private theorem target55217 : target (flat 55217) = 18297 := of_decide_eq_true (by kernel_check_true)

private theorem move55218 : moveTest 55218 = true := by kernel_check_true
private theorem target55218 : target (flat 55218) = 18292 := of_decide_eq_true (by kernel_check_true)

private theorem move55219 : moveTest 55219 = true := by kernel_check_true
private theorem target55219 : target (flat 55219) = 18290 := of_decide_eq_true (by kernel_check_true)

private theorem move55220 : moveTest 55220 = true := by kernel_check_true
private theorem target55220 : target (flat 55220) = 18270 := of_decide_eq_true (by kernel_check_true)

private theorem move55221 : moveTest 55221 = true := by kernel_check_true
private theorem target55221 : target (flat 55221) = 18309 := of_decide_eq_true (by kernel_check_true)

private theorem move55222 : moveTest 55222 = true := by kernel_check_true
private theorem target55222 : target (flat 55222) = 18297 := of_decide_eq_true (by kernel_check_true)

private theorem move55223 : moveTest 55223 = true := by kernel_check_true
private theorem target55223 : target (flat 55223) = 18264 := of_decide_eq_true (by kernel_check_true)

private theorem move55224 : moveTest 55224 = true := by kernel_check_true
private theorem target55224 : target (flat 55224) = 18301 := of_decide_eq_true (by kernel_check_true)

private theorem move55225 : moveTest 55225 = true := by kernel_check_true
private theorem target55225 : target (flat 55225) = 18292 := of_decide_eq_true (by kernel_check_true)

private theorem move55226 : moveTest 55226 = true := by kernel_check_true
private theorem target55226 : target (flat 55226) = 18290 := of_decide_eq_true (by kernel_check_true)

private theorem move55227 : moveTest 55227 = true := by kernel_check_true
private theorem target55227 : target (flat 55227) = 18300 := of_decide_eq_true (by kernel_check_true)

private theorem move55228 : moveTest 55228 = true := by kernel_check_true
private theorem target55228 : target (flat 55228) = 18265 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 55213 ≤ a) (hi : a < 55229) :
    CheckedAddress a := by
  have choice : a = 55213 ∨ a = 55214 ∨ a = 55215 ∨ a = 55216 ∨ a = 55217 ∨ a = 55218 ∨ a = 55219 ∨ a = 55220 ∨ a = 55221 ∨ a = 55222 ∨ a = 55223 ∨ a = 55224 ∨ a = 55225 ∨ a = 55226 ∨ a = 55227 ∨ a = 55228 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55213]
    exact ⟨move55213, price18264⟩
  · unfold CheckedAddress
    rw [target55214]
    exact ⟨move55214, price18301⟩
  · unfold CheckedAddress
    rw [target55215]
    exact ⟨move55215, price18270⟩
  · unfold CheckedAddress
    rw [target55216]
    exact ⟨move55216, price18309⟩
  · unfold CheckedAddress
    rw [target55217]
    exact ⟨move55217, price18297⟩
  · unfold CheckedAddress
    rw [target55218]
    exact ⟨move55218, price18292⟩
  · unfold CheckedAddress
    rw [target55219]
    exact ⟨move55219, price18290⟩
  · unfold CheckedAddress
    rw [target55220]
    exact ⟨move55220, price18270⟩
  · unfold CheckedAddress
    rw [target55221]
    exact ⟨move55221, price18309⟩
  · unfold CheckedAddress
    rw [target55222]
    exact ⟨move55222, price18297⟩
  · unfold CheckedAddress
    rw [target55223]
    exact ⟨move55223, price18264⟩
  · unfold CheckedAddress
    rw [target55224]
    exact ⟨move55224, price18301⟩
  · unfold CheckedAddress
    rw [target55225]
    exact ⟨move55225, price18292⟩
  · unfold CheckedAddress
    rw [target55226]
    exact ⟨move55226, price18290⟩
  · unfold CheckedAddress
    rw [target55227]
    exact ⟨move55227, price18300⟩
  · unfold CheckedAddress
    rw [target55228]
    exact ⟨move55228, price18265⟩

private theorem move55229 : moveTest 55229 = true := by kernel_check_true
private theorem target55229 : target (flat 55229) = 18286 := of_decide_eq_true (by kernel_check_true)

private theorem move55230 : moveTest 55230 = true := by kernel_check_true
private theorem target55230 : target (flat 55230) = 18304 := of_decide_eq_true (by kernel_check_true)

private theorem move55231 : moveTest 55231 = true := by kernel_check_true
private theorem target55231 : target (flat 55231) = 18289 := of_decide_eq_true (by kernel_check_true)

private theorem move55232 : moveTest 55232 = true := by kernel_check_true
private theorem target55232 : target (flat 55232) = 18307 := of_decide_eq_true (by kernel_check_true)

private theorem move55233 : moveTest 55233 = true := by kernel_check_true
private theorem target55233 : target (flat 55233) = 18271 := of_decide_eq_true (by kernel_check_true)

private theorem move55234 : moveTest 55234 = true := by kernel_check_true
private theorem target55234 : target (flat 55234) = 18293 := of_decide_eq_true (by kernel_check_true)

private theorem move55235 : moveTest 55235 = true := by kernel_check_true
private theorem target55235 : target (flat 55235) = 18295 := of_decide_eq_true (by kernel_check_true)

private theorem move55236 : moveTest 55236 = true := by kernel_check_true
private theorem target55236 : target (flat 55236) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55237 : moveTest 55237 = true := by kernel_check_true
private theorem target55237 : target (flat 55237) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55238 : moveTest 55238 = true := by kernel_check_true
private theorem target55238 : target (flat 55238) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55239 : moveTest 55239 = true := by kernel_check_true
private theorem target55239 : target (flat 55239) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55240 : moveTest 55240 = true := by kernel_check_true
private theorem target55240 : target (flat 55240) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55241 : moveTest 55241 = true := by kernel_check_true
private theorem target55241 : target (flat 55241) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55242 : moveTest 55242 = true := by kernel_check_true
private theorem target55242 : target (flat 55242) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55243 : moveTest 55243 = true := by kernel_check_true
private theorem target55243 : target (flat 55243) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55244 : moveTest 55244 = true := by kernel_check_true
private theorem target55244 : target (flat 55244) = 18287 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 55229 ≤ a) (hi : a < 55245) :
    CheckedAddress a := by
  have choice : a = 55229 ∨ a = 55230 ∨ a = 55231 ∨ a = 55232 ∨ a = 55233 ∨ a = 55234 ∨ a = 55235 ∨ a = 55236 ∨ a = 55237 ∨ a = 55238 ∨ a = 55239 ∨ a = 55240 ∨ a = 55241 ∨ a = 55242 ∨ a = 55243 ∨ a = 55244 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55229]
    exact ⟨move55229, price18286⟩
  · unfold CheckedAddress
    rw [target55230]
    exact ⟨move55230, price18304⟩
  · unfold CheckedAddress
    rw [target55231]
    exact ⟨move55231, price18289⟩
  · unfold CheckedAddress
    rw [target55232]
    exact ⟨move55232, price18307⟩
  · unfold CheckedAddress
    rw [target55233]
    exact ⟨move55233, price18271⟩
  · unfold CheckedAddress
    rw [target55234]
    exact ⟨move55234, price18293⟩
  · unfold CheckedAddress
    rw [target55235]
    exact ⟨move55235, price18295⟩
  · unfold CheckedAddress
    rw [target55236]
    exact ⟨move55236, price18308⟩
  · unfold CheckedAddress
    rw [target55237]
    exact ⟨move55237, price18308⟩
  · unfold CheckedAddress
    rw [target55238]
    exact ⟨move55238, price18298⟩
  · unfold CheckedAddress
    rw [target55239]
    exact ⟨move55239, price18287⟩
  · unfold CheckedAddress
    rw [target55240]
    exact ⟨move55240, price18279⟩
  · unfold CheckedAddress
    rw [target55241]
    exact ⟨move55241, price18281⟩
  · unfold CheckedAddress
    rw [target55242]
    exact ⟨move55242, price18313⟩
  · unfold CheckedAddress
    rw [target55243]
    exact ⟨move55243, price18279⟩
  · unfold CheckedAddress
    rw [target55244]
    exact ⟨move55244, price18287⟩

private theorem move55245 : moveTest 55245 = true := by kernel_check_true
private theorem target55245 : target (flat 55245) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55246 : moveTest 55246 = true := by kernel_check_true
private theorem target55246 : target (flat 55246) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55247 : moveTest 55247 = true := by kernel_check_true
private theorem target55247 : target (flat 55247) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55248 : moveTest 55248 = true := by kernel_check_true
private theorem target55248 : target (flat 55248) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55249 : moveTest 55249 = true := by kernel_check_true
private theorem target55249 : target (flat 55249) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55250 : moveTest 55250 = true := by kernel_check_true
private theorem target55250 : target (flat 55250) = 18280 := of_decide_eq_true (by kernel_check_true)

private theorem move55251 : moveTest 55251 = true := by kernel_check_true
private theorem target55251 : target (flat 55251) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55252 : moveTest 55252 = true := by kernel_check_true
private theorem target55252 : target (flat 55252) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55253 : moveTest 55253 = true := by kernel_check_true
private theorem target55253 : target (flat 55253) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55254 : moveTest 55254 = true := by kernel_check_true
private theorem target55254 : target (flat 55254) = 18314 := of_decide_eq_true (by kernel_check_true)

private theorem move55255 : moveTest 55255 = true := by kernel_check_true
private theorem target55255 : target (flat 55255) = 18311 := of_decide_eq_true (by kernel_check_true)

private theorem move55256 : moveTest 55256 = true := by kernel_check_true
private theorem target55256 : target (flat 55256) = 18288 := of_decide_eq_true (by kernel_check_true)

private theorem move55257 : moveTest 55257 = true := by kernel_check_true
private theorem target55257 : target (flat 55257) = 18296 := of_decide_eq_true (by kernel_check_true)

private theorem move55258 : moveTest 55258 = true := by kernel_check_true
private theorem target55258 : target (flat 55258) = 18306 := of_decide_eq_true (by kernel_check_true)

private theorem move55259 : moveTest 55259 = true := by kernel_check_true
private theorem target55259 : target (flat 55259) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55260 : moveTest 55260 = true := by kernel_check_true
private theorem target55260 : target (flat 55260) = 18280 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 55245 ≤ a) (hi : a < 55261) :
    CheckedAddress a := by
  have choice : a = 55245 ∨ a = 55246 ∨ a = 55247 ∨ a = 55248 ∨ a = 55249 ∨ a = 55250 ∨ a = 55251 ∨ a = 55252 ∨ a = 55253 ∨ a = 55254 ∨ a = 55255 ∨ a = 55256 ∨ a = 55257 ∨ a = 55258 ∨ a = 55259 ∨ a = 55260 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55245]
    exact ⟨move55245, price18313⟩
  · unfold CheckedAddress
    rw [target55246]
    exact ⟨move55246, price18281⟩
  · unfold CheckedAddress
    rw [target55247]
    exact ⟨move55247, price18298⟩
  · unfold CheckedAddress
    rw [target55248]
    exact ⟨move55248, price18303⟩
  · unfold CheckedAddress
    rw [target55249]
    exact ⟨move55249, price18303⟩
  · unfold CheckedAddress
    rw [target55250]
    exact ⟨move55250, price18280⟩
  · unfold CheckedAddress
    rw [target55251]
    exact ⟨move55251, price18299⟩
  · unfold CheckedAddress
    rw [target55252]
    exact ⟨move55252, price18294⟩
  · unfold CheckedAddress
    rw [target55253]
    exact ⟨move55253, price18291⟩
  · unfold CheckedAddress
    rw [target55254]
    exact ⟨move55254, price18314⟩
  · unfold CheckedAddress
    rw [target55255]
    exact ⟨move55255, price18311⟩
  · unfold CheckedAddress
    rw [target55256]
    exact ⟨move55256, price18288⟩
  · unfold CheckedAddress
    rw [target55257]
    exact ⟨move55257, price18296⟩
  · unfold CheckedAddress
    rw [target55258]
    exact ⟨move55258, price18306⟩
  · unfold CheckedAddress
    rw [target55259]
    exact ⟨move55259, price18299⟩
  · unfold CheckedAddress
    rw [target55260]
    exact ⟨move55260, price18280⟩

end Levine.RankThreeLowCharts.Chart265
