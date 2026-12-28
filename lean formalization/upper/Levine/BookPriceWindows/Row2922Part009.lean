import Levine.BookPairClassNumbers.Part056
import Levine.BookPairPriceData.Part056
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false


private theorem join_windows {n : Nat} {a : Fin 3} {b : Int} {L : PriceSearch.PriceLedger}
    {step j : Nat}
    (x : Projected.window n a b L step (2*j) = true)
    (y : Projected.window n a b L step (2*j+1) = true) :
    Projected.window n a b L (2*step) j = true := by
  simp only [Projected.window, List.all_eq_true, List.mem_range] at x y ⊢
  intro i hi
  by_cases h : i < step
  · rw [show 2*step*j = step*(2*j) by rw [Nat.mul_comm 2 step, Nat.mul_assoc]]
    exact x i h
  · rw [show 2*step*j+i = step*(2*j+1)+(i-step) by
          rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm step 2]
          omega]
    exact y (i-step) (by omega)


private theorem batch2922Part009_initial : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 0 = true := rfl
private theorem batch2922Part009_window0_piece1512 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1512=true := by kernel_check_true
private theorem batch2922Part009_window0_piece1513 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1513=true := by kernel_check_true
private theorem batch2922Part009_window0_piece1514 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1514=true := by kernel_check_true
private theorem batch2922Part009_window0_piece1515 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1515=true := by kernel_check_true
private theorem batch2922Part009_window0 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 = true :=
  (join_windows (step := 48) (j := 378) (join_windows (step := 24) (j := 756) batch2922Part009_window0_piece1512 batch2922Part009_window0_piece1513) (join_windows (step := 24) (j := 757) batch2922Part009_window0_piece1514 batch2922Part009_window0_piece1515))
private theorem batch2922Part009_through0 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 1 = true := Projected.grow batch2922Part009_initial batch2922Part009_window0
private theorem batch2922Part009_window1_piece1516 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1516=true := by kernel_check_true
private theorem batch2922Part009_window1_piece1517 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1517=true := by kernel_check_true
private theorem batch2922Part009_window1_piece1518 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1518=true := by kernel_check_true
private theorem batch2922Part009_window1_piece1519 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1519=true := by kernel_check_true
private theorem batch2922Part009_window1 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 379 = true :=
  (join_windows (step := 48) (j := 379) (join_windows (step := 24) (j := 758) batch2922Part009_window1_piece1516 batch2922Part009_window1_piece1517) (join_windows (step := 24) (j := 759) batch2922Part009_window1_piece1518 batch2922Part009_window1_piece1519))
private theorem batch2922Part009_through1 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 2 = true := Projected.grow batch2922Part009_through0 batch2922Part009_window1
private theorem batch2922Part009_window2_piece1520 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1520=true := by kernel_check_true
private theorem batch2922Part009_window2_piece1521 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1521=true := by kernel_check_true
private theorem batch2922Part009_window2_piece1522 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1522=true := by kernel_check_true
private theorem batch2922Part009_window2_piece1523 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1523=true := by kernel_check_true
private theorem batch2922Part009_window2 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 380 = true :=
  (join_windows (step := 48) (j := 380) (join_windows (step := 24) (j := 760) batch2922Part009_window2_piece1520 batch2922Part009_window2_piece1521) (join_windows (step := 24) (j := 761) batch2922Part009_window2_piece1522 batch2922Part009_window2_piece1523))
private theorem batch2922Part009_through2 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 3 = true := Projected.grow batch2922Part009_through1 batch2922Part009_window2
private theorem batch2922Part009_window3_piece1524 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1524=true := by kernel_check_true
private theorem batch2922Part009_window3_piece1525 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1525=true := by kernel_check_true
private theorem batch2922Part009_window3_piece1526 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1526=true := by kernel_check_true
private theorem batch2922Part009_window3_piece1527 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1527=true := by kernel_check_true
private theorem batch2922Part009_window3 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 381 = true :=
  (join_windows (step := 48) (j := 381) (join_windows (step := 24) (j := 762) batch2922Part009_window3_piece1524 batch2922Part009_window3_piece1525) (join_windows (step := 24) (j := 763) batch2922Part009_window3_piece1526 batch2922Part009_window3_piece1527))
