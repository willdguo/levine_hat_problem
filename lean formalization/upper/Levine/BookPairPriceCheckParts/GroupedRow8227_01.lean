import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8227_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0448 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,3,9)],[0,2,3,4,5,6],292190208⟩

theorem verified8227_0448 : state8227_0448.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0448 (by kernel_check_true)

def state8227_0449 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,5,9)],[0,2,3,4,5,6],292190208⟩

theorem verified8227_0449 : state8227_0449.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0449 (by kernel_check_true)

def state8227_0450 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,9,2)],[0,2,3,4,5,6],291422208⟩

theorem verified8227_0450 : state8227_0450.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0450 (by kernel_check_true)

def state8227_0451 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,9,8)],[0,2,3,4,5,6],291422208⟩

theorem verified8227_0451 : state8227_0451.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0451 (by kernel_check_true)

def state8227_0452 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(7,9,10)],[0,2,3,4,5,6],288811008⟩

theorem verified8227_0452 : state8227_0452.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0452 (by kernel_check_true)

def state8227_0453 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,3,2)],[0,2,3,4,5,6],295501824⟩

theorem verified8227_0453 : state8227_0453.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0453 (by kernel_check_true)

def state8227_0454 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,5,8)],[0,2,3,4,5,6],295501824⟩

theorem verified8227_0454 : state8227_0454.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0454 (by kernel_check_true)

def state8227_0455 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,3,8)],[0,2,3,4,5,6],291815424⟩

theorem verified8227_0455 : state8227_0455.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0455 (by kernel_check_true)

def state8227_0456 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,5,2)],[0,2,3,4,5,6],291815424⟩

theorem verified8227_0456 : state8227_0456.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0456 (by kernel_check_true)

def state8227_0457 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,3,7)],[0,2,3,4,5,6],311844864⟩

theorem verified8227_0457 : state8227_0457.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0457 (by kernel_check_true)

def state8227_0458 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,5,7)],[0,2,3,4,5,6],311844864⟩

theorem verified8227_0458 : state8227_0458.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0458 (by kernel_check_true)

def state8227_0459 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,1,9)],[0,2,3,4,5,6],295170048⟩

theorem verified8227_0459 : state8227_0459.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0459 (by kernel_check_true)

def state8227_0460 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,1,2)],[0,2,3,4,5,6],294340608⟩

theorem verified8227_0460 : state8227_0460.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0460 (by kernel_check_true)

def state8227_0461 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,1,8)],[0,2,3,4,5,6],294340608⟩

theorem verified8227_0461 : state8227_0461.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0461 (by kernel_check_true)

def state8227_0462 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,1,4)],[0,2,3,4,5,6],294064128⟩

theorem verified8227_0462 : state8227_0462.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0462 (by kernel_check_true)

def state8227_0463 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,4,9)],[0,2,3,4,5,6],288933888⟩

theorem verified8227_0463 : state8227_0463.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0463 (by kernel_check_true)

def state8227_0464 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(7,2,9)],[0,2,3,4,5,6],287397888⟩

theorem verified8227_0464 : state8227_0464.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0464 (by kernel_check_true)

def state8227_0465 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,6),(6,1,7),(3,0,2)],[0,2,4,5],880730112⟩

theorem verified8227_0465 : state8227_0465.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0465 (by kernel_check_true)

def state8227_0466 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,9),(7,0,6),(6,1,7),(3,0,10)],[0,2,4,5],829483008⟩

theorem verified8227_0466 : state8227_0466.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0466 (by kernel_check_true)

def state8227_0467 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,6),(6,1,7),(3,0,4)],[0,2,4,5],826564608⟩

theorem verified8227_0467 : state8227_0467.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0467 (by kernel_check_true)

def state8227_0468 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,6),(6,1,7),(3,0,5)],[0,2,4,5],827916288⟩

theorem verified8227_0468 : state8227_0468.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0468 (by kernel_check_true)

def state8227_0469 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,6),(6,1,7),(3,0,1)],[0,2,4,5],823369728⟩

theorem verified8227_0469 : state8227_0469.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0469 (by kernel_check_true)

def state8227_0470 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,6),(6,1,7),(3,0,9)],[0,2,4,5],824143872⟩

theorem verified8227_0470 : state8227_0470.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0470 (by kernel_check_true)

def state8227_0471 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,9),(7,0,6),(6,1,7),(3,0,6)],[0,2,4,5],822079488⟩

theorem verified8227_0471 : state8227_0471.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0471 (by kernel_check_true)

def state8227_0472 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,7)],[0,2,3,4,5],657457152⟩

private def saved8227_0472 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0465 verified8227_0465 (
    PriceSearch.Saved.insert state8227_0466 verified8227_0466 (
    PriceSearch.Saved.insert state8227_0467 verified8227_0467 (
    PriceSearch.Saved.insert state8227_0468 verified8227_0468 (
    PriceSearch.Saved.insert state8227_0469 verified8227_0469 (
    PriceSearch.Saved.insert state8227_0470 verified8227_0470 (
    PriceSearch.Saved.insert state8227_0471 verified8227_0471 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))

theorem verified8227_0472 : state8227_0472.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0472 state8227_0472 (by kernel_check_true)

def state8227_0473 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,6),(6,1,10)],[0,2,3,4,5],622467072⟩

theorem verified8227_0473 : state8227_0473.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0473 (by kernel_check_true)

def state8227_0474 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,9)],[0,2,3,4,5],641851392⟩

theorem verified8227_0474 : state8227_0474.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0474 (by kernel_check_true)

def state8227_0475 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,3)],[0,2,3,4,5],623566848⟩

theorem verified8227_0475 : state8227_0475.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0475 (by kernel_check_true)

def state8227_0476 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,5)],[0,2,3,4,5],623566848⟩

theorem verified8227_0476 : state8227_0476.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0476 (by kernel_check_true)

def state8227_0477 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,6)],[0,2,3,4,5],619051008⟩

theorem verified8227_0477 : state8227_0477.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0477 (by kernel_check_true)

def state8227_0478 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,2)],[0,2,3,4,5],615616512⟩

theorem verified8227_0478 : state8227_0478.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0478 (by kernel_check_true)

def state8227_0479 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,8)],[0,2,3,4,5],615616512⟩

theorem verified8227_0479 : state8227_0479.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0479 (by kernel_check_true)

def state8227_0480 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,4)],[0,2,3,4,5],616439808⟩

theorem verified8227_0480 : state8227_0480.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0480 (by kernel_check_true)

def state8227_0481 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,6),(6,1,0)],[0,2,3,4,5],596312064⟩

theorem verified8227_0481 : state8227_0481.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0481 (by kernel_check_true)

def state8227_0482 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,1),(6,1,7)],[0,2,3,4,5],611616768⟩

theorem verified8227_0482 : state8227_0482.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0482 (by kernel_check_true)

def state8227_0483 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,10),(6,1,7)],[0,2,3,4,5],608498688⟩

theorem verified8227_0483 : state8227_0483.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0483 (by kernel_check_true)

def state8227_0484 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(7,0,10),(6,1,9)],[0,2,3,4,5],602339328⟩

theorem verified8227_0484 : state8227_0484.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0484 (by kernel_check_true)

def state8227_0485 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,2),(6,1,7)],[0,2,3,4,5],611303424⟩

theorem verified8227_0485 : state8227_0485.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0485 (by kernel_check_true)

def state8227_0486 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,2),(6,1,9)],[0,2,3,4,5],606210048⟩

theorem verified8227_0486 : state8227_0486.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0486 (by kernel_check_true)

def state8227_0487 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,8),(6,1,7)],[0,2,3,4,5],611303424⟩

theorem verified8227_0487 : state8227_0487.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0487 (by kernel_check_true)

def state8227_0488 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,8),(6,1,9)],[0,2,3,4,5],606210048⟩

theorem verified8227_0488 : state8227_0488.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0488 (by kernel_check_true)

def state8227_0489 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,3),(6,1,7)],[0,2,3,4,5],602707968⟩

theorem verified8227_0489 : state8227_0489.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0489 (by kernel_check_true)

def state8227_0490 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,5),(6,1,7)],[0,2,3,4,5],602707968⟩

theorem verified8227_0490 : state8227_0490.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0490 (by kernel_check_true)

def state8227_0491 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(6,1,7)],[0,2,3,4,5],599998464⟩

theorem verified8227_0491 : state8227_0491.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0491 (by kernel_check_true)

def state8227_0492 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(7,0,7),(6,1,9)],[0,2,3,4,5],600772608⟩

theorem verified8227_0492 : state8227_0492.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0492 (by kernel_check_true)

def state8227_0493 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,0,10)],[0,2,3,4,5,6],394795008⟩

private def saved8227_0493 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0483 verified8227_0483 (
    PriceSearch.Saved.insert state8227_0484 verified8227_0484 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0493 : state8227_0493.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0493 state8227_0493 (by kernel_check_true)

def state8227_0494 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,5)],[0,2,3,4,5,6],389332992⟩

private def saved8227_0494 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0490 verified8227_0490 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0494 : state8227_0494.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0494 state8227_0494 (by kernel_check_true)

def state8227_0495 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,3)],[0,2,3,4,5,6],389332992⟩

private def saved8227_0495 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0489 verified8227_0489 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0495 : state8227_0495.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0495 state8227_0495 (by kernel_check_true)

def state8227_0496 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,1)],[0,2,3,4,5,6],391323648⟩

private def saved8227_0496 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0482 verified8227_0482 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0496 : state8227_0496.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0496 state8227_0496 (by kernel_check_true)

def state8227_0497 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,6)],[0,2,3,4,5,6],437440512⟩

private def saved8227_0497 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0472 verified8227_0472 (
    PriceSearch.Saved.insert state8227_0473 verified8227_0473 (
    PriceSearch.Saved.insert state8227_0474 verified8227_0474 (
    PriceSearch.Saved.insert state8227_0475 verified8227_0475 (
    PriceSearch.Saved.insert state8227_0476 verified8227_0476 (
    PriceSearch.Saved.insert state8227_0477 verified8227_0477 (
    PriceSearch.Saved.insert state8227_0478 verified8227_0478 (
    PriceSearch.Saved.insert state8227_0479 verified8227_0479 (
    PriceSearch.Saved.insert state8227_0480 verified8227_0480 (
    PriceSearch.Saved.insert state8227_0481 verified8227_0481 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))

theorem verified8227_0497 : state8227_0497.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0497 state8227_0497 (by kernel_check_true)

def state8227_0498 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,8)],[0,2,3,4,5,6],395685888⟩

private def saved8227_0498 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0487 verified8227_0487 (
    PriceSearch.Saved.insert state8227_0488 verified8227_0488 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0498 : state8227_0498.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0498 state8227_0498 (by kernel_check_true)

def state8227_0499 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,2)],[0,2,3,4,5,6],395685888⟩

private def saved8227_0499 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0485 verified8227_0485 (
    PriceSearch.Saved.insert state8227_0486 verified8227_0486 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0499 : state8227_0499.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0499 state8227_0499 (by kernel_check_true)

def state8227_0500 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,4)],[0,2,3,4,5,6],385210368⟩

theorem verified8227_0500 : state8227_0500.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0500 (by kernel_check_true)

def state8227_0501 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,7)],[0,2,3,4,5,6],394272768⟩

private def saved8227_0501 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0491 verified8227_0491 (
    PriceSearch.Saved.insert state8227_0492 verified8227_0492 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0501 : state8227_0501.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0501 state8227_0501 (by kernel_check_true)

def state8227_0502 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,0,9)],[0,2,3,4,5,6],368037888⟩

