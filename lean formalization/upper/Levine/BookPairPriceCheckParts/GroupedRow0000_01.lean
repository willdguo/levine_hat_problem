import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0000_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0448 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(2,1,2),(4,1,7)],[0,5,6,7],865861632⟩

theorem verified0000_0448 : state0000_0448.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0448 (by kernel_check_true)

def state0000_0449 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(2,1,2),(4,1,5)],[0,5,6,7],863895552⟩

theorem verified0000_0449 : state0000_0449.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0449 (by kernel_check_true)

def state0000_0450 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(2,1,2),(4,1,6)],[0,5,6,7],859963392⟩

theorem verified0000_0450 : state0000_0450.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0450 (by kernel_check_true)

def state0000_0451 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,6),(2,1,9),(5,0,4)],[0,4,6,7],872742912⟩

theorem verified0000_0451 : state0000_0451.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0451 (by kernel_check_true)

def state0000_0452 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(2,1,6),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0452 : state0000_0452.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0452 (by kernel_check_true)

def state0000_0453 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,6)],[0,4,5,6,7],669253632⟩

private def saved0000_0453 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0452 verified0000_0452 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0453 : state0000_0453.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0453 state0000_0453 (by kernel_check_true)

def state0000_0454 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,2)],[0,4,5,6,7],690880512⟩

private def saved0000_0454 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0444 verified0000_0444 (
    PriceSearch.Saved.insert state0000_0445 verified0000_0445 (
    PriceSearch.Saved.insert state0000_0446 verified0000_0446 (
    PriceSearch.Saved.insert state0000_0447 verified0000_0447 (
    PriceSearch.Saved.insert state0000_0448 verified0000_0448 (
    PriceSearch.Saved.insert state0000_0449 verified0000_0449 (
    PriceSearch.Saved.insert state0000_0450 verified0000_0450 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0454 : state0000_0454.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0454 state0000_0454 (by kernel_check_true)

def state0000_0455 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,7)],[0,4,5,6,7],641728512⟩

theorem verified0000_0455 : state0000_0455.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0455 (by kernel_check_true)

def state0000_0456 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,5)],[0,4,5,6,7],641728512⟩

theorem verified0000_0456 : state0000_0456.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0456 (by kernel_check_true)

def state0000_0457 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,8)],[0,4,5,6,7],641728512⟩

theorem verified0000_0457 : state0000_0457.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0457 (by kernel_check_true)

def state0000_0458 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,3)],[0,4,5,6,7],647626752⟩

theorem verified0000_0458 : state0000_0458.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0458 (by kernel_check_true)

def state0000_0459 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,4)],[0,4,5,6,7],647626752⟩

theorem verified0000_0459 : state0000_0459.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0459 (by kernel_check_true)

def state0000_0460 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,1,9)],[0,4,5,6,7],647626752⟩

private def saved0000_0460 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0451 verified0000_0451 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0460 : state0000_0460.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0460 state0000_0460 (by kernel_check_true)

def state0000_0461 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,1,0)],[0,4,5,6,7],610271232⟩

theorem verified0000_0461 : state0000_0461.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0461 (by kernel_check_true)

def state0000_0462 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,9,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0462 : state0000_0462.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0462 (by kernel_check_true)

def state0000_0463 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(2,9,6)],[0,4,5,6,7],559153152⟩

theorem verified0000_0463 : state0000_0463.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0463 (by kernel_check_true)

def state0000_0464 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,3,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0464 : state0000_0464.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0464 (by kernel_check_true)

def state0000_0465 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,4,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0465 : state0000_0465.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0465 (by kernel_check_true)

def state0000_0466 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,5,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0466 : state0000_0466.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0466 (by kernel_check_true)

def state0000_0467 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,7,2)],[0,4,5,6,7],570949632⟩

theorem verified0000_0467 : state0000_0467.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0467 (by kernel_check_true)

def state0000_0468 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,8,2)],[0,4,5,6,7],570949632⟩

theorem verified0000_0468 : state0000_0468.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0468 (by kernel_check_true)

def state0000_0469 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,0,2)],[0,4,5,6,7],588644352⟩

theorem verified0000_0469 : state0000_0469.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0469 (by kernel_check_true)

def state0000_0470 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(2,4,6)],[0,4,5,6,7],553254912⟩

theorem verified0000_0470 : state0000_0470.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0470 (by kernel_check_true)

def state0000_0471 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,7),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1127350272⟩

theorem verified0000_0471 : state0000_0471.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0471 (by kernel_check_true)

def state0000_0472 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(2,1,2),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0472 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0471 verified0000_0471 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0472 : state0000_0472.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0472 state0000_0472 (by kernel_check_true)

def state0000_0473 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,2),(4,1,9)],[0,5,6,7],868810752⟩

theorem verified0000_0473 : state0000_0473.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0473 (by kernel_check_true)

def state0000_0474 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(2,1,2),(4,1,2)],[0,5,6,7],865861632⟩

theorem verified0000_0474 : state0000_0474.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0474 (by kernel_check_true)

def state0000_0475 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(2,1,2),(4,1,0)],[0,5,6,7],863895552⟩

theorem verified0000_0475 : state0000_0475.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0475 (by kernel_check_true)

def state0000_0476 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(2,1,2),(4,1,6)],[0,5,6,7],865861632⟩

theorem verified0000_0476 : state0000_0476.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0476 (by kernel_check_true)

def state0000_0477 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(2,1,2),(4,1,5)],[0,5,6,7],861929472⟩

theorem verified0000_0477 : state0000_0477.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0477 (by kernel_check_true)

def state0000_0478 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(2,1,2),(4,1,7)],[0,5,6,7],859963392⟩

theorem verified0000_0478 : state0000_0478.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0478 (by kernel_check_true)

def state0000_0479 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,7),(2,1,9),(5,0,4)],[0,4,6,7],872742912⟩

theorem verified0000_0479 : state0000_0479.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0479 (by kernel_check_true)

def state0000_0480 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(2,1,7),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0480 : state0000_0480.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0480 (by kernel_check_true)

def state0000_0481 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,7)],[0,4,5,6,7],669253632⟩

private def saved0000_0481 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0480 verified0000_0480 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0481 : state0000_0481.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0481 state0000_0481 (by kernel_check_true)

def state0000_0482 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,2)],[0,4,5,6,7],690880512⟩

private def saved0000_0482 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0472 verified0000_0472 (
    PriceSearch.Saved.insert state0000_0473 verified0000_0473 (
    PriceSearch.Saved.insert state0000_0474 verified0000_0474 (
    PriceSearch.Saved.insert state0000_0475 verified0000_0475 (
    PriceSearch.Saved.insert state0000_0476 verified0000_0476 (
    PriceSearch.Saved.insert state0000_0477 verified0000_0477 (
    PriceSearch.Saved.insert state0000_0478 verified0000_0478 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0482 : state0000_0482.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0482 state0000_0482 (by kernel_check_true)

def state0000_0483 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,6)],[0,4,5,6,7],641728512⟩

theorem verified0000_0483 : state0000_0483.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0483 (by kernel_check_true)

def state0000_0484 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,5)],[0,4,5,6,7],641728512⟩

theorem verified0000_0484 : state0000_0484.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0484 (by kernel_check_true)

def state0000_0485 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,8)],[0,4,5,6,7],641728512⟩

theorem verified0000_0485 : state0000_0485.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0485 (by kernel_check_true)

def state0000_0486 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,3)],[0,4,5,6,7],647626752⟩

theorem verified0000_0486 : state0000_0486.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0486 (by kernel_check_true)

def state0000_0487 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,4)],[0,4,5,6,7],647626752⟩

theorem verified0000_0487 : state0000_0487.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0487 (by kernel_check_true)

def state0000_0488 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,1,9)],[0,4,5,6,7],647626752⟩

private def saved0000_0488 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0479 verified0000_0479 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0488 : state0000_0488.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0488 state0000_0488 (by kernel_check_true)

def state0000_0489 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,1,0)],[0,4,5,6,7],610271232⟩

theorem verified0000_0489 : state0000_0489.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0489 (by kernel_check_true)

def state0000_0490 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,9,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0490 : state0000_0490.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0490 (by kernel_check_true)

def state0000_0491 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(2,9,7)],[0,4,5,6,7],559153152⟩

theorem verified0000_0491 : state0000_0491.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0491 (by kernel_check_true)

def state0000_0492 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,3,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0492 : state0000_0492.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0492 (by kernel_check_true)

def state0000_0493 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,4,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0493 : state0000_0493.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0493 (by kernel_check_true)

def state0000_0494 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,5,2)],[0,4,5,6,7],570949632⟩

theorem verified0000_0494 : state0000_0494.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0494 (by kernel_check_true)

def state0000_0495 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,6,2)],[0,4,5,6,7],570949632⟩

theorem verified0000_0495 : state0000_0495.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0495 (by kernel_check_true)

def state0000_0496 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,8,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0496 : state0000_0496.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0496 (by kernel_check_true)

def state0000_0497 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,0,2)],[0,4,5,6,7],588644352⟩

theorem verified0000_0497 : state0000_0497.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0497 (by kernel_check_true)

def state0000_0498 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(2,4,7)],[0,4,5,6,7],553254912⟩

theorem verified0000_0498 : state0000_0498.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0498 (by kernel_check_true)

def state0000_0499 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,8),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1127350272⟩

theorem verified0000_0499 : state0000_0499.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0499 (by kernel_check_true)

def state0000_0500 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(2,1,2),(4,1,3)],[0,5,6,7],922877952⟩

private def saved0000_0500 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0499 verified0000_0499 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0500 : state0000_0500.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0500 state0000_0500 (by kernel_check_true)

def state0000_0501 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,2),(4,1,9)],[0,5,6,7],868810752⟩

theorem verified0000_0501 : state0000_0501.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0501 (by kernel_check_true)

def state0000_0502 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(2,1,2),(4,1,2)],[0,5,6,7],865861632⟩

theorem verified0000_0502 : state0000_0502.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0502 (by kernel_check_true)

def state0000_0503 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(2,1,2),(4,1,0)],[0,5,6,7],863895552⟩

theorem verified0000_0503 : state0000_0503.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0503 (by kernel_check_true)

def state0000_0504 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(2,1,2),(4,1,5)],[0,5,6,7],865861632⟩

theorem verified0000_0504 : state0000_0504.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0504 (by kernel_check_true)

def state0000_0505 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(2,1,2),(4,1,6)],[0,5,6,7],861929472⟩

theorem verified0000_0505 : state0000_0505.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0505 (by kernel_check_true)

def state0000_0506 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(2,1,2),(4,1,7)],[0,5,6,7],863895552⟩

theorem verified0000_0506 : state0000_0506.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0506 (by kernel_check_true)

def state0000_0507 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(2,1,9),(5,0,4)],[0,4,6,7],872742912⟩

theorem verified0000_0507 : state0000_0507.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0507 (by kernel_check_true)

def state0000_0508 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(2,1,8),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0508 : state0000_0508.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0508 (by kernel_check_true)

def state0000_0509 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,8)],[0,4,5,6,7],669253632⟩

private def saved0000_0509 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0508 verified0000_0508 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0509 : state0000_0509.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0509 state0000_0509 (by kernel_check_true)