private theorem batch2922Part009_through3 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 4 = true := Projected.grow batch2922Part009_through2 batch2922Part009_window3
private theorem batch2922Part009_window4_piece1528 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1528=true := by kernel_check_true
private theorem batch2922Part009_window4_piece1529 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1529=true := by kernel_check_true
private theorem batch2922Part009_window4_piece1530 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1530=true := by kernel_check_true
private theorem batch2922Part009_window4_piece1531 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1531=true := by kernel_check_true
private theorem batch2922Part009_window4 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 382 = true :=
  (join_windows (step := 48) (j := 382) (join_windows (step := 24) (j := 764) batch2922Part009_window4_piece1528 batch2922Part009_window4_piece1529) (join_windows (step := 24) (j := 765) batch2922Part009_window4_piece1530 batch2922Part009_window4_piece1531))
private theorem batch2922Part009_through4 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 5 = true := Projected.grow batch2922Part009_through3 batch2922Part009_window4
private theorem batch2922Part009_window5_piece1532 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1532=true := by kernel_check_true
private theorem batch2922Part009_window5_piece1533 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1533=true := by kernel_check_true
private theorem batch2922Part009_window5_piece1534 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1534=true := by kernel_check_true
private theorem batch2922Part009_window5_piece1535 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1535=true := by kernel_check_true
private theorem batch2922Part009_window5 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 383 = true :=
  (join_windows (step := 48) (j := 383) (join_windows (step := 24) (j := 766) batch2922Part009_window5_piece1532 batch2922Part009_window5_piece1533) (join_windows (step := 24) (j := 767) batch2922Part009_window5_piece1534 batch2922Part009_window5_piece1535))
private theorem batch2922Part009_through5 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 6 = true := Projected.grow batch2922Part009_through4 batch2922Part009_window5
private theorem batch2922Part009_window6_piece1536 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1536=true := by kernel_check_true
private theorem batch2922Part009_window6_piece1537 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1537=true := by kernel_check_true
private theorem batch2922Part009_window6_piece1538 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1538=true := by kernel_check_true
private theorem batch2922Part009_window6_piece1539 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1539=true := by kernel_check_true
private theorem batch2922Part009_window6 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 384 = true :=
  (join_windows (step := 48) (j := 384) (join_windows (step := 24) (j := 768) batch2922Part009_window6_piece1536 batch2922Part009_window6_piece1537) (join_windows (step := 24) (j := 769) batch2922Part009_window6_piece1538 batch2922Part009_window6_piece1539))
private theorem batch2922Part009_through6 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 7 = true := Projected.grow batch2922Part009_through5 batch2922Part009_window6
private theorem batch2922Part009_window7_piece1540 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1540=true := by kernel_check_true
private theorem batch2922Part009_window7_piece1541 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1541=true := by kernel_check_true
private theorem batch2922Part009_window7_piece1542 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1542=true := by kernel_check_true
private theorem batch2922Part009_window7_piece1543 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1543=true := by kernel_check_true
private theorem batch2922Part009_window7 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 385 = true :=
  (join_windows (step := 48) (j := 385) (join_windows (step := 24) (j := 770) batch2922Part009_window7_piece1540 batch2922Part009_window7_piece1541) (join_windows (step := 24) (j := 771) batch2922Part009_window7_piece1542 batch2922Part009_window7_piece1543))
private theorem batch2922Part009_through7 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 8 = true := Projected.grow batch2922Part009_through6 batch2922Part009_window7
private theorem batch2922Part009_window8_piece1544 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1544=true := by kernel_check_true
private theorem batch2922Part009_window8_piece1545 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1545=true := by kernel_check_true
private theorem batch2922Part009_window8_piece1546 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1546=true := by kernel_check_true
private theorem batch2922Part009_window8_piece1547 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1547=true := by kernel_check_true
private theorem batch2922Part009_window8 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 386 = true :=
  (join_windows (step := 48) (j := 386) (join_windows (step := 24) (j := 772) batch2922Part009_window8_piece1544 batch2922Part009_window8_piece1545) (join_windows (step := 24) (j := 773) batch2922Part009_window8_piece1546 batch2922Part009_window8_piece1547))
private theorem batch2922Part009_through8 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 9 = true := Projected.grow batch2922Part009_through7 batch2922Part009_window8
private theorem batch2922Part009_window9_piece1548 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1548=true := by kernel_check_true
private theorem batch2922Part009_window9_piece1549 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1549=true := by kernel_check_true
private theorem batch2922Part009_window9_piece1550 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1550=true := by kernel_check_true
private theorem batch2922Part009_window9_piece1551 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1551=true := by kernel_check_true
private theorem batch2922Part009_window9 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 387 = true :=
  (join_windows (step := 48) (j := 387) (join_windows (step := 24) (j := 774) batch2922Part009_window9_piece1548 batch2922Part009_window9_piece1549) (join_windows (step := 24) (j := 775) batch2922Part009_window9_piece1550 batch2922Part009_window9_piece1551))
