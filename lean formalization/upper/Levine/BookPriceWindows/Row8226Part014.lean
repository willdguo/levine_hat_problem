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


private theorem batch8226Part014_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 0 = true := rfl
private theorem batch8226Part014_window0_piece2352 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2352=true := by kernel_check_true
private theorem batch8226Part014_window0_piece2353 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2353=true := by kernel_check_true
private theorem batch8226Part014_window0_piece2354 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2354=true := by kernel_check_true
private theorem batch8226Part014_window0_piece2355 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2355=true := by kernel_check_true
private theorem batch8226Part014_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 = true :=
  (join_windows (step := 48) (j := 588) (join_windows (step := 24) (j := 1176) batch8226Part014_window0_piece2352 batch8226Part014_window0_piece2353) (join_windows (step := 24) (j := 1177) batch8226Part014_window0_piece2354 batch8226Part014_window0_piece2355))
private theorem batch8226Part014_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 1 = true := Projected.grow batch8226Part014_initial batch8226Part014_window0
private theorem batch8226Part014_window1_piece2356 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2356=true := by kernel_check_true
private theorem batch8226Part014_window1_piece2357 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2357=true := by kernel_check_true
private theorem batch8226Part014_window1_piece2358 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2358=true := by kernel_check_true
private theorem batch8226Part014_window1_piece2359 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2359=true := by kernel_check_true
private theorem batch8226Part014_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 589 = true :=
  (join_windows (step := 48) (j := 589) (join_windows (step := 24) (j := 1178) batch8226Part014_window1_piece2356 batch8226Part014_window1_piece2357) (join_windows (step := 24) (j := 1179) batch8226Part014_window1_piece2358 batch8226Part014_window1_piece2359))
private theorem batch8226Part014_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 2 = true := Projected.grow batch8226Part014_through0 batch8226Part014_window1
private theorem batch8226Part014_window2_piece2360 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2360=true := by kernel_check_true
private theorem batch8226Part014_window2_piece2361 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2361=true := by kernel_check_true
private theorem batch8226Part014_window2_piece2362 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2362=true := by kernel_check_true
private theorem batch8226Part014_window2_piece2363 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2363=true := by kernel_check_true
private theorem batch8226Part014_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 590 = true :=
  (join_windows (step := 48) (j := 590) (join_windows (step := 24) (j := 1180) batch8226Part014_window2_piece2360 batch8226Part014_window2_piece2361) (join_windows (step := 24) (j := 1181) batch8226Part014_window2_piece2362 batch8226Part014_window2_piece2363))
private theorem batch8226Part014_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 3 = true := Projected.grow batch8226Part014_through1 batch8226Part014_window2
private theorem batch8226Part014_window3_piece2364 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2364=true := by kernel_check_true
private theorem batch8226Part014_window3_piece2365 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2365=true := by kernel_check_true
private theorem batch8226Part014_window3_piece2366 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2366=true := by kernel_check_true
private theorem batch8226Part014_window3_piece2367 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2367=true := by kernel_check_true
private theorem batch8226Part014_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 591 = true :=
  (join_windows (step := 48) (j := 591) (join_windows (step := 24) (j := 1182) batch8226Part014_window3_piece2364 batch8226Part014_window3_piece2365) (join_windows (step := 24) (j := 1183) batch8226Part014_window3_piece2366 batch8226Part014_window3_piece2367))
private theorem batch8226Part014_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 4 = true := Projected.grow batch8226Part014_through2 batch8226Part014_window3
private theorem batch8226Part014_window4_piece2368 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2368=true := by kernel_check_true
private theorem batch8226Part014_window4_piece2369 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2369=true := by kernel_check_true
private theorem batch8226Part014_window4_piece2370 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2370=true := by kernel_check_true
private theorem batch8226Part014_window4_piece2371 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2371=true := by kernel_check_true
private theorem batch8226Part014_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 592 = true :=
  (join_windows (step := 48) (j := 592) (join_windows (step := 24) (j := 1184) batch8226Part014_window4_piece2368 batch8226Part014_window4_piece2369) (join_windows (step := 24) (j := 1185) batch8226Part014_window4_piece2370 batch8226Part014_window4_piece2371))
