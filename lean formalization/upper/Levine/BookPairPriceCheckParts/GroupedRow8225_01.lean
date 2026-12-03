import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8225_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0448 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,2),(3,0,1)],[0,4,5,6,7],585695232⟩

theorem verified8225_0448 : state8225_0448.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0448 (by kernel_check_true)

def state8225_0449 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,2),(3,0,6)],[0,4,5,6,7],587661312⟩

theorem verified8225_0449 : state8225_0449.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0449 (by kernel_check_true)

def state8225_0450 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,4),(3,0,2)],[0,4,5,6,7],635338752⟩

theorem verified8225_0450 : state8225_0450.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0450 (by kernel_check_true)

def state8225_0451 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,4),(3,0,1)],[0,4,5,6,7],604864512⟩

theorem verified8225_0451 : state8225_0451.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0451 (by kernel_check_true)

def state8225_0452 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,1,4),(3,0,10)],[0,4,5,6,7],584712192⟩

theorem verified8225_0452 : state8225_0452.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0452 (by kernel_check_true)

def state8225_0453 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,5),(3,0,2)],[0,4,5,6,7],638779392⟩

theorem verified8225_0453 : state8225_0453.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0453 (by kernel_check_true)

def state8225_0454 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,5),(3,0,8)],[0,4,5,6,7],598376448⟩

theorem verified8225_0454 : state8225_0454.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0454 (by kernel_check_true)

def state8225_0455 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,5),(3,0,1)],[0,4,5,6,7],591101952⟩

theorem verified8225_0455 : state8225_0455.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0455 (by kernel_check_true)

def state8225_0456 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,5),(3,0,6)],[0,4,5,6,7],594444288⟩

theorem verified8225_0456 : state8225_0456.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0456 (by kernel_check_true)

def state8225_0457 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,6),(3,0,2)],[0,4,5,6,7],629440512⟩

theorem verified8225_0457 : state8225_0457.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0457 (by kernel_check_true)

def state8225_0458 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,1,6),(3,0,10)],[0,4,5,6,7],579796992⟩

theorem verified8225_0458 : state8225_0458.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0458 (by kernel_check_true)

def state8225_0459 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,6),(3,0,8)],[0,4,5,6,7],583237632⟩

theorem verified8225_0459 : state8225_0459.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0459 (by kernel_check_true)

def state8225_0460 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,7),(3,0,2)],[0,4,5,6,7],638779392⟩

theorem verified8225_0460 : state8225_0460.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0460 (by kernel_check_true)

def state8225_0461 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,7),(3,0,1)],[0,4,5,6,7],591101952⟩

theorem verified8225_0461 : state8225_0461.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0461 (by kernel_check_true)

def state8225_0462 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,7),(3,0,8)],[0,4,5,6,7],594444288⟩

theorem verified8225_0462 : state8225_0462.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0462 (by kernel_check_true)

def state8225_0463 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,1,7),(3,0,10)],[0,4,5,6,7],590856192⟩

theorem verified8225_0463 : state8225_0463.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0463 (by kernel_check_true)

def state8225_0464 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,8),(3,0,2)],[0,4,5,6,7],629440512⟩

theorem verified8225_0464 : state8225_0464.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0464 (by kernel_check_true)

def state8225_0465 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,1,8),(3,0,10)],[0,4,5,6,7],579796992⟩

theorem verified8225_0465 : state8225_0465.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0465 (by kernel_check_true)

def state8225_0466 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,8),(3,0,6)],[0,4,5,6,7],583237632⟩

theorem verified8225_0466 : state8225_0466.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0466 (by kernel_check_true)

def state8225_0467 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,5)],[0,3,4,5,6,7],414646272⟩

private def saved8225_0467 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0453 verified8225_0453 (
    PriceSearch.Saved.insert state8225_0454 verified8225_0454 (
    PriceSearch.Saved.insert state8225_0455 verified8225_0455 (
    PriceSearch.Saved.insert state8225_0456 verified8225_0456 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_0467 : state8225_0467.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0467 state8225_0467 (by kernel_check_true)

def state8225_0468 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,4)],[0,3,4,5,6,7],412188672⟩

private def saved8225_0468 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0450 verified8225_0450 (
    PriceSearch.Saved.insert state8225_0451 verified8225_0451 (
    PriceSearch.Saved.insert state8225_0452 verified8225_0452 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))

theorem verified8225_0468 : state8225_0468.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0468 state8225_0468 (by kernel_check_true)

def state8225_0469 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,7)],[0,3,4,5,6,7],414646272⟩

private def saved8225_0469 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0460 verified8225_0460 (
    PriceSearch.Saved.insert state8225_0461 verified8225_0461 (
    PriceSearch.Saved.insert state8225_0462 verified8225_0462 (
    PriceSearch.Saved.insert state8225_0463 verified8225_0463 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_0469 : state8225_0469.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0469 state8225_0469 (by kernel_check_true)

def state8225_0470 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,8)],[0,3,4,5,6,7],407273472⟩

private def saved8225_0470 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0464 verified8225_0464 (
    PriceSearch.Saved.insert state8225_0465 verified8225_0465 (
    PriceSearch.Saved.insert state8225_0466 verified8225_0466 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))

theorem verified8225_0470 : state8225_0470.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0470 state8225_0470 (by kernel_check_true)

def state8225_0471 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,1,10)],[0,3,4,5,6,7],415137792⟩

private def saved8225_0471 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0436 verified8225_0436 (
    PriceSearch.Saved.insert state8225_0437 verified8225_0437 (
    PriceSearch.Saved.insert state8225_0438 verified8225_0438 (
    PriceSearch.Saved.insert state8225_0439 verified8225_0439 (
    PriceSearch.Saved.insert state8225_0440 verified8225_0440 (
    PriceSearch.Saved.insert state8225_0441 verified8225_0441 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))

theorem verified8225_0471 : state8225_0471.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0471 state8225_0471 (by kernel_check_true)

def state8225_0472 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,6)],[0,3,4,5,6,7],407273472⟩

private def saved8225_0472 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0457 verified8225_0457 (
    PriceSearch.Saved.insert state8225_0458 verified8225_0458 (
    PriceSearch.Saved.insert state8225_0459 verified8225_0459 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))

theorem verified8225_0472 : state8225_0472.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0472 state8225_0472 (by kernel_check_true)

def state8225_0473 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,3)],[0,3,4,5,6,7],465764352⟩

private def saved8225_0473 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0415 verified8225_0415 (
    PriceSearch.Saved.insert state8225_0416 verified8225_0416 (
    PriceSearch.Saved.insert state8225_0417 verified8225_0417 (
    PriceSearch.Saved.insert state8225_0418 verified8225_0418 (
    PriceSearch.Saved.insert state8225_0419 verified8225_0419 (
    PriceSearch.Saved.insert state8225_0420 verified8225_0420 (
    PriceSearch.Saved.insert state8225_0421 verified8225_0421 (
    PriceSearch.Saved.insert state8225_0422 verified8225_0422 (
    PriceSearch.Saved.insert state8225_0423 verified8225_0423 (
    PriceSearch.Saved.insert state8225_0424 verified8225_0424 (
    PriceSearch.Saved.insert state8225_0425 verified8225_0425 (
    PriceSearch.Saved.insert state8225_0426 verified8225_0426 (
    PriceSearch.Saved.insert state8225_0427 verified8225_0427 (
    PriceSearch.Saved.insert state8225_0428 verified8225_0428 (
    PriceSearch.Saved.insert state8225_0429 verified8225_0429 (
    PriceSearch.Saved.insert state8225_0430 verified8225_0430 (
    PriceSearch.Saved.insert state8225_0431 verified8225_0431 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))))))

theorem verified8225_0473 : state8225_0473.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0473 state8225_0473 (by kernel_check_true)

def state8225_0474 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,0)],[0,3,4,5,6,7],412188672⟩

private def saved8225_0474 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0442 verified8225_0442 (
    PriceSearch.Saved.insert state8225_0443 verified8225_0443 (
    PriceSearch.Saved.insert state8225_0444 verified8225_0444 (
    PriceSearch.Saved.insert state8225_0445 verified8225_0445 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_0474 : state8225_0474.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0474 state8225_0474 (by kernel_check_true)

def state8225_0475 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,2)],[0,3,4,5,6,7],409731072⟩

private def saved8225_0475 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0446 verified8225_0446 (
    PriceSearch.Saved.insert state8225_0447 verified8225_0447 (
    PriceSearch.Saved.insert state8225_0448 verified8225_0448 (
    PriceSearch.Saved.insert state8225_0449 verified8225_0449 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_0475 : state8225_0475.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0475 state8225_0475 (by kernel_check_true)

def state8225_0476 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,9)],[0,3,4,5,6,7],412188672⟩

private def saved8225_0476 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0432 verified8225_0432 (
    PriceSearch.Saved.insert state8225_0433 verified8225_0433 (
    PriceSearch.Saved.insert state8225_0434 verified8225_0434 (
    PriceSearch.Saved.insert state8225_0435 verified8225_0435 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_0476 : state8225_0476.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0476 state8225_0476 (by kernel_check_true)

def state8225_0477 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,3)],[0,3,4,5,6,7],361316352⟩

theorem verified8225_0477 : state8225_0477.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0477 (by kernel_check_true)

def state8225_0478 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,3)],[0,3,4,5,6,7],357629952⟩

theorem verified8225_0478 : state8225_0478.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0478 (by kernel_check_true)

def state8225_0479 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,2,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_0479 : state8225_0479.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0479 (by kernel_check_true)

def state8225_0480 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,5,3)],[0,3,4,5,6,7],354189312⟩

theorem verified8225_0480 : state8225_0480.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0480 (by kernel_check_true)

def state8225_0481 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,7,3)],[0,3,4,5,6,7],354189312⟩

theorem verified8225_0481 : state8225_0481.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0481 (by kernel_check_true)

def state8225_0482 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,4,3)],[0,3,4,5,6,7],357138432⟩

theorem verified8225_0482 : state8225_0482.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0482 (by kernel_check_true)

def state8225_0483 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,6,3)],[0,3,4,5,6,7],355172352⟩

theorem verified8225_0483 : state8225_0483.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0483 (by kernel_check_true)

def state8225_0484 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,8,3)],[0,3,4,5,6,7],355172352⟩