private theorem batch2922Part009_through9 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 10 = true := Projected.grow batch2922Part009_through8 batch2922Part009_window9
private theorem batch2922Part009_window10_piece1552 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1552=true := by kernel_check_true
private theorem batch2922Part009_window10_piece1553 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1553=true := by kernel_check_true
private theorem batch2922Part009_window10_piece1554 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1554=true := by kernel_check_true
private theorem batch2922Part009_window10_piece1555 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1555=true := by kernel_check_true
private theorem batch2922Part009_window10 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 388 = true :=
  (join_windows (step := 48) (j := 388) (join_windows (step := 24) (j := 776) batch2922Part009_window10_piece1552 batch2922Part009_window10_piece1553) (join_windows (step := 24) (j := 777) batch2922Part009_window10_piece1554 batch2922Part009_window10_piece1555))
private theorem batch2922Part009_through10 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 11 = true := Projected.grow batch2922Part009_through9 batch2922Part009_window10
private theorem batch2922Part009_window11_piece1556 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1556=true := by kernel_check_true
private theorem batch2922Part009_window11_piece1557 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1557=true := by kernel_check_true
private theorem batch2922Part009_window11_piece1558 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1558=true := by kernel_check_true
private theorem batch2922Part009_window11_piece1559 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1559=true := by kernel_check_true
private theorem batch2922Part009_window11 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 389 = true :=
  (join_windows (step := 48) (j := 389) (join_windows (step := 24) (j := 778) batch2922Part009_window11_piece1556 batch2922Part009_window11_piece1557) (join_windows (step := 24) (j := 779) batch2922Part009_window11_piece1558 batch2922Part009_window11_piece1559))
private theorem batch2922Part009_through11 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 12 = true := Projected.grow batch2922Part009_through10 batch2922Part009_window11
private theorem batch2922Part009_window12_piece1560 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1560=true := by kernel_check_true
private theorem batch2922Part009_window12_piece1561 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1561=true := by kernel_check_true
private theorem batch2922Part009_window12_piece1562 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1562=true := by kernel_check_true
private theorem batch2922Part009_window12_piece1563 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1563=true := by kernel_check_true
private theorem batch2922Part009_window12 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 390 = true :=
  (join_windows (step := 48) (j := 390) (join_windows (step := 24) (j := 780) batch2922Part009_window12_piece1560 batch2922Part009_window12_piece1561) (join_windows (step := 24) (j := 781) batch2922Part009_window12_piece1562 batch2922Part009_window12_piece1563))
private theorem batch2922Part009_through12 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 13 = true := Projected.grow batch2922Part009_through11 batch2922Part009_window12
private theorem batch2922Part009_window13_piece1564 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1564=true := by kernel_check_true
private theorem batch2922Part009_window13_piece1565 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1565=true := by kernel_check_true
private theorem batch2922Part009_window13_piece1566 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1566=true := by kernel_check_true
private theorem batch2922Part009_window13_piece1567 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1567=true := by kernel_check_true
private theorem batch2922Part009_window13 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 391 = true :=
  (join_windows (step := 48) (j := 391) (join_windows (step := 24) (j := 782) batch2922Part009_window13_piece1564 batch2922Part009_window13_piece1565) (join_windows (step := 24) (j := 783) batch2922Part009_window13_piece1566 batch2922Part009_window13_piece1567))
private theorem batch2922Part009_through13 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 14 = true := Projected.grow batch2922Part009_through12 batch2922Part009_window13
private theorem batch2922Part009_window14_piece1568 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1568=true := by kernel_check_true
private theorem batch2922Part009_window14_piece1569 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1569=true := by kernel_check_true
private theorem batch2922Part009_window14_piece1570 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1570=true := by kernel_check_true
private theorem batch2922Part009_window14_piece1571 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1571=true := by kernel_check_true
private theorem batch2922Part009_window14 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 392 = true :=
  (join_windows (step := 48) (j := 392) (join_windows (step := 24) (j := 784) batch2922Part009_window14_piece1568 batch2922Part009_window14_piece1569) (join_windows (step := 24) (j := 785) batch2922Part009_window14_piece1570 batch2922Part009_window14_piece1571))
