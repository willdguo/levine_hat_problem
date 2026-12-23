import Levine.RankThreeLowCharts.Chart1051SharedShards.Input
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup002

namespace Levine.RankThreeLowCharts.Chart1051
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107999 : moveTest 107999 = true := by kernel_check_true
private theorem target107999 : target (flat 107999) = 45507 := of_decide_eq_true (by kernel_check_true)

private theorem move108000 : moveTest 108000 = true := by kernel_check_true
private theorem target108000 : target (flat 108000) = 45508 := of_decide_eq_true (by kernel_check_true)

private theorem move108001 : moveTest 108001 = true := by kernel_check_true
private theorem target108001 : target (flat 108001) = 45507 := of_decide_eq_true (by kernel_check_true)

private theorem move108002 : moveTest 108002 = true := by kernel_check_true
private theorem target108002 : target (flat 108002) = 45508 := of_decide_eq_true (by kernel_check_true)

private theorem move108003 : moveTest 108003 = true := by kernel_check_true
private theorem target108003 : target (flat 108003) = 45508 := of_decide_eq_true (by kernel_check_true)

private theorem move108004 : moveTest 108004 = true := by kernel_check_true
private theorem target108004 : target (flat 108004) = 45508 := of_decide_eq_true (by kernel_check_true)

private theorem move108005 : moveTest 108005 = true := by kernel_check_true
private theorem target108005 : target (flat 108005) = 45507 := of_decide_eq_true (by kernel_check_true)

private theorem move108006 : moveTest 108006 = true := by kernel_check_true
private theorem target108006 : target (flat 108006) = 45507 := of_decide_eq_true (by kernel_check_true)

private theorem move108007 : moveTest 108007 = true := by kernel_check_true
private theorem target108007 : target (flat 108007) = 45444 := of_decide_eq_true (by kernel_check_true)

private theorem move108008 : moveTest 108008 = true := by kernel_check_true
private theorem target108008 : target (flat 108008) = 45452 := of_decide_eq_true (by kernel_check_true)

private theorem move108009 : moveTest 108009 = true := by kernel_check_true
private theorem target108009 : target (flat 108009) = 45445 := of_decide_eq_true (by kernel_check_true)

private theorem move108010 : moveTest 108010 = true := by kernel_check_true
private theorem target108010 : target (flat 108010) = 45463 := of_decide_eq_true (by kernel_check_true)

private theorem move108011 : moveTest 108011 = true := by kernel_check_true
private theorem target108011 : target (flat 108011) = 45448 := of_decide_eq_true (by kernel_check_true)

private theorem move108012 : moveTest 108012 = true := by kernel_check_true
private theorem target108012 : target (flat 108012) = 45478 := of_decide_eq_true (by kernel_check_true)

private theorem move108013 : moveTest 108013 = true := by kernel_check_true
private theorem target108013 : target (flat 108013) = 45467 := of_decide_eq_true (by kernel_check_true)