def state0000_0510 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,2)],[0,4,5,6,7],690880512⟩

private def saved0000_0510 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0500 verified0000_0500 (
    PriceSearch.Saved.insert state0000_0501 verified0000_0501 (
    PriceSearch.Saved.insert state0000_0502 verified0000_0502 (
    PriceSearch.Saved.insert state0000_0503 verified0000_0503 (
    PriceSearch.Saved.insert state0000_0504 verified0000_0504 (
    PriceSearch.Saved.insert state0000_0505 verified0000_0505 (
    PriceSearch.Saved.insert state0000_0506 verified0000_0506 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0510 : state0000_0510.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0510 state0000_0510 (by kernel_check_true)

def state0000_0511 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,5)],[0,4,5,6,7],641728512⟩

theorem verified0000_0511 : state0000_0511.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0512 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,6)],[0,4,5,6,7],641728512⟩

theorem verified0000_0512 : state0000_0512.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0512 (by kernel_check_true)

def state0000_0513 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,7)],[0,4,5,6,7],641728512⟩

theorem verified0000_0513 : state0000_0513.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0513 (by kernel_check_true)

def state0000_0514 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,3)],[0,4,5,6,7],647626752⟩

theorem verified0000_0514 : state0000_0514.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0514 (by kernel_check_true)

def state0000_0515 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,4)],[0,4,5,6,7],647626752⟩

theorem verified0000_0515 : state0000_0515.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0515 (by kernel_check_true)

def state0000_0516 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,1,9)],[0,4,5,6,7],647626752⟩

private def saved0000_0516 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0507 verified0000_0507 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0516 : state0000_0516.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0516 state0000_0516 (by kernel_check_true)

def state0000_0517 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,1,0)],[0,4,5,6,7],610271232⟩

theorem verified0000_0517 : state0000_0517.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0517 (by kernel_check_true)

def state0000_0518 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,9,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0518 : state0000_0518.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0518 (by kernel_check_true)

def state0000_0519 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(2,9,8)],[0,4,5,6,7],559153152⟩

theorem verified0000_0519 : state0000_0519.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0519 (by kernel_check_true)

def state0000_0520 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,3,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0520 : state0000_0520.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0520 (by kernel_check_true)

def state0000_0521 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,4,2)],[0,4,5,6,7],572915712⟩

theorem verified0000_0521 : state0000_0521.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0521 (by kernel_check_true)

def state0000_0522 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,5,2)],[0,4,5,6,7],570949632⟩

theorem verified0000_0522 : state0000_0522.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0522 (by kernel_check_true)

def state0000_0523 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,6,2)],[0,4,5,6,7],570949632⟩

theorem verified0000_0523 : state0000_0523.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0523 (by kernel_check_true)

def state0000_0524 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,7,2)],[0,4,5,6,7],576847872⟩

theorem verified0000_0524 : state0000_0524.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0524 (by kernel_check_true)

def state0000_0525 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,0,2)],[0,4,5,6,7],588644352⟩

theorem verified0000_0525 : state0000_0525.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0525 (by kernel_check_true)

def state0000_0526 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(2,4,8)],[0,4,5,6,7],553254912⟩

theorem verified0000_0526 : state0000_0526.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0526 (by kernel_check_true)

def state0000_0527 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,3)],[0,5,6,7],901251072⟩

theorem verified0000_0527 : state0000_0527.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0527 (by kernel_check_true)

def state0000_0528 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,9,2),(2,1,2),(4,1,10)],[0,5,6,7],843743232⟩

theorem verified0000_0528 : state0000_0528.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0528 (by kernel_check_true)

def state0000_0529 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,5)],[0,5,6,7],840302592⟩

theorem verified0000_0529 : state0000_0529.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0529 (by kernel_check_true)

def state0000_0530 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,6)],[0,5,6,7],840302592⟩

theorem verified0000_0530 : state0000_0530.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0530 (by kernel_check_true)

def state0000_0531 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,7)],[0,5,6,7],840302592⟩

theorem verified0000_0531 : state0000_0531.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0531 (by kernel_check_true)

def state0000_0532 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,8)],[0,5,6,7],840302592⟩

theorem verified0000_0532 : state0000_0532.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0532 (by kernel_check_true)

def state0000_0533 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,2)],[0,5,6,7],842268672⟩

theorem verified0000_0533 : state0000_0533.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0533 (by kernel_check_true)

def state0000_0534 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,2)],[0,4,5,6,7],664338432⟩

private def saved0000_0534 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0527 verified0000_0527 (
    PriceSearch.Saved.insert state0000_0528 verified0000_0528 (
    PriceSearch.Saved.insert state0000_0529 verified0000_0529 (
    PriceSearch.Saved.insert state0000_0530 verified0000_0530 (
    PriceSearch.Saved.insert state0000_0531 verified0000_0531 (
    PriceSearch.Saved.insert state0000_0532 verified0000_0532 (
    PriceSearch.Saved.insert state0000_0533 verified0000_0533 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0534 : state0000_0534.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0534 state0000_0534 (by kernel_check_true)

def state0000_0535 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,9,2),(2,1,10)],[0,4,5,6,7],576356352⟩

theorem verified0000_0535 : state0000_0535.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0535 (by kernel_check_true)

def state0000_0536 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,9,2),(2,10,2)],[0,4,5,6,7],563085312⟩

theorem verified0000_0536 : state0000_0536.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0536 (by kernel_check_true)

def state0000_0537 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,3)],[0,4,5,6,7],576847872⟩

theorem verified0000_0537 : state0000_0537.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0537 (by kernel_check_true)

def state0000_0538 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,4)],[0,4,5,6,7],576847872⟩

theorem verified0000_0538 : state0000_0538.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0538 (by kernel_check_true)

def state0000_0539 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,0)],[0,4,5,6,7],583729152⟩

theorem verified0000_0539 : state0000_0539.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0539 (by kernel_check_true)

def state0000_0540 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,5)],[0,4,5,6,7],576847872⟩

theorem verified0000_0540 : state0000_0540.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0540 (by kernel_check_true)

def state0000_0541 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,6)],[0,4,5,6,7],576847872⟩

theorem verified0000_0541 : state0000_0541.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0541 (by kernel_check_true)

def state0000_0542 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,7)],[0,4,5,6,7],576847872⟩

theorem verified0000_0542 : state0000_0542.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0542 (by kernel_check_true)

def state0000_0543 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,8)],[0,4,5,6,7],576847872⟩

theorem verified0000_0543 : state0000_0543.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0543 (by kernel_check_true)

def state0000_0544 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,9,2)],[0,4,5,6,7],565051392⟩

theorem verified0000_0544 : state0000_0544.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0544 (by kernel_check_true)

def state0000_0545 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,3,2),(2,1,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0545 : state0000_0545.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0545 (by kernel_check_true)

def state0000_0546 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,3,2),(2,1,2),(4,1,9)],[0,5,6,7],844234752⟩

theorem verified0000_0546 : state0000_0546.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0546 (by kernel_check_true)

def state0000_0547 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,3,2),(2,1,2)],[0,4,5,6,7],657457152⟩

private def saved0000_0547 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0545 verified0000_0545 (
    PriceSearch.Saved.insert state0000_0546 verified0000_0546 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_0547 : state0000_0547.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0547 state0000_0547 (by kernel_check_true)

def state0000_0548 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,1,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0548 : state0000_0548.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0548 (by kernel_check_true)

def state0000_0549 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,3,2),(2,9,2)],[0,4,5,6,7],558170112⟩

theorem verified0000_0549 : state0000_0549.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0549 (by kernel_check_true)

def state0000_0550 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,3,2),(2,1,4)],[0,4,5,6,7],584712192⟩

theorem verified0000_0550 : state0000_0550.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0550 (by kernel_check_true)

def state0000_0551 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,3,2),(2,1,0)],[0,4,5,6,7],576847872⟩

theorem verified0000_0551 : state0000_0551.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0551 (by kernel_check_true)

def state0000_0552 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,3,2),(2,1,5)],[0,4,5,6,7],572915712⟩

theorem verified0000_0552 : state0000_0552.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0552 (by kernel_check_true)

def state0000_0553 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,4,2),(2,1,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0553 : state0000_0553.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0553 (by kernel_check_true)

def state0000_0554 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,4,2),(2,1,2),(4,1,9)],[0,5,6,7],837353472⟩

theorem verified0000_0554 : state0000_0554.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0554 (by kernel_check_true)

def state0000_0555 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,4,2),(2,1,2),(4,1,0)],[0,5,6,7],838336512⟩

theorem verified0000_0555 : state0000_0555.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0555 (by kernel_check_true)

def state0000_0556 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,4,2),(2,1,2),(4,1,5)],[0,5,6,7],836370432⟩

theorem verified0000_0556 : state0000_0556.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0556 (by kernel_check_true)

def state0000_0557 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,4,2),(2,1,2),(4,1,6)],[0,5,6,7],836370432⟩

theorem verified0000_0557 : state0000_0557.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0557 (by kernel_check_true)

def state0000_0558 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,4,2),(2,1,2)],[0,4,5,6,7],657457152⟩

private def saved0000_0558 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0553 verified0000_0553 (
    PriceSearch.Saved.insert state0000_0554 verified0000_0554 (
    PriceSearch.Saved.insert state0000_0555 verified0000_0555 (
    PriceSearch.Saved.insert state0000_0556 verified0000_0556 (
    PriceSearch.Saved.insert state0000_0557 verified0000_0557 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))

theorem verified0000_0558 : state0000_0558.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0558 state0000_0558 (by kernel_check_true)

def state0000_0559 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,4,2),(2,1,3)],[0,4,5,6,7],584712192⟩

theorem verified0000_0559 : state0000_0559.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0559 (by kernel_check_true)

def state0000_0560 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,1,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0560 : state0000_0560.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0560 (by kernel_check_true)

def state0000_0561 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,4,2),(2,9,2)],[0,4,5,6,7],558170112⟩

theorem verified0000_0561 : state0000_0561.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0561 (by kernel_check_true)

def state0000_0562 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,4,2),(2,1,0)],[0,4,5,6,7],576847872⟩

theorem verified0000_0562 : state0000_0562.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0562 (by kernel_check_true)

def state0000_0563 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,4,2),(2,1,5)],[0,4,5,6,7],572915712⟩

theorem verified0000_0563 : state0000_0563.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0563 (by kernel_check_true)

def state0000_0564 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,5,2),(2,1,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0564 : state0000_0564.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0564 (by kernel_check_true)

def state0000_0565 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,5,2),(2,1,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0565 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0564 verified0000_0564 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0565 : state0000_0565.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0565 state0000_0565 (by kernel_check_true)

def state0000_0566 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0566 : state0000_0566.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0566 (by kernel_check_true)

def state0000_0567 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,9,2)],[0,4,5,6,7],553254912⟩

theorem verified0000_0567 : state0000_0567.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0567 (by kernel_check_true)

def state0000_0568 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,5,2),(2,1,3)],[0,4,5,6,7],572915712⟩

theorem verified0000_0568 : state0000_0568.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0568 (by kernel_check_true)

