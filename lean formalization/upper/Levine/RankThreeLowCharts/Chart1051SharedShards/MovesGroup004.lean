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

private theorem move108063 : moveTest 108063 = true := by kernel_check_true
private theorem target108063 : target (flat 108063) = 45464 := of_decide_eq_true (by kernel_check_true)

private theorem move108064 : moveTest 108064 = true := by kernel_check_true
private theorem target108064 : target (flat 108064) = 45477 := of_decide_eq_true (by kernel_check_true)

private theorem move108065 : moveTest 108065 = true := by kernel_check_true
private theorem target108065 : target (flat 108065) = 45489 := of_decide_eq_true (by kernel_check_true)

private theorem move108066 : moveTest 108066 = true := by kernel_check_true
private theorem target108066 : target (flat 108066) = 45487 := of_decide_eq_true (by kernel_check_true)

private theorem move108067 : moveTest 108067 = true := by kernel_check_true
private theorem target108067 : target (flat 108067) = 45472 := of_decide_eq_true (by kernel_check_true)

private theorem move108068 : moveTest 108068 = true := by kernel_check_true
private theorem target108068 : target (flat 108068) = 45476 := of_decide_eq_true (by kernel_check_true)

private theorem move108069 : moveTest 108069 = true := by kernel_check_true
private theorem target108069 : target (flat 108069) = 45486 := of_decide_eq_true (by kernel_check_true)

private theorem move108070 : moveTest 108070 = true := by kernel_check_true
private theorem target108070 : target (flat 108070) = 45488 := of_decide_eq_true (by kernel_check_true)

private theorem move108071 : moveTest 108071 = true := by kernel_check_true
private theorem target108071 : target (flat 108071) = 45499 := of_decide_eq_true (by kernel_check_true)

private theorem move108072 : moveTest 108072 = true := by kernel_check_true
private theorem target108072 : target (flat 108072) = 45451 := of_decide_eq_true (by kernel_check_true)

private theorem move108073 : moveTest 108073 = true := by kernel_check_true
private theorem target108073 : target (flat 108073) = 45456 := of_decide_eq_true (by kernel_check_true)

private theorem move108074 : moveTest 108074 = true := by kernel_check_true
private theorem target108074 : target (flat 108074) = 45500 := of_decide_eq_true (by kernel_check_true)

private theorem move108075 : moveTest 108075 = true := by kernel_check_true
private theorem target108075 : target (flat 108075) = 45469 := of_decide_eq_true (by kernel_check_true)

private theorem move108076 : moveTest 108076 = true := by kernel_check_true
private theorem target108076 : target (flat 108076) = 45453 := of_decide_eq_true (by kernel_check_true)

private theorem move108077 : moveTest 108077 = true := by kernel_check_true
private theorem target108077 : target (flat 108077) = 45443 := of_decide_eq_true (by kernel_check_true)

private theorem move108078 : moveTest 108078 = true := by kernel_check_true
private theorem target108078 : target (flat 108078) = 45470 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 108063 ≤ a) (hi : a < 108079) :
    CheckedAddress a := by
  have choice : a = 108063 ∨ a = 108064 ∨ a = 108065 ∨ a = 108066 ∨ a = 108067 ∨ a = 108068 ∨ a = 108069 ∨ a = 108070 ∨ a = 108071 ∨ a = 108072 ∨ a = 108073 ∨ a = 108074 ∨ a = 108075 ∨ a = 108076 ∨ a = 108077 ∨ a = 108078 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108063]
    exact ⟨move108063, price45464⟩
  · unfold CheckedAddress
    rw [target108064]
    exact ⟨move108064, price45477⟩
  · unfold CheckedAddress
    rw [target108065]
    exact ⟨move108065, price45489⟩
  · unfold CheckedAddress
    rw [target108066]
    exact ⟨move108066, price45487⟩
  · unfold CheckedAddress
    rw [target108067]
    exact ⟨move108067, price45472⟩
  · unfold CheckedAddress
    rw [target108068]
    exact ⟨move108068, price45476⟩
  · unfold CheckedAddress
    rw [target108069]
    exact ⟨move108069, price45486⟩
  · unfold CheckedAddress
    rw [target108070]
    exact ⟨move108070, price45488⟩
  · unfold CheckedAddress
    rw [target108071]
    exact ⟨move108071, price45499⟩
  · unfold CheckedAddress
    rw [target108072]
    exact ⟨move108072, price45451⟩
  · unfold CheckedAddress
    rw [target108073]
    exact ⟨move108073, price45456⟩
  · unfold CheckedAddress
    rw [target108074]
    exact ⟨move108074, price45500⟩
  · unfold CheckedAddress
    rw [target108075]
    exact ⟨move108075, price45469⟩
  · unfold CheckedAddress
    rw [target108076]
    exact ⟨move108076, price45453⟩
  · unfold CheckedAddress
    rw [target108077]
    exact ⟨move108077, price45443⟩
  · unfold CheckedAddress
    rw [target108078]
    exact ⟨move108078, price45470⟩

