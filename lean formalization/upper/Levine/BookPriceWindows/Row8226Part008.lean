import Levine.BookPairClassNumbers.Part073
import Levine.BookPairPriceData.Part073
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


private theorem batch8226Part008_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 0 = true := rfl
private theorem batch8226Part008_window0_piece1344 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1344=true := by kernel_check_true
private theorem batch8226Part008_window0_piece1345 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1345=true := by kernel_check_true
private theorem batch8226Part008_window0_piece1346 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1346=true := by kernel_check_true
private theorem batch8226Part008_window0_piece1347 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1347=true := by kernel_check_true
private theorem batch8226Part008_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 = true :=
  (join_windows (step := 48) (j := 336) (join_windows (step := 24) (j := 672) batch8226Part008_window0_piece1344 batch8226Part008_window0_piece1345) (join_windows (step := 24) (j := 673) batch8226Part008_window0_piece1346 batch8226Part008_window0_piece1347))
private theorem batch8226Part008_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 1 = true := Projected.grow batch8226Part008_initial batch8226Part008_window0
private theorem batch8226Part008_window1_piece1348 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1348=true := by kernel_check_true
private theorem batch8226Part008_window1_piece1349 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1349=true := by kernel_check_true
private theorem batch8226Part008_window1_piece1350 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1350=true := by kernel_check_true
private theorem batch8226Part008_window1_piece1351 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1351=true := by kernel_check_true
private theorem batch8226Part008_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 337 = true :=
  (join_windows (step := 48) (j := 337) (join_windows (step := 24) (j := 674) batch8226Part008_window1_piece1348 batch8226Part008_window1_piece1349) (join_windows (step := 24) (j := 675) batch8226Part008_window1_piece1350 batch8226Part008_window1_piece1351))
private theorem batch8226Part008_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 2 = true := Projected.grow batch8226Part008_through0 batch8226Part008_window1
private theorem batch8226Part008_window2_piece1352 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1352=true := by kernel_check_true
private theorem batch8226Part008_window2_piece1353 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1353=true := by kernel_check_true
private theorem batch8226Part008_window2_piece1354 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1354=true := by kernel_check_true
private theorem batch8226Part008_window2_piece1355 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1355=true := by kernel_check_true
private theorem batch8226Part008_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 338 = true :=
  (join_windows (step := 48) (j := 338) (join_windows (step := 24) (j := 676) batch8226Part008_window2_piece1352 batch8226Part008_window2_piece1353) (join_windows (step := 24) (j := 677) batch8226Part008_window2_piece1354 batch8226Part008_window2_piece1355))
private theorem batch8226Part008_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 3 = true := Projected.grow batch8226Part008_through1 batch8226Part008_window2
private theorem batch8226Part008_window3_piece1356 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1356=true := by kernel_check_true
private theorem batch8226Part008_window3_piece1357 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1357=true := by kernel_check_true
private theorem batch8226Part008_window3_piece1358 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1358=true := by kernel_check_true
private theorem batch8226Part008_window3_piece1359 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1359=true := by kernel_check_true
private theorem batch8226Part008_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 339 = true :=
  (join_windows (step := 48) (j := 339) (join_windows (step := 24) (j := 678) batch8226Part008_window3_piece1356 batch8226Part008_window3_piece1357) (join_windows (step := 24) (j := 679) batch8226Part008_window3_piece1358 batch8226Part008_window3_piece1359))
private theorem batch8226Part008_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 4 = true := Projected.grow batch8226Part008_through2 batch8226Part008_window3
private theorem batch8226Part008_window4_piece1360 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1360=true := by kernel_check_true
private theorem batch8226Part008_window4_piece1361 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1361=true := by kernel_check_true
private theorem batch8226Part008_window4_piece1362 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1362=true := by kernel_check_true
private theorem batch8226Part008_window4_piece1363 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1363=true := by kernel_check_true
private theorem batch8226Part008_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 340 = true :=
  (join_windows (step := 48) (j := 340) (join_windows (step := 24) (j := 680) batch8226Part008_window4_piece1360 batch8226Part008_window4_piece1361) (join_windows (step := 24) (j := 681) batch8226Part008_window4_piece1362 batch8226Part008_window4_piece1363))