theorem verified8225_0484 : state8225_0484.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0484 (by kernel_check_true)

def state8225_0485 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,0,3)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_0485 : state8225_0485.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0485 (by kernel_check_true)

def state8225_0486 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,2)],[0,3,4,5,6,7],304054272⟩

theorem verified8225_0486 : state8225_0486.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0486 (by kernel_check_true)

def state8225_0487 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,4)],[0,3,4,5,6,7],297910272⟩

theorem verified8225_0487 : state8225_0487.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0487 (by kernel_check_true)

def state8225_0488 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,9),(2,10,11)],[0,3,4,5,6,7],299261952⟩

theorem verified8225_0488 : state8225_0488.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0488 (by kernel_check_true)

def state8225_0489 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,2,9)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0489 : state8225_0489.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0489 (by kernel_check_true)

def state8225_0490 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,6,5)],[0,3,4,5,6,7],299139072⟩

theorem verified8225_0490 : state8225_0490.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0490 (by kernel_check_true)

def state8225_0491 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,8,7)],[0,3,4,5,6,7],299139072⟩

theorem verified8225_0491 : state8225_0491.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0491 (by kernel_check_true)

def state8225_0492 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,2,4)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0492 : state8225_0492.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0492 (by kernel_check_true)

def state8225_0493 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,5,7)],[0,3,4,5,6,7],302088192⟩

theorem verified8225_0493 : state8225_0493.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0493 (by kernel_check_true)

def state8225_0494 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,5,10)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0494 : state8225_0494.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0494 (by kernel_check_true)

def state8225_0495 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,7,5)],[0,3,4,5,6,7],302088192⟩

theorem verified8225_0495 : state8225_0495.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0495 (by kernel_check_true)

def state8225_0496 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,7,10)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0496 : state8225_0496.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0496 (by kernel_check_true)

def state8225_0497 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,2)],[0,3,4,5,6,7],302088192⟩

theorem verified8225_0497 : state8225_0497.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0497 (by kernel_check_true)

def state8225_0498 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,6)],[0,3,4,5,6,7],298893312⟩

theorem verified8225_0498 : state8225_0498.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0498 (by kernel_check_true)

def state8225_0499 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,8)],[0,3,4,5,6,7],298893312⟩

theorem verified8225_0499 : state8225_0499.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0499 (by kernel_check_true)

def state8225_0500 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,0)],[0,3,4,5,6,7],298893312⟩

theorem verified8225_0500 : state8225_0500.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0500 (by kernel_check_true)

def state8225_0501 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,9,10)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0501 : state8225_0501.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0501 (by kernel_check_true)

def state8225_0502 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,9)],[0,3,4,5,6,7],299876352⟩

theorem verified8225_0502 : state8225_0502.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0502 (by kernel_check_true)

def state8225_0503 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,0,10)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0503 : state8225_0503.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0503 (by kernel_check_true)

def state8225_0504 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,2,10)],[0,3,4,5,6,7],296435712⟩

theorem verified8225_0504 : state8225_0504.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0504 (by kernel_check_true)

def state8225_0505 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,4,10)],[0,3,4,5,6,7],300613632⟩

theorem verified8225_0505 : state8225_0505.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0505 (by kernel_check_true)

def state8225_0506 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,6,10)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0506 : state8225_0506.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0506 (by kernel_check_true)

def state8225_0507 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,8,10)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0507 : state8225_0507.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0507 (by kernel_check_true)

def state8225_0508 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,5)],[0,3,4,5,6,7],300859392⟩

theorem verified8225_0508 : state8225_0508.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0508 (by kernel_check_true)

def state8225_0509 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,7)],[0,3,4,5,6,7],300859392⟩

theorem verified8225_0509 : state8225_0509.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0509 (by kernel_check_true)

def state8225_0510 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,6,4)],[0,3,4,5,6,7],297172992⟩

theorem verified8225_0510 : state8225_0510.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0510 (by kernel_check_true)

def state8225_0511 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,8,4)],[0,3,4,5,6,7],297172992⟩

theorem verified8225_0511 : state8225_0511.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0512 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,4,2)],[0,3,4,5,6,7],304545792⟩

theorem verified8225_0512 : state8225_0512.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0512 (by kernel_check_true)

def state8225_0513 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,5,2)],[0,3,4,5,6,7],297172992⟩

theorem verified8225_0513 : state8225_0513.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0513 (by kernel_check_true)

def state8225_0514 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,5,4)],[0,3,4,5,6,7],294223872⟩

theorem verified8225_0514 : state8225_0514.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0514 (by kernel_check_true)

def state8225_0515 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,5,6)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_0515 : state8225_0515.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0515 (by kernel_check_true)

def state8225_0516 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,5,8)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0516 : state8225_0516.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0516 (by kernel_check_true)

def state8225_0517 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,5,9)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0517 : state8225_0517.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0517 (by kernel_check_true)

def state8225_0518 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,6,8)],[0,3,4,5,6,7],302088192⟩

theorem verified8225_0518 : state8225_0518.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0518 (by kernel_check_true)

def state8225_0519 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,7,2)],[0,3,4,5,6,7],297172992⟩

theorem verified8225_0519 : state8225_0519.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0519 (by kernel_check_true)

def state8225_0520 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,7,4)],[0,3,4,5,6,7],294223872⟩

theorem verified8225_0520 : state8225_0520.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0520 (by kernel_check_true)

def state8225_0521 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,7,6)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0521 : state8225_0521.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0521 (by kernel_check_true)

def state8225_0522 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,7,8)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_0522 : state8225_0522.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0522 (by kernel_check_true)

def state8225_0523 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,7,9)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0523 : state8225_0523.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0523 (by kernel_check_true)

def state8225_0524 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,8,6)],[0,3,4,5,6,7],302088192⟩

theorem verified8225_0524 : state8225_0524.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0524 (by kernel_check_true)

def state8225_0525 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,4)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0525 : state8225_0525.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0525 (by kernel_check_true)

def state8225_0526 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,6)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0526 : state8225_0526.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0526 (by kernel_check_true)

def state8225_0527 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,8)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0527 : state8225_0527.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0527 (by kernel_check_true)

def state8225_0528 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,0)],[0,3,4,5,6,7],293240832⟩

theorem verified8225_0528 : state8225_0528.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0528 (by kernel_check_true)

def state8225_0529 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,0,9)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_0529 : state8225_0529.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0529 (by kernel_check_true)

def state8225_0530 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,4,9)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0530 : state8225_0530.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0530 (by kernel_check_true)

def state8225_0531 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,6,9)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0531 : state8225_0531.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0531 (by kernel_check_true)

def state8225_0532 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,8,9)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0532 : state8225_0532.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0532 (by kernel_check_true)

def state8225_0533 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,5)],[0,3,4,5,6,7],300613632⟩

theorem verified8225_0533 : state8225_0533.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0533 (by kernel_check_true)

def state8225_0534 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,7)],[0,3,4,5,6,7],300613632⟩

theorem verified8225_0534 : state8225_0534.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0534 (by kernel_check_true)

def state8225_0535 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,0,2)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0535 : state8225_0535.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0535 (by kernel_check_true)

def state8225_0536 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,0,4)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0536 : state8225_0536.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0536 (by kernel_check_true)

def state8225_0537 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,0,6)],[0,3,4,5,6,7],297172992⟩

theorem verified8225_0537 : state8225_0537.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0537 (by kernel_check_true)

def state8225_0538 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,0,8)],[0,3,4,5,6,7],297172992⟩

theorem verified8225_0538 : state8225_0538.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0538 (by kernel_check_true)

def state8225_0539 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,2,6)],[0,3,4,5,6,7],292257792⟩

theorem verified8225_0539 : state8225_0539.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0539 (by kernel_check_true)

def state8225_0540 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,2,8)],[0,3,4,5,6,7],292257792⟩

theorem verified8225_0540 : state8225_0540.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0540 (by kernel_check_true)

def state8225_0541 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,4,6)],[0,3,4,5,6,7],299139072⟩

theorem verified8225_0541 : state8225_0541.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0541 (by kernel_check_true)

def state8225_0542 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,4,8)],[0,3,4,5,6,7],299139072⟩

theorem verified8225_0542 : state8225_0542.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0542 (by kernel_check_true)

def state8225_0543 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,6,2)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0543 : state8225_0543.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0543 (by kernel_check_true)

def state8225_0544 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,8,2)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0544 : state8225_0544.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0544 (by kernel_check_true)

def state8225_0545 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,1,3),(3,0,2),(4,1,5)],[0,5,6,7],902234112⟩

theorem verified8225_0545 : state8225_0545.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0545 (by kernel_check_true)

def state8225_0546 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,1,3),(3,0,2),(4,1,8)],[0,5,6,7],860946432⟩

theorem verified8225_0546 : state8225_0546.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0546 (by kernel_check_true)

def state8225_0547 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(2,1,3),(3,0,2),(4,1,9)],[0,5,6,7],851116032⟩

theorem verified8225_0547 : state8225_0547.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0547 (by kernel_check_true)

def state8225_0548 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,1,3),(3,0,2),(4,1,3)],[0,5,6,7],844234752⟩

theorem verified8225_0548 : state8225_0548.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0548 (by kernel_check_true)

def state8225_0549 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(2,1,3),(3,0,2),(4,1,6)],[0,5,6,7],848166912⟩

theorem verified8225_0549 : state8225_0549.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0549 (by kernel_check_true)

def state8225_0550 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,0,2)],[0,4,5,6,7],678100992⟩

private def saved8225_0550 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0545 verified8225_0545 (
    PriceSearch.Saved.insert state8225_0546 verified8225_0546 (
    PriceSearch.Saved.insert state8225_0547 verified8225_0547 (
    PriceSearch.Saved.insert state8225_0548 verified8225_0548 (
    PriceSearch.Saved.insert state8225_0549 verified8225_0549 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))

theorem verified8225_0550 : state8225_0550.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0550 state8225_0550 (by kernel_check_true)

def state8225_0551 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,0,3)],[0,4,5,6,7],654508032⟩