def state0000_0569 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,5,2),(2,1,4)],[0,4,5,6,7],572915712⟩

theorem verified0000_0569 : state0000_0569.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0569 (by kernel_check_true)

def state0000_0570 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,5,2),(2,1,0)],[0,4,5,6,7],574881792⟩

theorem verified0000_0570 : state0000_0570.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0570 (by kernel_check_true)

def state0000_0571 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,6,2),(2,1,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0571 : state0000_0571.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0571 (by kernel_check_true)

def state0000_0572 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,6,2),(2,1,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0572 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0571 verified0000_0571 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0572 : state0000_0572.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0572 state0000_0572 (by kernel_check_true)

def state0000_0573 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0573 : state0000_0573.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0573 (by kernel_check_true)

def state0000_0574 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,9,2)],[0,4,5,6,7],553254912⟩

theorem verified0000_0574 : state0000_0574.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0574 (by kernel_check_true)

def state0000_0575 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,6,2),(2,1,3)],[0,4,5,6,7],572915712⟩

theorem verified0000_0575 : state0000_0575.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0575 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0576 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,6,2),(2,1,4)],[0,4,5,6,7],572915712⟩

theorem verified0000_0576 : state0000_0576.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0576 (by kernel_check_true)

def state0000_0577 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,6,2),(2,1,0)],[0,4,5,6,7],574881792⟩

theorem verified0000_0577 : state0000_0577.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0577 (by kernel_check_true)

def state0000_0578 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,7,2),(2,1,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0578 : state0000_0578.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0578 (by kernel_check_true)

def state0000_0579 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,7,2),(2,1,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0579 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0578 verified0000_0578 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0579 : state0000_0579.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0579 state0000_0579 (by kernel_check_true)

def state0000_0580 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0580 : state0000_0580.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0580 (by kernel_check_true)

def state0000_0581 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,9,2)],[0,4,5,6,7],553254912⟩

theorem verified0000_0581 : state0000_0581.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0581 (by kernel_check_true)

def state0000_0582 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,7,2),(2,1,3)],[0,4,5,6,7],572915712⟩

theorem verified0000_0582 : state0000_0582.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0582 (by kernel_check_true)

def state0000_0583 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,7,2),(2,1,4)],[0,4,5,6,7],572915712⟩

theorem verified0000_0583 : state0000_0583.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0583 (by kernel_check_true)

def state0000_0584 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,7,2),(2,1,0)],[0,4,5,6,7],574881792⟩

theorem verified0000_0584 : state0000_0584.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0584 (by kernel_check_true)

def state0000_0585 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,8,2),(2,1,2),(4,1,3)],[0,5,6,7],893386752⟩

theorem verified0000_0585 : state0000_0585.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0585 (by kernel_check_true)

def state0000_0586 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,8,2),(2,1,2)],[0,4,5,6,7],655491072⟩

private def saved0000_0586 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0585 verified0000_0585 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0586 : state0000_0586.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0586 state0000_0586 (by kernel_check_true)

def state0000_0587 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,1,9)],[0,4,5,6,7],573898752⟩

theorem verified0000_0587 : state0000_0587.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0587 (by kernel_check_true)

def state0000_0588 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,8,2),(2,9,2)],[0,4,5,6,7],553254912⟩

theorem verified0000_0588 : state0000_0588.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0588 (by kernel_check_true)

def state0000_0589 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,8,2),(2,1,3)],[0,4,5,6,7],572915712⟩

theorem verified0000_0589 : state0000_0589.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0589 (by kernel_check_true)

def state0000_0590 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,8,2),(2,1,4)],[0,4,5,6,7],572915712⟩

theorem verified0000_0590 : state0000_0590.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0590 (by kernel_check_true)

def state0000_0591 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,8,2),(2,1,0)],[0,4,5,6,7],574881792⟩

theorem verified0000_0591 : state0000_0591.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0591 (by kernel_check_true)

def state0000_0592 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,1,2),(2,1,2)],[0,4,5,6,7],641728512⟩

theorem verified0000_0592 : state0000_0592.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0592 (by kernel_check_true)

def state0000_0593 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],472645632⟩

