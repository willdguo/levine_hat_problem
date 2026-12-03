import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0001_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0448 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,10)],[0,6,7],1061486592⟩

theorem verified0001_0448 : state0001_0448.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0448 (by kernel_check_true)

def state0001_0449 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,8)],[0,6,7],1066401792⟩

theorem verified0001_0449 : state0001_0449.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0449 (by kernel_check_true)

def state0001_0450 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,9)],[0,6,7],1066401792⟩

theorem verified0001_0450 : state0001_0450.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0450 (by kernel_check_true)

def state0001_0451 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,6)],[0,6,7],1064435712⟩

theorem verified0001_0451 : state0001_0451.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0451 (by kernel_check_true)

def state0001_0452 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3),(5,0,7)],[0,6,7],1065418752⟩

theorem verified0001_0452 : state0001_0452.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0452 (by kernel_check_true)

def state0001_0453 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,3)],[0,5,6,7],912064512⟩

private def saved0001_0453 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0446 verified0001_0446 (
    PriceSearch.Saved.insert state0001_0447 verified0001_0447 (
    PriceSearch.Saved.insert state0001_0448 verified0001_0448 (
    PriceSearch.Saved.insert state0001_0449 verified0001_0449 (
    PriceSearch.Saved.insert state0001_0450 verified0001_0450 (
    PriceSearch.Saved.insert state0001_0451 verified0001_0451 (
    PriceSearch.Saved.insert state0001_0452 verified0001_0452 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_0453 : state0001_0453.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0453 state0001_0453 (by kernel_check_true)

def state0001_0454 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,10),(4,1,11)],[0,5,6,7],853573632⟩

theorem verified0001_0454 : state0001_0454.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0454 (by kernel_check_true)

def state0001_0455 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,2)],[0,5,6,7],855539712⟩

theorem verified0001_0455 : state0001_0455.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0455 (by kernel_check_true)

def state0001_0456 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,10)],[0,5,6,7],845217792⟩

theorem verified0001_0456 : state0001_0456.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0456 (by kernel_check_true)

def state0001_0457 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,8)],[0,5,6,7],851116032⟩

theorem verified0001_0457 : state0001_0457.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0457 (by kernel_check_true)

def state0001_0458 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,9)],[0,5,6,7],851116032⟩

theorem verified0001_0458 : state0001_0458.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0458 (by kernel_check_true)

def state0001_0459 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,5)],[0,5,6,7],848658432⟩

theorem verified0001_0459 : state0001_0459.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0459 (by kernel_check_true)

def state0001_0460 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,7)],[0,5,6,7],849641472⟩

theorem verified0001_0460 : state0001_0460.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0460 (by kernel_check_true)

def state0001_0461 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,6)],[0,5,6,7],847675392⟩

theorem verified0001_0461 : state0001_0461.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0461 (by kernel_check_true)

def state0001_0462 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,4)],[0,5,6,7],835878912⟩

theorem verified0001_0462 : state0001_0462.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0462 (by kernel_check_true)

def state0001_0463 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,1,0)],[0,5,6,7],849149952⟩

theorem verified0001_0463 : state0001_0463.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0463 (by kernel_check_true)

def state0001_0464 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,4,3)],[0,5,6,7],802455552⟩

theorem verified0001_0464 : state0001_0464.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0464 (by kernel_check_true)

def state0001_0465 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,1,10),(4,11,3)],[0,5,6,7],804175872⟩

theorem verified0001_0465 : state0001_0465.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0465 (by kernel_check_true)

def state0001_0466 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,10,3)],[0,5,6,7],805404672⟩

theorem verified0001_0466 : state0001_0466.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0466 (by kernel_check_true)

def state0001_0467 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,2,3)],[0,5,6,7],797048832⟩

theorem verified0001_0467 : state0001_0467.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0467 (by kernel_check_true)

def state0001_0468 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,8,3)],[0,5,6,7],800980992⟩

theorem verified0001_0468 : state0001_0468.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0468 (by kernel_check_true)

def state0001_0469 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,9,3)],[0,5,6,7],800980992⟩

theorem verified0001_0469 : state0001_0469.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0469 (by kernel_check_true)

def state0001_0470 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,5,3)],[0,5,6,7],797540352⟩

theorem verified0001_0470 : state0001_0470.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0470 (by kernel_check_true)

def state0001_0471 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,7,3)],[0,5,6,7],800489472⟩

theorem verified0001_0471 : state0001_0471.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0471 (by kernel_check_true)

def state0001_0472 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,6,3)],[0,5,6,7],796557312⟩

theorem verified0001_0472 : state0001_0472.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0472 (by kernel_check_true)

def state0001_0473 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,10),(4,0,3)],[0,5,6,7],789184512⟩

theorem verified0001_0473 : state0001_0473.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0473 (by kernel_check_true)

def state0001_0474 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,3),(5,0,4)],[0,6,7],1100808192⟩

theorem verified0001_0474 : state0001_0474.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0474 (by kernel_check_true)

def state0001_0475 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,3)],[0,5,6,7],883556352⟩

private def saved0001_0475 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0474 verified0001_0474 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0475 : state0001_0475.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0475 state0001_0475 (by kernel_check_true)

def state0001_0476 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,0),(4,1,10)],[0,5,6,7],824573952⟩

theorem verified0001_0476 : state0001_0476.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0476 (by kernel_check_true)

def state0001_0477 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,8)],[0,5,6,7],821624832⟩

theorem verified0001_0477 : state0001_0477.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0477 (by kernel_check_true)

def state0001_0478 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,9)],[0,5,6,7],821624832⟩

theorem verified0001_0478 : state0001_0478.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0478 (by kernel_check_true)

def state0001_0479 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,2)],[0,5,6,7],822607872⟩

theorem verified0001_0479 : state0001_0479.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0479 (by kernel_check_true)

def state0001_0480 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,7)],[0,5,6,7],818675712⟩

theorem verified0001_0480 : state0001_0480.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0480 (by kernel_check_true)

def state0001_0481 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,5)],[0,5,6,7],818675712⟩

theorem verified0001_0481 : state0001_0481.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0481 (by kernel_check_true)

def state0001_0482 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,0),(4,1,6)],[0,5,6,7],816709632⟩

theorem verified0001_0482 : state0001_0482.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0482 (by kernel_check_true)

def state0001_0483 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4),(6,1,4)],[0,7],1342636032⟩

theorem verified0001_0483 : state0001_0483.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0483 (by kernel_check_true)

def state0001_0484 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,4)],[0,6,7],1117519872⟩

private def saved0001_0484 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0483 verified0001_0483 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0484 : state0001_0484.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0484 state0001_0484 (by kernel_check_true)

def state0001_0485 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,10)],[0,6,7],1066401792⟩

theorem verified0001_0485 : state0001_0485.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0485 (by kernel_check_true)

def state0001_0486 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,9)],[0,6,7],1061486592⟩

theorem verified0001_0486 : state0001_0486.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0486 (by kernel_check_true)

def state0001_0487 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,3),(5,0,7)],[0,6,7],1064927232⟩

theorem verified0001_0487 : state0001_0487.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0487 (by kernel_check_true)

def state0001_0488 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,3)],[0,5,6,7],909115392⟩

private def saved0001_0488 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0484 verified0001_0484 (
    PriceSearch.Saved.insert state0001_0485 verified0001_0485 (
    PriceSearch.Saved.insert state0001_0486 verified0001_0486 (
    PriceSearch.Saved.insert state0001_0487 verified0001_0487 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0488 : state0001_0488.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0488 state0001_0488 (by kernel_check_true)

def state0001_0489 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,8),(4,1,10)],[0,5,6,7],851116032⟩

theorem verified0001_0489 : state0001_0489.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0489 (by kernel_check_true)

def state0001_0490 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,2)],[0,5,6,7],853082112⟩

theorem verified0001_0490 : state0001_0490.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0490 (by kernel_check_true)

def state0001_0491 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,9)],[0,5,6,7],849149952⟩

theorem verified0001_0491 : state0001_0491.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0491 (by kernel_check_true)

def state0001_0492 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,7)],[0,5,6,7],847183872⟩

theorem verified0001_0492 : state0001_0492.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0492 (by kernel_check_true)

def state0001_0493 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,6)],[0,5,6,7],844234752⟩

theorem verified0001_0493 : state0001_0493.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0493 (by kernel_check_true)

def state0001_0494 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,8)],[0,5,6,7],840302592⟩

theorem verified0001_0494 : state0001_0494.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0494 (by kernel_check_true)

def state0001_0495 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,5)],[0,5,6,7],847183872⟩

theorem verified0001_0495 : state0001_0495.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0495 (by kernel_check_true)

def state0001_0496 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,0)],[0,5,6,7],846200832⟩

theorem verified0001_0496 : state0001_0496.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0496 (by kernel_check_true)

def state0001_0497 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,1,4)],[0,5,6,7],833421312⟩

theorem verified0001_0497 : state0001_0497.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0497 (by kernel_check_true)

def state0001_0498 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,8),(4,2,3)],[0,5,6,7],794099712⟩

theorem verified0001_0498 : state0001_0498.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0498 (by kernel_check_true)

def state0001_0499 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,4),(6,1,4)],[0,7],1342636032⟩

theorem verified0001_0499 : state0001_0499.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0499 (by kernel_check_true)

def state0001_0500 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,4)],[0,6,7],1117519872⟩

private def saved0001_0500 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0499 verified0001_0499 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0500 : state0001_0500.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0500 state0001_0500 (by kernel_check_true)

def state0001_0501 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,10)],[0,6,7],1066401792⟩

theorem verified0001_0501 : state0001_0501.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0501 (by kernel_check_true)

def state0001_0502 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,8)],[0,6,7],1061486592⟩

theorem verified0001_0502 : state0001_0502.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0502 (by kernel_check_true)

def state0001_0503 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3),(5,0,7)],[0,6,7],1064927232⟩

theorem verified0001_0503 : state0001_0503.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0503 (by kernel_check_true)

def state0001_0504 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3)],[0,5,6,7],909115392⟩

private def saved0001_0504 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0500 verified0001_0500 (
    PriceSearch.Saved.insert state0001_0501 verified0001_0501 (
    PriceSearch.Saved.insert state0001_0502 verified0001_0502 (
    PriceSearch.Saved.insert state0001_0503 verified0001_0503 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0504 : state0001_0504.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0504 state0001_0504 (by kernel_check_true)

def state0001_0505 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,9),(4,1,10)],[0,5,6,7],851116032⟩

theorem verified0001_0505 : state0001_0505.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0505 (by kernel_check_true)

def state0001_0506 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,2)],[0,5,6,7],853082112⟩

theorem verified0001_0506 : state0001_0506.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0506 (by kernel_check_true)

def state0001_0507 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,8)],[0,5,6,7],849149952⟩

theorem verified0001_0507 : state0001_0507.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0507 (by kernel_check_true)

def state0001_0508 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,7)],[0,5,6,7],847183872⟩

theorem verified0001_0508 : state0001_0508.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0508 (by kernel_check_true)

def state0001_0509 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,6)],[0,5,6,7],844234752⟩

theorem verified0001_0509 : state0001_0509.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0509 (by kernel_check_true)

def state0001_0510 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,9)],[0,5,6,7],840302592⟩

theorem verified0001_0510 : state0001_0510.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0510 (by kernel_check_true)

def state0001_0511 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,5)],[0,5,6,7],847183872⟩

theorem verified0001_0511 : state0001_0511.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0512 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,0)],[0,5,6,7],846200832⟩

theorem verified0001_0512 : state0001_0512.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0512 (by kernel_check_true)

def state0001_0513 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,4)],[0,5,6,7],833421312⟩

theorem verified0001_0513 : state0001_0513.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0513 (by kernel_check_true)

def state0001_0514 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,2,3)],[0,5,6,7],794099712⟩

theorem verified0001_0514 : state0001_0514.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0514 (by kernel_check_true)

def state0001_0515 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4),(6,1,4)],[0,7],1341652992⟩

theorem verified0001_0515 : state0001_0515.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0515 (by kernel_check_true)

def state0001_0516 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,4)],[0,6,7],1116536832⟩

private def saved0001_0516 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0515 verified0001_0515 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0516 : state0001_0516.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0516 state0001_0516 (by kernel_check_true)

def state0001_0517 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,10)],[0,6,7],1065418752⟩

theorem verified0001_0517 : state0001_0517.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0517 (by kernel_check_true)

def state0001_0518 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,8)],[0,6,7],1063944192⟩

theorem verified0001_0518 : state0001_0518.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0518 (by kernel_check_true)

def state0001_0519 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,3),(5,0,9)],[0,6,7],1063944192⟩

theorem verified0001_0519 : state0001_0519.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0519 (by kernel_check_true)

def state0001_0520 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,3)],[0,5,6,7],907149312⟩

