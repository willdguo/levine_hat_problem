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


private theorem batch2922Part002_initial : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 0 = true := rfl
private theorem batch2922Part002_window0_piece336 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 336=true := by kernel_check_true
private theorem batch2922Part002_window0_piece337 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 337=true := by kernel_check_true
private theorem batch2922Part002_window0_piece338 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 338=true := by kernel_check_true
private theorem batch2922Part002_window0_piece339 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 339=true := by kernel_check_true
private theorem batch2922Part002_window0 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 = true :=
  (join_windows (step := 48) (j := 84) (join_windows (step := 24) (j := 168) batch2922Part002_window0_piece336 batch2922Part002_window0_piece337) (join_windows (step := 24) (j := 169) batch2922Part002_window0_piece338 batch2922Part002_window0_piece339))
private theorem batch2922Part002_through0 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 1 = true := Projected.grow batch2922Part002_initial batch2922Part002_window0
private theorem batch2922Part002_window1_piece340 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 340=true := by kernel_check_true
private theorem batch2922Part002_window1_piece341 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 341=true := by kernel_check_true
private theorem batch2922Part002_window1_piece342 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 342=true := by kernel_check_true
private theorem batch2922Part002_window1_piece343 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 343=true := by kernel_check_true
private theorem batch2922Part002_window1 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 85 = true :=
  (join_windows (step := 48) (j := 85) (join_windows (step := 24) (j := 170) batch2922Part002_window1_piece340 batch2922Part002_window1_piece341) (join_windows (step := 24) (j := 171) batch2922Part002_window1_piece342 batch2922Part002_window1_piece343))
private theorem batch2922Part002_through1 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 2 = true := Projected.grow batch2922Part002_through0 batch2922Part002_window1
private theorem batch2922Part002_window2_piece344 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 344=true := by kernel_check_true
private theorem batch2922Part002_window2_piece345 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 345=true := by kernel_check_true
private theorem batch2922Part002_window2_piece346 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 346=true := by kernel_check_true
private theorem batch2922Part002_window2_piece347 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 347=true := by kernel_check_true
private theorem batch2922Part002_window2 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 86 = true :=
  (join_windows (step := 48) (j := 86) (join_windows (step := 24) (j := 172) batch2922Part002_window2_piece344 batch2922Part002_window2_piece345) (join_windows (step := 24) (j := 173) batch2922Part002_window2_piece346 batch2922Part002_window2_piece347))
private theorem batch2922Part002_through2 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 3 = true := Projected.grow batch2922Part002_through1 batch2922Part002_window2
private theorem batch2922Part002_window3_piece348 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 348=true := by kernel_check_true
private theorem batch2922Part002_window3_piece349 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 349=true := by kernel_check_true
private theorem batch2922Part002_window3_piece350 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 350=true := by kernel_check_true
private theorem batch2922Part002_window3_piece351 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 351=true := by kernel_check_true
private theorem batch2922Part002_window3 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 87 = true :=
  (join_windows (step := 48) (j := 87) (join_windows (step := 24) (j := 174) batch2922Part002_window3_piece348 batch2922Part002_window3_piece349) (join_windows (step := 24) (j := 175) batch2922Part002_window3_piece350 batch2922Part002_window3_piece351))
private theorem batch2922Part002_through3 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 4 = true := Projected.grow batch2922Part002_through2 batch2922Part002_window3
private theorem batch2922Part002_window4_piece352 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 352=true := by kernel_check_true
private theorem batch2922Part002_window4_piece353 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 353=true := by kernel_check_true
private theorem batch2922Part002_window4_piece354 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 354=true := by kernel_check_true
private theorem batch2922Part002_window4_piece355 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 355=true := by kernel_check_true
private theorem batch2922Part002_window4 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 88 = true :=
  (join_windows (step := 48) (j := 88) (join_windows (step := 24) (j := 176) batch2922Part002_window4_piece352 batch2922Part002_window4_piece353) (join_windows (step := 24) (j := 177) batch2922Part002_window4_piece354 batch2922Part002_window4_piece355))