private def saved0000_0593 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0403 verified0000_0403 (
    PriceSearch.Saved.insert state0000_0404 verified0000_0404 (
    PriceSearch.Saved.insert state0000_0405 verified0000_0405 (
    PriceSearch.Saved.insert state0000_0406 verified0000_0406 (
    PriceSearch.Saved.insert state0000_0407 verified0000_0407 (
    PriceSearch.Saved.insert state0000_0408 verified0000_0408 (
    PriceSearch.Saved.insert state0000_0409 verified0000_0409 (
    PriceSearch.Saved.insert state0000_0410 verified0000_0410 (
    PriceSearch.Saved.insert state0000_0411 verified0000_0411 (
    PriceSearch.Saved.insert state0000_0412 verified0000_0412 (
    PriceSearch.Saved.insert state0000_0413 verified0000_0413 (
    PriceSearch.Saved.insert state0000_0414 verified0000_0414 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))

theorem verified0000_0593 : state0000_0593.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0593 state0000_0593 (by kernel_check_true)

def state0000_0594 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],482476032⟩

private def saved0000_0594 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0319 verified0000_0319 (
    PriceSearch.Saved.insert state0000_0320 verified0000_0320 (
    PriceSearch.Saved.insert state0000_0321 verified0000_0321 (
    PriceSearch.Saved.insert state0000_0322 verified0000_0322 (
    PriceSearch.Saved.insert state0000_0323 verified0000_0323 (
    PriceSearch.Saved.insert state0000_0324 verified0000_0324 (
    PriceSearch.Saved.insert state0000_0325 verified0000_0325 (
    PriceSearch.Saved.insert state0000_0326 verified0000_0326 (
    PriceSearch.Saved.insert state0000_0327 verified0000_0327 (
    PriceSearch.Saved.insert state0000_0328 verified0000_0328 (
    PriceSearch.Saved.insert state0000_0329 verified0000_0329 (
    PriceSearch.Saved.insert state0000_0330 verified0000_0330 (
    PriceSearch.Saved.insert state0000_0331 verified0000_0331 (
    PriceSearch.Saved.insert state0000_0332 verified0000_0332 (
    PriceSearch.Saved.insert state0000_0333 verified0000_0333 (
    PriceSearch.Saved.insert state0000_0334 verified0000_0334 (
    PriceSearch.Saved.insert state0000_0335 verified0000_0335 (
    PriceSearch.Saved.insert state0000_0336 verified0000_0336 (
    PriceSearch.Saved.insert state0000_0337 verified0000_0337 (
    PriceSearch.Saved.insert state0000_0338 verified0000_0338 (
    PriceSearch.Saved.insert state0000_0339 verified0000_0339 (
    PriceSearch.Saved.insert state0000_0340 verified0000_0340 (
    PriceSearch.Saved.insert state0000_0341 verified0000_0341 (
    PriceSearch.Saved.insert state0000_0342 verified0000_0342 (
    PriceSearch.Saved.insert state0000_0343 verified0000_0343 (
    PriceSearch.Saved.insert state0000_0344 verified0000_0344 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))))))))))

theorem verified0000_0594 : state0000_0594.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0594 state0000_0594 (by kernel_check_true)

def state0000_0595 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],476577792⟩

private def saved0000_0595 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0425 verified0000_0425 (
    PriceSearch.Saved.insert state0000_0426 verified0000_0426 (
    PriceSearch.Saved.insert state0000_0427 verified0000_0427 (
    PriceSearch.Saved.insert state0000_0428 verified0000_0428 (
    PriceSearch.Saved.insert state0000_0429 verified0000_0429 (
    PriceSearch.Saved.insert state0000_0430 verified0000_0430 (
    PriceSearch.Saved.insert state0000_0431 verified0000_0431 (
    PriceSearch.Saved.insert state0000_0432 verified0000_0432 (
    PriceSearch.Saved.insert state0000_0433 verified0000_0433 (
    PriceSearch.Saved.insert state0000_0434 verified0000_0434 (
    PriceSearch.Saved.insert state0000_0435 verified0000_0435 (
    PriceSearch.Saved.insert state0000_0436 verified0000_0436 (
    PriceSearch.Saved.insert state0000_0437 verified0000_0437 (
    PriceSearch.Saved.insert state0000_0438 verified0000_0438 (
    PriceSearch.Saved.insert state0000_0439 verified0000_0439 (
    PriceSearch.Saved.insert state0000_0440 verified0000_0440 (
    PriceSearch.Saved.insert state0000_0441 verified0000_0441 (
    PriceSearch.Saved.insert state0000_0442 verified0000_0442 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))

theorem verified0000_0595 : state0000_0595.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0595 state0000_0595 (by kernel_check_true)

def state0000_0596 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],476577792⟩

private def saved0000_0596 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0453 verified0000_0453 (
    PriceSearch.Saved.insert state0000_0454 verified0000_0454 (
    PriceSearch.Saved.insert state0000_0455 verified0000_0455 (
    PriceSearch.Saved.insert state0000_0456 verified0000_0456 (
    PriceSearch.Saved.insert state0000_0457 verified0000_0457 (
    PriceSearch.Saved.insert state0000_0458 verified0000_0458 (
    PriceSearch.Saved.insert state0000_0459 verified0000_0459 (
    PriceSearch.Saved.insert state0000_0460 verified0000_0460 (
    PriceSearch.Saved.insert state0000_0461 verified0000_0461 (
    PriceSearch.Saved.insert state0000_0462 verified0000_0462 (
    PriceSearch.Saved.insert state0000_0463 verified0000_0463 (
    PriceSearch.Saved.insert state0000_0464 verified0000_0464 (
    PriceSearch.Saved.insert state0000_0465 verified0000_0465 (
    PriceSearch.Saved.insert state0000_0466 verified0000_0466 (
    PriceSearch.Saved.insert state0000_0467 verified0000_0467 (
    PriceSearch.Saved.insert state0000_0468 verified0000_0468 (
    PriceSearch.Saved.insert state0000_0469 verified0000_0469 (
    PriceSearch.Saved.insert state0000_0470 verified0000_0470 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))

theorem verified0000_0596 : state0000_0596.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0596 state0000_0596 (by kernel_check_true)

def state0000_0597 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],476577792⟩

private def saved0000_0597 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0481 verified0000_0481 (
    PriceSearch.Saved.insert state0000_0482 verified0000_0482 (
    PriceSearch.Saved.insert state0000_0483 verified0000_0483 (
    PriceSearch.Saved.insert state0000_0484 verified0000_0484 (
    PriceSearch.Saved.insert state0000_0485 verified0000_0485 (
    PriceSearch.Saved.insert state0000_0486 verified0000_0486 (
    PriceSearch.Saved.insert state0000_0487 verified0000_0487 (
    PriceSearch.Saved.insert state0000_0488 verified0000_0488 (
    PriceSearch.Saved.insert state0000_0489 verified0000_0489 (
    PriceSearch.Saved.insert state0000_0490 verified0000_0490 (
    PriceSearch.Saved.insert state0000_0491 verified0000_0491 (
    PriceSearch.Saved.insert state0000_0492 verified0000_0492 (
    PriceSearch.Saved.insert state0000_0493 verified0000_0493 (
    PriceSearch.Saved.insert state0000_0494 verified0000_0494 (
    PriceSearch.Saved.insert state0000_0495 verified0000_0495 (
    PriceSearch.Saved.insert state0000_0496 verified0000_0496 (
    PriceSearch.Saved.insert state0000_0497 verified0000_0497 (
    PriceSearch.Saved.insert state0000_0498 verified0000_0498 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))

theorem verified0000_0597 : state0000_0597.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0597 state0000_0597 (by kernel_check_true)

def state0000_0598 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],476577792⟩

private def saved0000_0598 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0509 verified0000_0509 (
    PriceSearch.Saved.insert state0000_0510 verified0000_0510 (
    PriceSearch.Saved.insert state0000_0511 verified0000_0511 (
    PriceSearch.Saved.insert state0000_0512 verified0000_0512 (
    PriceSearch.Saved.insert state0000_0513 verified0000_0513 (
    PriceSearch.Saved.insert state0000_0514 verified0000_0514 (
    PriceSearch.Saved.insert state0000_0515 verified0000_0515 (
    PriceSearch.Saved.insert state0000_0516 verified0000_0516 (
    PriceSearch.Saved.insert state0000_0517 verified0000_0517 (
    PriceSearch.Saved.insert state0000_0518 verified0000_0518 (
    PriceSearch.Saved.insert state0000_0519 verified0000_0519 (
    PriceSearch.Saved.insert state0000_0520 verified0000_0520 (
    PriceSearch.Saved.insert state0000_0521 verified0000_0521 (
    PriceSearch.Saved.insert state0000_0522 verified0000_0522 (
    PriceSearch.Saved.insert state0000_0523 verified0000_0523 (
    PriceSearch.Saved.insert state0000_0524 verified0000_0524 (
    PriceSearch.Saved.insert state0000_0525 verified0000_0525 (
    PriceSearch.Saved.insert state0000_0526 verified0000_0526 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))))

theorem verified0000_0598 : state0000_0598.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0598 state0000_0598 (by kernel_check_true)

def state0000_0599 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],403832832⟩

private def saved0000_0599 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0592 verified0000_0592 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0599 : state0000_0599.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0599 state0000_0599 (by kernel_check_true)

def state0000_0600 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],478543872⟩

private def saved0000_0600 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0357 verified0000_0357 (
    PriceSearch.Saved.insert state0000_0358 verified0000_0358 (
    PriceSearch.Saved.insert state0000_0359 verified0000_0359 (
    PriceSearch.Saved.insert state0000_0360 verified0000_0360 (
    PriceSearch.Saved.insert state0000_0361 verified0000_0361 (
    PriceSearch.Saved.insert state0000_0362 verified0000_0362 (
    PriceSearch.Saved.insert state0000_0363 verified0000_0363 (
    PriceSearch.Saved.insert state0000_0364 verified0000_0364 (
    PriceSearch.Saved.insert state0000_0365 verified0000_0365 (
    PriceSearch.Saved.insert state0000_0366 verified0000_0366 (
    PriceSearch.Saved.insert state0000_0367 verified0000_0367 (
    PriceSearch.Saved.insert state0000_0368 verified0000_0368 (
    PriceSearch.Saved.insert state0000_0369 verified0000_0369 (
    PriceSearch.Saved.insert state0000_0370 verified0000_0370 (
    PriceSearch.Saved.insert state0000_0371 verified0000_0371 (
    PriceSearch.Saved.insert state0000_0372 verified0000_0372 (
    PriceSearch.Saved.insert state0000_0373 verified0000_0373 (
    PriceSearch.Saved.insert state0000_0374 verified0000_0374 (
    PriceSearch.Saved.insert state0000_0375 verified0000_0375 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))))))))))

theorem verified0000_0600 : state0000_0600.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0600 state0000_0600 (by kernel_check_true)

def state0000_0601 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],529661952⟩

private def saved0000_0601 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0230 verified0000_0230 (
    PriceSearch.Saved.insert state0000_0231 verified0000_0231 (
    PriceSearch.Saved.insert state0000_0232 verified0000_0232 (
    PriceSearch.Saved.insert state0000_0233 verified0000_0233 (
    PriceSearch.Saved.insert state0000_0234 verified0000_0234 (
    PriceSearch.Saved.insert state0000_0235 verified0000_0235 (
    PriceSearch.Saved.insert state0000_0236 verified0000_0236 (
    PriceSearch.Saved.insert state0000_0237 verified0000_0237 (
    PriceSearch.Saved.insert state0000_0238 verified0000_0238 (
    PriceSearch.Saved.insert state0000_0239 verified0000_0239 (
    PriceSearch.Saved.insert state0000_0240 verified0000_0240 (
    PriceSearch.Saved.insert state0000_0241 verified0000_0241 (
    PriceSearch.Saved.insert state0000_0242 verified0000_0242 (
    PriceSearch.Saved.insert state0000_0243 verified0000_0243 (
    PriceSearch.Saved.insert state0000_0244 verified0000_0244 (
    PriceSearch.Saved.insert state0000_0245 verified0000_0245 (
    PriceSearch.Saved.insert state0000_0246 verified0000_0246 (
    PriceSearch.Saved.insert state0000_0247 verified0000_0247 (
    PriceSearch.Saved.insert state0000_0248 verified0000_0248 (
    PriceSearch.Saved.insert state0000_0249 verified0000_0249 (
    PriceSearch.Saved.insert state0000_0250 verified0000_0250 (
    PriceSearch.Saved.insert state0000_0251 verified0000_0251 (
    PriceSearch.Saved.insert state0000_0252 verified0000_0252 (
    PriceSearch.Saved.insert state0000_0253 verified0000_0253 (
    PriceSearch.Saved.insert state0000_0254 verified0000_0254 (
    PriceSearch.Saved.insert state0000_0255 verified0000_0255 (
    PriceSearch.Saved.insert state0000_0256 verified0000_0256 (
    PriceSearch.Saved.insert state0000_0257 verified0000_0257 (
    PriceSearch.Saved.insert state0000_0258 verified0000_0258 (
    PriceSearch.Saved.insert state0000_0259 verified0000_0259 (
    PriceSearch.Saved.insert state0000_0260 verified0000_0260 (
    PriceSearch.Saved.insert state0000_0261 verified0000_0261 (
    PriceSearch.Saved.insert state0000_0262 verified0000_0262 (
    PriceSearch.Saved.insert state0000_0263 verified0000_0263 (
    PriceSearch.Saved.insert state0000_0264 verified0000_0264 (
    PriceSearch.Saved.insert state0000_0265 verified0000_0265 (
    PriceSearch.Saved.insert state0000_0266 verified0000_0266 (
    PriceSearch.Saved.insert state0000_0267 verified0000_0267 (
    PriceSearch.Saved.insert state0000_0268 verified0000_0268 (
    PriceSearch.Saved.insert state0000_0269 verified0000_0269 (
    PriceSearch.Saved.insert state0000_0270 verified0000_0270 (
    PriceSearch.Saved.insert state0000_0271 verified0000_0271 (
    PriceSearch.Saved.insert state0000_0272 verified0000_0272 (
    PriceSearch.Saved.insert state0000_0273 verified0000_0273 (
    PriceSearch.Saved.insert state0000_0274 verified0000_0274 (
    PriceSearch.Saved.insert state0000_0275 verified0000_0275 (
    PriceSearch.Saved.insert state0000_0276 verified0000_0276 (
    PriceSearch.Saved.insert state0000_0277 verified0000_0277 (
    PriceSearch.Saved.insert state0000_0278 verified0000_0278 (
    PriceSearch.Saved.insert state0000_0279 verified0000_0279 (
    PriceSearch.Saved.insert state0000_0280 verified0000_0280 (
    PriceSearch.Saved.insert state0000_0281 verified0000_0281 (
    PriceSearch.Saved.insert state0000_0282 verified0000_0282 (
    PriceSearch.Saved.insert state0000_0283 verified0000_0283 (
    PriceSearch.Saved.insert state0000_0284 verified0000_0284 (
    PriceSearch.Saved.insert state0000_0285 verified0000_0285 (
    PriceSearch.Saved.insert state0000_0286 verified0000_0286 (
    PriceSearch.Saved.insert state0000_0287 verified0000_0287 (
    PriceSearch.Saved.insert state0000_0288 verified0000_0288 (
    PriceSearch.Saved.insert state0000_0289 verified0000_0289 (
    PriceSearch.Saved.insert state0000_0290 verified0000_0290 (
    PriceSearch.Saved.insert state0000_0291 verified0000_0291 (
    PriceSearch.Saved.insert state0000_0292 verified0000_0292 (
    PriceSearch.Saved.insert state0000_0293 verified0000_0293 (
    PriceSearch.Saved.insert state0000_0294 verified0000_0294 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0000_0601 : state0000_0601.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0601 state0000_0601 (by kernel_check_true)

def state0000_0602 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],419561472⟩

private def saved0000_0602 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0558 verified0000_0558 (
    PriceSearch.Saved.insert state0000_0559 verified0000_0559 (
    PriceSearch.Saved.insert state0000_0560 verified0000_0560 (
    PriceSearch.Saved.insert state0000_0561 verified0000_0561 (
    PriceSearch.Saved.insert state0000_0562 verified0000_0562 (
    PriceSearch.Saved.insert state0000_0563 verified0000_0563 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0602 : state0000_0602.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0602 state0000_0602 (by kernel_check_true)

def state0000_0603 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],478543872⟩

private def saved0000_0603 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0383 verified0000_0383 (
    PriceSearch.Saved.insert state0000_0384 verified0000_0384 (
    PriceSearch.Saved.insert state0000_0385 verified0000_0385 (
    PriceSearch.Saved.insert state0000_0386 verified0000_0386 (
    PriceSearch.Saved.insert state0000_0387 verified0000_0387 (
    PriceSearch.Saved.insert state0000_0388 verified0000_0388 (
    PriceSearch.Saved.insert state0000_0389 verified0000_0389 (
    PriceSearch.Saved.insert state0000_0390 verified0000_0390 (
    PriceSearch.Saved.insert state0000_0391 verified0000_0391 (
    PriceSearch.Saved.insert state0000_0392 verified0000_0392 (
    PriceSearch.Saved.insert state0000_0393 verified0000_0393 (
    PriceSearch.Saved.insert state0000_0394 verified0000_0394 (
    PriceSearch.Saved.insert state0000_0395 verified0000_0395 (
    PriceSearch.Saved.insert state0000_0396 verified0000_0396 (
    PriceSearch.Saved.insert state0000_0397 verified0000_0397 (
    PriceSearch.Saved.insert state0000_0398 verified0000_0398 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))))))))))))

theorem verified0000_0603 : state0000_0603.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0603 state0000_0603 (by kernel_check_true)

def state0000_0604 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],419561472⟩

private def saved0000_0604 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0547 verified0000_0547 (
    PriceSearch.Saved.insert state0000_0548 verified0000_0548 (
    PriceSearch.Saved.insert state0000_0549 verified0000_0549 (
    PriceSearch.Saved.insert state0000_0550 verified0000_0550 (
    PriceSearch.Saved.insert state0000_0551 verified0000_0551 (
    PriceSearch.Saved.insert state0000_0552 verified0000_0552 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0604 : state0000_0604.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0604 state0000_0604 (by kernel_check_true)

def state0000_0605 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],417595392⟩

private def saved0000_0605 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0565 verified0000_0565 (
    PriceSearch.Saved.insert state0000_0566 verified0000_0566 (
    PriceSearch.Saved.insert state0000_0567 verified0000_0567 (
    PriceSearch.Saved.insert state0000_0568 verified0000_0568 (
    PriceSearch.Saved.insert state0000_0569 verified0000_0569 (
    PriceSearch.Saved.insert state0000_0570 verified0000_0570 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0605 : state0000_0605.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0605 state0000_0605 (by kernel_check_true)

def state0000_0606 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],417595392⟩

private def saved0000_0606 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0572 verified0000_0572 (
    PriceSearch.Saved.insert state0000_0573 verified0000_0573 (
    PriceSearch.Saved.insert state0000_0574 verified0000_0574 (
    PriceSearch.Saved.insert state0000_0575 verified0000_0575 (
    PriceSearch.Saved.insert state0000_0576 verified0000_0576 (
    PriceSearch.Saved.insert state0000_0577 verified0000_0577 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0606 : state0000_0606.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0606 state0000_0606 (by kernel_check_true)

def state0000_0607 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],417595392⟩

private def saved0000_0607 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0579 verified0000_0579 (
    PriceSearch.Saved.insert state0000_0580 verified0000_0580 (
    PriceSearch.Saved.insert state0000_0581 verified0000_0581 (
    PriceSearch.Saved.insert state0000_0582 verified0000_0582 (
    PriceSearch.Saved.insert state0000_0583 verified0000_0583 (
    PriceSearch.Saved.insert state0000_0584 verified0000_0584 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0607 : state0000_0607.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0607 state0000_0607 (by kernel_check_true)

def state0000_0608 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],417595392⟩

private def saved0000_0608 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0586 verified0000_0586 (
    PriceSearch.Saved.insert state0000_0587 verified0000_0587 (
    PriceSearch.Saved.insert state0000_0588 verified0000_0588 (
    PriceSearch.Saved.insert state0000_0589 verified0000_0589 (
    PriceSearch.Saved.insert state0000_0590 verified0000_0590 (
    PriceSearch.Saved.insert state0000_0591 verified0000_0591 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0608 : state0000_0608.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0608 state0000_0608 (by kernel_check_true)

def state0000_0609 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],426442752⟩

private def saved0000_0609 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0534 verified0000_0534 (
    PriceSearch.Saved.insert state0000_0535 verified0000_0535 (
    PriceSearch.Saved.insert state0000_0536 verified0000_0536 (
    PriceSearch.Saved.insert state0000_0537 verified0000_0537 (
    PriceSearch.Saved.insert state0000_0538 verified0000_0538 (
    PriceSearch.Saved.insert state0000_0539 verified0000_0539 (
    PriceSearch.Saved.insert state0000_0540 verified0000_0540 (
    PriceSearch.Saved.insert state0000_0541 verified0000_0541 (
    PriceSearch.Saved.insert state0000_0542 verified0000_0542 (
    PriceSearch.Saved.insert state0000_0543 verified0000_0543 (
    PriceSearch.Saved.insert state0000_0544 verified0000_0544 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))))

theorem verified0000_0609 : state0000_0609.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0609 state0000_0609 (by kernel_check_true)

def state0000_0610 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,9)],[0,2,4,5,6,7],356646912⟩

theorem verified0000_0610 : state0000_0610.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0610 (by kernel_check_true)

def state0000_0611 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,5)],[0,2,4,5,6,7],368443392⟩

theorem verified0000_0611 : state0000_0611.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0611 (by kernel_check_true)

def state0000_0612 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,6)],[0,2,4,5,6,7],368443392⟩

theorem verified0000_0612 : state0000_0612.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0612 (by kernel_check_true)

def state0000_0613 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0,2,4,5,6,7],368443392⟩

theorem verified0000_0613 : state0000_0613.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0613 (by kernel_check_true)

def state0000_0614 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,8)],[0,2,4,5,6,7],368443392⟩

theorem verified0000_0614 : state0000_0614.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0614 (by kernel_check_true)

def state0000_0615 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,10)],[0,2,4,5,6,7],365494272⟩

theorem verified0000_0615 : state0000_0615.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0615 (by kernel_check_true)

def state0000_0616 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,9)],[0,2,4,5,6,7],365494272⟩

theorem verified0000_0616 : state0000_0616.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0616 (by kernel_check_true)

def state0000_0617 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,1)],[0,2,4,5,6,7],370409472⟩

theorem verified0000_0617 : state0000_0617.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0617 (by kernel_check_true)

def state0000_0618 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0,2,4,5,6,7],365494272⟩

theorem verified0000_0618 : state0000_0618.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0618 (by kernel_check_true)

def state0000_0619 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,1)],[0,2,4,5,6,7],370409472⟩

theorem verified0000_0619 : state0000_0619.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0619 (by kernel_check_true)

def state0000_0620 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,4)],[0,2,4,5,6,7],368443392⟩

theorem verified0000_0620 : state0000_0620.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0620 (by kernel_check_true)

def state0000_0621 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0,2,4,5,6,7],365494272⟩

theorem verified0000_0621 : state0000_0621.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0621 (by kernel_check_true)

def state0000_0622 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,3)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_0622 : state0000_0622.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0622 (by kernel_check_true)

def state0000_0623 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,5)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_0623 : state0000_0623.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0623 (by kernel_check_true)

def state0000_0624 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,6)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_0624 : state0000_0624.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0624 (by kernel_check_true)

def state0000_0625 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,7)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_0625 : state0000_0625.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0625 (by kernel_check_true)

def state0000_0626 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,8)],[0,2,4,5,6,7],350748672⟩

theorem verified0000_0626 : state0000_0626.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0626 (by kernel_check_true)

def state0000_0627 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,5)],[0,2,4,5,6,7],366477312⟩

theorem verified0000_0627 : state0000_0627.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0627 (by kernel_check_true)

def state0000_0628 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,6)],[0,2,4,5,6,7],366477312⟩

theorem verified0000_0628 : state0000_0628.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0628 (by kernel_check_true)

def state0000_0629 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,7)],[0,2,4,5,6,7],366477312⟩

theorem verified0000_0629 : state0000_0629.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0629 (by kernel_check_true)

def state0000_0630 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,8)],[0,2,4,5,6,7],366477312⟩

theorem verified0000_0630 : state0000_0630.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0630 (by kernel_check_true)

def state0000_0631 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,4)],[0,2,4,5,6,7],352714752⟩

theorem verified0000_0631 : state0000_0631.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0631 (by kernel_check_true)

def state0000_0632 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,3)],[0,2,4,5,6,7],368443392⟩

theorem verified0000_0632 : state0000_0632.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0632 (by kernel_check_true)

def state0000_0633 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,1)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_0633 : state0000_0633.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0633 (by kernel_check_true)

def state0000_0634 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,9)],[0,2,4,5,6,7],365494272⟩

theorem verified0000_0634 : state0000_0634.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0634 (by kernel_check_true)

def state0000_0635 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,5)],[0,2,4,5,6,7],366477312⟩

theorem verified0000_0635 : state0000_0635.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0635 (by kernel_check_true)

def state0000_0636 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,6)],[0,2,4,5,6,7],366477312⟩

theorem verified0000_0636 : state0000_0636.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0636 (by kernel_check_true)

def state0000_0637 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,7)],[0,2,4,5,6,7],366477312⟩

theorem verified0000_0637 : state0000_0637.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0637 (by kernel_check_true)

def state0000_0638 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,8)],[0,2,4,5,6,7],366477312⟩

theorem verified0000_0638 : state0000_0638.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0638 (by kernel_check_true)

def state0000_0639 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,9)],[0,2,4,5,6,7],362545152⟩

theorem verified0000_0639 : state0000_0639.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0639 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0640 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,9)],[0,2,4,5,6,7],362545152⟩

theorem verified0000_0640 : state0000_0640.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0640 (by kernel_check_true)

def state0000_0641 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],362545152⟩

theorem verified0000_0641 : state0000_0641.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0641 (by kernel_check_true)

def state0000_0642 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,9)],[0,2,4,5,6,7],362545152⟩

theorem verified0000_0642 : state0000_0642.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0642 (by kernel_check_true)

def state0000_0643 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,6)],[0,2,4,5,6,7],364511232⟩

theorem verified0000_0643 : state0000_0643.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0643 (by kernel_check_true)

def state0000_0644 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,5)],[0,2,4,5,6,7],364511232⟩

theorem verified0000_0644 : state0000_0644.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0644 (by kernel_check_true)

def state0000_0645 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,8)],[0,2,4,5,6,7],364511232⟩

theorem verified0000_0645 : state0000_0645.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0645 (by kernel_check_true)

def state0000_0646 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,7)],[0,2,4,5,6,7],364511232⟩

theorem verified0000_0646 : state0000_0646.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0646 (by kernel_check_true)

def state0000_0647 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,7)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_0647 : state0000_0647.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0647 (by kernel_check_true)

def state0000_0648 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,8)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_0648 : state0000_0648.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0648 (by kernel_check_true)

def state0000_0649 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,5)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_0649 : state0000_0649.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0649 (by kernel_check_true)

def state0000_0650 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,6)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_0650 : state0000_0650.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0650 (by kernel_check_true)

def state0000_0651 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,3)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_0651 : state0000_0651.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0651 (by kernel_check_true)

def state0000_0652 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,3)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_0652 : state0000_0652.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0652 (by kernel_check_true)

def state0000_0653 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,3)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_0653 : state0000_0653.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0653 (by kernel_check_true)

def state0000_0654 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,3)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_0654 : state0000_0654.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0654 (by kernel_check_true)

def state0000_0655 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,8)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_0655 : state0000_0655.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0655 (by kernel_check_true)

def state0000_0656 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,7)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_0656 : state0000_0656.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0656 (by kernel_check_true)

def state0000_0657 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,6)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_0657 : state0000_0657.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0657 (by kernel_check_true)

def state0000_0658 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,5)],[0,2,4,5,6,7],358612992⟩

theorem verified0000_0658 : state0000_0658.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0658 (by kernel_check_true)

def state0000_0659 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,4)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_0659 : state0000_0659.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0659 (by kernel_check_true)

def state0000_0660 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,4)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_0660 : state0000_0660.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0660 (by kernel_check_true)

def state0000_0661 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,4)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_0661 : state0000_0661.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0661 (by kernel_check_true)

def state0000_0662 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,4)],[0,2,4,5,6,7],360579072⟩

theorem verified0000_0662 : state0000_0662.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0662 (by kernel_check_true)

def state0000_0663 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,1)],[0,2,4,5,6,7],362545152⟩

theorem verified0000_0663 : state0000_0663.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0663 (by kernel_check_true)

def state0000_0664 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,1)],[0,2,4,5,6,7],362545152⟩

theorem verified0000_0664 : state0000_0664.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0664 (by kernel_check_true)

def state0000_0665 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,2),(1,0,2),(2,1,2)],[0,4,5,6,7],649592832⟩

theorem verified0000_0665 : state0000_0665.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0665 (by kernel_check_true)

def state0000_0666 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,2)],[0,2,4,5,6,7],407764992⟩

private def saved0000_0666 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0665 verified0000_0665 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0666 : state0000_0666.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0666 state0000_0666 (by kernel_check_true)

def state0000_0667 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,9)],[0,2,4,5,6,7],379256832⟩

theorem verified0000_0667 : state0000_0667.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0667 (by kernel_check_true)

def state0000_0668 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,3)],[0,2,4,5,6,7],378273792⟩

theorem verified0000_0668 : state0000_0668.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0668 (by kernel_check_true)

def state0000_0669 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,4)],[0,2,4,5,6,7],378273792⟩

theorem verified0000_0669 : state0000_0669.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0669 (by kernel_check_true)

def state0000_0670 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,5)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_0670 : state0000_0670.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0670 (by kernel_check_true)

def state0000_0671 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,6)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_0671 : state0000_0671.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0671 (by kernel_check_true)

def state0000_0672 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,7)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_0672 : state0000_0672.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0672 (by kernel_check_true)

def state0000_0673 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,8)],[0,2,4,5,6,7],374341632⟩

theorem verified0000_0673 : state0000_0673.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0673 (by kernel_check_true)

def state0000_0674 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,0,1)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0674 : state0000_0674.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0674 (by kernel_check_true)

def state0000_0675 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,2)],[0,2,4,5,6,7],323223552⟩

theorem verified0000_0675 : state0000_0675.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0675 (by kernel_check_true)

def state0000_0676 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,3,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_0676 : state0000_0676.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0676 (by kernel_check_true)

def state0000_0677 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,4,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_0677 : state0000_0677.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0677 (by kernel_check_true)

def state0000_0678 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,5,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_0678 : state0000_0678.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0678 (by kernel_check_true)

def state0000_0679 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,6,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_0679 : state0000_0679.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0679 (by kernel_check_true)

def state0000_0680 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,7,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_0680 : state0000_0680.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0680 (by kernel_check_true)

def state0000_0681 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,8,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_0681 : state0000_0681.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0681 (by kernel_check_true)

def state0000_0682 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,9,10)],[0,2,4,5,6,7],277512192⟩

theorem verified0000_0682 : state0000_0682.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0682 (by kernel_check_true)

def state0000_0683 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,1,2)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0683 : state0000_0683.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0683 (by kernel_check_true)

def state0000_0684 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,1)],[0,2,4,5,6,7],301596672⟩

theorem verified0000_0684 : state0000_0684.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0684 (by kernel_check_true)

def state0000_0685 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,5)],[0,2,4,5,6,7],279969792⟩

theorem verified0000_0685 : state0000_0685.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0685 (by kernel_check_true)

def state0000_0686 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,6)],[0,2,4,5,6,7],279969792⟩

theorem verified0000_0686 : state0000_0686.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0686 (by kernel_check_true)

def state0000_0687 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,7)],[0,2,4,5,6,7],279969792⟩

theorem verified0000_0687 : state0000_0687.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0687 (by kernel_check_true)

def state0000_0688 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,8)],[0,2,4,5,6,7],279969792⟩

theorem verified0000_0688 : state0000_0688.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0688 (by kernel_check_true)

def state0000_0689 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,9)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0689 : state0000_0689.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0689 (by kernel_check_true)

def state0000_0690 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,9)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0690 : state0000_0690.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0690 (by kernel_check_true)

def state0000_0691 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,3)],[0,2,4,5,6,7],280952832⟩

theorem verified0000_0691 : state0000_0691.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0691 (by kernel_check_true)

def state0000_0692 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,4)],[0,2,4,5,6,7],280952832⟩

theorem verified0000_0692 : state0000_0692.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0692 (by kernel_check_true)

def state0000_0693 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,5,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0693 : state0000_0693.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0693 (by kernel_check_true)

def state0000_0694 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,6,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0694 : state0000_0694.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0694 (by kernel_check_true)

def state0000_0695 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,7,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0695 : state0000_0695.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0695 (by kernel_check_true)

def state0000_0696 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0696 : state0000_0696.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0696 (by kernel_check_true)

def state0000_0697 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,3,1)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_0697 : state0000_0697.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0697 (by kernel_check_true)

def state0000_0698 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,4,1)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_0698 : state0000_0698.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0698 (by kernel_check_true)

def state0000_0699 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,3,4)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_0699 : state0000_0699.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0699 (by kernel_check_true)

def state0000_0700 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,3,5)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0700 : state0000_0700.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0700 (by kernel_check_true)

def state0000_0701 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,3,6)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0701 : state0000_0701.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0701 (by kernel_check_true)

def state0000_0702 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,3,7)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0702 : state0000_0702.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0702 (by kernel_check_true)

def state0000_0703 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,3,8)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0703 : state0000_0703.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0703 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0704 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,4,3)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_0704 : state0000_0704.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0704 (by kernel_check_true)

def state0000_0705 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,4,5)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0705 : state0000_0705.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0705 (by kernel_check_true)

def state0000_0706 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,4,6)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0706 : state0000_0706.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0706 (by kernel_check_true)

def state0000_0707 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,4,7)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0707 : state0000_0707.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0707 (by kernel_check_true)

def state0000_0708 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,4,8)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0708 : state0000_0708.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0708 (by kernel_check_true)

def state0000_0709 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,5,6)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_0709 : state0000_0709.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0709 (by kernel_check_true)

def state0000_0710 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,6,5)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_0710 : state0000_0710.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0710 (by kernel_check_true)

def state0000_0711 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,7,8)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_0711 : state0000_0711.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0711 (by kernel_check_true)

def state0000_0712 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,8,7)],[0,2,4,5,6,7],281935872⟩

theorem verified0000_0712 : state0000_0712.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0712 (by kernel_check_true)

def state0000_0713 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(1,5,1)],[0,2,4,5,6,7],291766272⟩

theorem verified0000_0713 : state0000_0713.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0713 (by kernel_check_true)

def state0000_0714 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,3),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],879624192⟩

theorem verified0000_0714 : state0000_0714.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0714 (by kernel_check_true)

def state0000_0715 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,3),(1,0,2),(2,1,2)],[0,4,5,6,7],667287552⟩

private def saved0000_0715 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0714 verified0000_0714 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0715 : state0000_0715.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0715 state0000_0715 (by kernel_check_true)

def state0000_0716 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,3),(1,0,2),(2,1,3)],[0,4,5,6,7],608305152⟩

theorem verified0000_0716 : state0000_0716.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0716 (by kernel_check_true)

def state0000_0717 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,9)],[0,4,5,6,7],602406912⟩

theorem verified0000_0717 : state0000_0717.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0717 (by kernel_check_true)

def state0000_0718 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,3),(1,0,2),(2,1,4)],[0,4,5,6,7],608305152⟩

theorem verified0000_0718 : state0000_0718.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0718 (by kernel_check_true)

def state0000_0719 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,3),(1,0,2),(2,1,5)],[0,4,5,6,7],596508672⟩

theorem verified0000_0719 : state0000_0719.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0719 (by kernel_check_true)

def state0000_0720 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,3),(1,0,2),(2,1,6)],[0,4,5,6,7],596508672⟩

theorem verified0000_0720 : state0000_0720.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0720 (by kernel_check_true)

def state0000_0721 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,9)],[0,2,4,5,6,7],394002432⟩

theorem verified0000_0721 : state0000_0721.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0721 (by kernel_check_true)

def state0000_0722 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,0,2)],[0,2,4,5,6,7],425459712⟩

private def saved0000_0722 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0715 verified0000_0715 (
    PriceSearch.Saved.insert state0000_0716 verified0000_0716 (
    PriceSearch.Saved.insert state0000_0717 verified0000_0717 (
    PriceSearch.Saved.insert state0000_0718 verified0000_0718 (
    PriceSearch.Saved.insert state0000_0719 verified0000_0719 (
    PriceSearch.Saved.insert state0000_0720 verified0000_0720 (
    PriceSearch.Saved.empty ledger0000 ranks0000))))))

theorem verified0000_0722 : state0000_0722.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0722 state0000_0722 (by kernel_check_true)

def state0000_0723 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,0,4)],[0,2,4,5,6,7],405798912⟩

theorem verified0000_0723 : state0000_0723.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0723 (by kernel_check_true)

def state0000_0724 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,0,3)],[0,2,4,5,6,7],390070272⟩

theorem verified0000_0724 : state0000_0724.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0724 (by kernel_check_true)

def state0000_0725 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,0,5)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0725 : state0000_0725.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0725 (by kernel_check_true)

def state0000_0726 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,0,6)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0726 : state0000_0726.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0726 (by kernel_check_true)

def state0000_0727 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,0,7)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0727 : state0000_0727.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0727 (by kernel_check_true)

def state0000_0728 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,0,8)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0728 : state0000_0728.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0728 (by kernel_check_true)

def state0000_0729 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,0,1)],[0,2,4,5,6,7],384172032⟩

theorem verified0000_0729 : state0000_0729.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0729 (by kernel_check_true)

def state0000_0730 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,2)],[0,2,4,5,6,7],323223552⟩

theorem verified0000_0730 : state0000_0730.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0730 (by kernel_check_true)

def state0000_0731 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,1,2)],[0,2,4,5,6,7],303562752⟩

theorem verified0000_0731 : state0000_0731.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0731 (by kernel_check_true)

def state0000_0732 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,3,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_0732 : state0000_0732.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0732 (by kernel_check_true)

def state0000_0733 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,5,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0000_0733 : state0000_0733.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0733 (by kernel_check_true)

def state0000_0734 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,6,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0000_0734 : state0000_0734.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0734 (by kernel_check_true)

def state0000_0735 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,7,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0000_0735 : state0000_0735.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0735 (by kernel_check_true)

def state0000_0736 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,8,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0000_0736 : state0000_0736.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0736 (by kernel_check_true)

def state0000_0737 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,4,2)],[0,2,4,5,6,7],301596672⟩

theorem verified0000_0737 : state0000_0737.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0737 (by kernel_check_true)

def state0000_0738 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,1,4)],[0,2,4,5,6,7],283901952⟩