private def saved0001_0520 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0516 verified0001_0516 (
    PriceSearch.Saved.insert state0001_0517 verified0001_0517 (
    PriceSearch.Saved.insert state0001_0518 verified0001_0518 (
    PriceSearch.Saved.insert state0001_0519 verified0001_0519 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0520 : state0001_0520.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0520 state0001_0520 (by kernel_check_true)

def state0001_0521 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,5),(4,1,10)],[0,5,6,7],848658432⟩

theorem verified0001_0521 : state0001_0521.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0521 (by kernel_check_true)

def state0001_0522 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,2)],[0,5,6,7],850132992⟩

theorem verified0001_0522 : state0001_0522.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0522 (by kernel_check_true)

def state0001_0523 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,7)],[0,5,6,7],843251712⟩

theorem verified0001_0523 : state0001_0523.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0523 (by kernel_check_true)

def state0001_0524 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,8)],[0,5,6,7],847183872⟩

theorem verified0001_0524 : state0001_0524.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0524 (by kernel_check_true)

def state0001_0525 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,9)],[0,5,6,7],847183872⟩

theorem verified0001_0525 : state0001_0525.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0525 (by kernel_check_true)

def state0001_0526 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,6)],[0,5,6,7],847183872⟩

theorem verified0001_0526 : state0001_0526.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0526 (by kernel_check_true)

def state0001_0527 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,5)],[0,5,6,7],835387392⟩

theorem verified0001_0527 : state0001_0527.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0527 (by kernel_check_true)

def state0001_0528 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,0)],[0,5,6,7],843251712⟩

theorem verified0001_0528 : state0001_0528.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0528 (by kernel_check_true)

def state0001_0529 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,5),(4,1,4)],[0,5,6,7],831455232⟩

theorem verified0001_0529 : state0001_0529.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0529 (by kernel_check_true)

def state0001_0530 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4),(6,1,4)],[0,7],1341652992⟩

theorem verified0001_0530 : state0001_0530.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0530 (by kernel_check_true)

def state0001_0531 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,4)],[0,6,7],1116536832⟩

private def saved0001_0531 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0530 verified0001_0530 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0531 : state0001_0531.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0531 state0001_0531 (by kernel_check_true)

def state0001_0532 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,10)],[0,6,7],1064435712⟩

theorem verified0001_0532 : state0001_0532.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0532 (by kernel_check_true)

def state0001_0533 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,7)],[0,6,7],1064435712⟩

theorem verified0001_0533 : state0001_0533.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0533 (by kernel_check_true)

def state0001_0534 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,3),(5,0,8)],[0,6,7],1061978112⟩

theorem verified0001_0534 : state0001_0534.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0534 (by kernel_check_true)

def state0001_0535 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,3)],[0,5,6,7],907149312⟩

private def saved0001_0535 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0531 verified0001_0531 (
    PriceSearch.Saved.insert state0001_0532 verified0001_0532 (
    PriceSearch.Saved.insert state0001_0533 verified0001_0533 (
    PriceSearch.Saved.insert state0001_0534 verified0001_0534 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0535 : state0001_0535.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0535 state0001_0535 (by kernel_check_true)

def state0001_0536 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,6),(4,1,10)],[0,5,6,7],849641472⟩

theorem verified0001_0536 : state0001_0536.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0536 (by kernel_check_true)

def state0001_0537 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,2)],[0,5,6,7],850132992⟩

theorem verified0001_0537 : state0001_0537.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0537 (by kernel_check_true)

def state0001_0538 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,8)],[0,5,6,7],846200832⟩

theorem verified0001_0538 : state0001_0538.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0538 (by kernel_check_true)

def state0001_0539 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,9)],[0,5,6,7],846200832⟩

theorem verified0001_0539 : state0001_0539.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0539 (by kernel_check_true)

def state0001_0540 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,5)],[0,5,6,7],849149952⟩

theorem verified0001_0540 : state0001_0540.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0540 (by kernel_check_true)

def state0001_0541 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,7)],[0,5,6,7],847183872⟩

theorem verified0001_0541 : state0001_0541.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0541 (by kernel_check_true)

def state0001_0542 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,6)],[0,5,6,7],835387392⟩

theorem verified0001_0542 : state0001_0542.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0542 (by kernel_check_true)

def state0001_0543 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,0)],[0,5,6,7],843251712⟩

theorem verified0001_0543 : state0001_0543.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0543 (by kernel_check_true)

def state0001_0544 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,1,4)],[0,5,6,7],831455232⟩

theorem verified0001_0544 : state0001_0544.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0544 (by kernel_check_true)

def state0001_0545 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,6),(4,2,3)],[0,5,6,7],792133632⟩

theorem verified0001_0545 : state0001_0545.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0545 (by kernel_check_true)

def state0001_0546 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4),(6,1,4)],[0,7],1339686912⟩

theorem verified0001_0546 : state0001_0546.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0546 (by kernel_check_true)

def state0001_0547 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,4)],[0,6,7],1114570752⟩

private def saved0001_0547 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0546 verified0001_0546 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0547 : state0001_0547.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0547 state0001_0547 (by kernel_check_true)

def state0001_0548 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,10)],[0,6,7],1063452672⟩

theorem verified0001_0548 : state0001_0548.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0548 (by kernel_check_true)

def state0001_0549 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,8)],[0,6,7],1062961152⟩

theorem verified0001_0549 : state0001_0549.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0549 (by kernel_check_true)

def state0001_0550 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,3),(5,0,9)],[0,6,7],1062961152⟩

theorem verified0001_0550 : state0001_0550.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0550 (by kernel_check_true)

def state0001_0551 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,3)],[0,5,6,7],905183232⟩

private def saved0001_0551 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0547 verified0001_0547 (
    PriceSearch.Saved.insert state0001_0548 verified0001_0548 (
    PriceSearch.Saved.insert state0001_0549 verified0001_0549 (
    PriceSearch.Saved.insert state0001_0550 verified0001_0550 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0551 : state0001_0551.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0551 state0001_0551 (by kernel_check_true)

def state0001_0552 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,7),(4,1,10)],[0,5,6,7],847675392⟩

theorem verified0001_0552 : state0001_0552.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0552 (by kernel_check_true)

def state0001_0553 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,2)],[0,5,6,7],848166912⟩

theorem verified0001_0553 : state0001_0553.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0553 (by kernel_check_true)

def state0001_0554 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,8)],[0,5,6,7],845217792⟩

theorem verified0001_0554 : state0001_0554.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0554 (by kernel_check_true)

def state0001_0555 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,9)],[0,5,6,7],845217792⟩

theorem verified0001_0555 : state0001_0555.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0555 (by kernel_check_true)

def state0001_0556 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,5)],[0,5,6,7],841285632⟩

theorem verified0001_0556 : state0001_0556.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0556 (by kernel_check_true)

def state0001_0557 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,6)],[0,5,6,7],843251712⟩

theorem verified0001_0557 : state0001_0557.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0557 (by kernel_check_true)

def state0001_0558 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,7)],[0,5,6,7],835387392⟩

theorem verified0001_0558 : state0001_0558.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0558 (by kernel_check_true)

def state0001_0559 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,0)],[0,5,6,7],841285632⟩

theorem verified0001_0559 : state0001_0559.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0559 (by kernel_check_true)

def state0001_0560 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,7),(4,1,4)],[0,5,6,7],829489152⟩

theorem verified0001_0560 : state0001_0560.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0560 (by kernel_check_true)

def state0001_0561 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,7),(4,10,3)],[0,5,6,7],799506432⟩

theorem verified0001_0561 : state0001_0561.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0561 (by kernel_check_true)

def state0001_0562 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,3),(5,0,4)],[0,6,7],1082130432⟩

theorem verified0001_0562 : state0001_0562.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0562 (by kernel_check_true)

def state0001_0563 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,3)],[0,5,6,7],882573312⟩

private def saved0001_0563 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0562 verified0001_0562 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0563 : state0001_0563.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0563 state0001_0563 (by kernel_check_true)

def state0001_0564 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,2),(2,10,2),(4,1,11)],[0,5,6,7],821870592⟩

theorem verified0001_0564 : state0001_0564.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0564 (by kernel_check_true)

def state0001_0565 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,8)],[0,5,6,7],820150272⟩

theorem verified0001_0565 : state0001_0565.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0565 (by kernel_check_true)

def state0001_0566 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,9)],[0,5,6,7],820150272⟩

theorem verified0001_0566 : state0001_0566.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0566 (by kernel_check_true)

def state0001_0567 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,7)],[0,5,6,7],819658752⟩

theorem verified0001_0567 : state0001_0567.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0567 (by kernel_check_true)

def state0001_0568 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,2)],[0,5,6,7],818675712⟩

theorem verified0001_0568 : state0001_0568.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0568 (by kernel_check_true)

def state0001_0569 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,10)],[0,5,6,7],817201152⟩

theorem verified0001_0569 : state0001_0569.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0569 (by kernel_check_true)

def state0001_0570 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,0)],[0,5,6,7],818184192⟩

theorem verified0001_0570 : state0001_0570.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0570 (by kernel_check_true)

def state0001_0571 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,5)],[0,5,6,7],816709632⟩

theorem verified0001_0571 : state0001_0571.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0571 (by kernel_check_true)

def state0001_0572 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,6)],[0,5,6,7],817692672⟩

theorem verified0001_0572 : state0001_0572.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0572 (by kernel_check_true)

def state0001_0573 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,10,2),(4,1,4)],[0,5,6,7],814252032⟩

theorem verified0001_0573 : state0001_0573.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0573 (by kernel_check_true)

def state0001_0574 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,3,2),(4,1,3)],[0,5,6,7],875692032⟩

theorem verified0001_0574 : state0001_0574.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0574 (by kernel_check_true)

def state0001_0575 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,3,2),(4,1,10)],[0,5,6,7],819658752⟩

theorem verified0001_0575 : state0001_0575.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0575 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0576 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,3,2),(4,1,8)],[0,5,6,7],817692672⟩

theorem verified0001_0576 : state0001_0576.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0576 (by kernel_check_true)

def state0001_0577 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,3,2),(4,1,9)],[0,5,6,7],817692672⟩

theorem verified0001_0577 : state0001_0577.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0577 (by kernel_check_true)

def state0001_0578 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,3,2),(4,1,2)],[0,5,6,7],814743552⟩

theorem verified0001_0578 : state0001_0578.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0578 (by kernel_check_true)

def state0001_0579 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,3,2),(4,1,5)],[0,5,6,7],815726592⟩

theorem verified0001_0579 : state0001_0579.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0579 (by kernel_check_true)

def state0001_0580 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,3,2),(4,1,7)],[0,5,6,7],815726592⟩

theorem verified0001_0580 : state0001_0580.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0580 (by kernel_check_true)

def state0001_0581 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,3)],[0,5,6,7],875692032⟩

theorem verified0001_0581 : state0001_0581.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0581 (by kernel_check_true)

def state0001_0582 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,4,2),(4,1,10)],[0,5,6,7],818184192⟩

theorem verified0001_0582 : state0001_0582.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0582 (by kernel_check_true)

def state0001_0583 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,2)],[0,5,6,7],816709632⟩

theorem verified0001_0583 : state0001_0583.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0583 (by kernel_check_true)

def state0001_0584 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,0)],[0,5,6,7],816709632⟩

theorem verified0001_0584 : state0001_0584.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0584 (by kernel_check_true)

def state0001_0585 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,8)],[0,5,6,7],817692672⟩

theorem verified0001_0585 : state0001_0585.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0585 (by kernel_check_true)

def state0001_0586 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,9)],[0,5,6,7],817692672⟩

theorem verified0001_0586 : state0001_0586.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0586 (by kernel_check_true)

def state0001_0587 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,7)],[0,5,6,7],817692672⟩

theorem verified0001_0587 : state0001_0587.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0587 (by kernel_check_true)

def state0001_0588 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,4,2),(4,1,5)],[0,5,6,7],815726592⟩

theorem verified0001_0588 : state0001_0588.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0588 (by kernel_check_true)

def state0001_0589 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,8,2),(4,1,3)],[0,5,6,7],878641152⟩

theorem verified0001_0589 : state0001_0589.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0589 (by kernel_check_true)

def state0001_0590 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,8,2),(4,1,10)],[0,5,6,7],818184192⟩

theorem verified0001_0590 : state0001_0590.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0590 (by kernel_check_true)

def state0001_0591 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,8,2),(4,1,9)],[0,5,6,7],816709632⟩

theorem verified0001_0591 : state0001_0591.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0591 (by kernel_check_true)

def state0001_0592 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,8,2),(4,1,7)],[0,5,6,7],816709632⟩

theorem verified0001_0592 : state0001_0592.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0592 (by kernel_check_true)

def state0001_0593 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,8,2),(4,1,2)],[0,5,6,7],813760512⟩

theorem verified0001_0593 : state0001_0593.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0593 (by kernel_check_true)

def state0001_0594 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,8,2),(4,1,0)],[0,5,6,7],813760512⟩

theorem verified0001_0594 : state0001_0594.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0594 (by kernel_check_true)

