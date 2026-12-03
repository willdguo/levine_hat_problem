import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0032_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0032_0448 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,9)],[0,2,4,5,6,7],374157312⟩

theorem verified0032_0448 : state0032_0448.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0448 (by kernel_check_true)

def state0032_0449 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,8)],[0,2,4,5,6,7],374894592⟩

theorem verified0032_0449 : state0032_0449.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0449 (by kernel_check_true)

def state0032_0450 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,5)],[0,2,4,5,6,7],374341632⟩

theorem verified0032_0450 : state0032_0450.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0450 (by kernel_check_true)

def state0032_0451 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,6)],[0,2,4,5,6,7],374341632⟩

theorem verified0032_0451 : state0032_0451.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0451 (by kernel_check_true)

def state0032_0452 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,2)],[0,2,4,5,6,7],405307392⟩

theorem verified0032_0452 : state0032_0452.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0452 (by kernel_check_true)

def state0032_0453 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(1,0,10)],[0,2,4,5,6,7],373143552⟩

theorem verified0032_0453 : state0032_0453.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0453 (by kernel_check_true)

def state0032_0454 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,3)],[0,2,4,5,6,7],377229312⟩

theorem verified0032_0454 : state0032_0454.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0454 (by kernel_check_true)

def state0032_0455 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,4)],[0,2,4,5,6,7],377229312⟩

theorem verified0032_0455 : state0032_0455.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0455 (by kernel_check_true)

def state0032_0456 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,9)],[0,2,4,5,6,7],370655232⟩

theorem verified0032_0456 : state0032_0456.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0456 (by kernel_check_true)

def state0032_0457 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,5)],[0,2,4,5,6,7],368627712⟩

theorem verified0032_0457 : state0032_0457.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0457 (by kernel_check_true)

def state0032_0458 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,2)],[0,2,4,5,6,7],394248192⟩

theorem verified0032_0458 : state0032_0458.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0458 (by kernel_check_true)

def state0032_0459 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,2)],[0,2,4,5,6,7],388718592⟩

theorem verified0032_0459 : state0032_0459.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0459 (by kernel_check_true)

def state0032_0460 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,2)],[0,2,4,5,6,7],393756672⟩

theorem verified0032_0460 : state0032_0460.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0460 (by kernel_check_true)

def state0032_0461 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,2)],[0,2,4,5,6,7],393756672⟩

theorem verified0032_0461 : state0032_0461.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0461 (by kernel_check_true)

def state0032_0462 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,2)],[0,2,4,5,6,7],393449472⟩

theorem verified0032_0462 : state0032_0462.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0462 (by kernel_check_true)

def state0032_0463 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,2)],[0,2,4,5,6,7],389332992⟩

theorem verified0032_0463 : state0032_0463.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0463 (by kernel_check_true)

def state0032_0464 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,2)],[0,2,4,5,6,7],389332992⟩

theorem verified0032_0464 : state0032_0464.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0464 (by kernel_check_true)

def state0032_0465 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,2)],[0,2,4,5,6,7],389578752⟩

theorem verified0032_0465 : state0032_0465.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0465 (by kernel_check_true)

def state0032_0466 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,2)],[0,2,4,5,6,7],389578752⟩

theorem verified0032_0466 : state0032_0466.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0466 (by kernel_check_true)

def state0032_0467 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],203784192⟩