private theorem batch8226Part014_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 5 = true := Projected.grow batch8226Part014_through3 batch8226Part014_window4
private theorem batch8226Part014_window5_piece2372 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2372=true := by kernel_check_true
private theorem batch8226Part014_window5_piece2373 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2373=true := by kernel_check_true
private theorem batch8226Part014_window5_piece2374 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2374=true := by kernel_check_true
private theorem batch8226Part014_window5_piece2375 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2375=true := by kernel_check_true
private theorem batch8226Part014_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 593 = true :=
  (join_windows (step := 48) (j := 593) (join_windows (step := 24) (j := 1186) batch8226Part014_window5_piece2372 batch8226Part014_window5_piece2373) (join_windows (step := 24) (j := 1187) batch8226Part014_window5_piece2374 batch8226Part014_window5_piece2375))
private theorem batch8226Part014_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 6 = true := Projected.grow batch8226Part014_through4 batch8226Part014_window5
private theorem batch8226Part014_window6_piece2376 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2376=true := by kernel_check_true
private theorem batch8226Part014_window6_piece2377 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2377=true := by kernel_check_true
private theorem batch8226Part014_window6_piece2378 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2378=true := by kernel_check_true
private theorem batch8226Part014_window6_piece2379 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2379=true := by kernel_check_true
private theorem batch8226Part014_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 594 = true :=
  (join_windows (step := 48) (j := 594) (join_windows (step := 24) (j := 1188) batch8226Part014_window6_piece2376 batch8226Part014_window6_piece2377) (join_windows (step := 24) (j := 1189) batch8226Part014_window6_piece2378 batch8226Part014_window6_piece2379))
private theorem batch8226Part014_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 7 = true := Projected.grow batch8226Part014_through5 batch8226Part014_window6
private theorem batch8226Part014_window7_piece2380 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2380=true := by kernel_check_true
private theorem batch8226Part014_window7_piece2381 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2381=true := by kernel_check_true
private theorem batch8226Part014_window7_piece2382 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2382=true := by kernel_check_true
private theorem batch8226Part014_window7_piece2383 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2383=true := by kernel_check_true
private theorem batch8226Part014_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 595 = true :=
  (join_windows (step := 48) (j := 595) (join_windows (step := 24) (j := 1190) batch8226Part014_window7_piece2380 batch8226Part014_window7_piece2381) (join_windows (step := 24) (j := 1191) batch8226Part014_window7_piece2382 batch8226Part014_window7_piece2383))
private theorem batch8226Part014_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 8 = true := Projected.grow batch8226Part014_through6 batch8226Part014_window7
private theorem batch8226Part014_window8_piece2384 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2384=true := by kernel_check_true
private theorem batch8226Part014_window8_piece2385 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2385=true := by kernel_check_true
private theorem batch8226Part014_window8_piece2386 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2386=true := by kernel_check_true
private theorem batch8226Part014_window8_piece2387 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2387=true := by kernel_check_true
private theorem batch8226Part014_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 596 = true :=
  (join_windows (step := 48) (j := 596) (join_windows (step := 24) (j := 1192) batch8226Part014_window8_piece2384 batch8226Part014_window8_piece2385) (join_windows (step := 24) (j := 1193) batch8226Part014_window8_piece2386 batch8226Part014_window8_piece2387))
private theorem batch8226Part014_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 9 = true := Projected.grow batch8226Part014_through7 batch8226Part014_window8
private theorem batch8226Part014_window9_piece2388 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2388=true := by kernel_check_true
private theorem batch8226Part014_window9_piece2389 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2389=true := by kernel_check_true
private theorem batch8226Part014_window9_piece2390 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2390=true := by kernel_check_true
private theorem batch8226Part014_window9_piece2391 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2391=true := by kernel_check_true
private theorem batch8226Part014_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 597 = true :=
  (join_windows (step := 48) (j := 597) (join_windows (step := 24) (j := 1194) batch8226Part014_window9_piece2388 batch8226Part014_window9_piece2389) (join_windows (step := 24) (j := 1195) batch8226Part014_window9_piece2390 batch8226Part014_window9_piece2391))
private theorem batch8226Part014_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 10 = true := Projected.grow batch8226Part014_through8 batch8226Part014_window9
private theorem batch8226Part014_window10_piece2392 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2392=true := by kernel_check_true
private theorem batch8226Part014_window10_piece2393 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2393=true := by kernel_check_true
private theorem batch8226Part014_window10_piece2394 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2394=true := by kernel_check_true
private theorem batch8226Part014_window10_piece2395 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2395=true := by kernel_check_true
private theorem batch8226Part014_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 598 = true :=
  (join_windows (step := 48) (j := 598) (join_windows (step := 24) (j := 1196) batch8226Part014_window10_piece2392 batch8226Part014_window10_piece2393) (join_windows (step := 24) (j := 1197) batch8226Part014_window10_piece2394 batch8226Part014_window10_piece2395))