def state0001_0595 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,8,2),(4,1,8)],[0,5,6,7],811794432⟩

theorem verified0001_0595 : state0001_0595.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0595 (by kernel_check_true)

def state0001_0596 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,3)],[0,5,6,7],878641152⟩

theorem verified0001_0596 : state0001_0596.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0596 (by kernel_check_true)

def state0001_0597 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,9,2),(4,1,10)],[0,5,6,7],818184192⟩

theorem verified0001_0597 : state0001_0597.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0597 (by kernel_check_true)

def state0001_0598 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,8)],[0,5,6,7],816709632⟩

theorem verified0001_0598 : state0001_0598.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0598 (by kernel_check_true)

def state0001_0599 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,7)],[0,5,6,7],816709632⟩

theorem verified0001_0599 : state0001_0599.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0599 (by kernel_check_true)

def state0001_0600 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,2)],[0,5,6,7],813760512⟩

theorem verified0001_0600 : state0001_0600.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0600 (by kernel_check_true)

def state0001_0601 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,0)],[0,5,6,7],813760512⟩

theorem verified0001_0601 : state0001_0601.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0601 (by kernel_check_true)

def state0001_0602 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,9,2),(4,1,9)],[0,5,6,7],811794432⟩

theorem verified0001_0602 : state0001_0602.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0602 (by kernel_check_true)

def state0001_0603 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,5,2),(4,1,3)],[0,5,6,7],875692032⟩

theorem verified0001_0603 : state0001_0603.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0603 (by kernel_check_true)

def state0001_0604 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,5,2),(4,1,10)],[0,5,6,7],813760512⟩

theorem verified0001_0604 : state0001_0604.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0604 (by kernel_check_true)

def state0001_0605 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,5,2),(4,1,7)],[0,5,6,7],812777472⟩

theorem verified0001_0605 : state0001_0605.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0605 (by kernel_check_true)

def state0001_0606 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,5,2),(4,1,6)],[0,5,6,7],808845312⟩

theorem verified0001_0606 : state0001_0606.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0606 (by kernel_check_true)

def state0001_0607 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,5,2),(4,1,2)],[0,5,6,7],809828352⟩

theorem verified0001_0607 : state0001_0607.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0607 (by kernel_check_true)

def state0001_0608 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,5,2),(4,1,0)],[0,5,6,7],809828352⟩

theorem verified0001_0608 : state0001_0608.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0608 (by kernel_check_true)

def state0001_0609 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,6,2),(4,1,3)],[0,5,6,7],875692032⟩

theorem verified0001_0609 : state0001_0609.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0609 (by kernel_check_true)

def state0001_0610 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,6,2),(4,1,10)],[0,5,6,7],816709632⟩

theorem verified0001_0610 : state0001_0610.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0610 (by kernel_check_true)

def state0001_0611 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,6,2),(4,1,8)],[0,5,6,7],815726592⟩

theorem verified0001_0611 : state0001_0611.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0611 (by kernel_check_true)

def state0001_0612 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,6,2),(4,1,9)],[0,5,6,7],815726592⟩

theorem verified0001_0612 : state0001_0612.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0612 (by kernel_check_true)

def state0001_0613 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,6,2),(4,1,5)],[0,5,6,7],810811392⟩

theorem verified0001_0613 : state0001_0613.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0613 (by kernel_check_true)

def state0001_0614 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,6,2),(4,1,2)],[0,5,6,7],809828352⟩

theorem verified0001_0614 : state0001_0614.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0614 (by kernel_check_true)

def state0001_0615 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,7,2),(4,1,3)],[0,5,6,7],871759872⟩

theorem verified0001_0615 : state0001_0615.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0615 (by kernel_check_true)

def state0001_0616 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,7,2),(4,1,10)],[0,5,6,7],812777472⟩

theorem verified0001_0616 : state0001_0616.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0616 (by kernel_check_true)

def state0001_0617 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,7,2),(4,1,8)],[0,5,6,7],811794432⟩

theorem verified0001_0617 : state0001_0617.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0617 (by kernel_check_true)

def state0001_0618 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,7,2),(4,1,9)],[0,5,6,7],811794432⟩

theorem verified0001_0618 : state0001_0618.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0618 (by kernel_check_true)

def state0001_0619 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,7,2),(4,1,5)],[0,5,6,7],808845312⟩

theorem verified0001_0619 : state0001_0619.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0619 (by kernel_check_true)

def state0001_0620 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,0,2),(4,1,3),(5,0,4)],[0,6,7],1068367872⟩

theorem verified0001_0620 : state0001_0620.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0620 (by kernel_check_true)

def state0001_0621 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,0,2),(4,1,3)],[0,5,6,7],872742912⟩

private def saved0001_0621 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0620 verified0001_0620 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0621 : state0001_0621.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0621 state0001_0621 (by kernel_check_true)

def state0001_0622 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,0,2),(4,1,10)],[0,5,6,7],815235072⟩

theorem verified0001_0622 : state0001_0622.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0622 (by kernel_check_true)

def state0001_0623 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,0,2),(4,1,8)],[0,5,6,7],812777472⟩

theorem verified0001_0623 : state0001_0623.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0623 (by kernel_check_true)

def state0001_0624 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,0,2),(4,1,9)],[0,5,6,7],812777472⟩

theorem verified0001_0624 : state0001_0624.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0624 (by kernel_check_true)

def state0001_0625 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,0,2),(4,1,2)],[0,5,6,7],806879232⟩

theorem verified0001_0625 : state0001_0625.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0625 (by kernel_check_true)

def state0001_0626 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,0,2),(4,1,4)],[0,5,6,7],809828352⟩

theorem verified0001_0626 : state0001_0626.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0626 (by kernel_check_true)

def state0001_0627 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],683999232⟩

