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


private theorem batch2923Part001_initial : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 0 = true := rfl
private theorem batch2923Part001_window0_piece336 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 336=true := by kernel_check_true
private theorem batch2923Part001_window0_piece337 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 337=true := by kernel_check_true
private theorem batch2923Part001_window0_piece338 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 338=true := by kernel_check_true
private theorem batch2923Part001_window0_piece339 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 339=true := by kernel_check_true
private theorem batch2923Part001_window0_piece340 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 340=true := by kernel_check_true
private theorem batch2923Part001_window0_piece341 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 341=true := by kernel_check_true
private theorem batch2923Part001_window0_piece342 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 342=true := by kernel_check_true
private theorem batch2923Part001_window0_piece343 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 343=true := by kernel_check_true
private theorem batch2923Part001_window0 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 = true :=
  (join_windows (step := 48) (j := 42) (join_windows (step := 24) (j := 84) (join_windows (step := 12) (j := 168) batch2923Part001_window0_piece336 batch2923Part001_window0_piece337) (join_windows (step := 12) (j := 169) batch2923Part001_window0_piece338 batch2923Part001_window0_piece339)) (join_windows (step := 24) (j := 85) (join_windows (step := 12) (j := 170) batch2923Part001_window0_piece340 batch2923Part001_window0_piece341) (join_windows (step := 12) (j := 171) batch2923Part001_window0_piece342 batch2923Part001_window0_piece343)))
private theorem batch2923Part001_through0 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 1 = true := Projected.grow batch2923Part001_initial batch2923Part001_window0
private theorem batch2923Part001_window1_piece344 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 344=true := by kernel_check_true
private theorem batch2923Part001_window1_piece345 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 345=true := by kernel_check_true
private theorem batch2923Part001_window1_piece346 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 346=true := by kernel_check_true
private theorem batch2923Part001_window1_piece347 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 347=true := by kernel_check_true
private theorem batch2923Part001_window1_piece348 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 348=true := by kernel_check_true
private theorem batch2923Part001_window1_piece349 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 349=true := by kernel_check_true
private theorem batch2923Part001_window1_piece350 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 350=true := by kernel_check_true
private theorem batch2923Part001_window1_piece351 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 351=true := by kernel_check_true
private theorem batch2923Part001_window1 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 43 = true :=
  (join_windows (step := 48) (j := 43) (join_windows (step := 24) (j := 86) (join_windows (step := 12) (j := 172) batch2923Part001_window1_piece344 batch2923Part001_window1_piece345) (join_windows (step := 12) (j := 173) batch2923Part001_window1_piece346 batch2923Part001_window1_piece347)) (join_windows (step := 24) (j := 87) (join_windows (step := 12) (j := 174) batch2923Part001_window1_piece348 batch2923Part001_window1_piece349) (join_windows (step := 12) (j := 175) batch2923Part001_window1_piece350 batch2923Part001_window1_piece351)))
private theorem batch2923Part001_through1 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 2 = true := Projected.grow batch2923Part001_through0 batch2923Part001_window1
private theorem batch2923Part001_window2_piece352 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 352=true := by kernel_check_true
private theorem batch2923Part001_window2_piece353 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 353=true := by kernel_check_true
private theorem batch2923Part001_window2_piece354 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 354=true := by kernel_check_true
private theorem batch2923Part001_window2_piece355 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 355=true := by kernel_check_true
private theorem batch2923Part001_window2_piece356 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 356=true := by kernel_check_true
private theorem batch2923Part001_window2_piece357 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 357=true := by kernel_check_true
private theorem batch2923Part001_window2_piece358 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 358=true := by kernel_check_true
private theorem batch2923Part001_window2_piece359 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 359=true := by kernel_check_true
private theorem batch2923Part001_window2 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 44 = true :=
  (join_windows (step := 48) (j := 44) (join_windows (step := 24) (j := 88) (join_windows (step := 12) (j := 176) batch2923Part001_window2_piece352 batch2923Part001_window2_piece353) (join_windows (step := 12) (j := 177) batch2923Part001_window2_piece354 batch2923Part001_window2_piece355)) (join_windows (step := 24) (j := 89) (join_windows (step := 12) (j := 178) batch2923Part001_window2_piece356 batch2923Part001_window2_piece357) (join_windows (step := 12) (j := 179) batch2923Part001_window2_piece358 batch2923Part001_window2_piece359)))
private theorem batch2923Part001_through2 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 3 = true := Projected.grow batch2923Part001_through1 batch2923Part001_window2
private theorem batch2923Part001_window3_piece360 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 360=true := by kernel_check_true
private theorem batch2923Part001_window3_piece361 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 361=true := by kernel_check_true
private theorem batch2923Part001_window3_piece362 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 362=true := by kernel_check_true
private theorem batch2923Part001_window3_piece363 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 363=true := by kernel_check_true
private theorem batch2923Part001_window3_piece364 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 364=true := by kernel_check_true
private theorem batch2923Part001_window3_piece365 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 365=true := by kernel_check_true
private theorem batch2923Part001_window3_piece366 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 366=true := by kernel_check_true
private theorem batch2923Part001_window3_piece367 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 367=true := by kernel_check_true
private theorem batch2923Part001_window3 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 45 = true :=
  (join_windows (step := 48) (j := 45) (join_windows (step := 24) (j := 90) (join_windows (step := 12) (j := 180) batch2923Part001_window3_piece360 batch2923Part001_window3_piece361) (join_windows (step := 12) (j := 181) batch2923Part001_window3_piece362 batch2923Part001_window3_piece363)) (join_windows (step := 24) (j := 91) (join_windows (step := 12) (j := 182) batch2923Part001_window3_piece364 batch2923Part001_window3_piece365) (join_windows (step := 12) (j := 183) batch2923Part001_window3_piece366 batch2923Part001_window3_piece367)))
private theorem batch2923Part001_through3 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 4 = true := Projected.grow batch2923Part001_through2 batch2923Part001_window3
private theorem batch2923Part001_window4_piece368 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 368=true := by kernel_check_true
private theorem batch2923Part001_window4_piece369 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 369=true := by kernel_check_true
private theorem batch2923Part001_window4_piece370 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 370=true := by kernel_check_true
private theorem batch2923Part001_window4_piece371 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 371=true := by kernel_check_true
private theorem batch2923Part001_window4_piece372 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 372=true := by kernel_check_true
private theorem batch2923Part001_window4_piece373 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 373=true := by kernel_check_true
private theorem batch2923Part001_window4_piece374 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 374=true := by kernel_check_true
private theorem batch2923Part001_window4_piece375 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 375=true := by kernel_check_true
private theorem batch2923Part001_window4 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 46 = true :=
  (join_windows (step := 48) (j := 46) (join_windows (step := 24) (j := 92) (join_windows (step := 12) (j := 184) batch2923Part001_window4_piece368 batch2923Part001_window4_piece369) (join_windows (step := 12) (j := 185) batch2923Part001_window4_piece370 batch2923Part001_window4_piece371)) (join_windows (step := 24) (j := 93) (join_windows (step := 12) (j := 186) batch2923Part001_window4_piece372 batch2923Part001_window4_piece373) (join_windows (step := 12) (j := 187) batch2923Part001_window4_piece374 batch2923Part001_window4_piece375)))