private theorem batch8226Part014_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 11 = true := Projected.grow batch8226Part014_through9 batch8226Part014_window10
private theorem batch8226Part014_window11_piece2396 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2396=true := by kernel_check_true
private theorem batch8226Part014_window11_piece2397 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2397=true := by kernel_check_true
private theorem batch8226Part014_window11_piece2398 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2398=true := by kernel_check_true
private theorem batch8226Part014_window11_piece2399 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2399=true := by kernel_check_true
private theorem batch8226Part014_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 599 = true :=
  (join_windows (step := 48) (j := 599) (join_windows (step := 24) (j := 1198) batch8226Part014_window11_piece2396 batch8226Part014_window11_piece2397) (join_windows (step := 24) (j := 1199) batch8226Part014_window11_piece2398 batch8226Part014_window11_piece2399))
private theorem batch8226Part014_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 12 = true := Projected.grow batch8226Part014_through10 batch8226Part014_window11
private theorem batch8226Part014_window12_piece2400 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2400=true := by kernel_check_true
private theorem batch8226Part014_window12_piece2401 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2401=true := by kernel_check_true
private theorem batch8226Part014_window12_piece2402 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2402=true := by kernel_check_true
private theorem batch8226Part014_window12_piece2403 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2403=true := by kernel_check_true
private theorem batch8226Part014_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 600 = true :=
  (join_windows (step := 48) (j := 600) (join_windows (step := 24) (j := 1200) batch8226Part014_window12_piece2400 batch8226Part014_window12_piece2401) (join_windows (step := 24) (j := 1201) batch8226Part014_window12_piece2402 batch8226Part014_window12_piece2403))
private theorem batch8226Part014_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 13 = true := Projected.grow batch8226Part014_through11 batch8226Part014_window12
private theorem batch8226Part014_window13_piece2404 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2404=true := by kernel_check_true
private theorem batch8226Part014_window13_piece2405 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2405=true := by kernel_check_true
private theorem batch8226Part014_window13_piece2406 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2406=true := by kernel_check_true
private theorem batch8226Part014_window13_piece2407 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2407=true := by kernel_check_true
private theorem batch8226Part014_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 601 = true :=
  (join_windows (step := 48) (j := 601) (join_windows (step := 24) (j := 1202) batch8226Part014_window13_piece2404 batch8226Part014_window13_piece2405) (join_windows (step := 24) (j := 1203) batch8226Part014_window13_piece2406 batch8226Part014_window13_piece2407))
private theorem batch8226Part014_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 14 = true := Projected.grow batch8226Part014_through12 batch8226Part014_window13
private theorem batch8226Part014_window14_piece2408 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2408=true := by kernel_check_true
private theorem batch8226Part014_window14_piece2409 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2409=true := by kernel_check_true
private theorem batch8226Part014_window14_piece2410 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2410=true := by kernel_check_true
private theorem batch8226Part014_window14_piece2411 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2411=true := by kernel_check_true
private theorem batch8226Part014_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 602 = true :=
  (join_windows (step := 48) (j := 602) (join_windows (step := 24) (j := 1204) batch8226Part014_window14_piece2408 batch8226Part014_window14_piece2409) (join_windows (step := 24) (j := 1205) batch8226Part014_window14_piece2410 batch8226Part014_window14_piece2411))
private theorem batch8226Part014_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 15 = true := Projected.grow batch8226Part014_through13 batch8226Part014_window14
private theorem batch8226Part014_window15_piece2412 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2412=true := by kernel_check_true
private theorem batch8226Part014_window15_piece2413 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2413=true := by kernel_check_true
private theorem batch8226Part014_window15_piece2414 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2414=true := by kernel_check_true
private theorem batch8226Part014_window15_piece2415 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2415=true := by kernel_check_true
private theorem batch8226Part014_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 603 = true :=
  (join_windows (step := 48) (j := 603) (join_windows (step := 24) (j := 1206) batch8226Part014_window15_piece2412 batch8226Part014_window15_piece2413) (join_windows (step := 24) (j := 1207) batch8226Part014_window15_piece2414 batch8226Part014_window15_piece2415))