theorem verified8225_0551 : state8225_0551.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0551 (by kernel_check_true)

def state8225_0552 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,3),(3,0,9)],[0,4,5,6,7],635338752⟩

theorem verified8225_0552 : state8225_0552.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0552 (by kernel_check_true)

def state8225_0553 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,0,8)],[0,4,5,6,7],637796352⟩

theorem verified8225_0553 : state8225_0553.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0553 (by kernel_check_true)

def state8225_0554 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,0,5)],[0,4,5,6,7],622067712⟩

theorem verified8225_0554 : state8225_0554.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0554 (by kernel_check_true)

def state8225_0555 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,0,7)],[0,4,5,6,7],622067712⟩

theorem verified8225_0555 : state8225_0555.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0555 (by kernel_check_true)

def state8225_0556 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,0,1)],[0,4,5,6,7],617152512⟩

theorem verified8225_0556 : state8225_0556.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0556 (by kernel_check_true)

def state8225_0557 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,0,6)],[0,4,5,6,7],637796352⟩

theorem verified8225_0557 : state8225_0557.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0557 (by kernel_check_true)

def state8225_0558 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,0,4)],[0,4,5,6,7],616169472⟩

theorem verified8225_0558 : state8225_0558.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0558 (by kernel_check_true)

def state8225_0559 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,3),(3,9,2)],[0,4,5,6,7],582746112⟩

theorem verified8225_0559 : state8225_0559.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0559 (by kernel_check_true)

def state8225_0560 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,4,2)],[0,4,5,6,7],587661312⟩

theorem verified8225_0560 : state8225_0560.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0560 (by kernel_check_true)

def state8225_0561 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,6,2)],[0,4,5,6,7],571932672⟩

theorem verified8225_0561 : state8225_0561.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0561 (by kernel_check_true)

def state8225_0562 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,3),(3,8,2)],[0,4,5,6,7],571932672⟩

theorem verified8225_0562 : state8225_0562.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0562 (by kernel_check_true)

def state8225_0563 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,9),(3,0,2)],[0,4,5,6,7],635338752⟩

theorem verified8225_0563 : state8225_0563.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0563 (by kernel_check_true)

def state8225_0564 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,9),(3,0,3)],[0,4,5,6,7],604864512⟩

theorem verified8225_0564 : state8225_0564.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0564 (by kernel_check_true)

def state8225_0565 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,9),(3,0,8)],[0,4,5,6,7],591101952⟩

theorem verified8225_0565 : state8225_0565.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0565 (by kernel_check_true)

def state8225_0566 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,9),(3,0,6)],[0,4,5,6,7],591101952⟩

theorem verified8225_0566 : state8225_0566.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0566 (by kernel_check_true)

def state8225_0567 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,0),(3,0,2)],[0,4,5,6,7],617152512⟩

theorem verified8225_0567 : state8225_0567.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0567 (by kernel_check_true)

def state8225_0568 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,2),(3,0,2)],[0,4,5,6,7],654508032⟩

theorem verified8225_0568 : state8225_0568.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0568 (by kernel_check_true)

def state8225_0569 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,2),(3,0,3)],[0,4,5,6,7],615088128⟩

theorem verified8225_0569 : state8225_0569.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0569 (by kernel_check_true)

def state8225_0570 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,2),(3,0,8)],[0,4,5,6,7],606339072⟩

theorem verified8225_0570 : state8225_0570.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0570 (by kernel_check_true)

def state8225_0571 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,2),(3,0,9)],[0,4,5,6,7],604864512⟩

theorem verified8225_0571 : state8225_0571.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0571 (by kernel_check_true)

def state8225_0572 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,2),(3,0,6)],[0,4,5,6,7],606339072⟩

theorem verified8225_0572 : state8225_0572.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0572 (by kernel_check_true)

def state8225_0573 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,4),(3,0,2)],[0,4,5,6,7],637796352⟩

theorem verified8225_0573 : state8225_0573.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0573 (by kernel_check_true)

def state8225_0574 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,5),(3,0,2)],[0,4,5,6,7],637796352⟩

theorem verified8225_0574 : state8225_0574.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0574 (by kernel_check_true)

def state8225_0575 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,5),(3,0,3)],[0,4,5,6,7],606339072⟩

theorem verified8225_0575 : state8225_0575.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0575 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0576 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,6),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0576 : state8225_0576.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0576 (by kernel_check_true)

def state8225_0577 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,7),(3,0,2)],[0,4,5,6,7],637796352⟩

theorem verified8225_0577 : state8225_0577.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0577 (by kernel_check_true)

def state8225_0578 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(2,1,7),(3,0,9)],[0,4,5,6,7],591101952⟩

theorem verified8225_0578 : state8225_0578.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0578 (by kernel_check_true)

def state8225_0579 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(2,1,8),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0579 : state8225_0579.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0579 (by kernel_check_true)

def state8225_0580 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,2)],[0,3,4,5,6,7],422510592⟩

private def saved8225_0580 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0568 verified8225_0568 (
    PriceSearch.Saved.insert state8225_0569 verified8225_0569 (
    PriceSearch.Saved.insert state8225_0570 verified8225_0570 (
    PriceSearch.Saved.insert state8225_0571 verified8225_0571 (
    PriceSearch.Saved.insert state8225_0572 verified8225_0572 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))

theorem verified8225_0580 : state8225_0580.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0580 state8225_0580 (by kernel_check_true)

def state8225_0581 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,5)],[0,3,4,5,6,7],413663232⟩

private def saved8225_0581 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0574 verified8225_0574 (
    PriceSearch.Saved.insert state8225_0575 verified8225_0575 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0581 : state8225_0581.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0581 state8225_0581 (by kernel_check_true)

def state8225_0582 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,1,9)],[0,3,4,5,6,7],412188672⟩

private def saved8225_0582 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0563 verified8225_0563 (
    PriceSearch.Saved.insert state8225_0564 verified8225_0564 (
    PriceSearch.Saved.insert state8225_0565 verified8225_0565 (
    PriceSearch.Saved.insert state8225_0566 verified8225_0566 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_0582 : state8225_0582.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0582 state8225_0582 (by kernel_check_true)

def state8225_0583 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,4)],[0,3,4,5,6,7],405798912⟩

private def saved8225_0583 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0573 verified8225_0573 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0583 : state8225_0583.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0583 state8225_0583 (by kernel_check_true)

def state8225_0584 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,3)],[0,3,4,5,6,7],459866112⟩

private def saved8225_0584 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0550 verified8225_0550 (
    PriceSearch.Saved.insert state8225_0551 verified8225_0551 (
    PriceSearch.Saved.insert state8225_0552 verified8225_0552 (
    PriceSearch.Saved.insert state8225_0553 verified8225_0553 (
    PriceSearch.Saved.insert state8225_0554 verified8225_0554 (
    PriceSearch.Saved.insert state8225_0555 verified8225_0555 (
    PriceSearch.Saved.insert state8225_0556 verified8225_0556 (
    PriceSearch.Saved.insert state8225_0557 verified8225_0557 (
    PriceSearch.Saved.insert state8225_0558 verified8225_0558 (
    PriceSearch.Saved.insert state8225_0559 verified8225_0559 (
    PriceSearch.Saved.insert state8225_0560 verified8225_0560 (
    PriceSearch.Saved.insert state8225_0561 verified8225_0561 (
    PriceSearch.Saved.insert state8225_0562 verified8225_0562 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))))

theorem verified8225_0584 : state8225_0584.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0584 state8225_0584 (by kernel_check_true)

def state8225_0585 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,7)],[0,3,4,5,6,7],413663232⟩

private def saved8225_0585 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0577 verified8225_0577 (
    PriceSearch.Saved.insert state8225_0578 verified8225_0578 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0585 : state8225_0585.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0585 state8225_0585 (by kernel_check_true)

def state8225_0586 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,6)],[0,3,4,5,6,7],398917632⟩

private def saved8225_0586 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0576 verified8225_0576 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0586 : state8225_0586.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0586 state8225_0586 (by kernel_check_true)

def state8225_0587 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,8)],[0,3,4,5,6,7],398917632⟩

private def saved8225_0587 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0579 verified8225_0579 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0587 : state8225_0587.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0587 state8225_0587 (by kernel_check_true)

def state8225_0588 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,1,0)],[0,3,4,5,6,7],402849792⟩

private def saved8225_0588 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0567 verified8225_0567 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0588 : state8225_0588.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0588 state8225_0588 (by kernel_check_true)

def state8225_0589 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,3)],[0,3,4,5,6,7],359104512⟩

theorem verified8225_0589 : state8225_0589.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0589 (by kernel_check_true)

def state8225_0590 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,3)],[0,3,4,5,6,7],352714752⟩

theorem verified8225_0590 : state8225_0590.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0590 (by kernel_check_true)

def state8225_0591 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,3)],[0,3,4,5,6,7],352714752⟩

theorem verified8225_0591 : state8225_0591.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0591 (by kernel_check_true)

def state8225_0592 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,3)],[0,3,4,5,6,7],349765632⟩

theorem verified8225_0592 : state8225_0592.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0592 (by kernel_check_true)

def state8225_0593 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,3)],[0,3,4,5,6,7],349765632⟩

theorem verified8225_0593 : state8225_0593.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0593 (by kernel_check_true)

def state8225_0594 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_0594 : state8225_0594.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0594 (by kernel_check_true)

def state8225_0595 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,2,3)],[0,3,4,5,6,7],345833472⟩

theorem verified8225_0595 : state8225_0595.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0595 (by kernel_check_true)

def state8225_0596 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,3)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_0596 : state8225_0596.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0596 (by kernel_check_true)

def state8225_0597 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,2)],[0,3,4,5,6,7],315359232⟩

theorem verified8225_0597 : state8225_0597.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0597 (by kernel_check_true)

def state8225_0598 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,2)],[0,3,4,5,6,7],315359232⟩

theorem verified8225_0598 : state8225_0598.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0598 (by kernel_check_true)

def state8225_0599 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,2)],[0,3,4,5,6,7],319291392⟩

