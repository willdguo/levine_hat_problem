import Levine.BookPairClassNumbers.Part011
import Levine.BookPairPriceData.Part011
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


private theorem batch0027Part002_initial : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 0 = true := rfl
private theorem batch0027Part002_window0_piece336 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 336=true := by kernel_check_true
private theorem batch0027Part002_window0_piece337 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 337=true := by kernel_check_true
private theorem batch0027Part002_window0_piece338 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 338=true := by kernel_check_true
private theorem batch0027Part002_window0_piece339 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 339=true := by kernel_check_true
private theorem batch0027Part002_window0 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 = true :=
  (join_windows (step := 48) (j := 84) (join_windows (step := 24) (j := 168) batch0027Part002_window0_piece336 batch0027Part002_window0_piece337) (join_windows (step := 24) (j := 169) batch0027Part002_window0_piece338 batch0027Part002_window0_piece339))
private theorem batch0027Part002_through0 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 1 = true := Projected.grow batch0027Part002_initial batch0027Part002_window0
private theorem batch0027Part002_window1_piece340 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 340=true := by kernel_check_true
private theorem batch0027Part002_window1_piece341 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 341=true := by kernel_check_true
private theorem batch0027Part002_window1_piece342 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 342=true := by kernel_check_true
private theorem batch0027Part002_window1_piece343 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 343=true := by kernel_check_true
private theorem batch0027Part002_window1 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 85 = true :=
  (join_windows (step := 48) (j := 85) (join_windows (step := 24) (j := 170) batch0027Part002_window1_piece340 batch0027Part002_window1_piece341) (join_windows (step := 24) (j := 171) batch0027Part002_window1_piece342 batch0027Part002_window1_piece343))
private theorem batch0027Part002_through1 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 2 = true := Projected.grow batch0027Part002_through0 batch0027Part002_window1
private theorem batch0027Part002_window2_piece344 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 344=true := by kernel_check_true
private theorem batch0027Part002_window2_piece345 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 345=true := by kernel_check_true
private theorem batch0027Part002_window2_piece346 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 346=true := by kernel_check_true
private theorem batch0027Part002_window2_piece347 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 347=true := by kernel_check_true
private theorem batch0027Part002_window2 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 86 = true :=
  (join_windows (step := 48) (j := 86) (join_windows (step := 24) (j := 172) batch0027Part002_window2_piece344 batch0027Part002_window2_piece345) (join_windows (step := 24) (j := 173) batch0027Part002_window2_piece346 batch0027Part002_window2_piece347))
private theorem batch0027Part002_through2 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 3 = true := Projected.grow batch0027Part002_through1 batch0027Part002_window2
private theorem batch0027Part002_window3_piece348 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 348=true := by kernel_check_true
private theorem batch0027Part002_window3_piece349 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 349=true := by kernel_check_true
private theorem batch0027Part002_window3_piece350 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 350=true := by kernel_check_true
private theorem batch0027Part002_window3_piece351 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 351=true := by kernel_check_true
private theorem batch0027Part002_window3 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 87 = true :=
  (join_windows (step := 48) (j := 87) (join_windows (step := 24) (j := 174) batch0027Part002_window3_piece348 batch0027Part002_window3_piece349) (join_windows (step := 24) (j := 175) batch0027Part002_window3_piece350 batch0027Part002_window3_piece351))
private theorem batch0027Part002_through3 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 4 = true := Projected.grow batch0027Part002_through2 batch0027Part002_window3
private theorem batch0027Part002_window4_piece352 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 352=true := by kernel_check_true
private theorem batch0027Part002_window4_piece353 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 353=true := by kernel_check_true
private theorem batch0027Part002_window4_piece354 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 354=true := by kernel_check_true
private theorem batch0027Part002_window4_piece355 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 355=true := by kernel_check_true
private theorem batch0027Part002_window4 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 88 = true :=
  (join_windows (step := 48) (j := 88) (join_windows (step := 24) (j := 176) batch0027Part002_window4_piece352 batch0027Part002_window4_piece353) (join_windows (step := 24) (j := 177) batch0027Part002_window4_piece354 batch0027Part002_window4_piece355))