private theorem move108014 : moveTest 108014 = true := by kernel_check_true
private theorem target108014 : target (flat 108014) = 45454 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 107999 ≤ a) (hi : a < 108015) :
    CheckedAddress a := by
  have choice : a = 107999 ∨ a = 108000 ∨ a = 108001 ∨ a = 108002 ∨ a = 108003 ∨ a = 108004 ∨ a = 108005 ∨ a = 108006 ∨ a = 108007 ∨ a = 108008 ∨ a = 108009 ∨ a = 108010 ∨ a = 108011 ∨ a = 108012 ∨ a = 108013 ∨ a = 108014 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107999]
    exact ⟨move107999, price45507⟩
  · unfold CheckedAddress
    rw [target108000]
    exact ⟨move108000, price45508⟩
  · unfold CheckedAddress
    rw [target108001]
    exact ⟨move108001, price45507⟩
  · unfold CheckedAddress
    rw [target108002]
    exact ⟨move108002, price45508⟩
  · unfold CheckedAddress
    rw [target108003]
    exact ⟨move108003, price45508⟩
  · unfold CheckedAddress
    rw [target108004]
    exact ⟨move108004, price45508⟩
  · unfold CheckedAddress
    rw [target108005]
    exact ⟨move108005, price45507⟩
  · unfold CheckedAddress
    rw [target108006]
    exact ⟨move108006, price45507⟩
  · unfold CheckedAddress
    rw [target108007]
    exact ⟨move108007, price45444⟩
  · unfold CheckedAddress
    rw [target108008]
    exact ⟨move108008, price45452⟩
  · unfold CheckedAddress
    rw [target108009]
    exact ⟨move108009, price45445⟩
  · unfold CheckedAddress
    rw [target108010]
    exact ⟨move108010, price45463⟩
  · unfold CheckedAddress
    rw [target108011]
    exact ⟨move108011, price45448⟩
  · unfold CheckedAddress
    rw [target108012]
    exact ⟨move108012, price45478⟩
  · unfold CheckedAddress
    rw [target108013]
    exact ⟨move108013, price45467⟩
  · unfold CheckedAddress
    rw [target108014]
    exact ⟨move108014, price45454⟩

private theorem move108015 : moveTest 108015 = true := by kernel_check_true
private theorem target108015 : target (flat 108015) = 45481 := of_decide_eq_true (by kernel_check_true)

private theorem move108016 : moveTest 108016 = true := by kernel_check_true
private theorem target108016 : target (flat 108016) = 45466 := of_decide_eq_true (by kernel_check_true)

private theorem move108017 : moveTest 108017 = true := by kernel_check_true
private theorem target108017 : target (flat 108017) = 45462 := of_decide_eq_true (by kernel_check_true)

private theorem move108018 : moveTest 108018 = true := by kernel_check_true
private theorem target108018 : target (flat 108018) = 45501 := of_decide_eq_true (by kernel_check_true)

private theorem move108019 : moveTest 108019 = true := by kernel_check_true
private theorem target108019 : target (flat 108019) = 45473 := of_decide_eq_true (by kernel_check_true)

private theorem move108020 : moveTest 108020 = true := by kernel_check_true
private theorem target108020 : target (flat 108020) = 45499 := of_decide_eq_true (by kernel_check_true)

private theorem move108021 : moveTest 108021 = true := by kernel_check_true
private theorem target108021 : target (flat 108021) = 45451 := of_decide_eq_true (by kernel_check_true)

private theorem move108022 : moveTest 108022 = true := by kernel_check_true
private theorem target108022 : target (flat 108022) = 45456 := of_decide_eq_true (by kernel_check_true)

private theorem move108023 : moveTest 108023 = true := by kernel_check_true
private theorem target108023 : target (flat 108023) = 45500 := of_decide_eq_true (by kernel_check_true)

private theorem move108024 : moveTest 108024 = true := by kernel_check_true
private theorem target108024 : target (flat 108024) = 45502 := of_decide_eq_true (by kernel_check_true)

private theorem move108025 : moveTest 108025 = true := by kernel_check_true
private theorem target108025 : target (flat 108025) = 45469 := of_decide_eq_true (by kernel_check_true)

private theorem move108026 : moveTest 108026 = true := by kernel_check_true
private theorem target108026 : target (flat 108026) = 45453 := of_decide_eq_true (by kernel_check_true)

private theorem move108027 : moveTest 108027 = true := by kernel_check_true
private theorem target108027 : target (flat 108027) = 45443 := of_decide_eq_true (by kernel_check_true)

private theorem move108028 : moveTest 108028 = true := by kernel_check_true
private theorem target108028 : target (flat 108028) = 45470 := of_decide_eq_true (by kernel_check_true)

private theorem move108029 : moveTest 108029 = true := by kernel_check_true
private theorem target108029 : target (flat 108029) = 45475 := of_decide_eq_true (by kernel_check_true)