private theorem batch2922Part002_through4 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 5 = true := Projected.grow batch2922Part002_through3 batch2922Part002_window4
private theorem batch2922Part002_window5_piece356 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 356=true := by kernel_check_true
private theorem batch2922Part002_window5_piece357 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 357=true := by kernel_check_true
private theorem batch2922Part002_window5_piece358 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 358=true := by kernel_check_true
private theorem batch2922Part002_window5_piece359 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 359=true := by kernel_check_true
private theorem batch2922Part002_window5 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 89 = true :=
  (join_windows (step := 48) (j := 89) (join_windows (step := 24) (j := 178) batch2922Part002_window5_piece356 batch2922Part002_window5_piece357) (join_windows (step := 24) (j := 179) batch2922Part002_window5_piece358 batch2922Part002_window5_piece359))
private theorem batch2922Part002_through5 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 6 = true := Projected.grow batch2922Part002_through4 batch2922Part002_window5
private theorem batch2922Part002_window6_piece360 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 360=true := by kernel_check_true
private theorem batch2922Part002_window6_piece361 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 361=true := by kernel_check_true
private theorem batch2922Part002_window6_piece362 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 362=true := by kernel_check_true
private theorem batch2922Part002_window6_piece363 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 363=true := by kernel_check_true
private theorem batch2922Part002_window6 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 90 = true :=
  (join_windows (step := 48) (j := 90) (join_windows (step := 24) (j := 180) batch2922Part002_window6_piece360 batch2922Part002_window6_piece361) (join_windows (step := 24) (j := 181) batch2922Part002_window6_piece362 batch2922Part002_window6_piece363))
private theorem batch2922Part002_through6 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 7 = true := Projected.grow batch2922Part002_through5 batch2922Part002_window6
private theorem batch2922Part002_window7_piece364 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 364=true := by kernel_check_true
private theorem batch2922Part002_window7_piece365 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 365=true := by kernel_check_true
private theorem batch2922Part002_window7_piece366 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 366=true := by kernel_check_true
private theorem batch2922Part002_window7_piece367 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 367=true := by kernel_check_true
private theorem batch2922Part002_window7 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 91 = true :=
  (join_windows (step := 48) (j := 91) (join_windows (step := 24) (j := 182) batch2922Part002_window7_piece364 batch2922Part002_window7_piece365) (join_windows (step := 24) (j := 183) batch2922Part002_window7_piece366 batch2922Part002_window7_piece367))
private theorem batch2922Part002_through7 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 8 = true := Projected.grow batch2922Part002_through6 batch2922Part002_window7
private theorem batch2922Part002_window8_piece368 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 368=true := by kernel_check_true
private theorem batch2922Part002_window8_piece369 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 369=true := by kernel_check_true
private theorem batch2922Part002_window8_piece370 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 370=true := by kernel_check_true
private theorem batch2922Part002_window8_piece371 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 371=true := by kernel_check_true
private theorem batch2922Part002_window8 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 92 = true :=
  (join_windows (step := 48) (j := 92) (join_windows (step := 24) (j := 184) batch2922Part002_window8_piece368 batch2922Part002_window8_piece369) (join_windows (step := 24) (j := 185) batch2922Part002_window8_piece370 batch2922Part002_window8_piece371))
private theorem batch2922Part002_through8 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 9 = true := Projected.grow batch2922Part002_through7 batch2922Part002_window8
private theorem batch2922Part002_window9_piece372 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 372=true := by kernel_check_true
private theorem batch2922Part002_window9_piece373 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 373=true := by kernel_check_true
private theorem batch2922Part002_window9_piece374 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 374=true := by kernel_check_true
private theorem batch2922Part002_window9_piece375 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 375=true := by kernel_check_true
private theorem batch2922Part002_window9 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 93 = true :=
  (join_windows (step := 48) (j := 93) (join_windows (step := 24) (j := 186) batch2922Part002_window9_piece372 batch2922Part002_window9_piece373) (join_windows (step := 24) (j := 187) batch2922Part002_window9_piece374 batch2922Part002_window9_piece375))
private theorem batch2922Part002_through9 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 10 = true := Projected.grow batch2922Part002_through8 batch2922Part002_window9
private theorem batch2922Part002_window10_piece376 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 376=true := by kernel_check_true
private theorem batch2922Part002_window10_piece377 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 377=true := by kernel_check_true
private theorem batch2922Part002_window10_piece378 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 378=true := by kernel_check_true
private theorem batch2922Part002_window10_piece379 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 379=true := by kernel_check_true
private theorem batch2922Part002_window10 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 94 = true :=
  (join_windows (step := 48) (j := 94) (join_windows (step := 24) (j := 188) batch2922Part002_window10_piece376 batch2922Part002_window10_piece377) (join_windows (step := 24) (j := 189) batch2922Part002_window10_piece378 batch2922Part002_window10_piece379))