private def saved0001_0627 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0520 verified0001_0520 (
    PriceSearch.Saved.insert state0001_0521 verified0001_0521 (
    PriceSearch.Saved.insert state0001_0522 verified0001_0522 (
    PriceSearch.Saved.insert state0001_0523 verified0001_0523 (
    PriceSearch.Saved.insert state0001_0524 verified0001_0524 (
    PriceSearch.Saved.insert state0001_0525 verified0001_0525 (
    PriceSearch.Saved.insert state0001_0526 verified0001_0526 (
    PriceSearch.Saved.insert state0001_0527 verified0001_0527 (
    PriceSearch.Saved.insert state0001_0528 verified0001_0528 (
    PriceSearch.Saved.insert state0001_0529 verified0001_0529 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_0627 : state0001_0627.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0627 state0001_0627 (by kernel_check_true)

def state0001_0628 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],686948352⟩

private def saved0001_0628 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0488 verified0001_0488 (
    PriceSearch.Saved.insert state0001_0489 verified0001_0489 (
    PriceSearch.Saved.insert state0001_0490 verified0001_0490 (
    PriceSearch.Saved.insert state0001_0491 verified0001_0491 (
    PriceSearch.Saved.insert state0001_0492 verified0001_0492 (
    PriceSearch.Saved.insert state0001_0493 verified0001_0493 (
    PriceSearch.Saved.insert state0001_0494 verified0001_0494 (
    PriceSearch.Saved.insert state0001_0495 verified0001_0495 (
    PriceSearch.Saved.insert state0001_0496 verified0001_0496 (
    PriceSearch.Saved.insert state0001_0497 verified0001_0497 (
    PriceSearch.Saved.insert state0001_0498 verified0001_0498 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0628 : state0001_0628.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0628 state0001_0628 (by kernel_check_true)

def state0001_0629 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],686948352⟩

private def saved0001_0629 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0504 verified0001_0504 (
    PriceSearch.Saved.insert state0001_0505 verified0001_0505 (
    PriceSearch.Saved.insert state0001_0506 verified0001_0506 (
    PriceSearch.Saved.insert state0001_0507 verified0001_0507 (
    PriceSearch.Saved.insert state0001_0508 verified0001_0508 (
    PriceSearch.Saved.insert state0001_0509 verified0001_0509 (
    PriceSearch.Saved.insert state0001_0510 verified0001_0510 (
    PriceSearch.Saved.insert state0001_0511 verified0001_0511 (
    PriceSearch.Saved.insert state0001_0512 verified0001_0512 (
    PriceSearch.Saved.insert state0001_0513 verified0001_0513 (
    PriceSearch.Saved.insert state0001_0514 verified0001_0514 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0629 : state0001_0629.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0629 state0001_0629 (by kernel_check_true)

def state0001_0630 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],690880512⟩

private def saved0001_0630 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0427 verified0001_0427 (
    PriceSearch.Saved.insert state0001_0428 verified0001_0428 (
    PriceSearch.Saved.insert state0001_0429 verified0001_0429 (
    PriceSearch.Saved.insert state0001_0430 verified0001_0430 (
    PriceSearch.Saved.insert state0001_0431 verified0001_0431 (
    PriceSearch.Saved.insert state0001_0432 verified0001_0432 (
    PriceSearch.Saved.insert state0001_0433 verified0001_0433 (
    PriceSearch.Saved.insert state0001_0434 verified0001_0434 (
    PriceSearch.Saved.insert state0001_0435 verified0001_0435 (
    PriceSearch.Saved.insert state0001_0436 verified0001_0436 (
    PriceSearch.Saved.insert state0001_0437 verified0001_0437 (
    PriceSearch.Saved.insert state0001_0438 verified0001_0438 (
    PriceSearch.Saved.insert state0001_0439 verified0001_0439 (
    PriceSearch.Saved.insert state0001_0440 verified0001_0440 (
    PriceSearch.Saved.insert state0001_0441 verified0001_0441 (
    PriceSearch.Saved.insert state0001_0442 verified0001_0442 (
    PriceSearch.Saved.insert state0001_0443 verified0001_0443 (
    PriceSearch.Saved.insert state0001_0444 verified0001_0444 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))

theorem verified0001_0630 : state0001_0630.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0630 state0001_0630 (by kernel_check_true)

def state0001_0631 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,1,10)],[0,4,5,6,7],689897472⟩

private def saved0001_0631 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0453 verified0001_0453 (
    PriceSearch.Saved.insert state0001_0454 verified0001_0454 (
    PriceSearch.Saved.insert state0001_0455 verified0001_0455 (
    PriceSearch.Saved.insert state0001_0456 verified0001_0456 (
    PriceSearch.Saved.insert state0001_0457 verified0001_0457 (
    PriceSearch.Saved.insert state0001_0458 verified0001_0458 (
    PriceSearch.Saved.insert state0001_0459 verified0001_0459 (
    PriceSearch.Saved.insert state0001_0460 verified0001_0460 (
    PriceSearch.Saved.insert state0001_0461 verified0001_0461 (
    PriceSearch.Saved.insert state0001_0462 verified0001_0462 (
    PriceSearch.Saved.insert state0001_0463 verified0001_0463 (
    PriceSearch.Saved.insert state0001_0464 verified0001_0464 (
    PriceSearch.Saved.insert state0001_0465 verified0001_0465 (
    PriceSearch.Saved.insert state0001_0466 verified0001_0466 (
    PriceSearch.Saved.insert state0001_0467 verified0001_0467 (
    PriceSearch.Saved.insert state0001_0468 verified0001_0468 (
    PriceSearch.Saved.insert state0001_0469 verified0001_0469 (
    PriceSearch.Saved.insert state0001_0470 verified0001_0470 (
    PriceSearch.Saved.insert state0001_0471 verified0001_0471 (
    PriceSearch.Saved.insert state0001_0472 verified0001_0472 (
    PriceSearch.Saved.insert state0001_0473 verified0001_0473 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))

theorem verified0001_0631 : state0001_0631.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0631 state0001_0631 (by kernel_check_true)

def state0001_0632 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],648609792⟩

private def saved0001_0632 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0589 verified0001_0589 (
    PriceSearch.Saved.insert state0001_0590 verified0001_0590 (
    PriceSearch.Saved.insert state0001_0591 verified0001_0591 (
    PriceSearch.Saved.insert state0001_0592 verified0001_0592 (
    PriceSearch.Saved.insert state0001_0593 verified0001_0593 (
    PriceSearch.Saved.insert state0001_0594 verified0001_0594 (
    PriceSearch.Saved.insert state0001_0595 verified0001_0595 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_0632 : state0001_0632.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0632 state0001_0632 (by kernel_check_true)

def state0001_0633 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],648609792⟩

private def saved0001_0633 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0596 verified0001_0596 (
    PriceSearch.Saved.insert state0001_0597 verified0001_0597 (
    PriceSearch.Saved.insert state0001_0598 verified0001_0598 (
    PriceSearch.Saved.insert state0001_0599 verified0001_0599 (
    PriceSearch.Saved.insert state0001_0600 verified0001_0600 (
    PriceSearch.Saved.insert state0001_0601 verified0001_0601 (
    PriceSearch.Saved.insert state0001_0602 verified0001_0602 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_0633 : state0001_0633.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0633 state0001_0633 (by kernel_check_true)

def state0001_0634 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],690880512⟩

private def saved0001_0634 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0399 verified0001_0399 (
    PriceSearch.Saved.insert state0001_0400 verified0001_0400 (
    PriceSearch.Saved.insert state0001_0401 verified0001_0401 (
    PriceSearch.Saved.insert state0001_0402 verified0001_0402 (
    PriceSearch.Saved.insert state0001_0403 verified0001_0403 (
    PriceSearch.Saved.insert state0001_0404 verified0001_0404 (
    PriceSearch.Saved.insert state0001_0405 verified0001_0405 (
    PriceSearch.Saved.insert state0001_0406 verified0001_0406 (
    PriceSearch.Saved.insert state0001_0407 verified0001_0407 (
    PriceSearch.Saved.insert state0001_0408 verified0001_0408 (
    PriceSearch.Saved.insert state0001_0409 verified0001_0409 (
    PriceSearch.Saved.insert state0001_0410 verified0001_0410 (
    PriceSearch.Saved.insert state0001_0411 verified0001_0411 (
    PriceSearch.Saved.insert state0001_0412 verified0001_0412 (
    PriceSearch.Saved.insert state0001_0413 verified0001_0413 (
    PriceSearch.Saved.insert state0001_0414 verified0001_0414 (
    PriceSearch.Saved.insert state0001_0415 verified0001_0415 (
    PriceSearch.Saved.insert state0001_0416 verified0001_0416 (
    PriceSearch.Saved.insert state0001_0417 verified0001_0417 (
    PriceSearch.Saved.insert state0001_0418 verified0001_0418 (
    PriceSearch.Saved.insert state0001_0419 verified0001_0419 (
    PriceSearch.Saved.insert state0001_0420 verified0001_0420 (
    PriceSearch.Saved.insert state0001_0421 verified0001_0421 (
    PriceSearch.Saved.insert state0001_0422 verified0001_0422 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))

theorem verified0001_0634 : state0001_0634.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0634 state0001_0634 (by kernel_check_true)

def state0001_0635 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],683999232⟩

private def saved0001_0635 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0535 verified0001_0535 (
    PriceSearch.Saved.insert state0001_0536 verified0001_0536 (
    PriceSearch.Saved.insert state0001_0537 verified0001_0537 (
    PriceSearch.Saved.insert state0001_0538 verified0001_0538 (
    PriceSearch.Saved.insert state0001_0539 verified0001_0539 (
    PriceSearch.Saved.insert state0001_0540 verified0001_0540 (
    PriceSearch.Saved.insert state0001_0541 verified0001_0541 (
    PriceSearch.Saved.insert state0001_0542 verified0001_0542 (
    PriceSearch.Saved.insert state0001_0543 verified0001_0543 (
    PriceSearch.Saved.insert state0001_0544 verified0001_0544 (
    PriceSearch.Saved.insert state0001_0545 verified0001_0545 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0635 : state0001_0635.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0635 state0001_0635 (by kernel_check_true)

def state0001_0636 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],644677632⟩

private def saved0001_0636 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0609 verified0001_0609 (
    PriceSearch.Saved.insert state0001_0610 verified0001_0610 (
    PriceSearch.Saved.insert state0001_0611 verified0001_0611 (
    PriceSearch.Saved.insert state0001_0612 verified0001_0612 (
    PriceSearch.Saved.insert state0001_0613 verified0001_0613 (
    PriceSearch.Saved.insert state0001_0614 verified0001_0614 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_0636 : state0001_0636.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0636 state0001_0636 (by kernel_check_true)

def state0001_0637 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],682033152⟩

private def saved0001_0637 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0551 verified0001_0551 (
    PriceSearch.Saved.insert state0001_0552 verified0001_0552 (
    PriceSearch.Saved.insert state0001_0553 verified0001_0553 (
    PriceSearch.Saved.insert state0001_0554 verified0001_0554 (
    PriceSearch.Saved.insert state0001_0555 verified0001_0555 (
    PriceSearch.Saved.insert state0001_0556 verified0001_0556 (
    PriceSearch.Saved.insert state0001_0557 verified0001_0557 (
    PriceSearch.Saved.insert state0001_0558 verified0001_0558 (
    PriceSearch.Saved.insert state0001_0559 verified0001_0559 (
    PriceSearch.Saved.insert state0001_0560 verified0001_0560 (
    PriceSearch.Saved.insert state0001_0561 verified0001_0561 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0637 : state0001_0637.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0637 state0001_0637 (by kernel_check_true)

def state0001_0638 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],759693312⟩

private def saved0001_0638 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0313 verified0001_0313 (
    PriceSearch.Saved.insert state0001_0314 verified0001_0314 (
    PriceSearch.Saved.insert state0001_0315 verified0001_0315 (
    PriceSearch.Saved.insert state0001_0316 verified0001_0316 (
    PriceSearch.Saved.insert state0001_0317 verified0001_0317 (
    PriceSearch.Saved.insert state0001_0318 verified0001_0318 (
    PriceSearch.Saved.insert state0001_0319 verified0001_0319 (
    PriceSearch.Saved.insert state0001_0320 verified0001_0320 (
    PriceSearch.Saved.insert state0001_0321 verified0001_0321 (
    PriceSearch.Saved.insert state0001_0322 verified0001_0322 (
    PriceSearch.Saved.insert state0001_0323 verified0001_0323 (
    PriceSearch.Saved.insert state0001_0324 verified0001_0324 (
    PriceSearch.Saved.insert state0001_0325 verified0001_0325 (
    PriceSearch.Saved.insert state0001_0326 verified0001_0326 (
    PriceSearch.Saved.insert state0001_0327 verified0001_0327 (
    PriceSearch.Saved.insert state0001_0328 verified0001_0328 (
    PriceSearch.Saved.insert state0001_0329 verified0001_0329 (
    PriceSearch.Saved.insert state0001_0330 verified0001_0330 (
    PriceSearch.Saved.insert state0001_0331 verified0001_0331 (
    PriceSearch.Saved.insert state0001_0332 verified0001_0332 (
    PriceSearch.Saved.insert state0001_0333 verified0001_0333 (
    PriceSearch.Saved.insert state0001_0334 verified0001_0334 (
    PriceSearch.Saved.insert state0001_0335 verified0001_0335 (
    PriceSearch.Saved.insert state0001_0336 verified0001_0336 (
    PriceSearch.Saved.insert state0001_0337 verified0001_0337 (
    PriceSearch.Saved.insert state0001_0338 verified0001_0338 (
    PriceSearch.Saved.insert state0001_0339 verified0001_0339 (
    PriceSearch.Saved.insert state0001_0340 verified0001_0340 (
    PriceSearch.Saved.insert state0001_0341 verified0001_0341 (
    PriceSearch.Saved.insert state0001_0342 verified0001_0342 (
    PriceSearch.Saved.insert state0001_0343 verified0001_0343 (
    PriceSearch.Saved.insert state0001_0344 verified0001_0344 (
    PriceSearch.Saved.insert state0001_0345 verified0001_0345 (
    PriceSearch.Saved.insert state0001_0346 verified0001_0346 (
    PriceSearch.Saved.insert state0001_0347 verified0001_0347 (
    PriceSearch.Saved.insert state0001_0348 verified0001_0348 (
    PriceSearch.Saved.insert state0001_0349 verified0001_0349 (
    PriceSearch.Saved.insert state0001_0350 verified0001_0350 (
    PriceSearch.Saved.insert state0001_0351 verified0001_0351 (
    PriceSearch.Saved.insert state0001_0352 verified0001_0352 (
    PriceSearch.Saved.insert state0001_0353 verified0001_0353 (
    PriceSearch.Saved.insert state0001_0354 verified0001_0354 (
    PriceSearch.Saved.insert state0001_0355 verified0001_0355 (
    PriceSearch.Saved.insert state0001_0356 verified0001_0356 (
    PriceSearch.Saved.insert state0001_0357 verified0001_0357 (
    PriceSearch.Saved.insert state0001_0358 verified0001_0358 (
    PriceSearch.Saved.insert state0001_0359 verified0001_0359 (
    PriceSearch.Saved.insert state0001_0360 verified0001_0360 (
    PriceSearch.Saved.insert state0001_0361 verified0001_0361 (
    PriceSearch.Saved.insert state0001_0362 verified0001_0362 (
    PriceSearch.Saved.insert state0001_0363 verified0001_0363 (
    PriceSearch.Saved.insert state0001_0364 verified0001_0364 (
    PriceSearch.Saved.insert state0001_0365 verified0001_0365 (
    PriceSearch.Saved.insert state0001_0366 verified0001_0366 (
    PriceSearch.Saved.insert state0001_0367 verified0001_0367 (
    PriceSearch.Saved.insert state0001_0368 verified0001_0368 (
    PriceSearch.Saved.insert state0001_0369 verified0001_0369 (
    PriceSearch.Saved.insert state0001_0370 verified0001_0370 (
    PriceSearch.Saved.insert state0001_0371 verified0001_0371 (
    PriceSearch.Saved.insert state0001_0372 verified0001_0372 (
    PriceSearch.Saved.insert state0001_0373 verified0001_0373 (
    PriceSearch.Saved.insert state0001_0374 verified0001_0374 (
    PriceSearch.Saved.insert state0001_0375 verified0001_0375 (
    PriceSearch.Saved.insert state0001_0376 verified0001_0376 (
    PriceSearch.Saved.insert state0001_0377 verified0001_0377 (
    PriceSearch.Saved.insert state0001_0378 verified0001_0378 (
    PriceSearch.Saved.insert state0001_0379 verified0001_0379 (
    PriceSearch.Saved.insert state0001_0380 verified0001_0380 (
    PriceSearch.Saved.insert state0001_0381 verified0001_0381 (
    PriceSearch.Saved.insert state0001_0382 verified0001_0382 (
    PriceSearch.Saved.insert state0001_0383 verified0001_0383 (
    PriceSearch.Saved.insert state0001_0384 verified0001_0384 (
    PriceSearch.Saved.insert state0001_0385 verified0001_0385 (
    PriceSearch.Saved.insert state0001_0386 verified0001_0386 (
    PriceSearch.Saved.insert state0001_0387 verified0001_0387 (
    PriceSearch.Saved.insert state0001_0388 verified0001_0388 (
    PriceSearch.Saved.insert state0001_0389 verified0001_0389 (
    PriceSearch.Saved.insert state0001_0390 verified0001_0390 (
    PriceSearch.Saved.insert state0001_0391 verified0001_0391 (
    PriceSearch.Saved.insert state0001_0392 verified0001_0392 (
    PriceSearch.Saved.insert state0001_0393 verified0001_0393 (
    PriceSearch.Saved.insert state0001_0394 verified0001_0394 (
    PriceSearch.Saved.insert state0001_0395 verified0001_0395 (
    PriceSearch.Saved.insert state0001_0396 verified0001_0396 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_0638 : state0001_0638.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0638 state0001_0638 (by kernel_check_true)

def state0001_0639 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,2)],[0,4,5,6,7],640745472⟩

private def saved0001_0639 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0615 verified0001_0615 (
    PriceSearch.Saved.insert state0001_0616 verified0001_0616 (
    PriceSearch.Saved.insert state0001_0617 verified0001_0617 (
    PriceSearch.Saved.insert state0001_0618 verified0001_0618 (
    PriceSearch.Saved.insert state0001_0619 verified0001_0619 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_0639 : state0001_0639.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0639 state0001_0639 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0640 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],647626752⟩

private def saved0001_0640 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0574 verified0001_0574 (
    PriceSearch.Saved.insert state0001_0575 verified0001_0575 (
    PriceSearch.Saved.insert state0001_0576 verified0001_0576 (
    PriceSearch.Saved.insert state0001_0577 verified0001_0577 (
    PriceSearch.Saved.insert state0001_0578 verified0001_0578 (
    PriceSearch.Saved.insert state0001_0579 verified0001_0579 (
    PriceSearch.Saved.insert state0001_0580 verified0001_0580 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_0640 : state0001_0640.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0640 state0001_0640 (by kernel_check_true)

def state0001_0641 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,2)],[0,4,5,6,7],641728512⟩

private def saved0001_0641 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0621 verified0001_0621 (
    PriceSearch.Saved.insert state0001_0622 verified0001_0622 (
    PriceSearch.Saved.insert state0001_0623 verified0001_0623 (
    PriceSearch.Saved.insert state0001_0624 verified0001_0624 (
    PriceSearch.Saved.insert state0001_0625 verified0001_0625 (
    PriceSearch.Saved.insert state0001_0626 verified0001_0626 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_0641 : state0001_0641.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0641 state0001_0641 (by kernel_check_true)

def state0001_0642 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],656474112⟩

private def saved0001_0642 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0475 verified0001_0475 (
    PriceSearch.Saved.insert state0001_0476 verified0001_0476 (
    PriceSearch.Saved.insert state0001_0477 verified0001_0477 (
    PriceSearch.Saved.insert state0001_0478 verified0001_0478 (
    PriceSearch.Saved.insert state0001_0479 verified0001_0479 (
    PriceSearch.Saved.insert state0001_0480 verified0001_0480 (
    PriceSearch.Saved.insert state0001_0481 verified0001_0481 (
    PriceSearch.Saved.insert state0001_0482 verified0001_0482 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0642 : state0001_0642.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0642 state0001_0642 (by kernel_check_true)

def state0001_0643 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,2)],[0,4,5,6,7],644677632⟩

private def saved0001_0643 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0603 verified0001_0603 (
    PriceSearch.Saved.insert state0001_0604 verified0001_0604 (
    PriceSearch.Saved.insert state0001_0605 verified0001_0605 (
    PriceSearch.Saved.insert state0001_0606 verified0001_0606 (
    PriceSearch.Saved.insert state0001_0607 verified0001_0607 (
    PriceSearch.Saved.insert state0001_0608 verified0001_0608 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_0643 : state0001_0643.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0643 state0001_0643 (by kernel_check_true)

def state0001_0644 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,2)],[0,4,5,6,7],653033472⟩

private def saved0001_0644 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0563 verified0001_0563 (
    PriceSearch.Saved.insert state0001_0564 verified0001_0564 (
    PriceSearch.Saved.insert state0001_0565 verified0001_0565 (
    PriceSearch.Saved.insert state0001_0566 verified0001_0566 (
    PriceSearch.Saved.insert state0001_0567 verified0001_0567 (
    PriceSearch.Saved.insert state0001_0568 verified0001_0568 (
    PriceSearch.Saved.insert state0001_0569 verified0001_0569 (
    PriceSearch.Saved.insert state0001_0570 verified0001_0570 (
    PriceSearch.Saved.insert state0001_0571 verified0001_0571 (
    PriceSearch.Saved.insert state0001_0572 verified0001_0572 (
    PriceSearch.Saved.insert state0001_0573 verified0001_0573 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0644 : state0001_0644.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0644 state0001_0644 (by kernel_check_true)

def state0001_0645 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],647626752⟩

private def saved0001_0645 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0581 verified0001_0581 (
    PriceSearch.Saved.insert state0001_0582 verified0001_0582 (
    PriceSearch.Saved.insert state0001_0583 verified0001_0583 (
    PriceSearch.Saved.insert state0001_0584 verified0001_0584 (
    PriceSearch.Saved.insert state0001_0585 verified0001_0585 (
    PriceSearch.Saved.insert state0001_0586 verified0001_0586 (
    PriceSearch.Saved.insert state0001_0587 verified0001_0587 (
    PriceSearch.Saved.insert state0001_0588 verified0001_0588 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0645 : state0001_0645.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0645 state0001_0645 (by kernel_check_true)

def state0001_0646 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,3)],[0,4,5,6,7],582746112⟩

theorem verified0001_0646 : state0001_0646.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0646 (by kernel_check_true)

def state0001_0647 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,0,10)],[0,4,5,6,7],581763072⟩

theorem verified0001_0647 : state0001_0647.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0647 (by kernel_check_true)

def state0001_0648 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,3)],[0,4,5,6,7],562102272⟩

theorem verified0001_0648 : state0001_0648.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0648 (by kernel_check_true)

def state0001_0649 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,8)],[0,4,5,6,7],578813952⟩

theorem verified0001_0649 : state0001_0649.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0649 (by kernel_check_true)

def state0001_0650 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,9)],[0,4,5,6,7],578813952⟩

theorem verified0001_0650 : state0001_0650.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0650 (by kernel_check_true)

def state0001_0651 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,2),(2,10,11)],[0,4,5,6,7],563331072⟩

theorem verified0001_0651 : state0001_0651.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0651 (by kernel_check_true)

def state0001_0652 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,0)],[0,4,5,6,7],544899072⟩

theorem verified0001_0652 : state0001_0652.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0652 (by kernel_check_true)

def state0001_0653 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,7)],[0,4,5,6,7],565051392⟩

theorem verified0001_0653 : state0001_0653.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0653 (by kernel_check_true)

def state0001_0654 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,5)],[0,4,5,6,7],564068352⟩

theorem verified0001_0654 : state0001_0654.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0654 (by kernel_check_true)

def state0001_0655 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,6)],[0,4,5,6,7],564068352⟩

theorem verified0001_0655 : state0001_0655.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0655 (by kernel_check_true)

def state0001_0656 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,3)],[0,4,5,6,7],566034432⟩

theorem verified0001_0656 : state0001_0656.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0656 (by kernel_check_true)

def state0001_0657 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,4)],[0,4,5,6,7],566034432⟩

theorem verified0001_0657 : state0001_0657.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0657 (by kernel_check_true)

def state0001_0658 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,8)],[0,4,5,6,7],564068352⟩

theorem verified0001_0658 : state0001_0658.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0658 (by kernel_check_true)

def state0001_0659 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,10,9)],[0,4,5,6,7],564068352⟩

theorem verified0001_0659 : state0001_0659.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0659 (by kernel_check_true)

def state0001_0660 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,8,10)],[0,4,5,6,7],562593792⟩

theorem verified0001_0660 : state0001_0660.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0660 (by kernel_check_true)

def state0001_0661 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,9,10)],[0,4,5,6,7],562593792⟩

theorem verified0001_0661 : state0001_0661.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0661 (by kernel_check_true)

def state0001_0662 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,3,10)],[0,4,5,6,7],560627712⟩

theorem verified0001_0662 : state0001_0662.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0662 (by kernel_check_true)

def state0001_0663 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,4,10)],[0,4,5,6,7],560627712⟩

theorem verified0001_0663 : state0001_0663.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0663 (by kernel_check_true)

def state0001_0664 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,5,10)],[0,4,5,6,7],562593792⟩

theorem verified0001_0664 : state0001_0664.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0664 (by kernel_check_true)

def state0001_0665 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,6,10)],[0,4,5,6,7],562593792⟩

theorem verified0001_0665 : state0001_0665.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0665 (by kernel_check_true)

def state0001_0666 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(2,7,10)],[0,4,5,6,7],561610752⟩

theorem verified0001_0666 : state0001_0666.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0666 (by kernel_check_true)

def state0001_0667 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,0,4)],[0,4,5,6,7],582746112⟩

theorem verified0001_0667 : state0001_0667.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0667 (by kernel_check_true)

def state0001_0668 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,4)],[0,4,5,6,7],562102272⟩

theorem verified0001_0668 : state0001_0668.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0668 (by kernel_check_true)

def state0001_0669 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,0)],[0,4,5,6,7],540475392⟩

theorem verified0001_0669 : state0001_0669.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0669 (by kernel_check_true)

def state0001_0670 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,0)],[0,4,5,6,7],540475392⟩

theorem verified0001_0670 : state0001_0670.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0670 (by kernel_check_true)

def state0001_0671 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,7)],[0,4,5,6,7],565051392⟩

theorem verified0001_0671 : state0001_0671.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0671 (by kernel_check_true)

def state0001_0672 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,7)],[0,4,5,6,7],565051392⟩

theorem verified0001_0672 : state0001_0672.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0672 (by kernel_check_true)

def state0001_0673 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,0)],[0,4,5,6,7],540475392⟩

theorem verified0001_0673 : state0001_0673.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0673 (by kernel_check_true)

def state0001_0674 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,0)],[0,4,5,6,7],540475392⟩

theorem verified0001_0674 : state0001_0674.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0674 (by kernel_check_true)

def state0001_0675 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,5)],[0,4,5,6,7],561119232⟩

theorem verified0001_0675 : state0001_0675.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0675 (by kernel_check_true)

def state0001_0676 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,6)],[0,4,5,6,7],561119232⟩

theorem verified0001_0676 : state0001_0676.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0676 (by kernel_check_true)

def state0001_0677 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,3)],[0,4,5,6,7],564068352⟩

theorem verified0001_0677 : state0001_0677.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0677 (by kernel_check_true)

def state0001_0678 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,4)],[0,4,5,6,7],564068352⟩

theorem verified0001_0678 : state0001_0678.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0678 (by kernel_check_true)

def state0001_0679 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,3)],[0,4,5,6,7],564068352⟩

theorem verified0001_0679 : state0001_0679.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0679 (by kernel_check_true)

def state0001_0680 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,4)],[0,4,5,6,7],564068352⟩

theorem verified0001_0680 : state0001_0680.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0680 (by kernel_check_true)

def state0001_0681 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,6)],[0,4,5,6,7],559153152⟩

theorem verified0001_0681 : state0001_0681.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0681 (by kernel_check_true)

def state0001_0682 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,7)],[0,4,5,6,7],559153152⟩

theorem verified0001_0682 : state0001_0682.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0682 (by kernel_check_true)

def state0001_0683 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,8)],[0,4,5,6,7],560136192⟩

theorem verified0001_0683 : state0001_0683.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0683 (by kernel_check_true)

def state0001_0684 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,3,9)],[0,4,5,6,7],560136192⟩

theorem verified0001_0684 : state0001_0684.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0684 (by kernel_check_true)

def state0001_0685 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,5)],[0,4,5,6,7],559153152⟩

theorem verified0001_0685 : state0001_0685.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0685 (by kernel_check_true)

def state0001_0686 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,7)],[0,4,5,6,7],559153152⟩

theorem verified0001_0686 : state0001_0686.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0686 (by kernel_check_true)

def state0001_0687 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,8)],[0,4,5,6,7],560136192⟩

theorem verified0001_0687 : state0001_0687.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0687 (by kernel_check_true)

def state0001_0688 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,4,9)],[0,4,5,6,7],560136192⟩

theorem verified0001_0688 : state0001_0688.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0688 (by kernel_check_true)

def state0001_0689 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,5)],[0,4,5,6,7],561119232⟩

theorem verified0001_0689 : state0001_0689.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0689 (by kernel_check_true)

def state0001_0690 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,6)],[0,4,5,6,7],561119232⟩

theorem verified0001_0690 : state0001_0690.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0690 (by kernel_check_true)

def state0001_0691 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,8,9)],[0,4,5,6,7],558170112⟩

theorem verified0001_0691 : state0001_0691.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0691 (by kernel_check_true)

def state0001_0692 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,5)],[0,4,5,6,7],561119232⟩

theorem verified0001_0692 : state0001_0692.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0692 (by kernel_check_true)

def state0001_0693 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,6)],[0,4,5,6,7],561119232⟩

theorem verified0001_0693 : state0001_0693.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0693 (by kernel_check_true)

def state0001_0694 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,8)],[0,4,5,6,7],558170112⟩

theorem verified0001_0694 : state0001_0694.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0694 (by kernel_check_true)

def state0001_0695 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,3)],[0,4,5,6,7],565051392⟩

theorem verified0001_0695 : state0001_0695.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0695 (by kernel_check_true)

def state0001_0696 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,6)],[0,4,5,6,7],566034432⟩

theorem verified0001_0696 : state0001_0696.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0696 (by kernel_check_true)

def state0001_0697 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,4)],[0,4,5,6,7],565051392⟩

theorem verified0001_0697 : state0001_0697.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0697 (by kernel_check_true)

def state0001_0698 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,5)],[0,4,5,6,7],566034432⟩

theorem verified0001_0698 : state0001_0698.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0698 (by kernel_check_true)

def state0001_0699 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,8)],[0,4,5,6,7],563085312⟩

theorem verified0001_0699 : state0001_0699.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0699 (by kernel_check_true)

def state0001_0700 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,9)],[0,4,5,6,7],563085312⟩

theorem verified0001_0700 : state0001_0700.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0700 (by kernel_check_true)

def state0001_0701 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,4)],[0,4,5,6,7],563085312⟩

theorem verified0001_0701 : state0001_0701.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0701 (by kernel_check_true)

def state0001_0702 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,3)],[0,4,5,6,7],563085312⟩

theorem verified0001_0702 : state0001_0702.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0702 (by kernel_check_true)

def state0001_0703 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,0)],[0,4,5,6,7],537526272⟩

theorem verified0001_0703 : state0001_0703.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0703 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0704 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,8)],[0,4,5,6,7],561119232⟩

theorem verified0001_0704 : state0001_0704.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0704 (by kernel_check_true)

def state0001_0705 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,9)],[0,4,5,6,7],561119232⟩

theorem verified0001_0705 : state0001_0705.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0705 (by kernel_check_true)

def state0001_0706 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,0)],[0,4,5,6,7],537526272⟩

theorem verified0001_0706 : state0001_0706.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0706 (by kernel_check_true)

def state0001_0707 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,8)],[0,4,5,6,7],561119232⟩

theorem verified0001_0707 : state0001_0707.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0707 (by kernel_check_true)

def state0001_0708 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,9)],[0,4,5,6,7],561119232⟩

theorem verified0001_0708 : state0001_0708.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0708 (by kernel_check_true)

def state0001_0709 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,3)],[0,4,5,6,7],561119232⟩

theorem verified0001_0709 : state0001_0709.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0709 (by kernel_check_true)

def state0001_0710 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,7,4)],[0,4,5,6,7],561119232⟩

theorem verified0001_0710 : state0001_0710.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0710 (by kernel_check_true)

def state0001_0711 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,5,7)],[0,4,5,6,7],558170112⟩

theorem verified0001_0711 : state0001_0711.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0711 (by kernel_check_true)

def state0001_0712 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,6,7)],[0,4,5,6,7],558170112⟩

theorem verified0001_0712 : state0001_0712.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0712 (by kernel_check_true)

def state0001_0713 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1115553792⟩

theorem verified0001_0713 : state0001_0713.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0713 (by kernel_check_true)

def state0001_0714 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,3),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1062961152⟩

theorem verified0001_0714 : state0001_0714.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0714 (by kernel_check_true)

def state0001_0715 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,3)],[0,5,6,7],908132352⟩

private def saved0001_0715 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0713 verified0001_0713 (
    PriceSearch.Saved.insert state0001_0714 verified0001_0714 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0715 : state0001_0715.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0715 state0001_0715 (by kernel_check_true)

def state0001_0716 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,3),(2,1,2),(4,1,10)],[0,5,6,7],854065152⟩

theorem verified0001_0716 : state0001_0716.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0716 (by kernel_check_true)

def state0001_0717 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,2)],[0,5,6,7],851116032⟩

theorem verified0001_0717 : state0001_0717.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0717 (by kernel_check_true)

def state0001_0718 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,8)],[0,5,6,7],851116032⟩

theorem verified0001_0718 : state0001_0718.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0718 (by kernel_check_true)

def state0001_0719 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,9)],[0,5,6,7],851116032⟩

theorem verified0001_0719 : state0001_0719.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0719 (by kernel_check_true)

def state0001_0720 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,5)],[0,5,6,7],849149952⟩

theorem verified0001_0720 : state0001_0720.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0720 (by kernel_check_true)

def state0001_0721 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,7)],[0,5,6,7],849149952⟩

theorem verified0001_0721 : state0001_0721.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0721 (by kernel_check_true)

def state0001_0722 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,6)],[0,5,6,7],847183872⟩

theorem verified0001_0722 : state0001_0722.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0722 (by kernel_check_true)

def state0001_0723 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,0)],[0,5,6,7],850132992⟩

theorem verified0001_0723 : state0001_0723.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0723 (by kernel_check_true)

def state0001_0724 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,1,4)],[0,5,6,7],841285632⟩

theorem verified0001_0724 : state0001_0724.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0724 (by kernel_check_true)

def state0001_0725 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,4,3)],[0,5,6,7],808845312⟩

theorem verified0001_0725 : state0001_0725.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0725 (by kernel_check_true)

def state0001_0726 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,3),(2,1,2),(4,10,3)],[0,5,6,7],806879232⟩

theorem verified0001_0726 : state0001_0726.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0726 (by kernel_check_true)

def state0001_0727 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,2,3)],[0,5,6,7],795082752⟩

theorem verified0001_0727 : state0001_0727.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0727 (by kernel_check_true)

def state0001_0728 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,8,3)],[0,5,6,7],802947072⟩

theorem verified0001_0728 : state0001_0728.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0728 (by kernel_check_true)

def state0001_0729 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,9,3)],[0,5,6,7],802947072⟩

theorem verified0001_0729 : state0001_0729.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0729 (by kernel_check_true)

def state0001_0730 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,2),(4,5,3)],[0,5,6,7],799997952⟩

theorem verified0001_0730 : state0001_0730.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0730 (by kernel_check_true)

def state0001_0731 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,3)],[0,5,6,7],877658112⟩

theorem verified0001_0731 : state0001_0731.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0731 (by kernel_check_true)

def state0001_0732 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,3),(2,1,3),(4,1,10)],[0,5,6,7],836861952⟩

theorem verified0001_0732 : state0001_0732.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0732 (by kernel_check_true)

def state0001_0733 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,8)],[0,5,6,7],834404352⟩

theorem verified0001_0733 : state0001_0733.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0733 (by kernel_check_true)

def state0001_0734 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,9)],[0,5,6,7],834404352⟩

theorem verified0001_0734 : state0001_0734.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0734 (by kernel_check_true)

def state0001_0735 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,5)],[0,5,6,7],831455232⟩

theorem verified0001_0735 : state0001_0735.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0735 (by kernel_check_true)

def state0001_0736 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,7)],[0,5,6,7],831455232⟩

theorem verified0001_0736 : state0001_0736.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0736 (by kernel_check_true)

def state0001_0737 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,2)],[0,5,6,7],847183872⟩

theorem verified0001_0737 : state0001_0737.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0737 (by kernel_check_true)

def state0001_0738 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,3),(4,1,6)],[0,5,6,7],829489152⟩

theorem verified0001_0738 : state0001_0738.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0738 (by kernel_check_true)

def state0001_0739 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,4),(4,1,3)],[0,5,6,7],853082112⟩

theorem verified0001_0739 : state0001_0739.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0739 (by kernel_check_true)

def state0001_0740 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,3),(2,1,10),(4,1,3)],[0,5,6,7],857505792⟩

theorem verified0001_0740 : state0001_0740.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0740 (by kernel_check_true)

def state0001_0741 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,3),(2,1,10),(4,1,2)],[0,5,6,7],813760512⟩

theorem verified0001_0741 : state0001_0741.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0741 (by kernel_check_true)

def state0001_0742 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,3),(2,1,10),(4,1,11)],[0,5,6,7],805404672⟩

theorem verified0001_0742 : state0001_0742.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0742 (by kernel_check_true)

def state0001_0743 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,3),(2,1,10),(4,1,4)],[0,5,6,7],790659072⟩

theorem verified0001_0743 : state0001_0743.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0743 (by kernel_check_true)

def state0001_0744 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,8),(4,1,3)],[0,5,6,7],855048192⟩

theorem verified0001_0744 : state0001_0744.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0744 (by kernel_check_true)

def state0001_0745 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,9),(4,1,3)],[0,5,6,7],855048192⟩

theorem verified0001_0745 : state0001_0745.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0745 (by kernel_check_true)

def state0001_0746 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,5),(4,1,3)],[0,5,6,7],852099072⟩

theorem verified0001_0746 : state0001_0746.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0746 (by kernel_check_true)

def state0001_0747 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,6),(4,1,3)],[0,5,6,7],852099072⟩

theorem verified0001_0747 : state0001_0747.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0747 (by kernel_check_true)

def state0001_0748 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,3),(2,1,7),(4,1,3)],[0,5,6,7],850132992⟩

theorem verified0001_0748 : state0001_0748.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0748 (by kernel_check_true)

def state0001_0749 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,3)],[0,4,5,6,7],669253632⟩

private def saved0001_0749 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0731 verified0001_0731 (
    PriceSearch.Saved.insert state0001_0732 verified0001_0732 (
    PriceSearch.Saved.insert state0001_0733 verified0001_0733 (
    PriceSearch.Saved.insert state0001_0734 verified0001_0734 (
    PriceSearch.Saved.insert state0001_0735 verified0001_0735 (
    PriceSearch.Saved.insert state0001_0736 verified0001_0736 (
    PriceSearch.Saved.insert state0001_0737 verified0001_0737 (
    PriceSearch.Saved.insert state0001_0738 verified0001_0738 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0749 : state0001_0749.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0749 state0001_0749 (by kernel_check_true)

def state0001_0750 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,2)],[0,4,5,6,7],690880512⟩

private def saved0001_0750 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0715 verified0001_0715 (
    PriceSearch.Saved.insert state0001_0716 verified0001_0716 (
    PriceSearch.Saved.insert state0001_0717 verified0001_0717 (
    PriceSearch.Saved.insert state0001_0718 verified0001_0718 (
    PriceSearch.Saved.insert state0001_0719 verified0001_0719 (
    PriceSearch.Saved.insert state0001_0720 verified0001_0720 (
    PriceSearch.Saved.insert state0001_0721 verified0001_0721 (
    PriceSearch.Saved.insert state0001_0722 verified0001_0722 (
    PriceSearch.Saved.insert state0001_0723 verified0001_0723 (
    PriceSearch.Saved.insert state0001_0724 verified0001_0724 (
    PriceSearch.Saved.insert state0001_0725 verified0001_0725 (
    PriceSearch.Saved.insert state0001_0726 verified0001_0726 (
    PriceSearch.Saved.insert state0001_0727 verified0001_0727 (
    PriceSearch.Saved.insert state0001_0728 verified0001_0728 (
    PriceSearch.Saved.insert state0001_0729 verified0001_0729 (
    PriceSearch.Saved.insert state0001_0730 verified0001_0730 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))

theorem verified0001_0750 : state0001_0750.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0750 state0001_0750 (by kernel_check_true)

def state0001_0751 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,1,10)],[0,4,5,6,7],644677632⟩

private def saved0001_0751 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0740 verified0001_0740 (
    PriceSearch.Saved.insert state0001_0741 verified0001_0741 (
    PriceSearch.Saved.insert state0001_0742 verified0001_0742 (
    PriceSearch.Saved.insert state0001_0743 verified0001_0743 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0751 : state0001_0751.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0751 state0001_0751 (by kernel_check_true)

def state0001_0752 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,4)],[0,4,5,6,7],649592832⟩

private def saved0001_0752 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0739 verified0001_0739 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0752 : state0001_0752.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0752 state0001_0752 (by kernel_check_true)

def state0001_0753 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,8)],[0,4,5,6,7],641728512⟩

private def saved0001_0753 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0744 verified0001_0744 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0753 : state0001_0753.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0753 state0001_0753 (by kernel_check_true)

def state0001_0754 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,9)],[0,4,5,6,7],641728512⟩

private def saved0001_0754 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0745 verified0001_0745 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0754 : state0001_0754.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0754 state0001_0754 (by kernel_check_true)

def state0001_0755 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,6)],[0,4,5,6,7],638779392⟩

private def saved0001_0755 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0747 verified0001_0747 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0755 : state0001_0755.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0755 state0001_0755 (by kernel_check_true)

def state0001_0756 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,7)],[0,4,5,6,7],636813312⟩

private def saved0001_0756 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0748 verified0001_0748 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0756 : state0001_0756.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0756 state0001_0756 (by kernel_check_true)

def state0001_0757 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,5)],[0,4,5,6,7],638779392⟩

private def saved0001_0757 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0746 verified0001_0746 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0757 : state0001_0757.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0757 state0001_0757 (by kernel_check_true)

def state0001_0758 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,1,0)],[0,4,5,6,7],603389952⟩

theorem verified0001_0758 : state0001_0758.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0758 (by kernel_check_true)

def state0001_0759 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,4,3)],[0,4,5,6,7],559153152⟩

theorem verified0001_0759 : state0001_0759.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0759 (by kernel_check_true)

def state0001_0760 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,4,2)],[0,4,5,6,7],562102272⟩

theorem verified0001_0760 : state0001_0760.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0760 (by kernel_check_true)

def state0001_0761 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,0,3)],[0,4,5,6,7],568983552⟩

theorem verified0001_0761 : state0001_0761.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0761 (by kernel_check_true)

def state0001_0762 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,0,2)],[0,4,5,6,7],582746112⟩

theorem verified0001_0762 : state0001_0762.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0762 (by kernel_check_true)

def state0001_0763 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,10,2)],[0,4,5,6,7],566034432⟩

theorem verified0001_0763 : state0001_0763.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0763 (by kernel_check_true)

def state0001_0764 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,10,3)],[0,4,5,6,7],557678592⟩

theorem verified0001_0764 : state0001_0764.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0764 (by kernel_check_true)

def state0001_0765 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,3),(2,0,10)],[0,4,5,6,7],545390592⟩

theorem verified0001_0765 : state0001_0765.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0765 (by kernel_check_true)

def state0001_0766 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,8,2)],[0,4,5,6,7],564068352⟩

theorem verified0001_0766 : state0001_0766.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0766 (by kernel_check_true)

def state0001_0767 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,9,2)],[0,4,5,6,7],564068352⟩

theorem verified0001_0767 : state0001_0767.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0767 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0768 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,5,2)],[0,4,5,6,7],565051392⟩

theorem verified0001_0768 : state0001_0768.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0768 (by kernel_check_true)

def state0001_0769 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,6,2)],[0,4,5,6,7],563085312⟩

theorem verified0001_0769 : state0001_0769.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0769 (by kernel_check_true)

def state0001_0770 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,7,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_0770 : state0001_0770.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0770 (by kernel_check_true)

def state0001_0771 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,3,2)],[0,4,5,6,7],526712832⟩

theorem verified0001_0771 : state0001_0771.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0771 (by kernel_check_true)

def state0001_0772 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,8,3)],[0,4,5,6,7],555220992⟩