private theorem batch2923Part001_through4 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 5 = true := Projected.grow batch2923Part001_through3 batch2923Part001_window4
private theorem batch2923Part001_window5_piece376 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 376=true := by kernel_check_true
private theorem batch2923Part001_window5_piece377 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 377=true := by kernel_check_true
private theorem batch2923Part001_window5_piece378 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 378=true := by kernel_check_true
private theorem batch2923Part001_window5_piece379 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 379=true := by kernel_check_true
private theorem batch2923Part001_window5_piece380 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 380=true := by kernel_check_true
private theorem batch2923Part001_window5_piece381 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 381=true := by kernel_check_true
private theorem batch2923Part001_window5_piece382 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 382=true := by kernel_check_true
private theorem batch2923Part001_window5_piece383 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 383=true := by kernel_check_true
private theorem batch2923Part001_window5 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 47 = true :=
  (join_windows (step := 48) (j := 47) (join_windows (step := 24) (j := 94) (join_windows (step := 12) (j := 188) batch2923Part001_window5_piece376 batch2923Part001_window5_piece377) (join_windows (step := 12) (j := 189) batch2923Part001_window5_piece378 batch2923Part001_window5_piece379)) (join_windows (step := 24) (j := 95) (join_windows (step := 12) (j := 190) batch2923Part001_window5_piece380 batch2923Part001_window5_piece381) (join_windows (step := 12) (j := 191) batch2923Part001_window5_piece382 batch2923Part001_window5_piece383)))
private theorem batch2923Part001_through5 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 6 = true := Projected.grow batch2923Part001_through4 batch2923Part001_window5
private theorem batch2923Part001_window6_piece384 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 384=true := by kernel_check_true
private theorem batch2923Part001_window6_piece385 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 385=true := by kernel_check_true
private theorem batch2923Part001_window6_piece386 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 386=true := by kernel_check_true
private theorem batch2923Part001_window6_piece387 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 387=true := by kernel_check_true
private theorem batch2923Part001_window6_piece388 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 388=true := by kernel_check_true
private theorem batch2923Part001_window6_piece389 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 389=true := by kernel_check_true
private theorem batch2923Part001_window6_piece390 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 390=true := by kernel_check_true
private theorem batch2923Part001_window6_piece391 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 391=true := by kernel_check_true
private theorem batch2923Part001_window6 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 48 = true :=
  (join_windows (step := 48) (j := 48) (join_windows (step := 24) (j := 96) (join_windows (step := 12) (j := 192) batch2923Part001_window6_piece384 batch2923Part001_window6_piece385) (join_windows (step := 12) (j := 193) batch2923Part001_window6_piece386 batch2923Part001_window6_piece387)) (join_windows (step := 24) (j := 97) (join_windows (step := 12) (j := 194) batch2923Part001_window6_piece388 batch2923Part001_window6_piece389) (join_windows (step := 12) (j := 195) batch2923Part001_window6_piece390 batch2923Part001_window6_piece391)))
private theorem batch2923Part001_through6 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 7 = true := Projected.grow batch2923Part001_through5 batch2923Part001_window6
private theorem batch2923Part001_window7_piece392 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 392=true := by kernel_check_true
private theorem batch2923Part001_window7_piece393 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 393=true := by kernel_check_true
private theorem batch2923Part001_window7_piece394 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 394=true := by kernel_check_true
private theorem batch2923Part001_window7_piece395 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 395=true := by kernel_check_true
private theorem batch2923Part001_window7_piece396 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 396=true := by kernel_check_true
private theorem batch2923Part001_window7_piece397 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 397=true := by kernel_check_true
private theorem batch2923Part001_window7_piece398 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 398=true := by kernel_check_true
private theorem batch2923Part001_window7_piece399 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 399=true := by kernel_check_true
private theorem batch2923Part001_window7 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 49 = true :=
  (join_windows (step := 48) (j := 49) (join_windows (step := 24) (j := 98) (join_windows (step := 12) (j := 196) batch2923Part001_window7_piece392 batch2923Part001_window7_piece393) (join_windows (step := 12) (j := 197) batch2923Part001_window7_piece394 batch2923Part001_window7_piece395)) (join_windows (step := 24) (j := 99) (join_windows (step := 12) (j := 198) batch2923Part001_window7_piece396 batch2923Part001_window7_piece397) (join_windows (step := 12) (j := 199) batch2923Part001_window7_piece398 batch2923Part001_window7_piece399)))
private theorem batch2923Part001_through7 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 8 = true := Projected.grow batch2923Part001_through6 batch2923Part001_window7
private theorem batch2923Part001_window8_piece400 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 400=true := by kernel_check_true
private theorem batch2923Part001_window8_piece401 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 401=true := by kernel_check_true
private theorem batch2923Part001_window8_piece402 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 402=true := by kernel_check_true
private theorem batch2923Part001_window8_piece403 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 403=true := by kernel_check_true
private theorem batch2923Part001_window8_piece404 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 404=true := by kernel_check_true
private theorem batch2923Part001_window8_piece405 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 405=true := by kernel_check_true
private theorem batch2923Part001_window8_piece406 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 406=true := by kernel_check_true
private theorem batch2923Part001_window8_piece407 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 407=true := by kernel_check_true
private theorem batch2923Part001_window8 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 50 = true :=
  (join_windows (step := 48) (j := 50) (join_windows (step := 24) (j := 100) (join_windows (step := 12) (j := 200) batch2923Part001_window8_piece400 batch2923Part001_window8_piece401) (join_windows (step := 12) (j := 201) batch2923Part001_window8_piece402 batch2923Part001_window8_piece403)) (join_windows (step := 24) (j := 101) (join_windows (step := 12) (j := 202) batch2923Part001_window8_piece404 batch2923Part001_window8_piece405) (join_windows (step := 12) (j := 203) batch2923Part001_window8_piece406 batch2923Part001_window8_piece407)))
private theorem batch2923Part001_through8 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 9 = true := Projected.grow batch2923Part001_through7 batch2923Part001_window8
private theorem batch2923Part001_window9_piece408 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 408=true := by kernel_check_true
private theorem batch2923Part001_window9_piece409 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 409=true := by kernel_check_true
private theorem batch2923Part001_window9_piece410 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 410=true := by kernel_check_true
private theorem batch2923Part001_window9_piece411 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 411=true := by kernel_check_true
private theorem batch2923Part001_window9_piece412 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 412=true := by kernel_check_true
private theorem batch2923Part001_window9_piece413 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 413=true := by kernel_check_true
private theorem batch2923Part001_window9_piece414 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 414=true := by kernel_check_true
private theorem batch2923Part001_window9_piece415 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 415=true := by kernel_check_true
private theorem batch2923Part001_window9 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 51 = true :=
  (join_windows (step := 48) (j := 51) (join_windows (step := 24) (j := 102) (join_windows (step := 12) (j := 204) batch2923Part001_window9_piece408 batch2923Part001_window9_piece409) (join_windows (step := 12) (j := 205) batch2923Part001_window9_piece410 batch2923Part001_window9_piece411)) (join_windows (step := 24) (j := 103) (join_windows (step := 12) (j := 206) batch2923Part001_window9_piece412 batch2923Part001_window9_piece413) (join_windows (step := 12) (j := 207) batch2923Part001_window9_piece414 batch2923Part001_window9_piece415)))
private theorem batch2923Part001_through9 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 10 = true := Projected.grow batch2923Part001_through8 batch2923Part001_window9
private theorem batch2923Part001_window10_piece416 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 416=true := by kernel_check_true
private theorem batch2923Part001_window10_piece417 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 417=true := by kernel_check_true
private theorem batch2923Part001_window10_piece418 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 418=true := by kernel_check_true
private theorem batch2923Part001_window10_piece419 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 419=true := by kernel_check_true
private theorem batch2923Part001_window10_piece420 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 420=true := by kernel_check_true
private theorem batch2923Part001_window10_piece421 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 421=true := by kernel_check_true
private theorem batch2923Part001_window10_piece422 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 422=true := by kernel_check_true
private theorem batch2923Part001_window10_piece423 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 423=true := by kernel_check_true
private theorem batch2923Part001_window10 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 52 = true :=
  (join_windows (step := 48) (j := 52) (join_windows (step := 24) (j := 104) (join_windows (step := 12) (j := 208) batch2923Part001_window10_piece416 batch2923Part001_window10_piece417) (join_windows (step := 12) (j := 209) batch2923Part001_window10_piece418 batch2923Part001_window10_piece419)) (join_windows (step := 24) (j := 105) (join_windows (step := 12) (j := 210) batch2923Part001_window10_piece420 batch2923Part001_window10_piece421) (join_windows (step := 12) (j := 211) batch2923Part001_window10_piece422 batch2923Part001_window10_piece423)))