private theorem batch2922Part002_through10 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 11 = true := Projected.grow batch2922Part002_through9 batch2922Part002_window10
private theorem batch2922Part002_window11_piece380 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 380=true := by kernel_check_true
private theorem batch2922Part002_window11_piece381 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 381=true := by kernel_check_true
private theorem batch2922Part002_window11_piece382 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 382=true := by kernel_check_true
private theorem batch2922Part002_window11_piece383 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 383=true := by kernel_check_true
private theorem batch2922Part002_window11 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 95 = true :=
  (join_windows (step := 48) (j := 95) (join_windows (step := 24) (j := 190) batch2922Part002_window11_piece380 batch2922Part002_window11_piece381) (join_windows (step := 24) (j := 191) batch2922Part002_window11_piece382 batch2922Part002_window11_piece383))
private theorem batch2922Part002_through11 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 12 = true := Projected.grow batch2922Part002_through10 batch2922Part002_window11
private theorem batch2922Part002_window12_piece384 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 384=true := by kernel_check_true
private theorem batch2922Part002_window12_piece385 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 385=true := by kernel_check_true
private theorem batch2922Part002_window12_piece386 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 386=true := by kernel_check_true
private theorem batch2922Part002_window12_piece387 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 387=true := by kernel_check_true
private theorem batch2922Part002_window12 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 96 = true :=
  (join_windows (step := 48) (j := 96) (join_windows (step := 24) (j := 192) batch2922Part002_window12_piece384 batch2922Part002_window12_piece385) (join_windows (step := 24) (j := 193) batch2922Part002_window12_piece386 batch2922Part002_window12_piece387))
private theorem batch2922Part002_through12 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 13 = true := Projected.grow batch2922Part002_through11 batch2922Part002_window12
private theorem batch2922Part002_window13_piece388 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 388=true := by kernel_check_true
private theorem batch2922Part002_window13_piece389 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 389=true := by kernel_check_true
private theorem batch2922Part002_window13_piece390 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 390=true := by kernel_check_true
private theorem batch2922Part002_window13_piece391 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 391=true := by kernel_check_true
private theorem batch2922Part002_window13 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 97 = true :=
  (join_windows (step := 48) (j := 97) (join_windows (step := 24) (j := 194) batch2922Part002_window13_piece388 batch2922Part002_window13_piece389) (join_windows (step := 24) (j := 195) batch2922Part002_window13_piece390 batch2922Part002_window13_piece391))
private theorem batch2922Part002_through13 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 14 = true := Projected.grow batch2922Part002_through12 batch2922Part002_window13
private theorem batch2922Part002_window14_piece392 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 392=true := by kernel_check_true
private theorem batch2922Part002_window14_piece393 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 393=true := by kernel_check_true
private theorem batch2922Part002_window14_piece394 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 394=true := by kernel_check_true
private theorem batch2922Part002_window14_piece395 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 395=true := by kernel_check_true
private theorem batch2922Part002_window14 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 98 = true :=
  (join_windows (step := 48) (j := 98) (join_windows (step := 24) (j := 196) batch2922Part002_window14_piece392 batch2922Part002_window14_piece393) (join_windows (step := 24) (j := 197) batch2922Part002_window14_piece394 batch2922Part002_window14_piece395))
private theorem batch2922Part002_through14 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 15 = true := Projected.grow batch2922Part002_through13 batch2922Part002_window14
private theorem batch2922Part002_window15_piece396 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 396=true := by kernel_check_true
private theorem batch2922Part002_window15_piece397 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 397=true := by kernel_check_true
private theorem batch2922Part002_window15_piece398 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 398=true := by kernel_check_true
private theorem batch2922Part002_window15_piece399 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 399=true := by kernel_check_true
private theorem batch2922Part002_window15 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 99 = true :=
  (join_windows (step := 48) (j := 99) (join_windows (step := 24) (j := 198) batch2922Part002_window15_piece396 batch2922Part002_window15_piece397) (join_windows (step := 24) (j := 199) batch2922Part002_window15_piece398 batch2922Part002_window15_piece399))