private theorem move108030 : moveTest 108030 = true := by kernel_check_true
private theorem target108030 : target (flat 108030) = 45465 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 108015 ≤ a) (hi : a < 108031) :
    CheckedAddress a := by
  have choice : a = 108015 ∨ a = 108016 ∨ a = 108017 ∨ a = 108018 ∨ a = 108019 ∨ a = 108020 ∨ a = 108021 ∨ a = 108022 ∨ a = 108023 ∨ a = 108024 ∨ a = 108025 ∨ a = 108026 ∨ a = 108027 ∨ a = 108028 ∨ a = 108029 ∨ a = 108030 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108015]
    exact ⟨move108015, price45481⟩
  · unfold CheckedAddress
    rw [target108016]
    exact ⟨move108016, price45466⟩
  · unfold CheckedAddress
    rw [target108017]
    exact ⟨move108017, price45462⟩
  · unfold CheckedAddress
    rw [target108018]
    exact ⟨move108018, price45501⟩
  · unfold CheckedAddress
    rw [target108019]
    exact ⟨move108019, price45473⟩
  · unfold CheckedAddress
    rw [target108020]
    exact ⟨move108020, price45499⟩
  · unfold CheckedAddress
    rw [target108021]
    exact ⟨move108021, price45451⟩
  · unfold CheckedAddress
    rw [target108022]
    exact ⟨move108022, price45456⟩
  · unfold CheckedAddress
    rw [target108023]
    exact ⟨move108023, price45500⟩
  · unfold CheckedAddress
    rw [target108024]
    exact ⟨move108024, price45502⟩
  · unfold CheckedAddress
    rw [target108025]
    exact ⟨move108025, price45469⟩
  · unfold CheckedAddress
    rw [target108026]
    exact ⟨move108026, price45453⟩
  · unfold CheckedAddress
    rw [target108027]
    exact ⟨move108027, price45443⟩
  · unfold CheckedAddress
    rw [target108028]
    exact ⟨move108028, price45470⟩
  · unfold CheckedAddress
    rw [target108029]
    exact ⟨move108029, price45475⟩
  · unfold CheckedAddress
    rw [target108030]
    exact ⟨move108030, price45465⟩

private theorem move108031 : moveTest 108031 = true := by kernel_check_true
private theorem target108031 : target (flat 108031) = 45461 := of_decide_eq_true (by kernel_check_true)

private theorem move108032 : moveTest 108032 = true := by kernel_check_true
private theorem target108032 : target (flat 108032) = 45471 := of_decide_eq_true (by kernel_check_true)

private theorem move108033 : moveTest 108033 = true := by kernel_check_true
private theorem target108033 : target (flat 108033) = 45447 := of_decide_eq_true (by kernel_check_true)

private theorem move108034 : moveTest 108034 = true := by kernel_check_true
private theorem target108034 : target (flat 108034) = 45446 := of_decide_eq_true (by kernel_check_true)

private theorem move108035 : moveTest 108035 = true := by kernel_check_true
private theorem target108035 : target (flat 108035) = 45477 := of_decide_eq_true (by kernel_check_true)

private theorem move108036 : moveTest 108036 = true := by kernel_check_true
private theorem target108036 : target (flat 108036) = 45476 := of_decide_eq_true (by kernel_check_true)

private theorem move108037 : moveTest 108037 = true := by kernel_check_true
private theorem target108037 : target (flat 108037) = 45482 := of_decide_eq_true (by kernel_check_true)

private theorem move108038 : moveTest 108038 = true := by kernel_check_true
private theorem target108038 : target (flat 108038) = 45489 := of_decide_eq_true (by kernel_check_true)

private theorem move108039 : moveTest 108039 = true := by kernel_check_true
private theorem target108039 : target (flat 108039) = 45487 := of_decide_eq_true (by kernel_check_true)

private theorem move108040 : moveTest 108040 = true := by kernel_check_true
private theorem target108040 : target (flat 108040) = 45486 := of_decide_eq_true (by kernel_check_true)

private theorem move108041 : moveTest 108041 = true := by kernel_check_true
private theorem target108041 : target (flat 108041) = 45464 := of_decide_eq_true (by kernel_check_true)