theorem verified8227_0502 : state8227_0502.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0502 (by kernel_check_true)

def state8227_0503 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,6)],[0,2,3,4,5,6],337047552⟩

theorem verified8227_0503 : state8227_0503.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0503 (by kernel_check_true)

def state8227_0504 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,6)],[0,2,3,4,5,6],340457472⟩

theorem verified8227_0504 : state8227_0504.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0504 (by kernel_check_true)

def state8227_0505 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,9,6)],[0,2,3,4,5,6],337108992⟩

theorem verified8227_0505 : state8227_0505.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0505 (by kernel_check_true)

def state8227_0506 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,3,6)],[0,2,3,4,5,6],333852672⟩

theorem verified8227_0506 : state8227_0506.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0506 (by kernel_check_true)

def state8227_0507 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,2,6)],[0,2,3,4,5,6],333668352⟩

theorem verified8227_0507 : state8227_0507.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0507 (by kernel_check_true)

def state8227_0508 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,1,6)],[0,2,3,4,5,6],334036992⟩

theorem verified8227_0508 : state8227_0508.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0508 (by kernel_check_true)

def state8227_0509 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,7,6)],[0,2,3,4,5,6],333791232⟩

theorem verified8227_0509 : state8227_0509.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0509 (by kernel_check_true)

def state8227_0510 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,5,6)],[0,2,3,4,5,6],333852672⟩

theorem verified8227_0510 : state8227_0510.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0510 (by kernel_check_true)

def state8227_0511 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,6)],[0,2,3,4,5,6],333668352⟩

theorem verified8227_0511 : state8227_0511.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0512 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,4,10)],[0,2,3,4,5,6],290638848⟩

theorem verified8227_0512 : state8227_0512.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0512 (by kernel_check_true)

def state8227_0513 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,7)],[0,2,3,4,5,6],291038208⟩

theorem verified8227_0513 : state8227_0513.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0513 (by kernel_check_true)

def state8227_0514 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,9,10)],[0,2,3,4,5,6],291775488⟩

theorem verified8227_0514 : state8227_0514.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0514 (by kernel_check_true)

def state8227_0515 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,5)],[0,2,3,4,5,6],290592768⟩

theorem verified8227_0515 : state8227_0515.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0515 (by kernel_check_true)

def state8227_0516 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,3)],[0,2,3,4,5,6],287336448⟩

theorem verified8227_0516 : state8227_0516.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0516 (by kernel_check_true)

def state8227_0517 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,5)],[0,2,3,4,5,6],287336448⟩

theorem verified8227_0517 : state8227_0517.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0517 (by kernel_check_true)

def state8227_0518 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,7)],[0,2,3,4,5,6],295077888⟩

theorem verified8227_0518 : state8227_0518.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0518 (by kernel_check_true)

def state8227_0519 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,9,7)],[0,2,3,4,5,6],296675328⟩

theorem verified8227_0519 : state8227_0519.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0519 (by kernel_check_true)

def state8227_0520 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,9),(7,10,11)],[0,2,3,4,5,6],285877248⟩

theorem verified8227_0520 : state8227_0520.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0520 (by kernel_check_true)

def state8227_0521 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,2)],[0,2,3,4,5,6],287397888⟩

theorem verified8227_0521 : state8227_0521.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0521 (by kernel_check_true)

def state8227_0522 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,8)],[0,2,3,4,5,6],287397888⟩

theorem verified8227_0522 : state8227_0522.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0522 (by kernel_check_true)

def state8227_0523 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,2)],[0,2,3,4,5,6],290316288⟩

theorem verified8227_0523 : state8227_0523.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0523 (by kernel_check_true)

def state8227_0524 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,8)],[0,2,3,4,5,6],290316288⟩

theorem verified8227_0524 : state8227_0524.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0524 (by kernel_check_true)

def state8227_0525 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,9,3)],[0,2,3,4,5,6],289824768⟩

theorem verified8227_0525 : state8227_0525.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0525 (by kernel_check_true)

def state8227_0526 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,9,5)],[0,2,3,4,5,6],289824768⟩

theorem verified8227_0526 : state8227_0526.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0526 (by kernel_check_true)

def state8227_0527 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,9,2)],[0,2,3,4,5,6],291176448⟩

theorem verified8227_0527 : state8227_0527.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0527 (by kernel_check_true)

def state8227_0528 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,9,8)],[0,2,3,4,5,6],291176448⟩

theorem verified8227_0528 : state8227_0528.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0528 (by kernel_check_true)

def state8227_0529 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,3)],[0,2,3,4,5,6],290592768⟩

theorem verified8227_0529 : state8227_0529.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0529 (by kernel_check_true)

def state8227_0530 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,1,7)],[0,2,3,4,5,6],287121408⟩

theorem verified8227_0530 : state8227_0530.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0530 (by kernel_check_true)

def state8227_0531 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,1,10)],[0,2,3,4,5,6],287797248⟩

theorem verified8227_0531 : state8227_0531.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0531 (by kernel_check_true)

def state8227_0532 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,10,1)],[0,2,3,4,5,6],283957248⟩

theorem verified8227_0532 : state8227_0532.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0532 (by kernel_check_true)

def state8227_0533 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,7)],[0,2,3,4,5,6],287705088⟩

theorem verified8227_0533 : state8227_0533.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0533 (by kernel_check_true)

def state8227_0534 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(7,3,10)],[0,2,3,4,5,6],284418048⟩

theorem verified8227_0534 : state8227_0534.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0534 (by kernel_check_true)

def state8227_0535 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,3,7)],[0,2,3,4,5,6],288688128⟩

theorem verified8227_0535 : state8227_0535.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0535 (by kernel_check_true)

def state8227_0536 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,5,7)],[0,2,3,4,5,6],288688128⟩

theorem verified8227_0536 : state8227_0536.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0536 (by kernel_check_true)

def state8227_0537 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,9,4)],[0,2,3,4,5,6],288251904⟩

theorem verified8227_0537 : state8227_0537.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0537 (by kernel_check_true)

def state8227_0538 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,4,9)],[0,2,3,4,5,6],286906368⟩

theorem verified8227_0538 : state8227_0538.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0538 (by kernel_check_true)

def state8227_0539 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(7,8,5)],[0,2,3,4,5,6],284325888⟩

theorem verified8227_0539 : state8227_0539.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0539 (by kernel_check_true)

def state8227_0540 : PriceSearch.SearchPosition := ⟨3,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,2),(5,0,8)],[0,2,4],1084065792⟩

theorem verified8227_0540 : state8227_0540.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0540 (by kernel_check_true)

def state8227_0541 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,2)],[0,2,4,5],882020352⟩

private def saved8227_0541 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0540 verified8227_0540 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0541 : state8227_0541.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0541 state8227_0541 (by kernel_check_true)

def state8227_0542 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,6)],[0,2,4,5],825643008⟩

theorem verified8227_0542 : state8227_0542.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0542 (by kernel_check_true)

def state8227_0543 : PriceSearch.SearchPosition := ⟨4,12,[(1,0,10),(7,0,6),(6,1,7),(3,0,11)],[0,2,4,5],830289408⟩

theorem verified8227_0543 : state8227_0543.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0543 (by kernel_check_true)

def state8227_0544 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,4)],[0,2,4,5],829728768⟩

theorem verified8227_0544 : state8227_0544.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0544 (by kernel_check_true)

def state8227_0545 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,1)],[0,2,4,5],826395648⟩

theorem verified8227_0545 : state8227_0545.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0545 (by kernel_check_true)

def state8227_0546 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,5)],[0,2,4,5],827685888⟩

theorem verified8227_0546 : state8227_0546.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0546 (by kernel_check_true)

def state8227_0547 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,9)],[0,2,4,5],829667328⟩

theorem verified8227_0547 : state8227_0547.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0547 (by kernel_check_true)

def state8227_0548 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,10)],[0,2,4,5],825596928⟩

theorem verified8227_0548 : state8227_0548.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0548 (by kernel_check_true)

def state8227_0549 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,3)],[0,2,4,5],826549248⟩

theorem verified8227_0549 : state8227_0549.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0549 (by kernel_check_true)

def state8227_0550 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,6),(6,1,7),(3,0,7)],[0,2,4,5],824491008⟩

theorem verified8227_0550 : state8227_0550.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0550 (by kernel_check_true)

def state8227_0551 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,9)],[0,2,3,4,5],646060032⟩

theorem verified8227_0551 : state8227_0551.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0551 (by kernel_check_true)

def state8227_0552 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,7)],[0,2,3,4,5],658286592⟩

private def saved8227_0552 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0541 verified8227_0541 (
    PriceSearch.Saved.insert state8227_0542 verified8227_0542 (
    PriceSearch.Saved.insert state8227_0543 verified8227_0543 (
    PriceSearch.Saved.insert state8227_0544 verified8227_0544 (
    PriceSearch.Saved.insert state8227_0545 verified8227_0545 (
    PriceSearch.Saved.insert state8227_0546 verified8227_0546 (
    PriceSearch.Saved.insert state8227_0547 verified8227_0547 (
    PriceSearch.Saved.insert state8227_0548 verified8227_0548 (
    PriceSearch.Saved.insert state8227_0549 verified8227_0549 (
    PriceSearch.Saved.insert state8227_0550 verified8227_0550 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))

theorem verified8227_0552 : state8227_0552.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0552 state8227_0552 (by kernel_check_true)

def state8227_0553 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,6),(6,1,11)],[0,2,3,4,5],621116928⟩

theorem verified8227_0553 : state8227_0553.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0553 (by kernel_check_true)

def state8227_0554 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,10)],[0,2,3,4,5],616823808⟩

theorem verified8227_0554 : state8227_0554.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0554 (by kernel_check_true)

def state8227_0555 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,3)],[0,2,3,4,5],622030848⟩

theorem verified8227_0555 : state8227_0555.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0555 (by kernel_check_true)

def state8227_0556 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,5)],[0,2,3,4,5],622030848⟩

theorem verified8227_0556 : state8227_0556.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0556 (by kernel_check_true)

def state8227_0557 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,4)],[0,2,3,4,5],617269248⟩

theorem verified8227_0557 : state8227_0557.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0557 (by kernel_check_true)

def state8227_0558 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,8)],[0,2,3,4,5],614197248⟩

theorem verified8227_0558 : state8227_0558.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0558 (by kernel_check_true)

def state8227_0559 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,2)],[0,2,3,4,5],614197248⟩

theorem verified8227_0559 : state8227_0559.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0559 (by kernel_check_true)

def state8227_0560 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,6)],[0,2,3,4,5],613106688⟩

theorem verified8227_0560 : state8227_0560.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0560 (by kernel_check_true)

def state8227_0561 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,1,0)],[0,2,3,4,5],600735744⟩

theorem verified8227_0561 : state8227_0561.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0561 (by kernel_check_true)

def state8227_0562 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,0,7)],[0,2,3,4,5],548984832⟩

theorem verified8227_0562 : state8227_0562.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0562 (by kernel_check_true)

def state8227_0563 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,6),(6,11,7)],[0,2,3,4,5],539831808⟩

theorem verified8227_0563 : state8227_0563.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0563 (by kernel_check_true)

def state8227_0564 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(6,10,7)],[0,2,3,4,5],540100608⟩