private theorem batch8226Part014_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 16 = true := Projected.grow batch8226Part014_through14 batch8226Part014_window15
private theorem batch8226Part014_window16_piece2416 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2416=true := by kernel_check_true
private theorem batch8226Part014_window16_piece2417 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2417=true := by kernel_check_true
private theorem batch8226Part014_window16_piece2418 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2418=true := by kernel_check_true
private theorem batch8226Part014_window16_piece2419 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2419=true := by kernel_check_true
private theorem batch8226Part014_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 604 = true :=
  (join_windows (step := 48) (j := 604) (join_windows (step := 24) (j := 1208) batch8226Part014_window16_piece2416 batch8226Part014_window16_piece2417) (join_windows (step := 24) (j := 1209) batch8226Part014_window16_piece2418 batch8226Part014_window16_piece2419))
private theorem batch8226Part014_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 17 = true := Projected.grow batch8226Part014_through15 batch8226Part014_window16
private theorem batch8226Part014_window17_piece2420 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2420=true := by kernel_check_true
private theorem batch8226Part014_window17_piece2421 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2421=true := by kernel_check_true
private theorem batch8226Part014_window17_piece2422 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2422=true := by kernel_check_true
private theorem batch8226Part014_window17_piece2423 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2423=true := by kernel_check_true
private theorem batch8226Part014_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 605 = true :=
  (join_windows (step := 48) (j := 605) (join_windows (step := 24) (j := 1210) batch8226Part014_window17_piece2420 batch8226Part014_window17_piece2421) (join_windows (step := 24) (j := 1211) batch8226Part014_window17_piece2422 batch8226Part014_window17_piece2423))
private theorem batch8226Part014_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 18 = true := Projected.grow batch8226Part014_through16 batch8226Part014_window17
private theorem batch8226Part014_window18_piece2424 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2424=true := by kernel_check_true
private theorem batch8226Part014_window18_piece2425 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2425=true := by kernel_check_true
private theorem batch8226Part014_window18_piece2426 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2426=true := by kernel_check_true
private theorem batch8226Part014_window18_piece2427 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2427=true := by kernel_check_true
private theorem batch8226Part014_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 606 = true :=
  (join_windows (step := 48) (j := 606) (join_windows (step := 24) (j := 1212) batch8226Part014_window18_piece2424 batch8226Part014_window18_piece2425) (join_windows (step := 24) (j := 1213) batch8226Part014_window18_piece2426 batch8226Part014_window18_piece2427))
private theorem batch8226Part014_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 19 = true := Projected.grow batch8226Part014_through17 batch8226Part014_window18
private theorem batch8226Part014_window19_piece2428 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2428=true := by kernel_check_true
private theorem batch8226Part014_window19_piece2429 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2429=true := by kernel_check_true
private theorem batch8226Part014_window19_piece2430 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2430=true := by kernel_check_true
private theorem batch8226Part014_window19_piece2431 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2431=true := by kernel_check_true
private theorem batch8226Part014_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 607 = true :=
  (join_windows (step := 48) (j := 607) (join_windows (step := 24) (j := 1214) batch8226Part014_window19_piece2428 batch8226Part014_window19_piece2429) (join_windows (step := 24) (j := 1215) batch8226Part014_window19_piece2430 batch8226Part014_window19_piece2431))
private theorem batch8226Part014_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 20 = true := Projected.grow batch8226Part014_through18 batch8226Part014_window19
private theorem batch8226Part014_window20_piece2432 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2432=true := by kernel_check_true
private theorem batch8226Part014_window20_piece2433 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2433=true := by kernel_check_true
private theorem batch8226Part014_window20_piece2434 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2434=true := by kernel_check_true
private theorem batch8226Part014_window20_piece2435 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2435=true := by kernel_check_true
private theorem batch8226Part014_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 608 = true :=
  (join_windows (step := 48) (j := 608) (join_windows (step := 24) (j := 1216) batch8226Part014_window20_piece2432 batch8226Part014_window20_piece2433) (join_windows (step := 24) (j := 1217) batch8226Part014_window20_piece2434 batch8226Part014_window20_piece2435))
