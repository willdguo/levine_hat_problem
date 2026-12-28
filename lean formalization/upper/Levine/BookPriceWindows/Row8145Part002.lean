import Levine.BookPairClassNumbers.Part069
import Levine.BookPairPriceData.Part069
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


private theorem batch8145Part002_initial : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 0 = true := rfl
private theorem batch8145Part002_window0_piece336 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 336=true := by kernel_check_true
private theorem batch8145Part002_window0_piece337 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 337=true := by kernel_check_true
private theorem batch8145Part002_window0_piece338 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 338=true := by kernel_check_true
private theorem batch8145Part002_window0_piece339 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 339=true := by kernel_check_true
private theorem batch8145Part002_window0 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 = true :=
  (join_windows (step := 48) (j := 84) (join_windows (step := 24) (j := 168) batch8145Part002_window0_piece336 batch8145Part002_window0_piece337) (join_windows (step := 24) (j := 169) batch8145Part002_window0_piece338 batch8145Part002_window0_piece339))
private theorem batch8145Part002_through0 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 1 = true := Projected.grow batch8145Part002_initial batch8145Part002_window0
private theorem batch8145Part002_window1_piece340 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 340=true := by kernel_check_true
private theorem batch8145Part002_window1_piece341 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 341=true := by kernel_check_true
private theorem batch8145Part002_window1_piece342 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 342=true := by kernel_check_true
private theorem batch8145Part002_window1_piece343 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 343=true := by kernel_check_true
private theorem batch8145Part002_window1 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 85 = true :=
  (join_windows (step := 48) (j := 85) (join_windows (step := 24) (j := 170) batch8145Part002_window1_piece340 batch8145Part002_window1_piece341) (join_windows (step := 24) (j := 171) batch8145Part002_window1_piece342 batch8145Part002_window1_piece343))
private theorem batch8145Part002_through1 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 2 = true := Projected.grow batch8145Part002_through0 batch8145Part002_window1
private theorem batch8145Part002_window2_piece344 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 344=true := by kernel_check_true
private theorem batch8145Part002_window2_piece345 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 345=true := by kernel_check_true
private theorem batch8145Part002_window2_piece346 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 346=true := by kernel_check_true
private theorem batch8145Part002_window2_piece347 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 347=true := by kernel_check_true
private theorem batch8145Part002_window2 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 86 = true :=
  (join_windows (step := 48) (j := 86) (join_windows (step := 24) (j := 172) batch8145Part002_window2_piece344 batch8145Part002_window2_piece345) (join_windows (step := 24) (j := 173) batch8145Part002_window2_piece346 batch8145Part002_window2_piece347))
private theorem batch8145Part002_through2 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 3 = true := Projected.grow batch8145Part002_through1 batch8145Part002_window2
private theorem batch8145Part002_window3_piece348 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 348=true := by kernel_check_true
private theorem batch8145Part002_window3_piece349 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 349=true := by kernel_check_true
private theorem batch8145Part002_window3_piece350 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 350=true := by kernel_check_true
private theorem batch8145Part002_window3_piece351 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 351=true := by kernel_check_true
private theorem batch8145Part002_window3 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 87 = true :=
  (join_windows (step := 48) (j := 87) (join_windows (step := 24) (j := 174) batch8145Part002_window3_piece348 batch8145Part002_window3_piece349) (join_windows (step := 24) (j := 175) batch8145Part002_window3_piece350 batch8145Part002_window3_piece351))
private theorem batch8145Part002_through3 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 4 = true := Projected.grow batch8145Part002_through2 batch8145Part002_window3
private theorem batch8145Part002_window4_piece352 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 352=true := by kernel_check_true
private theorem batch8145Part002_window4_piece353 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 353=true := by kernel_check_true
private theorem batch8145Part002_window4_piece354 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 354=true := by kernel_check_true
private theorem batch8145Part002_window4_piece355 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 355=true := by kernel_check_true
private theorem batch8145Part002_window4 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 88 = true :=
  (join_windows (step := 48) (j := 88) (join_windows (step := 24) (j := 176) batch8145Part002_window4_piece352 batch8145Part002_window4_piece353) (join_windows (step := 24) (j := 177) batch8145Part002_window4_piece354 batch8145Part002_window4_piece355))
private theorem batch8145Part002_through4 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 5 = true := Projected.grow batch8145Part002_through3 batch8145Part002_window4
private theorem batch8145Part002_window5_piece356 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 356=true := by kernel_check_true
private theorem batch8145Part002_window5_piece357 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 357=true := by kernel_check_true
private theorem batch8145Part002_window5_piece358 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 358=true := by kernel_check_true
private theorem batch8145Part002_window5_piece359 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 359=true := by kernel_check_true
private theorem batch8145Part002_window5 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 89 = true :=
  (join_windows (step := 48) (j := 89) (join_windows (step := 24) (j := 178) batch8145Part002_window5_piece356 batch8145Part002_window5_piece357) (join_windows (step := 24) (j := 179) batch8145Part002_window5_piece358 batch8145Part002_window5_piece359))
private theorem batch8145Part002_through5 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 6 = true := Projected.grow batch8145Part002_through4 batch8145Part002_window5
private theorem batch8145Part002_window6_piece360 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 360=true := by kernel_check_true
private theorem batch8145Part002_window6_piece361 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 361=true := by kernel_check_true
private theorem batch8145Part002_window6_piece362 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 362=true := by kernel_check_true
private theorem batch8145Part002_window6_piece363 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 363=true := by kernel_check_true
private theorem batch8145Part002_window6 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 90 = true :=
  (join_windows (step := 48) (j := 90) (join_windows (step := 24) (j := 180) batch8145Part002_window6_piece360 batch8145Part002_window6_piece361) (join_windows (step := 24) (j := 181) batch8145Part002_window6_piece362 batch8145Part002_window6_piece363))