private theorem batch8226Part008_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 5 = true := Projected.grow batch8226Part008_through3 batch8226Part008_window4
private theorem batch8226Part008_window5_piece1364 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1364=true := by kernel_check_true
private theorem batch8226Part008_window5_piece1365 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1365=true := by kernel_check_true
private theorem batch8226Part008_window5_piece1366 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1366=true := by kernel_check_true
private theorem batch8226Part008_window5_piece1367 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1367=true := by kernel_check_true
private theorem batch8226Part008_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 341 = true :=
  (join_windows (step := 48) (j := 341) (join_windows (step := 24) (j := 682) batch8226Part008_window5_piece1364 batch8226Part008_window5_piece1365) (join_windows (step := 24) (j := 683) batch8226Part008_window5_piece1366 batch8226Part008_window5_piece1367))
private theorem batch8226Part008_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 6 = true := Projected.grow batch8226Part008_through4 batch8226Part008_window5
private theorem batch8226Part008_window6_piece1368 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1368=true := by kernel_check_true
private theorem batch8226Part008_window6_piece1369 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1369=true := by kernel_check_true
private theorem batch8226Part008_window6_piece1370 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1370=true := by kernel_check_true
private theorem batch8226Part008_window6_piece1371 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1371=true := by kernel_check_true
private theorem batch8226Part008_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 342 = true :=
  (join_windows (step := 48) (j := 342) (join_windows (step := 24) (j := 684) batch8226Part008_window6_piece1368 batch8226Part008_window6_piece1369) (join_windows (step := 24) (j := 685) batch8226Part008_window6_piece1370 batch8226Part008_window6_piece1371))
private theorem batch8226Part008_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 7 = true := Projected.grow batch8226Part008_through5 batch8226Part008_window6
private theorem batch8226Part008_window7_piece1372 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1372=true := by kernel_check_true
private theorem batch8226Part008_window7_piece1373 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1373=true := by kernel_check_true
private theorem batch8226Part008_window7_piece1374 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1374=true := by kernel_check_true
private theorem batch8226Part008_window7_piece1375 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1375=true := by kernel_check_true
private theorem batch8226Part008_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 343 = true :=
  (join_windows (step := 48) (j := 343) (join_windows (step := 24) (j := 686) batch8226Part008_window7_piece1372 batch8226Part008_window7_piece1373) (join_windows (step := 24) (j := 687) batch8226Part008_window7_piece1374 batch8226Part008_window7_piece1375))
private theorem batch8226Part008_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 8 = true := Projected.grow batch8226Part008_through6 batch8226Part008_window7
private theorem batch8226Part008_window8_piece1376 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1376=true := by kernel_check_true
private theorem batch8226Part008_window8_piece1377 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1377=true := by kernel_check_true
private theorem batch8226Part008_window8_piece1378 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1378=true := by kernel_check_true
private theorem batch8226Part008_window8_piece1379 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1379=true := by kernel_check_true
private theorem batch8226Part008_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 344 = true :=
  (join_windows (step := 48) (j := 344) (join_windows (step := 24) (j := 688) batch8226Part008_window8_piece1376 batch8226Part008_window8_piece1377) (join_windows (step := 24) (j := 689) batch8226Part008_window8_piece1378 batch8226Part008_window8_piece1379))
private theorem batch8226Part008_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 9 = true := Projected.grow batch8226Part008_through7 batch8226Part008_window8
private theorem batch8226Part008_window9_piece1380 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1380=true := by kernel_check_true
private theorem batch8226Part008_window9_piece1381 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1381=true := by kernel_check_true
private theorem batch8226Part008_window9_piece1382 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1382=true := by kernel_check_true
private theorem batch8226Part008_window9_piece1383 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1383=true := by kernel_check_true
private theorem batch8226Part008_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 345 = true :=
  (join_windows (step := 48) (j := 345) (join_windows (step := 24) (j := 690) batch8226Part008_window9_piece1380 batch8226Part008_window9_piece1381) (join_windows (step := 24) (j := 691) batch8226Part008_window9_piece1382 batch8226Part008_window9_piece1383))
