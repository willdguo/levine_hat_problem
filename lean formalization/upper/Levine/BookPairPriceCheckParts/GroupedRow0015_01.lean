import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0015_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0448 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,8)],[0,2,3,5,6,7],384172032⟩

theorem verified0015_0448 : state0015_0448.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0448 (by kernel_check_true)

def state0015_0449 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,2)],[0,2,3,5,6,7],388104192⟩

theorem verified0015_0449 : state0015_0449.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0449 (by kernel_check_true)

def state0015_0450 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,6)],[0,2,3,5,6,7],378273792⟩

theorem verified0015_0450 : state0015_0450.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0450 (by kernel_check_true)

def state0015_0451 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,7)],[0,2,3,5,6,7],376307712⟩

theorem verified0015_0451 : state0015_0451.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0451 (by kernel_check_true)

def state0015_0452 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(4,1,4),(6,1,3)],[0,2,3,5,7],625999872⟩

theorem verified0015_0452 : state0015_0452.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0452 (by kernel_check_true)

def state0015_0453 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(4,1,4),(6,1,10)],[0,2,3,5,7],586678272⟩

theorem verified0015_0453 : state0015_0453.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0453 (by kernel_check_true)

def state0015_0454 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(4,1,4),(6,1,9)],[0,2,3,5,7],586678272⟩

theorem verified0015_0454 : state0015_0454.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0454 (by kernel_check_true)

def state0015_0455 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(4,1,4),(6,1,6)],[0,2,3,5,7],587661312⟩

theorem verified0015_0455 : state0015_0455.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0455 (by kernel_check_true)

def state0015_0456 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,4)],[0,2,3,5,6,7],412680192⟩

private def saved0015_0456 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0452 verified0015_0452 (
    PriceSearch.Saved.insert state0015_0453 verified0015_0453 (
    PriceSearch.Saved.insert state0015_0454 verified0015_0454 (
    PriceSearch.Saved.insert state0015_0455 verified0015_0455 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0456 : state0015_0456.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0456 state0015_0456 (by kernel_check_true)

def state0015_0457 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,3)],[0,2,3,5,6,7],389087232⟩

theorem verified0015_0457 : state0015_0457.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0457 (by kernel_check_true)

def state0015_0458 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(4,1,10)],[0,2,3,5,6,7],384172032⟩

theorem verified0015_0458 : state0015_0458.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0458 (by kernel_check_true)

def state0015_0459 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,0)],[0,2,3,5,6,7],376307712⟩

theorem verified0015_0459 : state0015_0459.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0459 (by kernel_check_true)

def state0015_0460 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,9)],[0,2,3,5,6,7],387121152⟩

theorem verified0015_0460 : state0015_0460.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0460 (by kernel_check_true)

def state0015_0461 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,8)],[0,2,3,5,6,7],384172032⟩

theorem verified0015_0461 : state0015_0461.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0461 (by kernel_check_true)

def state0015_0462 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,5)],[0,2,3,5,6,7],382205952⟩

theorem verified0015_0462 : state0015_0462.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0462 (by kernel_check_true)

def state0015_0463 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,2)],[0,2,3,5,6,7],387121152⟩

theorem verified0015_0463 : state0015_0463.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0463 (by kernel_check_true)

def state0015_0464 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,7)],[0,2,3,5,6,7],378273792⟩

theorem verified0015_0464 : state0015_0464.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0464 (by kernel_check_true)

def state0015_0465 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(4,1,6)],[0,2,3,5,6,7],377290752⟩

theorem verified0015_0465 : state0015_0465.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0465 (by kernel_check_true)

def state0015_0466 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(4,1,4),(6,1,3)],[0,2,3,5,7],624033792⟩

theorem verified0015_0466 : state0015_0466.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0466 (by kernel_check_true)

def state0015_0467 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(4,1,4)],[0,2,3,5,6,7],405798912⟩

private def saved0015_0467 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0466 verified0015_0466 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0467 : state0015_0467.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0467 state0015_0467 (by kernel_check_true)

def state0015_0468 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(4,1,3)],[0,2,3,5,6,7],380239872⟩

theorem verified0015_0468 : state0015_0468.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0468 (by kernel_check_true)

def state0015_0469 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(4,1,9)],[0,2,3,5,6,7],380239872⟩

theorem verified0015_0469 : state0015_0469.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0469 (by kernel_check_true)

def state0015_0470 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(4,1,2)],[0,2,3,5,6,7],378273792⟩

theorem verified0015_0470 : state0015_0470.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0470 (by kernel_check_true)

def state0015_0471 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(4,1,0)],[0,2,3,5,6,7],372375552⟩

theorem verified0015_0471 : state0015_0471.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0471 (by kernel_check_true)

def state0015_0472 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(4,1,5)],[0,2,3,5,6,7],378273792⟩

theorem verified0015_0472 : state0015_0472.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0472 (by kernel_check_true)

def state0015_0473 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(4,1,8)],[0,2,3,5,6,7],380239872⟩

theorem verified0015_0473 : state0015_0473.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0473 (by kernel_check_true)

def state0015_0474 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(4,1,7)],[0,2,3,5,6,7],374341632⟩

theorem verified0015_0474 : state0015_0474.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0474 (by kernel_check_true)