private theorem move108042 : moveTest 108042 = true := by kernel_check_true
private theorem target108042 : target (flat 108042) = 45472 := of_decide_eq_true (by kernel_check_true)

private theorem move108043 : moveTest 108043 = true := by kernel_check_true
private theorem target108043 : target (flat 108043) = 45488 := of_decide_eq_true (by kernel_check_true)

private theorem move108044 : moveTest 108044 = true := by kernel_check_true
private theorem target108044 : target (flat 108044) = 45474 := of_decide_eq_true (by kernel_check_true)

private theorem move108045 : moveTest 108045 = true := by kernel_check_true
private theorem target108045 : target (flat 108045) = 45455 := of_decide_eq_true (by kernel_check_true)

private theorem move108046 : moveTest 108046 = true := by kernel_check_true
private theorem target108046 : target (flat 108046) = 45468 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 108031 ≤ a) (hi : a < 108047) :
    CheckedAddress a := by
  have choice : a = 108031 ∨ a = 108032 ∨ a = 108033 ∨ a = 108034 ∨ a = 108035 ∨ a = 108036 ∨ a = 108037 ∨ a = 108038 ∨ a = 108039 ∨ a = 108040 ∨ a = 108041 ∨ a = 108042 ∨ a = 108043 ∨ a = 108044 ∨ a = 108045 ∨ a = 108046 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108031]
    exact ⟨move108031, price45461⟩
  · unfold CheckedAddress
    rw [target108032]
    exact ⟨move108032, price45471⟩
  · unfold CheckedAddress
    rw [target108033]
    exact ⟨move108033, price45447⟩
  · unfold CheckedAddress
    rw [target108034]
    exact ⟨move108034, price45446⟩
  · unfold CheckedAddress
    rw [target108035]
    exact ⟨move108035, price45477⟩
  · unfold CheckedAddress
    rw [target108036]
    exact ⟨move108036, price45476⟩
  · unfold CheckedAddress
    rw [target108037]
    exact ⟨move108037, price45482⟩
  · unfold CheckedAddress
    rw [target108038]
    exact ⟨move108038, price45489⟩
  · unfold CheckedAddress
    rw [target108039]
    exact ⟨move108039, price45487⟩
  · unfold CheckedAddress
    rw [target108040]
    exact ⟨move108040, price45486⟩
  · unfold CheckedAddress
    rw [target108041]
    exact ⟨move108041, price45464⟩
  · unfold CheckedAddress
    rw [target108042]
    exact ⟨move108042, price45472⟩
  · unfold CheckedAddress
    rw [target108043]
    exact ⟨move108043, price45488⟩
  · unfold CheckedAddress
    rw [target108044]
    exact ⟨move108044, price45474⟩
  · unfold CheckedAddress
    rw [target108045]
    exact ⟨move108045, price45455⟩
  · unfold CheckedAddress
    rw [target108046]
    exact ⟨move108046, price45468⟩

private theorem move108047 : moveTest 108047 = true := by kernel_check_true
private theorem target108047 : target (flat 108047) = 45444 := of_decide_eq_true (by kernel_check_true)

private theorem move108048 : moveTest 108048 = true := by kernel_check_true
private theorem target108048 : target (flat 108048) = 45448 := of_decide_eq_true (by kernel_check_true)

private theorem move108049 : moveTest 108049 = true := by kernel_check_true
private theorem target108049 : target (flat 108049) = 45467 := of_decide_eq_true (by kernel_check_true)

private theorem move108050 : moveTest 108050 = true := by kernel_check_true
private theorem target108050 : target (flat 108050) = 45478 := of_decide_eq_true (by kernel_check_true)

private theorem move108051 : moveTest 108051 = true := by kernel_check_true
private theorem target108051 : target (flat 108051) = 45452 := of_decide_eq_true (by kernel_check_true)