theorem verified8227_0564 : state8227_0564.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0564 (by kernel_check_true)

def state8227_0565 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,1),(6,1,7)],[0,2,3,4,5],608845824⟩

theorem verified8227_0565 : state8227_0565.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0565 (by kernel_check_true)

def state8227_0566 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,1),(6,1,9)],[0,2,3,4,5],602723328⟩

theorem verified8227_0566 : state8227_0566.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0566 (by kernel_check_true)

def state8227_0567 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,1),(6,1,11)],[0,2,3,4,5],571244544⟩

theorem verified8227_0567 : state8227_0567.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0567 (by kernel_check_true)

def state8227_0568 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(6,1,7)],[0,2,3,4,5],608498688⟩

theorem verified8227_0568 : state8227_0568.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0568 (by kernel_check_true)

def state8227_0569 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(6,1,9)],[0,2,3,4,5],602339328⟩

theorem verified8227_0569 : state8227_0569.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0569 (by kernel_check_true)

def state8227_0570 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(6,1,7)],[0,2,3,4,5],608099328⟩

theorem verified8227_0570 : state8227_0570.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0570 (by kernel_check_true)

def state8227_0571 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(6,1,9)],[0,2,3,4,5],605434368⟩

theorem verified8227_0571 : state8227_0571.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0571 (by kernel_check_true)

def state8227_0572 : PriceSearch.SearchPosition := ⟨5,13,[(1,0,10),(7,0,11),(6,1,12)],[0,2,3,4,5],569677824⟩

theorem verified8227_0572 : state8227_0572.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0572 (by kernel_check_true)

def state8227_0573 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(6,1,10)],[0,2,3,4,5],563318784⟩

theorem verified8227_0573 : state8227_0573.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0573 (by kernel_check_true)

def state8227_0574 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(6,1,11)],[0,2,3,4,5],563318784⟩

theorem verified8227_0574 : state8227_0574.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0574 (by kernel_check_true)

def state8227_0575 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(6,1,3)],[0,2,3,4,5],570384384⟩

theorem verified8227_0575 : state8227_0575.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0575 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0576 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,2),(6,1,7)],[0,2,3,4,5],608600064⟩

theorem verified8227_0576 : state8227_0576.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0576 (by kernel_check_true)

def state8227_0577 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,2),(6,1,9)],[0,2,3,4,5],607822848⟩

theorem verified8227_0577 : state8227_0577.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0577 (by kernel_check_true)

def state8227_0578 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,2),(6,1,11)],[0,2,3,4,5],570998784⟩

theorem verified8227_0578 : state8227_0578.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0578 (by kernel_check_true)

def state8227_0579 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,8),(6,1,7)],[0,2,3,4,5],608600064⟩

theorem verified8227_0579 : state8227_0579.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0579 (by kernel_check_true)

def state8227_0580 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,8),(6,1,9)],[0,2,3,4,5],607822848⟩

theorem verified8227_0580 : state8227_0580.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0580 (by kernel_check_true)

def state8227_0581 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,8),(6,1,11)],[0,2,3,4,5],570998784⟩

theorem verified8227_0581 : state8227_0581.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0581 (by kernel_check_true)

def state8227_0582 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,8),(6,1,10)],[0,2,3,4,5],563994624⟩

theorem verified8227_0582 : state8227_0582.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0582 (by kernel_check_true)

def state8227_0583 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,3),(6,1,7)],[0,2,3,4,5],601863168⟩

theorem verified8227_0583 : state8227_0583.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0583 (by kernel_check_true)

def state8227_0584 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,3),(6,1,9)],[0,2,3,4,5],600004608⟩

theorem verified8227_0584 : state8227_0584.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0584 (by kernel_check_true)

def state8227_0585 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,5),(6,1,7)],[0,2,3,4,5],601863168⟩

theorem verified8227_0585 : state8227_0585.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0585 (by kernel_check_true)

def state8227_0586 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,5),(6,1,9)],[0,2,3,4,5],600004608⟩

theorem verified8227_0586 : state8227_0586.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0586 (by kernel_check_true)

def state8227_0587 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,4),(6,1,7)],[0,2,3,4,5],587716608⟩

theorem verified8227_0587 : state8227_0587.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0587 (by kernel_check_true)

def state8227_0588 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(6,1,7)],[0,2,3,4,5],601227264⟩

theorem verified8227_0588 : state8227_0588.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0588 (by kernel_check_true)

def state8227_0589 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(6,1,9)],[0,2,3,4,5],603506688⟩

theorem verified8227_0589 : state8227_0589.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0589 (by kernel_check_true)

def state8227_0590 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,7),(6,1,11)],[0,2,3,4,5],568295424⟩

theorem verified8227_0590 : state8227_0590.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0590 (by kernel_check_true)

def state8227_0591 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,0,11)],[0,2,3,4,5,6],399172608⟩

private def saved8227_0591 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0570 verified8227_0570 (
    PriceSearch.Saved.insert state8227_0571 verified8227_0571 (
    PriceSearch.Saved.insert state8227_0572 verified8227_0572 (
    PriceSearch.Saved.insert state8227_0573 verified8227_0573 (
    PriceSearch.Saved.insert state8227_0574 verified8227_0574 (
    PriceSearch.Saved.insert state8227_0575 verified8227_0575 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))

theorem verified8227_0591 : state8227_0591.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0591 state8227_0591 (by kernel_check_true)

def state8227_0592 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,7)],[0,2,3,4,5,6],396331008⟩

private def saved8227_0592 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0588 verified8227_0588 (
    PriceSearch.Saved.insert state8227_0589 verified8227_0589 (
    PriceSearch.Saved.insert state8227_0590 verified8227_0590 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0592 : state8227_0592.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0592 state8227_0592 (by kernel_check_true)

def state8227_0593 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,2)],[0,2,3,4,5,6],398788608⟩

private def saved8227_0593 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0576 verified8227_0576 (
    PriceSearch.Saved.insert state8227_0577 verified8227_0577 (
    PriceSearch.Saved.insert state8227_0578 verified8227_0578 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0593 : state8227_0593.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0593 state8227_0593 (by kernel_check_true)

def state8227_0594 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,1)],[0,2,3,4,5,6],397744128⟩

private def saved8227_0594 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0565 verified8227_0565 (
    PriceSearch.Saved.insert state8227_0566 verified8227_0566 (
    PriceSearch.Saved.insert state8227_0567 verified8227_0567 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0594 : state8227_0594.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0594 state8227_0594 (by kernel_check_true)

def state8227_0595 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,9)],[0,2,3,4,5,6],394795008⟩

private def saved8227_0595 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0568 verified8227_0568 (
    PriceSearch.Saved.insert state8227_0569 verified8227_0569 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0595 : state8227_0595.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0595 state8227_0595 (by kernel_check_true)

def state8227_0596 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,6)],[0,2,3,4,5,6],443768832⟩

private def saved8227_0596 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0551 verified8227_0551 (
    PriceSearch.Saved.insert state8227_0552 verified8227_0552 (
    PriceSearch.Saved.insert state8227_0553 verified8227_0553 (
    PriceSearch.Saved.insert state8227_0554 verified8227_0554 (
    PriceSearch.Saved.insert state8227_0555 verified8227_0555 (
    PriceSearch.Saved.insert state8227_0556 verified8227_0556 (
    PriceSearch.Saved.insert state8227_0557 verified8227_0557 (
    PriceSearch.Saved.insert state8227_0558 verified8227_0558 (
    PriceSearch.Saved.insert state8227_0559 verified8227_0559 (
    PriceSearch.Saved.insert state8227_0560 verified8227_0560 (
    PriceSearch.Saved.insert state8227_0561 verified8227_0561 (
    PriceSearch.Saved.insert state8227_0562 verified8227_0562 (
    PriceSearch.Saved.insert state8227_0563 verified8227_0563 (
    PriceSearch.Saved.insert state8227_0564 verified8227_0564 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))

theorem verified8227_0596 : state8227_0596.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0596 state8227_0596 (by kernel_check_true)

def state8227_0597 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,8)],[0,2,3,4,5,6],398788608⟩

private def saved8227_0597 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0579 verified8227_0579 (
    PriceSearch.Saved.insert state8227_0580 verified8227_0580 (
    PriceSearch.Saved.insert state8227_0581 verified8227_0581 (
    PriceSearch.Saved.insert state8227_0582 verified8227_0582 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))

theorem verified8227_0597 : state8227_0597.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0597 state8227_0597 (by kernel_check_true)

def state8227_0598 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,3)],[0,2,3,4,5,6],393750528⟩

private def saved8227_0598 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0583 verified8227_0583 (
    PriceSearch.Saved.insert state8227_0584 verified8227_0584 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0598 : state8227_0598.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0598 state8227_0598 (by kernel_check_true)

def state8227_0599 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,5)],[0,2,3,4,5,6],393750528⟩

private def saved8227_0599 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0585 verified8227_0585 (
    PriceSearch.Saved.insert state8227_0586 verified8227_0586 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0599 : state8227_0599.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0599 state8227_0599 (by kernel_check_true)

def state8227_0600 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,4)],[0,2,3,4,5,6],391001088⟩

private def saved8227_0600 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0587 verified8227_0587 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0600 : state8227_0600.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0600 state8227_0600 (by kernel_check_true)

def state8227_0601 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,10)],[0,2,3,4,5,6],376793088⟩

theorem verified8227_0601 : state8227_0601.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0601 (by kernel_check_true)

def state8227_0602 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,6)],[0,2,3,4,5,6],339965952⟩

theorem verified8227_0602 : state8227_0602.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0602 (by kernel_check_true)

def state8227_0603 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,6)],[0,2,3,4,5,6],342961152⟩

theorem verified8227_0603 : state8227_0603.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0603 (by kernel_check_true)

def state8227_0604 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,6)],[0,2,3,4,5,6],342700032⟩

theorem verified8227_0604 : state8227_0604.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0604 (by kernel_check_true)

def state8227_0605 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,9,6)],[0,2,3,4,5,6],339873792⟩

theorem verified8227_0605 : state8227_0605.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0605 (by kernel_check_true)

def state8227_0606 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,7,6)],[0,2,3,4,5,6],335419392⟩

theorem verified8227_0606 : state8227_0606.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0606 (by kernel_check_true)

def state8227_0607 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,6)],[0,2,3,4,5,6],336125952⟩

theorem verified8227_0607 : state8227_0607.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0607 (by kernel_check_true)

def state8227_0608 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,6)],[0,2,3,4,5,6],336125952⟩

theorem verified8227_0608 : state8227_0608.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0608 (by kernel_check_true)

def state8227_0609 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,6)],[0,2,3,4,5,6],337201152⟩

theorem verified8227_0609 : state8227_0609.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0609 (by kernel_check_true)

def state8227_0610 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,6)],[0,2,3,4,5,6],337201152⟩

theorem verified8227_0610 : state8227_0610.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0610 (by kernel_check_true)

def state8227_0611 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,6)],[0,2,3,4,5,6],334497792⟩

theorem verified8227_0611 : state8227_0611.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0611 (by kernel_check_true)

def state8227_0612 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,4,11)],[0,2,3,4,5,6],292021248⟩

theorem verified8227_0612 : state8227_0612.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0612 (by kernel_check_true)

def state8227_0613 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,3)],[0,2,3,4,5,6],289486848⟩