private theorem batch8226Part014_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 21 = true := Projected.grow batch8226Part014_through19 batch8226Part014_window20
private theorem batch8226Part014_window21_piece2436 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2436=true := by kernel_check_true
private theorem batch8226Part014_window21_piece2437 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2437=true := by kernel_check_true
private theorem batch8226Part014_window21_piece2438 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2438=true := by kernel_check_true
private theorem batch8226Part014_window21_piece2439 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2439=true := by kernel_check_true
private theorem batch8226Part014_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 609 = true :=
  (join_windows (step := 48) (j := 609) (join_windows (step := 24) (j := 1218) batch8226Part014_window21_piece2436 batch8226Part014_window21_piece2437) (join_windows (step := 24) (j := 1219) batch8226Part014_window21_piece2438 batch8226Part014_window21_piece2439))
private theorem batch8226Part014_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 22 = true := Projected.grow batch8226Part014_through20 batch8226Part014_window21
private theorem batch8226Part014_window22_piece2440 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2440=true := by kernel_check_true
private theorem batch8226Part014_window22_piece2441 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2441=true := by kernel_check_true
private theorem batch8226Part014_window22_piece2442 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2442=true := by kernel_check_true
private theorem batch8226Part014_window22_piece2443 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2443=true := by kernel_check_true
private theorem batch8226Part014_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 610 = true :=
  (join_windows (step := 48) (j := 610) (join_windows (step := 24) (j := 1220) batch8226Part014_window22_piece2440 batch8226Part014_window22_piece2441) (join_windows (step := 24) (j := 1221) batch8226Part014_window22_piece2442 batch8226Part014_window22_piece2443))
private theorem batch8226Part014_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 23 = true := Projected.grow batch8226Part014_through21 batch8226Part014_window22
private theorem batch8226Part014_window23_piece2444 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2444=true := by kernel_check_true
private theorem batch8226Part014_window23_piece2445 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2445=true := by kernel_check_true
private theorem batch8226Part014_window23_piece2446 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2446=true := by kernel_check_true
private theorem batch8226Part014_window23_piece2447 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2447=true := by kernel_check_true
private theorem batch8226Part014_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 611 = true :=
  (join_windows (step := 48) (j := 611) (join_windows (step := 24) (j := 1222) batch8226Part014_window23_piece2444 batch8226Part014_window23_piece2445) (join_windows (step := 24) (j := 1223) batch8226Part014_window23_piece2446 batch8226Part014_window23_piece2447))
private theorem batch8226Part014_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 24 = true := Projected.grow batch8226Part014_through22 batch8226Part014_window23
private theorem batch8226Part014_window24_piece2448 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2448=true := by kernel_check_true
private theorem batch8226Part014_window24_piece2449 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2449=true := by kernel_check_true
private theorem batch8226Part014_window24_piece2450 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2450=true := by kernel_check_true
private theorem batch8226Part014_window24_piece2451 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2451=true := by kernel_check_true
private theorem batch8226Part014_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 612 = true :=
  (join_windows (step := 48) (j := 612) (join_windows (step := 24) (j := 1224) batch8226Part014_window24_piece2448 batch8226Part014_window24_piece2449) (join_windows (step := 24) (j := 1225) batch8226Part014_window24_piece2450 batch8226Part014_window24_piece2451))
private theorem batch8226Part014_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 25 = true := Projected.grow batch8226Part014_through23 batch8226Part014_window24
private theorem batch8226Part014_window25_piece2452 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2452=true := by kernel_check_true
private theorem batch8226Part014_window25_piece2453 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2453=true := by kernel_check_true
private theorem batch8226Part014_window25_piece2454 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2454=true := by kernel_check_true
private theorem batch8226Part014_window25_piece2455 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2455=true := by kernel_check_true
private theorem batch8226Part014_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 613 = true :=
  (join_windows (step := 48) (j := 613) (join_windows (step := 24) (j := 1226) batch8226Part014_window25_piece2452 batch8226Part014_window25_piece2453) (join_windows (step := 24) (j := 1227) batch8226Part014_window25_piece2454 batch8226Part014_window25_piece2455))