private theorem batch2922Part002_through15 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 16 = true := Projected.grow batch2922Part002_through14 batch2922Part002_window15
private theorem batch2922Part002_window16_piece400 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 400=true := by kernel_check_true
private theorem batch2922Part002_window16_piece401 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 401=true := by kernel_check_true
private theorem batch2922Part002_window16_piece402 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 402=true := by kernel_check_true
private theorem batch2922Part002_window16_piece403 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 403=true := by kernel_check_true
private theorem batch2922Part002_window16 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 100 = true :=
  (join_windows (step := 48) (j := 100) (join_windows (step := 24) (j := 200) batch2922Part002_window16_piece400 batch2922Part002_window16_piece401) (join_windows (step := 24) (j := 201) batch2922Part002_window16_piece402 batch2922Part002_window16_piece403))
private theorem batch2922Part002_through16 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 17 = true := Projected.grow batch2922Part002_through15 batch2922Part002_window16
private theorem batch2922Part002_window17_piece404 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 404=true := by kernel_check_true
private theorem batch2922Part002_window17_piece405 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 405=true := by kernel_check_true
private theorem batch2922Part002_window17_piece406 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 406=true := by kernel_check_true
private theorem batch2922Part002_window17_piece407 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 407=true := by kernel_check_true
private theorem batch2922Part002_window17 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 101 = true :=
  (join_windows (step := 48) (j := 101) (join_windows (step := 24) (j := 202) batch2922Part002_window17_piece404 batch2922Part002_window17_piece405) (join_windows (step := 24) (j := 203) batch2922Part002_window17_piece406 batch2922Part002_window17_piece407))
private theorem batch2922Part002_through17 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 18 = true := Projected.grow batch2922Part002_through16 batch2922Part002_window17
private theorem batch2922Part002_window18_piece408 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 408=true := by kernel_check_true
private theorem batch2922Part002_window18_piece409 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 409=true := by kernel_check_true
private theorem batch2922Part002_window18_piece410 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 410=true := by kernel_check_true
private theorem batch2922Part002_window18_piece411 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 411=true := by kernel_check_true
private theorem batch2922Part002_window18 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 102 = true :=
  (join_windows (step := 48) (j := 102) (join_windows (step := 24) (j := 204) batch2922Part002_window18_piece408 batch2922Part002_window18_piece409) (join_windows (step := 24) (j := 205) batch2922Part002_window18_piece410 batch2922Part002_window18_piece411))
private theorem batch2922Part002_through18 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 19 = true := Projected.grow batch2922Part002_through17 batch2922Part002_window18
private theorem batch2922Part002_window19_piece412 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 412=true := by kernel_check_true
private theorem batch2922Part002_window19_piece413 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 413=true := by kernel_check_true
private theorem batch2922Part002_window19_piece414 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 414=true := by kernel_check_true
private theorem batch2922Part002_window19_piece415 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 415=true := by kernel_check_true
private theorem batch2922Part002_window19 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 103 = true :=
  (join_windows (step := 48) (j := 103) (join_windows (step := 24) (j := 206) batch2922Part002_window19_piece412 batch2922Part002_window19_piece413) (join_windows (step := 24) (j := 207) batch2922Part002_window19_piece414 batch2922Part002_window19_piece415))
private theorem batch2922Part002_through19 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 20 = true := Projected.grow batch2922Part002_through18 batch2922Part002_window19
private theorem batch2922Part002_window20_piece416 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 416=true := by kernel_check_true
private theorem batch2922Part002_window20_piece417 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 417=true := by kernel_check_true
private theorem batch2922Part002_window20_piece418 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 418=true := by kernel_check_true
private theorem batch2922Part002_window20_piece419 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 419=true := by kernel_check_true
private theorem batch2922Part002_window20 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 104 = true :=
  (join_windows (step := 48) (j := 104) (join_windows (step := 24) (j := 208) batch2922Part002_window20_piece416 batch2922Part002_window20_piece417) (join_windows (step := 24) (j := 209) batch2922Part002_window20_piece418 batch2922Part002_window20_piece419))
