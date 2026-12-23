import Levine.RankThreeLowCharts.Chart253SharedShards.Input
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup001

namespace Levine.RankThreeLowCharts.Chart253
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51030 : moveTest 51030 = true := by kernel_check_true
private theorem target51030 : target (flat 51030) = 17347 := of_decide_eq_true (by kernel_check_true)

private theorem move51031 : moveTest 51031 = true := by kernel_check_true
private theorem target51031 : target (flat 51031) = 17407 := of_decide_eq_true (by kernel_check_true)

private theorem move51032 : moveTest 51032 = true := by kernel_check_true
private theorem target51032 : target (flat 51032) = 17384 := of_decide_eq_true (by kernel_check_true)

private theorem move51033 : moveTest 51033 = true := by kernel_check_true
private theorem target51033 : target (flat 51033) = 17449 := of_decide_eq_true (by kernel_check_true)

private theorem move51034 : moveTest 51034 = true := by kernel_check_true
private theorem target51034 : target (flat 51034) = 17392 := of_decide_eq_true (by kernel_check_true)

private theorem move51035 : moveTest 51035 = true := by kernel_check_true
private theorem target51035 : target (flat 51035) = 17387 := of_decide_eq_true (by kernel_check_true)

private theorem move51036 : moveTest 51036 = true := by kernel_check_true
private theorem target51036 : target (flat 51036) = 17413 := of_decide_eq_true (by kernel_check_true)

private theorem move51037 : moveTest 51037 = true := by kernel_check_true
private theorem target51037 : target (flat 51037) = 17458 := of_decide_eq_true (by kernel_check_true)

private theorem move51038 : moveTest 51038 = true := by kernel_check_true
private theorem target51038 : target (flat 51038) = 17388 := of_decide_eq_true (by kernel_check_true)

private theorem move51039 : moveTest 51039 = true := by kernel_check_true
private theorem target51039 : target (flat 51039) = 17416 := of_decide_eq_true (by kernel_check_true)

private theorem move51040 : moveTest 51040 = true := by kernel_check_true
private theorem target51040 : target (flat 51040) = 17426 := of_decide_eq_true (by kernel_check_true)

private theorem move51041 : moveTest 51041 = true := by kernel_check_true
private theorem target51041 : target (flat 51041) = 17429 := of_decide_eq_true (by kernel_check_true)

private theorem move51042 : moveTest 51042 = true := by kernel_check_true
private theorem target51042 : target (flat 51042) = 17421 := of_decide_eq_true (by kernel_check_true)

private theorem move51043 : moveTest 51043 = true := by kernel_check_true
private theorem target51043 : target (flat 51043) = 17385 := of_decide_eq_true (by kernel_check_true)

private theorem move51044 : moveTest 51044 = true := by kernel_check_true
private theorem target51044 : target (flat 51044) = 17459 := of_decide_eq_true (by kernel_check_true)

private theorem move51045 : moveTest 51045 = true := by kernel_check_true
private theorem target51045 : target (flat 51045) = 17351 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 51030 ≤ a) (hi : a < 51046) :
    CheckedAddress a := by
  have choice : a = 51030 ∨ a = 51031 ∨ a = 51032 ∨ a = 51033 ∨ a = 51034 ∨ a = 51035 ∨ a = 51036 ∨ a = 51037 ∨ a = 51038 ∨ a = 51039 ∨ a = 51040 ∨ a = 51041 ∨ a = 51042 ∨ a = 51043 ∨ a = 51044 ∨ a = 51045 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51030]
    exact ⟨move51030, price17347⟩
  · unfold CheckedAddress
    rw [target51031]
    exact ⟨move51031, price17407⟩
  · unfold CheckedAddress
    rw [target51032]
    exact ⟨move51032, price17384⟩
  · unfold CheckedAddress
    rw [target51033]
    exact ⟨move51033, price17449⟩
  · unfold CheckedAddress
    rw [target51034]
    exact ⟨move51034, price17392⟩
  · unfold CheckedAddress
    rw [target51035]
    exact ⟨move51035, price17387⟩
  · unfold CheckedAddress
    rw [target51036]
    exact ⟨move51036, price17413⟩
  · unfold CheckedAddress
    rw [target51037]
    exact ⟨move51037, price17458⟩
  · unfold CheckedAddress
    rw [target51038]
    exact ⟨move51038, price17388⟩
  · unfold CheckedAddress
    rw [target51039]
    exact ⟨move51039, price17416⟩
  · unfold CheckedAddress
    rw [target51040]
    exact ⟨move51040, price17426⟩
  · unfold CheckedAddress
    rw [target51041]
    exact ⟨move51041, price17429⟩
  · unfold CheckedAddress
    rw [target51042]
    exact ⟨move51042, price17421⟩
  · unfold CheckedAddress
    rw [target51043]
    exact ⟨move51043, price17385⟩
  · unfold CheckedAddress
    rw [target51044]
    exact ⟨move51044, price17459⟩
  · unfold CheckedAddress
    rw [target51045]
    exact ⟨move51045, price17351⟩