private theorem batch8226Part014_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 26 = true := Projected.grow batch8226Part014_through24 batch8226Part014_window25
private theorem batch8226Part014_window26_piece2456 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2456=true := by kernel_check_true
private theorem batch8226Part014_window26_piece2457 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2457=true := by kernel_check_true
private theorem batch8226Part014_window26_piece2458 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2458=true := by kernel_check_true
private theorem batch8226Part014_window26_piece2459 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2459=true := by kernel_check_true
private theorem batch8226Part014_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 614 = true :=
  (join_windows (step := 48) (j := 614) (join_windows (step := 24) (j := 1228) batch8226Part014_window26_piece2456 batch8226Part014_window26_piece2457) (join_windows (step := 24) (j := 1229) batch8226Part014_window26_piece2458 batch8226Part014_window26_piece2459))
private theorem batch8226Part014_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 27 = true := Projected.grow batch8226Part014_through25 batch8226Part014_window26
private theorem batch8226Part014_window27_piece2460 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2460=true := by kernel_check_true
private theorem batch8226Part014_window27_piece2461 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2461=true := by kernel_check_true
private theorem batch8226Part014_window27_piece2462 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2462=true := by kernel_check_true
private theorem batch8226Part014_window27_piece2463 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2463=true := by kernel_check_true
private theorem batch8226Part014_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 615 = true :=
  (join_windows (step := 48) (j := 615) (join_windows (step := 24) (j := 1230) batch8226Part014_window27_piece2460 batch8226Part014_window27_piece2461) (join_windows (step := 24) (j := 1231) batch8226Part014_window27_piece2462 batch8226Part014_window27_piece2463))
private theorem batch8226Part014_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 28 = true := Projected.grow batch8226Part014_through26 batch8226Part014_window27
private theorem batch8226Part014_window28_piece2464 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2464=true := by kernel_check_true
private theorem batch8226Part014_window28_piece2465 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2465=true := by kernel_check_true
private theorem batch8226Part014_window28_piece2466 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2466=true := by kernel_check_true
private theorem batch8226Part014_window28_piece2467 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2467=true := by kernel_check_true
private theorem batch8226Part014_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 616 = true :=
  (join_windows (step := 48) (j := 616) (join_windows (step := 24) (j := 1232) batch8226Part014_window28_piece2464 batch8226Part014_window28_piece2465) (join_windows (step := 24) (j := 1233) batch8226Part014_window28_piece2466 batch8226Part014_window28_piece2467))
private theorem batch8226Part014_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 29 = true := Projected.grow batch8226Part014_through27 batch8226Part014_window28
private theorem batch8226Part014_window29_piece2468 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2468=true := by kernel_check_true
private theorem batch8226Part014_window29_piece2469 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2469=true := by kernel_check_true
private theorem batch8226Part014_window29_piece2470 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2470=true := by kernel_check_true
private theorem batch8226Part014_window29_piece2471 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2471=true := by kernel_check_true
private theorem batch8226Part014_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 617 = true :=
  (join_windows (step := 48) (j := 617) (join_windows (step := 24) (j := 1234) batch8226Part014_window29_piece2468 batch8226Part014_window29_piece2469) (join_windows (step := 24) (j := 1235) batch8226Part014_window29_piece2470 batch8226Part014_window29_piece2471))
private theorem batch8226Part014_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 30 = true := Projected.grow batch8226Part014_through28 batch8226Part014_window29
private theorem batch8226Part014_window30_piece2472 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2472=true := by kernel_check_true
private theorem batch8226Part014_window30_piece2473 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2473=true := by kernel_check_true
private theorem batch8226Part014_window30_piece2474 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2474=true := by kernel_check_true
private theorem batch8226Part014_window30_piece2475 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2475=true := by kernel_check_true
private theorem batch8226Part014_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 618 = true :=
  (join_windows (step := 48) (j := 618) (join_windows (step := 24) (j := 1236) batch8226Part014_window30_piece2472 batch8226Part014_window30_piece2473) (join_windows (step := 24) (j := 1237) batch8226Part014_window30_piece2474 batch8226Part014_window30_piece2475))
private theorem batch8226Part014_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 31 = true := Projected.grow batch8226Part014_through29 batch8226Part014_window30
private theorem batch8226Part014_window31_piece2476 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2476=true := by kernel_check_true
private theorem batch8226Part014_window31_piece2477 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2477=true := by kernel_check_true
private theorem batch8226Part014_window31_piece2478 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2478=true := by kernel_check_true
private theorem batch8226Part014_window31_piece2479 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2479=true := by kernel_check_true
private theorem batch8226Part014_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 619 = true :=
  (join_windows (step := 48) (j := 619) (join_windows (step := 24) (j := 1238) batch8226Part014_window31_piece2476 batch8226Part014_window31_piece2477) (join_windows (step := 24) (j := 1239) batch8226Part014_window31_piece2478 batch8226Part014_window31_piece2479))