private theorem batch0027Part002_through4 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 5 = true := Projected.grow batch0027Part002_through3 batch0027Part002_window4
private theorem batch0027Part002_window5_piece356 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 356=true := by kernel_check_true
private theorem batch0027Part002_window5_piece357 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 357=true := by kernel_check_true
private theorem batch0027Part002_window5_piece358 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 358=true := by kernel_check_true
private theorem batch0027Part002_window5_piece359 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 359=true := by kernel_check_true
private theorem batch0027Part002_window5 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 89 = true :=
  (join_windows (step := 48) (j := 89) (join_windows (step := 24) (j := 178) batch0027Part002_window5_piece356 batch0027Part002_window5_piece357) (join_windows (step := 24) (j := 179) batch0027Part002_window5_piece358 batch0027Part002_window5_piece359))
private theorem batch0027Part002_through5 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 6 = true := Projected.grow batch0027Part002_through4 batch0027Part002_window5
private theorem batch0027Part002_window6_piece360 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 360=true := by kernel_check_true
private theorem batch0027Part002_window6_piece361 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 361=true := by kernel_check_true
private theorem batch0027Part002_window6_piece362 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 362=true := by kernel_check_true
private theorem batch0027Part002_window6_piece363 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 363=true := by kernel_check_true
private theorem batch0027Part002_window6 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 90 = true :=
  (join_windows (step := 48) (j := 90) (join_windows (step := 24) (j := 180) batch0027Part002_window6_piece360 batch0027Part002_window6_piece361) (join_windows (step := 24) (j := 181) batch0027Part002_window6_piece362 batch0027Part002_window6_piece363))
private theorem batch0027Part002_through6 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 7 = true := Projected.grow batch0027Part002_through5 batch0027Part002_window6
private theorem batch0027Part002_window7_piece364 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 364=true := by kernel_check_true
private theorem batch0027Part002_window7_piece365 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 365=true := by kernel_check_true
private theorem batch0027Part002_window7_piece366 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 366=true := by kernel_check_true
private theorem batch0027Part002_window7_piece367 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 367=true := by kernel_check_true
private theorem batch0027Part002_window7 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 91 = true :=
  (join_windows (step := 48) (j := 91) (join_windows (step := 24) (j := 182) batch0027Part002_window7_piece364 batch0027Part002_window7_piece365) (join_windows (step := 24) (j := 183) batch0027Part002_window7_piece366 batch0027Part002_window7_piece367))
private theorem batch0027Part002_through7 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 8 = true := Projected.grow batch0027Part002_through6 batch0027Part002_window7
private theorem batch0027Part002_window8_piece368 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 368=true := by kernel_check_true
private theorem batch0027Part002_window8_piece369 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 369=true := by kernel_check_true
private theorem batch0027Part002_window8_piece370 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 370=true := by kernel_check_true
private theorem batch0027Part002_window8_piece371 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 371=true := by kernel_check_true
private theorem batch0027Part002_window8 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 92 = true :=
  (join_windows (step := 48) (j := 92) (join_windows (step := 24) (j := 184) batch0027Part002_window8_piece368 batch0027Part002_window8_piece369) (join_windows (step := 24) (j := 185) batch0027Part002_window8_piece370 batch0027Part002_window8_piece371))