private theorem move108079 : moveTest 108079 = true := by kernel_check_true
private theorem target108079 : target (flat 108079) = 45465 := of_decide_eq_true (by kernel_check_true)

private theorem move108080 : moveTest 108080 = true := by kernel_check_true
private theorem target108080 : target (flat 108080) = 45461 := of_decide_eq_true (by kernel_check_true)

private theorem move108081 : moveTest 108081 = true := by kernel_check_true
private theorem target108081 : target (flat 108081) = 45471 := of_decide_eq_true (by kernel_check_true)

private theorem move108082 : moveTest 108082 = true := by kernel_check_true
private theorem target108082 : target (flat 108082) = 45502 := of_decide_eq_true (by kernel_check_true)

private theorem move108083 : moveTest 108083 = true := by kernel_check_true
private theorem target108083 : target (flat 108083) = 45475 := of_decide_eq_true (by kernel_check_true)

private theorem move108084 : moveTest 108084 = true := by kernel_check_true
private theorem target108084 : target (flat 108084) = 45455 := of_decide_eq_true (by kernel_check_true)

private theorem move108085 : moveTest 108085 = true := by kernel_check_true
private theorem target108085 : target (flat 108085) = 45468 := of_decide_eq_true (by kernel_check_true)

private theorem move108086 : moveTest 108086 = true := by kernel_check_true
private theorem target108086 : target (flat 108086) = 45474 := of_decide_eq_true (by kernel_check_true)

private theorem move108087 : moveTest 108087 = true := by kernel_check_true
private theorem target108087 : target (flat 108087) = 45459 := of_decide_eq_true (by kernel_check_true)

private theorem move108088 : moveTest 108088 = true := by kernel_check_true
private theorem target108088 : target (flat 108088) = 45459 := of_decide_eq_true (by kernel_check_true)

private theorem move108089 : moveTest 108089 = true := by kernel_check_true
private theorem target108089 : target (flat 108089) = 45457 := of_decide_eq_true (by kernel_check_true)

private theorem move108090 : moveTest 108090 = true := by kernel_check_true
private theorem target108090 : target (flat 108090) = 45457 := of_decide_eq_true (by kernel_check_true)

private theorem move108091 : moveTest 108091 = true := by kernel_check_true
private theorem target108091 : target (flat 108091) = 45459 := of_decide_eq_true (by kernel_check_true)

private theorem move108092 : moveTest 108092 = true := by kernel_check_true
private theorem target108092 : target (flat 108092) = 45457 := of_decide_eq_true (by kernel_check_true)

private theorem move108093 : moveTest 108093 = true := by kernel_check_true
private theorem target108093 : target (flat 108093) = 45457 := of_decide_eq_true (by kernel_check_true)

