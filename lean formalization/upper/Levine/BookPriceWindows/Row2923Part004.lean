import Levine.BookPairClassNumbers.Part057
import Levine.BookPairPriceData.Part057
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


private theorem batch2923Part004_initial : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 0 = true := rfl
private theorem batch2923Part004_window0_piece1344 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1344=true := by kernel_check_true
private theorem batch2923Part004_window0_piece1345 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1345=true := by kernel_check_true
private theorem batch2923Part004_window0_piece1346 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1346=true := by kernel_check_true
private theorem batch2923Part004_window0_piece1347 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1347=true := by kernel_check_true
private theorem batch2923Part004_window0_piece1348 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1348=true := by kernel_check_true
private theorem batch2923Part004_window0_piece1349 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1349=true := by kernel_check_true
private theorem batch2923Part004_window0_piece1350 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1350=true := by kernel_check_true
private theorem batch2923Part004_window0_piece1351 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1351=true := by kernel_check_true
private theorem batch2923Part004_window0 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 = true :=
  (join_windows (step := 48) (j := 168) (join_windows (step := 24) (j := 336) (join_windows (step := 12) (j := 672) batch2923Part004_window0_piece1344 batch2923Part004_window0_piece1345) (join_windows (step := 12) (j := 673) batch2923Part004_window0_piece1346 batch2923Part004_window0_piece1347)) (join_windows (step := 24) (j := 337) (join_windows (step := 12) (j := 674) batch2923Part004_window0_piece1348 batch2923Part004_window0_piece1349) (join_windows (step := 12) (j := 675) batch2923Part004_window0_piece1350 batch2923Part004_window0_piece1351)))
private theorem batch2923Part004_through0 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 1 = true := Projected.grow batch2923Part004_initial batch2923Part004_window0
private theorem batch2923Part004_window1_piece1352 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1352=true := by kernel_check_true
private theorem batch2923Part004_window1_piece1353 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1353=true := by kernel_check_true
private theorem batch2923Part004_window1_piece1354 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1354=true := by kernel_check_true
private theorem batch2923Part004_window1_piece1355 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1355=true := by kernel_check_true
private theorem batch2923Part004_window1_piece1356 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1356=true := by kernel_check_true
private theorem batch2923Part004_window1_piece1357 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1357=true := by kernel_check_true
private theorem batch2923Part004_window1_piece1358 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1358=true := by kernel_check_true
private theorem batch2923Part004_window1_piece1359 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1359=true := by kernel_check_true
private theorem batch2923Part004_window1 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 169 = true :=
  (join_windows (step := 48) (j := 169) (join_windows (step := 24) (j := 338) (join_windows (step := 12) (j := 676) batch2923Part004_window1_piece1352 batch2923Part004_window1_piece1353) (join_windows (step := 12) (j := 677) batch2923Part004_window1_piece1354 batch2923Part004_window1_piece1355)) (join_windows (step := 24) (j := 339) (join_windows (step := 12) (j := 678) batch2923Part004_window1_piece1356 batch2923Part004_window1_piece1357) (join_windows (step := 12) (j := 679) batch2923Part004_window1_piece1358 batch2923Part004_window1_piece1359)))
private theorem batch2923Part004_through1 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 2 = true := Projected.grow batch2923Part004_through0 batch2923Part004_window1
private theorem batch2923Part004_window2_piece1360 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1360=true := by kernel_check_true
private theorem batch2923Part004_window2_piece1361 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1361=true := by kernel_check_true
private theorem batch2923Part004_window2_piece1362 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1362=true := by kernel_check_true
private theorem batch2923Part004_window2_piece1363 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1363=true := by kernel_check_true
private theorem batch2923Part004_window2_piece1364 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1364=true := by kernel_check_true
private theorem batch2923Part004_window2_piece1365 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1365=true := by kernel_check_true
private theorem batch2923Part004_window2_piece1366 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1366=true := by kernel_check_true
private theorem batch2923Part004_window2_piece1367 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1367=true := by kernel_check_true
private theorem batch2923Part004_window2 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 170 = true :=
  (join_windows (step := 48) (j := 170) (join_windows (step := 24) (j := 340) (join_windows (step := 12) (j := 680) batch2923Part004_window2_piece1360 batch2923Part004_window2_piece1361) (join_windows (step := 12) (j := 681) batch2923Part004_window2_piece1362 batch2923Part004_window2_piece1363)) (join_windows (step := 24) (j := 341) (join_windows (step := 12) (j := 682) batch2923Part004_window2_piece1364 batch2923Part004_window2_piece1365) (join_windows (step := 12) (j := 683) batch2923Part004_window2_piece1366 batch2923Part004_window2_piece1367)))
private theorem batch2923Part004_through2 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 3 = true := Projected.grow batch2923Part004_through1 batch2923Part004_window2
private theorem batch2923Part004_window3_piece1368 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1368=true := by kernel_check_true
private theorem batch2923Part004_window3_piece1369 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1369=true := by kernel_check_true
private theorem batch2923Part004_window3_piece1370 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1370=true := by kernel_check_true
private theorem batch2923Part004_window3_piece1371 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1371=true := by kernel_check_true
private theorem batch2923Part004_window3_piece1372 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1372=true := by kernel_check_true
private theorem batch2923Part004_window3_piece1373 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1373=true := by kernel_check_true
private theorem batch2923Part004_window3_piece1374 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1374=true := by kernel_check_true
private theorem batch2923Part004_window3_piece1375 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1375=true := by kernel_check_true
private theorem batch2923Part004_window3 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 171 = true :=
  (join_windows (step := 48) (j := 171) (join_windows (step := 24) (j := 342) (join_windows (step := 12) (j := 684) batch2923Part004_window3_piece1368 batch2923Part004_window3_piece1369) (join_windows (step := 12) (j := 685) batch2923Part004_window3_piece1370 batch2923Part004_window3_piece1371)) (join_windows (step := 24) (j := 343) (join_windows (step := 12) (j := 686) batch2923Part004_window3_piece1372 batch2923Part004_window3_piece1373) (join_windows (step := 12) (j := 687) batch2923Part004_window3_piece1374 batch2923Part004_window3_piece1375)))
private theorem batch2923Part004_through3 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 4 = true := Projected.grow batch2923Part004_through2 batch2923Part004_window3
private theorem batch2923Part004_window4_piece1376 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1376=true := by kernel_check_true
private theorem batch2923Part004_window4_piece1377 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1377=true := by kernel_check_true
private theorem batch2923Part004_window4_piece1378 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1378=true := by kernel_check_true
private theorem batch2923Part004_window4_piece1379 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1379=true := by kernel_check_true
private theorem batch2923Part004_window4_piece1380 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1380=true := by kernel_check_true
private theorem batch2923Part004_window4_piece1381 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1381=true := by kernel_check_true
private theorem batch2923Part004_window4_piece1382 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1382=true := by kernel_check_true
private theorem batch2923Part004_window4_piece1383 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1383=true := by kernel_check_true
private theorem batch2923Part004_window4 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 172 = true :=
  (join_windows (step := 48) (j := 172) (join_windows (step := 24) (j := 344) (join_windows (step := 12) (j := 688) batch2923Part004_window4_piece1376 batch2923Part004_window4_piece1377) (join_windows (step := 12) (j := 689) batch2923Part004_window4_piece1378 batch2923Part004_window4_piece1379)) (join_windows (step := 24) (j := 345) (join_windows (step := 12) (j := 690) batch2923Part004_window4_piece1380 batch2923Part004_window4_piece1381) (join_windows (step := 12) (j := 691) batch2923Part004_window4_piece1382 batch2923Part004_window4_piece1383)))