private theorem batch8226Part008_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 10 = true := Projected.grow batch8226Part008_through8 batch8226Part008_window9
private theorem batch8226Part008_window10_piece1384 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1384=true := by kernel_check_true
private theorem batch8226Part008_window10_piece1385 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1385=true := by kernel_check_true
private theorem batch8226Part008_window10_piece1386 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1386=true := by kernel_check_true
private theorem batch8226Part008_window10_piece1387 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1387=true := by kernel_check_true
private theorem batch8226Part008_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 346 = true :=
  (join_windows (step := 48) (j := 346) (join_windows (step := 24) (j := 692) batch8226Part008_window10_piece1384 batch8226Part008_window10_piece1385) (join_windows (step := 24) (j := 693) batch8226Part008_window10_piece1386 batch8226Part008_window10_piece1387))
private theorem batch8226Part008_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 11 = true := Projected.grow batch8226Part008_through9 batch8226Part008_window10
private theorem batch8226Part008_window11_piece1388 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1388=true := by kernel_check_true
private theorem batch8226Part008_window11_piece1389 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1389=true := by kernel_check_true
private theorem batch8226Part008_window11_piece1390 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1390=true := by kernel_check_true
private theorem batch8226Part008_window11_piece1391 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1391=true := by kernel_check_true
private theorem batch8226Part008_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 347 = true :=
  (join_windows (step := 48) (j := 347) (join_windows (step := 24) (j := 694) batch8226Part008_window11_piece1388 batch8226Part008_window11_piece1389) (join_windows (step := 24) (j := 695) batch8226Part008_window11_piece1390 batch8226Part008_window11_piece1391))
private theorem batch8226Part008_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 12 = true := Projected.grow batch8226Part008_through10 batch8226Part008_window11
private theorem batch8226Part008_window12_piece1392 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1392=true := by kernel_check_true
private theorem batch8226Part008_window12_piece1393 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1393=true := by kernel_check_true
private theorem batch8226Part008_window12_piece1394 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1394=true := by kernel_check_true
private theorem batch8226Part008_window12_piece1395 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1395=true := by kernel_check_true
private theorem batch8226Part008_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 348 = true :=
  (join_windows (step := 48) (j := 348) (join_windows (step := 24) (j := 696) batch8226Part008_window12_piece1392 batch8226Part008_window12_piece1393) (join_windows (step := 24) (j := 697) batch8226Part008_window12_piece1394 batch8226Part008_window12_piece1395))
private theorem batch8226Part008_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 13 = true := Projected.grow batch8226Part008_through11 batch8226Part008_window12
private theorem batch8226Part008_window13_piece1396 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1396=true := by kernel_check_true
private theorem batch8226Part008_window13_piece1397 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1397=true := by kernel_check_true
private theorem batch8226Part008_window13_piece1398 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1398=true := by kernel_check_true
private theorem batch8226Part008_window13_piece1399 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1399=true := by kernel_check_true
private theorem batch8226Part008_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 349 = true :=
  (join_windows (step := 48) (j := 349) (join_windows (step := 24) (j := 698) batch8226Part008_window13_piece1396 batch8226Part008_window13_piece1397) (join_windows (step := 24) (j := 699) batch8226Part008_window13_piece1398 batch8226Part008_window13_piece1399))
private theorem batch8226Part008_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 14 = true := Projected.grow batch8226Part008_through12 batch8226Part008_window13
private theorem batch8226Part008_window14_piece1400 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1400=true := by kernel_check_true
private theorem batch8226Part008_window14_piece1401 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1401=true := by kernel_check_true
private theorem batch8226Part008_window14_piece1402 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1402=true := by kernel_check_true
private theorem batch8226Part008_window14_piece1403 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1403=true := by kernel_check_true
private theorem batch8226Part008_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 350 = true :=
  (join_windows (step := 48) (j := 350) (join_windows (step := 24) (j := 700) batch8226Part008_window14_piece1400 batch8226Part008_window14_piece1401) (join_windows (step := 24) (j := 701) batch8226Part008_window14_piece1402 batch8226Part008_window14_piece1403))
private theorem batch8226Part008_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 15 = true := Projected.grow batch8226Part008_through13 batch8226Part008_window14
private theorem batch8226Part008_window15_piece1404 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1404=true := by kernel_check_true
private theorem batch8226Part008_window15_piece1405 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1405=true := by kernel_check_true
private theorem batch8226Part008_window15_piece1406 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1406=true := by kernel_check_true
private theorem batch8226Part008_window15_piece1407 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1407=true := by kernel_check_true
private theorem batch8226Part008_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 351 = true :=
  (join_windows (step := 48) (j := 351) (join_windows (step := 24) (j := 702) batch8226Part008_window15_piece1404 batch8226Part008_window15_piece1405) (join_windows (step := 24) (j := 703) batch8226Part008_window15_piece1406 batch8226Part008_window15_piece1407))