theorem verified0001_0772 : state0001_0772.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0772 (by kernel_check_true)

def state0001_0773 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,9,3)],[0,4,5,6,7],555220992⟩

theorem verified0001_0773 : state0001_0773.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0773 (by kernel_check_true)

def state0001_0774 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,5,3)],[0,4,5,6,7],552271872⟩

theorem verified0001_0774 : state0001_0774.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0774 (by kernel_check_true)

def state0001_0775 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,6,3)],[0,4,5,6,7],550305792⟩

theorem verified0001_0775 : state0001_0775.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0775 (by kernel_check_true)

def state0001_0776 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,7,3)],[0,4,5,6,7],548339712⟩

theorem verified0001_0776 : state0001_0776.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0776 (by kernel_check_true)

def state0001_0777 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,0,8)],[0,4,5,6,7],542441472⟩

theorem verified0001_0777 : state0001_0777.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0777 (by kernel_check_true)

def state0001_0778 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(2,0,9)],[0,4,5,6,7],542441472⟩

theorem verified0001_0778 : state0001_0778.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0778 (by kernel_check_true)

def state0001_0779 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1101791232⟩

theorem verified0001_0779 : state0001_0779.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0779 (by kernel_check_true)

def state0001_0780 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1061486592⟩

theorem verified0001_0780 : state0001_0780.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0780 (by kernel_check_true)