private theorem batch2923Part004_through4 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 5 = true := Projected.grow batch2923Part004_through3 batch2923Part004_window4
private theorem batch2923Part004_window5_piece1384 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1384=true := by kernel_check_true
private theorem batch2923Part004_window5_piece1385 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1385=true := by kernel_check_true
private theorem batch2923Part004_window5_piece1386 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1386=true := by kernel_check_true
private theorem batch2923Part004_window5_piece1387 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1387=true := by kernel_check_true
private theorem batch2923Part004_window5_piece1388 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1388=true := by kernel_check_true
private theorem batch2923Part004_window5_piece1389 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1389=true := by kernel_check_true
private theorem batch2923Part004_window5_piece1390 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1390=true := by kernel_check_true
private theorem batch2923Part004_window5_piece1391 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1391=true := by kernel_check_true
private theorem batch2923Part004_window5 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 173 = true :=
  (join_windows (step := 48) (j := 173) (join_windows (step := 24) (j := 346) (join_windows (step := 12) (j := 692) batch2923Part004_window5_piece1384 batch2923Part004_window5_piece1385) (join_windows (step := 12) (j := 693) batch2923Part004_window5_piece1386 batch2923Part004_window5_piece1387)) (join_windows (step := 24) (j := 347) (join_windows (step := 12) (j := 694) batch2923Part004_window5_piece1388 batch2923Part004_window5_piece1389) (join_windows (step := 12) (j := 695) batch2923Part004_window5_piece1390 batch2923Part004_window5_piece1391)))
private theorem batch2923Part004_through5 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 6 = true := Projected.grow batch2923Part004_through4 batch2923Part004_window5
private theorem batch2923Part004_window6_piece1392 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1392=true := by kernel_check_true
private theorem batch2923Part004_window6_piece1393 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1393=true := by kernel_check_true
private theorem batch2923Part004_window6_piece1394 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1394=true := by kernel_check_true
private theorem batch2923Part004_window6_piece1395 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1395=true := by kernel_check_true
private theorem batch2923Part004_window6_piece1396 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1396=true := by kernel_check_true
private theorem batch2923Part004_window6_piece1397 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1397=true := by kernel_check_true
private theorem batch2923Part004_window6_piece1398 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1398=true := by kernel_check_true
private theorem batch2923Part004_window6_piece1399 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1399=true := by kernel_check_true
private theorem batch2923Part004_window6 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 174 = true :=
  (join_windows (step := 48) (j := 174) (join_windows (step := 24) (j := 348) (join_windows (step := 12) (j := 696) batch2923Part004_window6_piece1392 batch2923Part004_window6_piece1393) (join_windows (step := 12) (j := 697) batch2923Part004_window6_piece1394 batch2923Part004_window6_piece1395)) (join_windows (step := 24) (j := 349) (join_windows (step := 12) (j := 698) batch2923Part004_window6_piece1396 batch2923Part004_window6_piece1397) (join_windows (step := 12) (j := 699) batch2923Part004_window6_piece1398 batch2923Part004_window6_piece1399)))
private theorem batch2923Part004_through6 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 7 = true := Projected.grow batch2923Part004_through5 batch2923Part004_window6
private theorem batch2923Part004_window7_piece1400 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1400=true := by kernel_check_true
private theorem batch2923Part004_window7_piece1401 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1401=true := by kernel_check_true
private theorem batch2923Part004_window7_piece1402 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1402=true := by kernel_check_true
private theorem batch2923Part004_window7_piece1403 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1403=true := by kernel_check_true
private theorem batch2923Part004_window7_piece1404 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1404=true := by kernel_check_true
private theorem batch2923Part004_window7_piece1405 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1405=true := by kernel_check_true
private theorem batch2923Part004_window7_piece1406 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1406=true := by kernel_check_true
private theorem batch2923Part004_window7_piece1407 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1407=true := by kernel_check_true
private theorem batch2923Part004_window7 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 175 = true :=
  (join_windows (step := 48) (j := 175) (join_windows (step := 24) (j := 350) (join_windows (step := 12) (j := 700) batch2923Part004_window7_piece1400 batch2923Part004_window7_piece1401) (join_windows (step := 12) (j := 701) batch2923Part004_window7_piece1402 batch2923Part004_window7_piece1403)) (join_windows (step := 24) (j := 351) (join_windows (step := 12) (j := 702) batch2923Part004_window7_piece1404 batch2923Part004_window7_piece1405) (join_windows (step := 12) (j := 703) batch2923Part004_window7_piece1406 batch2923Part004_window7_piece1407)))
private theorem batch2923Part004_through7 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 8 = true := Projected.grow batch2923Part004_through6 batch2923Part004_window7
private theorem batch2923Part004_window8_piece1408 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1408=true := by kernel_check_true
private theorem batch2923Part004_window8_piece1409 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1409=true := by kernel_check_true
private theorem batch2923Part004_window8_piece1410 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1410=true := by kernel_check_true
private theorem batch2923Part004_window8_piece1411 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1411=true := by kernel_check_true
private theorem batch2923Part004_window8_piece1412 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1412=true := by kernel_check_true
private theorem batch2923Part004_window8_piece1413 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1413=true := by kernel_check_true
private theorem batch2923Part004_window8_piece1414 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1414=true := by kernel_check_true
private theorem batch2923Part004_window8_piece1415 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1415=true := by kernel_check_true
private theorem batch2923Part004_window8 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 176 = true :=
  (join_windows (step := 48) (j := 176) (join_windows (step := 24) (j := 352) (join_windows (step := 12) (j := 704) batch2923Part004_window8_piece1408 batch2923Part004_window8_piece1409) (join_windows (step := 12) (j := 705) batch2923Part004_window8_piece1410 batch2923Part004_window8_piece1411)) (join_windows (step := 24) (j := 353) (join_windows (step := 12) (j := 706) batch2923Part004_window8_piece1412 batch2923Part004_window8_piece1413) (join_windows (step := 12) (j := 707) batch2923Part004_window8_piece1414 batch2923Part004_window8_piece1415)))
private theorem batch2923Part004_through8 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 9 = true := Projected.grow batch2923Part004_through7 batch2923Part004_window8
private theorem batch2923Part004_window9_piece1416 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1416=true := by kernel_check_true
private theorem batch2923Part004_window9_piece1417 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1417=true := by kernel_check_true
private theorem batch2923Part004_window9_piece1418 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1418=true := by kernel_check_true
private theorem batch2923Part004_window9_piece1419 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1419=true := by kernel_check_true
private theorem batch2923Part004_window9_piece1420 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1420=true := by kernel_check_true
private theorem batch2923Part004_window9_piece1421 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1421=true := by kernel_check_true
private theorem batch2923Part004_window9_piece1422 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1422=true := by kernel_check_true
private theorem batch2923Part004_window9_piece1423 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1423=true := by kernel_check_true
private theorem batch2923Part004_window9 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 177 = true :=
  (join_windows (step := 48) (j := 177) (join_windows (step := 24) (j := 354) (join_windows (step := 12) (j := 708) batch2923Part004_window9_piece1416 batch2923Part004_window9_piece1417) (join_windows (step := 12) (j := 709) batch2923Part004_window9_piece1418 batch2923Part004_window9_piece1419)) (join_windows (step := 24) (j := 355) (join_windows (step := 12) (j := 710) batch2923Part004_window9_piece1420 batch2923Part004_window9_piece1421) (join_windows (step := 12) (j := 711) batch2923Part004_window9_piece1422 batch2923Part004_window9_piece1423)))
