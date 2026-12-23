import Levine.RankThreeLowCharts.Chart476SharedShards.Input
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup006

namespace Levine.RankThreeLowCharts.Chart476
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move76524 : moveTest 76524 = true := by kernel_check_true
private theorem target76524 : target (flat 76524) = 29111 := of_decide_eq_true (by kernel_check_true)

private theorem move76525 : moveTest 76525 = true := by kernel_check_true
private theorem target76525 : target (flat 76525) = 29139 := of_decide_eq_true (by kernel_check_true)

private theorem move76526 : moveTest 76526 = true := by kernel_check_true
private theorem target76526 : target (flat 76526) = 29113 := of_decide_eq_true (by kernel_check_true)

private theorem move76527 : moveTest 76527 = true := by kernel_check_true
private theorem target76527 : target (flat 76527) = 29071 := of_decide_eq_true (by kernel_check_true)

private theorem move76528 : moveTest 76528 = true := by kernel_check_true
private theorem target76528 : target (flat 76528) = 29141 := of_decide_eq_true (by kernel_check_true)

private theorem move76529 : moveTest 76529 = true := by kernel_check_true
private theorem target76529 : target (flat 76529) = 29143 := of_decide_eq_true (by kernel_check_true)

private theorem move76530 : moveTest 76530 = true := by kernel_check_true
private theorem target76530 : target (flat 76530) = 29106 := of_decide_eq_true (by kernel_check_true)

private theorem move76531 : moveTest 76531 = true := by kernel_check_true
private theorem target76531 : target (flat 76531) = 29108 := of_decide_eq_true (by kernel_check_true)

private theorem move76532 : moveTest 76532 = true := by kernel_check_true
private theorem target76532 : target (flat 76532) = 29069 := of_decide_eq_true (by kernel_check_true)

private theorem move76533 : moveTest 76533 = true := by kernel_check_true
private theorem target76533 : target (flat 76533) = 29152 := of_decide_eq_true (by kernel_check_true)

private theorem move76534 : moveTest 76534 = true := by kernel_check_true
private theorem target76534 : target (flat 76534) = 29136 := of_decide_eq_true (by kernel_check_true)

private theorem move76535 : moveTest 76535 = true := by kernel_check_true
private theorem target76535 : target (flat 76535) = 29142 := of_decide_eq_true (by kernel_check_true)

private theorem move76536 : moveTest 76536 = true := by kernel_check_true
private theorem target76536 : target (flat 76536) = 29093 := of_decide_eq_true (by kernel_check_true)

private theorem move76537 : moveTest 76537 = true := by kernel_check_true
private theorem target76537 : target (flat 76537) = 29128 := of_decide_eq_true (by kernel_check_true)

private theorem move76538 : moveTest 76538 = true := by kernel_check_true
private theorem target76538 : target (flat 76538) = 29099 := of_decide_eq_true (by kernel_check_true)