theorem verified8225_0599 : state8225_0599.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0599 (by kernel_check_true)

def state8225_0600 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,2)],[0,3,4,5,6,7],312901632⟩

theorem verified8225_0600 : state8225_0600.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0600 (by kernel_check_true)

def state8225_0601 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,7)],[0,3,4,5,6,7],307494912⟩

theorem verified8225_0601 : state8225_0601.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0601 (by kernel_check_true)

def state8225_0602 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,5)],[0,3,4,5,6,7],307494912⟩

theorem verified8225_0602 : state8225_0602.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0602 (by kernel_check_true)

def state8225_0603 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(2,9,10)],[0,3,4,5,6,7],296927232⟩

theorem verified8225_0603 : state8225_0603.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0603 (by kernel_check_true)

def state8225_0604 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,0,2)],[0,3,4,5,6,7],309460992⟩

theorem verified8225_0604 : state8225_0604.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0604 (by kernel_check_true)

def state8225_0605 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,2)],[0,3,4,5,6,7],306511872⟩

theorem verified8225_0605 : state8225_0605.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0605 (by kernel_check_true)

def state8225_0606 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,2)],[0,3,4,5,6,7],306511872⟩

theorem verified8225_0606 : state8225_0606.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0606 (by kernel_check_true)

def state8225_0607 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,4)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0607 : state8225_0607.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0607 (by kernel_check_true)

def state8225_0608 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,6)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0608 : state8225_0608.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0608 (by kernel_check_true)

def state8225_0609 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,8)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0609 : state8225_0609.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0609 (by kernel_check_true)

def state8225_0610 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,0)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_0610 : state8225_0610.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0610 (by kernel_check_true)

def state8225_0611 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,0,9)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0611 : state8225_0611.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0611 (by kernel_check_true)

def state8225_0612 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,4,9)],[0,3,4,5,6,7],300122112⟩

theorem verified8225_0612 : state8225_0612.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0612 (by kernel_check_true)

def state8225_0613 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,6,9)],[0,3,4,5,6,7],301105152⟩

theorem verified8225_0613 : state8225_0613.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0613 (by kernel_check_true)

def state8225_0614 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,8,9)],[0,3,4,5,6,7],301105152⟩

theorem verified8225_0614 : state8225_0614.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0614 (by kernel_check_true)

def state8225_0615 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,5)],[0,3,4,5,6,7],300122112⟩

theorem verified8225_0615 : state8225_0615.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0615 (by kernel_check_true)

def state8225_0616 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,9,7)],[0,3,4,5,6,7],300122112⟩

theorem verified8225_0616 : state8225_0616.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0616 (by kernel_check_true)

def state8225_0617 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,5)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0617 : state8225_0617.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0617 (by kernel_check_true)

def state8225_0618 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,7)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0618 : state8225_0618.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0618 (by kernel_check_true)

def state8225_0619 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,7)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_0619 : state8225_0619.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0619 (by kernel_check_true)

def state8225_0620 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,5,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0620 : state8225_0620.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0620 (by kernel_check_true)

def state8225_0621 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,8)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_0621 : state8225_0621.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0621 (by kernel_check_true)

def state8225_0622 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,5)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_0622 : state8225_0622.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0622 (by kernel_check_true)

def state8225_0623 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,7,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0623 : state8225_0623.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0623 (by kernel_check_true)

def state8225_0624 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,6)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_0624 : state8225_0624.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0624 (by kernel_check_true)

def state8225_0625 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(2,2,9)],[0,3,4,5,6,7],280952832⟩

theorem verified8225_0625 : state8225_0625.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0625 (by kernel_check_true)

def state8225_0626 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,4)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0626 : state8225_0626.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0626 (by kernel_check_true)

def state8225_0627 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,4)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0627 : state8225_0627.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0627 (by kernel_check_true)

def state8225_0628 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,5)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0628 : state8225_0628.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0628 (by kernel_check_true)

def state8225_0629 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,4,7)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0629 : state8225_0629.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0629 (by kernel_check_true)

def state8225_0630 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,6,0)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0630 : state8225_0630.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0630 (by kernel_check_true)

def state8225_0631 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,8,0)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0631 : state8225_0631.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0631 (by kernel_check_true)

def state8225_0632 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,2,4)],[0,3,4,5,6,7],280952832⟩

theorem verified8225_0632 : state8225_0632.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0632 (by kernel_check_true)

def state8225_0633 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,4)],[0,3,4,5,6,7],285868032⟩

theorem verified8225_0633 : state8225_0633.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0633 (by kernel_check_true)

def state8225_0634 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,6)],[0,3,4,5,6,7],283901952⟩

theorem verified8225_0634 : state8225_0634.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0634 (by kernel_check_true)

def state8225_0635 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,5,8)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0635 : state8225_0635.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0635 (by kernel_check_true)

def state8225_0636 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(2,7,4)],[0,3,4,5,6,7],285868032⟩

theorem verified8225_0636 : state8225_0636.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0636 (by kernel_check_true)

def state8225_0637 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,0,2)],[0,4,5,6,7],650575872⟩

theorem verified8225_0637 : state8225_0637.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0637 (by kernel_check_true)

def state8225_0638 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(2,1,3),(3,0,9)],[0,4,5,6,7],621084672⟩

theorem verified8225_0638 : state8225_0638.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0638 (by kernel_check_true)

def state8225_0639 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,0,8)],[0,4,5,6,7],620101632⟩

theorem verified8225_0639 : state8225_0639.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0639 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0640 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,0,7)],[0,4,5,6,7],613220352⟩

theorem verified8225_0640 : state8225_0640.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0640 (by kernel_check_true)

def state8225_0641 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,0,5)],[0,4,5,6,7],613220352⟩

theorem verified8225_0641 : state8225_0641.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0641 (by kernel_check_true)

def state8225_0642 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,0,3)],[0,4,5,6,7],615186432⟩

theorem verified8225_0642 : state8225_0642.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0642 (by kernel_check_true)

def state8225_0643 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,0,1)],[0,4,5,6,7],616169472⟩

theorem verified8225_0643 : state8225_0643.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0643 (by kernel_check_true)

def state8225_0644 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,0,6)],[0,4,5,6,7],620101632⟩

theorem verified8225_0644 : state8225_0644.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0644 (by kernel_check_true)

def state8225_0645 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,0,4)],[0,4,5,6,7],593559552⟩

theorem verified8225_0645 : state8225_0645.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0645 (by kernel_check_true)

def state8225_0646 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(2,1,3),(3,9,2)],[0,4,5,6,7],570949632⟩

theorem verified8225_0646 : state8225_0646.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0646 (by kernel_check_true)

def state8225_0647 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(2,1,3),(3,4,2)],[0,4,5,6,7],578813952⟩

theorem verified8225_0647 : state8225_0647.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0647 (by kernel_check_true)

def state8225_0648 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(2,1,9),(3,0,2)],[0,4,5,6,7],603389952⟩

theorem verified8225_0648 : state8225_0648.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0648 (by kernel_check_true)

def state8225_0649 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(2,1,9),(3,0,10)],[0,4,5,6,7],565297152⟩

theorem verified8225_0649 : state8225_0649.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0649 (by kernel_check_true)

def state8225_0650 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,1,3)],[0,3,4,5,6,7],453967872⟩

private def saved8225_0650 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0637 verified8225_0637 (
    PriceSearch.Saved.insert state8225_0638 verified8225_0638 (
    PriceSearch.Saved.insert state8225_0639 verified8225_0639 (
    PriceSearch.Saved.insert state8225_0640 verified8225_0640 (
    PriceSearch.Saved.insert state8225_0641 verified8225_0641 (
    PriceSearch.Saved.insert state8225_0642 verified8225_0642 (
    PriceSearch.Saved.insert state8225_0643 verified8225_0643 (
    PriceSearch.Saved.insert state8225_0644 verified8225_0644 (
    PriceSearch.Saved.insert state8225_0645 verified8225_0645 (
    PriceSearch.Saved.insert state8225_0646 verified8225_0646 (
    PriceSearch.Saved.insert state8225_0647 verified8225_0647 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))

theorem verified8225_0650 : state8225_0650.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0650 state8225_0650 (by kernel_check_true)

def state8225_0651 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,1,9)],[0,3,4,5,6,7],393510912⟩

private def saved8225_0651 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0648 verified8225_0648 (
    PriceSearch.Saved.insert state8225_0649 verified8225_0649 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0651 : state8225_0651.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0651 state8225_0651 (by kernel_check_true)

def state8225_0652 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,1,5)],[0,3,4,5,6,7],392036352⟩

theorem verified8225_0652 : state8225_0652.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0652 (by kernel_check_true)

def state8225_0653 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,1,4)],[0,3,4,5,6,7],391053312⟩

theorem verified8225_0653 : state8225_0653.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0653 (by kernel_check_true)

def state8225_0654 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,1,2)],[0,3,4,5,6,7],385155072⟩

theorem verified8225_0654 : state8225_0654.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0654 (by kernel_check_true)

def state8225_0655 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,1,0)],[0,3,4,5,6,7],390070272⟩

theorem verified8225_0655 : state8225_0655.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0655 (by kernel_check_true)

def state8225_0656 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,1,6)],[0,3,4,5,6,7],386138112⟩

theorem verified8225_0656 : state8225_0656.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0656 (by kernel_check_true)

def state8225_0657 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,1,8)],[0,3,4,5,6,7],386138112⟩

theorem verified8225_0657 : state8225_0657.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0657 (by kernel_check_true)

def state8225_0658 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,1,7)],[0,3,4,5,6,7],392036352⟩

theorem verified8225_0658 : state8225_0658.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0658 (by kernel_check_true)

def state8225_0659 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,9,3)],[0,3,4,5,6,7],352223232⟩

theorem verified8225_0659 : state8225_0659.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0659 (by kernel_check_true)

def state8225_0660 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,5,3)],[0,3,4,5,6,7],346816512⟩

theorem verified8225_0660 : state8225_0660.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0660 (by kernel_check_true)

def state8225_0661 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,7,3)],[0,3,4,5,6,7],346816512⟩

