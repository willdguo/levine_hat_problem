import Levine.RankThreeLowCharts.Chart265SharedShards.Input
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup000

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move55517 : moveTest 55517 = true := by kernel_check_true
private theorem target55517 : target (flat 55517) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55518 : moveTest 55518 = true := by kernel_check_true
private theorem target55518 : target (flat 55518) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55519 : moveTest 55519 = true := by kernel_check_true
private theorem target55519 : target (flat 55519) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55520 : moveTest 55520 = true := by kernel_check_true
private theorem target55520 : target (flat 55520) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55521 : moveTest 55521 = true := by kernel_check_true
private theorem target55521 : target (flat 55521) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55522 : moveTest 55522 = true := by kernel_check_true
private theorem target55522 : target (flat 55522) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55523 : moveTest 55523 = true := by kernel_check_true
private theorem target55523 : target (flat 55523) = 18299 := of_decide_eq_true (by kernel_check_true)

private theorem move55524 : moveTest 55524 = true := by kernel_check_true
private theorem target55524 : target (flat 55524) = 18281 := of_decide_eq_true (by kernel_check_true)

private theorem move55525 : moveTest 55525 = true := by kernel_check_true
private theorem target55525 : target (flat 55525) = 18298 := of_decide_eq_true (by kernel_check_true)

private theorem move55526 : moveTest 55526 = true := by kernel_check_true
private theorem target55526 : target (flat 55526) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55527 : moveTest 55527 = true := by kernel_check_true
private theorem target55527 : target (flat 55527) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55528 : moveTest 55528 = true := by kernel_check_true
private theorem target55528 : target (flat 55528) = 18313 := of_decide_eq_true (by kernel_check_true)

private theorem move55529 : moveTest 55529 = true := by kernel_check_true
private theorem target55529 : target (flat 55529) = 18308 := of_decide_eq_true (by kernel_check_true)

private theorem move55530 : moveTest 55530 = true := by kernel_check_true
private theorem target55530 : target (flat 55530) = 18287 := of_decide_eq_true (by kernel_check_true)

private theorem move55531 : moveTest 55531 = true := by kernel_check_true
private theorem target55531 : target (flat 55531) = 18294 := of_decide_eq_true (by kernel_check_true)

private theorem move55532 : moveTest 55532 = true := by kernel_check_true
private theorem target55532 : target (flat 55532) = 18306 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 55517 ≤ a) (hi : a < 55533) :
    CheckedAddress a := by
  have choice : a = 55517 ∨ a = 55518 ∨ a = 55519 ∨ a = 55520 ∨ a = 55521 ∨ a = 55522 ∨ a = 55523 ∨ a = 55524 ∨ a = 55525 ∨ a = 55526 ∨ a = 55527 ∨ a = 55528 ∨ a = 55529 ∨ a = 55530 ∨ a = 55531 ∨ a = 55532 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55517]
    exact ⟨move55517, price18281⟩
  · unfold CheckedAddress
    rw [target55518]
    exact ⟨move55518, price18287⟩
  · unfold CheckedAddress
    rw [target55519]
    exact ⟨move55519, price18313⟩
  · unfold CheckedAddress
    rw [target55520]
    exact ⟨move55520, price18279⟩
  · unfold CheckedAddress
    rw [target55521]
    exact ⟨move55521, price18299⟩
  · unfold CheckedAddress
    rw [target55522]
    exact ⟨move55522, price18298⟩
  · unfold CheckedAddress
    rw [target55523]
    exact ⟨move55523, price18299⟩
  · unfold CheckedAddress
    rw [target55524]
    exact ⟨move55524, price18281⟩
  · unfold CheckedAddress
    rw [target55525]
    exact ⟨move55525, price18298⟩
  · unfold CheckedAddress
    rw [target55526]
    exact ⟨move55526, price18294⟩
  · unfold CheckedAddress
    rw [target55527]
    exact ⟨move55527, price18291⟩
  · unfold CheckedAddress
    rw [target55528]
    exact ⟨move55528, price18313⟩
  · unfold CheckedAddress
    rw [target55529]
    exact ⟨move55529, price18308⟩
  · unfold CheckedAddress
    rw [target55530]
    exact ⟨move55530, price18287⟩
  · unfold CheckedAddress
    rw [target55531]
    exact ⟨move55531, price18294⟩
  · unfold CheckedAddress
    rw [target55532]
    exact ⟨move55532, price18306⟩

private theorem move55533 : moveTest 55533 = true := by kernel_check_true
private theorem target55533 : target (flat 55533) = 18303 := of_decide_eq_true (by kernel_check_true)

private theorem move55534 : moveTest 55534 = true := by kernel_check_true
private theorem target55534 : target (flat 55534) = 18279 := of_decide_eq_true (by kernel_check_true)