private theorem move76539 : moveTest 76539 = true := by kernel_check_true
private theorem target76539 : target (flat 76539) = 29095 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 76524 ≤ a) (hi : a < 76540) :
    CheckedAddress a := by
  have choice : a = 76524 ∨ a = 76525 ∨ a = 76526 ∨ a = 76527 ∨ a = 76528 ∨ a = 76529 ∨ a = 76530 ∨ a = 76531 ∨ a = 76532 ∨ a = 76533 ∨ a = 76534 ∨ a = 76535 ∨ a = 76536 ∨ a = 76537 ∨ a = 76538 ∨ a = 76539 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76524]
    exact ⟨move76524, price29111⟩
  · unfold CheckedAddress
    rw [target76525]
    exact ⟨move76525, price29139⟩
  · unfold CheckedAddress
    rw [target76526]
    exact ⟨move76526, price29113⟩
  · unfold CheckedAddress
    rw [target76527]
    exact ⟨move76527, price29071⟩
  · unfold CheckedAddress
    rw [target76528]
    exact ⟨move76528, price29141⟩
  · unfold CheckedAddress
    rw [target76529]
    exact ⟨move76529, price29143⟩
  · unfold CheckedAddress
    rw [target76530]
    exact ⟨move76530, price29106⟩
  · unfold CheckedAddress
    rw [target76531]
    exact ⟨move76531, price29108⟩
  · unfold CheckedAddress
    rw [target76532]
    exact ⟨move76532, price29069⟩
  · unfold CheckedAddress
    rw [target76533]
    exact ⟨move76533, price29152⟩
  · unfold CheckedAddress
    rw [target76534]
    exact ⟨move76534, price29136⟩
  · unfold CheckedAddress
    rw [target76535]
    exact ⟨move76535, price29142⟩
  · unfold CheckedAddress
    rw [target76536]
    exact ⟨move76536, price29093⟩
  · unfold CheckedAddress
    rw [target76537]
    exact ⟨move76537, price29128⟩
  · unfold CheckedAddress
    rw [target76538]
    exact ⟨move76538, price29099⟩
  · unfold CheckedAddress
    rw [target76539]
    exact ⟨move76539, price29095⟩

private theorem move76540 : moveTest 76540 = true := by kernel_check_true
private theorem target76540 : target (flat 76540) = 29067 := of_decide_eq_true (by kernel_check_true)

private theorem move76541 : moveTest 76541 = true := by kernel_check_true
private theorem target76541 : target (flat 76541) = 29150 := of_decide_eq_true (by kernel_check_true)

private theorem move76542 : moveTest 76542 = true := by kernel_check_true
private theorem target76542 : target (flat 76542) = 29130 := of_decide_eq_true (by kernel_check_true)

private theorem move76543 : moveTest 76543 = true := by kernel_check_true
private theorem target76543 : target (flat 76543) = 29132 := of_decide_eq_true (by kernel_check_true)

private theorem move76544 : moveTest 76544 = true := by kernel_check_true
private theorem target76544 : target (flat 76544) = 29088 := of_decide_eq_true (by kernel_check_true)

private theorem move76545 : moveTest 76545 = true := by kernel_check_true
private theorem target76545 : target (flat 76545) = 29097 := of_decide_eq_true (by kernel_check_true)

private theorem move76546 : moveTest 76546 = true := by kernel_check_true
private theorem target76546 : target (flat 76546) = 29090 := of_decide_eq_true (by kernel_check_true)

private theorem move76547 : moveTest 76547 = true := by kernel_check_true
private theorem target76547 : target (flat 76547) = 29065 := of_decide_eq_true (by kernel_check_true)

private theorem move76548 : moveTest 76548 = true := by kernel_check_true
private theorem target76548 : target (flat 76548) = 29148 := of_decide_eq_true (by kernel_check_true)

private theorem move76549 : moveTest 76549 = true := by kernel_check_true
private theorem target76549 : target (flat 76549) = 29125 := of_decide_eq_true (by kernel_check_true)

private theorem move76550 : moveTest 76550 = true := by kernel_check_true
private theorem target76550 : target (flat 76550) = 29131 := of_decide_eq_true (by kernel_check_true)

private theorem move76551 : moveTest 76551 = true := by kernel_check_true
private theorem target76551 : target (flat 76551) = 29106 := of_decide_eq_true (by kernel_check_true)

private theorem move76552 : moveTest 76552 = true := by kernel_check_true
private theorem target76552 : target (flat 76552) = 29104 := of_decide_eq_true (by kernel_check_true)

private theorem move76553 : moveTest 76553 = true := by kernel_check_true
private theorem target76553 : target (flat 76553) = 29173 := of_decide_eq_true (by kernel_check_true)

private theorem move76554 : moveTest 76554 = true := by kernel_check_true
private theorem target76554 : target (flat 76554) = 29171 := of_decide_eq_true (by kernel_check_true)