private theorem batch2923Part004_through9 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 10 = true := Projected.grow batch2923Part004_through8 batch2923Part004_window9
private theorem batch2923Part004_window10_piece1424 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1424=true := by kernel_check_true
private theorem batch2923Part004_window10_piece1425 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1425=true := by kernel_check_true
private theorem batch2923Part004_window10_piece1426 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1426=true := by kernel_check_true
private theorem batch2923Part004_window10_piece1427 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1427=true := by kernel_check_true
private theorem batch2923Part004_window10_piece1428 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1428=true := by kernel_check_true
private theorem batch2923Part004_window10_piece1429 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1429=true := by kernel_check_true
private theorem batch2923Part004_window10_piece1430 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1430=true := by kernel_check_true
private theorem batch2923Part004_window10_piece1431 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1431=true := by kernel_check_true
private theorem batch2923Part004_window10 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 178 = true :=
  (join_windows (step := 48) (j := 178) (join_windows (step := 24) (j := 356) (join_windows (step := 12) (j := 712) batch2923Part004_window10_piece1424 batch2923Part004_window10_piece1425) (join_windows (step := 12) (j := 713) batch2923Part004_window10_piece1426 batch2923Part004_window10_piece1427)) (join_windows (step := 24) (j := 357) (join_windows (step := 12) (j := 714) batch2923Part004_window10_piece1428 batch2923Part004_window10_piece1429) (join_windows (step := 12) (j := 715) batch2923Part004_window10_piece1430 batch2923Part004_window10_piece1431)))
private theorem batch2923Part004_through10 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 11 = true := Projected.grow batch2923Part004_through9 batch2923Part004_window10
private theorem batch2923Part004_window11_piece1432 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1432=true := by kernel_check_true
private theorem batch2923Part004_window11_piece1433 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1433=true := by kernel_check_true
private theorem batch2923Part004_window11_piece1434 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1434=true := by kernel_check_true
private theorem batch2923Part004_window11_piece1435 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1435=true := by kernel_check_true
private theorem batch2923Part004_window11_piece1436 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1436=true := by kernel_check_true
private theorem batch2923Part004_window11_piece1437 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1437=true := by kernel_check_true
private theorem batch2923Part004_window11_piece1438 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1438=true := by kernel_check_true
private theorem batch2923Part004_window11_piece1439 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1439=true := by kernel_check_true
private theorem batch2923Part004_window11 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 179 = true :=
  (join_windows (step := 48) (j := 179) (join_windows (step := 24) (j := 358) (join_windows (step := 12) (j := 716) batch2923Part004_window11_piece1432 batch2923Part004_window11_piece1433) (join_windows (step := 12) (j := 717) batch2923Part004_window11_piece1434 batch2923Part004_window11_piece1435)) (join_windows (step := 24) (j := 359) (join_windows (step := 12) (j := 718) batch2923Part004_window11_piece1436 batch2923Part004_window11_piece1437) (join_windows (step := 12) (j := 719) batch2923Part004_window11_piece1438 batch2923Part004_window11_piece1439)))
private theorem batch2923Part004_through11 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 12 = true := Projected.grow batch2923Part004_through10 batch2923Part004_window11
private theorem batch2923Part004_window12_piece1440 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1440=true := by kernel_check_true
private theorem batch2923Part004_window12_piece1441 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1441=true := by kernel_check_true
private theorem batch2923Part004_window12_piece1442 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1442=true := by kernel_check_true
private theorem batch2923Part004_window12_piece1443 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1443=true := by kernel_check_true
private theorem batch2923Part004_window12_piece1444 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1444=true := by kernel_check_true
private theorem batch2923Part004_window12_piece1445 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1445=true := by kernel_check_true
private theorem batch2923Part004_window12_piece1446 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1446=true := by kernel_check_true
private theorem batch2923Part004_window12_piece1447 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1447=true := by kernel_check_true
private theorem batch2923Part004_window12 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 180 = true :=
  (join_windows (step := 48) (j := 180) (join_windows (step := 24) (j := 360) (join_windows (step := 12) (j := 720) batch2923Part004_window12_piece1440 batch2923Part004_window12_piece1441) (join_windows (step := 12) (j := 721) batch2923Part004_window12_piece1442 batch2923Part004_window12_piece1443)) (join_windows (step := 24) (j := 361) (join_windows (step := 12) (j := 722) batch2923Part004_window12_piece1444 batch2923Part004_window12_piece1445) (join_windows (step := 12) (j := 723) batch2923Part004_window12_piece1446 batch2923Part004_window12_piece1447)))
private theorem batch2923Part004_through12 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 13 = true := Projected.grow batch2923Part004_through11 batch2923Part004_window12
private theorem batch2923Part004_window13_piece1448 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1448=true := by kernel_check_true
private theorem batch2923Part004_window13_piece1449 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1449=true := by kernel_check_true
private theorem batch2923Part004_window13_piece1450 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1450=true := by kernel_check_true
private theorem batch2923Part004_window13_piece1451 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1451=true := by kernel_check_true
private theorem batch2923Part004_window13_piece1452 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1452=true := by kernel_check_true
private theorem batch2923Part004_window13_piece1453 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1453=true := by kernel_check_true
private theorem batch2923Part004_window13_piece1454 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1454=true := by kernel_check_true
private theorem batch2923Part004_window13_piece1455 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1455=true := by kernel_check_true
private theorem batch2923Part004_window13 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 181 = true :=
  (join_windows (step := 48) (j := 181) (join_windows (step := 24) (j := 362) (join_windows (step := 12) (j := 724) batch2923Part004_window13_piece1448 batch2923Part004_window13_piece1449) (join_windows (step := 12) (j := 725) batch2923Part004_window13_piece1450 batch2923Part004_window13_piece1451)) (join_windows (step := 24) (j := 363) (join_windows (step := 12) (j := 726) batch2923Part004_window13_piece1452 batch2923Part004_window13_piece1453) (join_windows (step := 12) (j := 727) batch2923Part004_window13_piece1454 batch2923Part004_window13_piece1455)))
private theorem batch2923Part004_through13 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 14 = true := Projected.grow batch2923Part004_through12 batch2923Part004_window13
private theorem batch2923Part004_window14_piece1456 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1456=true := by kernel_check_true
private theorem batch2923Part004_window14_piece1457 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1457=true := by kernel_check_true
private theorem batch2923Part004_window14_piece1458 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1458=true := by kernel_check_true
private theorem batch2923Part004_window14_piece1459 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1459=true := by kernel_check_true
private theorem batch2923Part004_window14_piece1460 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1460=true := by kernel_check_true
private theorem batch2923Part004_window14_piece1461 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1461=true := by kernel_check_true
private theorem batch2923Part004_window14_piece1462 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1462=true := by kernel_check_true
private theorem batch2923Part004_window14_piece1463 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1463=true := by kernel_check_true
private theorem batch2923Part004_window14 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 182 = true :=
  (join_windows (step := 48) (j := 182) (join_windows (step := 24) (j := 364) (join_windows (step := 12) (j := 728) batch2923Part004_window14_piece1456 batch2923Part004_window14_piece1457) (join_windows (step := 12) (j := 729) batch2923Part004_window14_piece1458 batch2923Part004_window14_piece1459)) (join_windows (step := 24) (j := 365) (join_windows (step := 12) (j := 730) batch2923Part004_window14_piece1460 batch2923Part004_window14_piece1461) (join_windows (step := 12) (j := 731) batch2923Part004_window14_piece1462 batch2923Part004_window14_piece1463)))
private theorem batch2923Part004_through14 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 15 = true := Projected.grow batch2923Part004_through13 batch2923Part004_window14
private theorem batch2923Part004_window15_piece1464 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1464=true := by kernel_check_true
private theorem batch2923Part004_window15_piece1465 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1465=true := by kernel_check_true
private theorem batch2923Part004_window15_piece1466 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1466=true := by kernel_check_true
private theorem batch2923Part004_window15_piece1467 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1467=true := by kernel_check_true
private theorem batch2923Part004_window15_piece1468 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1468=true := by kernel_check_true
private theorem batch2923Part004_window15_piece1469 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1469=true := by kernel_check_true
private theorem batch2923Part004_window15_piece1470 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1470=true := by kernel_check_true
private theorem batch2923Part004_window15_piece1471 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1471=true := by kernel_check_true
private theorem batch2923Part004_window15 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 183 = true :=
  (join_windows (step := 48) (j := 183) (join_windows (step := 24) (j := 366) (join_windows (step := 12) (j := 732) batch2923Part004_window15_piece1464 batch2923Part004_window15_piece1465) (join_windows (step := 12) (j := 733) batch2923Part004_window15_piece1466 batch2923Part004_window15_piece1467)) (join_windows (step := 24) (j := 367) (join_windows (step := 12) (j := 734) batch2923Part004_window15_piece1468 batch2923Part004_window15_piece1469) (join_windows (step := 12) (j := 735) batch2923Part004_window15_piece1470 batch2923Part004_window15_piece1471)))