private theorem batch0027Part002_through8 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 9 = true := Projected.grow batch0027Part002_through7 batch0027Part002_window8
private theorem batch0027Part002_window9_piece372 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 372=true := by kernel_check_true
private theorem batch0027Part002_window9_piece373 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 373=true := by kernel_check_true
private theorem batch0027Part002_window9_piece374 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 374=true := by kernel_check_true
private theorem batch0027Part002_window9_piece375 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 375=true := by kernel_check_true
private theorem batch0027Part002_window9 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 93 = true :=
  (join_windows (step := 48) (j := 93) (join_windows (step := 24) (j := 186) batch0027Part002_window9_piece372 batch0027Part002_window9_piece373) (join_windows (step := 24) (j := 187) batch0027Part002_window9_piece374 batch0027Part002_window9_piece375))
private theorem batch0027Part002_through9 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 10 = true := Projected.grow batch0027Part002_through8 batch0027Part002_window9
private theorem batch0027Part002_window10_piece376 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 376=true := by kernel_check_true
private theorem batch0027Part002_window10_piece377 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 377=true := by kernel_check_true
private theorem batch0027Part002_window10_piece378 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 378=true := by kernel_check_true
private theorem batch0027Part002_window10_piece379 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 379=true := by kernel_check_true
private theorem batch0027Part002_window10 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 94 = true :=
  (join_windows (step := 48) (j := 94) (join_windows (step := 24) (j := 188) batch0027Part002_window10_piece376 batch0027Part002_window10_piece377) (join_windows (step := 24) (j := 189) batch0027Part002_window10_piece378 batch0027Part002_window10_piece379))
private theorem batch0027Part002_through10 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 11 = true := Projected.grow batch0027Part002_through9 batch0027Part002_window10
private theorem batch0027Part002_window11_piece380 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 380=true := by kernel_check_true
private theorem batch0027Part002_window11_piece381 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 381=true := by kernel_check_true
private theorem batch0027Part002_window11_piece382 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 382=true := by kernel_check_true
private theorem batch0027Part002_window11_piece383 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 383=true := by kernel_check_true
private theorem batch0027Part002_window11 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 95 = true :=
  (join_windows (step := 48) (j := 95) (join_windows (step := 24) (j := 190) batch0027Part002_window11_piece380 batch0027Part002_window11_piece381) (join_windows (step := 24) (j := 191) batch0027Part002_window11_piece382 batch0027Part002_window11_piece383))
private theorem batch0027Part002_through11 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 12 = true := Projected.grow batch0027Part002_through10 batch0027Part002_window11
private theorem batch0027Part002_window12_piece384 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 384=true := by kernel_check_true
private theorem batch0027Part002_window12_piece385 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 385=true := by kernel_check_true
private theorem batch0027Part002_window12_piece386 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 386=true := by kernel_check_true
private theorem batch0027Part002_window12_piece387 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 387=true := by kernel_check_true
private theorem batch0027Part002_window12 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 96 = true :=
  (join_windows (step := 48) (j := 96) (join_windows (step := 24) (j := 192) batch0027Part002_window12_piece384 batch0027Part002_window12_piece385) (join_windows (step := 24) (j := 193) batch0027Part002_window12_piece386 batch0027Part002_window12_piece387))
private theorem batch0027Part002_through12 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 13 = true := Projected.grow batch0027Part002_through11 batch0027Part002_window12
private theorem batch0027Part002_window13_piece388 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 388=true := by kernel_check_true
private theorem batch0027Part002_window13_piece389 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 389=true := by kernel_check_true
private theorem batch0027Part002_window13_piece390 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 390=true := by kernel_check_true
private theorem batch0027Part002_window13_piece391 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 391=true := by kernel_check_true
private theorem batch0027Part002_window13 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 97 = true :=
  (join_windows (step := 48) (j := 97) (join_windows (step := 24) (j := 194) batch0027Part002_window13_piece388 batch0027Part002_window13_piece389) (join_windows (step := 24) (j := 195) batch0027Part002_window13_piece390 batch0027Part002_window13_piece391))