theorem verified8225_0661 : state8225_0661.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0661 (by kernel_check_true)

def state8225_0662 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,4,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_0662 : state8225_0662.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0662 (by kernel_check_true)

def state8225_0663 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,6,3)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_0663 : state8225_0663.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0663 (by kernel_check_true)

def state8225_0664 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,8,3)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_0664 : state8225_0664.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0664 (by kernel_check_true)

def state8225_0665 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,0,3)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_0665 : state8225_0665.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0665 (by kernel_check_true)

def state8225_0666 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,2,3)],[0,3,4,5,6,7],337969152⟩

theorem verified8225_0666 : state8225_0666.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0666 (by kernel_check_true)

def state8225_0667 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(2,9,10)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0667 : state8225_0667.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0667 (by kernel_check_true)

def state8225_0668 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,5,9)],[0,3,4,5,6,7],290291712⟩

theorem verified8225_0668 : state8225_0668.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0668 (by kernel_check_true)

def state8225_0669 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,7,9)],[0,3,4,5,6,7],290291712⟩

theorem verified8225_0669 : state8225_0669.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0669 (by kernel_check_true)

def state8225_0670 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,9,2)],[0,3,4,5,6,7],294223872⟩

theorem verified8225_0670 : state8225_0670.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0670 (by kernel_check_true)

def state8225_0671 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,9,4)],[0,3,4,5,6,7],287834112⟩

theorem verified8225_0671 : state8225_0671.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0671 (by kernel_check_true)

def state8225_0672 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,9,6)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0672 : state8225_0672.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0672 (by kernel_check_true)

def state8225_0673 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,9,8)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0673 : state8225_0673.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0673 (by kernel_check_true)

def state8225_0674 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,9,0)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0674 : state8225_0674.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0674 (by kernel_check_true)

def state8225_0675 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,0,9)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0675 : state8225_0675.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0675 (by kernel_check_true)

def state8225_0676 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,2,9)],[0,3,4,5,6,7],287342592⟩

theorem verified8225_0676 : state8225_0676.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0676 (by kernel_check_true)

def state8225_0677 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,4,9)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0677 : state8225_0677.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0677 (by kernel_check_true)

def state8225_0678 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,6,9)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0678 : state8225_0678.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0678 (by kernel_check_true)

def state8225_0679 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,8,9)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0679 : state8225_0679.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0679 (by kernel_check_true)

def state8225_0680 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,9,5)],[0,3,4,5,6,7],291274752⟩

theorem verified8225_0680 : state8225_0680.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0680 (by kernel_check_true)

def state8225_0681 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(2,9,7)],[0,3,4,5,6,7],291274752⟩

theorem verified8225_0681 : state8225_0681.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0681 (by kernel_check_true)

def state8225_0682 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,0,4)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0682 : state8225_0682.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0682 (by kernel_check_true)

def state8225_0683 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,6,4)],[0,3,4,5,6,7],289800192⟩

theorem verified8225_0683 : state8225_0683.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0683 (by kernel_check_true)

def state8225_0684 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,8,4)],[0,3,4,5,6,7],289800192⟩

theorem verified8225_0684 : state8225_0684.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0684 (by kernel_check_true)

def state8225_0685 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,2,4)],[0,3,4,5,6,7],283901952⟩

theorem verified8225_0685 : state8225_0685.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0685 (by kernel_check_true)

def state8225_0686 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,4,2)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0686 : state8225_0686.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0686 (by kernel_check_true)

def state8225_0687 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,5,2)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0687 : state8225_0687.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0687 (by kernel_check_true)

def state8225_0688 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,5,4)],[0,3,4,5,6,7],285868032⟩

theorem verified8225_0688 : state8225_0688.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0688 (by kernel_check_true)

def state8225_0689 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,5,6)],[0,3,4,5,6,7],284884992⟩

theorem verified8225_0689 : state8225_0689.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0689 (by kernel_check_true)

def state8225_0690 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,5,7)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0690 : state8225_0690.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0690 (by kernel_check_true)

def state8225_0691 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,5,8)],[0,3,4,5,6,7],287834112⟩

theorem verified8225_0691 : state8225_0691.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0691 (by kernel_check_true)

def state8225_0692 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,6,8)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0692 : state8225_0692.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0692 (by kernel_check_true)

def state8225_0693 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,7,2)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0693 : state8225_0693.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0693 (by kernel_check_true)

def state8225_0694 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,7,4)],[0,3,4,5,6,7],285868032⟩

theorem verified8225_0694 : state8225_0694.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0694 (by kernel_check_true)

def state8225_0695 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,7,5)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0695 : state8225_0695.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0695 (by kernel_check_true)

def state8225_0696 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,7,6)],[0,3,4,5,6,7],287834112⟩

theorem verified8225_0696 : state8225_0696.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0696 (by kernel_check_true)

def state8225_0697 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,7,8)],[0,3,4,5,6,7],284884992⟩

theorem verified8225_0697 : state8225_0697.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0697 (by kernel_check_true)

def state8225_0698 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,8,6)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0698 : state8225_0698.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0698 (by kernel_check_true)

def state8225_0699 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,0,6)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0699 : state8225_0699.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0699 (by kernel_check_true)

def state8225_0700 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,0,8)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0700 : state8225_0700.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0700 (by kernel_check_true)

def state8225_0701 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,2,6)],[0,3,4,5,6,7],279969792⟩

theorem verified8225_0701 : state8225_0701.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0701 (by kernel_check_true)

def state8225_0702 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,2,8)],[0,3,4,5,6,7],279969792⟩

theorem verified8225_0702 : state8225_0702.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0702 (by kernel_check_true)

def state8225_0703 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,4,6)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_0703 : state8225_0703.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0703 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0704 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,4,8)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_0704 : state8225_0704.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0704 (by kernel_check_true)

def state8225_0705 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,6,2)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0705 : state8225_0705.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0705 (by kernel_check_true)

def state8225_0706 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(2,8,2)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0706 : state8225_0706.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0706 (by kernel_check_true)

def state8225_0707 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,3),(2,1,3),(3,0,2),(4,1,5)],[0,5,6,7],904200192⟩

theorem verified8225_0707 : state8225_0707.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0707 (by kernel_check_true)

def state8225_0708 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(2,1,3),(3,0,2),(4,1,9)],[0,5,6,7],850624512⟩

theorem verified8225_0708 : state8225_0708.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0708 (by kernel_check_true)

def state8225_0709 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,3),(2,1,3),(3,0,2),(4,1,8)],[0,5,6,7],846200832⟩

theorem verified8225_0709 : state8225_0709.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0709 (by kernel_check_true)

def state8225_0710 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,3),(2,1,3),(3,0,2),(4,1,3)],[0,5,6,7],844234752⟩

theorem verified8225_0710 : state8225_0710.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0710 (by kernel_check_true)

def state8225_0711 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,3),(2,1,3),(3,0,2),(4,1,2)],[0,5,6,7],848166912⟩

theorem verified8225_0711 : state8225_0711.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0711 (by kernel_check_true)

def state8225_0712 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,3),(2,1,3),(3,0,2),(4,1,4)],[0,5,6,7],846200832⟩

theorem verified8225_0712 : state8225_0712.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0712 (by kernel_check_true)

def state8225_0713 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,0,2)],[0,4,5,6,7],677117952⟩

private def saved8225_0713 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0707 verified8225_0707 (
    PriceSearch.Saved.insert state8225_0708 verified8225_0708 (
    PriceSearch.Saved.insert state8225_0709 verified8225_0709 (
    PriceSearch.Saved.insert state8225_0710 verified8225_0710 (
    PriceSearch.Saved.insert state8225_0711 verified8225_0711 (
    PriceSearch.Saved.insert state8225_0712 verified8225_0712 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))

theorem verified8225_0713 : state8225_0713.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0713 state8225_0713 (by kernel_check_true)

def state8225_0714 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,0,1)],[0,4,5,6,7],654508032⟩

theorem verified8225_0714 : state8225_0714.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0714 (by kernel_check_true)

def state8225_0715 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(2,1,3),(3,0,9)],[0,4,5,6,7],631406592⟩

theorem verified8225_0715 : state8225_0715.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0715 (by kernel_check_true)

def state8225_0716 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,0,7)],[0,4,5,6,7],622067712⟩

theorem verified8225_0716 : state8225_0716.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0716 (by kernel_check_true)

def state8225_0717 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,0,8)],[0,4,5,6,7],633864192⟩

theorem verified8225_0717 : state8225_0717.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0717 (by kernel_check_true)

def state8225_0718 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,0,5)],[0,4,5,6,7],622067712⟩

theorem verified8225_0718 : state8225_0718.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0718 (by kernel_check_true)

def state8225_0719 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,0,4)],[0,4,5,6,7],615186432⟩

theorem verified8225_0719 : state8225_0719.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0719 (by kernel_check_true)

def state8225_0720 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,0,6)],[0,4,5,6,7],633864192⟩

theorem verified8225_0720 : state8225_0720.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0720 (by kernel_check_true)

def state8225_0721 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,0,3)],[0,4,5,6,7],609288192⟩

theorem verified8225_0721 : state8225_0721.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0721 (by kernel_check_true)

def state8225_0722 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(2,1,3),(3,9,2)],[0,4,5,6,7],577830912⟩

theorem verified8225_0722 : state8225_0722.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0722 (by kernel_check_true)

def state8225_0723 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,4,2)],[0,4,5,6,7],587661312⟩

theorem verified8225_0723 : state8225_0723.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0723 (by kernel_check_true)

def state8225_0724 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(3,6,2)],[0,4,5,6,7],570949632⟩

theorem verified8225_0724 : state8225_0724.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0724 (by kernel_check_true)

def state8225_0725 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(2,1,9),(3,0,2)],[0,4,5,6,7],635338752⟩

theorem verified8225_0725 : state8225_0725.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0725 (by kernel_check_true)

def state8225_0726 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(2,1,9),(3,0,1)],[0,4,5,6,7],604864512⟩

theorem verified8225_0726 : state8225_0726.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0726 (by kernel_check_true)

def state8225_0727 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(2,1,9),(3,0,10)],[0,4,5,6,7],584712192⟩