private theorem move76555 : moveTest 76555 = true := by kernel_check_true
private theorem target76555 : target (flat 76555) = 29111 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 76540 ≤ a) (hi : a < 76556) :
    CheckedAddress a := by
  have choice : a = 76540 ∨ a = 76541 ∨ a = 76542 ∨ a = 76543 ∨ a = 76544 ∨ a = 76545 ∨ a = 76546 ∨ a = 76547 ∨ a = 76548 ∨ a = 76549 ∨ a = 76550 ∨ a = 76551 ∨ a = 76552 ∨ a = 76553 ∨ a = 76554 ∨ a = 76555 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76540]
    exact ⟨move76540, price29067⟩
  · unfold CheckedAddress
    rw [target76541]
    exact ⟨move76541, price29150⟩
  · unfold CheckedAddress
    rw [target76542]
    exact ⟨move76542, price29130⟩
  · unfold CheckedAddress
    rw [target76543]
    exact ⟨move76543, price29132⟩
  · unfold CheckedAddress
    rw [target76544]
    exact ⟨move76544, price29088⟩
  · unfold CheckedAddress
    rw [target76545]
    exact ⟨move76545, price29097⟩
  · unfold CheckedAddress
    rw [target76546]
    exact ⟨move76546, price29090⟩
  · unfold CheckedAddress
    rw [target76547]
    exact ⟨move76547, price29065⟩
  · unfold CheckedAddress
    rw [target76548]
    exact ⟨move76548, price29148⟩
  · unfold CheckedAddress
    rw [target76549]
    exact ⟨move76549, price29125⟩
  · unfold CheckedAddress
    rw [target76550]
    exact ⟨move76550, price29131⟩
  · unfold CheckedAddress
    rw [target76551]
    exact ⟨move76551, price29106⟩
  · unfold CheckedAddress
    rw [target76552]
    exact ⟨move76552, price29104⟩
  · unfold CheckedAddress
    rw [target76553]
    exact ⟨move76553, price29173⟩
  · unfold CheckedAddress
    rw [target76554]
    exact ⟨move76554, price29171⟩
  · unfold CheckedAddress
    rw [target76555]
    exact ⟨move76555, price29111⟩

private theorem move76556 : moveTest 76556 = true := by kernel_check_true
private theorem target76556 : target (flat 76556) = 29109 := of_decide_eq_true (by kernel_check_true)

private theorem move76557 : moveTest 76557 = true := by kernel_check_true
private theorem target76557 : target (flat 76557) = 29180 := of_decide_eq_true (by kernel_check_true)

private theorem move76558 : moveTest 76558 = true := by kernel_check_true
private theorem target76558 : target (flat 76558) = 29177 := of_decide_eq_true (by kernel_check_true)

private theorem move76559 : moveTest 76559 = true := by kernel_check_true
private theorem target76559 : target (flat 76559) = 29133 := of_decide_eq_true (by kernel_check_true)

private theorem move76560 : moveTest 76560 = true := by kernel_check_true
private theorem target76560 : target (flat 76560) = 29139 := of_decide_eq_true (by kernel_check_true)

private theorem move76561 : moveTest 76561 = true := by kernel_check_true
private theorem target76561 : target (flat 76561) = 29182 := of_decide_eq_true (by kernel_check_true)

private theorem move76562 : moveTest 76562 = true := by kernel_check_true
private theorem target76562 : target (flat 76562) = 29137 := of_decide_eq_true (by kernel_check_true)

private theorem move76563 : moveTest 76563 = true := by kernel_check_true
private theorem target76563 : target (flat 76563) = 29178 := of_decide_eq_true (by kernel_check_true)

private theorem move76564 : moveTest 76564 = true := by kernel_check_true
private theorem target76564 : target (flat 76564) = 29114 := of_decide_eq_true (by kernel_check_true)

private theorem move76565 : moveTest 76565 = true := by kernel_check_true
private theorem target76565 : target (flat 76565) = 29115 := of_decide_eq_true (by kernel_check_true)

private theorem move76566 : moveTest 76566 = true := by kernel_check_true
private theorem target76566 : target (flat 76566) = 29108 := of_decide_eq_true (by kernel_check_true)