private theorem batch2922Part009_through14 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 15 = true := Projected.grow batch2922Part009_through13 batch2922Part009_window14
private theorem batch2922Part009_window15_piece1572 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1572=true := by kernel_check_true
private theorem batch2922Part009_window15_piece1573 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1573=true := by kernel_check_true
private theorem batch2922Part009_window15_piece1574 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1574=true := by kernel_check_true
private theorem batch2922Part009_window15_piece1575 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1575=true := by kernel_check_true
private theorem batch2922Part009_window15 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 393 = true :=
  (join_windows (step := 48) (j := 393) (join_windows (step := 24) (j := 786) batch2922Part009_window15_piece1572 batch2922Part009_window15_piece1573) (join_windows (step := 24) (j := 787) batch2922Part009_window15_piece1574 batch2922Part009_window15_piece1575))
private theorem batch2922Part009_through15 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 16 = true := Projected.grow batch2922Part009_through14 batch2922Part009_window15
private theorem batch2922Part009_window16_piece1576 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1576=true := by kernel_check_true
private theorem batch2922Part009_window16_piece1577 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1577=true := by kernel_check_true
private theorem batch2922Part009_window16_piece1578 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1578=true := by kernel_check_true
private theorem batch2922Part009_window16_piece1579 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1579=true := by kernel_check_true
private theorem batch2922Part009_window16 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 394 = true :=
  (join_windows (step := 48) (j := 394) (join_windows (step := 24) (j := 788) batch2922Part009_window16_piece1576 batch2922Part009_window16_piece1577) (join_windows (step := 24) (j := 789) batch2922Part009_window16_piece1578 batch2922Part009_window16_piece1579))
private theorem batch2922Part009_through16 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 17 = true := Projected.grow batch2922Part009_through15 batch2922Part009_window16
private theorem batch2922Part009_window17_piece1580 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1580=true := by kernel_check_true
private theorem batch2922Part009_window17_piece1581 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1581=true := by kernel_check_true
private theorem batch2922Part009_window17_piece1582 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1582=true := by kernel_check_true
private theorem batch2922Part009_window17_piece1583 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1583=true := by kernel_check_true
private theorem batch2922Part009_window17 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 395 = true :=
  (join_windows (step := 48) (j := 395) (join_windows (step := 24) (j := 790) batch2922Part009_window17_piece1580 batch2922Part009_window17_piece1581) (join_windows (step := 24) (j := 791) batch2922Part009_window17_piece1582 batch2922Part009_window17_piece1583))
private theorem batch2922Part009_through17 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 18 = true := Projected.grow batch2922Part009_through16 batch2922Part009_window17
private theorem batch2922Part009_window18_piece1584 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1584=true := by kernel_check_true
private theorem batch2922Part009_window18_piece1585 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1585=true := by kernel_check_true
private theorem batch2922Part009_window18_piece1586 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1586=true := by kernel_check_true
private theorem batch2922Part009_window18_piece1587 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1587=true := by kernel_check_true
private theorem batch2922Part009_window18 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 396 = true :=
  (join_windows (step := 48) (j := 396) (join_windows (step := 24) (j := 792) batch2922Part009_window18_piece1584 batch2922Part009_window18_piece1585) (join_windows (step := 24) (j := 793) batch2922Part009_window18_piece1586 batch2922Part009_window18_piece1587))
private theorem batch2922Part009_through18 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 19 = true := Projected.grow batch2922Part009_through17 batch2922Part009_window18
private theorem batch2922Part009_window19_piece1588 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1588=true := by kernel_check_true
private theorem batch2922Part009_window19_piece1589 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1589=true := by kernel_check_true
private theorem batch2922Part009_window19_piece1590 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1590=true := by kernel_check_true
private theorem batch2922Part009_window19_piece1591 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1591=true := by kernel_check_true
private theorem batch2922Part009_window19 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 397 = true :=
  (join_windows (step := 48) (j := 397) (join_windows (step := 24) (j := 794) batch2922Part009_window19_piece1588 batch2922Part009_window19_piece1589) (join_windows (step := 24) (j := 795) batch2922Part009_window19_piece1590 batch2922Part009_window19_piece1591))
private theorem batch2922Part009_through19 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 20 = true := Projected.grow batch2922Part009_through18 batch2922Part009_window19
private theorem batch2922Part009_window20_piece1592 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1592=true := by kernel_check_true
private theorem batch2922Part009_window20_piece1593 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1593=true := by kernel_check_true
private theorem batch2922Part009_window20_piece1594 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1594=true := by kernel_check_true
private theorem batch2922Part009_window20_piece1595 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1595=true := by kernel_check_true
private theorem batch2922Part009_window20 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 398 = true :=
  (join_windows (step := 48) (j := 398) (join_windows (step := 24) (j := 796) batch2922Part009_window20_piece1592 batch2922Part009_window20_piece1593) (join_windows (step := 24) (j := 797) batch2922Part009_window20_piece1594 batch2922Part009_window20_piece1595))