theorem verified8227_0613 : state8227_0613.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0613 (by kernel_check_true)

def state8227_0614 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,5)],[0,2,3,4,5,6],289486848⟩

theorem verified8227_0614 : state8227_0614.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0614 (by kernel_check_true)

def state8227_0615 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,1,11)],[0,2,3,4,5,6],290930688⟩

theorem verified8227_0615 : state8227_0615.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0615 (by kernel_check_true)

def state8227_0616 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,10,11)],[0,2,3,4,5,6],295746048⟩

theorem verified8227_0616 : state8227_0616.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0616 (by kernel_check_true)

def state8227_0617 : PriceSearch.SearchPosition := ⟨6,13,[(1,0,10),(7,11,12)],[0,2,3,4,5,6],288956928⟩

theorem verified8227_0617 : state8227_0617.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0617 (by kernel_check_true)

def state8227_0618 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,2)],[0,2,3,4,5,6],290623488⟩

theorem verified8227_0618 : state8227_0618.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0618 (by kernel_check_true)

def state8227_0619 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,8)],[0,2,3,4,5,6],290623488⟩

theorem verified8227_0619 : state8227_0619.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0619 (by kernel_check_true)

def state8227_0620 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,7)],[0,2,3,4,5,6],292075008⟩

theorem verified8227_0620 : state8227_0620.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0620 (by kernel_check_true)

def state8227_0621 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,9)],[0,2,3,4,5,6],294878208⟩

theorem verified8227_0621 : state8227_0621.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0621 (by kernel_check_true)

def state8227_0622 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,3)],[0,2,3,4,5,6],290193408⟩

theorem verified8227_0622 : state8227_0622.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0622 (by kernel_check_true)

def state8227_0623 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,5)],[0,2,3,4,5,6],290193408⟩

theorem verified8227_0623 : state8227_0623.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0623 (by kernel_check_true)

def state8227_0624 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,9)],[0,2,3,4,5,6],302911488⟩

theorem verified8227_0624 : state8227_0624.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0624 (by kernel_check_true)

def state8227_0625 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,9)],[0,2,3,4,5,6],289847808⟩

theorem verified8227_0625 : state8227_0625.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0625 (by kernel_check_true)

def state8227_0626 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,7)],[0,2,3,4,5,6],292282368⟩

theorem verified8227_0626 : state8227_0626.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0626 (by kernel_check_true)

def state8227_0627 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,3)],[0,2,3,4,5,6],294878208⟩

theorem verified8227_0627 : state8227_0627.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0627 (by kernel_check_true)

def state8227_0628 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,5)],[0,2,3,4,5,6],294878208⟩

theorem verified8227_0628 : state8227_0628.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0628 (by kernel_check_true)

def state8227_0629 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,7)],[0,2,3,4,5,6],294571008⟩

theorem verified8227_0629 : state8227_0629.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0629 (by kernel_check_true)

def state8227_0630 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,9,7)],[0,2,3,4,5,6],293403648⟩

theorem verified8227_0630 : state8227_0630.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0630 (by kernel_check_true)

def state8227_0631 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,2,11)],[0,2,3,4,5,6],287290368⟩

theorem verified8227_0631 : state8227_0631.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0631 (by kernel_check_true)

def state8227_0632 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,8,11)],[0,2,3,4,5,6],287290368⟩

theorem verified8227_0632 : state8227_0632.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0632 (by kernel_check_true)

def state8227_0633 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,2)],[0,2,3,4,5,6],296229888⟩

theorem verified8227_0633 : state8227_0633.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0633 (by kernel_check_true)

def state8227_0634 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,8)],[0,2,3,4,5,6],296229888⟩

theorem verified8227_0634 : state8227_0634.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0634 (by kernel_check_true)

def state8227_0635 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,2)],[0,2,3,4,5,6],291391488⟩

theorem verified8227_0635 : state8227_0635.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0635 (by kernel_check_true)

def state8227_0636 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,8)],[0,2,3,4,5,6],291391488⟩

theorem verified8227_0636 : state8227_0636.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0636 (by kernel_check_true)

def state8227_0637 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,1)],[0,2,3,4,5,6],294448128⟩

theorem verified8227_0637 : state8227_0637.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0637 (by kernel_check_true)

def state8227_0638 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,1)],[0,2,3,4,5,6],286983168⟩

theorem verified8227_0638 : state8227_0638.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0638 (by kernel_check_true)

def state8227_0639 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,7)],[0,2,3,4,5,6],296383488⟩

theorem verified8227_0639 : state8227_0639.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0639 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0640 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,3,11)],[0,2,3,4,5,6],288427008⟩

theorem verified8227_0640 : state8227_0640.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0640 (by kernel_check_true)

def state8227_0641 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,5,11)],[0,2,3,4,5,6],288427008⟩

theorem verified8227_0641 : state8227_0641.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0641 (by kernel_check_true)

def state8227_0642 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,9,11)],[0,2,3,4,5,6],288066048⟩

theorem verified8227_0642 : state8227_0642.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0642 (by kernel_check_true)

def state8227_0643 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,2)],[0,2,3,4,5,6],289640448⟩

theorem verified8227_0643 : state8227_0643.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0643 (by kernel_check_true)

def state8227_0644 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,8)],[0,2,3,4,5,6],289640448⟩

theorem verified8227_0644 : state8227_0644.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0644 (by kernel_check_true)

def state8227_0645 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,4)],[0,2,3,4,5,6],291753984⟩

theorem verified8227_0645 : state8227_0645.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0645 (by kernel_check_true)

def state8227_0646 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,7,9)],[0,2,3,4,5,6],288949248⟩

theorem verified8227_0646 : state8227_0646.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0646 (by kernel_check_true)

def state8227_0647 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,9)],[0,2,3,4,5,6],287244288⟩

theorem verified8227_0647 : state8227_0647.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0647 (by kernel_check_true)

def state8227_0648 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,9)],[0,2,3,4,5,6],287244288⟩

theorem verified8227_0648 : state8227_0648.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0648 (by kernel_check_true)

def state8227_0649 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,3)],[0,2,3,4,5,6],287367168⟩

theorem verified8227_0649 : state8227_0649.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0649 (by kernel_check_true)

def state8227_0650 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,5)],[0,2,3,4,5,6],287367168⟩

theorem verified8227_0650 : state8227_0650.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0650 (by kernel_check_true)

def state8227_0651 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,5)],[0,2,3,4,5,6],286430208⟩

theorem verified8227_0651 : state8227_0651.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0651 (by kernel_check_true)

def state8227_0652 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,3)],[0,2,3,4,5,6],286430208⟩

theorem verified8227_0652 : state8227_0652.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0652 (by kernel_check_true)

def state8227_0653 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,7,11)],[0,2,3,4,5,6],285838848⟩

theorem verified8227_0653 : state8227_0653.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0653 (by kernel_check_true)

def state8227_0654 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,7)],[0,2,3,4,5,6],287874048⟩

theorem verified8227_0654 : state8227_0654.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0654 (by kernel_check_true)

def state8227_0655 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,7)],[0,2,3,4,5,6],287874048⟩

theorem verified8227_0655 : state8227_0655.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0655 (by kernel_check_true)

def state8227_0656 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,9)],[0,2,3,4,5,6],287305728⟩

theorem verified8227_0656 : state8227_0656.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0656 (by kernel_check_true)

def state8227_0657 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,9)],[0,2,3,4,5,6],287305728⟩

theorem verified8227_0657 : state8227_0657.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0657 (by kernel_check_true)

def state8227_0658 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,9,3)],[0,2,3,4,5,6],286583808⟩

theorem verified8227_0658 : state8227_0658.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0658 (by kernel_check_true)

def state8227_0659 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,9,5)],[0,2,3,4,5,6],286583808⟩

theorem verified8227_0659 : state8227_0659.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0659 (by kernel_check_true)

def state8227_0660 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,9,2)],[0,2,3,4,5,6],288795648⟩

theorem verified8227_0660 : state8227_0660.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0660 (by kernel_check_true)

def state8227_0661 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,9,10)],[0,2,3,4,5,6],287551488⟩

theorem verified8227_0661 : state8227_0661.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0661 (by kernel_check_true)

def state8227_0662 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,5)],[0,2,3,4,5,6],288319488⟩

theorem verified8227_0662 : state8227_0662.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0662 (by kernel_check_true)

def state8227_0663 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,3)],[0,2,3,4,5,6],288319488⟩

theorem verified8227_0663 : state8227_0663.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0663 (by kernel_check_true)

def state8227_0664 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,2)],[0,2,3,4,5,6],288319488⟩

theorem verified8227_0664 : state8227_0664.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0664 (by kernel_check_true)

def state8227_0665 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,4)],[0,2,3,4,5,6],285892608⟩

theorem verified8227_0665 : state8227_0665.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0665 (by kernel_check_true)

def state8227_0666 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,2)],[0,2,3,4,5,6],288703488⟩

theorem verified8227_0666 : state8227_0666.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0666 (by kernel_check_true)

def state8227_0667 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,7)],[0,2,3,4,5,6],289686528⟩

theorem verified8227_0667 : state8227_0667.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0667 (by kernel_check_true)

def state8227_0668 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,7)],[0,2,3,4,5,6],289686528⟩

theorem verified8227_0668 : state8227_0668.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0668 (by kernel_check_true)

def state8227_0669 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,9,4)],[0,2,3,4,5,6],286967808⟩

theorem verified8227_0669 : state8227_0669.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0669 (by kernel_check_true)

def state8227_0670 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,2)],[0,2,3,4,5,6],286645248⟩

theorem verified8227_0670 : state8227_0670.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0670 (by kernel_check_true)

def state8227_0671 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,8)],[0,2,3,4,5,6],286645248⟩

theorem verified8227_0671 : state8227_0671.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0671 (by kernel_check_true)

def state8227_0672 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,7,5)],[0,2,3,4,5,6],284510208⟩

theorem verified8227_0672 : state8227_0672.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0672 (by kernel_check_true)

def state8227_0673 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,3)],[0,2,3,4,5,6],289410048⟩

theorem verified8227_0673 : state8227_0673.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0673 (by kernel_check_true)

def state8227_0674 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,5)],[0,2,3,4,5,6],289410048⟩

theorem verified8227_0674 : state8227_0674.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0674 (by kernel_check_true)

def state8227_0675 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,7,2)],[0,2,3,4,5,6],284971008⟩

theorem verified8227_0675 : state8227_0675.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0675 (by kernel_check_true)

def state8227_0676 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(6,1,7),(3,0,2),(5,0,8)],[0,2,4,7],866353152⟩

theorem verified8227_0676 : state8227_0676.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0676 (by kernel_check_true)

def state8227_0677 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,2),(6,1,7),(3,0,2),(5,0,10)],[0,2,4,7],825643008⟩

theorem verified8227_0677 : state8227_0677.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0677 (by kernel_check_true)

def state8227_0678 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(6,1,7),(3,0,2),(5,0,6)],[0,2,4,7],827240448⟩

theorem verified8227_0678 : state8227_0678.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0678 (by kernel_check_true)

def state8227_0679 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(6,1,7),(3,0,2),(5,0,1)],[0,2,4,7],822601728⟩

theorem verified8227_0679 : state8227_0679.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0679 (by kernel_check_true)

def state8227_0680 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(6,1,7),(3,0,2),(5,0,4)],[0,2,4,7],821925888⟩

theorem verified8227_0680 : state8227_0680.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0680 (by kernel_check_true)