private theorem batch2923Part004_through15 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 16 = true := Projected.grow batch2923Part004_through14 batch2923Part004_window15
private theorem batch2923Part004_window16_piece1472 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1472=true := by kernel_check_true
private theorem batch2923Part004_window16_piece1473 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1473=true := by kernel_check_true
private theorem batch2923Part004_window16_piece1474 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1474=true := by kernel_check_true
private theorem batch2923Part004_window16_piece1475 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1475=true := by kernel_check_true
private theorem batch2923Part004_window16_piece1476 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1476=true := by kernel_check_true
private theorem batch2923Part004_window16_piece1477 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1477=true := by kernel_check_true
private theorem batch2923Part004_window16_piece1478 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1478=true := by kernel_check_true
private theorem batch2923Part004_window16_piece1479 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1479=true := by kernel_check_true
private theorem batch2923Part004_window16 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 184 = true :=
  (join_windows (step := 48) (j := 184) (join_windows (step := 24) (j := 368) (join_windows (step := 12) (j := 736) batch2923Part004_window16_piece1472 batch2923Part004_window16_piece1473) (join_windows (step := 12) (j := 737) batch2923Part004_window16_piece1474 batch2923Part004_window16_piece1475)) (join_windows (step := 24) (j := 369) (join_windows (step := 12) (j := 738) batch2923Part004_window16_piece1476 batch2923Part004_window16_piece1477) (join_windows (step := 12) (j := 739) batch2923Part004_window16_piece1478 batch2923Part004_window16_piece1479)))
private theorem batch2923Part004_through16 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 17 = true := Projected.grow batch2923Part004_through15 batch2923Part004_window16
private theorem batch2923Part004_window17_piece1480 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1480=true := by kernel_check_true
private theorem batch2923Part004_window17_piece1481 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1481=true := by kernel_check_true
private theorem batch2923Part004_window17_piece1482 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1482=true := by kernel_check_true
private theorem batch2923Part004_window17_piece1483 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1483=true := by kernel_check_true
private theorem batch2923Part004_window17_piece1484 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1484=true := by kernel_check_true
private theorem batch2923Part004_window17_piece1485 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1485=true := by kernel_check_true
private theorem batch2923Part004_window17_piece1486 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1486=true := by kernel_check_true
private theorem batch2923Part004_window17_piece1487 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1487=true := by kernel_check_true
private theorem batch2923Part004_window17 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 185 = true :=
  (join_windows (step := 48) (j := 185) (join_windows (step := 24) (j := 370) (join_windows (step := 12) (j := 740) batch2923Part004_window17_piece1480 batch2923Part004_window17_piece1481) (join_windows (step := 12) (j := 741) batch2923Part004_window17_piece1482 batch2923Part004_window17_piece1483)) (join_windows (step := 24) (j := 371) (join_windows (step := 12) (j := 742) batch2923Part004_window17_piece1484 batch2923Part004_window17_piece1485) (join_windows (step := 12) (j := 743) batch2923Part004_window17_piece1486 batch2923Part004_window17_piece1487)))
private theorem batch2923Part004_through17 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 18 = true := Projected.grow batch2923Part004_through16 batch2923Part004_window17
private theorem batch2923Part004_window18_piece1488 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1488=true := by kernel_check_true
private theorem batch2923Part004_window18_piece1489 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1489=true := by kernel_check_true
private theorem batch2923Part004_window18_piece1490 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1490=true := by kernel_check_true
private theorem batch2923Part004_window18_piece1491 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1491=true := by kernel_check_true
private theorem batch2923Part004_window18_piece1492 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1492=true := by kernel_check_true
private theorem batch2923Part004_window18_piece1493 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1493=true := by kernel_check_true
private theorem batch2923Part004_window18_piece1494 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1494=true := by kernel_check_true
private theorem batch2923Part004_window18_piece1495 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1495=true := by kernel_check_true
private theorem batch2923Part004_window18 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 186 = true :=
  (join_windows (step := 48) (j := 186) (join_windows (step := 24) (j := 372) (join_windows (step := 12) (j := 744) batch2923Part004_window18_piece1488 batch2923Part004_window18_piece1489) (join_windows (step := 12) (j := 745) batch2923Part004_window18_piece1490 batch2923Part004_window18_piece1491)) (join_windows (step := 24) (j := 373) (join_windows (step := 12) (j := 746) batch2923Part004_window18_piece1492 batch2923Part004_window18_piece1493) (join_windows (step := 12) (j := 747) batch2923Part004_window18_piece1494 batch2923Part004_window18_piece1495)))
private theorem batch2923Part004_through18 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 19 = true := Projected.grow batch2923Part004_through17 batch2923Part004_window18
private theorem batch2923Part004_window19_piece1496 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1496=true := by kernel_check_true
private theorem batch2923Part004_window19_piece1497 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1497=true := by kernel_check_true
private theorem batch2923Part004_window19_piece1498 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1498=true := by kernel_check_true
private theorem batch2923Part004_window19_piece1499 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1499=true := by kernel_check_true
private theorem batch2923Part004_window19_piece1500 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1500=true := by kernel_check_true
private theorem batch2923Part004_window19_piece1501 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1501=true := by kernel_check_true
private theorem batch2923Part004_window19_piece1502 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1502=true := by kernel_check_true
private theorem batch2923Part004_window19_piece1503 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1503=true := by kernel_check_true
private theorem batch2923Part004_window19 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 187 = true :=
  (join_windows (step := 48) (j := 187) (join_windows (step := 24) (j := 374) (join_windows (step := 12) (j := 748) batch2923Part004_window19_piece1496 batch2923Part004_window19_piece1497) (join_windows (step := 12) (j := 749) batch2923Part004_window19_piece1498 batch2923Part004_window19_piece1499)) (join_windows (step := 24) (j := 375) (join_windows (step := 12) (j := 750) batch2923Part004_window19_piece1500 batch2923Part004_window19_piece1501) (join_windows (step := 12) (j := 751) batch2923Part004_window19_piece1502 batch2923Part004_window19_piece1503)))
private theorem batch2923Part004_through19 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 20 = true := Projected.grow batch2923Part004_through18 batch2923Part004_window19
private theorem batch2923Part004_window20_piece1504 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1504=true := by kernel_check_true
private theorem batch2923Part004_window20_piece1505 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1505=true := by kernel_check_true
private theorem batch2923Part004_window20_piece1506 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1506=true := by kernel_check_true
private theorem batch2923Part004_window20_piece1507 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1507=true := by kernel_check_true
private theorem batch2923Part004_window20_piece1508 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1508=true := by kernel_check_true
private theorem batch2923Part004_window20_piece1509 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1509=true := by kernel_check_true
private theorem batch2923Part004_window20_piece1510 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1510=true := by kernel_check_true
private theorem batch2923Part004_window20_piece1511 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1511=true := by kernel_check_true
private theorem batch2923Part004_window20 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 188 = true :=
  (join_windows (step := 48) (j := 188) (join_windows (step := 24) (j := 376) (join_windows (step := 12) (j := 752) batch2923Part004_window20_piece1504 batch2923Part004_window20_piece1505) (join_windows (step := 12) (j := 753) batch2923Part004_window20_piece1506 batch2923Part004_window20_piece1507)) (join_windows (step := 24) (j := 377) (join_windows (step := 12) (j := 754) batch2923Part004_window20_piece1508 batch2923Part004_window20_piece1509) (join_windows (step := 12) (j := 755) batch2923Part004_window20_piece1510 batch2923Part004_window20_piece1511)))