private theorem batch2922Part009_through20 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 21 = true := Projected.grow batch2922Part009_through19 batch2922Part009_window20
private theorem batch2922Part009_window21_piece1596 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1596=true := by kernel_check_true
private theorem batch2922Part009_window21_piece1597 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1597=true := by kernel_check_true
private theorem batch2922Part009_window21_piece1598 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1598=true := by kernel_check_true
private theorem batch2922Part009_window21_piece1599 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1599=true := by kernel_check_true
private theorem batch2922Part009_window21 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 399 = true :=
  (join_windows (step := 48) (j := 399) (join_windows (step := 24) (j := 798) batch2922Part009_window21_piece1596 batch2922Part009_window21_piece1597) (join_windows (step := 24) (j := 799) batch2922Part009_window21_piece1598 batch2922Part009_window21_piece1599))
private theorem batch2922Part009_through21 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 22 = true := Projected.grow batch2922Part009_through20 batch2922Part009_window21
private theorem batch2922Part009_window22_piece1600 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1600=true := by kernel_check_true
private theorem batch2922Part009_window22_piece1601 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1601=true := by kernel_check_true
private theorem batch2922Part009_window22_piece1602 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1602=true := by kernel_check_true
private theorem batch2922Part009_window22_piece1603 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1603=true := by kernel_check_true
private theorem batch2922Part009_window22 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 400 = true :=
  (join_windows (step := 48) (j := 400) (join_windows (step := 24) (j := 800) batch2922Part009_window22_piece1600 batch2922Part009_window22_piece1601) (join_windows (step := 24) (j := 801) batch2922Part009_window22_piece1602 batch2922Part009_window22_piece1603))
private theorem batch2922Part009_through22 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 23 = true := Projected.grow batch2922Part009_through21 batch2922Part009_window22
private theorem batch2922Part009_window23_piece1604 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1604=true := by kernel_check_true
private theorem batch2922Part009_window23_piece1605 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1605=true := by kernel_check_true
private theorem batch2922Part009_window23_piece1606 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1606=true := by kernel_check_true
private theorem batch2922Part009_window23_piece1607 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1607=true := by kernel_check_true
private theorem batch2922Part009_window23 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 401 = true :=
  (join_windows (step := 48) (j := 401) (join_windows (step := 24) (j := 802) batch2922Part009_window23_piece1604 batch2922Part009_window23_piece1605) (join_windows (step := 24) (j := 803) batch2922Part009_window23_piece1606 batch2922Part009_window23_piece1607))
private theorem batch2922Part009_through23 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 24 = true := Projected.grow batch2922Part009_through22 batch2922Part009_window23
private theorem batch2922Part009_window24_piece1608 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1608=true := by kernel_check_true
private theorem batch2922Part009_window24_piece1609 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1609=true := by kernel_check_true
private theorem batch2922Part009_window24_piece1610 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1610=true := by kernel_check_true
private theorem batch2922Part009_window24_piece1611 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1611=true := by kernel_check_true
private theorem batch2922Part009_window24 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 402 = true :=
  (join_windows (step := 48) (j := 402) (join_windows (step := 24) (j := 804) batch2922Part009_window24_piece1608 batch2922Part009_window24_piece1609) (join_windows (step := 24) (j := 805) batch2922Part009_window24_piece1610 batch2922Part009_window24_piece1611))
private theorem batch2922Part009_through24 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 25 = true := Projected.grow batch2922Part009_through23 batch2922Part009_window24
private theorem batch2922Part009_window25_piece1612 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1612=true := by kernel_check_true
private theorem batch2922Part009_window25_piece1613 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1613=true := by kernel_check_true
private theorem batch2922Part009_window25_piece1614 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1614=true := by kernel_check_true
private theorem batch2922Part009_window25_piece1615 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1615=true := by kernel_check_true
private theorem batch2922Part009_window25 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 403 = true :=
  (join_windows (step := 48) (j := 403) (join_windows (step := 24) (j := 806) batch2922Part009_window25_piece1612 batch2922Part009_window25_piece1613) (join_windows (step := 24) (j := 807) batch2922Part009_window25_piece1614 batch2922Part009_window25_piece1615))