def state8227_0681 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(6,1,7),(3,0,2),(5,0,3)],[0,2,4,7],820942848⟩

theorem verified8227_0681 : state8227_0681.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0681 (by kernel_check_true)

def state8227_0682 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(6,1,7),(3,0,2),(5,0,7)],[0,2,4,7],823676928⟩

theorem verified8227_0682 : state8227_0682.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0682 (by kernel_check_true)

def state8227_0683 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,2)],[0,2,4,5,7],662249472⟩

private def saved8227_0683 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0676 verified8227_0676 (
    PriceSearch.Saved.insert state8227_0677 verified8227_0677 (
    PriceSearch.Saved.insert state8227_0678 verified8227_0678 (
    PriceSearch.Saved.insert state8227_0679 verified8227_0679 (
    PriceSearch.Saved.insert state8227_0680 verified8227_0680 (
    PriceSearch.Saved.insert state8227_0681 verified8227_0681 (
    PriceSearch.Saved.insert state8227_0682 verified8227_0682 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))

theorem verified8227_0683 : state8227_0683.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0683 state8227_0683 (by kernel_check_true)

def state8227_0684 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,7),(3,0,10)],[0,2,4,5,7],617852928⟩

theorem verified8227_0684 : state8227_0684.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0684 (by kernel_check_true)

def state8227_0685 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,4)],[0,2,4,5,7],614744064⟩

theorem verified8227_0685 : state8227_0685.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0685 (by kernel_check_true)

def state8227_0686 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,6)],[0,2,4,5,7],615481344⟩

theorem verified8227_0686 : state8227_0686.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0686 (by kernel_check_true)

def state8227_0687 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,9)],[0,2,4,5,7],618590208⟩

theorem verified8227_0687 : state8227_0687.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0687 (by kernel_check_true)

def state8227_0688 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,1)],[0,2,4,5,7],614320128⟩

theorem verified8227_0688 : state8227_0688.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0688 (by kernel_check_true)

def state8227_0689 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,3)],[0,2,4,5,7],613152768⟩

theorem verified8227_0689 : state8227_0689.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0689 (by kernel_check_true)

def state8227_0690 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,5)],[0,2,4,5,7],612968448⟩

theorem verified8227_0690 : state8227_0690.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0690 (by kernel_check_true)

def state8227_0691 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,7)],[0,2,4,5,7],610443264⟩

theorem verified8227_0691 : state8227_0691.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0691 (by kernel_check_true)

def state8227_0692 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,0,8)],[0,2,4,5,7],598069248⟩

theorem verified8227_0692 : state8227_0692.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0692 (by kernel_check_true)

def state8227_0693 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,7),(3,10,2)],[0,2,4,5,7],566965248⟩

theorem verified8227_0693 : state8227_0693.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0693 (by kernel_check_true)

def state8227_0694 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,7,2)],[0,2,4,5,7],566704128⟩

theorem verified8227_0694 : state8227_0694.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0694 (by kernel_check_true)

def state8227_0695 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,9,2)],[0,2,4,5,7],560191488⟩

theorem verified8227_0695 : state8227_0695.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0695 (by kernel_check_true)

def state8227_0696 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,8,2)],[0,2,4,5,7],563202048⟩

theorem verified8227_0696 : state8227_0696.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0696 (by kernel_check_true)

def state8227_0697 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,7),(3,3,2)],[0,2,4,5,7],559208448⟩

theorem verified8227_0697 : state8227_0697.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0697 (by kernel_check_true)

def state8227_0698 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,3)],[0,3,4,5,7],638349312⟩

theorem verified8227_0698 : state8227_0698.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0698 (by kernel_check_true)

def state8227_0699 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,7)],[0,3,4,5,7],605319168⟩

theorem verified8227_0699 : state8227_0699.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0699 (by kernel_check_true)

def state8227_0700 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,8)],[0,3,4,5,7],588638208⟩

theorem verified8227_0700 : state8227_0700.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0700 (by kernel_check_true)

def state8227_0701 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,9),(2,1,10)],[0,3,4,5,7],594966528⟩

theorem verified8227_0701 : state8227_0701.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0701 (by kernel_check_true)

def state8227_0702 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,2)],[0,3,4,5,7],595365888⟩

theorem verified8227_0702 : state8227_0702.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0702 (by kernel_check_true)

def state8227_0703 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,4)],[0,3,4,5,7],592662528⟩

theorem verified8227_0703 : state8227_0703.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0703 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0704 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,0)],[0,3,4,5,7],588730368⟩

theorem verified8227_0704 : state8227_0704.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0704 (by kernel_check_true)

def state8227_0705 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,6)],[0,3,4,5,7],588484608⟩

theorem verified8227_0705 : state8227_0705.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0705 (by kernel_check_true)

def state8227_0706 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,9),(2,1,9)],[0,3,4,5,7],577671168⟩

theorem verified8227_0706 : state8227_0706.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0706 (by kernel_check_true)

def state8227_0707 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,10),(3,0,2)],[0,2,4,5,7],621616128⟩

theorem verified8227_0707 : state8227_0707.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0707 (by kernel_check_true)

def state8227_0708 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,2),(6,1,10),(3,0,11)],[0,2,4,5,7],580921344⟩

theorem verified8227_0708 : state8227_0708.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0708 (by kernel_check_true)

def state8227_0709 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,10),(3,0,1)],[0,2,4,5,7],578494464⟩

theorem verified8227_0709 : state8227_0709.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0709 (by kernel_check_true)

def state8227_0710 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,10),(3,0,9)],[0,2,4,5,7],583778304⟩

theorem verified8227_0710 : state8227_0710.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0710 (by kernel_check_true)

def state8227_0711 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,10),(3,0,10)],[0,2,4,5,7],578187264⟩

theorem verified8227_0711 : state8227_0711.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0711 (by kernel_check_true)

def state8227_0712 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,3),(3,0,2)],[0,2,4,5,7],620126208⟩

theorem verified8227_0712 : state8227_0712.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0712 (by kernel_check_true)

def state8227_0713 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,3),(3,0,10)],[0,2,4,5,7],579846144⟩

theorem verified8227_0713 : state8227_0713.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0713 (by kernel_check_true)

def state8227_0714 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,3),(3,0,1)],[0,2,4,5,7],578985984⟩

theorem verified8227_0714 : state8227_0714.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0714 (by kernel_check_true)

def state8227_0715 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,5),(3,0,2)],[0,2,4,5,7],620464128⟩

theorem verified8227_0715 : state8227_0715.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0715 (by kernel_check_true)

def state8227_0716 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,5),(3,0,7)],[0,2,4,5,7],576528384⟩

theorem verified8227_0716 : state8227_0716.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0716 (by kernel_check_true)

def state8227_0717 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,5),(3,0,10)],[0,2,4,5,7],581750784⟩

theorem verified8227_0717 : state8227_0717.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0717 (by kernel_check_true)

def state8227_0718 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,2),(3,0,2)],[0,2,4,5,7],612384768⟩

theorem verified8227_0718 : state8227_0718.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0718 (by kernel_check_true)

def state8227_0719 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,2),(3,0,7)],[0,2,4,5,7],575299584⟩

theorem verified8227_0719 : state8227_0719.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0719 (by kernel_check_true)

def state8227_0720 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,2),(3,0,10)],[0,2,4,5,7],572534784⟩

theorem verified8227_0720 : state8227_0720.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0720 (by kernel_check_true)

def state8227_0721 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,4),(3,0,2)],[0,2,4,5,7],615856128⟩

theorem verified8227_0721 : state8227_0721.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0721 (by kernel_check_true)

def state8227_0722 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,4),(3,0,10)],[0,2,4,5,7],574930944⟩

theorem verified8227_0722 : state8227_0722.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0722 (by kernel_check_true)

def state8227_0723 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,4),(3,0,1)],[0,2,4,5,7],570138624⟩

theorem verified8227_0723 : state8227_0723.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0723 (by kernel_check_true)

def state8227_0724 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,6),(3,0,2)],[0,2,4,5,7],617269248⟩

theorem verified8227_0724 : state8227_0724.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0724 (by kernel_check_true)

def state8227_0725 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,6),(3,0,10)],[0,2,4,5,7],576528384⟩

theorem verified8227_0725 : state8227_0725.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0725 (by kernel_check_true)

def state8227_0726 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,6),(3,0,1)],[0,2,4,5,7],570753024⟩

theorem verified8227_0726 : state8227_0726.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0726 (by kernel_check_true)

def state8227_0727 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,8),(3,0,2)],[0,2,4,5,7],618067968⟩

theorem verified8227_0727 : state8227_0727.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0727 (by kernel_check_true)

def state8227_0728 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(6,1,8),(3,0,10)],[0,2,4,5,7],575668224⟩

theorem verified8227_0728 : state8227_0728.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0728 (by kernel_check_true)

def state8227_0729 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(6,1,8),(3,0,1)],[0,2,4,5,7],586113024⟩

theorem verified8227_0729 : state8227_0729.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0729 (by kernel_check_true)

def state8227_0730 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,1,10)],[0,2,3,4,5,7],408972288⟩