private theorem batch8226Part008_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 16 = true := Projected.grow batch8226Part008_through14 batch8226Part008_window15
private theorem batch8226Part008_window16_piece1408 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1408=true := by kernel_check_true
private theorem batch8226Part008_window16_piece1409 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1409=true := by kernel_check_true
private theorem batch8226Part008_window16_piece1410 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1410=true := by kernel_check_true
private theorem batch8226Part008_window16_piece1411 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1411=true := by kernel_check_true
private theorem batch8226Part008_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 352 = true :=
  (join_windows (step := 48) (j := 352) (join_windows (step := 24) (j := 704) batch8226Part008_window16_piece1408 batch8226Part008_window16_piece1409) (join_windows (step := 24) (j := 705) batch8226Part008_window16_piece1410 batch8226Part008_window16_piece1411))
private theorem batch8226Part008_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 17 = true := Projected.grow batch8226Part008_through15 batch8226Part008_window16
private theorem batch8226Part008_window17_piece1412 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1412=true := by kernel_check_true
private theorem batch8226Part008_window17_piece1413 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1413=true := by kernel_check_true
private theorem batch8226Part008_window17_piece1414 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1414=true := by kernel_check_true
private theorem batch8226Part008_window17_piece1415 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1415=true := by kernel_check_true
private theorem batch8226Part008_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 353 = true :=
  (join_windows (step := 48) (j := 353) (join_windows (step := 24) (j := 706) batch8226Part008_window17_piece1412 batch8226Part008_window17_piece1413) (join_windows (step := 24) (j := 707) batch8226Part008_window17_piece1414 batch8226Part008_window17_piece1415))
private theorem batch8226Part008_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 18 = true := Projected.grow batch8226Part008_through16 batch8226Part008_window17
private theorem batch8226Part008_window18_piece1416 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1416=true := by kernel_check_true
private theorem batch8226Part008_window18_piece1417 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1417=true := by kernel_check_true
private theorem batch8226Part008_window18_piece1418 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1418=true := by kernel_check_true
private theorem batch8226Part008_window18_piece1419 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1419=true := by kernel_check_true
private theorem batch8226Part008_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 354 = true :=
  (join_windows (step := 48) (j := 354) (join_windows (step := 24) (j := 708) batch8226Part008_window18_piece1416 batch8226Part008_window18_piece1417) (join_windows (step := 24) (j := 709) batch8226Part008_window18_piece1418 batch8226Part008_window18_piece1419))
private theorem batch8226Part008_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 19 = true := Projected.grow batch8226Part008_through17 batch8226Part008_window18
private theorem batch8226Part008_window19_piece1420 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1420=true := by kernel_check_true
private theorem batch8226Part008_window19_piece1421 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1421=true := by kernel_check_true
private theorem batch8226Part008_window19_piece1422 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1422=true := by kernel_check_true
private theorem batch8226Part008_window19_piece1423 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1423=true := by kernel_check_true
private theorem batch8226Part008_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 355 = true :=
  (join_windows (step := 48) (j := 355) (join_windows (step := 24) (j := 710) batch8226Part008_window19_piece1420 batch8226Part008_window19_piece1421) (join_windows (step := 24) (j := 711) batch8226Part008_window19_piece1422 batch8226Part008_window19_piece1423))
private theorem batch8226Part008_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 20 = true := Projected.grow batch8226Part008_through18 batch8226Part008_window19
private theorem batch8226Part008_window20_piece1424 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1424=true := by kernel_check_true
private theorem batch8226Part008_window20_piece1425 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1425=true := by kernel_check_true
private theorem batch8226Part008_window20_piece1426 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1426=true := by kernel_check_true
private theorem batch8226Part008_window20_piece1427 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1427=true := by kernel_check_true
private theorem batch8226Part008_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 356 = true :=
  (join_windows (step := 48) (j := 356) (join_windows (step := 24) (j := 712) batch8226Part008_window20_piece1424 batch8226Part008_window20_piece1425) (join_windows (step := 24) (j := 713) batch8226Part008_window20_piece1426 batch8226Part008_window20_piece1427))