private theorem batch2923Part001_through10 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 11 = true := Projected.grow batch2923Part001_through9 batch2923Part001_window10
private theorem batch2923Part001_window11_piece424 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 424=true := by kernel_check_true
private theorem batch2923Part001_window11_piece425 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 425=true := by kernel_check_true
private theorem batch2923Part001_window11_piece426 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 426=true := by kernel_check_true
private theorem batch2923Part001_window11_piece427 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 427=true := by kernel_check_true
private theorem batch2923Part001_window11_piece428 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 428=true := by kernel_check_true
private theorem batch2923Part001_window11_piece429 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 429=true := by kernel_check_true
private theorem batch2923Part001_window11_piece430 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 430=true := by kernel_check_true
private theorem batch2923Part001_window11_piece431 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 431=true := by kernel_check_true
private theorem batch2923Part001_window11 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 53 = true :=
  (join_windows (step := 48) (j := 53) (join_windows (step := 24) (j := 106) (join_windows (step := 12) (j := 212) batch2923Part001_window11_piece424 batch2923Part001_window11_piece425) (join_windows (step := 12) (j := 213) batch2923Part001_window11_piece426 batch2923Part001_window11_piece427)) (join_windows (step := 24) (j := 107) (join_windows (step := 12) (j := 214) batch2923Part001_window11_piece428 batch2923Part001_window11_piece429) (join_windows (step := 12) (j := 215) batch2923Part001_window11_piece430 batch2923Part001_window11_piece431)))
private theorem batch2923Part001_through11 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 12 = true := Projected.grow batch2923Part001_through10 batch2923Part001_window11
private theorem batch2923Part001_window12_piece432 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 432=true := by kernel_check_true
private theorem batch2923Part001_window12_piece433 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 433=true := by kernel_check_true
private theorem batch2923Part001_window12_piece434 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 434=true := by kernel_check_true
private theorem batch2923Part001_window12_piece435 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 435=true := by kernel_check_true
private theorem batch2923Part001_window12_piece436 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 436=true := by kernel_check_true
private theorem batch2923Part001_window12_piece437 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 437=true := by kernel_check_true
private theorem batch2923Part001_window12_piece438 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 438=true := by kernel_check_true
private theorem batch2923Part001_window12_piece439 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 439=true := by kernel_check_true
private theorem batch2923Part001_window12 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 54 = true :=
  (join_windows (step := 48) (j := 54) (join_windows (step := 24) (j := 108) (join_windows (step := 12) (j := 216) batch2923Part001_window12_piece432 batch2923Part001_window12_piece433) (join_windows (step := 12) (j := 217) batch2923Part001_window12_piece434 batch2923Part001_window12_piece435)) (join_windows (step := 24) (j := 109) (join_windows (step := 12) (j := 218) batch2923Part001_window12_piece436 batch2923Part001_window12_piece437) (join_windows (step := 12) (j := 219) batch2923Part001_window12_piece438 batch2923Part001_window12_piece439)))
private theorem batch2923Part001_through12 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 13 = true := Projected.grow batch2923Part001_through11 batch2923Part001_window12
private theorem batch2923Part001_window13_piece440 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 440=true := by kernel_check_true
private theorem batch2923Part001_window13_piece441 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 441=true := by kernel_check_true
private theorem batch2923Part001_window13_piece442 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 442=true := by kernel_check_true
private theorem batch2923Part001_window13_piece443 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 443=true := by kernel_check_true
private theorem batch2923Part001_window13_piece444 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 444=true := by kernel_check_true
private theorem batch2923Part001_window13_piece445 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 445=true := by kernel_check_true
private theorem batch2923Part001_window13_piece446 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 446=true := by kernel_check_true
private theorem batch2923Part001_window13_piece447 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 447=true := by kernel_check_true
private theorem batch2923Part001_window13 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 55 = true :=
  (join_windows (step := 48) (j := 55) (join_windows (step := 24) (j := 110) (join_windows (step := 12) (j := 220) batch2923Part001_window13_piece440 batch2923Part001_window13_piece441) (join_windows (step := 12) (j := 221) batch2923Part001_window13_piece442 batch2923Part001_window13_piece443)) (join_windows (step := 24) (j := 111) (join_windows (step := 12) (j := 222) batch2923Part001_window13_piece444 batch2923Part001_window13_piece445) (join_windows (step := 12) (j := 223) batch2923Part001_window13_piece446 batch2923Part001_window13_piece447)))
private theorem batch2923Part001_through13 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 14 = true := Projected.grow batch2923Part001_through12 batch2923Part001_window13
private theorem batch2923Part001_window14_piece448 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 448=true := by kernel_check_true
private theorem batch2923Part001_window14_piece449 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 449=true := by kernel_check_true
private theorem batch2923Part001_window14_piece450 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 450=true := by kernel_check_true
private theorem batch2923Part001_window14_piece451 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 451=true := by kernel_check_true
private theorem batch2923Part001_window14_piece452 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 452=true := by kernel_check_true
private theorem batch2923Part001_window14_piece453 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 453=true := by kernel_check_true
private theorem batch2923Part001_window14_piece454 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 454=true := by kernel_check_true
private theorem batch2923Part001_window14_piece455 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 455=true := by kernel_check_true
private theorem batch2923Part001_window14 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 56 = true :=
  (join_windows (step := 48) (j := 56) (join_windows (step := 24) (j := 112) (join_windows (step := 12) (j := 224) batch2923Part001_window14_piece448 batch2923Part001_window14_piece449) (join_windows (step := 12) (j := 225) batch2923Part001_window14_piece450 batch2923Part001_window14_piece451)) (join_windows (step := 24) (j := 113) (join_windows (step := 12) (j := 226) batch2923Part001_window14_piece452 batch2923Part001_window14_piece453) (join_windows (step := 12) (j := 227) batch2923Part001_window14_piece454 batch2923Part001_window14_piece455)))
private theorem batch2923Part001_through14 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 15 = true := Projected.grow batch2923Part001_through13 batch2923Part001_window14
private theorem batch2923Part001_window15_piece456 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 456=true := by kernel_check_true
private theorem batch2923Part001_window15_piece457 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 457=true := by kernel_check_true
private theorem batch2923Part001_window15_piece458 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 458=true := by kernel_check_true
private theorem batch2923Part001_window15_piece459 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 459=true := by kernel_check_true
private theorem batch2923Part001_window15_piece460 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 460=true := by kernel_check_true
private theorem batch2923Part001_window15_piece461 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 461=true := by kernel_check_true
private theorem batch2923Part001_window15_piece462 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 462=true := by kernel_check_true
private theorem batch2923Part001_window15_piece463 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 463=true := by kernel_check_true
private theorem batch2923Part001_window15 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 57 = true :=
  (join_windows (step := 48) (j := 57) (join_windows (step := 24) (j := 114) (join_windows (step := 12) (j := 228) batch2923Part001_window15_piece456 batch2923Part001_window15_piece457) (join_windows (step := 12) (j := 229) batch2923Part001_window15_piece458 batch2923Part001_window15_piece459)) (join_windows (step := 24) (j := 115) (join_windows (step := 12) (j := 230) batch2923Part001_window15_piece460 batch2923Part001_window15_piece461) (join_windows (step := 12) (j := 231) batch2923Part001_window15_piece462 batch2923Part001_window15_piece463)))