private theorem move76567 : moveTest 76567 = true := by kernel_check_true
private theorem target76567 : target (flat 76567) = 29069 := of_decide_eq_true (by kernel_check_true)

private theorem move76568 : moveTest 76568 = true := by kernel_check_true
private theorem target76568 : target (flat 76568) = 29152 := of_decide_eq_true (by kernel_check_true)

private theorem move76569 : moveTest 76569 = true := by kernel_check_true
private theorem target76569 : target (flat 76569) = 29136 := of_decide_eq_true (by kernel_check_true)

private theorem move76570 : moveTest 76570 = true := by kernel_check_true
private theorem target76570 : target (flat 76570) = 29107 := of_decide_eq_true (by kernel_check_true)

private theorem move76571 : moveTest 76571 = true := by kernel_check_true
private theorem target76571 : target (flat 76571) = 29068 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 76556 ≤ a) (hi : a < 76572) :
    CheckedAddress a := by
  have choice : a = 76556 ∨ a = 76557 ∨ a = 76558 ∨ a = 76559 ∨ a = 76560 ∨ a = 76561 ∨ a = 76562 ∨ a = 76563 ∨ a = 76564 ∨ a = 76565 ∨ a = 76566 ∨ a = 76567 ∨ a = 76568 ∨ a = 76569 ∨ a = 76570 ∨ a = 76571 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76556]
    exact ⟨move76556, price29109⟩
  · unfold CheckedAddress
    rw [target76557]
    exact ⟨move76557, price29180⟩
  · unfold CheckedAddress
    rw [target76558]
    exact ⟨move76558, price29177⟩
  · unfold CheckedAddress
    rw [target76559]
    exact ⟨move76559, price29133⟩
  · unfold CheckedAddress
    rw [target76560]
    exact ⟨move76560, price29139⟩
  · unfold CheckedAddress
    rw [target76561]
    exact ⟨move76561, price29182⟩
  · unfold CheckedAddress
    rw [target76562]
    exact ⟨move76562, price29137⟩
  · unfold CheckedAddress
    rw [target76563]
    exact ⟨move76563, price29178⟩
  · unfold CheckedAddress
    rw [target76564]
    exact ⟨move76564, price29114⟩
  · unfold CheckedAddress
    rw [target76565]
    exact ⟨move76565, price29115⟩
  · unfold CheckedAddress
    rw [target76566]
    exact ⟨move76566, price29108⟩
  · unfold CheckedAddress
    rw [target76567]
    exact ⟨move76567, price29069⟩
  · unfold CheckedAddress
    rw [target76568]
    exact ⟨move76568, price29152⟩
  · unfold CheckedAddress
    rw [target76569]
    exact ⟨move76569, price29136⟩
  · unfold CheckedAddress
    rw [target76570]
    exact ⟨move76570, price29107⟩
  · unfold CheckedAddress
    rw [target76571]
    exact ⟨move76571, price29068⟩

private theorem move76572 : moveTest 76572 = true := by kernel_check_true
private theorem target76572 : target (flat 76572) = 29105 := of_decide_eq_true (by kernel_check_true)

private theorem move76573 : moveTest 76573 = true := by kernel_check_true
private theorem target76573 : target (flat 76573) = 29151 := of_decide_eq_true (by kernel_check_true)

private theorem move76574 : moveTest 76574 = true := by kernel_check_true
private theorem target76574 : target (flat 76574) = 29176 := of_decide_eq_true (by kernel_check_true)

private theorem move76575 : moveTest 76575 = true := by kernel_check_true
private theorem target76575 : target (flat 76575) = 29135 := of_decide_eq_true (by kernel_check_true)

private theorem move76576 : moveTest 76576 = true := by kernel_check_true
private theorem target76576 : target (flat 76576) = 29174 := of_decide_eq_true (by kernel_check_true)