private theorem batch2922Part002_through20 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 21 = true := Projected.grow batch2922Part002_through19 batch2922Part002_window20
private theorem batch2922Part002_window21_piece420 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 420=true := by kernel_check_true
private theorem batch2922Part002_window21_piece421 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 421=true := by kernel_check_true
private theorem batch2922Part002_window21_piece422 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 422=true := by kernel_check_true
private theorem batch2922Part002_window21_piece423 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 423=true := by kernel_check_true
private theorem batch2922Part002_window21 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 105 = true :=
  (join_windows (step := 48) (j := 105) (join_windows (step := 24) (j := 210) batch2922Part002_window21_piece420 batch2922Part002_window21_piece421) (join_windows (step := 24) (j := 211) batch2922Part002_window21_piece422 batch2922Part002_window21_piece423))
private theorem batch2922Part002_through21 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 22 = true := Projected.grow batch2922Part002_through20 batch2922Part002_window21
private theorem batch2922Part002_window22_piece424 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 424=true := by kernel_check_true
private theorem batch2922Part002_window22_piece425 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 425=true := by kernel_check_true
private theorem batch2922Part002_window22_piece426 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 426=true := by kernel_check_true
private theorem batch2922Part002_window22_piece427 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 427=true := by kernel_check_true
private theorem batch2922Part002_window22 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 106 = true :=
  (join_windows (step := 48) (j := 106) (join_windows (step := 24) (j := 212) batch2922Part002_window22_piece424 batch2922Part002_window22_piece425) (join_windows (step := 24) (j := 213) batch2922Part002_window22_piece426 batch2922Part002_window22_piece427))
private theorem batch2922Part002_through22 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 23 = true := Projected.grow batch2922Part002_through21 batch2922Part002_window22
private theorem batch2922Part002_window23_piece428 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 428=true := by kernel_check_true
private theorem batch2922Part002_window23_piece429 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 429=true := by kernel_check_true
private theorem batch2922Part002_window23_piece430 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 430=true := by kernel_check_true
private theorem batch2922Part002_window23_piece431 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 431=true := by kernel_check_true
private theorem batch2922Part002_window23 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 107 = true :=
  (join_windows (step := 48) (j := 107) (join_windows (step := 24) (j := 214) batch2922Part002_window23_piece428 batch2922Part002_window23_piece429) (join_windows (step := 24) (j := 215) batch2922Part002_window23_piece430 batch2922Part002_window23_piece431))
private theorem batch2922Part002_through23 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 24 = true := Projected.grow batch2922Part002_through22 batch2922Part002_window23
private theorem batch2922Part002_window24_piece432 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 432=true := by kernel_check_true
private theorem batch2922Part002_window24_piece433 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 433=true := by kernel_check_true
private theorem batch2922Part002_window24_piece434 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 434=true := by kernel_check_true
private theorem batch2922Part002_window24_piece435 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 435=true := by kernel_check_true
private theorem batch2922Part002_window24 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 108 = true :=
  (join_windows (step := 48) (j := 108) (join_windows (step := 24) (j := 216) batch2922Part002_window24_piece432 batch2922Part002_window24_piece433) (join_windows (step := 24) (j := 217) batch2922Part002_window24_piece434 batch2922Part002_window24_piece435))
private theorem batch2922Part002_through24 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 25 = true := Projected.grow batch2922Part002_through23 batch2922Part002_window24
private theorem batch2922Part002_window25_piece436 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 436=true := by kernel_check_true
private theorem batch2922Part002_window25_piece437 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 437=true := by kernel_check_true
private theorem batch2922Part002_window25_piece438 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 438=true := by kernel_check_true
private theorem batch2922Part002_window25_piece439 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 439=true := by kernel_check_true
private theorem batch2922Part002_window25 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 109 = true :=
  (join_windows (step := 48) (j := 109) (join_windows (step := 24) (j := 218) batch2922Part002_window25_piece436 batch2922Part002_window25_piece437) (join_windows (step := 24) (j := 219) batch2922Part002_window25_piece438 batch2922Part002_window25_piece439))
private theorem batch2922Part002_through25 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 26 = true := Projected.grow batch2922Part002_through24 batch2922Part002_window25
private theorem batch2922Part002_window26_piece440 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 440=true := by kernel_check_true
private theorem batch2922Part002_window26_piece441 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 441=true := by kernel_check_true
private theorem batch2922Part002_window26_piece442 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 442=true := by kernel_check_true
private theorem batch2922Part002_window26_piece443 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 443=true := by kernel_check_true
private theorem batch2922Part002_window26 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 110 = true :=
  (join_windows (step := 48) (j := 110) (join_windows (step := 24) (j := 220) batch2922Part002_window26_piece440 batch2922Part002_window26_piece441) (join_windows (step := 24) (j := 221) batch2922Part002_window26_piece442 batch2922Part002_window26_piece443))