private theorem move108052 : moveTest 108052 = true := by kernel_check_true
private theorem target108052 : target (flat 108052) = 45445 := of_decide_eq_true (by kernel_check_true)

private theorem move108053 : moveTest 108053 = true := by kernel_check_true
private theorem target108053 : target (flat 108053) = 45463 := of_decide_eq_true (by kernel_check_true)

private theorem move108054 : moveTest 108054 = true := by kernel_check_true
private theorem target108054 : target (flat 108054) = 45462 := of_decide_eq_true (by kernel_check_true)

private theorem move108055 : moveTest 108055 = true := by kernel_check_true
private theorem target108055 : target (flat 108055) = 45454 := of_decide_eq_true (by kernel_check_true)

private theorem move108056 : moveTest 108056 = true := by kernel_check_true
private theorem target108056 : target (flat 108056) = 45466 := of_decide_eq_true (by kernel_check_true)

private theorem move108057 : moveTest 108057 = true := by kernel_check_true
private theorem target108057 : target (flat 108057) = 45481 := of_decide_eq_true (by kernel_check_true)

private theorem move108058 : moveTest 108058 = true := by kernel_check_true
private theorem target108058 : target (flat 108058) = 45501 := of_decide_eq_true (by kernel_check_true)

private theorem move108059 : moveTest 108059 = true := by kernel_check_true
private theorem target108059 : target (flat 108059) = 45473 := of_decide_eq_true (by kernel_check_true)

private theorem move108060 : moveTest 108060 = true := by kernel_check_true
private theorem target108060 : target (flat 108060) = 45447 := of_decide_eq_true (by kernel_check_true)

private theorem move108061 : moveTest 108061 = true := by kernel_check_true
private theorem target108061 : target (flat 108061) = 45446 := of_decide_eq_true (by kernel_check_true)

private theorem move108062 : moveTest 108062 = true := by kernel_check_true
private theorem target108062 : target (flat 108062) = 45482 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 108047 ≤ a) (hi : a < 108063) :
    CheckedAddress a := by
  have choice : a = 108047 ∨ a = 108048 ∨ a = 108049 ∨ a = 108050 ∨ a = 108051 ∨ a = 108052 ∨ a = 108053 ∨ a = 108054 ∨ a = 108055 ∨ a = 108056 ∨ a = 108057 ∨ a = 108058 ∨ a = 108059 ∨ a = 108060 ∨ a = 108061 ∨ a = 108062 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108047]
    exact ⟨move108047, price45444⟩
  · unfold CheckedAddress
    rw [target108048]
    exact ⟨move108048, price45448⟩
  · unfold CheckedAddress
    rw [target108049]
    exact ⟨move108049, price45467⟩
  · unfold CheckedAddress
    rw [target108050]
    exact ⟨move108050, price45478⟩
  · unfold CheckedAddress
    rw [target108051]
    exact ⟨move108051, price45452⟩
  · unfold CheckedAddress
    rw [target108052]
    exact ⟨move108052, price45445⟩
  · unfold CheckedAddress
    rw [target108053]
    exact ⟨move108053, price45463⟩
  · unfold CheckedAddress
    rw [target108054]
    exact ⟨move108054, price45462⟩
  · unfold CheckedAddress
    rw [target108055]
    exact ⟨move108055, price45454⟩
  · unfold CheckedAddress
    rw [target108056]
    exact ⟨move108056, price45466⟩
  · unfold CheckedAddress
    rw [target108057]
    exact ⟨move108057, price45481⟩
  · unfold CheckedAddress
    rw [target108058]
    exact ⟨move108058, price45501⟩
  · unfold CheckedAddress
    rw [target108059]
    exact ⟨move108059, price45473⟩
  · unfold CheckedAddress
    rw [target108060]
    exact ⟨move108060, price45447⟩
  · unfold CheckedAddress
    rw [target108061]
    exact ⟨move108061, price45446⟩
  · unfold CheckedAddress
    rw [target108062]
    exact ⟨move108062, price45482⟩

end Levine.RankThreeLowCharts.Chart1051