private theorem move76577 : moveTest 76577 = true := by kernel_check_true
private theorem target76577 : target (flat 76577) = 29175 := of_decide_eq_true (by kernel_check_true)

private theorem move76578 : moveTest 76578 = true := by kernel_check_true
private theorem target76578 : target (flat 76578) = 29134 := of_decide_eq_true (by kernel_check_true)

private theorem move76579 : moveTest 76579 = true := by kernel_check_true
private theorem target76579 : target (flat 76579) = 29172 := of_decide_eq_true (by kernel_check_true)

private theorem move76580 : moveTest 76580 = true := by kernel_check_true
private theorem target76580 : target (flat 76580) = 29113 := of_decide_eq_true (by kernel_check_true)

private theorem move76581 : moveTest 76581 = true := by kernel_check_true
private theorem target76581 : target (flat 76581) = 29071 := of_decide_eq_true (by kernel_check_true)

private theorem move76582 : moveTest 76582 = true := by kernel_check_true
private theorem target76582 : target (flat 76582) = 29141 := of_decide_eq_true (by kernel_check_true)

private theorem move76583 : moveTest 76583 = true := by kernel_check_true
private theorem target76583 : target (flat 76583) = 29112 := of_decide_eq_true (by kernel_check_true)

private theorem move76584 : moveTest 76584 = true := by kernel_check_true
private theorem target76584 : target (flat 76584) = 29070 := of_decide_eq_true (by kernel_check_true)

private theorem move76585 : moveTest 76585 = true := by kernel_check_true
private theorem target76585 : target (flat 76585) = 29110 := of_decide_eq_true (by kernel_check_true)

private theorem move76586 : moveTest 76586 = true := by kernel_check_true
private theorem target76586 : target (flat 76586) = 29140 := of_decide_eq_true (by kernel_check_true)

private theorem move76587 : moveTest 76587 = true := by kernel_check_true
private theorem target76587 : target (flat 76587) = 29181 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 76572 ≤ a) (hi : a < 76588) :
    CheckedAddress a := by
  have choice : a = 76572 ∨ a = 76573 ∨ a = 76574 ∨ a = 76575 ∨ a = 76576 ∨ a = 76577 ∨ a = 76578 ∨ a = 76579 ∨ a = 76580 ∨ a = 76581 ∨ a = 76582 ∨ a = 76583 ∨ a = 76584 ∨ a = 76585 ∨ a = 76586 ∨ a = 76587 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76572]
    exact ⟨move76572, price29105⟩
  · unfold CheckedAddress
    rw [target76573]
    exact ⟨move76573, price29151⟩
  · unfold CheckedAddress
    rw [target76574]
    exact ⟨move76574, price29176⟩
  · unfold CheckedAddress
    rw [target76575]
    exact ⟨move76575, price29135⟩
  · unfold CheckedAddress
    rw [target76576]
    exact ⟨move76576, price29174⟩
  · unfold CheckedAddress
    rw [target76577]
    exact ⟨move76577, price29175⟩
  · unfold CheckedAddress
    rw [target76578]
    exact ⟨move76578, price29134⟩
  · unfold CheckedAddress
    rw [target76579]
    exact ⟨move76579, price29172⟩
  · unfold CheckedAddress
    rw [target76580]
    exact ⟨move76580, price29113⟩
  · unfold CheckedAddress
    rw [target76581]
    exact ⟨move76581, price29071⟩
  · unfold CheckedAddress
    rw [target76582]
    exact ⟨move76582, price29141⟩
  · unfold CheckedAddress
    rw [target76583]
    exact ⟨move76583, price29112⟩
  · unfold CheckedAddress
    rw [target76584]
    exact ⟨move76584, price29070⟩
  · unfold CheckedAddress
    rw [target76585]
    exact ⟨move76585, price29110⟩
  · unfold CheckedAddress
    rw [target76586]
    exact ⟨move76586, price29140⟩
  · unfold CheckedAddress
    rw [target76587]
    exact ⟨move76587, price29181⟩

end Levine.RankThreeLowCharts.Chart476