private theorem batch2923Part001_through15 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 16 = true := Projected.grow batch2923Part001_through14 batch2923Part001_window15
private theorem batch2923Part001_window16_piece464 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 464=true := by kernel_check_true
private theorem batch2923Part001_window16_piece465 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 465=true := by kernel_check_true
private theorem batch2923Part001_window16_piece466 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 466=true := by kernel_check_true
private theorem batch2923Part001_window16_piece467 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 467=true := by kernel_check_true
private theorem batch2923Part001_window16_piece468 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 468=true := by kernel_check_true
private theorem batch2923Part001_window16_piece469 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 469=true := by kernel_check_true
private theorem batch2923Part001_window16_piece470 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 470=true := by kernel_check_true
private theorem batch2923Part001_window16_piece471 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 471=true := by kernel_check_true
private theorem batch2923Part001_window16 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 58 = true :=
  (join_windows (step := 48) (j := 58) (join_windows (step := 24) (j := 116) (join_windows (step := 12) (j := 232) batch2923Part001_window16_piece464 batch2923Part001_window16_piece465) (join_windows (step := 12) (j := 233) batch2923Part001_window16_piece466 batch2923Part001_window16_piece467)) (join_windows (step := 24) (j := 117) (join_windows (step := 12) (j := 234) batch2923Part001_window16_piece468 batch2923Part001_window16_piece469) (join_windows (step := 12) (j := 235) batch2923Part001_window16_piece470 batch2923Part001_window16_piece471)))
private theorem batch2923Part001_through16 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 17 = true := Projected.grow batch2923Part001_through15 batch2923Part001_window16
private theorem batch2923Part001_window17_piece472 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 472=true := by kernel_check_true
private theorem batch2923Part001_window17_piece473 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 473=true := by kernel_check_true
private theorem batch2923Part001_window17_piece474 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 474=true := by kernel_check_true
private theorem batch2923Part001_window17_piece475 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 475=true := by kernel_check_true
private theorem batch2923Part001_window17_piece476 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 476=true := by kernel_check_true
private theorem batch2923Part001_window17_piece477 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 477=true := by kernel_check_true
private theorem batch2923Part001_window17_piece478 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 478=true := by kernel_check_true
private theorem batch2923Part001_window17_piece479 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 479=true := by kernel_check_true
private theorem batch2923Part001_window17 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 59 = true :=
  (join_windows (step := 48) (j := 59) (join_windows (step := 24) (j := 118) (join_windows (step := 12) (j := 236) batch2923Part001_window17_piece472 batch2923Part001_window17_piece473) (join_windows (step := 12) (j := 237) batch2923Part001_window17_piece474 batch2923Part001_window17_piece475)) (join_windows (step := 24) (j := 119) (join_windows (step := 12) (j := 238) batch2923Part001_window17_piece476 batch2923Part001_window17_piece477) (join_windows (step := 12) (j := 239) batch2923Part001_window17_piece478 batch2923Part001_window17_piece479)))
private theorem batch2923Part001_through17 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 18 = true := Projected.grow batch2923Part001_through16 batch2923Part001_window17
private theorem batch2923Part001_window18_piece480 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 480=true := by kernel_check_true
private theorem batch2923Part001_window18_piece481 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 481=true := by kernel_check_true
private theorem batch2923Part001_window18_piece482 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 482=true := by kernel_check_true
private theorem batch2923Part001_window18_piece483 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 483=true := by kernel_check_true
private theorem batch2923Part001_window18_piece484 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 484=true := by kernel_check_true
private theorem batch2923Part001_window18_piece485 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 485=true := by kernel_check_true
private theorem batch2923Part001_window18_piece486 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 486=true := by kernel_check_true
private theorem batch2923Part001_window18_piece487 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 487=true := by kernel_check_true
private theorem batch2923Part001_window18 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 60 = true :=
  (join_windows (step := 48) (j := 60) (join_windows (step := 24) (j := 120) (join_windows (step := 12) (j := 240) batch2923Part001_window18_piece480 batch2923Part001_window18_piece481) (join_windows (step := 12) (j := 241) batch2923Part001_window18_piece482 batch2923Part001_window18_piece483)) (join_windows (step := 24) (j := 121) (join_windows (step := 12) (j := 242) batch2923Part001_window18_piece484 batch2923Part001_window18_piece485) (join_windows (step := 12) (j := 243) batch2923Part001_window18_piece486 batch2923Part001_window18_piece487)))
private theorem batch2923Part001_through18 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 19 = true := Projected.grow batch2923Part001_through17 batch2923Part001_window18
private theorem batch2923Part001_window19_piece488 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 488=true := by kernel_check_true
private theorem batch2923Part001_window19_piece489 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 489=true := by kernel_check_true
private theorem batch2923Part001_window19_piece490 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 490=true := by kernel_check_true
private theorem batch2923Part001_window19_piece491 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 491=true := by kernel_check_true
private theorem batch2923Part001_window19_piece492 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 492=true := by kernel_check_true
private theorem batch2923Part001_window19_piece493 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 493=true := by kernel_check_true
private theorem batch2923Part001_window19_piece494 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 494=true := by kernel_check_true
private theorem batch2923Part001_window19_piece495 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 495=true := by kernel_check_true
private theorem batch2923Part001_window19 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 61 = true :=
  (join_windows (step := 48) (j := 61) (join_windows (step := 24) (j := 122) (join_windows (step := 12) (j := 244) batch2923Part001_window19_piece488 batch2923Part001_window19_piece489) (join_windows (step := 12) (j := 245) batch2923Part001_window19_piece490 batch2923Part001_window19_piece491)) (join_windows (step := 24) (j := 123) (join_windows (step := 12) (j := 246) batch2923Part001_window19_piece492 batch2923Part001_window19_piece493) (join_windows (step := 12) (j := 247) batch2923Part001_window19_piece494 batch2923Part001_window19_piece495)))
private theorem batch2923Part001_through19 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 20 = true := Projected.grow batch2923Part001_through18 batch2923Part001_window19
private theorem batch2923Part001_window20_piece496 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 496=true := by kernel_check_true
private theorem batch2923Part001_window20_piece497 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 497=true := by kernel_check_true
private theorem batch2923Part001_window20_piece498 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 498=true := by kernel_check_true
private theorem batch2923Part001_window20_piece499 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 499=true := by kernel_check_true
private theorem batch2923Part001_window20_piece500 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 500=true := by kernel_check_true
private theorem batch2923Part001_window20_piece501 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 501=true := by kernel_check_true
private theorem batch2923Part001_window20_piece502 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 502=true := by kernel_check_true
private theorem batch2923Part001_window20_piece503 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 503=true := by kernel_check_true
private theorem batch2923Part001_window20 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 62 = true :=
  (join_windows (step := 48) (j := 62) (join_windows (step := 24) (j := 124) (join_windows (step := 12) (j := 248) batch2923Part001_window20_piece496 batch2923Part001_window20_piece497) (join_windows (step := 12) (j := 249) batch2923Part001_window20_piece498 batch2923Part001_window20_piece499)) (join_windows (step := 24) (j := 125) (join_windows (step := 12) (j := 250) batch2923Part001_window20_piece500 batch2923Part001_window20_piece501) (join_windows (step := 12) (j := 251) batch2923Part001_window20_piece502 batch2923Part001_window20_piece503)))