private theorem move51046 : moveTest 51046 = true := by kernel_check_true
private theorem target51046 : target (flat 51046) = 17364 := of_decide_eq_true (by kernel_check_true)

private theorem move51047 : moveTest 51047 = true := by kernel_check_true
private theorem target51047 : target (flat 51047) = 17393 := of_decide_eq_true (by kernel_check_true)

private theorem move51048 : moveTest 51048 = true := by kernel_check_true
private theorem target51048 : target (flat 51048) = 17403 := of_decide_eq_true (by kernel_check_true)

private theorem move51049 : moveTest 51049 = true := by kernel_check_true
private theorem target51049 : target (flat 51049) = 17422 := of_decide_eq_true (by kernel_check_true)

private theorem move51050 : moveTest 51050 = true := by kernel_check_true
private theorem target51050 : target (flat 51050) = 17355 := of_decide_eq_true (by kernel_check_true)

private theorem move51051 : moveTest 51051 = true := by kernel_check_true
private theorem target51051 : target (flat 51051) = 17369 := of_decide_eq_true (by kernel_check_true)

private theorem move51052 : moveTest 51052 = true := by kernel_check_true
private theorem target51052 : target (flat 51052) = 17408 := of_decide_eq_true (by kernel_check_true)

private theorem move51053 : moveTest 51053 = true := by kernel_check_true
private theorem target51053 : target (flat 51053) = 17417 := of_decide_eq_true (by kernel_check_true)

private theorem move51054 : moveTest 51054 = true := by kernel_check_true
private theorem target51054 : target (flat 51054) = 17375 := of_decide_eq_true (by kernel_check_true)

private theorem move51055 : moveTest 51055 = true := by kernel_check_true
private theorem target51055 : target (flat 51055) = 17428 := of_decide_eq_true (by kernel_check_true)

private theorem move51056 : moveTest 51056 = true := by kernel_check_true
private theorem target51056 : target (flat 51056) = 17412 := of_decide_eq_true (by kernel_check_true)

private theorem move51057 : moveTest 51057 = true := by kernel_check_true
private theorem target51057 : target (flat 51057) = 17451 := of_decide_eq_true (by kernel_check_true)

private theorem move51058 : moveTest 51058 = true := by kernel_check_true
private theorem target51058 : target (flat 51058) = 17352 := of_decide_eq_true (by kernel_check_true)

private theorem move51059 : moveTest 51059 = true := by kernel_check_true
private theorem target51059 : target (flat 51059) = 17365 := of_decide_eq_true (by kernel_check_true)

private theorem move51060 : moveTest 51060 = true := by kernel_check_true
private theorem target51060 : target (flat 51060) = 17394 := of_decide_eq_true (by kernel_check_true)

private theorem move51061 : moveTest 51061 = true := by kernel_check_true
private theorem target51061 : target (flat 51061) = 17404 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 51046 ≤ a) (hi : a < 51062) :
    CheckedAddress a := by
  have choice : a = 51046 ∨ a = 51047 ∨ a = 51048 ∨ a = 51049 ∨ a = 51050 ∨ a = 51051 ∨ a = 51052 ∨ a = 51053 ∨ a = 51054 ∨ a = 51055 ∨ a = 51056 ∨ a = 51057 ∨ a = 51058 ∨ a = 51059 ∨ a = 51060 ∨ a = 51061 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51046]
    exact ⟨move51046, price17364⟩
  · unfold CheckedAddress
    rw [target51047]
    exact ⟨move51047, price17393⟩
  · unfold CheckedAddress
    rw [target51048]
    exact ⟨move51048, price17403⟩
  · unfold CheckedAddress
    rw [target51049]
    exact ⟨move51049, price17422⟩
  · unfold CheckedAddress
    rw [target51050]
    exact ⟨move51050, price17355⟩
  · unfold CheckedAddress
    rw [target51051]
    exact ⟨move51051, price17369⟩
  · unfold CheckedAddress
    rw [target51052]
    exact ⟨move51052, price17408⟩
  · unfold CheckedAddress
    rw [target51053]
    exact ⟨move51053, price17417⟩
  · unfold CheckedAddress
    rw [target51054]
    exact ⟨move51054, price17375⟩
  · unfold CheckedAddress
    rw [target51055]
    exact ⟨move51055, price17428⟩
  · unfold CheckedAddress
    rw [target51056]
    exact ⟨move51056, price17412⟩
  · unfold CheckedAddress
    rw [target51057]
    exact ⟨move51057, price17451⟩
  · unfold CheckedAddress
    rw [target51058]
    exact ⟨move51058, price17352⟩
  · unfold CheckedAddress
    rw [target51059]
    exact ⟨move51059, price17365⟩
  · unfold CheckedAddress
    rw [target51060]
    exact ⟨move51060, price17394⟩
  · unfold CheckedAddress
    rw [target51061]
    exact ⟨move51061, price17404⟩