def state0001_0781 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1058537472⟩

theorem verified0001_0781 : state0001_0781.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0781 (by kernel_check_true)

def state0001_0782 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,3)],[0,5,6,7],906166272⟩

private def saved0001_0782 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0779 verified0001_0779 (
    PriceSearch.Saved.insert state0001_0780 verified0001_0780 (
    PriceSearch.Saved.insert state0001_0781 verified0001_0781 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_0782 : state0001_0782.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0782 state0001_0782 (by kernel_check_true)

def state0001_0783 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,4),(2,1,2),(4,1,10)],[0,5,6,7],842760192⟩

theorem verified0001_0783 : state0001_0783.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0783 (by kernel_check_true)

def state0001_0784 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,2)],[0,5,6,7],849149952⟩

theorem verified0001_0784 : state0001_0784.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0784 (by kernel_check_true)

def state0001_0785 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,0)],[0,5,6,7],844234752⟩

theorem verified0001_0785 : state0001_0785.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0785 (by kernel_check_true)

def state0001_0786 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,8)],[0,5,6,7],840302592⟩

theorem verified0001_0786 : state0001_0786.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0786 (by kernel_check_true)

def state0001_0787 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,9)],[0,5,6,7],840302592⟩

theorem verified0001_0787 : state0001_0787.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0787 (by kernel_check_true)