private theorem batch2923Part004_through20 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 21 = true := Projected.grow batch2923Part004_through19 batch2923Part004_window20
private theorem batch2923Part004_window21_piece1512 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1512=true := by kernel_check_true
private theorem batch2923Part004_window21_piece1513 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1513=true := by kernel_check_true
private theorem batch2923Part004_window21_piece1514 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1514=true := by kernel_check_true
private theorem batch2923Part004_window21_piece1515 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1515=true := by kernel_check_true
private theorem batch2923Part004_window21_piece1516 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1516=true := by kernel_check_true
private theorem batch2923Part004_window21_piece1517 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1517=true := by kernel_check_true
private theorem batch2923Part004_window21_piece1518 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1518=true := by kernel_check_true
private theorem batch2923Part004_window21_piece1519 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1519=true := by kernel_check_true
private theorem batch2923Part004_window21 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 189 = true :=
  (join_windows (step := 48) (j := 189) (join_windows (step := 24) (j := 378) (join_windows (step := 12) (j := 756) batch2923Part004_window21_piece1512 batch2923Part004_window21_piece1513) (join_windows (step := 12) (j := 757) batch2923Part004_window21_piece1514 batch2923Part004_window21_piece1515)) (join_windows (step := 24) (j := 379) (join_windows (step := 12) (j := 758) batch2923Part004_window21_piece1516 batch2923Part004_window21_piece1517) (join_windows (step := 12) (j := 759) batch2923Part004_window21_piece1518 batch2923Part004_window21_piece1519)))
private theorem batch2923Part004_through21 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 22 = true := Projected.grow batch2923Part004_through20 batch2923Part004_window21
private theorem batch2923Part004_window22_piece1520 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1520=true := by kernel_check_true
private theorem batch2923Part004_window22_piece1521 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1521=true := by kernel_check_true
private theorem batch2923Part004_window22_piece1522 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1522=true := by kernel_check_true
private theorem batch2923Part004_window22_piece1523 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1523=true := by kernel_check_true
private theorem batch2923Part004_window22_piece1524 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1524=true := by kernel_check_true
private theorem batch2923Part004_window22_piece1525 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1525=true := by kernel_check_true
private theorem batch2923Part004_window22_piece1526 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1526=true := by kernel_check_true
private theorem batch2923Part004_window22_piece1527 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1527=true := by kernel_check_true
private theorem batch2923Part004_window22 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 190 = true :=
  (join_windows (step := 48) (j := 190) (join_windows (step := 24) (j := 380) (join_windows (step := 12) (j := 760) batch2923Part004_window22_piece1520 batch2923Part004_window22_piece1521) (join_windows (step := 12) (j := 761) batch2923Part004_window22_piece1522 batch2923Part004_window22_piece1523)) (join_windows (step := 24) (j := 381) (join_windows (step := 12) (j := 762) batch2923Part004_window22_piece1524 batch2923Part004_window22_piece1525) (join_windows (step := 12) (j := 763) batch2923Part004_window22_piece1526 batch2923Part004_window22_piece1527)))
private theorem batch2923Part004_through22 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 23 = true := Projected.grow batch2923Part004_through21 batch2923Part004_window22
private theorem batch2923Part004_window23_piece1528 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1528=true := by kernel_check_true
private theorem batch2923Part004_window23_piece1529 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1529=true := by kernel_check_true
private theorem batch2923Part004_window23_piece1530 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1530=true := by kernel_check_true
private theorem batch2923Part004_window23_piece1531 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1531=true := by kernel_check_true
private theorem batch2923Part004_window23_piece1532 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1532=true := by kernel_check_true
private theorem batch2923Part004_window23_piece1533 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1533=true := by kernel_check_true
private theorem batch2923Part004_window23_piece1534 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1534=true := by kernel_check_true
private theorem batch2923Part004_window23_piece1535 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1535=true := by kernel_check_true
private theorem batch2923Part004_window23 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 191 = true :=
  (join_windows (step := 48) (j := 191) (join_windows (step := 24) (j := 382) (join_windows (step := 12) (j := 764) batch2923Part004_window23_piece1528 batch2923Part004_window23_piece1529) (join_windows (step := 12) (j := 765) batch2923Part004_window23_piece1530 batch2923Part004_window23_piece1531)) (join_windows (step := 24) (j := 383) (join_windows (step := 12) (j := 766) batch2923Part004_window23_piece1532 batch2923Part004_window23_piece1533) (join_windows (step := 12) (j := 767) batch2923Part004_window23_piece1534 batch2923Part004_window23_piece1535)))
private theorem batch2923Part004_through23 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 24 = true := Projected.grow batch2923Part004_through22 batch2923Part004_window23
private theorem batch2923Part004_window24_piece1536 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1536=true := by kernel_check_true
private theorem batch2923Part004_window24_piece1537 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1537=true := by kernel_check_true
private theorem batch2923Part004_window24_piece1538 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1538=true := by kernel_check_true
private theorem batch2923Part004_window24_piece1539 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1539=true := by kernel_check_true
private theorem batch2923Part004_window24_piece1540 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1540=true := by kernel_check_true
private theorem batch2923Part004_window24_piece1541 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1541=true := by kernel_check_true
private theorem batch2923Part004_window24_piece1542 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1542=true := by kernel_check_true
private theorem batch2923Part004_window24_piece1543 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1543=true := by kernel_check_true
private theorem batch2923Part004_window24 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 192 = true :=
  (join_windows (step := 48) (j := 192) (join_windows (step := 24) (j := 384) (join_windows (step := 12) (j := 768) batch2923Part004_window24_piece1536 batch2923Part004_window24_piece1537) (join_windows (step := 12) (j := 769) batch2923Part004_window24_piece1538 batch2923Part004_window24_piece1539)) (join_windows (step := 24) (j := 385) (join_windows (step := 12) (j := 770) batch2923Part004_window24_piece1540 batch2923Part004_window24_piece1541) (join_windows (step := 12) (j := 771) batch2923Part004_window24_piece1542 batch2923Part004_window24_piece1543)))
private theorem batch2923Part004_through24 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 25 = true := Projected.grow batch2923Part004_through23 batch2923Part004_window24
private theorem batch2923Part004_window25_piece1544 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1544=true := by kernel_check_true
private theorem batch2923Part004_window25_piece1545 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1545=true := by kernel_check_true
private theorem batch2923Part004_window25_piece1546 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1546=true := by kernel_check_true
private theorem batch2923Part004_window25_piece1547 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1547=true := by kernel_check_true
private theorem batch2923Part004_window25_piece1548 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1548=true := by kernel_check_true
private theorem batch2923Part004_window25_piece1549 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1549=true := by kernel_check_true
private theorem batch2923Part004_window25_piece1550 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1550=true := by kernel_check_true
private theorem batch2923Part004_window25_piece1551 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1551=true := by kernel_check_true
private theorem batch2923Part004_window25 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 193 = true :=
  (join_windows (step := 48) (j := 193) (join_windows (step := 24) (j := 386) (join_windows (step := 12) (j := 772) batch2923Part004_window25_piece1544 batch2923Part004_window25_piece1545) (join_windows (step := 12) (j := 773) batch2923Part004_window25_piece1546 batch2923Part004_window25_piece1547)) (join_windows (step := 24) (j := 387) (join_windows (step := 12) (j := 774) batch2923Part004_window25_piece1548 batch2923Part004_window25_piece1549) (join_windows (step := 12) (j := 775) batch2923Part004_window25_piece1550 batch2923Part004_window25_piece1551)))