private def saved8227_0730 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0707 verified8227_0707 (
    PriceSearch.Saved.insert state8227_0708 verified8227_0708 (
    PriceSearch.Saved.insert state8227_0709 verified8227_0709 (
    PriceSearch.Saved.insert state8227_0710 verified8227_0710 (
    PriceSearch.Saved.insert state8227_0711 verified8227_0711 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0730 : state8227_0730.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0730 state8227_0730 (by kernel_check_true)

def state8227_0731 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,9)],[0,2,3,4,5,7],438239232⟩

private def saved8227_0731 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0698 verified8227_0698 (
    PriceSearch.Saved.insert state8227_0699 verified8227_0699 (
    PriceSearch.Saved.insert state8227_0700 verified8227_0700 (
    PriceSearch.Saved.insert state8227_0701 verified8227_0701 (
    PriceSearch.Saved.insert state8227_0702 verified8227_0702 (
    PriceSearch.Saved.insert state8227_0703 verified8227_0703 (
    PriceSearch.Saved.insert state8227_0704 verified8227_0704 (
    PriceSearch.Saved.insert state8227_0705 verified8227_0705 (
    PriceSearch.Saved.insert state8227_0706 verified8227_0706 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))

theorem verified8227_0731 : state8227_0731.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0731 state8227_0731 (by kernel_check_true)

def state8227_0732 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,7)],[0,2,3,4,5,7],441556992⟩

private def saved8227_0732 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0683 verified8227_0683 (
    PriceSearch.Saved.insert state8227_0684 verified8227_0684 (
    PriceSearch.Saved.insert state8227_0685 verified8227_0685 (
    PriceSearch.Saved.insert state8227_0686 verified8227_0686 (
    PriceSearch.Saved.insert state8227_0687 verified8227_0687 (
    PriceSearch.Saved.insert state8227_0688 verified8227_0688 (
    PriceSearch.Saved.insert state8227_0689 verified8227_0689 (
    PriceSearch.Saved.insert state8227_0690 verified8227_0690 (
    PriceSearch.Saved.insert state8227_0691 verified8227_0691 (
    PriceSearch.Saved.insert state8227_0692 verified8227_0692 (
    PriceSearch.Saved.insert state8227_0693 verified8227_0693 (
    PriceSearch.Saved.insert state8227_0694 verified8227_0694 (
    PriceSearch.Saved.insert state8227_0695 verified8227_0695 (
    PriceSearch.Saved.insert state8227_0696 verified8227_0696 (
    PriceSearch.Saved.insert state8227_0697 verified8227_0697 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))

theorem verified8227_0732 : state8227_0732.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0732 state8227_0732 (by kernel_check_true)

def state8227_0733 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,3)],[0,2,3,4,5,7],407076864⟩

private def saved8227_0733 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0712 verified8227_0712 (
    PriceSearch.Saved.insert state8227_0713 verified8227_0713 (
    PriceSearch.Saved.insert state8227_0714 verified8227_0714 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0733 : state8227_0733.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0733 state8227_0733 (by kernel_check_true)

def state8227_0734 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,5)],[0,2,3,4,5,7],410640384⟩

private def saved8227_0734 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0715 verified8227_0715 (
    PriceSearch.Saved.insert state8227_0716 verified8227_0716 (
    PriceSearch.Saved.insert state8227_0717 verified8227_0717 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0734 : state8227_0734.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0734 state8227_0734 (by kernel_check_true)

def state8227_0735 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,6)],[0,2,3,4,5,7],405110784⟩

private def saved8227_0735 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0724 verified8227_0724 (
    PriceSearch.Saved.insert state8227_0725 verified8227_0725 (
    PriceSearch.Saved.insert state8227_0726 verified8227_0726 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0735 : state8227_0735.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0735 state8227_0735 (by kernel_check_true)

def state8227_0736 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,8)],[0,2,3,4,5,7],400723968⟩

private def saved8227_0736 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0727 verified8227_0727 (
    PriceSearch.Saved.insert state8227_0728 verified8227_0728 (
    PriceSearch.Saved.insert state8227_0729 verified8227_0729 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0736 : state8227_0736.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0736 state8227_0736 (by kernel_check_true)

def state8227_0737 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,4)],[0,2,3,4,5,7],403550208⟩

private def saved8227_0737 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0721 verified8227_0721 (
    PriceSearch.Saved.insert state8227_0722 verified8227_0722 (
    PriceSearch.Saved.insert state8227_0723 verified8227_0723 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0737 : state8227_0737.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0737 state8227_0737 (by kernel_check_true)

def state8227_0738 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,2)],[0,2,3,4,5,7],402167808⟩

private def saved8227_0738 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0718 verified8227_0718 (
    PriceSearch.Saved.insert state8227_0719 verified8227_0719 (
    PriceSearch.Saved.insert state8227_0720 verified8227_0720 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0738 : state8227_0738.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0738 state8227_0738 (by kernel_check_true)

def state8227_0739 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,1,0)],[0,2,3,4,5,7],380289024⟩

theorem verified8227_0739 : state8227_0739.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0739 (by kernel_check_true)

def state8227_0740 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,0,7)],[0,2,3,4,5,7],333852672⟩

theorem verified8227_0740 : state8227_0740.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0740 (by kernel_check_true)

def state8227_0741 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,0,9)],[0,2,3,4,5,7],328937472⟩

theorem verified8227_0741 : state8227_0741.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0741 (by kernel_check_true)

def state8227_0742 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,10,7)],[0,2,3,4,5,7],321558528⟩

theorem verified8227_0742 : state8227_0742.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0742 (by kernel_check_true)

def state8227_0743 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,4,7)],[0,2,3,4,5,7],321773568⟩

theorem verified8227_0743 : state8227_0743.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0743 (by kernel_check_true)

def state8227_0744 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,2,7)],[0,2,3,4,5,7],315475968⟩

theorem verified8227_0744 : state8227_0744.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0744 (by kernel_check_true)

def state8227_0745 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,3,7)],[0,2,3,4,5,7],322572288⟩

theorem verified8227_0745 : state8227_0745.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0745 (by kernel_check_true)

def state8227_0746 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,8,7)],[0,2,3,4,5,7],321435648⟩

theorem verified8227_0746 : state8227_0746.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0746 (by kernel_check_true)

def state8227_0747 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,10,9)],[0,2,3,4,5,7],323908608⟩

theorem verified8227_0747 : state8227_0747.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0747 (by kernel_check_true)

def state8227_0748 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,6,7)],[0,2,3,4,5,7],315998208⟩

theorem verified8227_0748 : state8227_0748.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0748 (by kernel_check_true)

def state8227_0749 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,6,9)],[0,2,3,4,5,7],321687552⟩

theorem verified8227_0749 : state8227_0749.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0749 (by kernel_check_true)

def state8227_0750 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,8,9)],[0,2,3,4,5,7],320335872⟩

theorem verified8227_0750 : state8227_0750.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0750 (by kernel_check_true)

def state8227_0751 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,3,9)],[0,2,3,4,5,7],321564672⟩

theorem verified8227_0751 : state8227_0751.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0751 (by kernel_check_true)

def state8227_0752 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,5,7)],[0,2,3,4,5,7],310321152⟩

theorem verified8227_0752 : state8227_0752.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0752 (by kernel_check_true)

def state8227_0753 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,4,9)],[0,2,3,4,5,7],324329472⟩

theorem verified8227_0753 : state8227_0753.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0753 (by kernel_check_true)

def state8227_0754 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,0,10)],[0,2,3,4,5,7],299655168⟩

theorem verified8227_0754 : state8227_0754.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0754 (by kernel_check_true)

def state8227_0755 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,2,10)],[0,2,3,4,5,7],277684224⟩

theorem verified8227_0755 : state8227_0755.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0755 (by kernel_check_true)

def state8227_0756 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,4,10)],[0,2,3,4,5,7],280931328⟩

theorem verified8227_0756 : state8227_0756.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0756 (by kernel_check_true)

def state8227_0757 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,10,5)],[0,2,3,4,5,7],281124864⟩

theorem verified8227_0757 : state8227_0757.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0757 (by kernel_check_true)

def state8227_0758 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,5,9)],[0,2,3,4,5,7],308785152⟩

theorem verified8227_0758 : state8227_0758.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0758 (by kernel_check_true)

def state8227_0759 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,2,9)],[0,2,3,4,5,7],324108288⟩

theorem verified8227_0759 : state8227_0759.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0759 (by kernel_check_true)

def state8227_0760 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,0,2)],[0,2,3,4,5,7],291883008⟩

theorem verified8227_0760 : state8227_0760.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0760 (by kernel_check_true)

def state8227_0761 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,0,4)],[0,2,3,4,5,7],289701888⟩

theorem verified8227_0761 : state8227_0761.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0761 (by kernel_check_true)

def state8227_0762 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,0,6)],[0,2,3,4,5,7],296153088⟩

theorem verified8227_0762 : state8227_0762.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0762 (by kernel_check_true)

def state8227_0763 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,0,8)],[0,2,3,4,5,7],296337408⟩

theorem verified8227_0763 : state8227_0763.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0763 (by kernel_check_true)

def state8227_0764 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,0,3)],[0,2,3,4,5,7],291852288⟩

theorem verified8227_0764 : state8227_0764.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0764 (by kernel_check_true)

def state8227_0765 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,0,5)],[0,2,3,4,5,7],302481408⟩

theorem verified8227_0765 : state8227_0765.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0765 (by kernel_check_true)

def state8227_0766 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,3,10)],[0,2,3,4,5,7],279656448⟩

theorem verified8227_0766 : state8227_0766.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0766 (by kernel_check_true)

def state8227_0767 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,3,5)],[0,2,3,4,5,7],284811264⟩

theorem verified8227_0767 : state8227_0767.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0767 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0768 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,4,6)],[0,2,3,4,5,7],281960448⟩

theorem verified8227_0768 : state8227_0768.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0768 (by kernel_check_true)

def state8227_0769 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,2),(6,10,11)],[0,2,3,4,5,7],276639744⟩

theorem verified8227_0769 : state8227_0769.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0769 (by kernel_check_true)

def state8227_0770 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,8,10)],[0,2,3,4,5,7],279035904⟩

theorem verified8227_0770 : state8227_0770.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0770 (by kernel_check_true)

def state8227_0771 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,4,8)],[0,2,3,4,5,7],278335488⟩

theorem verified8227_0771 : state8227_0771.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0771 (by kernel_check_true)

def state8227_0772 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,2,5)],[0,2,3,4,5,7],279527424⟩

theorem verified8227_0772 : state8227_0772.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0772 (by kernel_check_true)

def state8227_0773 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,4,5)],[0,2,3,4,5,7],285179904⟩

theorem verified8227_0773 : state8227_0773.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0773 (by kernel_check_true)

def state8227_0774 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,8,5)],[0,2,3,4,5,7],282476544⟩

theorem verified8227_0774 : state8227_0774.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0774 (by kernel_check_true)

def state8227_0775 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,7,9)],[0,2,3,4,5,7],283213824⟩

theorem verified8227_0775 : state8227_0775.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0775 (by kernel_check_true)

def state8227_0776 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,10,6)],[0,2,3,4,5,7],276148224⟩

theorem verified8227_0776 : state8227_0776.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0776 (by kernel_check_true)

def state8227_0777 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(6,6,10)],[0,2,3,4,5,7],276999168⟩

theorem verified8227_0777 : state8227_0777.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0777 (by kernel_check_true)

def state8227_0778 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(6,4,2)],[0,2,3,4,5,7],279748608⟩

theorem verified8227_0778 : state8227_0778.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0778 (by kernel_check_true)

def state8227_0779 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,1,7),(3,0,2),(5,0,8)],[0,2,4,7],866353152⟩

theorem verified8227_0779 : state8227_0779.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0779 (by kernel_check_true)

def state8227_0780 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,8),(6,1,7),(3,0,2),(5,0,10)],[0,2,4,7],829728768⟩

theorem verified8227_0780 : state8227_0780.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0780 (by kernel_check_true)

def state8227_0781 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,1,7),(3,0,2),(5,0,4)],[0,2,4,7],829298688⟩

theorem verified8227_0781 : state8227_0781.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0781 (by kernel_check_true)

def state8227_0782 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,1,7),(3,0,2),(5,0,6)],[0,2,4,7],829052928⟩

theorem verified8227_0782 : state8227_0782.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0782 (by kernel_check_true)

def state8227_0783 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,1,7),(3,0,2),(5,0,1)],[0,2,4,7],825151488⟩

theorem verified8227_0783 : state8227_0783.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0783 (by kernel_check_true)

def state8227_0784 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,1,7),(3,0,2),(5,0,9)],[0,2,4,7],826564608⟩

theorem verified8227_0784 : state8227_0784.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0784 (by kernel_check_true)

def state8227_0785 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,1,7),(3,0,2),(5,0,3)],[0,2,4,7],823922688⟩

theorem verified8227_0785 : state8227_0785.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0785 (by kernel_check_true)

def state8227_0786 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,2)],[0,2,4,5,7],668516352⟩

private def saved8227_0786 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0779 verified8227_0779 (
    PriceSearch.Saved.insert state8227_0780 verified8227_0780 (
    PriceSearch.Saved.insert state8227_0781 verified8227_0781 (
    PriceSearch.Saved.insert state8227_0782 verified8227_0782 (
    PriceSearch.Saved.insert state8227_0783 verified8227_0783 (
    PriceSearch.Saved.insert state8227_0784 verified8227_0784 (
    PriceSearch.Saved.insert state8227_0785 verified8227_0785 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))

theorem verified8227_0786 : state8227_0786.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0786 state8227_0786 (by kernel_check_true)

def state8227_0787 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,7),(3,0,10)],[0,2,4,5,7],620064768⟩

theorem verified8227_0787 : state8227_0787.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0787 (by kernel_check_true)

def state8227_0788 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,6)],[0,2,4,5,7],618676224⟩

