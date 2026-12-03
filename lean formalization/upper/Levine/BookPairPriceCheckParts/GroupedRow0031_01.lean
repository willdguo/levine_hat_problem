import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0031_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0031_0448 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,9)],[0,2,4,5,6,7],375017472⟩

theorem verified0031_0448 : state0031_0448.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0448 (by kernel_check_true)

def state0031_0449 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,3)],[0,2,4,5,6,7],384073728⟩

theorem verified0031_0449 : state0031_0449.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0449 (by kernel_check_true)

def state0031_0450 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,4)],[0,2,4,5,6,7],384073728⟩

theorem verified0031_0450 : state0031_0450.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0450 (by kernel_check_true)

def state0031_0451 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,8)],[0,2,4,5,6,7],374894592⟩

theorem verified0031_0451 : state0031_0451.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0451 (by kernel_check_true)

def state0031_0452 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,5)],[0,2,4,5,6,7],374771712⟩

theorem verified0031_0452 : state0031_0452.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0452 (by kernel_check_true)

def state0031_0453 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,8),(2,1,2),(1,0,2)],[0,4,5,6,7],644431872⟩

theorem verified0031_0453 : state0031_0453.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0453 (by kernel_check_true)

def state0031_0454 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(2,1,2)],[0,1,4,5,6,7],405307392⟩

private def saved0031_0454 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0453 verified0031_0453 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0454 : state0031_0454.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0454 state0031_0454 (by kernel_check_true)

def state0031_0455 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,8),(2,1,10)],[0,1,4,5,6,7],372713472⟩

theorem verified0031_0455 : state0031_0455.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0455 (by kernel_check_true)

def state0031_0456 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(2,1,3)],[0,1,4,5,6,7],376799232⟩

theorem verified0031_0456 : state0031_0456.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0456 (by kernel_check_true)

def state0031_0457 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(2,1,4)],[0,1,4,5,6,7],376799232⟩

theorem verified0031_0457 : state0031_0457.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0457 (by kernel_check_true)

def state0031_0458 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(2,1,8)],[0,1,4,5,6,7],369856512⟩

theorem verified0031_0458 : state0031_0458.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0458 (by kernel_check_true)

def state0031_0459 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(2,1,9)],[0,1,4,5,6,7],366723072⟩

theorem verified0031_0459 : state0031_0459.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0459 (by kernel_check_true)

def state0031_0460 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(2,1,6)],[0,1,4,5,6,7],368197632⟩

theorem verified0031_0460 : state0031_0460.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0460 (by kernel_check_true)

def state0031_0461 : PriceSearch.SearchPosition := ⟨6,11,[(3,10,1),(1,0,2)],[0,2,4,5,6,7],394248192⟩

theorem verified0031_0461 : state0031_0461.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0461 (by kernel_check_true)

def state0031_0462 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,2)],[0,2,4,5,6,7],388718592⟩

theorem verified0031_0462 : state0031_0462.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0462 (by kernel_check_true)

def state0031_0463 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,2)],[0,2,4,5,6,7],393756672⟩

theorem verified0031_0463 : state0031_0463.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0463 (by kernel_check_true)

def state0031_0464 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,2)],[0,2,4,5,6,7],393756672⟩

theorem verified0031_0464 : state0031_0464.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0464 (by kernel_check_true)

def state0031_0465 : PriceSearch.SearchPosition := ⟨6,10,[(3,9,1),(1,0,2)],[0,2,4,5,6,7],393449472⟩

theorem verified0031_0465 : state0031_0465.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0465 (by kernel_check_true)

def state0031_0466 : PriceSearch.SearchPosition := ⟨6,10,[(3,5,1),(1,0,2)],[0,2,4,5,6,7],389332992⟩

theorem verified0031_0466 : state0031_0466.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0466 (by kernel_check_true)

def state0031_0467 : PriceSearch.SearchPosition := ⟨6,10,[(3,6,1),(1,0,2)],[0,2,4,5,6,7],389332992⟩

theorem verified0031_0467 : state0031_0467.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0467 (by kernel_check_true)

def state0031_0468 : PriceSearch.SearchPosition := ⟨6,10,[(3,7,1),(1,0,2)],[0,2,4,5,6,7],389578752⟩

theorem verified0031_0468 : state0031_0468.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0468 (by kernel_check_true)

def state0031_0469 : PriceSearch.SearchPosition := ⟨6,10,[(3,8,1),(1,0,2)],[0,2,4,5,6,7],389578752⟩

theorem verified0031_0469 : state0031_0469.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0469 (by kernel_check_true)

def state0031_0470 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],194691072⟩