private theorem batch2922Part009_through25 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 26 = true := Projected.grow batch2922Part009_through24 batch2922Part009_window25
private theorem batch2922Part009_window26_piece1616 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1616=true := by kernel_check_true
private theorem batch2922Part009_window26_piece1617 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1617=true := by kernel_check_true
private theorem batch2922Part009_window26_piece1618 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1618=true := by kernel_check_true
private theorem batch2922Part009_window26_piece1619 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1619=true := by kernel_check_true
private theorem batch2922Part009_window26 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 404 = true :=
  (join_windows (step := 48) (j := 404) (join_windows (step := 24) (j := 808) batch2922Part009_window26_piece1616 batch2922Part009_window26_piece1617) (join_windows (step := 24) (j := 809) batch2922Part009_window26_piece1618 batch2922Part009_window26_piece1619))
private theorem batch2922Part009_through26 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 27 = true := Projected.grow batch2922Part009_through25 batch2922Part009_window26
private theorem batch2922Part009_window27_piece1620 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1620=true := by kernel_check_true
private theorem batch2922Part009_window27_piece1621 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1621=true := by kernel_check_true
private theorem batch2922Part009_window27_piece1622 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1622=true := by kernel_check_true
private theorem batch2922Part009_window27_piece1623 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1623=true := by kernel_check_true
private theorem batch2922Part009_window27 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 405 = true :=
  (join_windows (step := 48) (j := 405) (join_windows (step := 24) (j := 810) batch2922Part009_window27_piece1620 batch2922Part009_window27_piece1621) (join_windows (step := 24) (j := 811) batch2922Part009_window27_piece1622 batch2922Part009_window27_piece1623))
private theorem batch2922Part009_through27 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 28 = true := Projected.grow batch2922Part009_through26 batch2922Part009_window27
private theorem batch2922Part009_window28_piece1624 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1624=true := by kernel_check_true
private theorem batch2922Part009_window28_piece1625 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1625=true := by kernel_check_true
private theorem batch2922Part009_window28_piece1626 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1626=true := by kernel_check_true
private theorem batch2922Part009_window28_piece1627 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1627=true := by kernel_check_true
private theorem batch2922Part009_window28 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 406 = true :=
  (join_windows (step := 48) (j := 406) (join_windows (step := 24) (j := 812) batch2922Part009_window28_piece1624 batch2922Part009_window28_piece1625) (join_windows (step := 24) (j := 813) batch2922Part009_window28_piece1626 batch2922Part009_window28_piece1627))
private theorem batch2922Part009_through28 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 29 = true := Projected.grow batch2922Part009_through27 batch2922Part009_window28
private theorem batch2922Part009_window29_piece1628 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1628=true := by kernel_check_true
private theorem batch2922Part009_window29_piece1629 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1629=true := by kernel_check_true
private theorem batch2922Part009_window29_piece1630 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1630=true := by kernel_check_true
private theorem batch2922Part009_window29_piece1631 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1631=true := by kernel_check_true
private theorem batch2922Part009_window29 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 407 = true :=
  (join_windows (step := 48) (j := 407) (join_windows (step := 24) (j := 814) batch2922Part009_window29_piece1628 batch2922Part009_window29_piece1629) (join_windows (step := 24) (j := 815) batch2922Part009_window29_piece1630 batch2922Part009_window29_piece1631))
private theorem batch2922Part009_through29 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 30 = true := Projected.grow batch2922Part009_through28 batch2922Part009_window29
private theorem batch2922Part009_window30_piece1632 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1632=true := by kernel_check_true
private theorem batch2922Part009_window30_piece1633 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1633=true := by kernel_check_true
private theorem batch2922Part009_window30_piece1634 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1634=true := by kernel_check_true
private theorem batch2922Part009_window30_piece1635 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1635=true := by kernel_check_true
private theorem batch2922Part009_window30 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 408 = true :=
  (join_windows (step := 48) (j := 408) (join_windows (step := 24) (j := 816) batch2922Part009_window30_piece1632 batch2922Part009_window30_piece1633) (join_windows (step := 24) (j := 817) batch2922Part009_window30_piece1634 batch2922Part009_window30_piece1635))