theorem verified8227_0788 : state8227_0788.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0788 (by kernel_check_true)

def state8227_0789 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,1)],[0,2,4,5,7],621047808⟩

theorem verified8227_0789 : state8227_0789.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0789 (by kernel_check_true)

def state8227_0790 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,4)],[0,2,4,5,7],615481344⟩

theorem verified8227_0790 : state8227_0790.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0790 (by kernel_check_true)

def state8227_0791 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,7)],[0,2,4,5,7],612016128⟩

theorem verified8227_0791 : state8227_0791.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0791 (by kernel_check_true)

def state8227_0792 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,9)],[0,2,4,5,7],622977024⟩

theorem verified8227_0792 : state8227_0792.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0792 (by kernel_check_true)

def state8227_0793 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,5)],[0,2,4,5,7],614129664⟩

theorem verified8227_0793 : state8227_0793.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0793 (by kernel_check_true)

def state8227_0794 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,3)],[0,2,4,5,7],615241728⟩

theorem verified8227_0794 : state8227_0794.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0794 (by kernel_check_true)

def state8227_0795 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,0,8)],[0,2,4,5,7],597178368⟩

theorem verified8227_0795 : state8227_0795.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0795 (by kernel_check_true)

def state8227_0796 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,7),(3,10,2)],[0,2,4,5,7],565874688⟩

theorem verified8227_0796 : state8227_0796.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0796 (by kernel_check_true)

def state8227_0797 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,7,2)],[0,2,4,5,7],564461568⟩

theorem verified8227_0797 : state8227_0797.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0797 (by kernel_check_true)

def state8227_0798 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,9,2)],[0,2,4,5,7],560283648⟩

theorem verified8227_0798 : state8227_0798.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0798 (by kernel_check_true)

def state8227_0799 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,7),(3,8,2)],[0,2,4,5,7],561020928⟩

theorem verified8227_0799 : state8227_0799.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0799 (by kernel_check_true)

def state8227_0800 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,8),(6,1,9),(2,1,3),(7,0,6)],[0,3,4,5],858734592⟩

theorem verified8227_0800 : state8227_0800.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0800 (by kernel_check_true)

def state8227_0801 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,3)],[0,3,4,5,7],653156352⟩

private def saved8227_0801 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0800 verified8227_0800 (
    PriceSearch.Saved.empty ledger8227 ranks8227)

theorem verified8227_0801 : state8227_0801.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0801 state8227_0801 (by kernel_check_true)

def state8227_0802 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,7)],[0,3,4,5,7],633520128⟩

theorem verified8227_0802 : state8227_0802.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0802 (by kernel_check_true)

def state8227_0803 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,9),(2,1,10)],[0,3,4,5,7],614350848⟩

theorem verified8227_0803 : state8227_0803.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0803 (by kernel_check_true)

def state8227_0804 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,2)],[0,3,4,5,7],610910208⟩

theorem verified8227_0804 : state8227_0804.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0804 (by kernel_check_true)

def state8227_0805 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,0)],[0,3,4,5,7],611002368⟩

theorem verified8227_0805 : state8227_0805.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0805 (by kernel_check_true)

def state8227_0806 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,4)],[0,3,4,5,7],609742848⟩

theorem verified8227_0806 : state8227_0806.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0806 (by kernel_check_true)

def state8227_0807 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,6)],[0,3,4,5,7],608299008⟩

theorem verified8227_0807 : state8227_0807.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0807 (by kernel_check_true)

def state8227_0808 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,8)],[0,3,4,5,7],611862528⟩

theorem verified8227_0808 : state8227_0808.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0808 (by kernel_check_true)

def state8227_0809 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,5)],[0,3,4,5,7],596840448⟩

theorem verified8227_0809 : state8227_0809.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0809 (by kernel_check_true)

def state8227_0810 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,9),(2,1,9)],[0,3,4,5,7],592416768⟩

theorem verified8227_0810 : state8227_0810.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0810 (by kernel_check_true)

def state8227_0811 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,10),(3,0,2)],[0,2,4,5,7],628850688⟩

theorem verified8227_0811 : state8227_0811.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0811 (by kernel_check_true)

def state8227_0812 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,8),(6,1,10),(3,0,11)],[0,2,4,5,7],581289984⟩

theorem verified8227_0812 : state8227_0812.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0812 (by kernel_check_true)

def state8227_0813 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,10),(3,0,1)],[0,2,4,5,7],582303744⟩

theorem verified8227_0813 : state8227_0813.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0813 (by kernel_check_true)

def state8227_0814 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,10),(3,0,9)],[0,2,4,5,7],585191424⟩

theorem verified8227_0814 : state8227_0814.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0814 (by kernel_check_true)

def state8227_0815 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,10),(3,0,10)],[0,2,4,5,7],580583424⟩

theorem verified8227_0815 : state8227_0815.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0815 (by kernel_check_true)

def state8227_0816 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,3),(3,0,2)],[0,2,4,5,7],630786048⟩

theorem verified8227_0816 : state8227_0816.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0816 (by kernel_check_true)

def state8227_0817 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,3),(3,0,1)],[0,2,4,5,7],585621504⟩

theorem verified8227_0817 : state8227_0817.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0817 (by kernel_check_true)

def state8227_0818 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,3),(3,0,10)],[0,2,4,5,7],583593984⟩

theorem verified8227_0818 : state8227_0818.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0818 (by kernel_check_true)

def state8227_0819 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,5),(3,0,2)],[0,2,4,5,7],625317888⟩

theorem verified8227_0819 : state8227_0819.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0819 (by kernel_check_true)

def state8227_0820 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,5),(3,0,10)],[0,2,4,5,7],578433024⟩

theorem verified8227_0820 : state8227_0820.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0820 (by kernel_check_true)

def state8227_0821 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,5),(3,0,1)],[0,2,4,5,7],577019904⟩

theorem verified8227_0821 : state8227_0821.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0821 (by kernel_check_true)

def state8227_0822 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,2),(3,0,2)],[0,2,4,5,7],620863488⟩

theorem verified8227_0822 : state8227_0822.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0822 (by kernel_check_true)

def state8227_0823 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,2),(3,0,10)],[0,2,4,5,7],573272064⟩

theorem verified8227_0823 : state8227_0823.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0823 (by kernel_check_true)

def state8227_0824 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,4),(3,0,2)],[0,2,4,5,7],622061568⟩

theorem verified8227_0824 : state8227_0824.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0824 (by kernel_check_true)

def state8227_0825 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,4),(3,0,10)],[0,2,4,5,7],573763584⟩

theorem verified8227_0825 : state8227_0825.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0825 (by kernel_check_true)

def state8227_0826 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,6),(3,0,2)],[0,2,4,5,7],624181248⟩

theorem verified8227_0826 : state8227_0826.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0826 (by kernel_check_true)

def state8227_0827 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,6),(3,0,10)],[0,2,4,5,7],577142784⟩

theorem verified8227_0827 : state8227_0827.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0827 (by kernel_check_true)

def state8227_0828 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,8),(3,0,2)],[0,2,4,5,7],624058368⟩

theorem verified8227_0828 : state8227_0828.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0828 (by kernel_check_true)

def state8227_0829 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(6,1,8),(3,0,1)],[0,2,4,5,7],588201984⟩

theorem verified8227_0829 : state8227_0829.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0829 (by kernel_check_true)

def state8227_0830 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,8),(6,1,8),(3,0,10)],[0,2,4,5,7],575668224⟩

theorem verified8227_0830 : state8227_0830.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0830 (by kernel_check_true)

def state8227_0831 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,6)],[0,2,3,4,5,7],405110784⟩

private def saved8227_0831 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0826 verified8227_0826 (
    PriceSearch.Saved.insert state8227_0827 verified8227_0827 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0831 : state8227_0831.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0831 state8227_0831 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_0832 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,4)],[0,2,3,4,5,7],403550208⟩

private def saved8227_0832 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0824 verified8227_0824 (
    PriceSearch.Saved.insert state8227_0825 verified8227_0825 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0832 : state8227_0832.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0832 state8227_0832 (by kernel_check_true)

def state8227_0833 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,2)],[0,2,3,4,5,7],400723968⟩

private def saved8227_0833 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0822 verified8227_0822 (
    PriceSearch.Saved.insert state8227_0823 verified8227_0823 (
    PriceSearch.Saved.empty ledger8227 ranks8227))

theorem verified8227_0833 : state8227_0833.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0833 state8227_0833 (by kernel_check_true)

def state8227_0834 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,9)],[0,2,3,4,5,7],438239232⟩

private def saved8227_0834 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0801 verified8227_0801 (
    PriceSearch.Saved.insert state8227_0802 verified8227_0802 (
    PriceSearch.Saved.insert state8227_0803 verified8227_0803 (
    PriceSearch.Saved.insert state8227_0804 verified8227_0804 (
    PriceSearch.Saved.insert state8227_0805 verified8227_0805 (
    PriceSearch.Saved.insert state8227_0806 verified8227_0806 (
    PriceSearch.Saved.insert state8227_0807 verified8227_0807 (
    PriceSearch.Saved.insert state8227_0808 verified8227_0808 (
    PriceSearch.Saved.insert state8227_0809 verified8227_0809 (
    PriceSearch.Saved.insert state8227_0810 verified8227_0810 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))

theorem verified8227_0834 : state8227_0834.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0834 state8227_0834 (by kernel_check_true)

def state8227_0835 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,1,10)],[0,2,3,4,5,7],408972288⟩

private def saved8227_0835 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0811 verified8227_0811 (
    PriceSearch.Saved.insert state8227_0812 verified8227_0812 (
    PriceSearch.Saved.insert state8227_0813 verified8227_0813 (
    PriceSearch.Saved.insert state8227_0814 verified8227_0814 (
    PriceSearch.Saved.insert state8227_0815 verified8227_0815 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))

theorem verified8227_0835 : state8227_0835.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0835 state8227_0835 (by kernel_check_true)

def state8227_0836 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,7)],[0,2,3,4,5,7],441556992⟩

private def saved8227_0836 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0786 verified8227_0786 (
    PriceSearch.Saved.insert state8227_0787 verified8227_0787 (
    PriceSearch.Saved.insert state8227_0788 verified8227_0788 (
    PriceSearch.Saved.insert state8227_0789 verified8227_0789 (
    PriceSearch.Saved.insert state8227_0790 verified8227_0790 (
    PriceSearch.Saved.insert state8227_0791 verified8227_0791 (
    PriceSearch.Saved.insert state8227_0792 verified8227_0792 (
    PriceSearch.Saved.insert state8227_0793 verified8227_0793 (
    PriceSearch.Saved.insert state8227_0794 verified8227_0794 (
    PriceSearch.Saved.insert state8227_0795 verified8227_0795 (
    PriceSearch.Saved.insert state8227_0796 verified8227_0796 (
    PriceSearch.Saved.insert state8227_0797 verified8227_0797 (
    PriceSearch.Saved.insert state8227_0798 verified8227_0798 (
    PriceSearch.Saved.insert state8227_0799 verified8227_0799 (
    PriceSearch.Saved.empty ledger8227 ranks8227))))))))))))))

theorem verified8227_0836 : state8227_0836.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0836 state8227_0836 (by kernel_check_true)

def state8227_0837 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,3)],[0,2,3,4,5,7],410640384⟩

private def saved8227_0837 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0816 verified8227_0816 (
    PriceSearch.Saved.insert state8227_0817 verified8227_0817 (
    PriceSearch.Saved.insert state8227_0818 verified8227_0818 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0837 : state8227_0837.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0837 state8227_0837 (by kernel_check_true)

def state8227_0838 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,5)],[0,2,3,4,5,7],407076864⟩

private def saved8227_0838 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0819 verified8227_0819 (
    PriceSearch.Saved.insert state8227_0820 verified8227_0820 (
    PriceSearch.Saved.insert state8227_0821 verified8227_0821 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0838 : state8227_0838.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0838 state8227_0838 (by kernel_check_true)

def state8227_0839 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,8)],[0,2,3,4,5,7],402167808⟩

private def saved8227_0839 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0828 verified8227_0828 (
    PriceSearch.Saved.insert state8227_0829 verified8227_0829 (
    PriceSearch.Saved.insert state8227_0830 verified8227_0830 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))

theorem verified8227_0839 : state8227_0839.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0839 state8227_0839 (by kernel_check_true)

def state8227_0840 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,0)],[0,2,3,4,5,7],380289024⟩

theorem verified8227_0840 : state8227_0840.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0840 (by kernel_check_true)

def state8227_0841 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,7)],[0,2,3,4,5,7],333852672⟩