def state0015_0475 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(4,1,4),(6,1,3)],[0,2,3,5,7],622067712⟩

theorem verified0015_0475 : state0015_0475.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0475 (by kernel_check_true)

def state0015_0476 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,4)],[0,2,3,5,6,7],407764992⟩

private def saved0015_0476 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0475 verified0015_0475 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0476 : state0015_0476.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0476 state0015_0476 (by kernel_check_true)

def state0015_0477 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,3)],[0,2,3,5,6,7],384172032⟩

theorem verified0015_0477 : state0015_0477.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0477 (by kernel_check_true)

def state0015_0478 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(4,1,9)],[0,2,3,5,6,7],379256832⟩

theorem verified0015_0478 : state0015_0478.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0478 (by kernel_check_true)

def state0015_0479 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,2)],[0,2,3,5,6,7],380239872⟩

theorem verified0015_0479 : state0015_0479.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0479 (by kernel_check_true)

def state0015_0480 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,5)],[0,2,3,5,6,7],374341632⟩

theorem verified0015_0480 : state0015_0480.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0480 (by kernel_check_true)

def state0015_0481 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,8)],[0,2,3,5,6,7],376307712⟩

theorem verified0015_0481 : state0015_0481.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0481 (by kernel_check_true)

def state0015_0482 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,0)],[0,2,3,5,6,7],368443392⟩

theorem verified0015_0482 : state0015_0482.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0482 (by kernel_check_true)

def state0015_0483 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,7)],[0,2,3,5,6,7],376307712⟩

theorem verified0015_0483 : state0015_0483.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0483 (by kernel_check_true)

def state0015_0484 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(4,1,4),(6,1,3)],[0,2,3,5,7],622067712⟩

theorem verified0015_0484 : state0015_0484.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0484 (by kernel_check_true)

def state0015_0485 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(4,1,4)],[0,2,3,5,6,7],407764992⟩

private def saved0015_0485 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0484 verified0015_0484 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0485 : state0015_0485.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0485 state0015_0485 (by kernel_check_true)

def state0015_0486 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(4,1,3)],[0,2,3,5,6,7],384172032⟩

theorem verified0015_0486 : state0015_0486.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0486 (by kernel_check_true)

def state0015_0487 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(4,1,9)],[0,2,3,5,6,7],379256832⟩

theorem verified0015_0487 : state0015_0487.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0487 (by kernel_check_true)

def state0015_0488 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(4,1,2)],[0,2,3,5,6,7],382205952⟩

theorem verified0015_0488 : state0015_0488.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0488 (by kernel_check_true)

def state0015_0489 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(4,1,5)],[0,2,3,5,6,7],376307712⟩

theorem verified0015_0489 : state0015_0489.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0489 (by kernel_check_true)

def state0015_0490 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(4,1,8)],[0,2,3,5,6,7],382205952⟩

theorem verified0015_0490 : state0015_0490.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0490 (by kernel_check_true)

def state0015_0491 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(4,1,0)],[0,2,3,5,6,7],370409472⟩

theorem verified0015_0491 : state0015_0491.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0491 (by kernel_check_true)

def state0015_0492 : PriceSearch.SearchPosition := ⟨6,9,[(1,3,1),(4,1,4)],[0,2,3,5,6,7],394002432⟩

theorem verified0015_0492 : state0015_0492.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0492 (by kernel_check_true)

def state0015_0493 : PriceSearch.SearchPosition := ⟨6,10,[(1,3,1),(4,1,9)],[0,2,3,5,6,7],343867392⟩

theorem verified0015_0493 : state0015_0493.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0493 (by kernel_check_true)

def state0015_0494 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(4,1,4)],[0,2,3,5,6,7],388104192⟩

theorem verified0015_0494 : state0015_0494.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0494 (by kernel_check_true)

def state0015_0495 : PriceSearch.SearchPosition := ⟨6,10,[(1,4,1),(4,1,9)],[0,2,3,5,6,7],355663872⟩

theorem verified0015_0495 : state0015_0495.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0495 (by kernel_check_true)

def state0015_0496 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(4,1,5)],[0,2,3,5,6,7],360579072⟩

theorem verified0015_0496 : state0015_0496.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0496 (by kernel_check_true)

def state0015_0497 : PriceSearch.SearchPosition := ⟨6,9,[(1,4,1),(4,1,8)],[0,2,3,5,6,7],360579072⟩

theorem verified0015_0497 : state0015_0497.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0497 (by kernel_check_true)

def state0015_0498 : PriceSearch.SearchPosition := ⟨5,10,[(1,9,1),(4,1,4),(5,0,3)],[0,2,3,6,7],623050752⟩

theorem verified0015_0498 : state0015_0498.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0498 (by kernel_check_true)

def state0015_0499 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(4,1,4)],[0,2,3,5,6,7],394002432⟩

private def saved0015_0499 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0498 verified0015_0498 (
    PriceSearch.Saved.empty ledger0015 ranks0015)

theorem verified0015_0499 : state0015_0499.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0499 state0015_0499 (by kernel_check_true)

def state0015_0500 : PriceSearch.SearchPosition := ⟨6,11,[(1,9,1),(4,1,10)],[0,2,3,5,6,7],347799552⟩

theorem verified0015_0500 : state0015_0500.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0500 (by kernel_check_true)