private theorem move108094 : moveTest 108094 = true := by kernel_check_true
private theorem target108094 : target (flat 108094) = 45459 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 108079 ≤ a) (hi : a < 108095) :
    CheckedAddress a := by
  have choice : a = 108079 ∨ a = 108080 ∨ a = 108081 ∨ a = 108082 ∨ a = 108083 ∨ a = 108084 ∨ a = 108085 ∨ a = 108086 ∨ a = 108087 ∨ a = 108088 ∨ a = 108089 ∨ a = 108090 ∨ a = 108091 ∨ a = 108092 ∨ a = 108093 ∨ a = 108094 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108079]
    exact ⟨move108079, price45465⟩
  · unfold CheckedAddress
    rw [target108080]
    exact ⟨move108080, price45461⟩
  · unfold CheckedAddress
    rw [target108081]
    exact ⟨move108081, price45471⟩
  · unfold CheckedAddress
    rw [target108082]
    exact ⟨move108082, price45502⟩
  · unfold CheckedAddress
    rw [target108083]
    exact ⟨move108083, price45475⟩
  · unfold CheckedAddress
    rw [target108084]
    exact ⟨move108084, price45455⟩
  · unfold CheckedAddress
    rw [target108085]
    exact ⟨move108085, price45468⟩
  · unfold CheckedAddress
    rw [target108086]
    exact ⟨move108086, price45474⟩
  · unfold CheckedAddress
    rw [target108087]
    exact ⟨move108087, price45459⟩
  · unfold CheckedAddress
    rw [target108088]
    exact ⟨move108088, price45459⟩
  · unfold CheckedAddress
    rw [target108089]
    exact ⟨move108089, price45457⟩
  · unfold CheckedAddress
    rw [target108090]
    exact ⟨move108090, price45457⟩
  · unfold CheckedAddress
    rw [target108091]
    exact ⟨move108091, price45459⟩
  · unfold CheckedAddress
    rw [target108092]
    exact ⟨move108092, price45457⟩
  · unfold CheckedAddress
    rw [target108093]
    exact ⟨move108093, price45457⟩
  · unfold CheckedAddress
    rw [target108094]
    exact ⟨move108094, price45459⟩

private theorem move108095 : moveTest 108095 = true := by kernel_check_true
private theorem target108095 : target (flat 108095) = 45447 := of_decide_eq_true (by kernel_check_true)

private theorem move108096 : moveTest 108096 = true := by kernel_check_true
private theorem target108096 : target (flat 108096) = 45452 := of_decide_eq_true (by kernel_check_true)

private theorem move108097 : moveTest 108097 = true := by kernel_check_true
private theorem target108097 : target (flat 108097) = 45448 := of_decide_eq_true (by kernel_check_true)

private theorem move108098 : moveTest 108098 = true := by kernel_check_true
private theorem target108098 : target (flat 108098) = 45445 := of_decide_eq_true (by kernel_check_true)

private theorem move108099 : moveTest 108099 = true := by kernel_check_true
private theorem target108099 : target (flat 108099) = 45467 := of_decide_eq_true (by kernel_check_true)

private theorem move108100 : moveTest 108100 = true := by kernel_check_true
private theorem target108100 : target (flat 108100) = 45463 := of_decide_eq_true (by kernel_check_true)

private theorem move108101 : moveTest 108101 = true := by kernel_check_true
private theorem target108101 : target (flat 108101) = 45478 := of_decide_eq_true (by kernel_check_true)

private theorem move108102 : moveTest 108102 = true := by kernel_check_true
private theorem target108102 : target (flat 108102) = 45477 := of_decide_eq_true (by kernel_check_true)

private theorem move108103 : moveTest 108103 = true := by kernel_check_true
private theorem target108103 : target (flat 108103) = 45453 := of_decide_eq_true (by kernel_check_true)

private theorem move108104 : moveTest 108104 = true := by kernel_check_true
private theorem target108104 : target (flat 108104) = 45482 := of_decide_eq_true (by kernel_check_true)

private theorem move108105 : moveTest 108105 = true := by kernel_check_true
private theorem target108105 : target (flat 108105) = 45465 := of_decide_eq_true (by kernel_check_true)