private theorem batch2923Part001_through20 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 21 = true := Projected.grow batch2923Part001_through19 batch2923Part001_window20
private theorem batch2923Part001_window21_piece504 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 504=true := by kernel_check_true
private theorem batch2923Part001_window21_piece505 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 505=true := by kernel_check_true
private theorem batch2923Part001_window21_piece506 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 506=true := by kernel_check_true
private theorem batch2923Part001_window21_piece507 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 507=true := by kernel_check_true
private theorem batch2923Part001_window21_piece508 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 508=true := by kernel_check_true
private theorem batch2923Part001_window21_piece509 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 509=true := by kernel_check_true
private theorem batch2923Part001_window21_piece510 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 510=true := by kernel_check_true
private theorem batch2923Part001_window21_piece511 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 511=true := by kernel_check_true
private theorem batch2923Part001_window21 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 63 = true :=
  (join_windows (step := 48) (j := 63) (join_windows (step := 24) (j := 126) (join_windows (step := 12) (j := 252) batch2923Part001_window21_piece504 batch2923Part001_window21_piece505) (join_windows (step := 12) (j := 253) batch2923Part001_window21_piece506 batch2923Part001_window21_piece507)) (join_windows (step := 24) (j := 127) (join_windows (step := 12) (j := 254) batch2923Part001_window21_piece508 batch2923Part001_window21_piece509) (join_windows (step := 12) (j := 255) batch2923Part001_window21_piece510 batch2923Part001_window21_piece511)))
private theorem batch2923Part001_through21 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 22 = true := Projected.grow batch2923Part001_through20 batch2923Part001_window21
private theorem batch2923Part001_window22_piece512 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 512=true := by kernel_check_true
private theorem batch2923Part001_window22_piece513 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 513=true := by kernel_check_true
private theorem batch2923Part001_window22_piece514 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 514=true := by kernel_check_true
private theorem batch2923Part001_window22_piece515 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 515=true := by kernel_check_true
private theorem batch2923Part001_window22_piece516 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 516=true := by kernel_check_true
private theorem batch2923Part001_window22_piece517 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 517=true := by kernel_check_true
private theorem batch2923Part001_window22_piece518 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 518=true := by kernel_check_true
private theorem batch2923Part001_window22_piece519 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 519=true := by kernel_check_true
private theorem batch2923Part001_window22 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 64 = true :=
  (join_windows (step := 48) (j := 64) (join_windows (step := 24) (j := 128) (join_windows (step := 12) (j := 256) batch2923Part001_window22_piece512 batch2923Part001_window22_piece513) (join_windows (step := 12) (j := 257) batch2923Part001_window22_piece514 batch2923Part001_window22_piece515)) (join_windows (step := 24) (j := 129) (join_windows (step := 12) (j := 258) batch2923Part001_window22_piece516 batch2923Part001_window22_piece517) (join_windows (step := 12) (j := 259) batch2923Part001_window22_piece518 batch2923Part001_window22_piece519)))
private theorem batch2923Part001_through22 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 23 = true := Projected.grow batch2923Part001_through21 batch2923Part001_window22
private theorem batch2923Part001_window23_piece520 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 520=true := by kernel_check_true
private theorem batch2923Part001_window23_piece521 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 521=true := by kernel_check_true
private theorem batch2923Part001_window23_piece522 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 522=true := by kernel_check_true
private theorem batch2923Part001_window23_piece523 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 523=true := by kernel_check_true
private theorem batch2923Part001_window23_piece524 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 524=true := by kernel_check_true
private theorem batch2923Part001_window23_piece525 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 525=true := by kernel_check_true
private theorem batch2923Part001_window23_piece526 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 526=true := by kernel_check_true
private theorem batch2923Part001_window23_piece527 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 527=true := by kernel_check_true
private theorem batch2923Part001_window23 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 65 = true :=
  (join_windows (step := 48) (j := 65) (join_windows (step := 24) (j := 130) (join_windows (step := 12) (j := 260) batch2923Part001_window23_piece520 batch2923Part001_window23_piece521) (join_windows (step := 12) (j := 261) batch2923Part001_window23_piece522 batch2923Part001_window23_piece523)) (join_windows (step := 24) (j := 131) (join_windows (step := 12) (j := 262) batch2923Part001_window23_piece524 batch2923Part001_window23_piece525) (join_windows (step := 12) (j := 263) batch2923Part001_window23_piece526 batch2923Part001_window23_piece527)))
private theorem batch2923Part001_through23 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 24 = true := Projected.grow batch2923Part001_through22 batch2923Part001_window23
private theorem batch2923Part001_window24_piece528 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 528=true := by kernel_check_true
private theorem batch2923Part001_window24_piece529 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 529=true := by kernel_check_true
private theorem batch2923Part001_window24_piece530 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 530=true := by kernel_check_true
private theorem batch2923Part001_window24_piece531 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 531=true := by kernel_check_true
private theorem batch2923Part001_window24_piece532 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 532=true := by kernel_check_true
private theorem batch2923Part001_window24_piece533 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 533=true := by kernel_check_true
private theorem batch2923Part001_window24_piece534 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 534=true := by kernel_check_true
private theorem batch2923Part001_window24_piece535 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 535=true := by kernel_check_true
private theorem batch2923Part001_window24 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 66 = true :=
  (join_windows (step := 48) (j := 66) (join_windows (step := 24) (j := 132) (join_windows (step := 12) (j := 264) batch2923Part001_window24_piece528 batch2923Part001_window24_piece529) (join_windows (step := 12) (j := 265) batch2923Part001_window24_piece530 batch2923Part001_window24_piece531)) (join_windows (step := 24) (j := 133) (join_windows (step := 12) (j := 266) batch2923Part001_window24_piece532 batch2923Part001_window24_piece533) (join_windows (step := 12) (j := 267) batch2923Part001_window24_piece534 batch2923Part001_window24_piece535)))
private theorem batch2923Part001_through24 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 25 = true := Projected.grow batch2923Part001_through23 batch2923Part001_window24
private theorem batch2923Part001_window25_piece536 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 536=true := by kernel_check_true
private theorem batch2923Part001_window25_piece537 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 537=true := by kernel_check_true
private theorem batch2923Part001_window25_piece538 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 538=true := by kernel_check_true
private theorem batch2923Part001_window25_piece539 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 539=true := by kernel_check_true
private theorem batch2923Part001_window25_piece540 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 540=true := by kernel_check_true
private theorem batch2923Part001_window25_piece541 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 541=true := by kernel_check_true
private theorem batch2923Part001_window25_piece542 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 542=true := by kernel_check_true
private theorem batch2923Part001_window25_piece543 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 543=true := by kernel_check_true
private theorem batch2923Part001_window25 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 67 = true :=
  (join_windows (step := 48) (j := 67) (join_windows (step := 24) (j := 134) (join_windows (step := 12) (j := 268) batch2923Part001_window25_piece536 batch2923Part001_window25_piece537) (join_windows (step := 12) (j := 269) batch2923Part001_window25_piece538 batch2923Part001_window25_piece539)) (join_windows (step := 24) (j := 135) (join_windows (step := 12) (j := 270) batch2923Part001_window25_piece540 batch2923Part001_window25_piece541) (join_windows (step := 12) (j := 271) batch2923Part001_window25_piece542 batch2923Part001_window25_piece543)))