private def saved0031_0470 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0446 verified0031_0446 (
    PriceSearch.Saved.insert state0031_0447 verified0031_0447 (
    PriceSearch.Saved.insert state0031_0448 verified0031_0448 (
    PriceSearch.Saved.insert state0031_0449 verified0031_0449 (
    PriceSearch.Saved.insert state0031_0450 verified0031_0450 (
    PriceSearch.Saved.insert state0031_0451 verified0031_0451 (
    PriceSearch.Saved.insert state0031_0452 verified0031_0452 (
    PriceSearch.Saved.empty ledger0031 ranks0031)))))))

theorem verified0031_0470 : state0031_0470.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0470 state0031_0470 (by kernel_check_true)

def state0031_0471 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],279969792⟩

private def saved0031_0471 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0298 verified0031_0298 (
    PriceSearch.Saved.insert state0031_0299 verified0031_0299 (
    PriceSearch.Saved.insert state0031_0300 verified0031_0300 (
    PriceSearch.Saved.insert state0031_0301 verified0031_0301 (
    PriceSearch.Saved.insert state0031_0302 verified0031_0302 (
    PriceSearch.Saved.insert state0031_0303 verified0031_0303 (
    PriceSearch.Saved.insert state0031_0304 verified0031_0304 (
    PriceSearch.Saved.insert state0031_0305 verified0031_0305 (
    PriceSearch.Saved.insert state0031_0306 verified0031_0306 (
    PriceSearch.Saved.insert state0031_0307 verified0031_0307 (
    PriceSearch.Saved.insert state0031_0308 verified0031_0308 (
    PriceSearch.Saved.insert state0031_0309 verified0031_0309 (
    PriceSearch.Saved.insert state0031_0310 verified0031_0310 (
    PriceSearch.Saved.insert state0031_0311 verified0031_0311 (
    PriceSearch.Saved.insert state0031_0312 verified0031_0312 (
    PriceSearch.Saved.insert state0031_0313 verified0031_0313 (
    PriceSearch.Saved.insert state0031_0314 verified0031_0314 (
    PriceSearch.Saved.insert state0031_0315 verified0031_0315 (
    PriceSearch.Saved.insert state0031_0316 verified0031_0316 (
    PriceSearch.Saved.insert state0031_0317 verified0031_0317 (
    PriceSearch.Saved.insert state0031_0318 verified0031_0318 (
    PriceSearch.Saved.insert state0031_0319 verified0031_0319 (
    PriceSearch.Saved.insert state0031_0320 verified0031_0320 (
    PriceSearch.Saved.insert state0031_0321 verified0031_0321 (
    PriceSearch.Saved.insert state0031_0322 verified0031_0322 (
    PriceSearch.Saved.insert state0031_0323 verified0031_0323 (
    PriceSearch.Saved.insert state0031_0324 verified0031_0324 (
    PriceSearch.Saved.insert state0031_0325 verified0031_0325 (
    PriceSearch.Saved.insert state0031_0326 verified0031_0326 (
    PriceSearch.Saved.insert state0031_0327 verified0031_0327 (
    PriceSearch.Saved.insert state0031_0328 verified0031_0328 (
    PriceSearch.Saved.insert state0031_0329 verified0031_0329 (
    PriceSearch.Saved.insert state0031_0330 verified0031_0330 (
    PriceSearch.Saved.insert state0031_0331 verified0031_0331 (
    PriceSearch.Saved.insert state0031_0332 verified0031_0332 (
    PriceSearch.Saved.insert state0031_0333 verified0031_0333 (
    PriceSearch.Saved.insert state0031_0334 verified0031_0334 (
    PriceSearch.Saved.insert state0031_0335 verified0031_0335 (
    PriceSearch.Saved.insert state0031_0336 verified0031_0336 (
    PriceSearch.Saved.insert state0031_0337 verified0031_0337 (
    PriceSearch.Saved.insert state0031_0338 verified0031_0338 (
    PriceSearch.Saved.insert state0031_0339 verified0031_0339 (
    PriceSearch.Saved.insert state0031_0340 verified0031_0340 (
    PriceSearch.Saved.insert state0031_0341 verified0031_0341 (
    PriceSearch.Saved.insert state0031_0342 verified0031_0342 (
    PriceSearch.Saved.insert state0031_0343 verified0031_0343 (
    PriceSearch.Saved.insert state0031_0344 verified0031_0344 (
    PriceSearch.Saved.insert state0031_0345 verified0031_0345 (
    PriceSearch.Saved.insert state0031_0346 verified0031_0346 (
    PriceSearch.Saved.insert state0031_0347 verified0031_0347 (
    PriceSearch.Saved.insert state0031_0348 verified0031_0348 (
    PriceSearch.Saved.insert state0031_0349 verified0031_0349 (
    PriceSearch.Saved.insert state0031_0350 verified0031_0350 (
    PriceSearch.Saved.insert state0031_0351 verified0031_0351 (
    PriceSearch.Saved.insert state0031_0352 verified0031_0352 (
    PriceSearch.Saved.insert state0031_0353 verified0031_0353 (
    PriceSearch.Saved.insert state0031_0354 verified0031_0354 (
    PriceSearch.Saved.insert state0031_0355 verified0031_0355 (
    PriceSearch.Saved.insert state0031_0356 verified0031_0356 (
    PriceSearch.Saved.insert state0031_0357 verified0031_0357 (
    PriceSearch.Saved.insert state0031_0358 verified0031_0358 (
    PriceSearch.Saved.insert state0031_0359 verified0031_0359 (
    PriceSearch.Saved.insert state0031_0360 verified0031_0360 (
    PriceSearch.Saved.insert state0031_0361 verified0031_0361 (
    PriceSearch.Saved.insert state0031_0362 verified0031_0362 (
    PriceSearch.Saved.insert state0031_0363 verified0031_0363 (
    PriceSearch.Saved.insert state0031_0364 verified0031_0364 (
    PriceSearch.Saved.insert state0031_0365 verified0031_0365 (
    PriceSearch.Saved.insert state0031_0366 verified0031_0366 (
    PriceSearch.Saved.insert state0031_0367 verified0031_0367 (
    PriceSearch.Saved.insert state0031_0368 verified0031_0368 (
    PriceSearch.Saved.insert state0031_0369 verified0031_0369 (
    PriceSearch.Saved.insert state0031_0370 verified0031_0370 (
    PriceSearch.Saved.insert state0031_0371 verified0031_0371 (
    PriceSearch.Saved.insert state0031_0372 verified0031_0372 (
    PriceSearch.Saved.insert state0031_0373 verified0031_0373 (
    PriceSearch.Saved.insert state0031_0374 verified0031_0374 (
    PriceSearch.Saved.insert state0031_0375 verified0031_0375 (
    PriceSearch.Saved.insert state0031_0376 verified0031_0376 (
    PriceSearch.Saved.insert state0031_0377 verified0031_0377 (
    PriceSearch.Saved.empty ledger0031 ranks0031))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0031_0471 : state0031_0471.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0471 state0031_0471 (by kernel_check_true)

def state0031_0472 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],203538432⟩

private def saved0031_0472 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0388 verified0031_0388 (
    PriceSearch.Saved.insert state0031_0389 verified0031_0389 (
    PriceSearch.Saved.insert state0031_0390 verified0031_0390 (
    PriceSearch.Saved.insert state0031_0391 verified0031_0391 (
    PriceSearch.Saved.insert state0031_0392 verified0031_0392 (
    PriceSearch.Saved.insert state0031_0393 verified0031_0393 (
    PriceSearch.Saved.insert state0031_0394 verified0031_0394 (
    PriceSearch.Saved.insert state0031_0395 verified0031_0395 (
    PriceSearch.Saved.empty ledger0031 ranks0031))))))))

theorem verified0031_0472 : state0031_0472.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0472 state0031_0472 (by kernel_check_true)

def state0031_0473 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],197578752⟩

private def saved0031_0473 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0417 verified0031_0417 (
    PriceSearch.Saved.insert state0031_0418 verified0031_0418 (
    PriceSearch.Saved.insert state0031_0419 verified0031_0419 (
    PriceSearch.Saved.insert state0031_0420 verified0031_0420 (
    PriceSearch.Saved.insert state0031_0421 verified0031_0421 (
    PriceSearch.Saved.insert state0031_0422 verified0031_0422 (
    PriceSearch.Saved.insert state0031_0423 verified0031_0423 (
    PriceSearch.Saved.insert state0031_0424 verified0031_0424 (
    PriceSearch.Saved.insert state0031_0425 verified0031_0425 (
    PriceSearch.Saved.insert state0031_0426 verified0031_0426 (
    PriceSearch.Saved.empty ledger0031 ranks0031))))))))))

theorem verified0031_0473 : state0031_0473.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0473 state0031_0473 (by kernel_check_true)

def state0031_0474 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],194691072⟩

private def saved0031_0474 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0428 verified0031_0428 (
    PriceSearch.Saved.insert state0031_0429 verified0031_0429 (
    PriceSearch.Saved.insert state0031_0430 verified0031_0430 (
    PriceSearch.Saved.insert state0031_0431 verified0031_0431 (
    PriceSearch.Saved.insert state0031_0432 verified0031_0432 (
    PriceSearch.Saved.insert state0031_0433 verified0031_0433 (
    PriceSearch.Saved.insert state0031_0434 verified0031_0434 (
    PriceSearch.Saved.insert state0031_0435 verified0031_0435 (
    PriceSearch.Saved.empty ledger0031 ranks0031))))))))

theorem verified0031_0474 : state0031_0474.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0474 state0031_0474 (by kernel_check_true)

def state0031_0475 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],194691072⟩

private def saved0031_0475 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0437 verified0031_0437 (
    PriceSearch.Saved.insert state0031_0438 verified0031_0438 (
    PriceSearch.Saved.insert state0031_0439 verified0031_0439 (
    PriceSearch.Saved.insert state0031_0440 verified0031_0440 (
    PriceSearch.Saved.insert state0031_0441 verified0031_0441 (
    PriceSearch.Saved.insert state0031_0442 verified0031_0442 (
    PriceSearch.Saved.insert state0031_0443 verified0031_0443 (
    PriceSearch.Saved.insert state0031_0444 verified0031_0444 (
    PriceSearch.Saved.empty ledger0031 ranks0031))))))))

theorem verified0031_0475 : state0031_0475.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0475 state0031_0475 (by kernel_check_true)

def state0031_0476 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],203538432⟩

private def saved0031_0476 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0397 verified0031_0397 (
    PriceSearch.Saved.insert state0031_0398 verified0031_0398 (
    PriceSearch.Saved.insert state0031_0399 verified0031_0399 (
    PriceSearch.Saved.insert state0031_0400 verified0031_0400 (
    PriceSearch.Saved.insert state0031_0401 verified0031_0401 (
    PriceSearch.Saved.insert state0031_0402 verified0031_0402 (
    PriceSearch.Saved.insert state0031_0403 verified0031_0403 (
    PriceSearch.Saved.insert state0031_0404 verified0031_0404 (
    PriceSearch.Saved.insert state0031_0405 verified0031_0405 (
    PriceSearch.Saved.empty ledger0031 ranks0031)))))))))

theorem verified0031_0476 : state0031_0476.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0476 state0031_0476 (by kernel_check_true)

def state0031_0477 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],203538432⟩

private def saved0031_0477 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0407 verified0031_0407 (
    PriceSearch.Saved.insert state0031_0408 verified0031_0408 (
    PriceSearch.Saved.insert state0031_0409 verified0031_0409 (
    PriceSearch.Saved.insert state0031_0410 verified0031_0410 (
    PriceSearch.Saved.insert state0031_0411 verified0031_0411 (
    PriceSearch.Saved.insert state0031_0412 verified0031_0412 (
    PriceSearch.Saved.insert state0031_0413 verified0031_0413 (
    PriceSearch.Saved.insert state0031_0414 verified0031_0414 (
    PriceSearch.Saved.insert state0031_0415 verified0031_0415 (
    PriceSearch.Saved.empty ledger0031 ranks0031)))))))))

theorem verified0031_0477 : state0031_0477.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0477 state0031_0477 (by kernel_check_true)

def state0031_0478 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],187686912⟩

private def saved0031_0478 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0454 verified0031_0454 (
    PriceSearch.Saved.insert state0031_0455 verified0031_0455 (
    PriceSearch.Saved.insert state0031_0456 verified0031_0456 (
    PriceSearch.Saved.insert state0031_0457 verified0031_0457 (
    PriceSearch.Saved.insert state0031_0458 verified0031_0458 (
    PriceSearch.Saved.insert state0031_0459 verified0031_0459 (
    PriceSearch.Saved.insert state0031_0460 verified0031_0460 (
    PriceSearch.Saved.empty ledger0031 ranks0031)))))))

theorem verified0031_0478 : state0031_0478.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0478 state0031_0478 (by kernel_check_true)

def state0031_0479 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],203784192⟩

private def saved0031_0479 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0379 verified0031_0379 (
    PriceSearch.Saved.insert state0031_0380 verified0031_0380 (
    PriceSearch.Saved.insert state0031_0381 verified0031_0381 (
    PriceSearch.Saved.insert state0031_0382 verified0031_0382 (
    PriceSearch.Saved.insert state0031_0383 verified0031_0383 (
    PriceSearch.Saved.insert state0031_0384 verified0031_0384 (
    PriceSearch.Saved.insert state0031_0385 verified0031_0385 (
    PriceSearch.Saved.insert state0031_0386 verified0031_0386 (
    PriceSearch.Saved.insert state0031_0387 verified0031_0387 (
    PriceSearch.Saved.empty ledger0031 ranks0031)))))))))

theorem verified0031_0479 : state0031_0479.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0479 state0031_0479 (by kernel_check_true)

def state0031_0480 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],164708352⟩

private def saved0031_0480 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0461 verified0031_0461 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0480 : state0031_0480.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0480 state0031_0480 (by kernel_check_true)

def state0031_0481 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,1)],[0,1,2,4,5,6,7],164216832⟩

private def saved0031_0481 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0462 verified0031_0462 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0481 : state0031_0481.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0481 state0031_0481 (by kernel_check_true)

def state0031_0482 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,1)],[0,1,2,4,5,6,7],164216832⟩

private def saved0031_0482 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0464 verified0031_0464 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0482 : state0031_0482.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0482 state0031_0482 (by kernel_check_true)

def state0031_0483 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],163110912⟩

private def saved0031_0483 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0465 verified0031_0465 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0483 : state0031_0483.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0483 state0031_0483 (by kernel_check_true)

def state0031_0484 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,1)],[0,1,2,4,5,6,7],164216832⟩

private def saved0031_0484 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0463 verified0031_0463 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0484 : state0031_0484.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0484 state0031_0484 (by kernel_check_true)

def state0031_0485 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,1)],[0,1,2,4,5,6,7],155492352⟩

private def saved0031_0485 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0469 verified0031_0469 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0485 : state0031_0485.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0485 state0031_0485 (by kernel_check_true)

def state0031_0486 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,1)],[0,1,2,4,5,6,7],155492352⟩

private def saved0031_0486 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0466 verified0031_0466 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0486 : state0031_0486.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0486 state0031_0486 (by kernel_check_true)

def state0031_0487 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,1)],[0,1,2,4,5,6,7],155492352⟩

private def saved0031_0487 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0467 verified0031_0467 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0487 : state0031_0487.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0487 state0031_0487 (by kernel_check_true)

def state0031_0488 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,1)],[0,1,2,4,5,6,7],155492352⟩

private def saved0031_0488 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0468 verified0031_0468 (
    PriceSearch.Saved.empty ledger0031 ranks0031)

theorem verified0031_0488 : state0031_0488.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0488 state0031_0488 (by kernel_check_true)

def state0031_0489 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,3)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0031_0489 : state0031_0489.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0489 (by kernel_check_true)

def state0031_0490 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,4)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0031_0490 : state0031_0490.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0490 (by kernel_check_true)

def state0031_0491 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,2)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0031_0491 : state0031_0491.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0491 (by kernel_check_true)

def state0031_0492 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,5)],[0,1,2,4,5,6,7],87478272⟩

theorem verified0031_0492 : state0031_0492.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0492 (by kernel_check_true)

def state0031_0493 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,6)],[0,1,2,4,5,6,7],87478272⟩

theorem verified0031_0493 : state0031_0493.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0493 (by kernel_check_true)

def state0031_0494 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,3)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0031_0494 : state0031_0494.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0494 (by kernel_check_true)

def state0031_0495 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,4)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0031_0495 : state0031_0495.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0495 (by kernel_check_true)

def state0031_0496 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,4)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0031_0496 : state0031_0496.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0496 (by kernel_check_true)

def state0031_0497 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,3)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0031_0497 : state0031_0497.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0497 (by kernel_check_true)

def state0031_0498 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,3)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0031_0498 : state0031_0498.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0498 (by kernel_check_true)

def state0031_0499 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,4)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0031_0499 : state0031_0499.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0499 (by kernel_check_true)

def state0031_0500 : PriceSearch.SearchPosition := ⟨7,12,[(3,10,11)],[0,1,2,4,5,6,7],84314112⟩

theorem verified0031_0500 : state0031_0500.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0500 (by kernel_check_true)

def state0031_0501 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,3)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0031_0501 : state0031_0501.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0501 (by kernel_check_true)

def state0031_0502 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,4)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0031_0502 : state0031_0502.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0502 (by kernel_check_true)

def state0031_0503 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,3)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0031_0503 : state0031_0503.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0503 (by kernel_check_true)

def state0031_0504 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,4)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0031_0504 : state0031_0504.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0504 (by kernel_check_true)

def state0031_0505 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,9)],[0,1,2,4,5,6,7],95895552⟩

theorem verified0031_0505 : state0031_0505.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0505 (by kernel_check_true)

def state0031_0506 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,9)],[0,1,2,4,5,6,7],88461312⟩

theorem verified0031_0506 : state0031_0506.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0506 (by kernel_check_true)

def state0031_0507 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,8)],[0,1,2,4,5,6,7],86433792⟩

theorem verified0031_0507 : state0031_0507.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0507 (by kernel_check_true)

def state0031_0508 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,3)],[0,1,2,4,5,6,7],82501632⟩

theorem verified0031_0508 : state0031_0508.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0508 (by kernel_check_true)

def state0031_0509 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,4)],[0,1,2,4,5,6,7],82501632⟩

theorem verified0031_0509 : state0031_0509.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0509 (by kernel_check_true)

def state0031_0510 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,4)],[0,1,2,4,5,6,7],81027072⟩

theorem verified0031_0510 : state0031_0510.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0510 (by kernel_check_true)

def state0031_0511 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,3)],[0,1,2,4,5,6,7],81027072⟩

theorem verified0031_0511 : state0031_0511.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0031_0512 : PriceSearch.SearchPosition := ⟨7,11,[(3,8,10)],[0,1,2,4,5,6,7],84897792⟩

theorem verified0031_0512 : state0031_0512.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0512 (by kernel_check_true)

def state0031_0513 : PriceSearch.SearchPosition := ⟨7,11,[(3,7,10)],[0,1,2,4,5,6,7],81149952⟩

theorem verified0031_0513 : state0031_0513.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0513 (by kernel_check_true)

def state0031_0514 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,7)],[0,1,2,4,5,6,7],87478272⟩

theorem verified0031_0514 : state0031_0514.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0514 (by kernel_check_true)

def state0031_0515 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,9)],[0,1,2,4,5,6,7],83976192⟩

theorem verified0031_0515 : state0031_0515.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0515 (by kernel_check_true)

def state0031_0516 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,8)],[0,1,2,4,5,6,7],83730432⟩

theorem verified0031_0516 : state0031_0516.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0516 (by kernel_check_true)

def state0031_0517 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,2)],[0,1,2,4,5,6,7],82501632⟩

theorem verified0031_0517 : state0031_0517.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0517 (by kernel_check_true)

def state0031_0518 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,10)],[0,1,2,4,5,6,7],81149952⟩

theorem verified0031_0518 : state0031_0518.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0518 (by kernel_check_true)

def state0031_0519 : PriceSearch.SearchPosition := ⟨7,11,[(3,6,10)],[0,1,2,4,5,6,7],81149952⟩

theorem verified0031_0519 : state0031_0519.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0519 (by kernel_check_true)

def state0031_0520 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,10)],[0,1,2,4,5,6,7],81088512⟩

theorem verified0031_0520 : state0031_0520.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0520 (by kernel_check_true)

def state0031_0521 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,10)],[0,1,2,4,5,6,7],80166912⟩

theorem verified0031_0521 : state0031_0521.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0521 (by kernel_check_true)

def state0031_0522 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,2)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0031_0522 : state0031_0522.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0522 (by kernel_check_true)

def state0031_0523 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,2)],[0,1,2,4,5,6,7],88031232⟩

theorem verified0031_0523 : state0031_0523.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0523 (by kernel_check_true)

def state0031_0524 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,2)],[0,1,2,4,5,6,7],87539712⟩

theorem verified0031_0524 : state0031_0524.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0524 (by kernel_check_true)

def state0031_0525 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,9)],[0,1,2,4,5,6,7],84344832⟩

theorem verified0031_0525 : state0031_0525.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0525 (by kernel_check_true)

def state0031_0526 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,9)],[0,1,2,4,5,6,7],83976192⟩