private theorem batch8145Part002_through6 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 7 = true := Projected.grow batch8145Part002_through5 batch8145Part002_window6
private theorem batch8145Part002_window7_piece364 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 364=true := by kernel_check_true
private theorem batch8145Part002_window7_piece365 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 365=true := by kernel_check_true
private theorem batch8145Part002_window7_piece366 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 366=true := by kernel_check_true
private theorem batch8145Part002_window7_piece367 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 367=true := by kernel_check_true
private theorem batch8145Part002_window7 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 91 = true :=
  (join_windows (step := 48) (j := 91) (join_windows (step := 24) (j := 182) batch8145Part002_window7_piece364 batch8145Part002_window7_piece365) (join_windows (step := 24) (j := 183) batch8145Part002_window7_piece366 batch8145Part002_window7_piece367))
private theorem batch8145Part002_through7 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 8 = true := Projected.grow batch8145Part002_through6 batch8145Part002_window7
private theorem batch8145Part002_window8_piece368 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 368=true := by kernel_check_true
private theorem batch8145Part002_window8_piece369 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 369=true := by kernel_check_true
private theorem batch8145Part002_window8_piece370 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 370=true := by kernel_check_true
private theorem batch8145Part002_window8_piece371 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 371=true := by kernel_check_true
private theorem batch8145Part002_window8 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 92 = true :=
  (join_windows (step := 48) (j := 92) (join_windows (step := 24) (j := 184) batch8145Part002_window8_piece368 batch8145Part002_window8_piece369) (join_windows (step := 24) (j := 185) batch8145Part002_window8_piece370 batch8145Part002_window8_piece371))
private theorem batch8145Part002_through8 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 9 = true := Projected.grow batch8145Part002_through7 batch8145Part002_window8
private theorem batch8145Part002_window9_piece372 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 372=true := by kernel_check_true
private theorem batch8145Part002_window9_piece373 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 373=true := by kernel_check_true
private theorem batch8145Part002_window9_piece374 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 374=true := by kernel_check_true
private theorem batch8145Part002_window9_piece375 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 375=true := by kernel_check_true
private theorem batch8145Part002_window9 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 93 = true :=
  (join_windows (step := 48) (j := 93) (join_windows (step := 24) (j := 186) batch8145Part002_window9_piece372 batch8145Part002_window9_piece373) (join_windows (step := 24) (j := 187) batch8145Part002_window9_piece374 batch8145Part002_window9_piece375))
private theorem batch8145Part002_through9 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 10 = true := Projected.grow batch8145Part002_through8 batch8145Part002_window9
private theorem batch8145Part002_window10_piece376 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 376=true := by kernel_check_true
private theorem batch8145Part002_window10_piece377 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 377=true := by kernel_check_true
private theorem batch8145Part002_window10_piece378 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 378=true := by kernel_check_true
private theorem batch8145Part002_window10_piece379 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 379=true := by kernel_check_true
private theorem batch8145Part002_window10 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 94 = true :=
  (join_windows (step := 48) (j := 94) (join_windows (step := 24) (j := 188) batch8145Part002_window10_piece376 batch8145Part002_window10_piece377) (join_windows (step := 24) (j := 189) batch8145Part002_window10_piece378 batch8145Part002_window10_piece379))
private theorem batch8145Part002_through10 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 11 = true := Projected.grow batch8145Part002_through9 batch8145Part002_window10
private theorem batch8145Part002_window11_piece380 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 380=true := by kernel_check_true
private theorem batch8145Part002_window11_piece381 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 381=true := by kernel_check_true
private theorem batch8145Part002_window11_piece382 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 382=true := by kernel_check_true
private theorem batch8145Part002_window11_piece383 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 383=true := by kernel_check_true
private theorem batch8145Part002_window11 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 95 = true :=
  (join_windows (step := 48) (j := 95) (join_windows (step := 24) (j := 190) batch8145Part002_window11_piece380 batch8145Part002_window11_piece381) (join_windows (step := 24) (j := 191) batch8145Part002_window11_piece382 batch8145Part002_window11_piece383))
private theorem batch8145Part002_through11 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 12 = true := Projected.grow batch8145Part002_through10 batch8145Part002_window11
private theorem batch8145Part002_window12_piece384 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 384=true := by kernel_check_true
private theorem batch8145Part002_window12_piece385 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 385=true := by kernel_check_true
private theorem batch8145Part002_window12_piece386 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 386=true := by kernel_check_true
private theorem batch8145Part002_window12_piece387 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 24 387=true := by kernel_check_true
private theorem batch8145Part002_window12 : Projected.window 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 96 = true :=
  (join_windows (step := 48) (j := 96) (join_windows (step := 24) (j := 192) batch8145Part002_window12_piece384 batch8145Part002_window12_piece385) (join_windows (step := 24) (j := 193) batch8145Part002_window12_piece386 batch8145Part002_window12_piece387))
private theorem batch8145Part002_through12 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 13 = true := Projected.grow batch8145Part002_through11 batch8145Part002_window12
theorem batch8145Part002 : Projected.batch 10 1 ClassNumbers.base8145 PriceData.ledger8145 96 84 13 = true := batch8145Part002_through12

end Levine.BookPair.IntegerChecks