private theorem batch2923Part001_through25 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 26 = true := Projected.grow batch2923Part001_through24 batch2923Part001_window25
private theorem batch2923Part001_window26_piece544 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 544=true := by kernel_check_true
private theorem batch2923Part001_window26_piece545 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 545=true := by kernel_check_true
private theorem batch2923Part001_window26_piece546 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 546=true := by kernel_check_true
private theorem batch2923Part001_window26_piece547 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 547=true := by kernel_check_true
private theorem batch2923Part001_window26_piece548 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 548=true := by kernel_check_true
private theorem batch2923Part001_window26_piece549 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 549=true := by kernel_check_true
private theorem batch2923Part001_window26_piece550 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 550=true := by kernel_check_true
private theorem batch2923Part001_window26_piece551 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 551=true := by kernel_check_true
private theorem batch2923Part001_window26 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 68 = true :=
  (join_windows (step := 48) (j := 68) (join_windows (step := 24) (j := 136) (join_windows (step := 12) (j := 272) batch2923Part001_window26_piece544 batch2923Part001_window26_piece545) (join_windows (step := 12) (j := 273) batch2923Part001_window26_piece546 batch2923Part001_window26_piece547)) (join_windows (step := 24) (j := 137) (join_windows (step := 12) (j := 274) batch2923Part001_window26_piece548 batch2923Part001_window26_piece549) (join_windows (step := 12) (j := 275) batch2923Part001_window26_piece550 batch2923Part001_window26_piece551)))
private theorem batch2923Part001_through26 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 27 = true := Projected.grow batch2923Part001_through25 batch2923Part001_window26
private theorem batch2923Part001_window27_piece552 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 552=true := by kernel_check_true
private theorem batch2923Part001_window27_piece553 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 553=true := by kernel_check_true
private theorem batch2923Part001_window27_piece554 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 554=true := by kernel_check_true
private theorem batch2923Part001_window27_piece555 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 555=true := by kernel_check_true
private theorem batch2923Part001_window27_piece556 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 556=true := by kernel_check_true
private theorem batch2923Part001_window27_piece557 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 557=true := by kernel_check_true
private theorem batch2923Part001_window27_piece558 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 558=true := by kernel_check_true
private theorem batch2923Part001_window27_piece559 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 559=true := by kernel_check_true
private theorem batch2923Part001_window27 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 69 = true :=
  (join_windows (step := 48) (j := 69) (join_windows (step := 24) (j := 138) (join_windows (step := 12) (j := 276) batch2923Part001_window27_piece552 batch2923Part001_window27_piece553) (join_windows (step := 12) (j := 277) batch2923Part001_window27_piece554 batch2923Part001_window27_piece555)) (join_windows (step := 24) (j := 139) (join_windows (step := 12) (j := 278) batch2923Part001_window27_piece556 batch2923Part001_window27_piece557) (join_windows (step := 12) (j := 279) batch2923Part001_window27_piece558 batch2923Part001_window27_piece559)))
private theorem batch2923Part001_through27 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 28 = true := Projected.grow batch2923Part001_through26 batch2923Part001_window27
private theorem batch2923Part001_window28_piece560 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 560=true := by kernel_check_true
private theorem batch2923Part001_window28_piece561 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 561=true := by kernel_check_true
private theorem batch2923Part001_window28_piece562 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 562=true := by kernel_check_true
private theorem batch2923Part001_window28_piece563 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 563=true := by kernel_check_true
private theorem batch2923Part001_window28_piece564 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 564=true := by kernel_check_true
private theorem batch2923Part001_window28_piece565 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 565=true := by kernel_check_true
private theorem batch2923Part001_window28_piece566 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 566=true := by kernel_check_true
private theorem batch2923Part001_window28_piece567 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 567=true := by kernel_check_true
private theorem batch2923Part001_window28 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 70 = true :=
  (join_windows (step := 48) (j := 70) (join_windows (step := 24) (j := 140) (join_windows (step := 12) (j := 280) batch2923Part001_window28_piece560 batch2923Part001_window28_piece561) (join_windows (step := 12) (j := 281) batch2923Part001_window28_piece562 batch2923Part001_window28_piece563)) (join_windows (step := 24) (j := 141) (join_windows (step := 12) (j := 282) batch2923Part001_window28_piece564 batch2923Part001_window28_piece565) (join_windows (step := 12) (j := 283) batch2923Part001_window28_piece566 batch2923Part001_window28_piece567)))
private theorem batch2923Part001_through28 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 29 = true := Projected.grow batch2923Part001_through27 batch2923Part001_window28
private theorem batch2923Part001_window29_piece568 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 568=true := by kernel_check_true
private theorem batch2923Part001_window29_piece569 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 569=true := by kernel_check_true
private theorem batch2923Part001_window29_piece570 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 570=true := by kernel_check_true
private theorem batch2923Part001_window29_piece571 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 571=true := by kernel_check_true
private theorem batch2923Part001_window29_piece572 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 572=true := by kernel_check_true
private theorem batch2923Part001_window29_piece573 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 573=true := by kernel_check_true
private theorem batch2923Part001_window29_piece574 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 574=true := by kernel_check_true
private theorem batch2923Part001_window29_piece575 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 575=true := by kernel_check_true
private theorem batch2923Part001_window29 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 71 = true :=
  (join_windows (step := 48) (j := 71) (join_windows (step := 24) (j := 142) (join_windows (step := 12) (j := 284) batch2923Part001_window29_piece568 batch2923Part001_window29_piece569) (join_windows (step := 12) (j := 285) batch2923Part001_window29_piece570 batch2923Part001_window29_piece571)) (join_windows (step := 24) (j := 143) (join_windows (step := 12) (j := 286) batch2923Part001_window29_piece572 batch2923Part001_window29_piece573) (join_windows (step := 12) (j := 287) batch2923Part001_window29_piece574 batch2923Part001_window29_piece575)))
private theorem batch2923Part001_through29 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 30 = true := Projected.grow batch2923Part001_through28 batch2923Part001_window29
private theorem batch2923Part001_window30_piece576 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 576=true := by kernel_check_true
private theorem batch2923Part001_window30_piece577 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 577=true := by kernel_check_true
private theorem batch2923Part001_window30_piece578 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 578=true := by kernel_check_true
private theorem batch2923Part001_window30_piece579 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 579=true := by kernel_check_true
private theorem batch2923Part001_window30_piece580 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 580=true := by kernel_check_true
private theorem batch2923Part001_window30_piece581 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 581=true := by kernel_check_true
private theorem batch2923Part001_window30_piece582 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 582=true := by kernel_check_true
private theorem batch2923Part001_window30_piece583 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 583=true := by kernel_check_true
private theorem batch2923Part001_window30 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 72 = true :=
  (join_windows (step := 48) (j := 72) (join_windows (step := 24) (j := 144) (join_windows (step := 12) (j := 288) batch2923Part001_window30_piece576 batch2923Part001_window30_piece577) (join_windows (step := 12) (j := 289) batch2923Part001_window30_piece578 batch2923Part001_window30_piece579)) (join_windows (step := 24) (j := 145) (join_windows (step := 12) (j := 290) batch2923Part001_window30_piece580 batch2923Part001_window30_piece581) (join_windows (step := 12) (j := 291) batch2923Part001_window30_piece582 batch2923Part001_window30_piece583)))
private theorem batch2923Part001_through30 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 31 = true := Projected.grow batch2923Part001_through29 batch2923Part001_window30
private theorem batch2923Part001_window31_piece584 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 584=true := by kernel_check_true
private theorem batch2923Part001_window31_piece585 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 585=true := by kernel_check_true
private theorem batch2923Part001_window31_piece586 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 586=true := by kernel_check_true
private theorem batch2923Part001_window31_piece587 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 587=true := by kernel_check_true
private theorem batch2923Part001_window31_piece588 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 588=true := by kernel_check_true
private theorem batch2923Part001_window31_piece589 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 589=true := by kernel_check_true
private theorem batch2923Part001_window31_piece590 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 590=true := by kernel_check_true
private theorem batch2923Part001_window31_piece591 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 591=true := by kernel_check_true
private theorem batch2923Part001_window31 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 73 = true :=
  (join_windows (step := 48) (j := 73) (join_windows (step := 24) (j := 146) (join_windows (step := 12) (j := 292) batch2923Part001_window31_piece584 batch2923Part001_window31_piece585) (join_windows (step := 12) (j := 293) batch2923Part001_window31_piece586 batch2923Part001_window31_piece587)) (join_windows (step := 24) (j := 147) (join_windows (step := 12) (j := 294) batch2923Part001_window31_piece588 batch2923Part001_window31_piece589) (join_windows (step := 12) (j := 295) batch2923Part001_window31_piece590 batch2923Part001_window31_piece591)))