private theorem move108106 : moveTest 108106 = true := by kernel_check_true
private theorem target108106 : target (flat 108106) = 45500 := of_decide_eq_true (by kernel_check_true)

private theorem move108107 : moveTest 108107 = true := by kernel_check_true
private theorem target108107 : target (flat 108107) = 45489 := of_decide_eq_true (by kernel_check_true)

private theorem move108108 : moveTest 108108 = true := by kernel_check_true
private theorem target108108 : target (flat 108108) = 45470 := of_decide_eq_true (by kernel_check_true)

private theorem move108109 : moveTest 108109 = true := by kernel_check_true
private theorem target108109 : target (flat 108109) = 45499 := of_decide_eq_true (by kernel_check_true)

private theorem move108110 : moveTest 108110 = true := by kernel_check_true
private theorem target108110 : target (flat 108110) = 45451 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 108095 ≤ a) (hi : a < 108111) :
    CheckedAddress a := by
  have choice : a = 108095 ∨ a = 108096 ∨ a = 108097 ∨ a = 108098 ∨ a = 108099 ∨ a = 108100 ∨ a = 108101 ∨ a = 108102 ∨ a = 108103 ∨ a = 108104 ∨ a = 108105 ∨ a = 108106 ∨ a = 108107 ∨ a = 108108 ∨ a = 108109 ∨ a = 108110 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108095]
    exact ⟨move108095, price45447⟩
  · unfold CheckedAddress
    rw [target108096]
    exact ⟨move108096, price45452⟩
  · unfold CheckedAddress
    rw [target108097]
    exact ⟨move108097, price45448⟩
  · unfold CheckedAddress
    rw [target108098]
    exact ⟨move108098, price45445⟩
  · unfold CheckedAddress
    rw [target108099]
    exact ⟨move108099, price45467⟩
  · unfold CheckedAddress
    rw [target108100]
    exact ⟨move108100, price45463⟩
  · unfold CheckedAddress
    rw [target108101]
    exact ⟨move108101, price45478⟩
  · unfold CheckedAddress
    rw [target108102]
    exact ⟨move108102, price45477⟩
  · unfold CheckedAddress
    rw [target108103]
    exact ⟨move108103, price45453⟩
  · unfold CheckedAddress
    rw [target108104]
    exact ⟨move108104, price45482⟩
  · unfold CheckedAddress
    rw [target108105]
    exact ⟨move108105, price45465⟩
  · unfold CheckedAddress
    rw [target108106]
    exact ⟨move108106, price45500⟩
  · unfold CheckedAddress
    rw [target108107]
    exact ⟨move108107, price45489⟩
  · unfold CheckedAddress
    rw [target108108]
    exact ⟨move108108, price45470⟩
  · unfold CheckedAddress
    rw [target108109]
    exact ⟨move108109, price45499⟩
  · unfold CheckedAddress
    rw [target108110]
    exact ⟨move108110, price45451⟩

private theorem move108111 : moveTest 108111 = true := by kernel_check_true
private theorem target108111 : target (flat 108111) = 45455 := of_decide_eq_true (by kernel_check_true)

private theorem move108112 : moveTest 108112 = true := by kernel_check_true
private theorem target108112 : target (flat 108112) = 45501 := of_decide_eq_true (by kernel_check_true)

private theorem move108113 : moveTest 108113 = true := by kernel_check_true
private theorem target108113 : target (flat 108113) = 45502 := of_decide_eq_true (by kernel_check_true)

private theorem move108114 : moveTest 108114 = true := by kernel_check_true
private theorem target108114 : target (flat 108114) = 45487 := of_decide_eq_true (by kernel_check_true)

private theorem move108115 : moveTest 108115 = true := by kernel_check_true
private theorem target108115 : target (flat 108115) = 45454 := of_decide_eq_true (by kernel_check_true)

private theorem move108116 : moveTest 108116 = true := by kernel_check_true
private theorem target108116 : target (flat 108116) = 45446 := of_decide_eq_true (by kernel_check_true)