private theorem batch2922Part002_through26 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 27 = true := Projected.grow batch2922Part002_through25 batch2922Part002_window26
private theorem batch2922Part002_window27_piece444 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 444=true := by kernel_check_true
private theorem batch2922Part002_window27_piece445 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 445=true := by kernel_check_true
private theorem batch2922Part002_window27_piece446 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 446=true := by kernel_check_true
private theorem batch2922Part002_window27_piece447 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 447=true := by kernel_check_true
private theorem batch2922Part002_window27 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 111 = true :=
  (join_windows (step := 48) (j := 111) (join_windows (step := 24) (j := 222) batch2922Part002_window27_piece444 batch2922Part002_window27_piece445) (join_windows (step := 24) (j := 223) batch2922Part002_window27_piece446 batch2922Part002_window27_piece447))
private theorem batch2922Part002_through27 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 28 = true := Projected.grow batch2922Part002_through26 batch2922Part002_window27
private theorem batch2922Part002_window28_piece448 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 448=true := by kernel_check_true
private theorem batch2922Part002_window28_piece449 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 449=true := by kernel_check_true
private theorem batch2922Part002_window28_piece450 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 450=true := by kernel_check_true
private theorem batch2922Part002_window28_piece451 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 451=true := by kernel_check_true
private theorem batch2922Part002_window28 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 112 = true :=
  (join_windows (step := 48) (j := 112) (join_windows (step := 24) (j := 224) batch2922Part002_window28_piece448 batch2922Part002_window28_piece449) (join_windows (step := 24) (j := 225) batch2922Part002_window28_piece450 batch2922Part002_window28_piece451))
private theorem batch2922Part002_through28 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 29 = true := Projected.grow batch2922Part002_through27 batch2922Part002_window28
private theorem batch2922Part002_window29_piece452 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 452=true := by kernel_check_true
private theorem batch2922Part002_window29_piece453 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 453=true := by kernel_check_true
private theorem batch2922Part002_window29_piece454 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 454=true := by kernel_check_true
private theorem batch2922Part002_window29_piece455 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 455=true := by kernel_check_true
private theorem batch2922Part002_window29 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 113 = true :=
  (join_windows (step := 48) (j := 113) (join_windows (step := 24) (j := 226) batch2922Part002_window29_piece452 batch2922Part002_window29_piece453) (join_windows (step := 24) (j := 227) batch2922Part002_window29_piece454 batch2922Part002_window29_piece455))
private theorem batch2922Part002_through29 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 30 = true := Projected.grow batch2922Part002_through28 batch2922Part002_window29
private theorem batch2922Part002_window30_piece456 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 456=true := by kernel_check_true
private theorem batch2922Part002_window30_piece457 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 457=true := by kernel_check_true
private theorem batch2922Part002_window30_piece458 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 458=true := by kernel_check_true
private theorem batch2922Part002_window30_piece459 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 459=true := by kernel_check_true
private theorem batch2922Part002_window30 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 114 = true :=
  (join_windows (step := 48) (j := 114) (join_windows (step := 24) (j := 228) batch2922Part002_window30_piece456 batch2922Part002_window30_piece457) (join_windows (step := 24) (j := 229) batch2922Part002_window30_piece458 batch2922Part002_window30_piece459))
private theorem batch2922Part002_through30 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 31 = true := Projected.grow batch2922Part002_through29 batch2922Part002_window30
private theorem batch2922Part002_window31_piece460 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 460=true := by kernel_check_true
private theorem batch2922Part002_window31_piece461 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 461=true := by kernel_check_true
private theorem batch2922Part002_window31_piece462 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 462=true := by kernel_check_true
private theorem batch2922Part002_window31_piece463 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 463=true := by kernel_check_true
private theorem batch2922Part002_window31 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 115 = true :=
  (join_windows (step := 48) (j := 115) (join_windows (step := 24) (j := 230) batch2922Part002_window31_piece460 batch2922Part002_window31_piece461) (join_windows (step := 24) (j := 231) batch2922Part002_window31_piece462 batch2922Part002_window31_piece463))