theorem verified0000_0738 : state0000_0738.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0738 (by kernel_check_true)

def state0000_0739 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,4)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_0739 : state0000_0739.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0739 (by kernel_check_true)

def state0000_0740 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,1,3)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0740 : state0000_0740.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0740 (by kernel_check_true)

def state0000_0741 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,3,4)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_0741 : state0000_0741.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0741 (by kernel_check_true)

def state0000_0742 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,3)],[0,2,4,5,6,7],278986752⟩

theorem verified0000_0742 : state0000_0742.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0742 (by kernel_check_true)

def state0000_0743 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,9,10)],[0,2,4,5,6,7],276529152⟩

theorem verified0000_0743 : state0000_0743.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0743 (by kernel_check_true)

def state0000_0744 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,9)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_0744 : state0000_0744.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0744 (by kernel_check_true)

def state0000_0745 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0000_0745 : state0000_0745.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0745 (by kernel_check_true)

def state0000_0746 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,5)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0746 : state0000_0746.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0746 (by kernel_check_true)

def state0000_0747 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,6)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0747 : state0000_0747.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0747 (by kernel_check_true)

def state0000_0748 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,7)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0748 : state0000_0748.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0748 (by kernel_check_true)

def state0000_0749 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,8)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0749 : state0000_0749.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0749 (by kernel_check_true)