theorem verified8227_0841 : state8227_0841.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0841 (by kernel_check_true)

def state8227_0842 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,7)],[0,2,3,4,5,7],321558528⟩

theorem verified8227_0842 : state8227_0842.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0842 (by kernel_check_true)

def state8227_0843 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,9)],[0,2,3,4,5,7],328937472⟩

theorem verified8227_0843 : state8227_0843.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0843 (by kernel_check_true)

def state8227_0844 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,2,7)],[0,2,3,4,5,7],321435648⟩

theorem verified8227_0844 : state8227_0844.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0844 (by kernel_check_true)

def state8227_0845 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,9)],[0,2,3,4,5,7],323908608⟩

theorem verified8227_0845 : state8227_0845.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0845 (by kernel_check_true)

def state8227_0846 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,5,7)],[0,2,3,4,5,7],322572288⟩

theorem verified8227_0846 : state8227_0846.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0846 (by kernel_check_true)

def state8227_0847 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,4,7)],[0,2,3,4,5,7],321773568⟩

theorem verified8227_0847 : state8227_0847.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0847 (by kernel_check_true)

def state8227_0848 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,6,7)],[0,2,3,4,5,7],315998208⟩

theorem verified8227_0848 : state8227_0848.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0848 (by kernel_check_true)

def state8227_0849 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,7)],[0,2,3,4,5,7],315475968⟩

theorem verified8227_0849 : state8227_0849.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0849 (by kernel_check_true)

def state8227_0850 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,2,9)],[0,2,3,4,5,7],320335872⟩

theorem verified8227_0850 : state8227_0850.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0850 (by kernel_check_true)

def state8227_0851 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,5,9)],[0,2,3,4,5,7],321564672⟩

theorem verified8227_0851 : state8227_0851.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0851 (by kernel_check_true)

def state8227_0852 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,6,9)],[0,2,3,4,5,7],321687552⟩

theorem verified8227_0852 : state8227_0852.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0852 (by kernel_check_true)

def state8227_0853 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,3,7)],[0,2,3,4,5,7],310321152⟩

theorem verified8227_0853 : state8227_0853.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0853 (by kernel_check_true)

def state8227_0854 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,4,9)],[0,2,3,4,5,7],324329472⟩

theorem verified8227_0854 : state8227_0854.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0854 (by kernel_check_true)

def state8227_0855 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,0,10)],[0,2,3,4,5,7],299655168⟩

theorem verified8227_0855 : state8227_0855.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0855 (by kernel_check_true)

def state8227_0856 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,5,10)],[0,2,3,4,5,7],279656448⟩

theorem verified8227_0856 : state8227_0856.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0856 (by kernel_check_true)

def state8227_0857 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,2,10)],[0,2,3,4,5,7],279035904⟩

theorem verified8227_0857 : state8227_0857.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0857 (by kernel_check_true)

def state8227_0858 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,4,10)],[0,2,3,4,5,7],280931328⟩

theorem verified8227_0858 : state8227_0858.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0858 (by kernel_check_true)

def state8227_0859 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,8,10)],[0,2,3,4,5,7],277684224⟩

theorem verified8227_0859 : state8227_0859.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0859 (by kernel_check_true)

def state8227_0860 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,3)],[0,2,3,4,5,7],281124864⟩

theorem verified8227_0860 : state8227_0860.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0860 (by kernel_check_true)

def state8227_0861 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,3,9)],[0,2,3,4,5,7],308785152⟩

theorem verified8227_0861 : state8227_0861.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0861 (by kernel_check_true)

def state8227_0862 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,9)],[0,2,3,4,5,7],324108288⟩

theorem verified8227_0862 : state8227_0862.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0862 (by kernel_check_true)

def state8227_0863 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,2)],[0,2,3,4,5,7],296337408⟩

theorem verified8227_0863 : state8227_0863.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0863 (by kernel_check_true)

def state8227_0864 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,4)],[0,2,3,4,5,7],289701888⟩

theorem verified8227_0864 : state8227_0864.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0864 (by kernel_check_true)

def state8227_0865 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,6)],[0,2,3,4,5,7],296153088⟩

theorem verified8227_0865 : state8227_0865.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0865 (by kernel_check_true)

def state8227_0866 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,8)],[0,2,3,4,5,7],291883008⟩

theorem verified8227_0866 : state8227_0866.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0866 (by kernel_check_true)

def state8227_0867 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,3)],[0,2,3,4,5,7],302481408⟩

theorem verified8227_0867 : state8227_0867.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0867 (by kernel_check_true)

def state8227_0868 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,0,5)],[0,2,3,4,5,7],291852288⟩

theorem verified8227_0868 : state8227_0868.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0868 (by kernel_check_true)

def state8227_0869 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,4,6)],[0,2,3,4,5,7],281960448⟩

theorem verified8227_0869 : state8227_0869.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0869 (by kernel_check_true)

def state8227_0870 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,5,3)],[0,2,3,4,5,7],284811264⟩

theorem verified8227_0870 : state8227_0870.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0870 (by kernel_check_true)

def state8227_0871 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,8),(6,10,11)],[0,2,3,4,5,7],276639744⟩

theorem verified8227_0871 : state8227_0871.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0871 (by kernel_check_true)

def state8227_0872 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,6,10)],[0,2,3,4,5,7],276999168⟩

theorem verified8227_0872 : state8227_0872.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0872 (by kernel_check_true)

def state8227_0873 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,4,2)],[0,2,3,4,5,7],278335488⟩

theorem verified8227_0873 : state8227_0873.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0873 (by kernel_check_true)

def state8227_0874 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,4,8)],[0,2,3,4,5,7],279748608⟩

theorem verified8227_0874 : state8227_0874.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0874 (by kernel_check_true)

def state8227_0875 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,2,3)],[0,2,3,4,5,7],282476544⟩

theorem verified8227_0875 : state8227_0875.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0875 (by kernel_check_true)

def state8227_0876 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,4,3)],[0,2,3,4,5,7],285179904⟩

theorem verified8227_0876 : state8227_0876.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0876 (by kernel_check_true)

def state8227_0877 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,3)],[0,2,3,4,5,7],279527424⟩

theorem verified8227_0877 : state8227_0877.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0877 (by kernel_check_true)

def state8227_0878 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,9)],[0,2,3,4,5,7],283213824⟩

theorem verified8227_0878 : state8227_0878.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0878 (by kernel_check_true)

def state8227_0879 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,5,6)],[0,2,3,4,5,7],277561344⟩

theorem verified8227_0879 : state8227_0879.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0879 (by kernel_check_true)

def state8227_0880 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,2)],[0,2,3,4,5,7],274243584⟩

theorem verified8227_0880 : state8227_0880.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0880 (by kernel_check_true)

def state8227_0881 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(6,1,7),(2,1,3),(3,0,2)],[0,4,5,7],881958912⟩

theorem verified8227_0881 : state8227_0881.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0881 (by kernel_check_true)

def state8227_0882 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(6,1,7),(2,1,3),(3,0,1)],[0,4,5,7],851079168⟩

theorem verified8227_0882 : state8227_0882.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0882 (by kernel_check_true)

def state8227_0883 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,3),(6,1,7),(2,1,3),(3,0,10)],[0,4,5,7],833061888⟩

theorem verified8227_0883 : state8227_0883.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0883 (by kernel_check_true)

def state8227_0884 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(6,1,7),(2,1,3),(3,0,6)],[0,4,5,7],835196928⟩

theorem verified8227_0884 : state8227_0884.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0884 (by kernel_check_true)

def state8227_0885 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(6,1,7),(2,1,3),(3,0,9)],[0,4,5,7],838606848⟩

theorem verified8227_0885 : state8227_0885.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0885 (by kernel_check_true)

def state8227_0886 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(6,1,7),(2,1,3),(3,0,5)],[0,4,5,7],827854848⟩

theorem verified8227_0886 : state8227_0886.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0886 (by kernel_check_true)

def state8227_0887 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(6,1,7),(2,1,3),(3,0,7)],[0,4,5,7],824260608⟩

theorem verified8227_0887 : state8227_0887.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0887 (by kernel_check_true)

def state8227_0888 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,3)],[0,3,4,5,7],666365952⟩

private def saved8227_0888 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_0881 verified8227_0881 (
    PriceSearch.Saved.insert state8227_0882 verified8227_0882 (
    PriceSearch.Saved.insert state8227_0883 verified8227_0883 (
    PriceSearch.Saved.insert state8227_0884 verified8227_0884 (
    PriceSearch.Saved.insert state8227_0885 verified8227_0885 (
    PriceSearch.Saved.insert state8227_0886 verified8227_0886 (
    PriceSearch.Saved.insert state8227_0887 verified8227_0887 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))

theorem verified8227_0888 : state8227_0888.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_0888 state8227_0888 (by kernel_check_true)

def state8227_0889 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(6,1,7),(2,1,10)],[0,3,4,5,7],617945088⟩

theorem verified8227_0889 : state8227_0889.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0889 (by kernel_check_true)

def state8227_0890 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,7)],[0,3,4,5,7],619296768⟩

theorem verified8227_0890 : state8227_0890.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0890 (by kernel_check_true)

def state8227_0891 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,0)],[0,3,4,5,7],617023488⟩

theorem verified8227_0891 : state8227_0891.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0891 (by kernel_check_true)

def state8227_0892 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,2)],[0,3,4,5,7],618467328⟩

theorem verified8227_0892 : state8227_0892.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0892 (by kernel_check_true)

def state8227_0893 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,4)],[0,3,4,5,7],616316928⟩

theorem verified8227_0893 : state8227_0893.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0893 (by kernel_check_true)

def state8227_0894 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,6)],[0,3,4,5,7],609896448⟩

theorem verified8227_0894 : state8227_0894.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0894 (by kernel_check_true)

def state8227_0895 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(6,1,7),(2,1,9)],[0,3,4,5,7],607408128⟩

theorem verified8227_0895 : state8227_0895.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_0895 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