theorem verified8225_0727 : state8225_0727.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0727 (by kernel_check_true)

def state8225_0728 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(2,1,9),(3,0,8)],[0,4,5,6,7],587169792⟩

theorem verified8225_0728 : state8225_0728.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0728 (by kernel_check_true)

def state8225_0729 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,0),(3,0,2)],[0,4,5,6,7],637796352⟩

theorem verified8225_0729 : state8225_0729.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0729 (by kernel_check_true)

def state8225_0730 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,2),(3,0,2)],[0,4,5,6,7],630915072⟩

theorem verified8225_0730 : state8225_0730.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0730 (by kernel_check_true)

def state8225_0731 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,2),(3,0,1)],[0,4,5,6,7],606732288⟩

theorem verified8225_0731 : state8225_0731.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0731 (by kernel_check_true)

def state8225_0732 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,4),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0732 : state8225_0732.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0732 (by kernel_check_true)

def state8225_0733 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,4),(3,0,1)],[0,4,5,6,7],615088128⟩

theorem verified8225_0733 : state8225_0733.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0733 (by kernel_check_true)

def state8225_0734 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,5),(3,0,2)],[0,4,5,6,7],636813312⟩

theorem verified8225_0734 : state8225_0734.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0734 (by kernel_check_true)

def state8225_0735 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,5),(3,0,1)],[0,4,5,6,7],606339072⟩

theorem verified8225_0735 : state8225_0735.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0735 (by kernel_check_true)

def state8225_0736 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,6),(3,0,2)],[0,4,5,6,7],625016832⟩

theorem verified8225_0736 : state8225_0736.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0736 (by kernel_check_true)

def state8225_0737 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,7),(3,0,2)],[0,4,5,6,7],636813312⟩

theorem verified8225_0737 : state8225_0737.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0737 (by kernel_check_true)

def state8225_0738 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,8),(3,0,2)],[0,4,5,6,7],625016832⟩

theorem verified8225_0738 : state8225_0738.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0738 (by kernel_check_true)

def state8225_0739 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,7)],[0,3,4,5,6,7],412680192⟩

private def saved8225_0739 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0737 verified8225_0737 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0739 : state8225_0739.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0739 state8225_0739 (by kernel_check_true)

def state8225_0740 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,3)],[0,3,4,5,6,7],459866112⟩

private def saved8225_0740 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0713 verified8225_0713 (
    PriceSearch.Saved.insert state8225_0714 verified8225_0714 (
    PriceSearch.Saved.insert state8225_0715 verified8225_0715 (
    PriceSearch.Saved.insert state8225_0716 verified8225_0716 (
    PriceSearch.Saved.insert state8225_0717 verified8225_0717 (
    PriceSearch.Saved.insert state8225_0718 verified8225_0718 (
    PriceSearch.Saved.insert state8225_0719 verified8225_0719 (
    PriceSearch.Saved.insert state8225_0720 verified8225_0720 (
    PriceSearch.Saved.insert state8225_0721 verified8225_0721 (
    PriceSearch.Saved.insert state8225_0722 verified8225_0722 (
    PriceSearch.Saved.insert state8225_0723 verified8225_0723 (
    PriceSearch.Saved.insert state8225_0724 verified8225_0724 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))))))))

theorem verified8225_0740 : state8225_0740.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0740 state8225_0740 (by kernel_check_true)

def state8225_0741 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,0)],[0,3,4,5,6,7],405798912⟩

private def saved8225_0741 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0729 verified8225_0729 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0741 : state8225_0741.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0741 state8225_0741 (by kernel_check_true)

def state8225_0742 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,2)],[0,3,4,5,6,7],416612352⟩

private def saved8225_0742 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0730 verified8225_0730 (
    PriceSearch.Saved.insert state8225_0731 verified8225_0731 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0742 : state8225_0742.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0742 state8225_0742 (by kernel_check_true)

def state8225_0743 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,1,9)],[0,3,4,5,6,7],412188672⟩

private def saved8225_0743 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0725 verified8225_0725 (
    PriceSearch.Saved.insert state8225_0726 verified8225_0726 (
    PriceSearch.Saved.insert state8225_0727 verified8225_0727 (
    PriceSearch.Saved.insert state8225_0728 verified8225_0728 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))

theorem verified8225_0743 : state8225_0743.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0743 state8225_0743 (by kernel_check_true)

def state8225_0744 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,5)],[0,3,4,5,6,7],412680192⟩

private def saved8225_0744 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0734 verified8225_0734 (
    PriceSearch.Saved.insert state8225_0735 verified8225_0735 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0744 : state8225_0744.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0744 state8225_0744 (by kernel_check_true)

def state8225_0745 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,8)],[0,3,4,5,6,7],400883712⟩

private def saved8225_0745 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0738 verified8225_0738 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0745 : state8225_0745.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0745 state8225_0745 (by kernel_check_true)

def state8225_0746 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,6)],[0,3,4,5,6,7],400883712⟩

private def saved8225_0746 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0736 verified8225_0736 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0746 : state8225_0746.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0746 state8225_0746 (by kernel_check_true)

def state8225_0747 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,4)],[0,3,4,5,6,7],408748032⟩

private def saved8225_0747 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0732 verified8225_0732 (
    PriceSearch.Saved.insert state8225_0733 verified8225_0733 (
    PriceSearch.Saved.empty ledger8225 ranks8225))

theorem verified8225_0747 : state8225_0747.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0747 state8225_0747 (by kernel_check_true)

def state8225_0748 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,3)],[0,3,4,5,6,7],359104512⟩

theorem verified8225_0748 : state8225_0748.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0748 (by kernel_check_true)

def state8225_0749 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,8,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_0749 : state8225_0749.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0749 (by kernel_check_true)

def state8225_0750 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,6,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_0750 : state8225_0750.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0750 (by kernel_check_true)

def state8225_0751 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,2,3)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_0751 : state8225_0751.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0751 (by kernel_check_true)

def state8225_0752 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,5,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_0752 : state8225_0752.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0752 (by kernel_check_true)

def state8225_0753 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,7,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_0753 : state8225_0753.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0753 (by kernel_check_true)

def state8225_0754 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,4,3)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_0754 : state8225_0754.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0754 (by kernel_check_true)

def state8225_0755 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,0,3)],[0,3,4,5,6,7],337969152⟩

theorem verified8225_0755 : state8225_0755.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0755 (by kernel_check_true)

def state8225_0756 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(2,9,10)],[0,3,4,5,6,7],296435712⟩

theorem verified8225_0756 : state8225_0756.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0756 (by kernel_check_true)

def state8225_0757 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,2)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0757 : state8225_0757.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0757 (by kernel_check_true)

def state8225_0758 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,4)],[0,3,4,5,6,7],300613632⟩

theorem verified8225_0758 : state8225_0758.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0758 (by kernel_check_true)

def state8225_0759 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,6)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0759 : state8225_0759.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0759 (by kernel_check_true)

def state8225_0760 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,8)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0760 : state8225_0760.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0760 (by kernel_check_true)

def state8225_0761 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,0)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0761 : state8225_0761.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0761 (by kernel_check_true)

def state8225_0762 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,0,9)],[0,3,4,5,6,7],294223872⟩

theorem verified8225_0762 : state8225_0762.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0762 (by kernel_check_true)

def state8225_0763 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,2,9)],[0,3,4,5,6,7],294223872⟩

theorem verified8225_0763 : state8225_0763.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0763 (by kernel_check_true)

def state8225_0764 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,6,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0764 : state8225_0764.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0764 (by kernel_check_true)

def state8225_0765 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,8,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0765 : state8225_0765.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0765 (by kernel_check_true)

def state8225_0766 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,5)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0766 : state8225_0766.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0766 (by kernel_check_true)

def state8225_0767 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,7)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0767 : state8225_0767.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0767 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0768 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,6,5)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0768 : state8225_0768.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0768 (by kernel_check_true)

def state8225_0769 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,8,7)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0769 : state8225_0769.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0769 (by kernel_check_true)

def state8225_0770 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,2,4)],[0,3,4,5,6,7],300613632⟩

theorem verified8225_0770 : state8225_0770.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0770 (by kernel_check_true)

def state8225_0771 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,5,4)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0771 : state8225_0771.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0771 (by kernel_check_true)

def state8225_0772 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,5,7)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0772 : state8225_0772.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0772 (by kernel_check_true)

def state8225_0773 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,5,9)],[0,3,4,5,6,7],293240832⟩

theorem verified8225_0773 : state8225_0773.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0773 (by kernel_check_true)

def state8225_0774 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,6,8)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0774 : state8225_0774.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0774 (by kernel_check_true)

def state8225_0775 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,7,4)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0775 : state8225_0775.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0775 (by kernel_check_true)

def state8225_0776 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,7,5)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0776 : state8225_0776.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0776 (by kernel_check_true)

def state8225_0777 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,7,9)],[0,3,4,5,6,7],293240832⟩

theorem verified8225_0777 : state8225_0777.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0777 (by kernel_check_true)

def state8225_0778 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,8,6)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0778 : state8225_0778.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0778 (by kernel_check_true)

def state8225_0779 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,4,9)],[0,3,4,5,6,7],292257792⟩

theorem verified8225_0779 : state8225_0779.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0779 (by kernel_check_true)

def state8225_0780 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,0,4)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0780 : state8225_0780.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0780 (by kernel_check_true)

def state8225_0781 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,6,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0781 : state8225_0781.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0781 (by kernel_check_true)

def state8225_0782 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,6,4)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0782 : state8225_0782.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0782 (by kernel_check_true)

def state8225_0783 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,8,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0783 : state8225_0783.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0783 (by kernel_check_true)

def state8225_0784 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,8,4)],[0,3,4,5,6,7],297664512⟩

theorem verified8225_0784 : state8225_0784.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0784 (by kernel_check_true)

def state8225_0785 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,2,5)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0785 : state8225_0785.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0785 (by kernel_check_true)

def state8225_0786 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,2,7)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0786 : state8225_0786.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0786 (by kernel_check_true)

def state8225_0787 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,6,0)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0787 : state8225_0787.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0787 (by kernel_check_true)