def state0000_0750 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,3,9)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0750 : state0000_0750.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0750 (by kernel_check_true)

def state0000_0751 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,5,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0751 : state0000_0751.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0751 (by kernel_check_true)

def state0000_0752 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,6,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0752 : state0000_0752.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0752 (by kernel_check_true)

def state0000_0753 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,7,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0753 : state0000_0753.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0753 (by kernel_check_true)

def state0000_0754 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,8,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0754 : state0000_0754.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0754 (by kernel_check_true)

def state0000_0755 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,5,4)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0755 : state0000_0755.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0755 (by kernel_check_true)

def state0000_0756 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,6,4)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0756 : state0000_0756.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0756 (by kernel_check_true)

def state0000_0757 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,7,4)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0757 : state0000_0757.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0757 (by kernel_check_true)

def state0000_0758 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,8,4)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0758 : state0000_0758.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0758 (by kernel_check_true)

def state0000_0759 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,1,5)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0759 : state0000_0759.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0759 (by kernel_check_true)

def state0000_0760 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,1,6)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0760 : state0000_0760.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0760 (by kernel_check_true)

def state0000_0761 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,1,7)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0761 : state0000_0761.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0761 (by kernel_check_true)

def state0000_0762 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,1,8)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0762 : state0000_0762.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0762 (by kernel_check_true)