private theorem batch2923Part001_through31 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 32 = true := Projected.grow batch2923Part001_through30 batch2923Part001_window31
private theorem batch2923Part001_window32_piece592 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 592=true := by kernel_check_true
private theorem batch2923Part001_window32_piece593 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 593=true := by kernel_check_true
private theorem batch2923Part001_window32_piece594 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 594=true := by kernel_check_true
private theorem batch2923Part001_window32_piece595 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 595=true := by kernel_check_true
private theorem batch2923Part001_window32_piece596 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 596=true := by kernel_check_true
private theorem batch2923Part001_window32_piece597 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 597=true := by kernel_check_true
private theorem batch2923Part001_window32_piece598 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 598=true := by kernel_check_true
private theorem batch2923Part001_window32_piece599 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 599=true := by kernel_check_true
private theorem batch2923Part001_window32 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 74 = true :=
  (join_windows (step := 48) (j := 74) (join_windows (step := 24) (j := 148) (join_windows (step := 12) (j := 296) batch2923Part001_window32_piece592 batch2923Part001_window32_piece593) (join_windows (step := 12) (j := 297) batch2923Part001_window32_piece594 batch2923Part001_window32_piece595)) (join_windows (step := 24) (j := 149) (join_windows (step := 12) (j := 298) batch2923Part001_window32_piece596 batch2923Part001_window32_piece597) (join_windows (step := 12) (j := 299) batch2923Part001_window32_piece598 batch2923Part001_window32_piece599)))
private theorem batch2923Part001_through32 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 33 = true := Projected.grow batch2923Part001_through31 batch2923Part001_window32
private theorem batch2923Part001_window33_piece600 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 600=true := by kernel_check_true
private theorem batch2923Part001_window33_piece601 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 601=true := by kernel_check_true
private theorem batch2923Part001_window33_piece602 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 602=true := by kernel_check_true
private theorem batch2923Part001_window33_piece603 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 603=true := by kernel_check_true
private theorem batch2923Part001_window33_piece604 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 604=true := by kernel_check_true
private theorem batch2923Part001_window33_piece605 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 605=true := by kernel_check_true
private theorem batch2923Part001_window33_piece606 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 606=true := by kernel_check_true
private theorem batch2923Part001_window33_piece607 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 607=true := by kernel_check_true
private theorem batch2923Part001_window33 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 75 = true :=
  (join_windows (step := 48) (j := 75) (join_windows (step := 24) (j := 150) (join_windows (step := 12) (j := 300) batch2923Part001_window33_piece600 batch2923Part001_window33_piece601) (join_windows (step := 12) (j := 301) batch2923Part001_window33_piece602 batch2923Part001_window33_piece603)) (join_windows (step := 24) (j := 151) (join_windows (step := 12) (j := 302) batch2923Part001_window33_piece604 batch2923Part001_window33_piece605) (join_windows (step := 12) (j := 303) batch2923Part001_window33_piece606 batch2923Part001_window33_piece607)))
private theorem batch2923Part001_through33 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 34 = true := Projected.grow batch2923Part001_through32 batch2923Part001_window33
private theorem batch2923Part001_window34_piece608 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 608=true := by kernel_check_true
private theorem batch2923Part001_window34_piece609 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 609=true := by kernel_check_true
private theorem batch2923Part001_window34_piece610 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 610=true := by kernel_check_true
private theorem batch2923Part001_window34_piece611 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 611=true := by kernel_check_true
private theorem batch2923Part001_window34_piece612 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 612=true := by kernel_check_true
private theorem batch2923Part001_window34_piece613 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 613=true := by kernel_check_true
private theorem batch2923Part001_window34_piece614 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 614=true := by kernel_check_true
private theorem batch2923Part001_window34_piece615 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 615=true := by kernel_check_true
private theorem batch2923Part001_window34 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 76 = true :=
  (join_windows (step := 48) (j := 76) (join_windows (step := 24) (j := 152) (join_windows (step := 12) (j := 304) batch2923Part001_window34_piece608 batch2923Part001_window34_piece609) (join_windows (step := 12) (j := 305) batch2923Part001_window34_piece610 batch2923Part001_window34_piece611)) (join_windows (step := 24) (j := 153) (join_windows (step := 12) (j := 306) batch2923Part001_window34_piece612 batch2923Part001_window34_piece613) (join_windows (step := 12) (j := 307) batch2923Part001_window34_piece614 batch2923Part001_window34_piece615)))
private theorem batch2923Part001_through34 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 35 = true := Projected.grow batch2923Part001_through33 batch2923Part001_window34
private theorem batch2923Part001_window35_piece616 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 616=true := by kernel_check_true
private theorem batch2923Part001_window35_piece617 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 617=true := by kernel_check_true
private theorem batch2923Part001_window35_piece618 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 618=true := by kernel_check_true
private theorem batch2923Part001_window35_piece619 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 619=true := by kernel_check_true
private theorem batch2923Part001_window35_piece620 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 620=true := by kernel_check_true
private theorem batch2923Part001_window35_piece621 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 621=true := by kernel_check_true
private theorem batch2923Part001_window35_piece622 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 622=true := by kernel_check_true
private theorem batch2923Part001_window35_piece623 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 623=true := by kernel_check_true
private theorem batch2923Part001_window35 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 77 = true :=
  (join_windows (step := 48) (j := 77) (join_windows (step := 24) (j := 154) (join_windows (step := 12) (j := 308) batch2923Part001_window35_piece616 batch2923Part001_window35_piece617) (join_windows (step := 12) (j := 309) batch2923Part001_window35_piece618 batch2923Part001_window35_piece619)) (join_windows (step := 24) (j := 155) (join_windows (step := 12) (j := 310) batch2923Part001_window35_piece620 batch2923Part001_window35_piece621) (join_windows (step := 12) (j := 311) batch2923Part001_window35_piece622 batch2923Part001_window35_piece623)))
private theorem batch2923Part001_through35 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 36 = true := Projected.grow batch2923Part001_through34 batch2923Part001_window35
private theorem batch2923Part001_window36_piece624 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 624=true := by kernel_check_true
private theorem batch2923Part001_window36_piece625 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 625=true := by kernel_check_true
private theorem batch2923Part001_window36_piece626 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 626=true := by kernel_check_true
private theorem batch2923Part001_window36_piece627 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 627=true := by kernel_check_true
private theorem batch2923Part001_window36_piece628 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 628=true := by kernel_check_true
private theorem batch2923Part001_window36_piece629 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 629=true := by kernel_check_true
private theorem batch2923Part001_window36_piece630 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 630=true := by kernel_check_true
private theorem batch2923Part001_window36_piece631 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 631=true := by kernel_check_true
private theorem batch2923Part001_window36 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 78 = true :=
  (join_windows (step := 48) (j := 78) (join_windows (step := 24) (j := 156) (join_windows (step := 12) (j := 312) batch2923Part001_window36_piece624 batch2923Part001_window36_piece625) (join_windows (step := 12) (j := 313) batch2923Part001_window36_piece626 batch2923Part001_window36_piece627)) (join_windows (step := 24) (j := 157) (join_windows (step := 12) (j := 314) batch2923Part001_window36_piece628 batch2923Part001_window36_piece629) (join_windows (step := 12) (j := 315) batch2923Part001_window36_piece630 batch2923Part001_window36_piece631)))