private theorem move108117 : moveTest 108117 = true := by kernel_check_true
private theorem target108117 : target (flat 108117) = 45488 := of_decide_eq_true (by kernel_check_true)

private theorem move108118 : moveTest 108118 = true := by kernel_check_true
private theorem target108118 : target (flat 108118) = 45444 := of_decide_eq_true (by kernel_check_true)

private theorem move108119 : moveTest 108119 = true := by kernel_check_true
private theorem target108119 : target (flat 108119) = 45443 := of_decide_eq_true (by kernel_check_true)

private theorem move108120 : moveTest 108120 = true := by kernel_check_true
private theorem target108120 : target (flat 108120) = 45466 := of_decide_eq_true (by kernel_check_true)

private theorem move108121 : moveTest 108121 = true := by kernel_check_true
private theorem target108121 : target (flat 108121) = 45464 := of_decide_eq_true (by kernel_check_true)

private theorem move108122 : moveTest 108122 = true := by kernel_check_true
private theorem target108122 : target (flat 108122) = 45462 := of_decide_eq_true (by kernel_check_true)

private theorem move108123 : moveTest 108123 = true := by kernel_check_true
private theorem target108123 : target (flat 108123) = 45473 := of_decide_eq_true (by kernel_check_true)

private theorem move108124 : moveTest 108124 = true := by kernel_check_true
private theorem target108124 : target (flat 108124) = 45469 := of_decide_eq_true (by kernel_check_true)

private theorem move108125 : moveTest 108125 = true := by kernel_check_true
private theorem target108125 : target (flat 108125) = 45474 := of_decide_eq_true (by kernel_check_true)

private theorem move108126 : moveTest 108126 = true := by kernel_check_true
private theorem target108126 : target (flat 108126) = 45461 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 108111 ≤ a) (hi : a < 108127) :
    CheckedAddress a := by
  have choice : a = 108111 ∨ a = 108112 ∨ a = 108113 ∨ a = 108114 ∨ a = 108115 ∨ a = 108116 ∨ a = 108117 ∨ a = 108118 ∨ a = 108119 ∨ a = 108120 ∨ a = 108121 ∨ a = 108122 ∨ a = 108123 ∨ a = 108124 ∨ a = 108125 ∨ a = 108126 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108111]
    exact ⟨move108111, price45455⟩
  · unfold CheckedAddress
    rw [target108112]
    exact ⟨move108112, price45501⟩
  · unfold CheckedAddress
    rw [target108113]
    exact ⟨move108113, price45502⟩
  · unfold CheckedAddress
    rw [target108114]
    exact ⟨move108114, price45487⟩
  · unfold CheckedAddress
    rw [target108115]
    exact ⟨move108115, price45454⟩
  · unfold CheckedAddress
    rw [target108116]
    exact ⟨move108116, price45446⟩
  · unfold CheckedAddress
    rw [target108117]
    exact ⟨move108117, price45488⟩
  · unfold CheckedAddress
    rw [target108118]
    exact ⟨move108118, price45444⟩
  · unfold CheckedAddress
    rw [target108119]
    exact ⟨move108119, price45443⟩
  · unfold CheckedAddress
    rw [target108120]
    exact ⟨move108120, price45466⟩
  · unfold CheckedAddress
    rw [target108121]
    exact ⟨move108121, price45464⟩
  · unfold CheckedAddress
    rw [target108122]
    exact ⟨move108122, price45462⟩
  · unfold CheckedAddress
    rw [target108123]
    exact ⟨move108123, price45473⟩
  · unfold CheckedAddress
    rw [target108124]
    exact ⟨move108124, price45469⟩
  · unfold CheckedAddress
    rw [target108125]
    exact ⟨move108125, price45474⟩
  · unfold CheckedAddress
    rw [target108126]
    exact ⟨move108126, price45461⟩

end Levine.RankThreeLowCharts.Chart1051