private theorem batch8226Part008_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 21 = true := Projected.grow batch8226Part008_through19 batch8226Part008_window20
private theorem batch8226Part008_window21_piece1428 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1428=true := by kernel_check_true
private theorem batch8226Part008_window21_piece1429 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1429=true := by kernel_check_true
private theorem batch8226Part008_window21_piece1430 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1430=true := by kernel_check_true
private theorem batch8226Part008_window21_piece1431 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1431=true := by kernel_check_true
private theorem batch8226Part008_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 357 = true :=
  (join_windows (step := 48) (j := 357) (join_windows (step := 24) (j := 714) batch8226Part008_window21_piece1428 batch8226Part008_window21_piece1429) (join_windows (step := 24) (j := 715) batch8226Part008_window21_piece1430 batch8226Part008_window21_piece1431))
private theorem batch8226Part008_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 22 = true := Projected.grow batch8226Part008_through20 batch8226Part008_window21
private theorem batch8226Part008_window22_piece1432 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1432=true := by kernel_check_true
private theorem batch8226Part008_window22_piece1433 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1433=true := by kernel_check_true
private theorem batch8226Part008_window22_piece1434 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1434=true := by kernel_check_true
private theorem batch8226Part008_window22_piece1435 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1435=true := by kernel_check_true
private theorem batch8226Part008_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 358 = true :=
  (join_windows (step := 48) (j := 358) (join_windows (step := 24) (j := 716) batch8226Part008_window22_piece1432 batch8226Part008_window22_piece1433) (join_windows (step := 24) (j := 717) batch8226Part008_window22_piece1434 batch8226Part008_window22_piece1435))
private theorem batch8226Part008_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 23 = true := Projected.grow batch8226Part008_through21 batch8226Part008_window22
private theorem batch8226Part008_window23_piece1436 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1436=true := by kernel_check_true
private theorem batch8226Part008_window23_piece1437 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1437=true := by kernel_check_true
private theorem batch8226Part008_window23_piece1438 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1438=true := by kernel_check_true
private theorem batch8226Part008_window23_piece1439 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1439=true := by kernel_check_true
private theorem batch8226Part008_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 359 = true :=
  (join_windows (step := 48) (j := 359) (join_windows (step := 24) (j := 718) batch8226Part008_window23_piece1436 batch8226Part008_window23_piece1437) (join_windows (step := 24) (j := 719) batch8226Part008_window23_piece1438 batch8226Part008_window23_piece1439))
private theorem batch8226Part008_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 24 = true := Projected.grow batch8226Part008_through22 batch8226Part008_window23
private theorem batch8226Part008_window24_piece1440 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1440=true := by kernel_check_true
private theorem batch8226Part008_window24_piece1441 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1441=true := by kernel_check_true
private theorem batch8226Part008_window24_piece1442 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1442=true := by kernel_check_true
private theorem batch8226Part008_window24_piece1443 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1443=true := by kernel_check_true
private theorem batch8226Part008_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 360 = true :=
  (join_windows (step := 48) (j := 360) (join_windows (step := 24) (j := 720) batch8226Part008_window24_piece1440 batch8226Part008_window24_piece1441) (join_windows (step := 24) (j := 721) batch8226Part008_window24_piece1442 batch8226Part008_window24_piece1443))
private theorem batch8226Part008_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 25 = true := Projected.grow batch8226Part008_through23 batch8226Part008_window24
private theorem batch8226Part008_window25_piece1444 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1444=true := by kernel_check_true
private theorem batch8226Part008_window25_piece1445 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1445=true := by kernel_check_true
private theorem batch8226Part008_window25_piece1446 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1446=true := by kernel_check_true
private theorem batch8226Part008_window25_piece1447 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1447=true := by kernel_check_true
private theorem batch8226Part008_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 361 = true :=
  (join_windows (step := 48) (j := 361) (join_windows (step := 24) (j := 722) batch8226Part008_window25_piece1444 batch8226Part008_window25_piece1445) (join_windows (step := 24) (j := 723) batch8226Part008_window25_piece1446 batch8226Part008_window25_piece1447))