private theorem move55535 : moveTest 55535 = true := by kernel_check_true
private theorem target55535 : target (flat 55535) = 18291 := of_decide_eq_true (by kernel_check_true)

private theorem move55536 : moveTest 55536 = true := by kernel_check_true
private theorem target55536 : target (flat 55536) = 18296 := of_decide_eq_true (by kernel_check_true)

private theorem move55537 : moveTest 55537 = true := by kernel_check_true
private theorem target55537 : target (flat 55537) = 18301 := of_decide_eq_true (by kernel_check_true)

private theorem move55538 : moveTest 55538 = true := by kernel_check_true
private theorem target55538 : target (flat 55538) = 18270 := of_decide_eq_true (by kernel_check_true)

private theorem move55539 : moveTest 55539 = true := by kernel_check_true
private theorem target55539 : target (flat 55539) = 18264 := of_decide_eq_true (by kernel_check_true)

private theorem move55540 : moveTest 55540 = true := by kernel_check_true
private theorem target55540 : target (flat 55540) = 18309 := of_decide_eq_true (by kernel_check_true)

private theorem move55541 : moveTest 55541 = true := by kernel_check_true
private theorem target55541 : target (flat 55541) = 18290 := of_decide_eq_true (by kernel_check_true)

private theorem move55542 : moveTest 55542 = true := by kernel_check_true
private theorem target55542 : target (flat 55542) = 18297 := of_decide_eq_true (by kernel_check_true)

private theorem move55543 : moveTest 55543 = true := by kernel_check_true
private theorem target55543 : target (flat 55543) = 18292 := of_decide_eq_true (by kernel_check_true)

private theorem move55544 : moveTest 55544 = true := by kernel_check_true
private theorem target55544 : target (flat 55544) = 18309 := of_decide_eq_true (by kernel_check_true)

private theorem move55545 : moveTest 55545 = true := by kernel_check_true
private theorem target55545 : target (flat 55545) = 18264 := of_decide_eq_true (by kernel_check_true)

private theorem move55546 : moveTest 55546 = true := by kernel_check_true
private theorem target55546 : target (flat 55546) = 18270 := of_decide_eq_true (by kernel_check_true)

private theorem move55547 : moveTest 55547 = true := by kernel_check_true
private theorem target55547 : target (flat 55547) = 18301 := of_decide_eq_true (by kernel_check_true)

private theorem move55548 : moveTest 55548 = true := by kernel_check_true
private theorem target55548 : target (flat 55548) = 18292 := of_decide_eq_true (by kernel_check_true)

theorem moves21 (a : ℕ) (lo : 55533 ≤ a) (hi : a < 55549) :
    CheckedAddress a := by
  have choice : a = 55533 ∨ a = 55534 ∨ a = 55535 ∨ a = 55536 ∨ a = 55537 ∨ a = 55538 ∨ a = 55539 ∨ a = 55540 ∨ a = 55541 ∨ a = 55542 ∨ a = 55543 ∨ a = 55544 ∨ a = 55545 ∨ a = 55546 ∨ a = 55547 ∨ a = 55548 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55533]
    exact ⟨move55533, price18303⟩
  · unfold CheckedAddress
    rw [target55534]
    exact ⟨move55534, price18279⟩
  · unfold CheckedAddress
    rw [target55535]
    exact ⟨move55535, price18291⟩
  · unfold CheckedAddress
    rw [target55536]
    exact ⟨move55536, price18296⟩
  · unfold CheckedAddress
    rw [target55537]
    exact ⟨move55537, price18301⟩
  · unfold CheckedAddress
    rw [target55538]
    exact ⟨move55538, price18270⟩
  · unfold CheckedAddress
    rw [target55539]
    exact ⟨move55539, price18264⟩
  · unfold CheckedAddress
    rw [target55540]
    exact ⟨move55540, price18309⟩
  · unfold CheckedAddress
    rw [target55541]
    exact ⟨move55541, price18290⟩
  · unfold CheckedAddress
    rw [target55542]
    exact ⟨move55542, price18297⟩
  · unfold CheckedAddress
    rw [target55543]
    exact ⟨move55543, price18292⟩
  · unfold CheckedAddress
    rw [target55544]
    exact ⟨move55544, price18309⟩
  · unfold CheckedAddress
    rw [target55545]
    exact ⟨move55545, price18264⟩
  · unfold CheckedAddress
    rw [target55546]
    exact ⟨move55546, price18270⟩
  · unfold CheckedAddress
    rw [target55547]
    exact ⟨move55547, price18301⟩
  · unfold CheckedAddress
    rw [target55548]
    exact ⟨move55548, price18292⟩