private theorem batch2923Part004_through25 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 26 = true := Projected.grow batch2923Part004_through24 batch2923Part004_window25
private theorem batch2923Part004_window26_piece1552 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1552=true := by kernel_check_true
private theorem batch2923Part004_window26_piece1553 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1553=true := by kernel_check_true
private theorem batch2923Part004_window26_piece1554 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1554=true := by kernel_check_true
private theorem batch2923Part004_window26_piece1555 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1555=true := by kernel_check_true
private theorem batch2923Part004_window26_piece1556 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1556=true := by kernel_check_true
private theorem batch2923Part004_window26_piece1557 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1557=true := by kernel_check_true
private theorem batch2923Part004_window26_piece1558 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1558=true := by kernel_check_true
private theorem batch2923Part004_window26_piece1559 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1559=true := by kernel_check_true
private theorem batch2923Part004_window26 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 194 = true :=
  (join_windows (step := 48) (j := 194) (join_windows (step := 24) (j := 388) (join_windows (step := 12) (j := 776) batch2923Part004_window26_piece1552 batch2923Part004_window26_piece1553) (join_windows (step := 12) (j := 777) batch2923Part004_window26_piece1554 batch2923Part004_window26_piece1555)) (join_windows (step := 24) (j := 389) (join_windows (step := 12) (j := 778) batch2923Part004_window26_piece1556 batch2923Part004_window26_piece1557) (join_windows (step := 12) (j := 779) batch2923Part004_window26_piece1558 batch2923Part004_window26_piece1559)))
private theorem batch2923Part004_through26 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 27 = true := Projected.grow batch2923Part004_through25 batch2923Part004_window26
private theorem batch2923Part004_window27_piece1560 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1560=true := by kernel_check_true
private theorem batch2923Part004_window27_piece1561 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1561=true := by kernel_check_true
private theorem batch2923Part004_window27_piece1562 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1562=true := by kernel_check_true
private theorem batch2923Part004_window27_piece1563 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1563=true := by kernel_check_true
private theorem batch2923Part004_window27_piece1564 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1564=true := by kernel_check_true
private theorem batch2923Part004_window27_piece1565 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1565=true := by kernel_check_true
private theorem batch2923Part004_window27_piece1566 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1566=true := by kernel_check_true
private theorem batch2923Part004_window27_piece1567 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1567=true := by kernel_check_true
private theorem batch2923Part004_window27 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 195 = true :=
  (join_windows (step := 48) (j := 195) (join_windows (step := 24) (j := 390) (join_windows (step := 12) (j := 780) batch2923Part004_window27_piece1560 batch2923Part004_window27_piece1561) (join_windows (step := 12) (j := 781) batch2923Part004_window27_piece1562 batch2923Part004_window27_piece1563)) (join_windows (step := 24) (j := 391) (join_windows (step := 12) (j := 782) batch2923Part004_window27_piece1564 batch2923Part004_window27_piece1565) (join_windows (step := 12) (j := 783) batch2923Part004_window27_piece1566 batch2923Part004_window27_piece1567)))
private theorem batch2923Part004_through27 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 28 = true := Projected.grow batch2923Part004_through26 batch2923Part004_window27
private theorem batch2923Part004_window28_piece1568 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1568=true := by kernel_check_true
private theorem batch2923Part004_window28_piece1569 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1569=true := by kernel_check_true
private theorem batch2923Part004_window28_piece1570 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1570=true := by kernel_check_true
private theorem batch2923Part004_window28_piece1571 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1571=true := by kernel_check_true
private theorem batch2923Part004_window28_piece1572 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1572=true := by kernel_check_true
private theorem batch2923Part004_window28_piece1573 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1573=true := by kernel_check_true
private theorem batch2923Part004_window28_piece1574 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1574=true := by kernel_check_true
private theorem batch2923Part004_window28_piece1575 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1575=true := by kernel_check_true
private theorem batch2923Part004_window28 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 196 = true :=
  (join_windows (step := 48) (j := 196) (join_windows (step := 24) (j := 392) (join_windows (step := 12) (j := 784) batch2923Part004_window28_piece1568 batch2923Part004_window28_piece1569) (join_windows (step := 12) (j := 785) batch2923Part004_window28_piece1570 batch2923Part004_window28_piece1571)) (join_windows (step := 24) (j := 393) (join_windows (step := 12) (j := 786) batch2923Part004_window28_piece1572 batch2923Part004_window28_piece1573) (join_windows (step := 12) (j := 787) batch2923Part004_window28_piece1574 batch2923Part004_window28_piece1575)))
private theorem batch2923Part004_through28 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 29 = true := Projected.grow batch2923Part004_through27 batch2923Part004_window28
private theorem batch2923Part004_window29_piece1576 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1576=true := by kernel_check_true
private theorem batch2923Part004_window29_piece1577 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1577=true := by kernel_check_true
private theorem batch2923Part004_window29_piece1578 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1578=true := by kernel_check_true
private theorem batch2923Part004_window29_piece1579 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1579=true := by kernel_check_true
private theorem batch2923Part004_window29_piece1580 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1580=true := by kernel_check_true
private theorem batch2923Part004_window29_piece1581 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1581=true := by kernel_check_true
private theorem batch2923Part004_window29_piece1582 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1582=true := by kernel_check_true
private theorem batch2923Part004_window29_piece1583 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1583=true := by kernel_check_true
private theorem batch2923Part004_window29 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 197 = true :=
  (join_windows (step := 48) (j := 197) (join_windows (step := 24) (j := 394) (join_windows (step := 12) (j := 788) batch2923Part004_window29_piece1576 batch2923Part004_window29_piece1577) (join_windows (step := 12) (j := 789) batch2923Part004_window29_piece1578 batch2923Part004_window29_piece1579)) (join_windows (step := 24) (j := 395) (join_windows (step := 12) (j := 790) batch2923Part004_window29_piece1580 batch2923Part004_window29_piece1581) (join_windows (step := 12) (j := 791) batch2923Part004_window29_piece1582 batch2923Part004_window29_piece1583)))
private theorem batch2923Part004_through29 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 30 = true := Projected.grow batch2923Part004_through28 batch2923Part004_window29
private theorem batch2923Part004_window30_piece1584 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1584=true := by kernel_check_true
private theorem batch2923Part004_window30_piece1585 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1585=true := by kernel_check_true
private theorem batch2923Part004_window30_piece1586 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1586=true := by kernel_check_true
private theorem batch2923Part004_window30_piece1587 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1587=true := by kernel_check_true
private theorem batch2923Part004_window30_piece1588 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1588=true := by kernel_check_true
private theorem batch2923Part004_window30_piece1589 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1589=true := by kernel_check_true
private theorem batch2923Part004_window30_piece1590 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1590=true := by kernel_check_true
private theorem batch2923Part004_window30_piece1591 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1591=true := by kernel_check_true
private theorem batch2923Part004_window30 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 198 = true :=
  (join_windows (step := 48) (j := 198) (join_windows (step := 24) (j := 396) (join_windows (step := 12) (j := 792) batch2923Part004_window30_piece1584 batch2923Part004_window30_piece1585) (join_windows (step := 12) (j := 793) batch2923Part004_window30_piece1586 batch2923Part004_window30_piece1587)) (join_windows (step := 24) (j := 397) (join_windows (step := 12) (j := 794) batch2923Part004_window30_piece1588 batch2923Part004_window30_piece1589) (join_windows (step := 12) (j := 795) batch2923Part004_window30_piece1590 batch2923Part004_window30_piece1591)))
private theorem batch2923Part004_through30 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 31 = true := Projected.grow batch2923Part004_through29 batch2923Part004_window30
private theorem batch2923Part004_window31_piece1592 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1592=true := by kernel_check_true
private theorem batch2923Part004_window31_piece1593 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1593=true := by kernel_check_true
private theorem batch2923Part004_window31_piece1594 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1594=true := by kernel_check_true
private theorem batch2923Part004_window31_piece1595 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1595=true := by kernel_check_true
private theorem batch2923Part004_window31_piece1596 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1596=true := by kernel_check_true
private theorem batch2923Part004_window31_piece1597 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1597=true := by kernel_check_true
private theorem batch2923Part004_window31_piece1598 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1598=true := by kernel_check_true
private theorem batch2923Part004_window31_piece1599 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1599=true := by kernel_check_true
private theorem batch2923Part004_window31 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 199 = true :=
  (join_windows (step := 48) (j := 199) (join_windows (step := 24) (j := 398) (join_windows (step := 12) (j := 796) batch2923Part004_window31_piece1592 batch2923Part004_window31_piece1593) (join_windows (step := 12) (j := 797) batch2923Part004_window31_piece1594 batch2923Part004_window31_piece1595)) (join_windows (step := 24) (j := 399) (join_windows (step := 12) (j := 798) batch2923Part004_window31_piece1596 batch2923Part004_window31_piece1597) (join_windows (step := 12) (j := 799) batch2923Part004_window31_piece1598 batch2923Part004_window31_piece1599)))