theorem verified0031_0526 : state0031_0526.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0526 (by kernel_check_true)

def state0031_0527 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,9)],[0,1,2,4,5,6,7],83976192⟩

theorem verified0031_0527 : state0031_0527.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0527 (by kernel_check_true)

def state0031_0528 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,5)],[0,1,2,4,5,6,7],82010112⟩

theorem verified0031_0528 : state0031_0528.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0528 (by kernel_check_true)

def state0031_0529 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,6)],[0,1,2,4,5,6,7],82010112⟩

theorem verified0031_0529 : state0031_0529.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0529 (by kernel_check_true)

def state0031_0530 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,7)],[0,1,2,4,5,6,7],82010112⟩

theorem verified0031_0530 : state0031_0530.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0530 (by kernel_check_true)

def state0031_0531 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,5)],[0,1,2,4,5,6,7],81272832⟩

theorem verified0031_0531 : state0031_0531.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0531 (by kernel_check_true)

def state0031_0532 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,6)],[0,1,2,4,5,6,7],81272832⟩

theorem verified0031_0532 : state0031_0532.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0532 (by kernel_check_true)

def state0031_0533 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,2)],[0,1,2,4,5,6,7],81027072⟩

theorem verified0031_0533 : state0031_0533.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0533 (by kernel_check_true)