private theorem batch8226Part014_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 32 = true := Projected.grow batch8226Part014_through30 batch8226Part014_window31
private theorem batch8226Part014_window32_piece2480 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2480=true := by kernel_check_true
private theorem batch8226Part014_window32_piece2481 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2481=true := by kernel_check_true
private theorem batch8226Part014_window32_piece2482 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2482=true := by kernel_check_true
private theorem batch8226Part014_window32_piece2483 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2483=true := by kernel_check_true
private theorem batch8226Part014_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 620 = true :=
  (join_windows (step := 48) (j := 620) (join_windows (step := 24) (j := 1240) batch8226Part014_window32_piece2480 batch8226Part014_window32_piece2481) (join_windows (step := 24) (j := 1241) batch8226Part014_window32_piece2482 batch8226Part014_window32_piece2483))
private theorem batch8226Part014_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 33 = true := Projected.grow batch8226Part014_through31 batch8226Part014_window32
private theorem batch8226Part014_window33_piece2484 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2484=true := by kernel_check_true
private theorem batch8226Part014_window33_piece2485 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2485=true := by kernel_check_true
private theorem batch8226Part014_window33_piece2486 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2486=true := by kernel_check_true
private theorem batch8226Part014_window33_piece2487 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2487=true := by kernel_check_true
private theorem batch8226Part014_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 621 = true :=
  (join_windows (step := 48) (j := 621) (join_windows (step := 24) (j := 1242) batch8226Part014_window33_piece2484 batch8226Part014_window33_piece2485) (join_windows (step := 24) (j := 1243) batch8226Part014_window33_piece2486 batch8226Part014_window33_piece2487))
private theorem batch8226Part014_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 34 = true := Projected.grow batch8226Part014_through32 batch8226Part014_window33
private theorem batch8226Part014_window34_piece2488 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2488=true := by kernel_check_true
private theorem batch8226Part014_window34_piece2489 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2489=true := by kernel_check_true
private theorem batch8226Part014_window34_piece2490 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2490=true := by kernel_check_true
private theorem batch8226Part014_window34_piece2491 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2491=true := by kernel_check_true
private theorem batch8226Part014_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 622 = true :=
  (join_windows (step := 48) (j := 622) (join_windows (step := 24) (j := 1244) batch8226Part014_window34_piece2488 batch8226Part014_window34_piece2489) (join_windows (step := 24) (j := 1245) batch8226Part014_window34_piece2490 batch8226Part014_window34_piece2491))
private theorem batch8226Part014_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 35 = true := Projected.grow batch8226Part014_through33 batch8226Part014_window34
private theorem batch8226Part014_window35_piece2492 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2492=true := by kernel_check_true
private theorem batch8226Part014_window35_piece2493 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2493=true := by kernel_check_true
private theorem batch8226Part014_window35_piece2494 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2494=true := by kernel_check_true
private theorem batch8226Part014_window35_piece2495 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2495=true := by kernel_check_true
private theorem batch8226Part014_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 623 = true :=
  (join_windows (step := 48) (j := 623) (join_windows (step := 24) (j := 1246) batch8226Part014_window35_piece2492 batch8226Part014_window35_piece2493) (join_windows (step := 24) (j := 1247) batch8226Part014_window35_piece2494 batch8226Part014_window35_piece2495))
private theorem batch8226Part014_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 36 = true := Projected.grow batch8226Part014_through34 batch8226Part014_window35
private theorem batch8226Part014_window36_piece2496 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2496=true := by kernel_check_true
private theorem batch8226Part014_window36_piece2497 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2497=true := by kernel_check_true
private theorem batch8226Part014_window36_piece2498 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2498=true := by kernel_check_true
private theorem batch8226Part014_window36_piece2499 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2499=true := by kernel_check_true
private theorem batch8226Part014_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 624 = true :=
  (join_windows (step := 48) (j := 624) (join_windows (step := 24) (j := 1248) batch8226Part014_window36_piece2496 batch8226Part014_window36_piece2497) (join_windows (step := 24) (j := 1249) batch8226Part014_window36_piece2498 batch8226Part014_window36_piece2499))