private theorem batch2923Part004_through31 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 32 = true := Projected.grow batch2923Part004_through30 batch2923Part004_window31
private theorem batch2923Part004_window32_piece1600 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1600=true := by kernel_check_true
private theorem batch2923Part004_window32_piece1601 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1601=true := by kernel_check_true
private theorem batch2923Part004_window32_piece1602 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1602=true := by kernel_check_true
private theorem batch2923Part004_window32_piece1603 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1603=true := by kernel_check_true
private theorem batch2923Part004_window32_piece1604 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1604=true := by kernel_check_true
private theorem batch2923Part004_window32_piece1605 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1605=true := by kernel_check_true
private theorem batch2923Part004_window32_piece1606 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1606=true := by kernel_check_true
private theorem batch2923Part004_window32_piece1607 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1607=true := by kernel_check_true
private theorem batch2923Part004_window32 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 200 = true :=
  (join_windows (step := 48) (j := 200) (join_windows (step := 24) (j := 400) (join_windows (step := 12) (j := 800) batch2923Part004_window32_piece1600 batch2923Part004_window32_piece1601) (join_windows (step := 12) (j := 801) batch2923Part004_window32_piece1602 batch2923Part004_window32_piece1603)) (join_windows (step := 24) (j := 401) (join_windows (step := 12) (j := 802) batch2923Part004_window32_piece1604 batch2923Part004_window32_piece1605) (join_windows (step := 12) (j := 803) batch2923Part004_window32_piece1606 batch2923Part004_window32_piece1607)))
private theorem batch2923Part004_through32 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 33 = true := Projected.grow batch2923Part004_through31 batch2923Part004_window32
private theorem batch2923Part004_window33_piece1608 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1608=true := by kernel_check_true
private theorem batch2923Part004_window33_piece1609 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1609=true := by kernel_check_true
private theorem batch2923Part004_window33_piece1610 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1610=true := by kernel_check_true
private theorem batch2923Part004_window33_piece1611 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1611=true := by kernel_check_true
private theorem batch2923Part004_window33_piece1612 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1612=true := by kernel_check_true
private theorem batch2923Part004_window33_piece1613 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1613=true := by kernel_check_true
private theorem batch2923Part004_window33_piece1614 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1614=true := by kernel_check_true
private theorem batch2923Part004_window33_piece1615 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1615=true := by kernel_check_true
private theorem batch2923Part004_window33 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 201 = true :=
  (join_windows (step := 48) (j := 201) (join_windows (step := 24) (j := 402) (join_windows (step := 12) (j := 804) batch2923Part004_window33_piece1608 batch2923Part004_window33_piece1609) (join_windows (step := 12) (j := 805) batch2923Part004_window33_piece1610 batch2923Part004_window33_piece1611)) (join_windows (step := 24) (j := 403) (join_windows (step := 12) (j := 806) batch2923Part004_window33_piece1612 batch2923Part004_window33_piece1613) (join_windows (step := 12) (j := 807) batch2923Part004_window33_piece1614 batch2923Part004_window33_piece1615)))
private theorem batch2923Part004_through33 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 34 = true := Projected.grow batch2923Part004_through32 batch2923Part004_window33
private theorem batch2923Part004_window34_piece1616 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1616=true := by kernel_check_true
private theorem batch2923Part004_window34_piece1617 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1617=true := by kernel_check_true
private theorem batch2923Part004_window34_piece1618 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1618=true := by kernel_check_true
private theorem batch2923Part004_window34_piece1619 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1619=true := by kernel_check_true
private theorem batch2923Part004_window34_piece1620 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1620=true := by kernel_check_true
private theorem batch2923Part004_window34_piece1621 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1621=true := by kernel_check_true
private theorem batch2923Part004_window34_piece1622 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1622=true := by kernel_check_true
private theorem batch2923Part004_window34_piece1623 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1623=true := by kernel_check_true
private theorem batch2923Part004_window34 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 202 = true :=
  (join_windows (step := 48) (j := 202) (join_windows (step := 24) (j := 404) (join_windows (step := 12) (j := 808) batch2923Part004_window34_piece1616 batch2923Part004_window34_piece1617) (join_windows (step := 12) (j := 809) batch2923Part004_window34_piece1618 batch2923Part004_window34_piece1619)) (join_windows (step := 24) (j := 405) (join_windows (step := 12) (j := 810) batch2923Part004_window34_piece1620 batch2923Part004_window34_piece1621) (join_windows (step := 12) (j := 811) batch2923Part004_window34_piece1622 batch2923Part004_window34_piece1623)))
private theorem batch2923Part004_through34 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 35 = true := Projected.grow batch2923Part004_through33 batch2923Part004_window34
private theorem batch2923Part004_window35_piece1624 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1624=true := by kernel_check_true
private theorem batch2923Part004_window35_piece1625 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1625=true := by kernel_check_true
private theorem batch2923Part004_window35_piece1626 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1626=true := by kernel_check_true
private theorem batch2923Part004_window35_piece1627 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1627=true := by kernel_check_true
private theorem batch2923Part004_window35_piece1628 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1628=true := by kernel_check_true
private theorem batch2923Part004_window35_piece1629 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1629=true := by kernel_check_true
private theorem batch2923Part004_window35_piece1630 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1630=true := by kernel_check_true
private theorem batch2923Part004_window35_piece1631 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1631=true := by kernel_check_true
private theorem batch2923Part004_window35 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 203 = true :=
  (join_windows (step := 48) (j := 203) (join_windows (step := 24) (j := 406) (join_windows (step := 12) (j := 812) batch2923Part004_window35_piece1624 batch2923Part004_window35_piece1625) (join_windows (step := 12) (j := 813) batch2923Part004_window35_piece1626 batch2923Part004_window35_piece1627)) (join_windows (step := 24) (j := 407) (join_windows (step := 12) (j := 814) batch2923Part004_window35_piece1628 batch2923Part004_window35_piece1629) (join_windows (step := 12) (j := 815) batch2923Part004_window35_piece1630 batch2923Part004_window35_piece1631)))
private theorem batch2923Part004_through35 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 36 = true := Projected.grow batch2923Part004_through34 batch2923Part004_window35
private theorem batch2923Part004_window36_piece1632 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1632=true := by kernel_check_true
private theorem batch2923Part004_window36_piece1633 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1633=true := by kernel_check_true
private theorem batch2923Part004_window36_piece1634 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1634=true := by kernel_check_true
private theorem batch2923Part004_window36_piece1635 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1635=true := by kernel_check_true
private theorem batch2923Part004_window36_piece1636 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1636=true := by kernel_check_true
private theorem batch2923Part004_window36_piece1637 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1637=true := by kernel_check_true
private theorem batch2923Part004_window36_piece1638 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1638=true := by kernel_check_true
private theorem batch2923Part004_window36_piece1639 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1639=true := by kernel_check_true
private theorem batch2923Part004_window36 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 204 = true :=
  (join_windows (step := 48) (j := 204) (join_windows (step := 24) (j := 408) (join_windows (step := 12) (j := 816) batch2923Part004_window36_piece1632 batch2923Part004_window36_piece1633) (join_windows (step := 12) (j := 817) batch2923Part004_window36_piece1634 batch2923Part004_window36_piece1635)) (join_windows (step := 24) (j := 409) (join_windows (step := 12) (j := 818) batch2923Part004_window36_piece1636 batch2923Part004_window36_piece1637) (join_windows (step := 12) (j := 819) batch2923Part004_window36_piece1638 batch2923Part004_window36_piece1639)))