def state0000_0763 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,3,1)],[0,2,4,5,6,7],279969792⟩

theorem verified0000_0763 : state0000_0763.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0763 (by kernel_check_true)

def state0000_0764 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,4,1)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_0764 : state0000_0764.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0764 (by kernel_check_true)

def state0000_0765 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,3,5)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0765 : state0000_0765.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0765 (by kernel_check_true)

def state0000_0766 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,3,6)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0766 : state0000_0766.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0766 (by kernel_check_true)

def state0000_0767 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,3,7)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0767 : state0000_0767.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0767 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0768 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,3,8)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0768 : state0000_0768.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0768 (by kernel_check_true)

def state0000_0769 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,4,3)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0769 : state0000_0769.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0769 (by kernel_check_true)

def state0000_0770 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,5,6)],[0,2,4,5,6,7],276037632⟩

theorem verified0000_0770 : state0000_0770.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0770 (by kernel_check_true)

def state0000_0771 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,6,5)],[0,2,4,5,6,7],276037632⟩

theorem verified0000_0771 : state0000_0771.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0771 (by kernel_check_true)

def state0000_0772 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(1,7,8)],[0,2,4,5,6,7],276037632⟩

theorem verified0000_0772 : state0000_0772.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0772 (by kernel_check_true)

def state0000_0773 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,4),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],885522432⟩

theorem verified0000_0773 : state0000_0773.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0773 (by kernel_check_true)

def state0000_0774 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,4),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],841285632⟩

theorem verified0000_0774 : state0000_0774.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0774 (by kernel_check_true)

def state0000_0775 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,4),(1,0,2),(2,1,2)],[0,4,5,6,7],667287552⟩

private def saved0000_0775 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0773 verified0000_0773 (
    PriceSearch.Saved.insert state0000_0774 verified0000_0774 (
    PriceSearch.Saved.empty ledger0000 ranks0000))

theorem verified0000_0775 : state0000_0775.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0775 state0000_0775 (by kernel_check_true)

def state0000_0776 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,4),(1,0,2),(2,1,3)],[0,4,5,6,7],608305152⟩

theorem verified0000_0776 : state0000_0776.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0776 (by kernel_check_true)

def state0000_0777 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,9)],[0,4,5,6,7],602406912⟩

theorem verified0000_0777 : state0000_0777.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0777 (by kernel_check_true)

def state0000_0778 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,4),(1,0,2),(2,1,4)],[0,4,5,6,7],608305152⟩

theorem verified0000_0778 : state0000_0778.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0778 (by kernel_check_true)

def state0000_0779 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,4),(1,0,2),(2,1,5)],[0,4,5,6,7],596508672⟩

theorem verified0000_0779 : state0000_0779.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0779 (by kernel_check_true)

def state0000_0780 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,4),(1,0,2),(2,1,6)],[0,4,5,6,7],596508672⟩

theorem verified0000_0780 : state0000_0780.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0780 (by kernel_check_true)

def state0000_0781 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,4),(1,0,2),(2,1,7)],[0,4,5,6,7],596508672⟩

theorem verified0000_0781 : state0000_0781.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0781 (by kernel_check_true)

def state0000_0782 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,9),(2,1,2)],[0,4,5,6,7],602406912⟩

theorem verified0000_0782 : state0000_0782.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0782 (by kernel_check_true)

def state0000_0783 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,4),(1,0,3),(2,1,3)],[0,4,5,6,7],620101632⟩

theorem verified0000_0783 : state0000_0783.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0783 (by kernel_check_true)

def state0000_0784 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,2)],[0,2,4,5,6,7],425459712⟩

private def saved0000_0784 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0775 verified0000_0775 (
    PriceSearch.Saved.insert state0000_0776 verified0000_0776 (
    PriceSearch.Saved.insert state0000_0777 verified0000_0777 (
    PriceSearch.Saved.insert state0000_0778 verified0000_0778 (
    PriceSearch.Saved.insert state0000_0779 verified0000_0779 (
    PriceSearch.Saved.insert state0000_0780 verified0000_0780 (
    PriceSearch.Saved.insert state0000_0781 verified0000_0781 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))

theorem verified0000_0784 : state0000_0784.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0784 state0000_0784 (by kernel_check_true)

def state0000_0785 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,3)],[0,2,4,5,6,7],405798912⟩

private def saved0000_0785 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0783 verified0000_0783 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0785 : state0000_0785.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0785 state0000_0785 (by kernel_check_true)

def state0000_0786 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,9)],[0,2,4,5,6,7],394002432⟩

private def saved0000_0786 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0782 verified0000_0782 (
    PriceSearch.Saved.empty ledger0000 ranks0000)

theorem verified0000_0786 : state0000_0786.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0786 state0000_0786 (by kernel_check_true)

def state0000_0787 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,4)],[0,2,4,5,6,7],390070272⟩

theorem verified0000_0787 : state0000_0787.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0787 (by kernel_check_true)

def state0000_0788 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,5)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0788 : state0000_0788.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0788 (by kernel_check_true)

def state0000_0789 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,6)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0789 : state0000_0789.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0789 (by kernel_check_true)

def state0000_0790 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,7)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0790 : state0000_0790.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0790 (by kernel_check_true)

def state0000_0791 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,8)],[0,2,4,5,6,7],388104192⟩

theorem verified0000_0791 : state0000_0791.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0791 (by kernel_check_true)

def state0000_0792 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,1)],[0,2,4,5,6,7],384172032⟩

theorem verified0000_0792 : state0000_0792.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0792 (by kernel_check_true)

def state0000_0793 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,2)],[0,2,4,5,6,7],323223552⟩

theorem verified0000_0793 : state0000_0793.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0793 (by kernel_check_true)

def state0000_0794 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,1,2)],[0,2,4,5,6,7],303562752⟩

theorem verified0000_0794 : state0000_0794.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0794 (by kernel_check_true)

def state0000_0795 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,5,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0000_0795 : state0000_0795.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0795 (by kernel_check_true)

def state0000_0796 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,6,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0000_0796 : state0000_0796.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0796 (by kernel_check_true)

def state0000_0797 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,7,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0000_0797 : state0000_0797.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0797 (by kernel_check_true)

def state0000_0798 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,8,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0000_0798 : state0000_0798.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0798 (by kernel_check_true)

def state0000_0799 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,4,2)],[0,2,4,5,6,7],313393152⟩

theorem verified0000_0799 : state0000_0799.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0799 (by kernel_check_true)

def state0000_0800 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,3,2)],[0,2,4,5,6,7],301596672⟩

theorem verified0000_0800 : state0000_0800.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0800 (by kernel_check_true)

def state0000_0801 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,1,3)],[0,2,4,5,6,7],283901952⟩

theorem verified0000_0801 : state0000_0801.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0801 (by kernel_check_true)

def state0000_0802 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,3)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_0802 : state0000_0802.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0802 (by kernel_check_true)

def state0000_0803 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,1,4)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0803 : state0000_0803.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0803 (by kernel_check_true)

def state0000_0804 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,4,3)],[0,2,4,5,6,7],293732352⟩

theorem verified0000_0804 : state0000_0804.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0804 (by kernel_check_true)

def state0000_0805 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,4)],[0,2,4,5,6,7],278986752⟩

theorem verified0000_0805 : state0000_0805.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0805 (by kernel_check_true)

def state0000_0806 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,9,10)],[0,2,4,5,6,7],276529152⟩

theorem verified0000_0806 : state0000_0806.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0806 (by kernel_check_true)

def state0000_0807 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,1,9)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_0807 : state0000_0807.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0807 (by kernel_check_true)

def state0000_0808 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0000_0808 : state0000_0808.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0808 (by kernel_check_true)

def state0000_0809 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,5)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0809 : state0000_0809.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0809 (by kernel_check_true)

def state0000_0810 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,6)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0810 : state0000_0810.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0810 (by kernel_check_true)

def state0000_0811 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,7)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0811 : state0000_0811.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0811 (by kernel_check_true)

def state0000_0812 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,9,8)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0812 : state0000_0812.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0812 (by kernel_check_true)

def state0000_0813 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,4,9)],[0,2,4,5,6,7],274071552⟩

theorem verified0000_0813 : state0000_0813.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0813 (by kernel_check_true)

def state0000_0814 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,5,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0814 : state0000_0814.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0814 (by kernel_check_true)

def state0000_0815 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,6,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0815 : state0000_0815.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0815 (by kernel_check_true)

def state0000_0816 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,7,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0816 : state0000_0816.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0816 (by kernel_check_true)

def state0000_0817 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,8,9)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0817 : state0000_0817.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0817 (by kernel_check_true)

def state0000_0818 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,5,3)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0818 : state0000_0818.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0818 (by kernel_check_true)

def state0000_0819 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,6,3)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0819 : state0000_0819.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0819 (by kernel_check_true)

def state0000_0820 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,7,3)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0820 : state0000_0820.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0820 (by kernel_check_true)

def state0000_0821 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,8,3)],[0,2,4,5,6,7],289800192⟩

theorem verified0000_0821 : state0000_0821.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0821 (by kernel_check_true)

def state0000_0822 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,1,5)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0822 : state0000_0822.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0822 (by kernel_check_true)

def state0000_0823 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,1,6)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0823 : state0000_0823.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0823 (by kernel_check_true)

def state0000_0824 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,1,7)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0824 : state0000_0824.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0824 (by kernel_check_true)

def state0000_0825 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,1,8)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0825 : state0000_0825.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0825 (by kernel_check_true)

def state0000_0826 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,3,1)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_0826 : state0000_0826.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0826 (by kernel_check_true)