private theorem batch0027Part002_through13 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 14 = true := Projected.grow batch0027Part002_through12 batch0027Part002_window13
private theorem batch0027Part002_window14_piece392 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 392=true := by kernel_check_true
private theorem batch0027Part002_window14_piece393 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 393=true := by kernel_check_true
private theorem batch0027Part002_window14_piece394 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 394=true := by kernel_check_true
private theorem batch0027Part002_window14_piece395 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 395=true := by kernel_check_true
private theorem batch0027Part002_window14 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 98 = true :=
  (join_windows (step := 48) (j := 98) (join_windows (step := 24) (j := 196) batch0027Part002_window14_piece392 batch0027Part002_window14_piece393) (join_windows (step := 24) (j := 197) batch0027Part002_window14_piece394 batch0027Part002_window14_piece395))
private theorem batch0027Part002_through14 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 15 = true := Projected.grow batch0027Part002_through13 batch0027Part002_window14
private theorem batch0027Part002_window15_piece396 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 396=true := by kernel_check_true
private theorem batch0027Part002_window15_piece397 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 397=true := by kernel_check_true
private theorem batch0027Part002_window15_piece398 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 398=true := by kernel_check_true
private theorem batch0027Part002_window15_piece399 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 399=true := by kernel_check_true
private theorem batch0027Part002_window15 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 99 = true :=
  (join_windows (step := 48) (j := 99) (join_windows (step := 24) (j := 198) batch0027Part002_window15_piece396 batch0027Part002_window15_piece397) (join_windows (step := 24) (j := 199) batch0027Part002_window15_piece398 batch0027Part002_window15_piece399))
private theorem batch0027Part002_through15 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 16 = true := Projected.grow batch0027Part002_through14 batch0027Part002_window15
private theorem batch0027Part002_window16_piece400 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 400=true := by kernel_check_true
private theorem batch0027Part002_window16_piece401 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 401=true := by kernel_check_true
private theorem batch0027Part002_window16_piece402 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 402=true := by kernel_check_true
private theorem batch0027Part002_window16_piece403 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 403=true := by kernel_check_true
private theorem batch0027Part002_window16 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 100 = true :=
  (join_windows (step := 48) (j := 100) (join_windows (step := 24) (j := 200) batch0027Part002_window16_piece400 batch0027Part002_window16_piece401) (join_windows (step := 24) (j := 201) batch0027Part002_window16_piece402 batch0027Part002_window16_piece403))
private theorem batch0027Part002_through16 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 17 = true := Projected.grow batch0027Part002_through15 batch0027Part002_window16
private theorem batch0027Part002_window17_piece404 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 404=true := by kernel_check_true
private theorem batch0027Part002_window17_piece405 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 405=true := by kernel_check_true
private theorem batch0027Part002_window17_piece406 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 406=true := by kernel_check_true
private theorem batch0027Part002_window17_piece407 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 407=true := by kernel_check_true
private theorem batch0027Part002_window17 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 101 = true :=
  (join_windows (step := 48) (j := 101) (join_windows (step := 24) (j := 202) batch0027Part002_window17_piece404 batch0027Part002_window17_piece405) (join_windows (step := 24) (j := 203) batch0027Part002_window17_piece406 batch0027Part002_window17_piece407))
private theorem batch0027Part002_through17 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 18 = true := Projected.grow batch0027Part002_through16 batch0027Part002_window17
private theorem batch0027Part002_window18_piece408 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 408=true := by kernel_check_true
private theorem batch0027Part002_window18_piece409 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 409=true := by kernel_check_true
private theorem batch0027Part002_window18_piece410 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 410=true := by kernel_check_true
private theorem batch0027Part002_window18_piece411 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 411=true := by kernel_check_true
private theorem batch0027Part002_window18 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 102 = true :=
  (join_windows (step := 48) (j := 102) (join_windows (step := 24) (j := 204) batch0027Part002_window18_piece408 batch0027Part002_window18_piece409) (join_windows (step := 24) (j := 205) batch0027Part002_window18_piece410 batch0027Part002_window18_piece411))