private theorem batch2923Part004_through36 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 37 = true := Projected.grow batch2923Part004_through35 batch2923Part004_window36
private theorem batch2923Part004_window37_piece1640 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1640=true := by kernel_check_true
private theorem batch2923Part004_window37_piece1641 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1641=true := by kernel_check_true
private theorem batch2923Part004_window37_piece1642 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1642=true := by kernel_check_true
private theorem batch2923Part004_window37_piece1643 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1643=true := by kernel_check_true
private theorem batch2923Part004_window37_piece1644 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1644=true := by kernel_check_true
private theorem batch2923Part004_window37_piece1645 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1645=true := by kernel_check_true
private theorem batch2923Part004_window37_piece1646 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1646=true := by kernel_check_true
private theorem batch2923Part004_window37_piece1647 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1647=true := by kernel_check_true
private theorem batch2923Part004_window37 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 205 = true :=
  (join_windows (step := 48) (j := 205) (join_windows (step := 24) (j := 410) (join_windows (step := 12) (j := 820) batch2923Part004_window37_piece1640 batch2923Part004_window37_piece1641) (join_windows (step := 12) (j := 821) batch2923Part004_window37_piece1642 batch2923Part004_window37_piece1643)) (join_windows (step := 24) (j := 411) (join_windows (step := 12) (j := 822) batch2923Part004_window37_piece1644 batch2923Part004_window37_piece1645) (join_windows (step := 12) (j := 823) batch2923Part004_window37_piece1646 batch2923Part004_window37_piece1647)))
private theorem batch2923Part004_through37 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 38 = true := Projected.grow batch2923Part004_through36 batch2923Part004_window37
private theorem batch2923Part004_window38_piece1648 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1648=true := by kernel_check_true
private theorem batch2923Part004_window38_piece1649 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1649=true := by kernel_check_true
private theorem batch2923Part004_window38_piece1650 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1650=true := by kernel_check_true
private theorem batch2923Part004_window38_piece1651 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1651=true := by kernel_check_true
private theorem batch2923Part004_window38_piece1652 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1652=true := by kernel_check_true
private theorem batch2923Part004_window38_piece1653 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1653=true := by kernel_check_true
private theorem batch2923Part004_window38_piece1654 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1654=true := by kernel_check_true
private theorem batch2923Part004_window38_piece1655 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1655=true := by kernel_check_true
private theorem batch2923Part004_window38 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 206 = true :=
  (join_windows (step := 48) (j := 206) (join_windows (step := 24) (j := 412) (join_windows (step := 12) (j := 824) batch2923Part004_window38_piece1648 batch2923Part004_window38_piece1649) (join_windows (step := 12) (j := 825) batch2923Part004_window38_piece1650 batch2923Part004_window38_piece1651)) (join_windows (step := 24) (j := 413) (join_windows (step := 12) (j := 826) batch2923Part004_window38_piece1652 batch2923Part004_window38_piece1653) (join_windows (step := 12) (j := 827) batch2923Part004_window38_piece1654 batch2923Part004_window38_piece1655)))
private theorem batch2923Part004_through38 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 39 = true := Projected.grow batch2923Part004_through37 batch2923Part004_window38
private theorem batch2923Part004_window39_piece1656 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1656=true := by kernel_check_true
private theorem batch2923Part004_window39_piece1657 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1657=true := by kernel_check_true
private theorem batch2923Part004_window39_piece1658 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1658=true := by kernel_check_true
private theorem batch2923Part004_window39_piece1659 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1659=true := by kernel_check_true
private theorem batch2923Part004_window39_piece1660 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1660=true := by kernel_check_true
private theorem batch2923Part004_window39_piece1661 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1661=true := by kernel_check_true
private theorem batch2923Part004_window39_piece1662 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1662=true := by kernel_check_true
private theorem batch2923Part004_window39_piece1663 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1663=true := by kernel_check_true
private theorem batch2923Part004_window39 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 207 = true :=
  (join_windows (step := 48) (j := 207) (join_windows (step := 24) (j := 414) (join_windows (step := 12) (j := 828) batch2923Part004_window39_piece1656 batch2923Part004_window39_piece1657) (join_windows (step := 12) (j := 829) batch2923Part004_window39_piece1658 batch2923Part004_window39_piece1659)) (join_windows (step := 24) (j := 415) (join_windows (step := 12) (j := 830) batch2923Part004_window39_piece1660 batch2923Part004_window39_piece1661) (join_windows (step := 12) (j := 831) batch2923Part004_window39_piece1662 batch2923Part004_window39_piece1663)))
private theorem batch2923Part004_through39 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 40 = true := Projected.grow batch2923Part004_through38 batch2923Part004_window39
private theorem batch2923Part004_window40_piece1664 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1664=true := by kernel_check_true
private theorem batch2923Part004_window40_piece1665 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1665=true := by kernel_check_true
private theorem batch2923Part004_window40_piece1666 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1666=true := by kernel_check_true
private theorem batch2923Part004_window40_piece1667 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1667=true := by kernel_check_true
private theorem batch2923Part004_window40_piece1668 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1668=true := by kernel_check_true
private theorem batch2923Part004_window40_piece1669 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1669=true := by kernel_check_true
private theorem batch2923Part004_window40_piece1670 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1670=true := by kernel_check_true
private theorem batch2923Part004_window40_piece1671 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1671=true := by kernel_check_true
private theorem batch2923Part004_window40 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 208 = true :=
  (join_windows (step := 48) (j := 208) (join_windows (step := 24) (j := 416) (join_windows (step := 12) (j := 832) batch2923Part004_window40_piece1664 batch2923Part004_window40_piece1665) (join_windows (step := 12) (j := 833) batch2923Part004_window40_piece1666 batch2923Part004_window40_piece1667)) (join_windows (step := 24) (j := 417) (join_windows (step := 12) (j := 834) batch2923Part004_window40_piece1668 batch2923Part004_window40_piece1669) (join_windows (step := 12) (j := 835) batch2923Part004_window40_piece1670 batch2923Part004_window40_piece1671)))
private theorem batch2923Part004_through40 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 41 = true := Projected.grow batch2923Part004_through39 batch2923Part004_window40
private theorem batch2923Part004_window41_piece1672 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1672=true := by kernel_check_true
private theorem batch2923Part004_window41_piece1673 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1673=true := by kernel_check_true
private theorem batch2923Part004_window41_piece1674 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1674=true := by kernel_check_true
private theorem batch2923Part004_window41_piece1675 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1675=true := by kernel_check_true
private theorem batch2923Part004_window41_piece1676 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1676=true := by kernel_check_true
private theorem batch2923Part004_window41_piece1677 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1677=true := by kernel_check_true
private theorem batch2923Part004_window41_piece1678 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1678=true := by kernel_check_true
private theorem batch2923Part004_window41_piece1679 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1679=true := by kernel_check_true
private theorem batch2923Part004_window41 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 209 = true :=
  (join_windows (step := 48) (j := 209) (join_windows (step := 24) (j := 418) (join_windows (step := 12) (j := 836) batch2923Part004_window41_piece1672 batch2923Part004_window41_piece1673) (join_windows (step := 12) (j := 837) batch2923Part004_window41_piece1674 batch2923Part004_window41_piece1675)) (join_windows (step := 24) (j := 419) (join_windows (step := 12) (j := 838) batch2923Part004_window41_piece1676 batch2923Part004_window41_piece1677) (join_windows (step := 12) (j := 839) batch2923Part004_window41_piece1678 batch2923Part004_window41_piece1679)))
private theorem batch2923Part004_through41 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 42 = true := Projected.grow batch2923Part004_through40 batch2923Part004_window41
theorem batch2923Part004 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 168 42 = true := batch2923Part004_through41

end Levine.BookPair.IntegerChecks