private theorem batch2922Part009_through30 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 31 = true := Projected.grow batch2922Part009_through29 batch2922Part009_window30
private theorem batch2922Part009_window31_piece1636 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1636=true := by kernel_check_true
private theorem batch2922Part009_window31_piece1637 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1637=true := by kernel_check_true
private theorem batch2922Part009_window31_piece1638 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1638=true := by kernel_check_true
private theorem batch2922Part009_window31_piece1639 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1639=true := by kernel_check_true
private theorem batch2922Part009_window31 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 409 = true :=
  (join_windows (step := 48) (j := 409) (join_windows (step := 24) (j := 818) batch2922Part009_window31_piece1636 batch2922Part009_window31_piece1637) (join_windows (step := 24) (j := 819) batch2922Part009_window31_piece1638 batch2922Part009_window31_piece1639))
private theorem batch2922Part009_through31 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 32 = true := Projected.grow batch2922Part009_through30 batch2922Part009_window31
private theorem batch2922Part009_window32_piece1640 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1640=true := by kernel_check_true
private theorem batch2922Part009_window32_piece1641 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1641=true := by kernel_check_true
private theorem batch2922Part009_window32_piece1642 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1642=true := by kernel_check_true
private theorem batch2922Part009_window32_piece1643 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1643=true := by kernel_check_true
private theorem batch2922Part009_window32 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 410 = true :=
  (join_windows (step := 48) (j := 410) (join_windows (step := 24) (j := 820) batch2922Part009_window32_piece1640 batch2922Part009_window32_piece1641) (join_windows (step := 24) (j := 821) batch2922Part009_window32_piece1642 batch2922Part009_window32_piece1643))
private theorem batch2922Part009_through32 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 33 = true := Projected.grow batch2922Part009_through31 batch2922Part009_window32
private theorem batch2922Part009_window33_piece1644 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1644=true := by kernel_check_true
private theorem batch2922Part009_window33_piece1645 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1645=true := by kernel_check_true
private theorem batch2922Part009_window33_piece1646 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1646=true := by kernel_check_true
private theorem batch2922Part009_window33_piece1647 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1647=true := by kernel_check_true
private theorem batch2922Part009_window33 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 411 = true :=
  (join_windows (step := 48) (j := 411) (join_windows (step := 24) (j := 822) batch2922Part009_window33_piece1644 batch2922Part009_window33_piece1645) (join_windows (step := 24) (j := 823) batch2922Part009_window33_piece1646 batch2922Part009_window33_piece1647))
private theorem batch2922Part009_through33 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 34 = true := Projected.grow batch2922Part009_through32 batch2922Part009_window33
private theorem batch2922Part009_window34_piece1648 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1648=true := by kernel_check_true
private theorem batch2922Part009_window34_piece1649 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1649=true := by kernel_check_true
private theorem batch2922Part009_window34_piece1650 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1650=true := by kernel_check_true
private theorem batch2922Part009_window34_piece1651 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1651=true := by kernel_check_true
private theorem batch2922Part009_window34 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 412 = true :=
  (join_windows (step := 48) (j := 412) (join_windows (step := 24) (j := 824) batch2922Part009_window34_piece1648 batch2922Part009_window34_piece1649) (join_windows (step := 24) (j := 825) batch2922Part009_window34_piece1650 batch2922Part009_window34_piece1651))
private theorem batch2922Part009_through34 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 35 = true := Projected.grow batch2922Part009_through33 batch2922Part009_window34
private theorem batch2922Part009_window35_piece1652 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1652=true := by kernel_check_true
private theorem batch2922Part009_window35_piece1653 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1653=true := by kernel_check_true
private theorem batch2922Part009_window35_piece1654 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1654=true := by kernel_check_true
private theorem batch2922Part009_window35_piece1655 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1655=true := by kernel_check_true
private theorem batch2922Part009_window35 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 413 = true :=
  (join_windows (step := 48) (j := 413) (join_windows (step := 24) (j := 826) batch2922Part009_window35_piece1652 batch2922Part009_window35_piece1653) (join_windows (step := 24) (j := 827) batch2922Part009_window35_piece1654 batch2922Part009_window35_piece1655))
private theorem batch2922Part009_through35 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 36 = true := Projected.grow batch2922Part009_through34 batch2922Part009_window35
private theorem batch2922Part009_window36_piece1656 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1656=true := by kernel_check_true
private theorem batch2922Part009_window36_piece1657 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1657=true := by kernel_check_true
private theorem batch2922Part009_window36_piece1658 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1658=true := by kernel_check_true
private theorem batch2922Part009_window36_piece1659 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1659=true := by kernel_check_true
private theorem batch2922Part009_window36 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 414 = true :=
  (join_windows (step := 48) (j := 414) (join_windows (step := 24) (j := 828) batch2922Part009_window36_piece1656 batch2922Part009_window36_piece1657) (join_windows (step := 24) (j := 829) batch2922Part009_window36_piece1658 batch2922Part009_window36_piece1659))