def state8225_0788 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,6,7)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0788 : state8225_0788.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0788 (by kernel_check_true)

def state8225_0789 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,8,0)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0789 : state8225_0789.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0789 (by kernel_check_true)

def state8225_0790 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,8,5)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0790 : state8225_0790.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0790 (by kernel_check_true)

def state8225_0791 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,4,2)],[0,3,4,5,6,7],296681472⟩

theorem verified8225_0791 : state8225_0791.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0791 (by kernel_check_true)

def state8225_0792 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,5,2)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0792 : state8225_0792.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0792 (by kernel_check_true)

def state8225_0793 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,5,6)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0793 : state8225_0793.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0793 (by kernel_check_true)

def state8225_0794 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,5,8)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0794 : state8225_0794.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0794 (by kernel_check_true)

def state8225_0795 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,7,2)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0795 : state8225_0795.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0795 (by kernel_check_true)

def state8225_0796 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,5),(2,1,3),(3,0,2),(4,1,5)],[0,5,6,7],904200192⟩

theorem verified8225_0796 : state8225_0796.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0796 (by kernel_check_true)

def state8225_0797 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,5),(2,1,3),(3,0,2),(4,1,9)],[0,5,6,7],850624512⟩

theorem verified8225_0797 : state8225_0797.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0797 (by kernel_check_true)

def state8225_0798 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,5),(2,1,3),(3,0,2),(4,1,8)],[0,5,6,7],849149952⟩

theorem verified8225_0798 : state8225_0798.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0798 (by kernel_check_true)

def state8225_0799 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,5),(2,1,3),(3,0,2),(4,1,3)],[0,5,6,7],844234752⟩

theorem verified8225_0799 : state8225_0799.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0799 (by kernel_check_true)

def state8225_0800 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,5),(2,1,3),(3,0,2),(4,1,0)],[0,5,6,7],844234752⟩

theorem verified8225_0800 : state8225_0800.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0800 (by kernel_check_true)

def state8225_0801 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,5),(2,1,3),(3,0,2),(4,1,4)],[0,5,6,7],845217792⟩

theorem verified8225_0801 : state8225_0801.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0801 (by kernel_check_true)

def state8225_0802 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,0,2)],[0,4,5,6,7],675151872⟩

private def saved8225_0802 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0796 verified8225_0796 (
    PriceSearch.Saved.insert state8225_0797 verified8225_0797 (
    PriceSearch.Saved.insert state8225_0798 verified8225_0798 (
    PriceSearch.Saved.insert state8225_0799 verified8225_0799 (
    PriceSearch.Saved.insert state8225_0800 verified8225_0800 (
    PriceSearch.Saved.insert state8225_0801 verified8225_0801 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))

theorem verified8225_0802 : state8225_0802.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0802 state8225_0802 (by kernel_check_true)

def state8225_0803 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(2,1,3),(3,0,9)],[0,4,5,6,7],629440512⟩

theorem verified8225_0803 : state8225_0803.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0803 (by kernel_check_true)

def state8225_0804 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,0,8)],[0,4,5,6,7],629932032⟩

theorem verified8225_0804 : state8225_0804.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0804 (by kernel_check_true)

def state8225_0805 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,0,3)],[0,4,5,6,7],622067712⟩

theorem verified8225_0805 : state8225_0805.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0805 (by kernel_check_true)

def state8225_0806 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,0,7)],[0,4,5,6,7],625016832⟩

theorem verified8225_0806 : state8225_0806.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0806 (by kernel_check_true)

def state8225_0807 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,0,4)],[0,4,5,6,7],613220352⟩

theorem verified8225_0807 : state8225_0807.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0807 (by kernel_check_true)

def state8225_0808 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,0,1)],[0,4,5,6,7],622067712⟩

theorem verified8225_0808 : state8225_0808.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0808 (by kernel_check_true)

def state8225_0809 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,0,5)],[0,4,5,6,7],605356032⟩

theorem verified8225_0809 : state8225_0809.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0809 (by kernel_check_true)

def state8225_0810 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,0,6)],[0,4,5,6,7],629932032⟩

theorem verified8225_0810 : state8225_0810.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0810 (by kernel_check_true)

def state8225_0811 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(2,1,3),(3,9,2)],[0,4,5,6,7],579305472⟩

theorem verified8225_0811 : state8225_0811.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0811 (by kernel_check_true)

def state8225_0812 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,3),(3,4,2)],[0,4,5,6,7],585695232⟩

theorem verified8225_0812 : state8225_0812.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0812 (by kernel_check_true)

def state8225_0813 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(2,1,9),(3,0,2)],[0,4,5,6,7],629440512⟩

theorem verified8225_0813 : state8225_0813.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0813 (by kernel_check_true)

def state8225_0814 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,5),(2,1,9),(3,0,10)],[0,4,5,6,7],579796992⟩

theorem verified8225_0814 : state8225_0814.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0814 (by kernel_check_true)

def state8225_0815 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(2,1,9),(3,0,6)],[0,4,5,6,7],583237632⟩

theorem verified8225_0815 : state8225_0815.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0815 (by kernel_check_true)

def state8225_0816 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,0),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0816 : state8225_0816.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0816 (by kernel_check_true)

def state8225_0817 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,2),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0817 : state8225_0817.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0817 (by kernel_check_true)

def state8225_0818 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,4),(3,0,2)],[0,4,5,6,7],625016832⟩

theorem verified8225_0818 : state8225_0818.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0818 (by kernel_check_true)

def state8225_0819 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,5),(3,0,2)],[0,4,5,6,7],626982912⟩

theorem verified8225_0819 : state8225_0819.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0819 (by kernel_check_true)

def state8225_0820 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,6),(3,0,2)],[0,4,5,6,7],625016832⟩

theorem verified8225_0820 : state8225_0820.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0820 (by kernel_check_true)

def state8225_0821 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,7),(3,0,2)],[0,4,5,6,7],629932032⟩

theorem verified8225_0821 : state8225_0821.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0821 (by kernel_check_true)

def state8225_0822 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(2,1,8),(3,0,2)],[0,4,5,6,7],622067712⟩

theorem verified8225_0822 : state8225_0822.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0822 (by kernel_check_true)

def state8225_0823 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,1,3)],[0,3,4,5,6,7],458883072⟩

private def saved8225_0823 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0802 verified8225_0802 (
    PriceSearch.Saved.insert state8225_0803 verified8225_0803 (
    PriceSearch.Saved.insert state8225_0804 verified8225_0804 (
    PriceSearch.Saved.insert state8225_0805 verified8225_0805 (
    PriceSearch.Saved.insert state8225_0806 verified8225_0806 (
    PriceSearch.Saved.insert state8225_0807 verified8225_0807 (
    PriceSearch.Saved.insert state8225_0808 verified8225_0808 (
    PriceSearch.Saved.insert state8225_0809 verified8225_0809 (
    PriceSearch.Saved.insert state8225_0810 verified8225_0810 (
    PriceSearch.Saved.insert state8225_0811 verified8225_0811 (
    PriceSearch.Saved.insert state8225_0812 verified8225_0812 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))))))))))

theorem verified8225_0823 : state8225_0823.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0823 state8225_0823 (by kernel_check_true)

def state8225_0824 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,1,9)],[0,3,4,5,6,7],407273472⟩

private def saved8225_0824 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0813 verified8225_0813 (
    PriceSearch.Saved.insert state8225_0814 verified8225_0814 (
    PriceSearch.Saved.insert state8225_0815 verified8225_0815 (
    PriceSearch.Saved.empty ledger8225 ranks8225)))

theorem verified8225_0824 : state8225_0824.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0824 state8225_0824 (by kernel_check_true)

def state8225_0825 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,1,4)],[0,3,4,5,6,7],400883712⟩

private def saved8225_0825 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0818 verified8225_0818 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0825 : state8225_0825.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0825 state8225_0825 (by kernel_check_true)

def state8225_0826 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,1,6)],[0,3,4,5,6,7],404815872⟩

private def saved8225_0826 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0820 verified8225_0820 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0826 : state8225_0826.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0826 state8225_0826 (by kernel_check_true)

def state8225_0827 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,1,2)],[0,3,4,5,6,7],400883712⟩

private def saved8225_0827 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0817 verified8225_0817 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0827 : state8225_0827.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0827 state8225_0827 (by kernel_check_true)

def state8225_0828 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,1,7)],[0,3,4,5,6,7],405798912⟩

private def saved8225_0828 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0821 verified8225_0821 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0828 : state8225_0828.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0828 state8225_0828 (by kernel_check_true)

def state8225_0829 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,1,8)],[0,3,4,5,6,7],400883712⟩

private def saved8225_0829 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0822 verified8225_0822 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0829 : state8225_0829.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0829 state8225_0829 (by kernel_check_true)

def state8225_0830 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,1,0)],[0,3,4,5,6,7],398917632⟩

private def saved8225_0830 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0816 verified8225_0816 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0830 : state8225_0830.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0830 state8225_0830 (by kernel_check_true)

def state8225_0831 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,1,5)],[0,3,4,5,6,7],403832832⟩

private def saved8225_0831 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0819 verified8225_0819 (
    PriceSearch.Saved.empty ledger8225 ranks8225)

theorem verified8225_0831 : state8225_0831.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0831 state8225_0831 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8225_0832 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,9,3)],[0,3,4,5,6,7],356646912⟩

theorem verified8225_0832 : state8225_0832.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0832 (by kernel_check_true)

def state8225_0833 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,2,3)],[0,3,4,5,6,7],347799552⟩

theorem verified8225_0833 : state8225_0833.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0833 (by kernel_check_true)

def state8225_0834 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,5,3)],[0,3,4,5,6,7],345833472⟩

theorem verified8225_0834 : state8225_0834.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0834 (by kernel_check_true)

def state8225_0835 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,7,3)],[0,3,4,5,6,7],350748672⟩

theorem verified8225_0835 : state8225_0835.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0835 (by kernel_check_true)

def state8225_0836 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,4,3)],[0,3,4,5,6,7],351731712⟩

theorem verified8225_0836 : state8225_0836.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0836 (by kernel_check_true)