private def saved0032_0467 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0376 verified0032_0376 (
    PriceSearch.Saved.insert state0032_0377 verified0032_0377 (
    PriceSearch.Saved.insert state0032_0378 verified0032_0378 (
    PriceSearch.Saved.insert state0032_0379 verified0032_0379 (
    PriceSearch.Saved.insert state0032_0380 verified0032_0380 (
    PriceSearch.Saved.insert state0032_0381 verified0032_0381 (
    PriceSearch.Saved.insert state0032_0382 verified0032_0382 (
    PriceSearch.Saved.insert state0032_0383 verified0032_0383 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0467 : state0032_0467.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0467 state0032_0467 (by kernel_check_true)

def state0032_0468 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],187686912⟩

private def saved0032_0468 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0452 verified0032_0452 (
    PriceSearch.Saved.insert state0032_0453 verified0032_0453 (
    PriceSearch.Saved.insert state0032_0454 verified0032_0454 (
    PriceSearch.Saved.insert state0032_0455 verified0032_0455 (
    PriceSearch.Saved.insert state0032_0456 verified0032_0456 (
    PriceSearch.Saved.insert state0032_0457 verified0032_0457 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))

theorem verified0032_0468 : state0032_0468.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0468 state0032_0468 (by kernel_check_true)

def state0032_0469 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],279969792⟩

private def saved0032_0469 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0294 verified0032_0294 (
    PriceSearch.Saved.insert state0032_0295 verified0032_0295 (
    PriceSearch.Saved.insert state0032_0296 verified0032_0296 (
    PriceSearch.Saved.insert state0032_0297 verified0032_0297 (
    PriceSearch.Saved.insert state0032_0298 verified0032_0298 (
    PriceSearch.Saved.insert state0032_0299 verified0032_0299 (
    PriceSearch.Saved.insert state0032_0300 verified0032_0300 (
    PriceSearch.Saved.insert state0032_0301 verified0032_0301 (
    PriceSearch.Saved.insert state0032_0302 verified0032_0302 (
    PriceSearch.Saved.insert state0032_0303 verified0032_0303 (
    PriceSearch.Saved.insert state0032_0304 verified0032_0304 (
    PriceSearch.Saved.insert state0032_0305 verified0032_0305 (
    PriceSearch.Saved.insert state0032_0306 verified0032_0306 (
    PriceSearch.Saved.insert state0032_0307 verified0032_0307 (
    PriceSearch.Saved.insert state0032_0308 verified0032_0308 (
    PriceSearch.Saved.insert state0032_0309 verified0032_0309 (
    PriceSearch.Saved.insert state0032_0310 verified0032_0310 (
    PriceSearch.Saved.insert state0032_0311 verified0032_0311 (
    PriceSearch.Saved.insert state0032_0312 verified0032_0312 (
    PriceSearch.Saved.insert state0032_0313 verified0032_0313 (
    PriceSearch.Saved.insert state0032_0314 verified0032_0314 (
    PriceSearch.Saved.insert state0032_0315 verified0032_0315 (
    PriceSearch.Saved.insert state0032_0316 verified0032_0316 (
    PriceSearch.Saved.insert state0032_0317 verified0032_0317 (
    PriceSearch.Saved.insert state0032_0318 verified0032_0318 (
    PriceSearch.Saved.insert state0032_0319 verified0032_0319 (
    PriceSearch.Saved.insert state0032_0320 verified0032_0320 (
    PriceSearch.Saved.insert state0032_0321 verified0032_0321 (
    PriceSearch.Saved.insert state0032_0322 verified0032_0322 (
    PriceSearch.Saved.insert state0032_0323 verified0032_0323 (
    PriceSearch.Saved.insert state0032_0324 verified0032_0324 (
    PriceSearch.Saved.insert state0032_0325 verified0032_0325 (
    PriceSearch.Saved.insert state0032_0326 verified0032_0326 (
    PriceSearch.Saved.insert state0032_0327 verified0032_0327 (
    PriceSearch.Saved.insert state0032_0328 verified0032_0328 (
    PriceSearch.Saved.insert state0032_0329 verified0032_0329 (
    PriceSearch.Saved.insert state0032_0330 verified0032_0330 (
    PriceSearch.Saved.insert state0032_0331 verified0032_0331 (
    PriceSearch.Saved.insert state0032_0332 verified0032_0332 (
    PriceSearch.Saved.insert state0032_0333 verified0032_0333 (
    PriceSearch.Saved.insert state0032_0334 verified0032_0334 (
    PriceSearch.Saved.insert state0032_0335 verified0032_0335 (
    PriceSearch.Saved.insert state0032_0336 verified0032_0336 (
    PriceSearch.Saved.insert state0032_0337 verified0032_0337 (
    PriceSearch.Saved.insert state0032_0338 verified0032_0338 (
    PriceSearch.Saved.insert state0032_0339 verified0032_0339 (
    PriceSearch.Saved.insert state0032_0340 verified0032_0340 (
    PriceSearch.Saved.insert state0032_0341 verified0032_0341 (
    PriceSearch.Saved.insert state0032_0342 verified0032_0342 (
    PriceSearch.Saved.insert state0032_0343 verified0032_0343 (
    PriceSearch.Saved.insert state0032_0344 verified0032_0344 (
    PriceSearch.Saved.insert state0032_0345 verified0032_0345 (
    PriceSearch.Saved.insert state0032_0346 verified0032_0346 (
    PriceSearch.Saved.insert state0032_0347 verified0032_0347 (
    PriceSearch.Saved.insert state0032_0348 verified0032_0348 (
    PriceSearch.Saved.insert state0032_0349 verified0032_0349 (
    PriceSearch.Saved.insert state0032_0350 verified0032_0350 (
    PriceSearch.Saved.insert state0032_0351 verified0032_0351 (
    PriceSearch.Saved.insert state0032_0352 verified0032_0352 (
    PriceSearch.Saved.insert state0032_0353 verified0032_0353 (
    PriceSearch.Saved.insert state0032_0354 verified0032_0354 (
    PriceSearch.Saved.insert state0032_0355 verified0032_0355 (
    PriceSearch.Saved.insert state0032_0356 verified0032_0356 (
    PriceSearch.Saved.insert state0032_0357 verified0032_0357 (
    PriceSearch.Saved.insert state0032_0358 verified0032_0358 (
    PriceSearch.Saved.insert state0032_0359 verified0032_0359 (
    PriceSearch.Saved.insert state0032_0360 verified0032_0360 (
    PriceSearch.Saved.insert state0032_0361 verified0032_0361 (
    PriceSearch.Saved.insert state0032_0362 verified0032_0362 (
    PriceSearch.Saved.insert state0032_0363 verified0032_0363 (
    PriceSearch.Saved.insert state0032_0364 verified0032_0364 (
    PriceSearch.Saved.insert state0032_0365 verified0032_0365 (
    PriceSearch.Saved.insert state0032_0366 verified0032_0366 (
    PriceSearch.Saved.insert state0032_0367 verified0032_0367 (
    PriceSearch.Saved.insert state0032_0368 verified0032_0368 (
    PriceSearch.Saved.insert state0032_0369 verified0032_0369 (
    PriceSearch.Saved.insert state0032_0370 verified0032_0370 (
    PriceSearch.Saved.insert state0032_0371 verified0032_0371 (
    PriceSearch.Saved.insert state0032_0372 verified0032_0372 (
    PriceSearch.Saved.insert state0032_0373 verified0032_0373 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0032_0469 : state0032_0469.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0469 state0032_0469 (by kernel_check_true)

def state0032_0470 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],203538432⟩

private def saved0032_0470 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0384 verified0032_0384 (
    PriceSearch.Saved.insert state0032_0385 verified0032_0385 (
    PriceSearch.Saved.insert state0032_0386 verified0032_0386 (
    PriceSearch.Saved.insert state0032_0387 verified0032_0387 (
    PriceSearch.Saved.insert state0032_0388 verified0032_0388 (
    PriceSearch.Saved.insert state0032_0389 verified0032_0389 (
    PriceSearch.Saved.insert state0032_0390 verified0032_0390 (
    PriceSearch.Saved.insert state0032_0391 verified0032_0391 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0470 : state0032_0470.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0470 state0032_0470 (by kernel_check_true)

def state0032_0471 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],197578752⟩

private def saved0032_0471 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0415 verified0032_0415 (
    PriceSearch.Saved.insert state0032_0416 verified0032_0416 (
    PriceSearch.Saved.insert state0032_0417 verified0032_0417 (
    PriceSearch.Saved.insert state0032_0418 verified0032_0418 (
    PriceSearch.Saved.insert state0032_0419 verified0032_0419 (
    PriceSearch.Saved.insert state0032_0420 verified0032_0420 (
    PriceSearch.Saved.insert state0032_0421 verified0032_0421 (
    PriceSearch.Saved.insert state0032_0422 verified0032_0422 (
    PriceSearch.Saved.insert state0032_0423 verified0032_0423 (
    PriceSearch.Saved.insert state0032_0424 verified0032_0424 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))))

theorem verified0032_0471 : state0032_0471.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0471 state0032_0471 (by kernel_check_true)

def state0032_0472 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],194691072⟩

private def saved0032_0472 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0426 verified0032_0426 (
    PriceSearch.Saved.insert state0032_0427 verified0032_0427 (
    PriceSearch.Saved.insert state0032_0428 verified0032_0428 (
    PriceSearch.Saved.insert state0032_0429 verified0032_0429 (
    PriceSearch.Saved.insert state0032_0430 verified0032_0430 (
    PriceSearch.Saved.insert state0032_0431 verified0032_0431 (
    PriceSearch.Saved.insert state0032_0432 verified0032_0432 (
    PriceSearch.Saved.insert state0032_0433 verified0032_0433 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0472 : state0032_0472.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0472 state0032_0472 (by kernel_check_true)

def state0032_0473 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],194691072⟩

private def saved0032_0473 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0435 verified0032_0435 (
    PriceSearch.Saved.insert state0032_0436 verified0032_0436 (
    PriceSearch.Saved.insert state0032_0437 verified0032_0437 (
    PriceSearch.Saved.insert state0032_0438 verified0032_0438 (
    PriceSearch.Saved.insert state0032_0439 verified0032_0439 (
    PriceSearch.Saved.insert state0032_0440 verified0032_0440 (
    PriceSearch.Saved.insert state0032_0441 verified0032_0441 (
    PriceSearch.Saved.insert state0032_0442 verified0032_0442 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0473 : state0032_0473.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0473 state0032_0473 (by kernel_check_true)

def state0032_0474 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],203538432⟩

private def saved0032_0474 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0393 verified0032_0393 (
    PriceSearch.Saved.insert state0032_0394 verified0032_0394 (
    PriceSearch.Saved.insert state0032_0395 verified0032_0395 (
    PriceSearch.Saved.insert state0032_0396 verified0032_0396 (
    PriceSearch.Saved.insert state0032_0397 verified0032_0397 (
    PriceSearch.Saved.insert state0032_0398 verified0032_0398 (
    PriceSearch.Saved.insert state0032_0399 verified0032_0399 (
    PriceSearch.Saved.insert state0032_0400 verified0032_0400 (
    PriceSearch.Saved.insert state0032_0401 verified0032_0401 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))))

theorem verified0032_0474 : state0032_0474.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0474 state0032_0474 (by kernel_check_true)

def state0032_0475 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],203538432⟩

private def saved0032_0475 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0403 verified0032_0403 (
    PriceSearch.Saved.insert state0032_0404 verified0032_0404 (
    PriceSearch.Saved.insert state0032_0405 verified0032_0405 (
    PriceSearch.Saved.insert state0032_0406 verified0032_0406 (
    PriceSearch.Saved.insert state0032_0407 verified0032_0407 (
    PriceSearch.Saved.insert state0032_0408 verified0032_0408 (
    PriceSearch.Saved.insert state0032_0409 verified0032_0409 (
    PriceSearch.Saved.insert state0032_0410 verified0032_0410 (
    PriceSearch.Saved.insert state0032_0411 verified0032_0411 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))))

theorem verified0032_0475 : state0032_0475.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0475 state0032_0475 (by kernel_check_true)

def state0032_0476 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],194691072⟩

private def saved0032_0476 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0444 verified0032_0444 (
    PriceSearch.Saved.insert state0032_0445 verified0032_0445 (
    PriceSearch.Saved.insert state0032_0446 verified0032_0446 (
    PriceSearch.Saved.insert state0032_0447 verified0032_0447 (
    PriceSearch.Saved.insert state0032_0448 verified0032_0448 (
    PriceSearch.Saved.insert state0032_0449 verified0032_0449 (
    PriceSearch.Saved.insert state0032_0450 verified0032_0450 (
    PriceSearch.Saved.insert state0032_0451 verified0032_0451 (
    PriceSearch.Saved.empty ledger0032 ranks0032))))))))

theorem verified0032_0476 : state0032_0476.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0476 state0032_0476 (by kernel_check_true)

def state0032_0477 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],164708352⟩

private def saved0032_0477 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0458 verified0032_0458 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0477 : state0032_0477.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0477 state0032_0477 (by kernel_check_true)

def state0032_0478 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,1)],[0,1,2,4,5,6,7],164216832⟩

private def saved0032_0478 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0459 verified0032_0459 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0478 : state0032_0478.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0478 state0032_0478 (by kernel_check_true)

def state0032_0479 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],163110912⟩

private def saved0032_0479 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0462 verified0032_0462 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0479 : state0032_0479.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0479 state0032_0479 (by kernel_check_true)

def state0032_0480 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,1)],[0,1,2,4,5,6,7],164216832⟩

private def saved0032_0480 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0461 verified0032_0461 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0480 : state0032_0480.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0480 state0032_0480 (by kernel_check_true)

def state0032_0481 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,1)],[0,1,2,4,5,6,7],164216832⟩

private def saved0032_0481 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0460 verified0032_0460 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0481 : state0032_0481.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0481 state0032_0481 (by kernel_check_true)

def state0032_0482 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,1)],[0,1,2,4,5,6,7],155492352⟩

private def saved0032_0482 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0464 verified0032_0464 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0482 : state0032_0482.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0482 state0032_0482 (by kernel_check_true)

def state0032_0483 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,1)],[0,1,2,4,5,6,7],155492352⟩

private def saved0032_0483 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0463 verified0032_0463 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0483 : state0032_0483.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0483 state0032_0483 (by kernel_check_true)

def state0032_0484 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,1)],[0,1,2,4,5,6,7],155492352⟩

private def saved0032_0484 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0465 verified0032_0465 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0484 : state0032_0484.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0484 state0032_0484 (by kernel_check_true)

def state0032_0485 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,1)],[0,1,2,4,5,6,7],155492352⟩

private def saved0032_0485 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0466 verified0032_0466 (
    PriceSearch.Saved.empty ledger0032 ranks0032)

theorem verified0032_0485 : state0032_0485.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0485 state0032_0485 (by kernel_check_true)

def state0032_0486 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,3)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0032_0486 : state0032_0486.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0486 (by kernel_check_true)

def state0032_0487 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,4)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0032_0487 : state0032_0487.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0487 (by kernel_check_true)

def state0032_0488 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,9)],[0,1,2,4,5,6,7],94912512⟩

theorem verified0032_0488 : state0032_0488.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0488 (by kernel_check_true)

def state0032_0489 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,9)],[0,1,2,4,5,6,7],87969792⟩

theorem verified0032_0489 : state0032_0489.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0489 (by kernel_check_true)

def state0032_0490 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,2)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0032_0490 : state0032_0490.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0490 (by kernel_check_true)

def state0032_0491 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,5)],[0,1,2,4,5,6,7],87478272⟩

theorem verified0032_0491 : state0032_0491.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0491 (by kernel_check_true)

def state0032_0492 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,6)],[0,1,2,4,5,6,7],87478272⟩

theorem verified0032_0492 : state0032_0492.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0492 (by kernel_check_true)

def state0032_0493 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,10)],[0,1,2,4,5,6,7],84406272⟩

theorem verified0032_0493 : state0032_0493.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0493 (by kernel_check_true)

def state0032_0494 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,3)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0032_0494 : state0032_0494.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0494 (by kernel_check_true)

def state0032_0495 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,4)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0032_0495 : state0032_0495.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0495 (by kernel_check_true)

def state0032_0496 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,4)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0032_0496 : state0032_0496.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0496 (by kernel_check_true)

def state0032_0497 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,3)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0032_0497 : state0032_0497.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0497 (by kernel_check_true)

def state0032_0498 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,3)],[0,1,2,4,5,6,7],87048192⟩

theorem verified0032_0498 : state0032_0498.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0498 (by kernel_check_true)

def state0032_0499 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,4)],[0,1,2,4,5,6,7],87048192⟩

theorem verified0032_0499 : state0032_0499.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0499 (by kernel_check_true)

def state0032_0500 : PriceSearch.SearchPosition := ⟨7,12,[(3,10,11)],[0,1,2,4,5,6,7],84314112⟩

theorem verified0032_0500 : state0032_0500.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0500 (by kernel_check_true)

def state0032_0501 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,3)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0032_0501 : state0032_0501.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0501 (by kernel_check_true)

def state0032_0502 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,4)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0032_0502 : state0032_0502.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0502 (by kernel_check_true)

def state0032_0503 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,3)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0032_0503 : state0032_0503.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0503 (by kernel_check_true)

def state0032_0504 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,4)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0032_0504 : state0032_0504.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0504 (by kernel_check_true)

def state0032_0505 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,8)],[0,1,2,4,5,6,7],87416832⟩

theorem verified0032_0505 : state0032_0505.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0505 (by kernel_check_true)

def state0032_0506 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,9)],[0,1,2,4,5,6,7],83853312⟩

theorem verified0032_0506 : state0032_0506.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0506 (by kernel_check_true)

def state0032_0507 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,3)],[0,1,2,4,5,6,7],82993152⟩

theorem verified0032_0507 : state0032_0507.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0507 (by kernel_check_true)

def state0032_0508 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,4)],[0,1,2,4,5,6,7],82993152⟩

theorem verified0032_0508 : state0032_0508.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0508 (by kernel_check_true)

def state0032_0509 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,4)],[0,1,2,4,5,6,7],80044032⟩

theorem verified0032_0509 : state0032_0509.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0509 (by kernel_check_true)

def state0032_0510 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,3)],[0,1,2,4,5,6,7],80044032⟩

theorem verified0032_0510 : state0032_0510.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0510 (by kernel_check_true)

def state0032_0511 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,7)],[0,1,2,4,5,6,7],87478272⟩

theorem verified0032_0511 : state0032_0511.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0032_0512 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,8)],[0,1,2,4,5,6,7],84221952⟩

theorem verified0032_0512 : state0032_0512.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0512 (by kernel_check_true)

def state0032_0513 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,9)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0513 : state0032_0513.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0513 (by kernel_check_true)

def state0032_0514 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,2)],[0,1,2,4,5,6,7],82993152⟩

theorem verified0032_0514 : state0032_0514.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0514 (by kernel_check_true)

def state0032_0515 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,10)],[0,1,2,4,5,6,7],81149952⟩

theorem verified0032_0515 : state0032_0515.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0515 (by kernel_check_true)

def state0032_0516 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,10)],[0,1,2,4,5,6,7],81149952⟩

theorem verified0032_0516 : state0032_0516.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0516 (by kernel_check_true)

def state0032_0517 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,10)],[0,1,2,4,5,6,7],81149952⟩

theorem verified0032_0517 : state0032_0517.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0517 (by kernel_check_true)

def state0032_0518 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,10)],[0,1,2,4,5,6,7],81088512⟩

theorem verified0032_0518 : state0032_0518.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0518 (by kernel_check_true)

def state0032_0519 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,10)],[0,1,2,4,5,6,7],80658432⟩

theorem verified0032_0519 : state0032_0519.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0519 (by kernel_check_true)

def state0032_0520 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,2)],[0,1,2,4,5,6,7],87048192⟩

theorem verified0032_0520 : state0032_0520.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0520 (by kernel_check_true)

def state0032_0521 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,2)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0032_0521 : state0032_0521.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0521 (by kernel_check_true)

def state0032_0522 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,2)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0032_0522 : state0032_0522.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0522 (by kernel_check_true)

def state0032_0523 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,9)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0523 : state0032_0523.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0523 (by kernel_check_true)

def state0032_0524 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,9)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0524 : state0032_0524.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0524 (by kernel_check_true)

def state0032_0525 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,5)],[0,1,2,4,5,6,7],82501632⟩

theorem verified0032_0525 : state0032_0525.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0525 (by kernel_check_true)

def state0032_0526 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,6)],[0,1,2,4,5,6,7],82501632⟩

theorem verified0032_0526 : state0032_0526.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0526 (by kernel_check_true)

def state0032_0527 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,5)],[0,1,2,4,5,6,7],80781312⟩

theorem verified0032_0527 : state0032_0527.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0527 (by kernel_check_true)

def state0032_0528 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,6)],[0,1,2,4,5,6,7],80781312⟩

theorem verified0032_0528 : state0032_0528.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0528 (by kernel_check_true)

def state0032_0529 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,7)],[0,1,2,4,5,6,7],80781312⟩

theorem verified0032_0529 : state0032_0529.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0529 (by kernel_check_true)

def state0032_0530 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,6)],[0,1,2,4,5,6,7],77586432⟩

theorem verified0032_0530 : state0032_0530.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0530 (by kernel_check_true)

def state0032_0531 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,5)],[0,1,2,4,5,6,7],77586432⟩

theorem verified0032_0531 : state0032_0531.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0531 (by kernel_check_true)

def state0032_0532 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,10)],[0,1,2,4,5,6,7],81088512⟩

theorem verified0032_0532 : state0032_0532.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0532 (by kernel_check_true)

def state0032_0533 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,10)],[0,1,2,4,5,6,7],81088512⟩

theorem verified0032_0533 : state0032_0533.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0533 (by kernel_check_true)

def state0032_0534 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,9)],[0,1,2,4,5,6,7],83853312⟩

theorem verified0032_0534 : state0032_0534.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0534 (by kernel_check_true)

def state0032_0535 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,9)],[0,1,2,4,5,6,7],83853312⟩

theorem verified0032_0535 : state0032_0535.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0535 (by kernel_check_true)

def state0032_0536 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,2)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0032_0536 : state0032_0536.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0536 (by kernel_check_true)

def state0032_0537 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,2)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0032_0537 : state0032_0537.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0537 (by kernel_check_true)

def state0032_0538 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,5)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0538 : state0032_0538.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0538 (by kernel_check_true)

def state0032_0539 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,6)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0539 : state0032_0539.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0539 (by kernel_check_true)

def state0032_0540 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,5)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0540 : state0032_0540.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0540 (by kernel_check_true)

def state0032_0541 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,7)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0541 : state0032_0541.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0541 (by kernel_check_true)

def state0032_0542 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,6)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0542 : state0032_0542.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0542 (by kernel_check_true)

def state0032_0543 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,7)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0032_0543 : state0032_0543.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0543 (by kernel_check_true)

def state0032_0544 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,7)],[0,1,2,4,5,6,7],82501632⟩

theorem verified0032_0544 : state0032_0544.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0544 (by kernel_check_true)

def state0032_0545 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,8)],[0,1,2,4,5,6,7],80412672⟩

theorem verified0032_0545 : state0032_0545.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0032 ranks0032 rack0032_ok state0032_0545 (by kernel_check_true)

def state0032_0546 : PriceSearch.SearchPosition := ledger0032.rootPosition

private def saved0032_0546 : PriceSearch.Saved ledger0032 ranks0032 :=
  PriceSearch.Saved.insert state0032_0467 verified0032_0467 (
    PriceSearch.Saved.insert state0032_0468 verified0032_0468 (
    PriceSearch.Saved.insert state0032_0469 verified0032_0469 (
    PriceSearch.Saved.insert state0032_0470 verified0032_0470 (
    PriceSearch.Saved.insert state0032_0471 verified0032_0471 (
    PriceSearch.Saved.insert state0032_0472 verified0032_0472 (
    PriceSearch.Saved.insert state0032_0473 verified0032_0473 (
    PriceSearch.Saved.insert state0032_0474 verified0032_0474 (
    PriceSearch.Saved.insert state0032_0475 verified0032_0475 (
    PriceSearch.Saved.insert state0032_0476 verified0032_0476 (
    PriceSearch.Saved.insert state0032_0477 verified0032_0477 (
    PriceSearch.Saved.insert state0032_0478 verified0032_0478 (
    PriceSearch.Saved.insert state0032_0479 verified0032_0479 (
    PriceSearch.Saved.insert state0032_0480 verified0032_0480 (
    PriceSearch.Saved.insert state0032_0481 verified0032_0481 (
    PriceSearch.Saved.insert state0032_0482 verified0032_0482 (
    PriceSearch.Saved.insert state0032_0483 verified0032_0483 (
    PriceSearch.Saved.insert state0032_0484 verified0032_0484 (
    PriceSearch.Saved.insert state0032_0485 verified0032_0485 (
    PriceSearch.Saved.insert state0032_0486 verified0032_0486 (
    PriceSearch.Saved.insert state0032_0487 verified0032_0487 (
    PriceSearch.Saved.insert state0032_0488 verified0032_0488 (
    PriceSearch.Saved.insert state0032_0489 verified0032_0489 (
    PriceSearch.Saved.insert state0032_0490 verified0032_0490 (
    PriceSearch.Saved.insert state0032_0491 verified0032_0491 (
    PriceSearch.Saved.insert state0032_0492 verified0032_0492 (
    PriceSearch.Saved.insert state0032_0493 verified0032_0493 (
    PriceSearch.Saved.insert state0032_0494 verified0032_0494 (
    PriceSearch.Saved.insert state0032_0495 verified0032_0495 (
    PriceSearch.Saved.insert state0032_0496 verified0032_0496 (
    PriceSearch.Saved.insert state0032_0497 verified0032_0497 (
    PriceSearch.Saved.insert state0032_0498 verified0032_0498 (
    PriceSearch.Saved.insert state0032_0499 verified0032_0499 (
    PriceSearch.Saved.insert state0032_0500 verified0032_0500 (
    PriceSearch.Saved.insert state0032_0501 verified0032_0501 (
    PriceSearch.Saved.insert state0032_0502 verified0032_0502 (
    PriceSearch.Saved.insert state0032_0503 verified0032_0503 (
    PriceSearch.Saved.insert state0032_0504 verified0032_0504 (
    PriceSearch.Saved.insert state0032_0505 verified0032_0505 (
    PriceSearch.Saved.insert state0032_0506 verified0032_0506 (
    PriceSearch.Saved.insert state0032_0507 verified0032_0507 (
    PriceSearch.Saved.insert state0032_0508 verified0032_0508 (
    PriceSearch.Saved.insert state0032_0509 verified0032_0509 (
    PriceSearch.Saved.insert state0032_0510 verified0032_0510 (
    PriceSearch.Saved.insert state0032_0511 verified0032_0511 (
    PriceSearch.Saved.insert state0032_0512 verified0032_0512 (
    PriceSearch.Saved.insert state0032_0513 verified0032_0513 (
    PriceSearch.Saved.insert state0032_0514 verified0032_0514 (
    PriceSearch.Saved.insert state0032_0515 verified0032_0515 (
    PriceSearch.Saved.insert state0032_0516 verified0032_0516 (
    PriceSearch.Saved.insert state0032_0517 verified0032_0517 (
    PriceSearch.Saved.insert state0032_0518 verified0032_0518 (
    PriceSearch.Saved.insert state0032_0519 verified0032_0519 (
    PriceSearch.Saved.insert state0032_0520 verified0032_0520 (
    PriceSearch.Saved.insert state0032_0521 verified0032_0521 (
    PriceSearch.Saved.insert state0032_0522 verified0032_0522 (
    PriceSearch.Saved.insert state0032_0523 verified0032_0523 (
    PriceSearch.Saved.insert state0032_0524 verified0032_0524 (
    PriceSearch.Saved.insert state0032_0525 verified0032_0525 (
    PriceSearch.Saved.insert state0032_0526 verified0032_0526 (
    PriceSearch.Saved.insert state0032_0527 verified0032_0527 (
    PriceSearch.Saved.insert state0032_0528 verified0032_0528 (
    PriceSearch.Saved.insert state0032_0529 verified0032_0529 (
    PriceSearch.Saved.insert state0032_0530 verified0032_0530 (
    PriceSearch.Saved.insert state0032_0531 verified0032_0531 (
    PriceSearch.Saved.insert state0032_0532 verified0032_0532 (
    PriceSearch.Saved.insert state0032_0533 verified0032_0533 (
    PriceSearch.Saved.insert state0032_0534 verified0032_0534 (
    PriceSearch.Saved.insert state0032_0535 verified0032_0535 (
    PriceSearch.Saved.insert state0032_0536 verified0032_0536 (
    PriceSearch.Saved.insert state0032_0537 verified0032_0537 (
    PriceSearch.Saved.insert state0032_0538 verified0032_0538 (
    PriceSearch.Saved.insert state0032_0539 verified0032_0539 (
    PriceSearch.Saved.insert state0032_0540 verified0032_0540 (
    PriceSearch.Saved.insert state0032_0541 verified0032_0541 (
    PriceSearch.Saved.insert state0032_0542 verified0032_0542 (
    PriceSearch.Saved.insert state0032_0543 verified0032_0543 (
    PriceSearch.Saved.insert state0032_0544 verified0032_0544 (
    PriceSearch.Saved.insert state0032_0545 verified0032_0545 (
    PriceSearch.Saved.empty ledger0032 ranks0032)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0032_0546 : state0032_0546.Tested ledger0032 ranks0032 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0032_ok saved0032_0546 state0032_0546 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