def state0015_0501 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(4,1,3)],[0,2,3,5,6,7],342884352⟩

theorem verified0015_0501 : state0015_0501.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0501 (by kernel_check_true)

def state0015_0502 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(4,1,5)],[0,2,3,5,6,7],348782592⟩

theorem verified0015_0502 : state0015_0502.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0502 (by kernel_check_true)

def state0015_0503 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(4,1,8)],[0,2,3,5,6,7],348782592⟩

theorem verified0015_0503 : state0015_0503.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0503 (by kernel_check_true)

def state0015_0504 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(4,1,2)],[0,2,3,5,6,7],341901312⟩

theorem verified0015_0504 : state0015_0504.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0504 (by kernel_check_true)

def state0015_0505 : PriceSearch.SearchPosition := ⟨6,10,[(1,9,1),(4,1,6)],[0,2,3,5,6,7],344850432⟩

theorem verified0015_0505 : state0015_0505.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0505 (by kernel_check_true)

def state0015_0506 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(4,1,4)],[0,2,3,5,6,7],392036352⟩

theorem verified0015_0506 : state0015_0506.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0506 (by kernel_check_true)

def state0015_0507 : PriceSearch.SearchPosition := ⟨6,10,[(1,2,1),(4,1,9)],[0,2,3,5,6,7],340918272⟩

theorem verified0015_0507 : state0015_0507.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0507 (by kernel_check_true)

def state0015_0508 : PriceSearch.SearchPosition := ⟨6,9,[(1,2,1),(4,1,5)],[0,2,3,5,6,7],340918272⟩

theorem verified0015_0508 : state0015_0508.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0508 (by kernel_check_true)

def state0015_0509 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(4,1,4)],[0,2,3,5,6,7],392036352⟩

theorem verified0015_0509 : state0015_0509.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0509 (by kernel_check_true)

def state0015_0510 : PriceSearch.SearchPosition := ⟨6,10,[(1,6,1),(4,1,9)],[0,2,3,5,6,7],347799552⟩

theorem verified0015_0510 : state0015_0510.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0510 (by kernel_check_true)

def state0015_0511 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(4,1,3)],[0,2,3,5,6,7],350748672⟩

theorem verified0015_0511 : state0015_0511.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0512 : PriceSearch.SearchPosition := ⟨6,9,[(1,6,1),(4,1,2)],[0,2,3,5,6,7],350748672⟩

theorem verified0015_0512 : state0015_0512.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0512 (by kernel_check_true)

def state0015_0513 : PriceSearch.SearchPosition := ⟨6,9,[(1,5,1),(4,1,4)],[0,2,3,5,6,7],388104192⟩

theorem verified0015_0513 : state0015_0513.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0513 (by kernel_check_true)

def state0015_0514 : PriceSearch.SearchPosition := ⟨6,10,[(1,5,1),(4,1,9)],[0,2,3,5,6,7],337969152⟩

theorem verified0015_0514 : state0015_0514.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0514 (by kernel_check_true)

def state0015_0515 : PriceSearch.SearchPosition := ⟨6,9,[(1,7,1),(4,1,4)],[0,2,3,5,6,7],388104192⟩

theorem verified0015_0515 : state0015_0515.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0515 (by kernel_check_true)

def state0015_0516 : PriceSearch.SearchPosition := ⟨6,10,[(1,7,1),(4,1,9)],[0,2,3,5,6,7],338952192⟩

theorem verified0015_0516 : state0015_0516.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0516 (by kernel_check_true)

def state0015_0517 : PriceSearch.SearchPosition := ⟨6,9,[(1,8,1),(4,1,4)],[0,2,3,5,6,7],388104192⟩

theorem verified0015_0517 : state0015_0517.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0517 (by kernel_check_true)

def state0015_0518 : PriceSearch.SearchPosition := ⟨6,10,[(1,8,1),(4,1,9)],[0,2,3,5,6,7],337969152⟩

theorem verified0015_0518 : state0015_0518.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0518 (by kernel_check_true)

def state0015_0519 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],193462272⟩