def state0001_0788 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,5)],[0,5,6,7],838336512⟩

theorem verified0001_0788 : state0001_0788.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0788 (by kernel_check_true)

def state0001_0789 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,7)],[0,5,6,7],838336512⟩

theorem verified0001_0789 : state0001_0789.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0789 (by kernel_check_true)

def state0001_0790 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,6)],[0,5,6,7],836370432⟩

theorem verified0001_0790 : state0001_0790.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0790 (by kernel_check_true)

def state0001_0791 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,2),(4,1,4)],[0,5,6,7],820641792⟩

theorem verified0001_0791 : state0001_0791.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0791 (by kernel_check_true)

def state0001_0792 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,4),(2,1,2),(4,10,3)],[0,5,6,7],802455552⟩

theorem verified0001_0792 : state0001_0792.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0792 (by kernel_check_true)

def state0001_0793 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,3),(4,1,3)],[0,5,6,7],849149952⟩

theorem verified0001_0793 : state0001_0793.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0793 (by kernel_check_true)

def state0001_0794 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,4),(4,1,3)],[0,5,6,7],868810752⟩

theorem verified0001_0794 : state0001_0794.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0794 (by kernel_check_true)

def state0001_0795 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,4),(4,1,2)],[0,5,6,7],815726592⟩

theorem verified0001_0795 : state0001_0795.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0795 (by kernel_check_true)

def state0001_0796 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,4),(2,1,4),(4,1,10)],[0,5,6,7],800489472⟩

theorem verified0001_0796 : state0001_0796.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0796 (by kernel_check_true)

def state0001_0797 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,4),(4,1,0)],[0,5,6,7],799014912⟩

theorem verified0001_0797 : state0001_0797.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0797 (by kernel_check_true)

def state0001_0798 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,4),(2,1,10),(4,1,3)],[0,5,6,7],851116032⟩

theorem verified0001_0798 : state0001_0798.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0798 (by kernel_check_true)

def state0001_0799 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,4),(2,1,10),(4,1,11)],[0,5,6,7],787218432⟩

theorem verified0001_0799 : state0001_0799.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0799 (by kernel_check_true)

def state0001_0800 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,4),(2,1,10),(4,1,2)],[0,5,6,7],798031872⟩

theorem verified0001_0800 : state0001_0800.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0800 (by kernel_check_true)

def state0001_0801 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,8),(4,1,3)],[0,5,6,7],848166912⟩

theorem verified0001_0801 : state0001_0801.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0801 (by kernel_check_true)

def state0001_0802 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,4),(2,1,9),(4,1,3)],[0,5,6,7],848166912⟩

theorem verified0001_0802 : state0001_0802.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0802 (by kernel_check_true)

def state0001_0803 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,4),(2,1,10)],[0,4,5,6,7],644677632⟩

private def saved0001_0803 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0798 verified0001_0798 (
    PriceSearch.Saved.insert state0001_0799 verified0001_0799 (
    PriceSearch.Saved.insert state0001_0800 verified0001_0800 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_0803 : state0001_0803.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0803 state0001_0803 (by kernel_check_true)

def state0001_0804 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,4)],[0,4,5,6,7],669253632⟩

private def saved0001_0804 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0794 verified0001_0794 (
    PriceSearch.Saved.insert state0001_0795 verified0001_0795 (
    PriceSearch.Saved.insert state0001_0796 verified0001_0796 (
    PriceSearch.Saved.insert state0001_0797 verified0001_0797 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_0804 : state0001_0804.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0804 state0001_0804 (by kernel_check_true)

def state0001_0805 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,2)],[0,4,5,6,7],690880512⟩

private def saved0001_0805 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0782 verified0001_0782 (
    PriceSearch.Saved.insert state0001_0783 verified0001_0783 (
    PriceSearch.Saved.insert state0001_0784 verified0001_0784 (
    PriceSearch.Saved.insert state0001_0785 verified0001_0785 (
    PriceSearch.Saved.insert state0001_0786 verified0001_0786 (
    PriceSearch.Saved.insert state0001_0787 verified0001_0787 (
    PriceSearch.Saved.insert state0001_0788 verified0001_0788 (
    PriceSearch.Saved.insert state0001_0789 verified0001_0789 (
    PriceSearch.Saved.insert state0001_0790 verified0001_0790 (
    PriceSearch.Saved.insert state0001_0791 verified0001_0791 (
    PriceSearch.Saved.insert state0001_0792 verified0001_0792 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_0805 : state0001_0805.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0805 state0001_0805 (by kernel_check_true)

def state0001_0806 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,6)],[0,4,5,6,7],638779392⟩

theorem verified0001_0806 : state0001_0806.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0806 (by kernel_check_true)

def state0001_0807 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,5)],[0,4,5,6,7],638779392⟩

theorem verified0001_0807 : state0001_0807.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0807 (by kernel_check_true)

def state0001_0808 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,3)],[0,4,5,6,7],649592832⟩

private def saved0001_0808 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0793 verified0001_0793 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0808 : state0001_0808.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0808 state0001_0808 (by kernel_check_true)

def state0001_0809 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,7)],[0,4,5,6,7],636813312⟩

theorem verified0001_0809 : state0001_0809.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0809 (by kernel_check_true)

def state0001_0810 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,8)],[0,4,5,6,7],641728512⟩

private def saved0001_0810 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0801 verified0001_0801 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0810 : state0001_0810.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0810 state0001_0810 (by kernel_check_true)

def state0001_0811 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,9)],[0,4,5,6,7],641728512⟩

private def saved0001_0811 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0802 verified0001_0802 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0811 : state0001_0811.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0811 state0001_0811 (by kernel_check_true)

def state0001_0812 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,1,0)],[0,4,5,6,7],603389952⟩

theorem verified0001_0812 : state0001_0812.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0812 (by kernel_check_true)

def state0001_0813 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,4),(2,10,2)],[0,4,5,6,7],566034432⟩

theorem verified0001_0813 : state0001_0813.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0813 (by kernel_check_true)

def state0001_0814 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,0,2)],[0,4,5,6,7],582746112⟩

theorem verified0001_0814 : state0001_0814.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0814 (by kernel_check_true)

def state0001_0815 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,3,2)],[0,4,5,6,7],562102272⟩

theorem verified0001_0815 : state0001_0815.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0815 (by kernel_check_true)

def state0001_0816 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,8,2)],[0,4,5,6,7],564068352⟩

theorem verified0001_0816 : state0001_0816.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0816 (by kernel_check_true)

def state0001_0817 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,9,2)],[0,4,5,6,7],564068352⟩

theorem verified0001_0817 : state0001_0817.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0817 (by kernel_check_true)

def state0001_0818 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,5,2)],[0,4,5,6,7],563085312⟩

theorem verified0001_0818 : state0001_0818.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0818 (by kernel_check_true)

def state0001_0819 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,6,2)],[0,4,5,6,7],565051392⟩

theorem verified0001_0819 : state0001_0819.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0819 (by kernel_check_true)

def state0001_0820 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,7,2)],[0,4,5,6,7],561119232⟩

theorem verified0001_0820 : state0001_0820.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0820 (by kernel_check_true)

def state0001_0821 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,4,2)],[0,4,5,6,7],526712832⟩

theorem verified0001_0821 : state0001_0821.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0821 (by kernel_check_true)

def state0001_0822 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,0,4)],[0,4,5,6,7],568983552⟩

theorem verified0001_0822 : state0001_0822.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0822 (by kernel_check_true)

def state0001_0823 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,4),(2,0,10)],[0,4,5,6,7],545390592⟩

theorem verified0001_0823 : state0001_0823.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0823 (by kernel_check_true)

def state0001_0824 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,4),(2,10,4)],[0,4,5,6,7],557678592⟩

theorem verified0001_0824 : state0001_0824.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0824 (by kernel_check_true)

def state0001_0825 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,0,3)],[0,4,5,6,7],545390592⟩

theorem verified0001_0825 : state0001_0825.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0825 (by kernel_check_true)

def state0001_0826 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,3,4)],[0,4,5,6,7],559153152⟩

theorem verified0001_0826 : state0001_0826.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0826 (by kernel_check_true)

def state0001_0827 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,8,4)],[0,4,5,6,7],555220992⟩

theorem verified0001_0827 : state0001_0827.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0827 (by kernel_check_true)

def state0001_0828 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,9,4)],[0,4,5,6,7],555220992⟩

theorem verified0001_0828 : state0001_0828.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0828 (by kernel_check_true)

def state0001_0829 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,4),(2,6,4)],[0,4,5,6,7],552271872⟩

theorem verified0001_0829 : state0001_0829.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0829 (by kernel_check_true)

def state0001_0830 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1345093632⟩

theorem verified0001_0830 : state0001_0830.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0830 (by kernel_check_true)

def state0001_0831 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1118502912⟩

private def saved0001_0831 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0830 verified0001_0830 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0831 : state0001_0831.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0831 state0001_0831 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_0832 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,11)],[0,6,7],1068859392⟩

theorem verified0001_0832 : state0001_0832.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0832 (by kernel_check_true)

def state0001_0833 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,10)],[0,6,7],1059520512⟩

theorem verified0001_0833 : state0001_0833.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0833 (by kernel_check_true)

def state0001_0834 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1066401792⟩

theorem verified0001_0834 : state0001_0834.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0834 (by kernel_check_true)

def state0001_0835 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1066401792⟩

theorem verified0001_0835 : state0001_0835.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0835 (by kernel_check_true)

def state0001_0836 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1064435712⟩

theorem verified0001_0836 : state0001_0836.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0836 (by kernel_check_true)

def state0001_0837 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1065418752⟩

theorem verified0001_0837 : state0001_0837.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0837 (by kernel_check_true)

def state0001_0838 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,3)],[0,5,6,7],912064512⟩

private def saved0001_0838 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0831 verified0001_0831 (
    PriceSearch.Saved.insert state0001_0832 verified0001_0832 (
    PriceSearch.Saved.insert state0001_0833 verified0001_0833 (
    PriceSearch.Saved.insert state0001_0834 verified0001_0834 (
    PriceSearch.Saved.insert state0001_0835 verified0001_0835 (
    PriceSearch.Saved.insert state0001_0836 verified0001_0836 (
    PriceSearch.Saved.insert state0001_0837 verified0001_0837 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_0838 : state0001_0838.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0838 state0001_0838 (by kernel_check_true)

def state0001_0839 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,2),(4,1,11)],[0,5,6,7],853573632⟩

theorem verified0001_0839 : state0001_0839.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0839 (by kernel_check_true)

def state0001_0840 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,2)],[0,5,6,7],851607552⟩

theorem verified0001_0840 : state0001_0840.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0840 (by kernel_check_true)

def state0001_0841 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,10)],[0,5,6,7],849149952⟩