def state0031_0534 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,6)],[0,1,2,4,5,6,7],77586432⟩

theorem verified0031_0534 : state0031_0534.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0534 (by kernel_check_true)

def state0031_0535 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,5)],[0,1,2,4,5,6,7],77586432⟩

theorem verified0031_0535 : state0031_0535.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0535 (by kernel_check_true)

def state0031_0536 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,5)],[0,1,2,4,5,6,7],77586432⟩

theorem verified0031_0536 : state0031_0536.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0536 (by kernel_check_true)

def state0031_0537 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,6)],[0,1,2,4,5,6,7],77586432⟩

theorem verified0031_0537 : state0031_0537.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0537 (by kernel_check_true)

def state0031_0538 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,7)],[0,1,2,4,5,6,7],81272832⟩

theorem verified0031_0538 : state0031_0538.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0538 (by kernel_check_true)

def state0031_0539 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,10)],[0,1,2,4,5,6,7],81088512⟩

theorem verified0031_0539 : state0031_0539.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0539 (by kernel_check_true)

def state0031_0540 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,10)],[0,1,2,4,5,6,7],81088512⟩

theorem verified0031_0540 : state0031_0540.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0540 (by kernel_check_true)

def state0031_0541 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,9)],[0,1,2,4,5,6,7],84344832⟩