private def saved0015_0519 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0485 verified0015_0485 (
    PriceSearch.Saved.insert state0015_0486 verified0015_0486 (
    PriceSearch.Saved.insert state0015_0487 verified0015_0487 (
    PriceSearch.Saved.insert state0015_0488 verified0015_0488 (
    PriceSearch.Saved.insert state0015_0489 verified0015_0489 (
    PriceSearch.Saved.insert state0015_0490 verified0015_0490 (
    PriceSearch.Saved.insert state0015_0491 verified0015_0491 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))

theorem verified0015_0519 : state0015_0519.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0519 state0015_0519 (by kernel_check_true)

def state0015_0520 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],207224832⟩

private def saved0015_0520 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0412 verified0015_0412 (
    PriceSearch.Saved.insert state0015_0413 verified0015_0413 (
    PriceSearch.Saved.insert state0015_0414 verified0015_0414 (
    PriceSearch.Saved.insert state0015_0415 verified0015_0415 (
    PriceSearch.Saved.insert state0015_0416 verified0015_0416 (
    PriceSearch.Saved.insert state0015_0417 verified0015_0417 (
    PriceSearch.Saved.insert state0015_0418 verified0015_0418 (
    PriceSearch.Saved.insert state0015_0419 verified0015_0419 (
    PriceSearch.Saved.insert state0015_0420 verified0015_0420 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))))

theorem verified0015_0520 : state0015_0520.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0520 state0015_0520 (by kernel_check_true)

def state0015_0521 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],281935872⟩

private def saved0015_0521 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0343 verified0015_0343 (
    PriceSearch.Saved.insert state0015_0344 verified0015_0344 (
    PriceSearch.Saved.insert state0015_0345 verified0015_0345 (
    PriceSearch.Saved.insert state0015_0346 verified0015_0346 (
    PriceSearch.Saved.insert state0015_0347 verified0015_0347 (
    PriceSearch.Saved.insert state0015_0348 verified0015_0348 (
    PriceSearch.Saved.insert state0015_0349 verified0015_0349 (
    PriceSearch.Saved.insert state0015_0350 verified0015_0350 (
    PriceSearch.Saved.insert state0015_0351 verified0015_0351 (
    PriceSearch.Saved.insert state0015_0352 verified0015_0352 (
    PriceSearch.Saved.insert state0015_0353 verified0015_0353 (
    PriceSearch.Saved.insert state0015_0354 verified0015_0354 (
    PriceSearch.Saved.insert state0015_0355 verified0015_0355 (
    PriceSearch.Saved.insert state0015_0356 verified0015_0356 (
    PriceSearch.Saved.insert state0015_0357 verified0015_0357 (
    PriceSearch.Saved.insert state0015_0358 verified0015_0358 (
    PriceSearch.Saved.insert state0015_0359 verified0015_0359 (
    PriceSearch.Saved.insert state0015_0360 verified0015_0360 (
    PriceSearch.Saved.insert state0015_0361 verified0015_0361 (
    PriceSearch.Saved.insert state0015_0362 verified0015_0362 (
    PriceSearch.Saved.insert state0015_0363 verified0015_0363 (
    PriceSearch.Saved.insert state0015_0364 verified0015_0364 (
    PriceSearch.Saved.insert state0015_0365 verified0015_0365 (
    PriceSearch.Saved.insert state0015_0366 verified0015_0366 (
    PriceSearch.Saved.insert state0015_0367 verified0015_0367 (
    PriceSearch.Saved.insert state0015_0368 verified0015_0368 (
    PriceSearch.Saved.insert state0015_0369 verified0015_0369 (
    PriceSearch.Saved.insert state0015_0370 verified0015_0370 (
    PriceSearch.Saved.insert state0015_0371 verified0015_0371 (
    PriceSearch.Saved.insert state0015_0372 verified0015_0372 (
    PriceSearch.Saved.insert state0015_0373 verified0015_0373 (
    PriceSearch.Saved.insert state0015_0374 verified0015_0374 (
    PriceSearch.Saved.insert state0015_0375 verified0015_0375 (
    PriceSearch.Saved.insert state0015_0376 verified0015_0376 (
    PriceSearch.Saved.insert state0015_0377 verified0015_0377 (
    PriceSearch.Saved.insert state0015_0378 verified0015_0378 (
    PriceSearch.Saved.insert state0015_0379 verified0015_0379 (
    PriceSearch.Saved.insert state0015_0380 verified0015_0380 (
    PriceSearch.Saved.insert state0015_0381 verified0015_0381 (
    PriceSearch.Saved.insert state0015_0382 verified0015_0382 (
    PriceSearch.Saved.insert state0015_0383 verified0015_0383 (
    PriceSearch.Saved.insert state0015_0384 verified0015_0384 (
    PriceSearch.Saved.insert state0015_0385 verified0015_0385 (
    PriceSearch.Saved.insert state0015_0386 verified0015_0386 (
    PriceSearch.Saved.insert state0015_0387 verified0015_0387 (
    PriceSearch.Saved.insert state0015_0388 verified0015_0388 (
    PriceSearch.Saved.insert state0015_0389 verified0015_0389 (
    PriceSearch.Saved.insert state0015_0390 verified0015_0390 (
    PriceSearch.Saved.insert state0015_0391 verified0015_0391 (
    PriceSearch.Saved.insert state0015_0392 verified0015_0392 (
    PriceSearch.Saved.insert state0015_0393 verified0015_0393 (
    PriceSearch.Saved.insert state0015_0394 verified0015_0394 (
    PriceSearch.Saved.insert state0015_0395 verified0015_0395 (
    PriceSearch.Saved.insert state0015_0396 verified0015_0396 (
    PriceSearch.Saved.insert state0015_0397 verified0015_0397 (
    PriceSearch.Saved.insert state0015_0398 verified0015_0398 (
    PriceSearch.Saved.insert state0015_0399 verified0015_0399 (
    PriceSearch.Saved.insert state0015_0400 verified0015_0400 (
    PriceSearch.Saved.insert state0015_0401 verified0015_0401 (
    PriceSearch.Saved.insert state0015_0402 verified0015_0402 (
    PriceSearch.Saved.insert state0015_0403 verified0015_0403 (
    PriceSearch.Saved.insert state0015_0404 verified0015_0404 (
    PriceSearch.Saved.insert state0015_0405 verified0015_0405 (
    PriceSearch.Saved.insert state0015_0406 verified0015_0406 (
    PriceSearch.Saved.insert state0015_0407 verified0015_0407 (
    PriceSearch.Saved.insert state0015_0408 verified0015_0408 (
    PriceSearch.Saved.insert state0015_0409 verified0015_0409 (
    PriceSearch.Saved.insert state0015_0410 verified0015_0410 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0015_0521 : state0015_0521.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0521 state0015_0521 (by kernel_check_true)

def state0015_0522 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],207224832⟩

private def saved0015_0522 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0422 verified0015_0422 (
    PriceSearch.Saved.insert state0015_0423 verified0015_0423 (
    PriceSearch.Saved.insert state0015_0424 verified0015_0424 (
    PriceSearch.Saved.insert state0015_0425 verified0015_0425 (
    PriceSearch.Saved.insert state0015_0426 verified0015_0426 (
    PriceSearch.Saved.insert state0015_0427 verified0015_0427 (
    PriceSearch.Saved.insert state0015_0428 verified0015_0428 (
    PriceSearch.Saved.insert state0015_0429 verified0015_0429 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))

theorem verified0015_0522 : state0015_0522.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0522 state0015_0522 (by kernel_check_true)

def state0015_0523 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,1)],[0,2,3,4,5,6,7],167903232⟩

private def saved0015_0523 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0492 verified0015_0492 (
    PriceSearch.Saved.insert state0015_0493 verified0015_0493 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0523 : state0015_0523.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0523 state0015_0523 (by kernel_check_true)

def state0015_0524 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],205258752⟩

private def saved0015_0524 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0433 verified0015_0433 (
    PriceSearch.Saved.insert state0015_0434 verified0015_0434 (
    PriceSearch.Saved.insert state0015_0435 verified0015_0435 (
    PriceSearch.Saved.insert state0015_0436 verified0015_0436 (
    PriceSearch.Saved.insert state0015_0437 verified0015_0437 (
    PriceSearch.Saved.insert state0015_0438 verified0015_0438 (
    PriceSearch.Saved.insert state0015_0439 verified0015_0439 (
    PriceSearch.Saved.insert state0015_0440 verified0015_0440 (
    PriceSearch.Saved.insert state0015_0441 verified0015_0441 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))))

theorem verified0015_0524 : state0015_0524.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0524 state0015_0524 (by kernel_check_true)

def state0015_0525 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,1)],[0,2,3,4,5,6,7],167903232⟩

private def saved0015_0525 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0494 verified0015_0494 (
    PriceSearch.Saved.insert state0015_0495 verified0015_0495 (
    PriceSearch.Saved.insert state0015_0496 verified0015_0496 (
    PriceSearch.Saved.insert state0015_0497 verified0015_0497 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0525 : state0015_0525.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0525 state0015_0525 (by kernel_check_true)

def state0015_0526 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,1)],[0,2,3,4,5,6,7],156106752⟩

private def saved0015_0526 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0517 verified0015_0517 (
    PriceSearch.Saved.insert state0015_0518 verified0015_0518 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0526 : state0015_0526.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0526 state0015_0526 (by kernel_check_true)

def state0015_0527 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],201326592⟩

private def saved0015_0527 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0456 verified0015_0456 (
    PriceSearch.Saved.insert state0015_0457 verified0015_0457 (
    PriceSearch.Saved.insert state0015_0458 verified0015_0458 (
    PriceSearch.Saved.insert state0015_0459 verified0015_0459 (
    PriceSearch.Saved.insert state0015_0460 verified0015_0460 (
    PriceSearch.Saved.insert state0015_0461 verified0015_0461 (
    PriceSearch.Saved.insert state0015_0462 verified0015_0462 (
    PriceSearch.Saved.insert state0015_0463 verified0015_0463 (
    PriceSearch.Saved.insert state0015_0464 verified0015_0464 (
    PriceSearch.Saved.insert state0015_0465 verified0015_0465 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))

theorem verified0015_0527 : state0015_0527.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0527 state0015_0527 (by kernel_check_true)

def state0015_0528 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,1)],[0,2,3,4,5,6,7],163971072⟩

private def saved0015_0528 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0506 verified0015_0506 (
    PriceSearch.Saved.insert state0015_0507 verified0015_0507 (
    PriceSearch.Saved.insert state0015_0508 verified0015_0508 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))

theorem verified0015_0528 : state0015_0528.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0528 state0015_0528 (by kernel_check_true)

def state0015_0529 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,1)],[0,2,3,4,5,6,7],156106752⟩

private def saved0015_0529 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0515 verified0015_0515 (
    PriceSearch.Saved.insert state0015_0516 verified0015_0516 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0529 : state0015_0529.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0529 state0015_0529 (by kernel_check_true)

def state0015_0530 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,1)],[0,2,3,4,5,6,7],156106752⟩

private def saved0015_0530 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0513 verified0015_0513 (
    PriceSearch.Saved.insert state0015_0514 verified0015_0514 (
    PriceSearch.Saved.empty ledger0015 ranks0015))

theorem verified0015_0530 : state0015_0530.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0530 state0015_0530 (by kernel_check_true)

def state0015_0531 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,1)],[0,2,3,4,5,6,7],163971072⟩

private def saved0015_0531 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0509 verified0015_0509 (
    PriceSearch.Saved.insert state0015_0510 verified0015_0510 (
    PriceSearch.Saved.insert state0015_0511 verified0015_0511 (
    PriceSearch.Saved.insert state0015_0512 verified0015_0512 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))

theorem verified0015_0531 : state0015_0531.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0531 state0015_0531 (by kernel_check_true)

def state0015_0532 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],167903232⟩

private def saved0015_0532 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0499 verified0015_0499 (
    PriceSearch.Saved.insert state0015_0500 verified0015_0500 (
    PriceSearch.Saved.insert state0015_0501 verified0015_0501 (
    PriceSearch.Saved.insert state0015_0502 verified0015_0502 (
    PriceSearch.Saved.insert state0015_0503 verified0015_0503 (
    PriceSearch.Saved.insert state0015_0504 verified0015_0504 (
    PriceSearch.Saved.insert state0015_0505 verified0015_0505 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))

theorem verified0015_0532 : state0015_0532.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0532 state0015_0532 (by kernel_check_true)

def state0015_0533 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],201326592⟩

private def saved0015_0533 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0443 verified0015_0443 (
    PriceSearch.Saved.insert state0015_0444 verified0015_0444 (
    PriceSearch.Saved.insert state0015_0445 verified0015_0445 (
    PriceSearch.Saved.insert state0015_0446 verified0015_0446 (
    PriceSearch.Saved.insert state0015_0447 verified0015_0447 (
    PriceSearch.Saved.insert state0015_0448 verified0015_0448 (
    PriceSearch.Saved.insert state0015_0449 verified0015_0449 (
    PriceSearch.Saved.insert state0015_0450 verified0015_0450 (
    PriceSearch.Saved.insert state0015_0451 verified0015_0451 (
    PriceSearch.Saved.empty ledger0015 ranks0015)))))))))

theorem verified0015_0533 : state0015_0533.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0533 state0015_0533 (by kernel_check_true)

def state0015_0534 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],197394432⟩

private def saved0015_0534 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0467 verified0015_0467 (
    PriceSearch.Saved.insert state0015_0468 verified0015_0468 (
    PriceSearch.Saved.insert state0015_0469 verified0015_0469 (
    PriceSearch.Saved.insert state0015_0470 verified0015_0470 (
    PriceSearch.Saved.insert state0015_0471 verified0015_0471 (
    PriceSearch.Saved.insert state0015_0472 verified0015_0472 (
    PriceSearch.Saved.insert state0015_0473 verified0015_0473 (
    PriceSearch.Saved.insert state0015_0474 verified0015_0474 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))

theorem verified0015_0534 : state0015_0534.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0534 state0015_0534 (by kernel_check_true)

def state0015_0535 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],193462272⟩

private def saved0015_0535 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0476 verified0015_0476 (
    PriceSearch.Saved.insert state0015_0477 verified0015_0477 (
    PriceSearch.Saved.insert state0015_0478 verified0015_0478 (
    PriceSearch.Saved.insert state0015_0479 verified0015_0479 (
    PriceSearch.Saved.insert state0015_0480 verified0015_0480 (
    PriceSearch.Saved.insert state0015_0481 verified0015_0481 (
    PriceSearch.Saved.insert state0015_0482 verified0015_0482 (
    PriceSearch.Saved.insert state0015_0483 verified0015_0483 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))

theorem verified0015_0535 : state0015_0535.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0535 state0015_0535 (by kernel_check_true)

def state0015_0536 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,3)],[0,2,3,4,5,6,7],91226112⟩

theorem verified0015_0536 : state0015_0536.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0536 (by kernel_check_true)

def state0015_0537 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,2)],[0,2,3,4,5,6,7],91226112⟩

theorem verified0015_0537 : state0015_0537.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0537 (by kernel_check_true)

def state0015_0538 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,5)],[0,2,3,4,5,6,7],93192192⟩

theorem verified0015_0538 : state0015_0538.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0538 (by kernel_check_true)

def state0015_0539 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,2)],[0,2,3,4,5,6,7],106954752⟩

theorem verified0015_0539 : state0015_0539.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0539 (by kernel_check_true)

def state0015_0540 : PriceSearch.SearchPosition := ⟨7,10,[(1,4,9)],[0,2,3,4,5,6,7],83361792⟩

theorem verified0015_0540 : state0015_0540.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0540 (by kernel_check_true)

def state0015_0541 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,7)],[0,2,3,4,5,6,7],83361792⟩

theorem verified0015_0541 : state0015_0541.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0541 (by kernel_check_true)

def state0015_0542 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,6)],[0,2,3,4,5,6,7],81395712⟩

theorem verified0015_0542 : state0015_0542.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0542 (by kernel_check_true)

def state0015_0543 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,8)],[0,2,3,4,5,6,7],81395712⟩

theorem verified0015_0543 : state0015_0543.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0543 (by kernel_check_true)

def state0015_0544 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,5)],[0,2,3,4,5,6,7],98107392⟩

theorem verified0015_0544 : state0015_0544.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0544 (by kernel_check_true)

def state0015_0545 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,3)],[0,2,3,4,5,6,7],89260032⟩

theorem verified0015_0545 : state0015_0545.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0545 (by kernel_check_true)

def state0015_0546 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,2)],[0,2,3,4,5,6,7],90243072⟩

theorem verified0015_0546 : state0015_0546.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0546 (by kernel_check_true)

def state0015_0547 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,5)],[0,2,3,4,5,6,7],95158272⟩

theorem verified0015_0547 : state0015_0547.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0547 (by kernel_check_true)

def state0015_0548 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,2)],[0,2,3,4,5,6,7],83361792⟩

theorem verified0015_0548 : state0015_0548.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0548 (by kernel_check_true)

def state0015_0549 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,3)],[0,2,3,4,5,6,7],87293952⟩

theorem verified0015_0549 : state0015_0549.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0549 (by kernel_check_true)

def state0015_0550 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,3)],[0,2,3,4,5,6,7],83361792⟩

theorem verified0015_0550 : state0015_0550.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0550 (by kernel_check_true)

def state0015_0551 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,3)],[0,2,3,4,5,6,7],85327872⟩

theorem verified0015_0551 : state0015_0551.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0551 (by kernel_check_true)

def state0015_0552 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,2)],[0,2,3,4,5,6,7],83361792⟩

theorem verified0015_0552 : state0015_0552.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0552 (by kernel_check_true)

def state0015_0553 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,9)],[0,2,3,4,5,6,7],86310912⟩

theorem verified0015_0553 : state0015_0553.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0553 (by kernel_check_true)

def state0015_0554 : PriceSearch.SearchPosition := ⟨7,11,[(1,9,10)],[0,2,3,4,5,6,7],86310912⟩

theorem verified0015_0554 : state0015_0554.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0554 (by kernel_check_true)

def state0015_0555 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,6)],[0,2,3,4,5,6,7],99090432⟩

theorem verified0015_0555 : state0015_0555.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0555 (by kernel_check_true)

def state0015_0556 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,8)],[0,2,3,4,5,6,7],88276992⟩

theorem verified0015_0556 : state0015_0556.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0556 (by kernel_check_true)

def state0015_0557 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,8)],[0,2,3,4,5,6,7],85327872⟩

theorem verified0015_0557 : state0015_0557.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0557 (by kernel_check_true)

def state0015_0558 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,7)],[0,2,3,4,5,6,7],88276992⟩

theorem verified0015_0558 : state0015_0558.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0558 (by kernel_check_true)

def state0015_0559 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,6)],[0,2,3,4,5,6,7],86310912⟩

theorem verified0015_0559 : state0015_0559.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0559 (by kernel_check_true)

def state0015_0560 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,7)],[0,2,3,4,5,6,7],85327872⟩

theorem verified0015_0560 : state0015_0560.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0560 (by kernel_check_true)

def state0015_0561 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,9)],[0,2,3,4,5,6,7],84344832⟩

theorem verified0015_0561 : state0015_0561.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0561 (by kernel_check_true)

def state0015_0562 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,9)],[0,2,3,4,5,6,7],84344832⟩

theorem verified0015_0562 : state0015_0562.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0562 (by kernel_check_true)

def state0015_0563 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,5)],[0,2,3,4,5,6,7],85327872⟩

theorem verified0015_0563 : state0015_0563.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0563 (by kernel_check_true)

def state0015_0564 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,3)],[0,2,3,4,5,6,7],75497472⟩

theorem verified0015_0564 : state0015_0564.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0564 (by kernel_check_true)

def state0015_0565 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,2)],[0,2,3,4,5,6,7],73531392⟩

theorem verified0015_0565 : state0015_0565.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0565 (by kernel_check_true)

def state0015_0566 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,5)],[0,2,3,4,5,6,7],93192192⟩

theorem verified0015_0566 : state0015_0566.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0566 (by kernel_check_true)

def state0015_0567 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,5)],[0,2,3,4,5,6,7],89260032⟩

theorem verified0015_0567 : state0015_0567.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0567 (by kernel_check_true)

def state0015_0568 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,5)],[0,2,3,4,5,6,7],85327872⟩

theorem verified0015_0568 : state0015_0568.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0568 (by kernel_check_true)

def state0015_0569 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,9)],[0,2,3,4,5,6,7],83361792⟩

theorem verified0015_0569 : state0015_0569.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0569 (by kernel_check_true)

def state0015_0570 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,6)],[0,2,3,4,5,6,7],81395712⟩

theorem verified0015_0570 : state0015_0570.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0570 (by kernel_check_true)

def state0015_0571 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,6)],[0,2,3,4,5,6,7],81395712⟩

theorem verified0015_0571 : state0015_0571.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0571 (by kernel_check_true)

def state0015_0572 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,9)],[0,2,3,4,5,6,7],82378752⟩

theorem verified0015_0572 : state0015_0572.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0572 (by kernel_check_true)

def state0015_0573 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,9)],[0,2,3,4,5,6,7],74514432⟩

theorem verified0015_0573 : state0015_0573.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0573 (by kernel_check_true)

def state0015_0574 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,8)],[0,2,3,4,5,6,7],83361792⟩

theorem verified0015_0574 : state0015_0574.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0574 (by kernel_check_true)

def state0015_0575 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,6)],[0,2,3,4,5,6,7],81395712⟩

theorem verified0015_0575 : state0015_0575.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0575 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0015_0576 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,8)],[0,2,3,4,5,6,7],75497472⟩

theorem verified0015_0576 : state0015_0576.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0576 (by kernel_check_true)

def state0015_0577 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,4)],[0,2,3,4,5,6,7],89260032⟩

theorem verified0015_0577 : state0015_0577.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0577 (by kernel_check_true)

def state0015_0578 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,7)],[0,2,3,4,5,6,7],79429632⟩

theorem verified0015_0578 : state0015_0578.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0015 ranks0015 rack0015_ok state0015_0578 (by kernel_check_true)

def state0015_0579 : PriceSearch.SearchPosition := ledger0015.rootPosition

private def saved0015_0579 : PriceSearch.Saved ledger0015 ranks0015 :=
  PriceSearch.Saved.insert state0015_0519 verified0015_0519 (
    PriceSearch.Saved.insert state0015_0520 verified0015_0520 (
    PriceSearch.Saved.insert state0015_0521 verified0015_0521 (
    PriceSearch.Saved.insert state0015_0522 verified0015_0522 (
    PriceSearch.Saved.insert state0015_0523 verified0015_0523 (
    PriceSearch.Saved.insert state0015_0524 verified0015_0524 (
    PriceSearch.Saved.insert state0015_0525 verified0015_0525 (
    PriceSearch.Saved.insert state0015_0526 verified0015_0526 (
    PriceSearch.Saved.insert state0015_0527 verified0015_0527 (
    PriceSearch.Saved.insert state0015_0528 verified0015_0528 (
    PriceSearch.Saved.insert state0015_0529 verified0015_0529 (
    PriceSearch.Saved.insert state0015_0530 verified0015_0530 (
    PriceSearch.Saved.insert state0015_0531 verified0015_0531 (
    PriceSearch.Saved.insert state0015_0532 verified0015_0532 (
    PriceSearch.Saved.insert state0015_0533 verified0015_0533 (
    PriceSearch.Saved.insert state0015_0534 verified0015_0534 (
    PriceSearch.Saved.insert state0015_0535 verified0015_0535 (
    PriceSearch.Saved.insert state0015_0536 verified0015_0536 (
    PriceSearch.Saved.insert state0015_0537 verified0015_0537 (
    PriceSearch.Saved.insert state0015_0538 verified0015_0538 (
    PriceSearch.Saved.insert state0015_0539 verified0015_0539 (
    PriceSearch.Saved.insert state0015_0540 verified0015_0540 (
    PriceSearch.Saved.insert state0015_0541 verified0015_0541 (
    PriceSearch.Saved.insert state0015_0542 verified0015_0542 (
    PriceSearch.Saved.insert state0015_0543 verified0015_0543 (
    PriceSearch.Saved.insert state0015_0544 verified0015_0544 (
    PriceSearch.Saved.insert state0015_0545 verified0015_0545 (
    PriceSearch.Saved.insert state0015_0546 verified0015_0546 (
    PriceSearch.Saved.insert state0015_0547 verified0015_0547 (
    PriceSearch.Saved.insert state0015_0548 verified0015_0548 (
    PriceSearch.Saved.insert state0015_0549 verified0015_0549 (
    PriceSearch.Saved.insert state0015_0550 verified0015_0550 (
    PriceSearch.Saved.insert state0015_0551 verified0015_0551 (
    PriceSearch.Saved.insert state0015_0552 verified0015_0552 (
    PriceSearch.Saved.insert state0015_0553 verified0015_0553 (
    PriceSearch.Saved.insert state0015_0554 verified0015_0554 (
    PriceSearch.Saved.insert state0015_0555 verified0015_0555 (
    PriceSearch.Saved.insert state0015_0556 verified0015_0556 (
    PriceSearch.Saved.insert state0015_0557 verified0015_0557 (
    PriceSearch.Saved.insert state0015_0558 verified0015_0558 (
    PriceSearch.Saved.insert state0015_0559 verified0015_0559 (
    PriceSearch.Saved.insert state0015_0560 verified0015_0560 (
    PriceSearch.Saved.insert state0015_0561 verified0015_0561 (
    PriceSearch.Saved.insert state0015_0562 verified0015_0562 (
    PriceSearch.Saved.insert state0015_0563 verified0015_0563 (
    PriceSearch.Saved.insert state0015_0564 verified0015_0564 (
    PriceSearch.Saved.insert state0015_0565 verified0015_0565 (
    PriceSearch.Saved.insert state0015_0566 verified0015_0566 (
    PriceSearch.Saved.insert state0015_0567 verified0015_0567 (
    PriceSearch.Saved.insert state0015_0568 verified0015_0568 (
    PriceSearch.Saved.insert state0015_0569 verified0015_0569 (
    PriceSearch.Saved.insert state0015_0570 verified0015_0570 (
    PriceSearch.Saved.insert state0015_0571 verified0015_0571 (
    PriceSearch.Saved.insert state0015_0572 verified0015_0572 (
    PriceSearch.Saved.insert state0015_0573 verified0015_0573 (
    PriceSearch.Saved.insert state0015_0574 verified0015_0574 (
    PriceSearch.Saved.insert state0015_0575 verified0015_0575 (
    PriceSearch.Saved.insert state0015_0576 verified0015_0576 (
    PriceSearch.Saved.insert state0015_0577 verified0015_0577 (
    PriceSearch.Saved.insert state0015_0578 verified0015_0578 (
    PriceSearch.Saved.empty ledger0015 ranks0015))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0015_0579 : state0015_0579.Tested ledger0015 ranks0015 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0015_ok saved0015_0579 state0015_0579 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