private theorem batch8226Part008_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 26 = true := Projected.grow batch8226Part008_through24 batch8226Part008_window25
private theorem batch8226Part008_window26_piece1448 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1448=true := by kernel_check_true
private theorem batch8226Part008_window26_piece1449 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1449=true := by kernel_check_true
private theorem batch8226Part008_window26_piece1450 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1450=true := by kernel_check_true
private theorem batch8226Part008_window26_piece1451 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1451=true := by kernel_check_true
private theorem batch8226Part008_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 362 = true :=
  (join_windows (step := 48) (j := 362) (join_windows (step := 24) (j := 724) batch8226Part008_window26_piece1448 batch8226Part008_window26_piece1449) (join_windows (step := 24) (j := 725) batch8226Part008_window26_piece1450 batch8226Part008_window26_piece1451))
private theorem batch8226Part008_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 27 = true := Projected.grow batch8226Part008_through25 batch8226Part008_window26
private theorem batch8226Part008_window27_piece1452 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1452=true := by kernel_check_true
private theorem batch8226Part008_window27_piece1453 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1453=true := by kernel_check_true
private theorem batch8226Part008_window27_piece1454 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1454=true := by kernel_check_true
private theorem batch8226Part008_window27_piece1455 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1455=true := by kernel_check_true
private theorem batch8226Part008_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 363 = true :=
  (join_windows (step := 48) (j := 363) (join_windows (step := 24) (j := 726) batch8226Part008_window27_piece1452 batch8226Part008_window27_piece1453) (join_windows (step := 24) (j := 727) batch8226Part008_window27_piece1454 batch8226Part008_window27_piece1455))
private theorem batch8226Part008_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 28 = true := Projected.grow batch8226Part008_through26 batch8226Part008_window27
private theorem batch8226Part008_window28_piece1456 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1456=true := by kernel_check_true
private theorem batch8226Part008_window28_piece1457 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1457=true := by kernel_check_true
private theorem batch8226Part008_window28_piece1458 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1458=true := by kernel_check_true
private theorem batch8226Part008_window28_piece1459 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1459=true := by kernel_check_true
private theorem batch8226Part008_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 364 = true :=
  (join_windows (step := 48) (j := 364) (join_windows (step := 24) (j := 728) batch8226Part008_window28_piece1456 batch8226Part008_window28_piece1457) (join_windows (step := 24) (j := 729) batch8226Part008_window28_piece1458 batch8226Part008_window28_piece1459))
private theorem batch8226Part008_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 29 = true := Projected.grow batch8226Part008_through27 batch8226Part008_window28
private theorem batch8226Part008_window29_piece1460 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1460=true := by kernel_check_true
private theorem batch8226Part008_window29_piece1461 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1461=true := by kernel_check_true
private theorem batch8226Part008_window29_piece1462 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1462=true := by kernel_check_true
private theorem batch8226Part008_window29_piece1463 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1463=true := by kernel_check_true
private theorem batch8226Part008_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 365 = true :=
  (join_windows (step := 48) (j := 365) (join_windows (step := 24) (j := 730) batch8226Part008_window29_piece1460 batch8226Part008_window29_piece1461) (join_windows (step := 24) (j := 731) batch8226Part008_window29_piece1462 batch8226Part008_window29_piece1463))
private theorem batch8226Part008_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 30 = true := Projected.grow batch8226Part008_through28 batch8226Part008_window29
private theorem batch8226Part008_window30_piece1464 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1464=true := by kernel_check_true
private theorem batch8226Part008_window30_piece1465 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1465=true := by kernel_check_true
private theorem batch8226Part008_window30_piece1466 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1466=true := by kernel_check_true
private theorem batch8226Part008_window30_piece1467 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1467=true := by kernel_check_true
private theorem batch8226Part008_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 366 = true :=
  (join_windows (step := 48) (j := 366) (join_windows (step := 24) (j := 732) batch8226Part008_window30_piece1464 batch8226Part008_window30_piece1465) (join_windows (step := 24) (j := 733) batch8226Part008_window30_piece1466 batch8226Part008_window30_piece1467))
private theorem batch8226Part008_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 31 = true := Projected.grow batch8226Part008_through29 batch8226Part008_window30
private theorem batch8226Part008_window31_piece1468 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1468=true := by kernel_check_true
private theorem batch8226Part008_window31_piece1469 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1469=true := by kernel_check_true
private theorem batch8226Part008_window31_piece1470 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1470=true := by kernel_check_true
private theorem batch8226Part008_window31_piece1471 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1471=true := by kernel_check_true
private theorem batch8226Part008_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 367 = true :=
  (join_windows (step := 48) (j := 367) (join_windows (step := 24) (j := 734) batch8226Part008_window31_piece1468 batch8226Part008_window31_piece1469) (join_windows (step := 24) (j := 735) batch8226Part008_window31_piece1470 batch8226Part008_window31_piece1471))