private theorem batch2923Part001_through36 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 37 = true := Projected.grow batch2923Part001_through35 batch2923Part001_window36
private theorem batch2923Part001_window37_piece632 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 632=true := by kernel_check_true
private theorem batch2923Part001_window37_piece633 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 633=true := by kernel_check_true
private theorem batch2923Part001_window37_piece634 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 634=true := by kernel_check_true
private theorem batch2923Part001_window37_piece635 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 635=true := by kernel_check_true
private theorem batch2923Part001_window37_piece636 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 636=true := by kernel_check_true
private theorem batch2923Part001_window37_piece637 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 637=true := by kernel_check_true
private theorem batch2923Part001_window37_piece638 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 638=true := by kernel_check_true
private theorem batch2923Part001_window37_piece639 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 639=true := by kernel_check_true
private theorem batch2923Part001_window37 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 79 = true :=
  (join_windows (step := 48) (j := 79) (join_windows (step := 24) (j := 158) (join_windows (step := 12) (j := 316) batch2923Part001_window37_piece632 batch2923Part001_window37_piece633) (join_windows (step := 12) (j := 317) batch2923Part001_window37_piece634 batch2923Part001_window37_piece635)) (join_windows (step := 24) (j := 159) (join_windows (step := 12) (j := 318) batch2923Part001_window37_piece636 batch2923Part001_window37_piece637) (join_windows (step := 12) (j := 319) batch2923Part001_window37_piece638 batch2923Part001_window37_piece639)))
private theorem batch2923Part001_through37 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 38 = true := Projected.grow batch2923Part001_through36 batch2923Part001_window37
private theorem batch2923Part001_window38_piece640 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 640=true := by kernel_check_true
private theorem batch2923Part001_window38_piece641 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 641=true := by kernel_check_true
private theorem batch2923Part001_window38_piece642 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 642=true := by kernel_check_true
private theorem batch2923Part001_window38_piece643 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 643=true := by kernel_check_true
private theorem batch2923Part001_window38_piece644 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 644=true := by kernel_check_true
private theorem batch2923Part001_window38_piece645 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 645=true := by kernel_check_true
private theorem batch2923Part001_window38_piece646 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 646=true := by kernel_check_true
private theorem batch2923Part001_window38_piece647 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 647=true := by kernel_check_true
private theorem batch2923Part001_window38 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 80 = true :=
  (join_windows (step := 48) (j := 80) (join_windows (step := 24) (j := 160) (join_windows (step := 12) (j := 320) batch2923Part001_window38_piece640 batch2923Part001_window38_piece641) (join_windows (step := 12) (j := 321) batch2923Part001_window38_piece642 batch2923Part001_window38_piece643)) (join_windows (step := 24) (j := 161) (join_windows (step := 12) (j := 322) batch2923Part001_window38_piece644 batch2923Part001_window38_piece645) (join_windows (step := 12) (j := 323) batch2923Part001_window38_piece646 batch2923Part001_window38_piece647)))
private theorem batch2923Part001_through38 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 39 = true := Projected.grow batch2923Part001_through37 batch2923Part001_window38
private theorem batch2923Part001_window39_piece648 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 648=true := by kernel_check_true
private theorem batch2923Part001_window39_piece649 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 649=true := by kernel_check_true
private theorem batch2923Part001_window39_piece650 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 650=true := by kernel_check_true
private theorem batch2923Part001_window39_piece651 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 651=true := by kernel_check_true
private theorem batch2923Part001_window39_piece652 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 652=true := by kernel_check_true
private theorem batch2923Part001_window39_piece653 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 653=true := by kernel_check_true
private theorem batch2923Part001_window39_piece654 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 654=true := by kernel_check_true
private theorem batch2923Part001_window39_piece655 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 655=true := by kernel_check_true
private theorem batch2923Part001_window39 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 81 = true :=
  (join_windows (step := 48) (j := 81) (join_windows (step := 24) (j := 162) (join_windows (step := 12) (j := 324) batch2923Part001_window39_piece648 batch2923Part001_window39_piece649) (join_windows (step := 12) (j := 325) batch2923Part001_window39_piece650 batch2923Part001_window39_piece651)) (join_windows (step := 24) (j := 163) (join_windows (step := 12) (j := 326) batch2923Part001_window39_piece652 batch2923Part001_window39_piece653) (join_windows (step := 12) (j := 327) batch2923Part001_window39_piece654 batch2923Part001_window39_piece655)))
private theorem batch2923Part001_through39 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 40 = true := Projected.grow batch2923Part001_through38 batch2923Part001_window39
private theorem batch2923Part001_window40_piece656 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 656=true := by kernel_check_true
private theorem batch2923Part001_window40_piece657 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 657=true := by kernel_check_true
private theorem batch2923Part001_window40_piece658 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 658=true := by kernel_check_true
private theorem batch2923Part001_window40_piece659 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 659=true := by kernel_check_true
private theorem batch2923Part001_window40_piece660 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 660=true := by kernel_check_true
private theorem batch2923Part001_window40_piece661 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 661=true := by kernel_check_true
private theorem batch2923Part001_window40_piece662 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 662=true := by kernel_check_true
private theorem batch2923Part001_window40_piece663 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 663=true := by kernel_check_true
private theorem batch2923Part001_window40 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 82 = true :=
  (join_windows (step := 48) (j := 82) (join_windows (step := 24) (j := 164) (join_windows (step := 12) (j := 328) batch2923Part001_window40_piece656 batch2923Part001_window40_piece657) (join_windows (step := 12) (j := 329) batch2923Part001_window40_piece658 batch2923Part001_window40_piece659)) (join_windows (step := 24) (j := 165) (join_windows (step := 12) (j := 330) batch2923Part001_window40_piece660 batch2923Part001_window40_piece661) (join_windows (step := 12) (j := 331) batch2923Part001_window40_piece662 batch2923Part001_window40_piece663)))
private theorem batch2923Part001_through40 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 41 = true := Projected.grow batch2923Part001_through39 batch2923Part001_window40
private theorem batch2923Part001_window41_piece664 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 664=true := by kernel_check_true
private theorem batch2923Part001_window41_piece665 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 665=true := by kernel_check_true
private theorem batch2923Part001_window41_piece666 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 666=true := by kernel_check_true
private theorem batch2923Part001_window41_piece667 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 667=true := by kernel_check_true
private theorem batch2923Part001_window41_piece668 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 668=true := by kernel_check_true
private theorem batch2923Part001_window41_piece669 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 669=true := by kernel_check_true
private theorem batch2923Part001_window41_piece670 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 670=true := by kernel_check_true
private theorem batch2923Part001_window41_piece671 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 671=true := by kernel_check_true
private theorem batch2923Part001_window41 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 83 = true :=
  (join_windows (step := 48) (j := 83) (join_windows (step := 24) (j := 166) (join_windows (step := 12) (j := 332) batch2923Part001_window41_piece664 batch2923Part001_window41_piece665) (join_windows (step := 12) (j := 333) batch2923Part001_window41_piece666 batch2923Part001_window41_piece667)) (join_windows (step := 24) (j := 167) (join_windows (step := 12) (j := 334) batch2923Part001_window41_piece668 batch2923Part001_window41_piece669) (join_windows (step := 12) (j := 335) batch2923Part001_window41_piece670 batch2923Part001_window41_piece671)))
private theorem batch2923Part001_through41 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 42 = true := Projected.grow batch2923Part001_through40 batch2923Part001_window41
theorem batch2923Part001 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 42 42 = true := batch2923Part001_through41

end Levine.BookPair.IntegerChecks