theorem verified0001_0841 : state0001_0841.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0841 (by kernel_check_true)

def state0001_0842 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,8)],[0,5,6,7],851116032⟩

theorem verified0001_0842 : state0001_0842.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0842 (by kernel_check_true)

def state0001_0843 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,9)],[0,5,6,7],851116032⟩

theorem verified0001_0843 : state0001_0843.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0843 (by kernel_check_true)

def state0001_0844 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,5)],[0,5,6,7],848658432⟩

theorem verified0001_0844 : state0001_0844.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0844 (by kernel_check_true)

def state0001_0845 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,7)],[0,5,6,7],849641472⟩

theorem verified0001_0845 : state0001_0845.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0845 (by kernel_check_true)

def state0001_0846 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,6)],[0,5,6,7],847675392⟩

theorem verified0001_0846 : state0001_0846.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0846 (by kernel_check_true)

def state0001_0847 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,4)],[0,5,6,7],835878912⟩

theorem verified0001_0847 : state0001_0847.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0847 (by kernel_check_true)

def state0001_0848 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,1,0)],[0,5,6,7],849149952⟩

theorem verified0001_0848 : state0001_0848.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0848 (by kernel_check_true)

def state0001_0849 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,4,3)],[0,5,6,7],803438592⟩

theorem verified0001_0849 : state0001_0849.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0849 (by kernel_check_true)

def state0001_0850 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,2),(4,11,3)],[0,5,6,7],804175872⟩

theorem verified0001_0850 : state0001_0850.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0850 (by kernel_check_true)

def state0001_0851 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,10,3)],[0,5,6,7],802455552⟩

theorem verified0001_0851 : state0001_0851.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0851 (by kernel_check_true)

def state0001_0852 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,2,3)],[0,5,6,7],799997952⟩

theorem verified0001_0852 : state0001_0852.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0852 (by kernel_check_true)

def state0001_0853 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,8,3)],[0,5,6,7],800980992⟩

theorem verified0001_0853 : state0001_0853.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0853 (by kernel_check_true)

def state0001_0854 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,9,3)],[0,5,6,7],800980992⟩

theorem verified0001_0854 : state0001_0854.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0854 (by kernel_check_true)

def state0001_0855 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,2),(4,5,3)],[0,5,6,7],797540352⟩

theorem verified0001_0855 : state0001_0855.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0855 (by kernel_check_true)

def state0001_0856 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,3),(4,1,3)],[0,5,6,7],853573632⟩

theorem verified0001_0856 : state0001_0856.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0856 (by kernel_check_true)

def state0001_0857 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,3),(4,1,2)],[0,5,6,7],813760512⟩

theorem verified0001_0857 : state0001_0857.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0857 (by kernel_check_true)

def state0001_0858 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,4),(4,1,3)],[0,5,6,7],851116032⟩

theorem verified0001_0858 : state0001_0858.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0858 (by kernel_check_true)

def state0001_0859 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,4),(4,1,11)],[0,5,6,7],787218432⟩

theorem verified0001_0859 : state0001_0859.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0859 (by kernel_check_true)

def state0001_0860 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,4),(4,1,2)],[0,5,6,7],798031872⟩

theorem verified0001_0860 : state0001_0860.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0860 (by kernel_check_true)

def state0001_0861 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,3),(5,0,4)],[0,6,7],1096876032⟩

theorem verified0001_0861 : state0001_0861.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0861 (by kernel_check_true)

def state0001_0862 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(1,0,10),(2,1,10),(4,1,3),(5,0,11)],[0,6,7],1042071552⟩

theorem verified0001_0862 : state0001_0862.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0862 (by kernel_check_true)

def state0001_0863 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,3)],[0,5,6,7],886013952⟩

private def saved0001_0863 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0861 verified0001_0861 (
    PriceSearch.Saved.insert state0001_0862 verified0001_0862 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0863 : state0001_0863.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0863 state0001_0863 (by kernel_check_true)

def state0001_0864 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,10),(4,1,11)],[0,5,6,7],833175552⟩

theorem verified0001_0864 : state0001_0864.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0864 (by kernel_check_true)

def state0001_0865 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,8)],[0,5,6,7],831455232⟩

theorem verified0001_0865 : state0001_0865.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0865 (by kernel_check_true)

def state0001_0866 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,9)],[0,5,6,7],831455232⟩

theorem verified0001_0866 : state0001_0866.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0866 (by kernel_check_true)

def state0001_0867 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,2)],[0,5,6,7],838828032⟩

theorem verified0001_0867 : state0001_0867.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0867 (by kernel_check_true)

def state0001_0868 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,0)],[0,5,6,7],830472192⟩

theorem verified0001_0868 : state0001_0868.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0868 (by kernel_check_true)

def state0001_0869 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,5)],[0,5,6,7],828997632⟩

theorem verified0001_0869 : state0001_0869.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0869 (by kernel_check_true)

def state0001_0870 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,7)],[0,5,6,7],828997632⟩

theorem verified0001_0870 : state0001_0870.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0870 (by kernel_check_true)

def state0001_0871 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,6)],[0,5,6,7],828014592⟩

theorem verified0001_0871 : state0001_0871.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0871 (by kernel_check_true)

def state0001_0872 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,10),(4,1,10)],[0,5,6,7],821133312⟩

theorem verified0001_0872 : state0001_0872.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0872 (by kernel_check_true)

def state0001_0873 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,11),(4,1,3)],[0,5,6,7],859717632⟩

theorem verified0001_0873 : state0001_0873.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0873 (by kernel_check_true)

def state0001_0874 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,11),(4,1,8)],[0,5,6,7],801472512⟩

theorem verified0001_0874 : state0001_0874.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0874 (by kernel_check_true)

def state0001_0875 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,11),(4,1,9)],[0,5,6,7],801472512⟩

theorem verified0001_0875 : state0001_0875.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0875 (by kernel_check_true)

def state0001_0876 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,11),(4,1,2)],[0,5,6,7],809582592⟩

theorem verified0001_0876 : state0001_0876.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0876 (by kernel_check_true)

def state0001_0877 : PriceSearch.SearchPosition := ⟨4,13,[(3,0,1),(1,0,10),(2,1,11),(4,1,12)],[0,5,6,7],803561472⟩

theorem verified0001_0877 : state0001_0877.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0877 (by kernel_check_true)

def state0001_0878 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,11),(4,1,4)],[0,5,6,7],781074432⟩

theorem verified0001_0878 : state0001_0878.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0878 (by kernel_check_true)

def state0001_0879 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,11),(4,1,10)],[0,5,6,7],799506432⟩

theorem verified0001_0879 : state0001_0879.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0879 (by kernel_check_true)

def state0001_0880 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,11),(4,1,11)],[0,5,6,7],795574272⟩

theorem verified0001_0880 : state0001_0880.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0880 (by kernel_check_true)

def state0001_0881 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,8),(4,1,3)],[0,5,6,7],857014272⟩

theorem verified0001_0881 : state0001_0881.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0881 (by kernel_check_true)

def state0001_0882 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,8),(4,1,11)],[0,5,6,7],801226752⟩

theorem verified0001_0882 : state0001_0882.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0882 (by kernel_check_true)

def state0001_0883 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,9),(4,1,3)],[0,5,6,7],857014272⟩

theorem verified0001_0883 : state0001_0883.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0883 (by kernel_check_true)

def state0001_0884 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(1,0,10),(2,1,9),(4,1,11)],[0,5,6,7],801226752⟩

theorem verified0001_0884 : state0001_0884.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0884 (by kernel_check_true)

def state0001_0885 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,5),(4,1,3)],[0,5,6,7],854556672⟩

theorem verified0001_0885 : state0001_0885.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0885 (by kernel_check_true)

def state0001_0886 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,6),(4,1,3)],[0,5,6,7],854556672⟩

theorem verified0001_0886 : state0001_0886.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0886 (by kernel_check_true)

def state0001_0887 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,10),(2,1,7),(4,1,3)],[0,5,6,7],854556672⟩

theorem verified0001_0887 : state0001_0887.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_0887 (by kernel_check_true)

def state0001_0888 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,3)],[0,4,5,6,7],644677632⟩

private def saved0001_0888 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0856 verified0001_0856 (
    PriceSearch.Saved.insert state0001_0857 verified0001_0857 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0888 : state0001_0888.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0888 state0001_0888 (by kernel_check_true)

def state0001_0889 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,10)],[0,4,5,6,7],665321472⟩

private def saved0001_0889 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0863 verified0001_0863 (
    PriceSearch.Saved.insert state0001_0864 verified0001_0864 (
    PriceSearch.Saved.insert state0001_0865 verified0001_0865 (
    PriceSearch.Saved.insert state0001_0866 verified0001_0866 (
    PriceSearch.Saved.insert state0001_0867 verified0001_0867 (
    PriceSearch.Saved.insert state0001_0868 verified0001_0868 (
    PriceSearch.Saved.insert state0001_0869 verified0001_0869 (
    PriceSearch.Saved.insert state0001_0870 verified0001_0870 (
    PriceSearch.Saved.insert state0001_0871 verified0001_0871 (
    PriceSearch.Saved.insert state0001_0872 verified0001_0872 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_0889 : state0001_0889.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0889 state0001_0889 (by kernel_check_true)

def state0001_0890 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(1,0,10),(2,1,11)],[0,4,5,6,7],642711552⟩

private def saved0001_0890 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0873 verified0001_0873 (
    PriceSearch.Saved.insert state0001_0874 verified0001_0874 (
    PriceSearch.Saved.insert state0001_0875 verified0001_0875 (
    PriceSearch.Saved.insert state0001_0876 verified0001_0876 (
    PriceSearch.Saved.insert state0001_0877 verified0001_0877 (
    PriceSearch.Saved.insert state0001_0878 verified0001_0878 (
    PriceSearch.Saved.insert state0001_0879 verified0001_0879 (
    PriceSearch.Saved.insert state0001_0880 verified0001_0880 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_0890 : state0001_0890.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0890 state0001_0890 (by kernel_check_true)

def state0001_0891 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,8)],[0,4,5,6,7],639762432⟩

private def saved0001_0891 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0881 verified0001_0881 (
    PriceSearch.Saved.insert state0001_0882 verified0001_0882 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0891 : state0001_0891.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0891 state0001_0891 (by kernel_check_true)

def state0001_0892 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,9)],[0,4,5,6,7],639762432⟩

private def saved0001_0892 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0883 verified0001_0883 (
    PriceSearch.Saved.insert state0001_0884 verified0001_0884 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_0892 : state0001_0892.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0892 state0001_0892 (by kernel_check_true)

def state0001_0893 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,2)],[0,4,5,6,7],689897472⟩

private def saved0001_0893 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0838 verified0001_0838 (
    PriceSearch.Saved.insert state0001_0839 verified0001_0839 (
    PriceSearch.Saved.insert state0001_0840 verified0001_0840 (
    PriceSearch.Saved.insert state0001_0841 verified0001_0841 (
    PriceSearch.Saved.insert state0001_0842 verified0001_0842 (
    PriceSearch.Saved.insert state0001_0843 verified0001_0843 (
    PriceSearch.Saved.insert state0001_0844 verified0001_0844 (
    PriceSearch.Saved.insert state0001_0845 verified0001_0845 (
    PriceSearch.Saved.insert state0001_0846 verified0001_0846 (
    PriceSearch.Saved.insert state0001_0847 verified0001_0847 (
    PriceSearch.Saved.insert state0001_0848 verified0001_0848 (
    PriceSearch.Saved.insert state0001_0849 verified0001_0849 (
    PriceSearch.Saved.insert state0001_0850 verified0001_0850 (
    PriceSearch.Saved.insert state0001_0851 verified0001_0851 (
    PriceSearch.Saved.insert state0001_0852 verified0001_0852 (
    PriceSearch.Saved.insert state0001_0853 verified0001_0853 (
    PriceSearch.Saved.insert state0001_0854 verified0001_0854 (
    PriceSearch.Saved.insert state0001_0855 verified0001_0855 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))

theorem verified0001_0893 : state0001_0893.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0893 state0001_0893 (by kernel_check_true)

def state0001_0894 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,4)],[0,4,5,6,7],644677632⟩

private def saved0001_0894 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0858 verified0001_0858 (
    PriceSearch.Saved.insert state0001_0859 verified0001_0859 (
    PriceSearch.Saved.insert state0001_0860 verified0001_0860 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_0894 : state0001_0894.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0894 state0001_0894 (by kernel_check_true)

def state0001_0895 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,10),(2,1,7)],[0,4,5,6,7],636813312⟩

private def saved0001_0895 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0887 verified0001_0887 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_0895 : state0001_0895.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_0895 state0001_0895 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