private theorem batch2922Part002_through31 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 32 = true := Projected.grow batch2922Part002_through30 batch2922Part002_window31
private theorem batch2922Part002_window32_piece464 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 464=true := by kernel_check_true
private theorem batch2922Part002_window32_piece465 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 465=true := by kernel_check_true
private theorem batch2922Part002_window32_piece466 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 466=true := by kernel_check_true
private theorem batch2922Part002_window32_piece467 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 467=true := by kernel_check_true
private theorem batch2922Part002_window32 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 116 = true :=
  (join_windows (step := 48) (j := 116) (join_windows (step := 24) (j := 232) batch2922Part002_window32_piece464 batch2922Part002_window32_piece465) (join_windows (step := 24) (j := 233) batch2922Part002_window32_piece466 batch2922Part002_window32_piece467))
private theorem batch2922Part002_through32 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 33 = true := Projected.grow batch2922Part002_through31 batch2922Part002_window32
private theorem batch2922Part002_window33_piece468 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 468=true := by kernel_check_true
private theorem batch2922Part002_window33_piece469 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 469=true := by kernel_check_true
private theorem batch2922Part002_window33_piece470 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 470=true := by kernel_check_true
private theorem batch2922Part002_window33_piece471 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 471=true := by kernel_check_true
private theorem batch2922Part002_window33 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 117 = true :=
  (join_windows (step := 48) (j := 117) (join_windows (step := 24) (j := 234) batch2922Part002_window33_piece468 batch2922Part002_window33_piece469) (join_windows (step := 24) (j := 235) batch2922Part002_window33_piece470 batch2922Part002_window33_piece471))
private theorem batch2922Part002_through33 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 34 = true := Projected.grow batch2922Part002_through32 batch2922Part002_window33
private theorem batch2922Part002_window34_piece472 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 472=true := by kernel_check_true
private theorem batch2922Part002_window34_piece473 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 473=true := by kernel_check_true
private theorem batch2922Part002_window34_piece474 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 474=true := by kernel_check_true
private theorem batch2922Part002_window34_piece475 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 475=true := by kernel_check_true
private theorem batch2922Part002_window34 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 118 = true :=
  (join_windows (step := 48) (j := 118) (join_windows (step := 24) (j := 236) batch2922Part002_window34_piece472 batch2922Part002_window34_piece473) (join_windows (step := 24) (j := 237) batch2922Part002_window34_piece474 batch2922Part002_window34_piece475))
private theorem batch2922Part002_through34 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 35 = true := Projected.grow batch2922Part002_through33 batch2922Part002_window34
private theorem batch2922Part002_window35_piece476 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 476=true := by kernel_check_true
private theorem batch2922Part002_window35_piece477 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 477=true := by kernel_check_true
private theorem batch2922Part002_window35_piece478 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 478=true := by kernel_check_true
private theorem batch2922Part002_window35_piece479 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 479=true := by kernel_check_true
private theorem batch2922Part002_window35 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 119 = true :=
  (join_windows (step := 48) (j := 119) (join_windows (step := 24) (j := 238) batch2922Part002_window35_piece476 batch2922Part002_window35_piece477) (join_windows (step := 24) (j := 239) batch2922Part002_window35_piece478 batch2922Part002_window35_piece479))
private theorem batch2922Part002_through35 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 36 = true := Projected.grow batch2922Part002_through34 batch2922Part002_window35
private theorem batch2922Part002_window36_piece480 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 480=true := by kernel_check_true
private theorem batch2922Part002_window36_piece481 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 481=true := by kernel_check_true
private theorem batch2922Part002_window36_piece482 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 482=true := by kernel_check_true
private theorem batch2922Part002_window36_piece483 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 483=true := by kernel_check_true
private theorem batch2922Part002_window36 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 120 = true :=
  (join_windows (step := 48) (j := 120) (join_windows (step := 24) (j := 240) batch2922Part002_window36_piece480 batch2922Part002_window36_piece481) (join_windows (step := 24) (j := 241) batch2922Part002_window36_piece482 batch2922Part002_window36_piece483))