def state0000_0827 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,4,1)],[0,2,4,5,6,7],279969792⟩

theorem verified0000_0827 : state0000_0827.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0827 (by kernel_check_true)

def state0000_0828 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,3,4)],[0,2,4,5,6,7],264241152⟩

theorem verified0000_0828 : state0000_0828.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0828 (by kernel_check_true)

def state0000_0829 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,4,5)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0829 : state0000_0829.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0829 (by kernel_check_true)

def state0000_0830 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,4,6)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0830 : state0000_0830.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0830 (by kernel_check_true)

def state0000_0831 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,4,7)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0831 : state0000_0831.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0831 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0000_0832 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,4,8)],[0,2,4,5,6,7],272105472⟩

theorem verified0000_0832 : state0000_0832.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0832 (by kernel_check_true)

def state0000_0833 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,5,6)],[0,2,4,5,6,7],276037632⟩

theorem verified0000_0833 : state0000_0833.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0833 (by kernel_check_true)

def state0000_0834 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,6,5)],[0,2,4,5,6,7],276037632⟩

theorem verified0000_0834 : state0000_0834.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0834 (by kernel_check_true)

def state0000_0835 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,7,8)],[0,2,4,5,6,7],276037632⟩

theorem verified0000_0835 : state0000_0835.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0835 (by kernel_check_true)

def state0000_0836 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,9),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],883556352⟩

theorem verified0000_0836 : state0000_0836.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0836 (by kernel_check_true)

def state0000_0837 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,9),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],835878912⟩

theorem verified0000_0837 : state0000_0837.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0837 (by kernel_check_true)

def state0000_0838 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,9),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],831455232⟩

theorem verified0000_0838 : state0000_0838.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0838 (by kernel_check_true)

def state0000_0839 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,2)],[0,4,5,6,7],658440192⟩

private def saved0000_0839 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0836 verified0000_0836 (
    PriceSearch.Saved.insert state0000_0837 verified0000_0837 (
    PriceSearch.Saved.insert state0000_0838 verified0000_0838 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))

theorem verified0000_0839 : state0000_0839.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0839 state0000_0839 (by kernel_check_true)

def state0000_0840 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,9)],[0,4,5,6,7],595525632⟩

theorem verified0000_0840 : state0000_0840.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0840 (by kernel_check_true)

def state0000_0841 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(1,0,2),(2,1,10)],[0,4,5,6,7],590610432⟩

theorem verified0000_0841 : state0000_0841.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0841 (by kernel_check_true)

def state0000_0842 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,3)],[0,4,5,6,7],591593472⟩

theorem verified0000_0842 : state0000_0842.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0842 (by kernel_check_true)

def state0000_0843 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,4)],[0,4,5,6,7],591593472⟩

theorem verified0000_0843 : state0000_0843.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0843 (by kernel_check_true)

def state0000_0844 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,9),(1,0,2),(2,10,2)],[0,4,5,6,7],552763392⟩

theorem verified0000_0844 : state0000_0844.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0844 (by kernel_check_true)

def state0000_0845 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,0)],[0,4,5,6,7],552271872⟩

theorem verified0000_0845 : state0000_0845.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0845 (by kernel_check_true)

def state0000_0846 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,5)],[0,4,5,6,7],584712192⟩

theorem verified0000_0846 : state0000_0846.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0846 (by kernel_check_true)

def state0000_0847 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,9),(1,0,2),(2,1,6)],[0,4,5,6,7],584712192⟩

theorem verified0000_0847 : state0000_0847.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0847 (by kernel_check_true)

def state0000_0848 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,0,10)],[0,2,4,5,6,7],384663552⟩

theorem verified0000_0848 : state0000_0848.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0848 (by kernel_check_true)

def state0000_0849 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,2)],[0,2,4,5,6,7],418578432⟩

private def saved0000_0849 : PriceSearch.Saved ledger0000 ranks0000 :=
  PriceSearch.Saved.insert state0000_0839 verified0000_0839 (
    PriceSearch.Saved.insert state0000_0840 verified0000_0840 (
    PriceSearch.Saved.insert state0000_0841 verified0000_0841 (
    PriceSearch.Saved.insert state0000_0842 verified0000_0842 (
    PriceSearch.Saved.insert state0000_0843 verified0000_0843 (
    PriceSearch.Saved.insert state0000_0844 verified0000_0844 (
    PriceSearch.Saved.insert state0000_0845 verified0000_0845 (
    PriceSearch.Saved.insert state0000_0846 verified0000_0846 (
    PriceSearch.Saved.insert state0000_0847 verified0000_0847 (
    PriceSearch.Saved.empty ledger0000 ranks0000)))))))))

theorem verified0000_0849 : state0000_0849.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0000_ok saved0000_0849 state0000_0849 (by kernel_check_true)

def state0000_0850 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,3)],[0,2,4,5,6,7],386138112⟩

theorem verified0000_0850 : state0000_0850.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0850 (by kernel_check_true)

def state0000_0851 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,4)],[0,2,4,5,6,7],386138112⟩

theorem verified0000_0851 : state0000_0851.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0851 (by kernel_check_true)

def state0000_0852 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,9)],[0,2,4,5,6,7],379256832⟩

theorem verified0000_0852 : state0000_0852.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0852 (by kernel_check_true)

def state0000_0853 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,5)],[0,2,4,5,6,7],379256832⟩

theorem verified0000_0853 : state0000_0853.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0853 (by kernel_check_true)

def state0000_0854 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,6)],[0,2,4,5,6,7],379256832⟩

theorem verified0000_0854 : state0000_0854.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0854 (by kernel_check_true)

def state0000_0855 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,7)],[0,2,4,5,6,7],379256832⟩

theorem verified0000_0855 : state0000_0855.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0855 (by kernel_check_true)

def state0000_0856 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,8)],[0,2,4,5,6,7],379256832⟩

theorem verified0000_0856 : state0000_0856.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0856 (by kernel_check_true)

def state0000_0857 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,1)],[0,2,4,5,6,7],380239872⟩

theorem verified0000_0857 : state0000_0857.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0857 (by kernel_check_true)

def state0000_0858 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,2)],[0,2,4,5,6,7],321257472⟩

theorem verified0000_0858 : state0000_0858.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0858 (by kernel_check_true)

def state0000_0859 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,2)],[0,2,4,5,6,7],323223552⟩

theorem verified0000_0859 : state0000_0859.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0859 (by kernel_check_true)

def state0000_0860 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0000_0860 : state0000_0860.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0860 (by kernel_check_true)

def state0000_0861 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0000_0861 : state0000_0861.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0861 (by kernel_check_true)

def state0000_0862 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,7,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0000_0862 : state0000_0862.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0862 (by kernel_check_true)

def state0000_0863 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0000_0863 : state0000_0863.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0863 (by kernel_check_true)

def state0000_0864 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,2)],[0,2,4,5,6,7],309460992⟩

theorem verified0000_0864 : state0000_0864.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0864 (by kernel_check_true)

def state0000_0865 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,2)],[0,2,4,5,6,7],309460992⟩

theorem verified0000_0865 : state0000_0865.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0865 (by kernel_check_true)

def state0000_0866 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,2)],[0,2,4,5,6,7],296681472⟩

theorem verified0000_0866 : state0000_0866.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0866 (by kernel_check_true)

def state0000_0867 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,9),(1,10,11)],[0,2,4,5,6,7],272596992⟩

theorem verified0000_0867 : state0000_0867.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0867 (by kernel_check_true)

def state0000_0868 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,1,10)],[0,2,4,5,6,7],260800512⟩

theorem verified0000_0868 : state0000_0868.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0868 (by kernel_check_true)

def state0000_0869 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,1)],[0,2,4,5,6,7],284393472⟩

theorem verified0000_0869 : state0000_0869.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0869 (by kernel_check_true)

def state0000_0870 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,5)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0870 : state0000_0870.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0870 (by kernel_check_true)

def state0000_0871 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,6)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0871 : state0000_0871.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0871 (by kernel_check_true)

def state0000_0872 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,7)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0872 : state0000_0872.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0872 (by kernel_check_true)

def state0000_0873 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,8)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0873 : state0000_0873.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0873 (by kernel_check_true)

def state0000_0874 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,3,10)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0874 : state0000_0874.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0874 (by kernel_check_true)

def state0000_0875 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,4,10)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0875 : state0000_0875.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0875 (by kernel_check_true)

def state0000_0876 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,3)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0876 : state0000_0876.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0876 (by kernel_check_true)

def state0000_0877 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,4)],[0,2,4,5,6,7],278003712⟩

theorem verified0000_0877 : state0000_0877.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0877 (by kernel_check_true)

def state0000_0878 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,9,10)],[0,2,4,5,6,7],275546112⟩

theorem verified0000_0878 : state0000_0878.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0878 (by kernel_check_true)

def state0000_0879 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,10,9)],[0,2,4,5,6,7],269647872⟩

theorem verified0000_0879 : state0000_0879.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0879 (by kernel_check_true)

def state0000_0880 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,5,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_0880 : state0000_0880.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0880 (by kernel_check_true)

def state0000_0881 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,6,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_0881 : state0000_0881.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0881 (by kernel_check_true)

def state0000_0882 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,7,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_0882 : state0000_0882.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0882 (by kernel_check_true)

def state0000_0883 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,9),(1,8,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0000_0883 : state0000_0883.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0883 (by kernel_check_true)

def state0000_0884 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,9)],[0,2,4,5,6,7],261292032⟩

theorem verified0000_0884 : state0000_0884.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0884 (by kernel_check_true)

def state0000_0885 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,3)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_0885 : state0000_0885.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0885 (by kernel_check_true)

def state0000_0886 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,1,4)],[0,2,4,5,6,7],262275072⟩

theorem verified0000_0886 : state0000_0886.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0886 (by kernel_check_true)

def state0000_0887 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,1)],[0,2,4,5,6,7],290783232⟩

theorem verified0000_0887 : state0000_0887.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0887 (by kernel_check_true)

def state0000_0888 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,1)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0888 : state0000_0888.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0888 (by kernel_check_true)

def state0000_0889 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,1)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0889 : state0000_0889.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0889 (by kernel_check_true)

def state0000_0890 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,5)],[0,2,4,5,6,7],277020672⟩

theorem verified0000_0890 : state0000_0890.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0890 (by kernel_check_true)

def state0000_0891 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,6)],[0,2,4,5,6,7],277020672⟩

theorem verified0000_0891 : state0000_0891.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0891 (by kernel_check_true)

def state0000_0892 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,7)],[0,2,4,5,6,7],277020672⟩

theorem verified0000_0892 : state0000_0892.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0892 (by kernel_check_true)

def state0000_0893 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,8)],[0,2,4,5,6,7],277020672⟩

theorem verified0000_0893 : state0000_0893.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0893 (by kernel_check_true)

def state0000_0894 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,4)],[0,2,4,5,6,7],275054592⟩

theorem verified0000_0894 : state0000_0894.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0894 (by kernel_check_true)

def state0000_0895 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,5)],[0,2,4,5,6,7],267190272⟩

theorem verified0000_0895 : state0000_0895.Tested ledger0000 ranks0000 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0000 ranks0000 rack0000_ok state0000_0895 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