private theorem move51062 : moveTest 51062 = true := by kernel_check_true
private theorem target51062 : target (flat 51062) = 17423 := of_decide_eq_true (by kernel_check_true)

private theorem move51063 : moveTest 51063 = true := by kernel_check_true
private theorem target51063 : target (flat 51063) = 17352 := of_decide_eq_true (by kernel_check_true)

private theorem move51064 : moveTest 51064 = true := by kernel_check_true
private theorem target51064 : target (flat 51064) = 17394 := of_decide_eq_true (by kernel_check_true)

private theorem move51065 : moveTest 51065 = true := by kernel_check_true
private theorem target51065 : target (flat 51065) = 17365 := of_decide_eq_true (by kernel_check_true)

private theorem move51066 : moveTest 51066 = true := by kernel_check_true
private theorem target51066 : target (flat 51066) = 17423 := of_decide_eq_true (by kernel_check_true)

private theorem move51067 : moveTest 51067 = true := by kernel_check_true
private theorem target51067 : target (flat 51067) = 17404 := of_decide_eq_true (by kernel_check_true)

private theorem move51068 : moveTest 51068 = true := by kernel_check_true
private theorem target51068 : target (flat 51068) = 17356 := of_decide_eq_true (by kernel_check_true)

private theorem move51069 : moveTest 51069 = true := by kernel_check_true
private theorem target51069 : target (flat 51069) = 17370 := of_decide_eq_true (by kernel_check_true)

private theorem move51070 : moveTest 51070 = true := by kernel_check_true
private theorem target51070 : target (flat 51070) = 17409 := of_decide_eq_true (by kernel_check_true)

private theorem move51071 : moveTest 51071 = true := by kernel_check_true
private theorem target51071 : target (flat 51071) = 17418 := of_decide_eq_true (by kernel_check_true)

private theorem move51072 : moveTest 51072 = true := by kernel_check_true
private theorem target51072 : target (flat 51072) = 17356 := of_decide_eq_true (by kernel_check_true)

private theorem move51073 : moveTest 51073 = true := by kernel_check_true
private theorem target51073 : target (flat 51073) = 17370 := of_decide_eq_true (by kernel_check_true)

private theorem move51074 : moveTest 51074 = true := by kernel_check_true
private theorem target51074 : target (flat 51074) = 17418 := of_decide_eq_true (by kernel_check_true)

private theorem move51075 : moveTest 51075 = true := by kernel_check_true
private theorem target51075 : target (flat 51075) = 17409 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 51062 ≤ a) (hi : a < 51076) :
    CheckedAddress a := by
  have choice : a = 51062 ∨ a = 51063 ∨ a = 51064 ∨ a = 51065 ∨ a = 51066 ∨ a = 51067 ∨ a = 51068 ∨ a = 51069 ∨ a = 51070 ∨ a = 51071 ∨ a = 51072 ∨ a = 51073 ∨ a = 51074 ∨ a = 51075 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51062]
    exact ⟨move51062, price17423⟩
  · unfold CheckedAddress
    rw [target51063]
    exact ⟨move51063, price17352⟩
  · unfold CheckedAddress
    rw [target51064]
    exact ⟨move51064, price17394⟩
  · unfold CheckedAddress
    rw [target51065]
    exact ⟨move51065, price17365⟩
  · unfold CheckedAddress
    rw [target51066]
    exact ⟨move51066, price17423⟩
  · unfold CheckedAddress
    rw [target51067]
    exact ⟨move51067, price17404⟩
  · unfold CheckedAddress
    rw [target51068]
    exact ⟨move51068, price17356⟩
  · unfold CheckedAddress
    rw [target51069]
    exact ⟨move51069, price17370⟩
  · unfold CheckedAddress
    rw [target51070]
    exact ⟨move51070, price17409⟩
  · unfold CheckedAddress
    rw [target51071]
    exact ⟨move51071, price17418⟩
  · unfold CheckedAddress
    rw [target51072]
    exact ⟨move51072, price17356⟩
  · unfold CheckedAddress
    rw [target51073]
    exact ⟨move51073, price17370⟩
  · unfold CheckedAddress
    rw [target51074]
    exact ⟨move51074, price17418⟩
  · unfold CheckedAddress
    rw [target51075]
    exact ⟨move51075, price17409⟩

end Levine.RankThreeLowCharts.Chart253