private theorem batch8226Part014_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 37 = true := Projected.grow batch8226Part014_through35 batch8226Part014_window36
private theorem batch8226Part014_window37_piece2500 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2500=true := by kernel_check_true
private theorem batch8226Part014_window37_piece2501 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2501=true := by kernel_check_true
private theorem batch8226Part014_window37_piece2502 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2502=true := by kernel_check_true
private theorem batch8226Part014_window37_piece2503 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2503=true := by kernel_check_true
private theorem batch8226Part014_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 625 = true :=
  (join_windows (step := 48) (j := 625) (join_windows (step := 24) (j := 1250) batch8226Part014_window37_piece2500 batch8226Part014_window37_piece2501) (join_windows (step := 24) (j := 1251) batch8226Part014_window37_piece2502 batch8226Part014_window37_piece2503))
private theorem batch8226Part014_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 38 = true := Projected.grow batch8226Part014_through36 batch8226Part014_window37
private theorem batch8226Part014_window38_piece2504 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2504=true := by kernel_check_true
private theorem batch8226Part014_window38_piece2505 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2505=true := by kernel_check_true
private theorem batch8226Part014_window38_piece2506 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2506=true := by kernel_check_true
private theorem batch8226Part014_window38_piece2507 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2507=true := by kernel_check_true
private theorem batch8226Part014_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 626 = true :=
  (join_windows (step := 48) (j := 626) (join_windows (step := 24) (j := 1252) batch8226Part014_window38_piece2504 batch8226Part014_window38_piece2505) (join_windows (step := 24) (j := 1253) batch8226Part014_window38_piece2506 batch8226Part014_window38_piece2507))
private theorem batch8226Part014_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 39 = true := Projected.grow batch8226Part014_through37 batch8226Part014_window38
private theorem batch8226Part014_window39_piece2508 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2508=true := by kernel_check_true
private theorem batch8226Part014_window39_piece2509 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2509=true := by kernel_check_true
private theorem batch8226Part014_window39_piece2510 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2510=true := by kernel_check_true
private theorem batch8226Part014_window39_piece2511 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2511=true := by kernel_check_true
private theorem batch8226Part014_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 627 = true :=
  (join_windows (step := 48) (j := 627) (join_windows (step := 24) (j := 1254) batch8226Part014_window39_piece2508 batch8226Part014_window39_piece2509) (join_windows (step := 24) (j := 1255) batch8226Part014_window39_piece2510 batch8226Part014_window39_piece2511))
private theorem batch8226Part014_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 40 = true := Projected.grow batch8226Part014_through38 batch8226Part014_window39
private theorem batch8226Part014_window40_piece2512 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2512=true := by kernel_check_true
private theorem batch8226Part014_window40_piece2513 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2513=true := by kernel_check_true
private theorem batch8226Part014_window40_piece2514 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2514=true := by kernel_check_true
private theorem batch8226Part014_window40_piece2515 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2515=true := by kernel_check_true
private theorem batch8226Part014_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 628 = true :=
  (join_windows (step := 48) (j := 628) (join_windows (step := 24) (j := 1256) batch8226Part014_window40_piece2512 batch8226Part014_window40_piece2513) (join_windows (step := 24) (j := 1257) batch8226Part014_window40_piece2514 batch8226Part014_window40_piece2515))
private theorem batch8226Part014_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 41 = true := Projected.grow batch8226Part014_through39 batch8226Part014_window40
private theorem batch8226Part014_window41_piece2516 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2516=true := by kernel_check_true
private theorem batch8226Part014_window41_piece2517 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2517=true := by kernel_check_true
private theorem batch8226Part014_window41_piece2518 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2518=true := by kernel_check_true
private theorem batch8226Part014_window41_piece2519 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2519=true := by kernel_check_true
private theorem batch8226Part014_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 629 = true :=
  (join_windows (step := 48) (j := 629) (join_windows (step := 24) (j := 1258) batch8226Part014_window41_piece2516 batch8226Part014_window41_piece2517) (join_windows (step := 24) (j := 1259) batch8226Part014_window41_piece2518 batch8226Part014_window41_piece2519))
private theorem batch8226Part014_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 42 = true := Projected.grow batch8226Part014_through40 batch8226Part014_window41
theorem batch8226Part014 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 588 42 = true := batch8226Part014_through41

end Levine.BookPair.IntegerChecks