private theorem move55549 : moveTest 55549 = true := by kernel_check_true
private theorem target55549 : target (flat 55549) = 18290 := of_decide_eq_true (by kernel_check_true)

private theorem move55550 : moveTest 55550 = true := by kernel_check_true
private theorem target55550 : target (flat 55550) = 18297 := of_decide_eq_true (by kernel_check_true)

private theorem move55551 : moveTest 55551 = true := by kernel_check_true
private theorem target55551 : target (flat 55551) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55552 : moveTest 55552 = true := by kernel_check_true
private theorem target55552 : target (flat 55552) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55553 : moveTest 55553 = true := by kernel_check_true
private theorem target55553 : target (flat 55553) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55554 : moveTest 55554 = true := by kernel_check_true
private theorem target55554 : target (flat 55554) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55555 : moveTest 55555 = true := by kernel_check_true
private theorem target55555 : target (flat 55555) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55556 : moveTest 55556 = true := by kernel_check_true
private theorem target55556 : target (flat 55556) = 18262 := of_decide_eq_true (by kernel_check_true)

private theorem move55557 : moveTest 55557 = true := by kernel_check_true
private theorem target55557 : target (flat 55557) = 18262 := of_decide_eq_true (by kernel_check_true)

private theorem move55558 : moveTest 55558 = true := by kernel_check_true
private theorem target55558 : target (flat 55558) = 18284 := of_decide_eq_true (by kernel_check_true)

private theorem move55559 : moveTest 55559 = true := by kernel_check_true
private theorem target55559 : target (flat 55559) = 18268 := of_decide_eq_true (by kernel_check_true)

private theorem move55560 : moveTest 55560 = true := by kernel_check_true
private theorem target55560 : target (flat 55560) = 18273 := of_decide_eq_true (by kernel_check_true)

private theorem move55561 : moveTest 55561 = true := by kernel_check_true
private theorem target55561 : target (flat 55561) = 18276 := of_decide_eq_true (by kernel_check_true)

private theorem move55562 : moveTest 55562 = true := by kernel_check_true
private theorem target55562 : target (flat 55562) = 18267 := of_decide_eq_true (by kernel_check_true)

private theorem move55563 : moveTest 55563 = true := by kernel_check_true
private theorem target55563 : target (flat 55563) = 18256 := of_decide_eq_true (by kernel_check_true)

private theorem move55564 : moveTest 55564 = true := by kernel_check_true
private theorem target55564 : target (flat 55564) = 18261 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 55549 ≤ a) (hi : a < 55565) :
    CheckedAddress a := by
  have choice : a = 55549 ∨ a = 55550 ∨ a = 55551 ∨ a = 55552 ∨ a = 55553 ∨ a = 55554 ∨ a = 55555 ∨ a = 55556 ∨ a = 55557 ∨ a = 55558 ∨ a = 55559 ∨ a = 55560 ∨ a = 55561 ∨ a = 55562 ∨ a = 55563 ∨ a = 55564 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55549]
    exact ⟨move55549, price18290⟩
  · unfold CheckedAddress
    rw [target55550]
    exact ⟨move55550, price18297⟩
  · unfold CheckedAddress
    rw [target55551]
    exact ⟨move55551, price18277⟩
  · unfold CheckedAddress
    rw [target55552]
    exact ⟨move55552, price18275⟩
  · unfold CheckedAddress
    rw [target55553]
    exact ⟨move55553, price18269⟩
  · unfold CheckedAddress
    rw [target55554]
    exact ⟨move55554, price18266⟩
  · unfold CheckedAddress
    rw [target55555]
    exact ⟨move55555, price18272⟩
  · unfold CheckedAddress
    rw [target55556]
    exact ⟨move55556, price18262⟩
  · unfold CheckedAddress
    rw [target55557]
    exact ⟨move55557, price18262⟩
  · unfold CheckedAddress
    rw [target55558]
    exact ⟨move55558, price18284⟩
  · unfold CheckedAddress
    rw [target55559]
    exact ⟨move55559, price18268⟩
  · unfold CheckedAddress
    rw [target55560]
    exact ⟨move55560, price18273⟩
  · unfold CheckedAddress
    rw [target55561]
    exact ⟨move55561, price18276⟩
  · unfold CheckedAddress
    rw [target55562]
    exact ⟨move55562, price18267⟩
  · unfold CheckedAddress
    rw [target55563]
    exact ⟨move55563, price18256⟩
  · unfold CheckedAddress
    rw [target55564]
    exact ⟨move55564, price18261⟩

private theorem move55565 : moveTest 55565 = true := by kernel_check_true
private theorem target55565 : target (flat 55565) = 18260 := of_decide_eq_true (by kernel_check_true)