theorem verified0031_0541 : state0031_0541.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0541 (by kernel_check_true)

def state0031_0542 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,9)],[0,1,2,4,5,6,7],84344832⟩

theorem verified0031_0542 : state0031_0542.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0542 (by kernel_check_true)

def state0031_0543 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,2)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0031_0543 : state0031_0543.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0543 (by kernel_check_true)

def state0031_0544 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,2)],[0,1,2,4,5,6,7],83607552⟩

theorem verified0031_0544 : state0031_0544.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0544 (by kernel_check_true)

def state0031_0545 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,5)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0031_0545 : state0031_0545.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0545 (by kernel_check_true)

def state0031_0546 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,6)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0031_0546 : state0031_0546.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0546 (by kernel_check_true)

def state0031_0547 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,5)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0031_0547 : state0031_0547.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0547 (by kernel_check_true)

def state0031_0548 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,7)],[0,1,2,4,5,6,7],83484672⟩

theorem verified0031_0548 : state0031_0548.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0031 ranks0031 rack0031_ok state0031_0548 (by kernel_check_true)

def state0031_0549 : PriceSearch.SearchPosition := ledger0031.rootPosition

private def saved0031_0549 : PriceSearch.Saved ledger0031 ranks0031 :=
  PriceSearch.Saved.insert state0031_0470 verified0031_0470 (
    PriceSearch.Saved.insert state0031_0471 verified0031_0471 (
    PriceSearch.Saved.insert state0031_0472 verified0031_0472 (
    PriceSearch.Saved.insert state0031_0473 verified0031_0473 (
    PriceSearch.Saved.insert state0031_0474 verified0031_0474 (
    PriceSearch.Saved.insert state0031_0475 verified0031_0475 (
    PriceSearch.Saved.insert state0031_0476 verified0031_0476 (
    PriceSearch.Saved.insert state0031_0477 verified0031_0477 (
    PriceSearch.Saved.insert state0031_0478 verified0031_0478 (
    PriceSearch.Saved.insert state0031_0479 verified0031_0479 (
    PriceSearch.Saved.insert state0031_0480 verified0031_0480 (
    PriceSearch.Saved.insert state0031_0481 verified0031_0481 (
    PriceSearch.Saved.insert state0031_0482 verified0031_0482 (
    PriceSearch.Saved.insert state0031_0483 verified0031_0483 (
    PriceSearch.Saved.insert state0031_0484 verified0031_0484 (
    PriceSearch.Saved.insert state0031_0485 verified0031_0485 (
    PriceSearch.Saved.insert state0031_0486 verified0031_0486 (
    PriceSearch.Saved.insert state0031_0487 verified0031_0487 (
    PriceSearch.Saved.insert state0031_0488 verified0031_0488 (
    PriceSearch.Saved.insert state0031_0489 verified0031_0489 (
    PriceSearch.Saved.insert state0031_0490 verified0031_0490 (
    PriceSearch.Saved.insert state0031_0491 verified0031_0491 (
    PriceSearch.Saved.insert state0031_0492 verified0031_0492 (
    PriceSearch.Saved.insert state0031_0493 verified0031_0493 (
    PriceSearch.Saved.insert state0031_0494 verified0031_0494 (
    PriceSearch.Saved.insert state0031_0495 verified0031_0495 (
    PriceSearch.Saved.insert state0031_0496 verified0031_0496 (
    PriceSearch.Saved.insert state0031_0497 verified0031_0497 (
    PriceSearch.Saved.insert state0031_0498 verified0031_0498 (
    PriceSearch.Saved.insert state0031_0499 verified0031_0499 (
    PriceSearch.Saved.insert state0031_0500 verified0031_0500 (
    PriceSearch.Saved.insert state0031_0501 verified0031_0501 (
    PriceSearch.Saved.insert state0031_0502 verified0031_0502 (
    PriceSearch.Saved.insert state0031_0503 verified0031_0503 (
    PriceSearch.Saved.insert state0031_0504 verified0031_0504 (
    PriceSearch.Saved.insert state0031_0505 verified0031_0505 (
    PriceSearch.Saved.insert state0031_0506 verified0031_0506 (
    PriceSearch.Saved.insert state0031_0507 verified0031_0507 (
    PriceSearch.Saved.insert state0031_0508 verified0031_0508 (
    PriceSearch.Saved.insert state0031_0509 verified0031_0509 (
    PriceSearch.Saved.insert state0031_0510 verified0031_0510 (
    PriceSearch.Saved.insert state0031_0511 verified0031_0511 (
    PriceSearch.Saved.insert state0031_0512 verified0031_0512 (
    PriceSearch.Saved.insert state0031_0513 verified0031_0513 (
    PriceSearch.Saved.insert state0031_0514 verified0031_0514 (
    PriceSearch.Saved.insert state0031_0515 verified0031_0515 (
    PriceSearch.Saved.insert state0031_0516 verified0031_0516 (
    PriceSearch.Saved.insert state0031_0517 verified0031_0517 (
    PriceSearch.Saved.insert state0031_0518 verified0031_0518 (
    PriceSearch.Saved.insert state0031_0519 verified0031_0519 (
    PriceSearch.Saved.insert state0031_0520 verified0031_0520 (
    PriceSearch.Saved.insert state0031_0521 verified0031_0521 (
    PriceSearch.Saved.insert state0031_0522 verified0031_0522 (
    PriceSearch.Saved.insert state0031_0523 verified0031_0523 (
    PriceSearch.Saved.insert state0031_0524 verified0031_0524 (
    PriceSearch.Saved.insert state0031_0525 verified0031_0525 (
    PriceSearch.Saved.insert state0031_0526 verified0031_0526 (
    PriceSearch.Saved.insert state0031_0527 verified0031_0527 (
    PriceSearch.Saved.insert state0031_0528 verified0031_0528 (
    PriceSearch.Saved.insert state0031_0529 verified0031_0529 (
    PriceSearch.Saved.insert state0031_0530 verified0031_0530 (
    PriceSearch.Saved.insert state0031_0531 verified0031_0531 (
    PriceSearch.Saved.insert state0031_0532 verified0031_0532 (
    PriceSearch.Saved.insert state0031_0533 verified0031_0533 (
    PriceSearch.Saved.insert state0031_0534 verified0031_0534 (
    PriceSearch.Saved.insert state0031_0535 verified0031_0535 (
    PriceSearch.Saved.insert state0031_0536 verified0031_0536 (
    PriceSearch.Saved.insert state0031_0537 verified0031_0537 (
    PriceSearch.Saved.insert state0031_0538 verified0031_0538 (
    PriceSearch.Saved.insert state0031_0539 verified0031_0539 (
    PriceSearch.Saved.insert state0031_0540 verified0031_0540 (
    PriceSearch.Saved.insert state0031_0541 verified0031_0541 (
    PriceSearch.Saved.insert state0031_0542 verified0031_0542 (
    PriceSearch.Saved.insert state0031_0543 verified0031_0543 (
    PriceSearch.Saved.insert state0031_0544 verified0031_0544 (
    PriceSearch.Saved.insert state0031_0545 verified0031_0545 (
    PriceSearch.Saved.insert state0031_0546 verified0031_0546 (
    PriceSearch.Saved.insert state0031_0547 verified0031_0547 (
    PriceSearch.Saved.insert state0031_0548 verified0031_0548 (
    PriceSearch.Saved.empty ledger0031 ranks0031)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0031_0549 : state0031_0549.Tested ledger0031 ranks0031 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0031_ok saved0031_0549 state0031_0549 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