private theorem batch8226Part008_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 32 = true := Projected.grow batch8226Part008_through30 batch8226Part008_window31
private theorem batch8226Part008_window32_piece1472 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1472=true := by kernel_check_true
private theorem batch8226Part008_window32_piece1473 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1473=true := by kernel_check_true
private theorem batch8226Part008_window32_piece1474 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1474=true := by kernel_check_true
private theorem batch8226Part008_window32_piece1475 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1475=true := by kernel_check_true
private theorem batch8226Part008_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 368 = true :=
  (join_windows (step := 48) (j := 368) (join_windows (step := 24) (j := 736) batch8226Part008_window32_piece1472 batch8226Part008_window32_piece1473) (join_windows (step := 24) (j := 737) batch8226Part008_window32_piece1474 batch8226Part008_window32_piece1475))
private theorem batch8226Part008_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 33 = true := Projected.grow batch8226Part008_through31 batch8226Part008_window32
private theorem batch8226Part008_window33_piece1476 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1476=true := by kernel_check_true
private theorem batch8226Part008_window33_piece1477 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1477=true := by kernel_check_true
private theorem batch8226Part008_window33_piece1478 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1478=true := by kernel_check_true
private theorem batch8226Part008_window33_piece1479 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1479=true := by kernel_check_true
private theorem batch8226Part008_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 369 = true :=
  (join_windows (step := 48) (j := 369) (join_windows (step := 24) (j := 738) batch8226Part008_window33_piece1476 batch8226Part008_window33_piece1477) (join_windows (step := 24) (j := 739) batch8226Part008_window33_piece1478 batch8226Part008_window33_piece1479))
private theorem batch8226Part008_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 34 = true := Projected.grow batch8226Part008_through32 batch8226Part008_window33
private theorem batch8226Part008_window34_piece1480 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1480=true := by kernel_check_true
private theorem batch8226Part008_window34_piece1481 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1481=true := by kernel_check_true
private theorem batch8226Part008_window34_piece1482 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1482=true := by kernel_check_true
private theorem batch8226Part008_window34_piece1483 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1483=true := by kernel_check_true
private theorem batch8226Part008_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 370 = true :=
  (join_windows (step := 48) (j := 370) (join_windows (step := 24) (j := 740) batch8226Part008_window34_piece1480 batch8226Part008_window34_piece1481) (join_windows (step := 24) (j := 741) batch8226Part008_window34_piece1482 batch8226Part008_window34_piece1483))
private theorem batch8226Part008_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 35 = true := Projected.grow batch8226Part008_through33 batch8226Part008_window34
private theorem batch8226Part008_window35_piece1484 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1484=true := by kernel_check_true
private theorem batch8226Part008_window35_piece1485 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1485=true := by kernel_check_true
private theorem batch8226Part008_window35_piece1486 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1486=true := by kernel_check_true
private theorem batch8226Part008_window35_piece1487 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1487=true := by kernel_check_true
private theorem batch8226Part008_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 371 = true :=
  (join_windows (step := 48) (j := 371) (join_windows (step := 24) (j := 742) batch8226Part008_window35_piece1484 batch8226Part008_window35_piece1485) (join_windows (step := 24) (j := 743) batch8226Part008_window35_piece1486 batch8226Part008_window35_piece1487))
private theorem batch8226Part008_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 36 = true := Projected.grow batch8226Part008_through34 batch8226Part008_window35
private theorem batch8226Part008_window36_piece1488 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1488=true := by kernel_check_true
private theorem batch8226Part008_window36_piece1489 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1489=true := by kernel_check_true
private theorem batch8226Part008_window36_piece1490 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1490=true := by kernel_check_true
private theorem batch8226Part008_window36_piece1491 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1491=true := by kernel_check_true
private theorem batch8226Part008_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 372 = true :=
  (join_windows (step := 48) (j := 372) (join_windows (step := 24) (j := 744) batch8226Part008_window36_piece1488 batch8226Part008_window36_piece1489) (join_windows (step := 24) (j := 745) batch8226Part008_window36_piece1490 batch8226Part008_window36_piece1491))