private theorem batch0027Part002_through18 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 19 = true := Projected.grow batch0027Part002_through17 batch0027Part002_window18
private theorem batch0027Part002_window19_piece412 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 412=true := by kernel_check_true
private theorem batch0027Part002_window19_piece413 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 413=true := by kernel_check_true
private theorem batch0027Part002_window19_piece414 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 414=true := by kernel_check_true
private theorem batch0027Part002_window19_piece415 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 415=true := by kernel_check_true
private theorem batch0027Part002_window19 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 103 = true :=
  (join_windows (step := 48) (j := 103) (join_windows (step := 24) (j := 206) batch0027Part002_window19_piece412 batch0027Part002_window19_piece413) (join_windows (step := 24) (j := 207) batch0027Part002_window19_piece414 batch0027Part002_window19_piece415))
private theorem batch0027Part002_through19 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 20 = true := Projected.grow batch0027Part002_through18 batch0027Part002_window19
private theorem batch0027Part002_window20_piece416 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 416=true := by kernel_check_true
private theorem batch0027Part002_window20_piece417 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 417=true := by kernel_check_true
private theorem batch0027Part002_window20_piece418 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 418=true := by kernel_check_true
private theorem batch0027Part002_window20_piece419 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 419=true := by kernel_check_true
private theorem batch0027Part002_window20 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 104 = true :=
  (join_windows (step := 48) (j := 104) (join_windows (step := 24) (j := 208) batch0027Part002_window20_piece416 batch0027Part002_window20_piece417) (join_windows (step := 24) (j := 209) batch0027Part002_window20_piece418 batch0027Part002_window20_piece419))
private theorem batch0027Part002_through20 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 21 = true := Projected.grow batch0027Part002_through19 batch0027Part002_window20
private theorem batch0027Part002_window21_piece420 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 420=true := by kernel_check_true
private theorem batch0027Part002_window21_piece421 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 421=true := by kernel_check_true
private theorem batch0027Part002_window21_piece422 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 422=true := by kernel_check_true
private theorem batch0027Part002_window21_piece423 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 423=true := by kernel_check_true
private theorem batch0027Part002_window21 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 105 = true :=
  (join_windows (step := 48) (j := 105) (join_windows (step := 24) (j := 210) batch0027Part002_window21_piece420 batch0027Part002_window21_piece421) (join_windows (step := 24) (j := 211) batch0027Part002_window21_piece422 batch0027Part002_window21_piece423))
private theorem batch0027Part002_through21 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 22 = true := Projected.grow batch0027Part002_through20 batch0027Part002_window21
private theorem batch0027Part002_window22_piece424 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 424=true := by kernel_check_true
private theorem batch0027Part002_window22_piece425 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 425=true := by kernel_check_true
private theorem batch0027Part002_window22_piece426 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 426=true := by kernel_check_true
private theorem batch0027Part002_window22_piece427 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 427=true := by kernel_check_true
private theorem batch0027Part002_window22 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 106 = true :=
  (join_windows (step := 48) (j := 106) (join_windows (step := 24) (j := 212) batch0027Part002_window22_piece424 batch0027Part002_window22_piece425) (join_windows (step := 24) (j := 213) batch0027Part002_window22_piece426 batch0027Part002_window22_piece427))
private theorem batch0027Part002_through22 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 23 = true := Projected.grow batch0027Part002_through21 batch0027Part002_window22
private theorem batch0027Part002_window23_piece428 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 428=true := by kernel_check_true
private theorem batch0027Part002_window23_piece429 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 429=true := by kernel_check_true
private theorem batch0027Part002_window23_piece430 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 430=true := by kernel_check_true
private theorem batch0027Part002_window23_piece431 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 431=true := by kernel_check_true
private theorem batch0027Part002_window23 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 107 = true :=
  (join_windows (step := 48) (j := 107) (join_windows (step := 24) (j := 214) batch0027Part002_window23_piece428 batch0027Part002_window23_piece429) (join_windows (step := 24) (j := 215) batch0027Part002_window23_piece430 batch0027Part002_window23_piece431))