def state8225_0837 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,6,3)],[0,3,4,5,6,7],340918272⟩

theorem verified8225_0837 : state8225_0837.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0837 (by kernel_check_true)

def state8225_0838 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,8,3)],[0,3,4,5,6,7],353697792⟩

theorem verified8225_0838 : state8225_0838.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0838 (by kernel_check_true)

def state8225_0839 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,0,3)],[0,3,4,5,6,7],342884352⟩

theorem verified8225_0839 : state8225_0839.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0839 (by kernel_check_true)

def state8225_0840 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,8,6)],[0,3,4,5,6,7],307494912⟩

theorem verified8225_0840 : state8225_0840.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0840 (by kernel_check_true)

def state8225_0841 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,5),(2,9,10)],[0,3,4,5,6,7],292995072⟩

theorem verified8225_0841 : state8225_0841.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0841 (by kernel_check_true)

def state8225_0842 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,5,9)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0842 : state8225_0842.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0842 (by kernel_check_true)

def state8225_0843 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,7,9)],[0,3,4,5,6,7],294223872⟩

theorem verified8225_0843 : state8225_0843.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0843 (by kernel_check_true)

def state8225_0844 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,9,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0844 : state8225_0844.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0844 (by kernel_check_true)

def state8225_0845 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,9,4)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0845 : state8225_0845.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0845 (by kernel_check_true)

def state8225_0846 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,9,6)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_0846 : state8225_0846.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0846 (by kernel_check_true)

def state8225_0847 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,9,8)],[0,3,4,5,6,7],289800192⟩

theorem verified8225_0847 : state8225_0847.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0847 (by kernel_check_true)

def state8225_0848 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,9,0)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0848 : state8225_0848.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0848 (by kernel_check_true)

def state8225_0849 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,0,9)],[0,3,4,5,6,7],297172992⟩

theorem verified8225_0849 : state8225_0849.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0849 (by kernel_check_true)

def state8225_0850 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,2,9)],[0,3,4,5,6,7],291274752⟩

theorem verified8225_0850 : state8225_0850.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0850 (by kernel_check_true)

def state8225_0851 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,4,9)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_0851 : state8225_0851.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0851 (by kernel_check_true)

def state8225_0852 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,6,9)],[0,3,4,5,6,7],284393472⟩

theorem verified8225_0852 : state8225_0852.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0852 (by kernel_check_true)

def state8225_0853 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,8,9)],[0,3,4,5,6,7],296189952⟩

theorem verified8225_0853 : state8225_0853.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0853 (by kernel_check_true)

def state8225_0854 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,9,5)],[0,3,4,5,6,7],295206912⟩

theorem verified8225_0854 : state8225_0854.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0854 (by kernel_check_true)

def state8225_0855 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(2,9,7)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_0855 : state8225_0855.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0855 (by kernel_check_true)

def state8225_0856 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,0,6)],[0,3,4,5,6,7],304545792⟩

theorem verified8225_0856 : state8225_0856.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0856 (by kernel_check_true)

def state8225_0857 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,2,4)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0857 : state8225_0857.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0857 (by kernel_check_true)

def state8225_0858 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,4,2)],[0,3,4,5,6,7],298647552⟩

theorem verified8225_0858 : state8225_0858.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0858 (by kernel_check_true)

def state8225_0859 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,5,2)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_0859 : state8225_0859.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0859 (by kernel_check_true)

def state8225_0860 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,5,4)],[0,3,4,5,6,7],284884992⟩

theorem verified8225_0860 : state8225_0860.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0860 (by kernel_check_true)

def state8225_0861 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,5,6)],[0,3,4,5,6,7],295698432⟩

theorem verified8225_0861 : state8225_0861.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0861 (by kernel_check_true)

def state8225_0862 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,5,7)],[0,3,4,5,6,7],292749312⟩

theorem verified8225_0862 : state8225_0862.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0862 (by kernel_check_true)

def state8225_0863 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,5,8)],[0,3,4,5,6,7],284884992⟩

theorem verified8225_0863 : state8225_0863.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0863 (by kernel_check_true)

def state8225_0864 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,6,8)],[0,3,4,5,6,7],283901952⟩

theorem verified8225_0864 : state8225_0864.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0864 (by kernel_check_true)

def state8225_0865 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,7,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0865 : state8225_0865.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0865 (by kernel_check_true)

def state8225_0866 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,7,4)],[0,3,4,5,6,7],290783232⟩

theorem verified8225_0866 : state8225_0866.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0866 (by kernel_check_true)

def state8225_0867 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,7,5)],[0,3,4,5,6,7],299630592⟩

theorem verified8225_0867 : state8225_0867.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0867 (by kernel_check_true)

def state8225_0868 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,7,6)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_0868 : state8225_0868.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0868 (by kernel_check_true)

def state8225_0869 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,7,8)],[0,3,4,5,6,7],288817152⟩

theorem verified8225_0869 : state8225_0869.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0869 (by kernel_check_true)

def state8225_0870 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,0,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0870 : state8225_0870.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0870 (by kernel_check_true)

def state8225_0871 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,0,4)],[0,3,4,5,6,7],293732352⟩

theorem verified8225_0871 : state8225_0871.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0871 (by kernel_check_true)

def state8225_0872 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,0,8)],[0,3,4,5,6,7],291766272⟩

theorem verified8225_0872 : state8225_0872.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0872 (by kernel_check_true)

def state8225_0873 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,2,6)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0873 : state8225_0873.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0873 (by kernel_check_true)

def state8225_0874 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,2,8)],[0,3,4,5,6,7],284884992⟩

theorem verified8225_0874 : state8225_0874.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0874 (by kernel_check_true)

def state8225_0875 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,4,6)],[0,3,4,5,6,7],301596672⟩

theorem verified8225_0875 : state8225_0875.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0875 (by kernel_check_true)

def state8225_0876 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,4,8)],[0,3,4,5,6,7],289800192⟩

theorem verified8225_0876 : state8225_0876.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0876 (by kernel_check_true)

def state8225_0877 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,6,2)],[0,3,4,5,6,7],280952832⟩

theorem verified8225_0877 : state8225_0877.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0877 (by kernel_check_true)

def state8225_0878 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,6,4)],[0,3,4,5,6,7],279969792⟩

theorem verified8225_0878 : state8225_0878.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0878 (by kernel_check_true)

def state8225_0879 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(2,8,2)],[0,3,4,5,6,7],294715392⟩

theorem verified8225_0879 : state8225_0879.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0879 (by kernel_check_true)

def state8225_0880 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,6),(2,1,3),(3,0,2),(4,1,5)],[0,5,6,7],906166272⟩

theorem verified8225_0880 : state8225_0880.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0880 (by kernel_check_true)

def state8225_0881 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,6),(2,1,3),(3,0,2),(4,1,9)],[0,5,6,7],854556672⟩

theorem verified8225_0881 : state8225_0881.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0881 (by kernel_check_true)

def state8225_0882 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,6),(2,1,3),(3,0,2),(4,1,3)],[0,5,6,7],850132992⟩

theorem verified8225_0882 : state8225_0882.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0882 (by kernel_check_true)

def state8225_0883 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,6),(2,1,3),(3,0,2),(4,1,2)],[0,5,6,7],850132992⟩

theorem verified8225_0883 : state8225_0883.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0883 (by kernel_check_true)

def state8225_0884 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,6),(2,1,3),(3,0,2),(4,1,4)],[0,5,6,7],847183872⟩

theorem verified8225_0884 : state8225_0884.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0884 (by kernel_check_true)

def state8225_0885 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,6),(2,1,3),(3,0,2),(4,1,6)],[0,5,6,7],851116032⟩

theorem verified8225_0885 : state8225_0885.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0885 (by kernel_check_true)

def state8225_0886 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,0,2)],[0,4,5,6,7],682033152⟩

private def saved8225_0886 : PriceSearch.Saved ledger8225 ranks8225 :=
  PriceSearch.Saved.insert state8225_0880 verified8225_0880 (
    PriceSearch.Saved.insert state8225_0881 verified8225_0881 (
    PriceSearch.Saved.insert state8225_0882 verified8225_0882 (
    PriceSearch.Saved.insert state8225_0883 verified8225_0883 (
    PriceSearch.Saved.insert state8225_0884 verified8225_0884 (
    PriceSearch.Saved.insert state8225_0885 verified8225_0885 (
    PriceSearch.Saved.empty ledger8225 ranks8225))))))

theorem verified8225_0886 : state8225_0886.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8225_ok saved8225_0886 state8225_0886 (by kernel_check_true)

def state8225_0887 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,1,3),(3,0,9)],[0,4,5,6,7],638779392⟩

theorem verified8225_0887 : state8225_0887.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0887 (by kernel_check_true)

def state8225_0888 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,0,8)],[0,4,5,6,7],643694592⟩

theorem verified8225_0888 : state8225_0888.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0888 (by kernel_check_true)

def state8225_0889 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,0,3)],[0,4,5,6,7],633864192⟩

theorem verified8225_0889 : state8225_0889.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0889 (by kernel_check_true)

def state8225_0890 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,0,5)],[0,4,5,6,7],629932032⟩

theorem verified8225_0890 : state8225_0890.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0890 (by kernel_check_true)

def state8225_0891 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,0,1)],[0,4,5,6,7],637796352⟩

theorem verified8225_0891 : state8225_0891.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0891 (by kernel_check_true)

def state8225_0892 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,0,7)],[0,4,5,6,7],629932032⟩

theorem verified8225_0892 : state8225_0892.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0892 (by kernel_check_true)

def state8225_0893 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,0,4)],[0,4,5,6,7],620101632⟩

theorem verified8225_0893 : state8225_0893.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0893 (by kernel_check_true)

def state8225_0894 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(3,0,6)],[0,4,5,6,7],624033792⟩

theorem verified8225_0894 : state8225_0894.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0894 (by kernel_check_true)

def state8225_0895 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,1,3),(3,9,2)],[0,4,5,6,7],583237632⟩

theorem verified8225_0895 : state8225_0895.Tested ledger8225 ranks8225 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8225 ranks8225 rack8225_ok state8225_0895 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