private theorem batch2922Part009_through36 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 37 = true := Projected.grow batch2922Part009_through35 batch2922Part009_window36
private theorem batch2922Part009_window37_piece1660 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1660=true := by kernel_check_true
private theorem batch2922Part009_window37_piece1661 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1661=true := by kernel_check_true
private theorem batch2922Part009_window37_piece1662 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1662=true := by kernel_check_true
private theorem batch2922Part009_window37_piece1663 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1663=true := by kernel_check_true
private theorem batch2922Part009_window37 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 415 = true :=
  (join_windows (step := 48) (j := 415) (join_windows (step := 24) (j := 830) batch2922Part009_window37_piece1660 batch2922Part009_window37_piece1661) (join_windows (step := 24) (j := 831) batch2922Part009_window37_piece1662 batch2922Part009_window37_piece1663))
private theorem batch2922Part009_through37 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 38 = true := Projected.grow batch2922Part009_through36 batch2922Part009_window37
private theorem batch2922Part009_window38_piece1664 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1664=true := by kernel_check_true
private theorem batch2922Part009_window38_piece1665 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1665=true := by kernel_check_true
private theorem batch2922Part009_window38_piece1666 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1666=true := by kernel_check_true
private theorem batch2922Part009_window38_piece1667 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1667=true := by kernel_check_true
private theorem batch2922Part009_window38 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 416 = true :=
  (join_windows (step := 48) (j := 416) (join_windows (step := 24) (j := 832) batch2922Part009_window38_piece1664 batch2922Part009_window38_piece1665) (join_windows (step := 24) (j := 833) batch2922Part009_window38_piece1666 batch2922Part009_window38_piece1667))
private theorem batch2922Part009_through38 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 39 = true := Projected.grow batch2922Part009_through37 batch2922Part009_window38
private theorem batch2922Part009_window39_piece1668 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1668=true := by kernel_check_true
private theorem batch2922Part009_window39_piece1669 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1669=true := by kernel_check_true
private theorem batch2922Part009_window39_piece1670 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1670=true := by kernel_check_true
private theorem batch2922Part009_window39_piece1671 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1671=true := by kernel_check_true
private theorem batch2922Part009_window39 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 417 = true :=
  (join_windows (step := 48) (j := 417) (join_windows (step := 24) (j := 834) batch2922Part009_window39_piece1668 batch2922Part009_window39_piece1669) (join_windows (step := 24) (j := 835) batch2922Part009_window39_piece1670 batch2922Part009_window39_piece1671))
private theorem batch2922Part009_through39 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 40 = true := Projected.grow batch2922Part009_through38 batch2922Part009_window39
private theorem batch2922Part009_window40_piece1672 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1672=true := by kernel_check_true
private theorem batch2922Part009_window40_piece1673 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1673=true := by kernel_check_true
private theorem batch2922Part009_window40_piece1674 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1674=true := by kernel_check_true
private theorem batch2922Part009_window40_piece1675 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1675=true := by kernel_check_true
private theorem batch2922Part009_window40 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 418 = true :=
  (join_windows (step := 48) (j := 418) (join_windows (step := 24) (j := 836) batch2922Part009_window40_piece1672 batch2922Part009_window40_piece1673) (join_windows (step := 24) (j := 837) batch2922Part009_window40_piece1674 batch2922Part009_window40_piece1675))
private theorem batch2922Part009_through40 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 41 = true := Projected.grow batch2922Part009_through39 batch2922Part009_window40
private theorem batch2922Part009_window41_piece1676 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1676=true := by kernel_check_true
private theorem batch2922Part009_window41_piece1677 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1677=true := by kernel_check_true
private theorem batch2922Part009_window41_piece1678 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1678=true := by kernel_check_true
private theorem batch2922Part009_window41_piece1679 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 1679=true := by kernel_check_true
private theorem batch2922Part009_window41 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 419 = true :=
  (join_windows (step := 48) (j := 419) (join_windows (step := 24) (j := 838) batch2922Part009_window41_piece1676 batch2922Part009_window41_piece1677) (join_windows (step := 24) (j := 839) batch2922Part009_window41_piece1678 batch2922Part009_window41_piece1679))
private theorem batch2922Part009_through41 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 42 = true := Projected.grow batch2922Part009_through40 batch2922Part009_window41
theorem batch2922Part009 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 378 42 = true := batch2922Part009_through41

end Levine.BookPair.IntegerChecks