private theorem batch0027Part002_through23 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 24 = true := Projected.grow batch0027Part002_through22 batch0027Part002_window23
private theorem batch0027Part002_window24_piece432 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 432=true := by kernel_check_true
private theorem batch0027Part002_window24_piece433 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 433=true := by kernel_check_true
private theorem batch0027Part002_window24_piece434 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 434=true := by kernel_check_true
private theorem batch0027Part002_window24_piece435 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 435=true := by kernel_check_true
private theorem batch0027Part002_window24 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 108 = true :=
  (join_windows (step := 48) (j := 108) (join_windows (step := 24) (j := 216) batch0027Part002_window24_piece432 batch0027Part002_window24_piece433) (join_windows (step := 24) (j := 217) batch0027Part002_window24_piece434 batch0027Part002_window24_piece435))
private theorem batch0027Part002_through24 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 25 = true := Projected.grow batch0027Part002_through23 batch0027Part002_window24
private theorem batch0027Part002_window25_piece436 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 436=true := by kernel_check_true
private theorem batch0027Part002_window25_piece437 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 437=true := by kernel_check_true
private theorem batch0027Part002_window25_piece438 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 438=true := by kernel_check_true
private theorem batch0027Part002_window25_piece439 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 439=true := by kernel_check_true
private theorem batch0027Part002_window25 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 109 = true :=
  (join_windows (step := 48) (j := 109) (join_windows (step := 24) (j := 218) batch0027Part002_window25_piece436 batch0027Part002_window25_piece437) (join_windows (step := 24) (j := 219) batch0027Part002_window25_piece438 batch0027Part002_window25_piece439))
private theorem batch0027Part002_through25 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 26 = true := Projected.grow batch0027Part002_through24 batch0027Part002_window25
private theorem batch0027Part002_window26_piece440 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 440=true := by kernel_check_true
private theorem batch0027Part002_window26_piece441 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 441=true := by kernel_check_true
private theorem batch0027Part002_window26_piece442 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 442=true := by kernel_check_true
private theorem batch0027Part002_window26_piece443 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 443=true := by kernel_check_true
private theorem batch0027Part002_window26 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 110 = true :=
  (join_windows (step := 48) (j := 110) (join_windows (step := 24) (j := 220) batch0027Part002_window26_piece440 batch0027Part002_window26_piece441) (join_windows (step := 24) (j := 221) batch0027Part002_window26_piece442 batch0027Part002_window26_piece443))
private theorem batch0027Part002_through26 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 27 = true := Projected.grow batch0027Part002_through25 batch0027Part002_window26
private theorem batch0027Part002_window27_piece444 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 444=true := by kernel_check_true
private theorem batch0027Part002_window27_piece445 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 445=true := by kernel_check_true
private theorem batch0027Part002_window27_piece446 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 446=true := by kernel_check_true
private theorem batch0027Part002_window27_piece447 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 24 447=true := by kernel_check_true
private theorem batch0027Part002_window27 : Projected.window 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 111 = true :=
  (join_windows (step := 48) (j := 111) (join_windows (step := 24) (j := 222) batch0027Part002_window27_piece444 batch0027Part002_window27_piece445) (join_windows (step := 24) (j := 223) batch0027Part002_window27_piece446 batch0027Part002_window27_piece447))
private theorem batch0027Part002_through27 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 28 = true := Projected.grow batch0027Part002_through26 batch0027Part002_window27
theorem batch0027Part002 : Projected.batch 10 0 ClassNumbers.base0027 PriceData.ledger0027 96 84 28 = true := batch0027Part002_through27

end Levine.BookPair.IntegerChecks