private theorem batch2922Part002_through36 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 37 = true := Projected.grow batch2922Part002_through35 batch2922Part002_window36
private theorem batch2922Part002_window37_piece484 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 484=true := by kernel_check_true
private theorem batch2922Part002_window37_piece485 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 485=true := by kernel_check_true
private theorem batch2922Part002_window37_piece486 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 486=true := by kernel_check_true
private theorem batch2922Part002_window37_piece487 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 487=true := by kernel_check_true
private theorem batch2922Part002_window37 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 121 = true :=
  (join_windows (step := 48) (j := 121) (join_windows (step := 24) (j := 242) batch2922Part002_window37_piece484 batch2922Part002_window37_piece485) (join_windows (step := 24) (j := 243) batch2922Part002_window37_piece486 batch2922Part002_window37_piece487))
private theorem batch2922Part002_through37 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 38 = true := Projected.grow batch2922Part002_through36 batch2922Part002_window37
private theorem batch2922Part002_window38_piece488 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 488=true := by kernel_check_true
private theorem batch2922Part002_window38_piece489 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 489=true := by kernel_check_true
private theorem batch2922Part002_window38_piece490 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 490=true := by kernel_check_true
private theorem batch2922Part002_window38_piece491 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 491=true := by kernel_check_true
private theorem batch2922Part002_window38 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 122 = true :=
  (join_windows (step := 48) (j := 122) (join_windows (step := 24) (j := 244) batch2922Part002_window38_piece488 batch2922Part002_window38_piece489) (join_windows (step := 24) (j := 245) batch2922Part002_window38_piece490 batch2922Part002_window38_piece491))
private theorem batch2922Part002_through38 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 39 = true := Projected.grow batch2922Part002_through37 batch2922Part002_window38
private theorem batch2922Part002_window39_piece492 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 492=true := by kernel_check_true
private theorem batch2922Part002_window39_piece493 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 493=true := by kernel_check_true
private theorem batch2922Part002_window39_piece494 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 494=true := by kernel_check_true
private theorem batch2922Part002_window39_piece495 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 495=true := by kernel_check_true
private theorem batch2922Part002_window39 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 123 = true :=
  (join_windows (step := 48) (j := 123) (join_windows (step := 24) (j := 246) batch2922Part002_window39_piece492 batch2922Part002_window39_piece493) (join_windows (step := 24) (j := 247) batch2922Part002_window39_piece494 batch2922Part002_window39_piece495))
private theorem batch2922Part002_through39 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 40 = true := Projected.grow batch2922Part002_through38 batch2922Part002_window39
private theorem batch2922Part002_window40_piece496 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 496=true := by kernel_check_true
private theorem batch2922Part002_window40_piece497 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 497=true := by kernel_check_true
private theorem batch2922Part002_window40_piece498 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 498=true := by kernel_check_true
private theorem batch2922Part002_window40_piece499 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 499=true := by kernel_check_true
private theorem batch2922Part002_window40 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 124 = true :=
  (join_windows (step := 48) (j := 124) (join_windows (step := 24) (j := 248) batch2922Part002_window40_piece496 batch2922Part002_window40_piece497) (join_windows (step := 24) (j := 249) batch2922Part002_window40_piece498 batch2922Part002_window40_piece499))
private theorem batch2922Part002_through40 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 41 = true := Projected.grow batch2922Part002_through39 batch2922Part002_window40
private theorem batch2922Part002_window41_piece500 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 500=true := by kernel_check_true
private theorem batch2922Part002_window41_piece501 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 501=true := by kernel_check_true
private theorem batch2922Part002_window41_piece502 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 502=true := by kernel_check_true
private theorem batch2922Part002_window41_piece503 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 24 503=true := by kernel_check_true
private theorem batch2922Part002_window41 : Projected.window 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 125 = true :=
  (join_windows (step := 48) (j := 125) (join_windows (step := 24) (j := 250) batch2922Part002_window41_piece500 batch2922Part002_window41_piece501) (join_windows (step := 24) (j := 251) batch2922Part002_window41_piece502 batch2922Part002_window41_piece503))
private theorem batch2922Part002_through41 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 42 = true := Projected.grow batch2922Part002_through40 batch2922Part002_window41
theorem batch2922Part002 : Projected.batch 10 0 ClassNumbers.base2922 PriceData.ledger2922 96 84 42 = true := batch2922Part002_through41

end Levine.BookPair.IntegerChecks