private theorem batch8226Part008_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 37 = true := Projected.grow batch8226Part008_through35 batch8226Part008_window36
private theorem batch8226Part008_window37_piece1492 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1492=true := by kernel_check_true
private theorem batch8226Part008_window37_piece1493 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1493=true := by kernel_check_true
private theorem batch8226Part008_window37_piece1494 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1494=true := by kernel_check_true
private theorem batch8226Part008_window37_piece1495 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1495=true := by kernel_check_true
private theorem batch8226Part008_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 373 = true :=
  (join_windows (step := 48) (j := 373) (join_windows (step := 24) (j := 746) batch8226Part008_window37_piece1492 batch8226Part008_window37_piece1493) (join_windows (step := 24) (j := 747) batch8226Part008_window37_piece1494 batch8226Part008_window37_piece1495))
private theorem batch8226Part008_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 38 = true := Projected.grow batch8226Part008_through36 batch8226Part008_window37
private theorem batch8226Part008_window38_piece1496 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1496=true := by kernel_check_true
private theorem batch8226Part008_window38_piece1497 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1497=true := by kernel_check_true
private theorem batch8226Part008_window38_piece1498 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1498=true := by kernel_check_true
private theorem batch8226Part008_window38_piece1499 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1499=true := by kernel_check_true
private theorem batch8226Part008_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 374 = true :=
  (join_windows (step := 48) (j := 374) (join_windows (step := 24) (j := 748) batch8226Part008_window38_piece1496 batch8226Part008_window38_piece1497) (join_windows (step := 24) (j := 749) batch8226Part008_window38_piece1498 batch8226Part008_window38_piece1499))
private theorem batch8226Part008_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 39 = true := Projected.grow batch8226Part008_through37 batch8226Part008_window38
private theorem batch8226Part008_window39_piece1500 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1500=true := by kernel_check_true
private theorem batch8226Part008_window39_piece1501 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1501=true := by kernel_check_true
private theorem batch8226Part008_window39_piece1502 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1502=true := by kernel_check_true
private theorem batch8226Part008_window39_piece1503 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1503=true := by kernel_check_true
private theorem batch8226Part008_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 375 = true :=
  (join_windows (step := 48) (j := 375) (join_windows (step := 24) (j := 750) batch8226Part008_window39_piece1500 batch8226Part008_window39_piece1501) (join_windows (step := 24) (j := 751) batch8226Part008_window39_piece1502 batch8226Part008_window39_piece1503))
private theorem batch8226Part008_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 40 = true := Projected.grow batch8226Part008_through38 batch8226Part008_window39
private theorem batch8226Part008_window40_piece1504 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1504=true := by kernel_check_true
private theorem batch8226Part008_window40_piece1505 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1505=true := by kernel_check_true
private theorem batch8226Part008_window40_piece1506 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1506=true := by kernel_check_true
private theorem batch8226Part008_window40_piece1507 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1507=true := by kernel_check_true
private theorem batch8226Part008_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 376 = true :=
  (join_windows (step := 48) (j := 376) (join_windows (step := 24) (j := 752) batch8226Part008_window40_piece1504 batch8226Part008_window40_piece1505) (join_windows (step := 24) (j := 753) batch8226Part008_window40_piece1506 batch8226Part008_window40_piece1507))
private theorem batch8226Part008_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 41 = true := Projected.grow batch8226Part008_through39 batch8226Part008_window40
private theorem batch8226Part008_window41_piece1508 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1508=true := by kernel_check_true
private theorem batch8226Part008_window41_piece1509 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1509=true := by kernel_check_true
private theorem batch8226Part008_window41_piece1510 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1510=true := by kernel_check_true
private theorem batch8226Part008_window41_piece1511 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1511=true := by kernel_check_true
private theorem batch8226Part008_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 377 = true :=
  (join_windows (step := 48) (j := 377) (join_windows (step := 24) (j := 754) batch8226Part008_window41_piece1508 batch8226Part008_window41_piece1509) (join_windows (step := 24) (j := 755) batch8226Part008_window41_piece1510 batch8226Part008_window41_piece1511))
private theorem batch8226Part008_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 42 = true := Projected.grow batch8226Part008_through40 batch8226Part008_window41
theorem batch8226Part008 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 336 42 = true := batch8226Part008_through41

end Levine.BookPair.IntegerChecks