private theorem move55566 : moveTest 55566 = true := by kernel_check_true
private theorem target55566 : target (flat 55566) = 18278 := of_decide_eq_true (by kernel_check_true)

private theorem move55567 : moveTest 55567 = true := by kernel_check_true
private theorem target55567 : target (flat 55567) = 18285 := of_decide_eq_true (by kernel_check_true)

private theorem move55568 : moveTest 55568 = true := by kernel_check_true
private theorem target55568 : target (flat 55568) = 18282 := of_decide_eq_true (by kernel_check_true)

private theorem move55569 : moveTest 55569 = true := by kernel_check_true
private theorem target55569 : target (flat 55569) = 18278 := of_decide_eq_true (by kernel_check_true)

private theorem move55570 : moveTest 55570 = true := by kernel_check_true
private theorem target55570 : target (flat 55570) = 18258 := of_decide_eq_true (by kernel_check_true)

private theorem move55571 : moveTest 55571 = true := by kernel_check_true
private theorem target55571 : target (flat 55571) = 18259 := of_decide_eq_true (by kernel_check_true)

private theorem move55572 : moveTest 55572 = true := by kernel_check_true
private theorem target55572 : target (flat 55572) = 18256 := of_decide_eq_true (by kernel_check_true)

private theorem move55573 : moveTest 55573 = true := by kernel_check_true
private theorem target55573 : target (flat 55573) = 18285 := of_decide_eq_true (by kernel_check_true)

private theorem move55574 : moveTest 55574 = true := by kernel_check_true
private theorem target55574 : target (flat 55574) = 18259 := of_decide_eq_true (by kernel_check_true)

private theorem move55575 : moveTest 55575 = true := by kernel_check_true
private theorem target55575 : target (flat 55575) = 18257 := of_decide_eq_true (by kernel_check_true)

private theorem move55576 : moveTest 55576 = true := by kernel_check_true
private theorem target55576 : target (flat 55576) = 18261 := of_decide_eq_true (by kernel_check_true)

private theorem move55577 : moveTest 55577 = true := by kernel_check_true
private theorem target55577 : target (flat 55577) = 18282 := of_decide_eq_true (by kernel_check_true)

private theorem move55578 : moveTest 55578 = true := by kernel_check_true
private theorem target55578 : target (flat 55578) = 18276 := of_decide_eq_true (by kernel_check_true)

private theorem move55579 : moveTest 55579 = true := by kernel_check_true
private theorem target55579 : target (flat 55579) = 18267 := of_decide_eq_true (by kernel_check_true)

private theorem move55580 : moveTest 55580 = true := by kernel_check_true
private theorem target55580 : target (flat 55580) = 18268 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 55565 ≤ a) (hi : a < 55581) :
    CheckedAddress a := by
  have choice : a = 55565 ∨ a = 55566 ∨ a = 55567 ∨ a = 55568 ∨ a = 55569 ∨ a = 55570 ∨ a = 55571 ∨ a = 55572 ∨ a = 55573 ∨ a = 55574 ∨ a = 55575 ∨ a = 55576 ∨ a = 55577 ∨ a = 55578 ∨ a = 55579 ∨ a = 55580 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55565]
    exact ⟨move55565, price18260⟩
  · unfold CheckedAddress
    rw [target55566]
    exact ⟨move55566, price18278⟩
  · unfold CheckedAddress
    rw [target55567]
    exact ⟨move55567, price18285⟩
  · unfold CheckedAddress
    rw [target55568]
    exact ⟨move55568, price18282⟩
  · unfold CheckedAddress
    rw [target55569]
    exact ⟨move55569, price18278⟩
  · unfold CheckedAddress
    rw [target55570]
    exact ⟨move55570, price18258⟩
  · unfold CheckedAddress
    rw [target55571]
    exact ⟨move55571, price18259⟩
  · unfold CheckedAddress
    rw [target55572]
    exact ⟨move55572, price18256⟩
  · unfold CheckedAddress
    rw [target55573]
    exact ⟨move55573, price18285⟩
  · unfold CheckedAddress
    rw [target55574]
    exact ⟨move55574, price18259⟩
  · unfold CheckedAddress
    rw [target55575]
    exact ⟨move55575, price18257⟩
  · unfold CheckedAddress
    rw [target55576]
    exact ⟨move55576, price18261⟩
  · unfold CheckedAddress
    rw [target55577]
    exact ⟨move55577, price18282⟩
  · unfold CheckedAddress
    rw [target55578]
    exact ⟨move55578, price18276⟩
  · unfold CheckedAddress
    rw [target55579]
    exact ⟨move55579, price18267⟩
  · unfold CheckedAddress
    rw [target55580]
    exact ⟨move55580, price18268⟩

end Levine.RankThreeLowCharts.Chart265
