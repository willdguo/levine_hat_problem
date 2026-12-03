import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8133_00

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0448 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,8,10)],[0,2,3,4,5,7],298518528⟩

theorem verified8133_0448 : state8133_0448.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0448 (by kernel_check_true)

def state8133_0449 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,8),(6,10,11)],[0,2,3,4,5,7],289755648⟩

theorem verified8133_0449 : state8133_0449.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0449 (by kernel_check_true)

def state8133_0450 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,7,10)],[0,2,3,4,5,7],313310208⟩

theorem verified8133_0450 : state8133_0450.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0450 (by kernel_check_true)

def state8133_0451 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,2)],[0,2,3,4,5,7],292122624⟩

theorem verified8133_0451 : state8133_0451.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0451 (by kernel_check_true)

def state8133_0452 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,3)],[0,2,3,4,5,7],292122624⟩

theorem verified8133_0452 : state8133_0452.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0452 (by kernel_check_true)

def state8133_0453 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,5)],[0,2,3,4,5,7],292122624⟩

theorem verified8133_0453 : state8133_0453.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0453 (by kernel_check_true)

def state8133_0454 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,9)],[0,2,3,4,5,7],310990848⟩

theorem verified8133_0454 : state8133_0454.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0454 (by kernel_check_true)

def state8133_0455 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,9)],[0,2,3,4,5,7],294678528⟩

theorem verified8133_0455 : state8133_0455.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0455 (by kernel_check_true)

def state8133_0456 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,3,5)],[0,2,3,4,5,7],292835328⟩

theorem verified8133_0456 : state8133_0456.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0456 (by kernel_check_true)

def state8133_0457 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,4,2)],[0,2,3,4,5,7],292835328⟩

theorem verified8133_0457 : state8133_0457.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0457 (by kernel_check_true)

def state8133_0458 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,5,3)],[0,2,3,4,5,7],292835328⟩

theorem verified8133_0458 : state8133_0458.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0458 (by kernel_check_true)

def state8133_0459 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,2,10)],[0,2,3,4,5,7],286798848⟩

theorem verified8133_0459 : state8133_0459.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0459 (by kernel_check_true)

def state8133_0460 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,4,10)],[0,2,3,4,5,7],286798848⟩

theorem verified8133_0460 : state8133_0460.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0460 (by kernel_check_true)

def state8133_0461 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,5,10)],[0,2,3,4,5,7],286798848⟩

theorem verified8133_0461 : state8133_0461.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0461 (by kernel_check_true)

def state8133_0462 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,9,2)],[0,2,3,4,5,7],291446784⟩

theorem verified8133_0462 : state8133_0462.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0462 (by kernel_check_true)

def state8133_0463 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,9,3)],[0,2,3,4,5,7],291446784⟩

theorem verified8133_0463 : state8133_0463.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0463 (by kernel_check_true)

def state8133_0464 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,9,5)],[0,2,3,4,5,7],291446784⟩

theorem verified8133_0464 : state8133_0464.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0464 (by kernel_check_true)

def state8133_0465 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,4)],[0,2,3,4,5,7],292122624⟩

theorem verified8133_0465 : state8133_0465.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0465 (by kernel_check_true)

def state8133_0466 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,2)],[0,2,3,4,5,7],289603584⟩

theorem verified8133_0466 : state8133_0466.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0466 (by kernel_check_true)

def state8133_0467 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,3)],[0,2,3,4,5,7],289603584⟩

theorem verified8133_0467 : state8133_0467.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0467 (by kernel_check_true)

def state8133_0468 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,4)],[0,2,3,4,5,7],289603584⟩

theorem verified8133_0468 : state8133_0468.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0468 (by kernel_check_true)

def state8133_0469 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,1,5)],[0,2,3,4,5,7],289603584⟩

theorem verified8133_0469 : state8133_0469.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0469 (by kernel_check_true)

def state8133_0470 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,9,1)],[0,2,3,4,5,7],295815168⟩

theorem verified8133_0470 : state8133_0470.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0470 (by kernel_check_true)

def state8133_0471 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,2)],[0,2,3,4,5,7],315039744⟩

theorem verified8133_0471 : state8133_0471.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0471 (by kernel_check_true)

def state8133_0472 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,3)],[0,2,3,4,5,7],315039744⟩

theorem verified8133_0472 : state8133_0472.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0472 (by kernel_check_true)

def state8133_0473 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,4)],[0,2,3,4,5,7],315039744⟩

theorem verified8133_0473 : state8133_0473.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0473 (by kernel_check_true)

def state8133_0474 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,5)],[0,2,3,4,5,7],315039744⟩

theorem verified8133_0474 : state8133_0474.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0474 (by kernel_check_true)

def state8133_0475 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,10,9)],[0,2,3,4,5,7],289287168⟩

theorem verified8133_0475 : state8133_0475.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0475 (by kernel_check_true)

def state8133_0476 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,1)],[0,2,3,4,5,7],311107584⟩

theorem verified8133_0476 : state8133_0476.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0476 (by kernel_check_true)

def state8133_0477 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,9)],[0,2,3,4,5,7],290684928⟩

theorem verified8133_0477 : state8133_0477.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0477 (by kernel_check_true)

def state8133_0478 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,2)],[0,2,3,4,5,7],294340608⟩

theorem verified8133_0478 : state8133_0478.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0478 (by kernel_check_true)

def state8133_0479 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,3)],[0,2,3,4,5,7],294340608⟩

theorem verified8133_0479 : state8133_0479.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0479 (by kernel_check_true)

def state8133_0480 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,5)],[0,2,3,4,5,7],294340608⟩

theorem verified8133_0480 : state8133_0480.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0480 (by kernel_check_true)

def state8133_0481 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,7,8)],[0,2,3,4,5,7],306997248⟩

theorem verified8133_0481 : state8133_0481.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0481 (by kernel_check_true)

def state8133_0482 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,8,1)],[0,2,3,4,5,7],294064128⟩

theorem verified8133_0482 : state8133_0482.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0482 (by kernel_check_true)

def state8133_0483 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,2,4)],[0,2,3,4,5,7],292835328⟩

theorem verified8133_0483 : state8133_0483.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0483 (by kernel_check_true)

def state8133_0484 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,8),(6,3,10)],[0,2,3,4,5,7],286798848⟩

theorem verified8133_0484 : state8133_0484.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0484 (by kernel_check_true)

def state8133_0485 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(6,9,4)],[0,2,3,4,5,7],291446784⟩

theorem verified8133_0485 : state8133_0485.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0485 (by kernel_check_true)

def state8133_0486 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,3)],[0,4,5,6],884754432⟩

theorem verified8133_0486 : state8133_0486.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0486 (by kernel_check_true)

def state8133_0487 : PriceSearch.SearchPosition := ⟨4,12,[(1,0,10),(7,0,7),(2,0,2),(3,0,11)],[0,4,5,6],836894208⟩

theorem verified8133_0487 : state8133_0487.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0487 (by kernel_check_true)

def state8133_0488 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,6)],[0,4,5,6],838821888⟩

theorem verified8133_0488 : state8133_0488.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0488 (by kernel_check_true)

def state8133_0489 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,5)],[0,4,5,6],835534848⟩

theorem verified8133_0489 : state8133_0489.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0489 (by kernel_check_true)

def state8133_0490 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,8)],[0,4,5,6],835565568⟩

theorem verified8133_0490 : state8133_0490.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0490 (by kernel_check_true)

def state8133_0491 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,9)],[0,4,5,6],831049728⟩

theorem verified8133_0491 : state8133_0491.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0491 (by kernel_check_true)

def state8133_0492 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,10)],[0,4,5,6],823938048⟩

theorem verified8133_0492 : state8133_0492.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0492 (by kernel_check_true)

def state8133_0493 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,1)],[0,4,5,6],821409792⟩

theorem verified8133_0493 : state8133_0493.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0493 (by kernel_check_true)

def state8133_0494 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,7)],[0,4,5,6],833759232⟩

theorem verified8133_0494 : state8133_0494.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0494 (by kernel_check_true)

def state8133_0495 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,7),(2,0,2),(3,0,4)],[0,4,5,6],824199168⟩

theorem verified8133_0495 : state8133_0495.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0495 (by kernel_check_true)

def state8133_0496 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,2)],[0,3,4,5,6],671987712⟩

private def saved8133_0496 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0486 verified8133_0486 (
    PriceSearch.Saved.insert state8133_0487 verified8133_0487 (
    PriceSearch.Saved.insert state8133_0488 verified8133_0488 (
    PriceSearch.Saved.insert state8133_0489 verified8133_0489 (
    PriceSearch.Saved.insert state8133_0490 verified8133_0490 (
    PriceSearch.Saved.insert state8133_0491 verified8133_0491 (
    PriceSearch.Saved.insert state8133_0492 verified8133_0492 (
    PriceSearch.Saved.insert state8133_0493 verified8133_0493 (
    PriceSearch.Saved.insert state8133_0494 verified8133_0494 (
    PriceSearch.Saved.insert state8133_0495 verified8133_0495 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0496 : state8133_0496.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0496 state8133_0496 (by kernel_check_true)

def state8133_0497 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,7),(2,0,11)],[0,3,4,5,6],620563968⟩

theorem verified8133_0497 : state8133_0497.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0497 (by kernel_check_true)

def state8133_0498 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,7)],[0,3,4,5,6],621662208⟩

theorem verified8133_0498 : state8133_0498.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0498 (by kernel_check_true)

def state8133_0499 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,4)],[0,3,4,5,6],620510208⟩

theorem verified8133_0499 : state8133_0499.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0499 (by kernel_check_true)

def state8133_0500 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,8)],[0,3,4,5,6],620187648⟩

theorem verified8133_0500 : state8133_0500.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0500 (by kernel_check_true)

def state8133_0501 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,6)],[0,3,4,5,6],620064768⟩

theorem verified8133_0501 : state8133_0501.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0501 (by kernel_check_true)

def state8133_0502 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,9)],[0,3,4,5,6],611801088⟩

theorem verified8133_0502 : state8133_0502.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0502 (by kernel_check_true)

def state8133_0503 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,10)],[0,3,4,5,6],613444608⟩

theorem verified8133_0503 : state8133_0503.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0503 (by kernel_check_true)

def state8133_0504 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,1)],[0,3,4,5,6],617852928⟩

theorem verified8133_0504 : state8133_0504.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0504 (by kernel_check_true)

def state8133_0505 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,3)],[0,3,4,5,6],603798528⟩

theorem verified8133_0505 : state8133_0505.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0505 (by kernel_check_true)

def state8133_0506 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,0,5)],[0,3,4,5,6],604796928⟩

theorem verified8133_0506 : state8133_0506.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0506 (by kernel_check_true)

def state8133_0507 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,7),(2,11,2)],[0,3,4,5,6],567324672⟩

theorem verified8133_0507 : state8133_0507.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0507 (by kernel_check_true)

def state8133_0508 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,10,2)],[0,3,4,5,6],564492288⟩

theorem verified8133_0508 : state8133_0508.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0508 (by kernel_check_true)

def state8133_0509 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,9,2)],[0,3,4,5,6],566212608⟩

theorem verified8133_0509 : state8133_0509.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0509 (by kernel_check_true)

def state8133_0510 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,1,2)],[0,3,4,5,6],562839552⟩

theorem verified8133_0510 : state8133_0510.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0510 (by kernel_check_true)

def state8133_0511 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,3,2)],[0,3,4,5,6],565813248⟩

theorem verified8133_0511 : state8133_0511.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0511 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0512 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,6,2)],[0,3,4,5,6],560166912⟩

theorem verified8133_0512 : state8133_0512.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0512 (by kernel_check_true)

def state8133_0513 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,5,2)],[0,3,4,5,6],565367808⟩

theorem verified8133_0513 : state8133_0513.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0513 (by kernel_check_true)

def state8133_0514 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,7),(2,7,2)],[0,3,4,5,6],559982592⟩

theorem verified8133_0514 : state8133_0514.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0514 (by kernel_check_true)

def state8133_0515 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,10),(7,0,9),(2,0,2),(5,0,5)],[0,3,4,6],854556672⟩

theorem verified8133_0515 : state8133_0515.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0515 (by kernel_check_true)

def state8133_0516 : PriceSearch.SearchPosition := ⟨4,12,[(1,0,10),(7,0,9),(2,0,2),(5,0,11)],[0,3,4,6],815634432⟩

theorem verified8133_0516 : state8133_0516.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0516 (by kernel_check_true)

def state8133_0517 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,2)],[0,3,4,5,6],651804672⟩

private def saved8133_0517 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0515 verified8133_0515 (
    PriceSearch.Saved.insert state8133_0516 verified8133_0516 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0517 : state8133_0517.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0517 state8133_0517 (by kernel_check_true)

def state8133_0518 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,7)],[0,3,4,5,6],620786688⟩

theorem verified8133_0518 : state8133_0518.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0518 (by kernel_check_true)

def state8133_0519 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,9),(2,0,11)],[0,3,4,5,6],612392448⟩

theorem verified8133_0519 : state8133_0519.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0519 (by kernel_check_true)

def state8133_0520 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,6)],[0,3,4,5,6],615088128⟩

theorem verified8133_0520 : state8133_0520.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0520 (by kernel_check_true)

def state8133_0521 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,4)],[0,3,4,5,6],614350848⟩

theorem verified8133_0521 : state8133_0521.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0521 (by kernel_check_true)

def state8133_0522 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,8)],[0,3,4,5,6],609128448⟩

theorem verified8133_0522 : state8133_0522.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0522 (by kernel_check_true)

def state8133_0523 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,1)],[0,3,4,5,6],616316928⟩

theorem verified8133_0523 : state8133_0523.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0523 (by kernel_check_true)

def state8133_0524 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,10)],[0,3,4,5,6],597715968⟩

theorem verified8133_0524 : state8133_0524.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0524 (by kernel_check_true)

def state8133_0525 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,9)],[0,3,4,5,6],596333568⟩

theorem verified8133_0525 : state8133_0525.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0525 (by kernel_check_true)

def state8133_0526 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,3)],[0,3,4,5,6],594966528⟩

theorem verified8133_0526 : state8133_0526.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0526 (by kernel_check_true)

def state8133_0527 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,0,5)],[0,3,4,5,6],593952768⟩

theorem verified8133_0527 : state8133_0527.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0527 (by kernel_check_true)

def state8133_0528 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,9),(2,11,2)],[0,3,4,5,6],550305792⟩

theorem verified8133_0528 : state8133_0528.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0528 (by kernel_check_true)

def state8133_0529 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,10,2)],[0,3,4,5,6],548308992⟩

theorem verified8133_0529 : state8133_0529.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0529 (by kernel_check_true)

def state8133_0530 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,9,2)],[0,3,4,5,6],552763392⟩

theorem verified8133_0530 : state8133_0530.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0530 (by kernel_check_true)

def state8133_0531 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,7,2)],[0,3,4,5,6],540690432⟩

theorem verified8133_0531 : state8133_0531.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0531 (by kernel_check_true)

def state8133_0532 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,9),(2,3,2)],[0,3,4,5,6],550275072⟩

theorem verified8133_0532 : state8133_0532.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0532 (by kernel_check_true)

def state8133_0533 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,10),(2,0,2)],[0,3,4,5,6],624494592⟩

theorem verified8133_0533 : state8133_0533.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0533 (by kernel_check_true)

def state8133_0534 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,10),(2,0,6)],[0,3,4,5,6],575536128⟩

theorem verified8133_0534 : state8133_0534.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0534 (by kernel_check_true)

def state8133_0535 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,10),(2,0,11)],[0,3,4,5,6],575113728⟩

theorem verified8133_0535 : state8133_0535.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0535 (by kernel_check_true)

def state8133_0536 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,10),(2,0,7)],[0,3,4,5,6],585228288⟩

theorem verified8133_0536 : state8133_0536.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0536 (by kernel_check_true)

def state8133_0537 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,10),(2,0,8)],[0,3,4,5,6],576835584⟩

theorem verified8133_0537 : state8133_0537.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0537 (by kernel_check_true)

def state8133_0538 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(2,0,2)],[0,3,4,5,6],630916608⟩

theorem verified8133_0538 : state8133_0538.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0538 (by kernel_check_true)

def state8133_0539 : PriceSearch.SearchPosition := ⟨5,13,[(1,0,10),(7,0,11),(2,0,12)],[0,3,4,5,6],580829184⟩

theorem verified8133_0539 : state8133_0539.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0539 (by kernel_check_true)

def state8133_0540 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(2,0,7)],[0,3,4,5,6],587864064⟩

theorem verified8133_0540 : state8133_0540.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0540 (by kernel_check_true)

def state8133_0541 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(2,0,8)],[0,3,4,5,6],580552704⟩

theorem verified8133_0541 : state8133_0541.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0541 (by kernel_check_true)

def state8133_0542 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(2,0,10)],[0,3,4,5,6],569892864⟩

theorem verified8133_0542 : state8133_0542.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0542 (by kernel_check_true)

def state8133_0543 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(2,0,11)],[0,3,4,5,6],575113728⟩

theorem verified8133_0543 : state8133_0543.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0543 (by kernel_check_true)

def state8133_0544 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(2,0,1)],[0,3,4,5,6],580921344⟩

theorem verified8133_0544 : state8133_0544.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0544 (by kernel_check_true)

def state8133_0545 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,11),(2,0,4)],[0,3,4,5,6],581720064⟩

theorem verified8133_0545 : state8133_0545.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0545 (by kernel_check_true)

def state8133_0546 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,1),(2,0,2)],[0,3,4,5,6],629102592⟩

theorem verified8133_0546 : state8133_0546.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0546 (by kernel_check_true)

def state8133_0547 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,1),(2,0,6)],[0,3,4,5,6],579170304⟩

theorem verified8133_0547 : state8133_0547.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0547 (by kernel_check_true)

def state8133_0548 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,1),(2,0,11)],[0,3,4,5,6],579723264⟩

theorem verified8133_0548 : state8133_0548.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0548 (by kernel_check_true)

def state8133_0549 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,1),(2,0,7)],[0,3,4,5,6],583225344⟩

theorem verified8133_0549 : state8133_0549.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0549 (by kernel_check_true)

def state8133_0550 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,1),(2,0,8)],[0,3,4,5,6],580460544⟩

theorem verified8133_0550 : state8133_0550.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0550 (by kernel_check_true)

def state8133_0551 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,1),(2,0,10)],[0,3,4,5,6],568786944⟩

theorem verified8133_0551 : state8133_0551.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0551 (by kernel_check_true)

def state8133_0552 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,2),(2,0,2)],[0,3,4,5,6],624433152⟩

theorem verified8133_0552 : state8133_0552.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0552 (by kernel_check_true)

def state8133_0553 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,2),(2,0,4)],[0,3,4,5,6],579661824⟩

theorem verified8133_0553 : state8133_0553.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0553 (by kernel_check_true)

def state8133_0554 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,2),(2,0,11)],[0,3,4,5,6],579723264⟩

theorem verified8133_0554 : state8133_0554.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0554 (by kernel_check_true)

def state8133_0555 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,2),(2,0,8)],[0,3,4,5,6],580583424⟩

theorem verified8133_0555 : state8133_0555.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0555 (by kernel_check_true)

def state8133_0556 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,2),(2,0,10)],[0,3,4,5,6],568786944⟩

theorem verified8133_0556 : state8133_0556.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0556 (by kernel_check_true)

def state8133_0557 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,3),(2,0,2)],[0,3,4,5,6],630801408⟩

theorem verified8133_0557 : state8133_0557.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0557 (by kernel_check_true)

def state8133_0558 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,3),(2,0,11)],[0,3,4,5,6],580859904⟩

theorem verified8133_0558 : state8133_0558.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0558 (by kernel_check_true)

def state8133_0559 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,3),(2,0,7)],[0,3,4,5,6],588201984⟩

theorem verified8133_0559 : state8133_0559.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0559 (by kernel_check_true)

def state8133_0560 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,3),(2,0,8)],[0,3,4,5,6],581566464⟩

theorem verified8133_0560 : state8133_0560.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0560 (by kernel_check_true)

def state8133_0561 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,3),(2,0,4)],[0,3,4,5,6],582180864⟩

theorem verified8133_0561 : state8133_0561.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0561 (by kernel_check_true)

def state8133_0562 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,4),(2,0,2)],[0,3,4,5,6],628773888⟩

theorem verified8133_0562 : state8133_0562.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0562 (by kernel_check_true)

def state8133_0563 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,4),(2,0,11)],[0,3,4,5,6],578433024⟩

theorem verified8133_0563 : state8133_0563.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0563 (by kernel_check_true)

def state8133_0564 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,4),(2,0,7)],[0,3,4,5,6],583839744⟩

theorem verified8133_0564 : state8133_0564.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0564 (by kernel_check_true)

def state8133_0565 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,4),(2,0,8)],[0,3,4,5,6],576405504⟩

theorem verified8133_0565 : state8133_0565.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0565 (by kernel_check_true)

def state8133_0566 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,4),(2,0,10)],[0,3,4,5,6],564977664⟩

theorem verified8133_0566 : state8133_0566.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0566 (by kernel_check_true)

def state8133_0567 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,5),(2,0,2)],[0,3,4,5,6],618166272⟩

theorem verified8133_0567 : state8133_0567.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0567 (by kernel_check_true)

def state8133_0568 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,5),(2,0,11)],[0,3,4,5,6],565859328⟩

theorem verified8133_0568 : state8133_0568.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0568 (by kernel_check_true)

def state8133_0569 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,5),(2,0,7)],[0,3,4,5,6],577449984⟩

theorem verified8133_0569 : state8133_0569.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0569 (by kernel_check_true)

def state8133_0570 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,5),(2,0,4)],[0,3,4,5,6],567318528⟩

theorem verified8133_0570 : state8133_0570.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0570 (by kernel_check_true)

def state8133_0571 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(2,0,2)],[0,3,4,5,6],613343232⟩

theorem verified8133_0571 : state8133_0571.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0571 (by kernel_check_true)

def state8133_0572 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,10),(7,0,6),(2,0,11)],[0,3,4,5,6],565859328⟩

theorem verified8133_0572 : state8133_0572.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0572 (by kernel_check_true)

def state8133_0573 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(2,0,7)],[0,3,4,5,6],570267648⟩

theorem verified8133_0573 : state8133_0573.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0573 (by kernel_check_true)

def state8133_0574 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,6),(2,0,4)],[0,3,4,5,6],567435264⟩

theorem verified8133_0574 : state8133_0574.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0574 (by kernel_check_true)

def state8133_0575 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,10),(7,0,8),(6,0,6)],[0,2,3,4,5],600735744⟩

theorem verified8133_0575 : state8133_0575.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0575 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0576 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,5)],[0,2,3,4,5,6],408603648⟩

private def saved8133_0576 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0567 verified8133_0567 (
    PriceSearch.Saved.insert state8133_0568 verified8133_0568 (
    PriceSearch.Saved.insert state8133_0569 verified8133_0569 (
    PriceSearch.Saved.insert state8133_0570 verified8133_0570 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_0576 : state8133_0576.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0576 state8133_0576 (by kernel_check_true)

def state8133_0577 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,6)],[0,2,3,4,5,6],390531072⟩

private def saved8133_0577 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0571 verified8133_0571 (
    PriceSearch.Saved.insert state8133_0572 verified8133_0572 (
    PriceSearch.Saved.insert state8133_0573 verified8133_0573 (
    PriceSearch.Saved.insert state8133_0574 verified8133_0574 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_0577 : state8133_0577.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0577 state8133_0577 (by kernel_check_true)

def state8133_0578 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,10)],[0,2,3,4,5,6],402997248⟩

private def saved8133_0578 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0533 verified8133_0533 (
    PriceSearch.Saved.insert state8133_0534 verified8133_0534 (
    PriceSearch.Saved.insert state8133_0535 verified8133_0535 (
    PriceSearch.Saved.insert state8133_0536 verified8133_0536 (
    PriceSearch.Saved.insert state8133_0537 verified8133_0537 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_0578 : state8133_0578.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0578 state8133_0578 (by kernel_check_true)

def state8133_0579 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,3)],[0,2,3,4,5,6],408603648⟩

private def saved8133_0579 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0557 verified8133_0557 (
    PriceSearch.Saved.insert state8133_0558 verified8133_0558 (
    PriceSearch.Saved.insert state8133_0559 verified8133_0559 (
    PriceSearch.Saved.insert state8133_0560 verified8133_0560 (
    PriceSearch.Saved.insert state8133_0561 verified8133_0561 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_0579 : state8133_0579.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0579 state8133_0579 (by kernel_check_true)

def state8133_0580 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,2)],[0,2,3,4,5,6],408603648⟩

private def saved8133_0580 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0552 verified8133_0552 (
    PriceSearch.Saved.insert state8133_0553 verified8133_0553 (
    PriceSearch.Saved.insert state8133_0554 verified8133_0554 (
    PriceSearch.Saved.insert state8133_0555 verified8133_0555 (
    PriceSearch.Saved.insert state8133_0556 verified8133_0556 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_0580 : state8133_0580.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0580 state8133_0580 (by kernel_check_true)

def state8133_0581 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,4)],[0,2,3,4,5,6],408603648⟩

private def saved8133_0581 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0562 verified8133_0562 (
    PriceSearch.Saved.insert state8133_0563 verified8133_0563 (
    PriceSearch.Saved.insert state8133_0564 verified8133_0564 (
    PriceSearch.Saved.insert state8133_0565 verified8133_0565 (
    PriceSearch.Saved.insert state8133_0566 verified8133_0566 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_0581 : state8133_0581.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0581 state8133_0581 (by kernel_check_true)

def state8133_0582 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,0,11)],[0,2,3,4,5,6],409387008⟩

private def saved8133_0582 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0538 verified8133_0538 (
    PriceSearch.Saved.insert state8133_0539 verified8133_0539 (
    PriceSearch.Saved.insert state8133_0540 verified8133_0540 (
    PriceSearch.Saved.insert state8133_0541 verified8133_0541 (
    PriceSearch.Saved.insert state8133_0542 verified8133_0542 (
    PriceSearch.Saved.insert state8133_0543 verified8133_0543 (
    PriceSearch.Saved.insert state8133_0544 verified8133_0544 (
    PriceSearch.Saved.insert state8133_0545 verified8133_0545 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))

theorem verified8133_0582 : state8133_0582.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0582 state8133_0582 (by kernel_check_true)

def state8133_0583 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,7)],[0,2,3,4,5,6],443676672⟩

private def saved8133_0583 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0496 verified8133_0496 (
    PriceSearch.Saved.insert state8133_0497 verified8133_0497 (
    PriceSearch.Saved.insert state8133_0498 verified8133_0498 (
    PriceSearch.Saved.insert state8133_0499 verified8133_0499 (
    PriceSearch.Saved.insert state8133_0500 verified8133_0500 (
    PriceSearch.Saved.insert state8133_0501 verified8133_0501 (
    PriceSearch.Saved.insert state8133_0502 verified8133_0502 (
    PriceSearch.Saved.insert state8133_0503 verified8133_0503 (
    PriceSearch.Saved.insert state8133_0504 verified8133_0504 (
    PriceSearch.Saved.insert state8133_0505 verified8133_0505 (
    PriceSearch.Saved.insert state8133_0506 verified8133_0506 (
    PriceSearch.Saved.insert state8133_0507 verified8133_0507 (
    PriceSearch.Saved.insert state8133_0508 verified8133_0508 (
    PriceSearch.Saved.insert state8133_0509 verified8133_0509 (
    PriceSearch.Saved.insert state8133_0510 verified8133_0510 (
    PriceSearch.Saved.insert state8133_0511 verified8133_0511 (
    PriceSearch.Saved.insert state8133_0512 verified8133_0512 (
    PriceSearch.Saved.insert state8133_0513 verified8133_0513 (
    PriceSearch.Saved.insert state8133_0514 verified8133_0514 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))))))))))))

theorem verified8133_0583 : state8133_0583.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0583 state8133_0583 (by kernel_check_true)

def state8133_0584 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,9)],[0,2,3,4,5,6],437256192⟩

private def saved8133_0584 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0517 verified8133_0517 (
    PriceSearch.Saved.insert state8133_0518 verified8133_0518 (
    PriceSearch.Saved.insert state8133_0519 verified8133_0519 (
    PriceSearch.Saved.insert state8133_0520 verified8133_0520 (
    PriceSearch.Saved.insert state8133_0521 verified8133_0521 (
    PriceSearch.Saved.insert state8133_0522 verified8133_0522 (
    PriceSearch.Saved.insert state8133_0523 verified8133_0523 (
    PriceSearch.Saved.insert state8133_0524 verified8133_0524 (
    PriceSearch.Saved.insert state8133_0525 verified8133_0525 (
    PriceSearch.Saved.insert state8133_0526 verified8133_0526 (
    PriceSearch.Saved.insert state8133_0527 verified8133_0527 (
    PriceSearch.Saved.insert state8133_0528 verified8133_0528 (
    PriceSearch.Saved.insert state8133_0529 verified8133_0529 (
    PriceSearch.Saved.insert state8133_0530 verified8133_0530 (
    PriceSearch.Saved.insert state8133_0531 verified8133_0531 (
    PriceSearch.Saved.insert state8133_0532 verified8133_0532 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))))))))

theorem verified8133_0584 : state8133_0584.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0584 state8133_0584 (by kernel_check_true)

def state8133_0585 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,1)],[0,2,3,4,5,6],405654528⟩

private def saved8133_0585 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0546 verified8133_0546 (
    PriceSearch.Saved.insert state8133_0547 verified8133_0547 (
    PriceSearch.Saved.insert state8133_0548 verified8133_0548 (
    PriceSearch.Saved.insert state8133_0549 verified8133_0549 (
    PriceSearch.Saved.insert state8133_0550 verified8133_0550 (
    PriceSearch.Saved.insert state8133_0551 verified8133_0551 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_0585 : state8133_0585.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0585 state8133_0585 (by kernel_check_true)

def state8133_0586 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,0,8)],[0,2,3,4,5,6],382623744⟩

private def saved8133_0586 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0575 verified8133_0575 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0586 : state8133_0586.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0586 state8133_0586 (by kernel_check_true)

def state8133_0587 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,7)],[0,2,3,4,5,6],339566592⟩

theorem verified8133_0587 : state8133_0587.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0587 (by kernel_check_true)

def state8133_0588 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,7)],[0,2,3,4,5,6],327671808⟩

theorem verified8133_0588 : state8133_0588.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0588 (by kernel_check_true)

def state8133_0589 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,6,9)],[0,2,3,4,5,6],332832768⟩

theorem verified8133_0589 : state8133_0589.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0589 (by kernel_check_true)

def state8133_0590 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,7)],[0,2,3,4,5,6],323155968⟩

theorem verified8133_0590 : state8133_0590.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0590 (by kernel_check_true)

def state8133_0591 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,7)],[0,2,3,4,5,6],323155968⟩

theorem verified8133_0591 : state8133_0591.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0591 (by kernel_check_true)

def state8133_0592 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,7)],[0,2,3,4,5,6],323155968⟩

theorem verified8133_0592 : state8133_0592.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0592 (by kernel_check_true)

def state8133_0593 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,7)],[0,2,3,4,5,6],321666048⟩

theorem verified8133_0593 : state8133_0593.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0593 (by kernel_check_true)

def state8133_0594 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,7)],[0,2,3,4,5,6],323155968⟩

theorem verified8133_0594 : state8133_0594.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0594 (by kernel_check_true)

def state8133_0595 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,6,7)],[0,2,3,4,5,6],330636288⟩

theorem verified8133_0595 : state8133_0595.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0595 (by kernel_check_true)

def state8133_0596 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,7)],[0,2,3,4,5,6],325859328⟩

theorem verified8133_0596 : state8133_0596.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0596 (by kernel_check_true)

def state8133_0597 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,9)],[0,2,3,4,5,6],320550912⟩

theorem verified8133_0597 : state8133_0597.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0597 (by kernel_check_true)

def state8133_0598 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,9)],[0,2,3,4,5,6],331272192⟩

theorem verified8133_0598 : state8133_0598.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0598 (by kernel_check_true)

def state8133_0599 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,9)],[0,2,3,4,5,6],320729088⟩

theorem verified8133_0599 : state8133_0599.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0599 (by kernel_check_true)

def state8133_0600 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,9)],[0,2,3,4,5,6],323592192⟩

theorem verified8133_0600 : state8133_0600.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0600 (by kernel_check_true)

def state8133_0601 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,9)],[0,2,3,4,5,6],320550912⟩

theorem verified8133_0601 : state8133_0601.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0601 (by kernel_check_true)

def state8133_0602 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,9)],[0,2,3,4,5,6],325690368⟩

theorem verified8133_0602 : state8133_0602.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0602 (by kernel_check_true)

def state8133_0603 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,9)],[0,2,3,4,5,6],320550912⟩

theorem verified8133_0603 : state8133_0603.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0603 (by kernel_check_true)

def state8133_0604 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,9)],[0,2,3,4,5,6],320550912⟩

theorem verified8133_0604 : state8133_0604.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0604 (by kernel_check_true)

def state8133_0605 : PriceSearch.SearchPosition := ⟨6,13,[(1,0,10),(7,11,12)],[0,2,3,4,5,6],280940544⟩

theorem verified8133_0605 : state8133_0605.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0605 (by kernel_check_true)

def state8133_0606 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,8,11)],[0,2,3,4,5,6],304324608⟩

theorem verified8133_0606 : state8133_0606.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0606 (by kernel_check_true)

def state8133_0607 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,1,11)],[0,2,3,4,5,6],279495168⟩

theorem verified8133_0607 : state8133_0607.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0607 (by kernel_check_true)

def state8133_0608 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,2,11)],[0,2,3,4,5,6],280516608⟩

theorem verified8133_0608 : state8133_0608.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0608 (by kernel_check_true)

def state8133_0609 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,3,11)],[0,2,3,4,5,6],280516608⟩

theorem verified8133_0609 : state8133_0609.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0609 (by kernel_check_true)

def state8133_0610 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,4,11)],[0,2,3,4,5,6],280516608⟩

theorem verified8133_0610 : state8133_0610.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0610 (by kernel_check_true)

def state8133_0611 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,5,11)],[0,2,3,4,5,6],280516608⟩

theorem verified8133_0611 : state8133_0611.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0611 (by kernel_check_true)

def state8133_0612 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,6,11)],[0,2,3,4,5,6],292368384⟩

theorem verified8133_0612 : state8133_0612.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0612 (by kernel_check_true)

def state8133_0613 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,10,11)],[0,2,3,4,5,6],281677824⟩

theorem verified8133_0613 : state8133_0613.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0613 (by kernel_check_true)

def state8133_0614 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,10)],[0,2,3,4,5,6],278949888⟩

theorem verified8133_0614 : state8133_0614.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0614 (by kernel_check_true)

def state8133_0615 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,1)],[0,2,3,4,5,6],280694784⟩

theorem verified8133_0615 : state8133_0615.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0615 (by kernel_check_true)

def state8133_0616 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,2)],[0,2,3,4,5,6],280141824⟩

theorem verified8133_0616 : state8133_0616.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0616 (by kernel_check_true)

def state8133_0617 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,3)],[0,2,3,4,5,6],280141824⟩

theorem verified8133_0617 : state8133_0617.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0617 (by kernel_check_true)

def state8133_0618 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,4)],[0,2,3,4,5,6],280141824⟩

theorem verified8133_0618 : state8133_0618.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0618 (by kernel_check_true)

def state8133_0619 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,10),(7,11,5)],[0,2,3,4,5,6],280141824⟩

theorem verified8133_0619 : state8133_0619.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0619 (by kernel_check_true)

def state8133_0620 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,10)],[0,2,3,4,5,6],303157248⟩

theorem verified8133_0620 : state8133_0620.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0620 (by kernel_check_true)

def state8133_0621 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,1)],[0,2,3,4,5,6],303019008⟩

theorem verified8133_0621 : state8133_0621.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0621 (by kernel_check_true)

def state8133_0622 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,2)],[0,2,3,4,5,6],299286528⟩

theorem verified8133_0622 : state8133_0622.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0622 (by kernel_check_true)

def state8133_0623 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,3)],[0,2,3,4,5,6],299286528⟩

theorem verified8133_0623 : state8133_0623.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0623 (by kernel_check_true)

def state8133_0624 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,4)],[0,2,3,4,5,6],299286528⟩

theorem verified8133_0624 : state8133_0624.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0624 (by kernel_check_true)

def state8133_0625 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,5)],[0,2,3,4,5,6],299286528⟩

theorem verified8133_0625 : state8133_0625.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0625 (by kernel_check_true)

def state8133_0626 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,8,6)],[0,2,3,4,5,6],285447168⟩

theorem verified8133_0626 : state8133_0626.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0626 (by kernel_check_true)

def state8133_0627 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,7,9)],[0,2,3,4,5,6],285370368⟩

theorem verified8133_0627 : state8133_0627.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0627 (by kernel_check_true)

def state8133_0628 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,9,7)],[0,2,3,4,5,6],281001984⟩

theorem verified8133_0628 : state8133_0628.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0628 (by kernel_check_true)

def state8133_0629 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,1,10)],[0,2,3,4,5,6],280347648⟩

theorem verified8133_0629 : state8133_0629.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0629 (by kernel_check_true)

def state8133_0630 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,6,10)],[0,2,3,4,5,6],293412864⟩

theorem verified8133_0630 : state8133_0630.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0630 (by kernel_check_true)

def state8133_0631 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,5)],[0,2,3,4,5,6],281247744⟩

theorem verified8133_0631 : state8133_0631.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0631 (by kernel_check_true)

def state8133_0632 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,4)],[0,2,3,4,5,6],281247744⟩

theorem verified8133_0632 : state8133_0632.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0632 (by kernel_check_true)

def state8133_0633 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,3)],[0,2,3,4,5,6],281247744⟩

theorem verified8133_0633 : state8133_0633.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0633 (by kernel_check_true)

def state8133_0634 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,2)],[0,2,3,4,5,6],281247744⟩

theorem verified8133_0634 : state8133_0634.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0634 (by kernel_check_true)

def state8133_0635 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,6,1)],[0,2,3,4,5,6],292429824⟩

theorem verified8133_0635 : state8133_0635.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0635 (by kernel_check_true)

def state8133_0636 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,1)],[0,2,3,4,5,6],282599424⟩

theorem verified8133_0636 : state8133_0636.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0636 (by kernel_check_true)

def state8133_0637 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,2)],[0,2,3,4,5,6],280264704⟩

theorem verified8133_0637 : state8133_0637.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0637 (by kernel_check_true)

def state8133_0638 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,3)],[0,2,3,4,5,6],280264704⟩

theorem verified8133_0638 : state8133_0638.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0638 (by kernel_check_true)

def state8133_0639 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,4)],[0,2,3,4,5,6],280264704⟩

theorem verified8133_0639 : state8133_0639.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0639 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0640 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,10,5)],[0,2,3,4,5,6],280264704⟩

theorem verified8133_0640 : state8133_0640.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0640 (by kernel_check_true)

def state8133_0641 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,1)],[0,2,3,4,5,6],279527424⟩

theorem verified8133_0641 : state8133_0641.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0641 (by kernel_check_true)

def state8133_0642 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,2,4)],[0,2,3,4,5,6],280141824⟩

theorem verified8133_0642 : state8133_0642.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0642 (by kernel_check_true)

def state8133_0643 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,3,1)],[0,2,3,4,5,6],279527424⟩

theorem verified8133_0643 : state8133_0643.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0643 (by kernel_check_true)

def state8133_0644 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,1)],[0,2,3,4,5,6],279527424⟩

theorem verified8133_0644 : state8133_0644.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0644 (by kernel_check_true)

def state8133_0645 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,4,2)],[0,2,3,4,5,6],280141824⟩

theorem verified8133_0645 : state8133_0645.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0645 (by kernel_check_true)

def state8133_0646 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,1)],[0,2,3,4,5,6],279527424⟩

theorem verified8133_0646 : state8133_0646.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0646 (by kernel_check_true)

def state8133_0647 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,5,3)],[0,2,3,4,5,6],280141824⟩

theorem verified8133_0647 : state8133_0647.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0647 (by kernel_check_true)

def state8133_0648 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,6,2)],[0,2,3,4,5,6],288804864⟩

theorem verified8133_0648 : state8133_0648.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0648 (by kernel_check_true)

def state8133_0649 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,6,3)],[0,2,3,4,5,6],288804864⟩

theorem verified8133_0649 : state8133_0649.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0649 (by kernel_check_true)

def state8133_0650 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,10),(7,6,4)],[0,2,3,4,5,6],288804864⟩

theorem verified8133_0650 : state8133_0650.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0650 (by kernel_check_true)

def state8133_0651 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(7,0,7),(2,0,2),(3,0,3)],[0,4,5,6],854740992⟩

theorem verified8133_0651 : state8133_0651.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0651 (by kernel_check_true)

def state8133_0652 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(7,0,7),(2,0,2),(3,0,6)],[0,4,5,6],809152512⟩

theorem verified8133_0652 : state8133_0652.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0652 (by kernel_check_true)

def state8133_0653 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,2),(7,0,7),(2,0,2),(3,0,10)],[0,4,5,6],805558272⟩

theorem verified8133_0653 : state8133_0653.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0653 (by kernel_check_true)

def state8133_0654 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,2),(7,0,7),(2,0,2),(3,0,5)],[0,4,5,6],804605952⟩

theorem verified8133_0654 : state8133_0654.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0654 (by kernel_check_true)

def state8133_0655 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,2)],[0,3,4,5,6],662249472⟩

private def saved8133_0655 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0651 verified8133_0651 (
    PriceSearch.Saved.insert state8133_0652 verified8133_0652 (
    PriceSearch.Saved.insert state8133_0653 verified8133_0653 (
    PriceSearch.Saved.insert state8133_0654 verified8133_0654 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_0655 : state8133_0655.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0655 state8133_0655 (by kernel_check_true)

def state8133_0656 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,7),(2,0,10)],[0,3,4,5,6],617852928⟩

theorem verified8133_0656 : state8133_0656.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0656 (by kernel_check_true)

def state8133_0657 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,4)],[0,3,4,5,6],615794688⟩

theorem verified8133_0657 : state8133_0657.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0657 (by kernel_check_true)

def state8133_0658 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,6)],[0,3,4,5,6],615481344⟩

theorem verified8133_0658 : state8133_0658.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0658 (by kernel_check_true)

def state8133_0659 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,7)],[0,3,4,5,6],616962048⟩

theorem verified8133_0659 : state8133_0659.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0659 (by kernel_check_true)

def state8133_0660 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,8)],[0,3,4,5,6],614320128⟩

theorem verified8133_0660 : state8133_0660.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0660 (by kernel_check_true)

def state8133_0661 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,9)],[0,3,4,5,6],608698368⟩

theorem verified8133_0661 : state8133_0661.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0661 (by kernel_check_true)

def state8133_0662 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,3)],[0,3,4,5,6],606394368⟩

theorem verified8133_0662 : state8133_0662.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0662 (by kernel_check_true)

def state8133_0663 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,1)],[0,3,4,5,6],614744064⟩

theorem verified8133_0663 : state8133_0663.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0663 (by kernel_check_true)

def state8133_0664 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,0,5)],[0,3,4,5,6],598069248⟩

theorem verified8133_0664 : state8133_0664.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0664 (by kernel_check_true)

def state8133_0665 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,7),(2,10,2)],[0,3,4,5,6],566965248⟩

theorem verified8133_0665 : state8133_0665.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0665 (by kernel_check_true)

def state8133_0666 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,3,2)],[0,3,4,5,6],568485888⟩

theorem verified8133_0666 : state8133_0666.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0666 (by kernel_check_true)

def state8133_0667 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,9,2)],[0,3,4,5,6],566028288⟩

theorem verified8133_0667 : state8133_0667.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0667 (by kernel_check_true)

def state8133_0668 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,7),(2,7,2)],[0,3,4,5,6],558845952⟩

theorem verified8133_0668 : state8133_0668.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0668 (by kernel_check_true)

def state8133_0669 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,2)],[0,3,4,5,6],643448832⟩

theorem verified8133_0669 : state8133_0669.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0669 (by kernel_check_true)

def state8133_0670 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,7)],[0,3,4,5,6],622368768⟩

theorem verified8133_0670 : state8133_0670.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0670 (by kernel_check_true)

def state8133_0671 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,9),(2,0,10)],[0,3,4,5,6],616316928⟩

theorem verified8133_0671 : state8133_0671.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0671 (by kernel_check_true)

def state8133_0672 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,9)],[0,3,4,5,6],600219648⟩

theorem verified8133_0672 : state8133_0672.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0672 (by kernel_check_true)

def state8133_0673 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,6)],[0,3,4,5,6],619235328⟩

theorem verified8133_0673 : state8133_0673.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0673 (by kernel_check_true)

def state8133_0674 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,4)],[0,3,4,5,6],616224768⟩

theorem verified8133_0674 : state8133_0674.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0674 (by kernel_check_true)

def state8133_0675 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,8)],[0,3,4,5,6],610940928⟩

theorem verified8133_0675 : state8133_0675.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0675 (by kernel_check_true)

def state8133_0676 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,3)],[0,3,4,5,6],603475968⟩

theorem verified8133_0676 : state8133_0676.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0676 (by kernel_check_true)

def state8133_0677 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,5)],[0,3,4,5,6],594720768⟩

theorem verified8133_0677 : state8133_0677.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0677 (by kernel_check_true)

def state8133_0678 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,9),(2,0,1)],[0,3,4,5,6],622706688⟩

theorem verified8133_0678 : state8133_0678.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0678 (by kernel_check_true)

def state8133_0679 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,10),(2,0,2)],[0,3,4,5,6],621616128⟩

theorem verified8133_0679 : state8133_0679.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0679 (by kernel_check_true)

def state8133_0680 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,2),(7,0,10),(2,0,11)],[0,3,4,5,6],580921344⟩

theorem verified8133_0680 : state8133_0680.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0680 (by kernel_check_true)

def state8133_0681 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,10),(2,0,10)],[0,3,4,5,6],575766528⟩

theorem verified8133_0681 : state8133_0681.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0681 (by kernel_check_true)

def state8133_0682 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,10),(2,0,4)],[0,3,4,5,6],580153344⟩

theorem verified8133_0682 : state8133_0682.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0682 (by kernel_check_true)

def state8133_0683 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,10),(2,0,6)],[0,3,4,5,6],580706304⟩

theorem verified8133_0683 : state8133_0683.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0683 (by kernel_check_true)

def state8133_0684 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,1),(2,0,2)],[0,3,4,5,6],618098688⟩

theorem verified8133_0684 : state8133_0684.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0684 (by kernel_check_true)

def state8133_0685 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,1),(2,0,10)],[0,3,4,5,6],578494464⟩

theorem verified8133_0685 : state8133_0685.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0685 (by kernel_check_true)

def state8133_0686 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,2),(2,0,2)],[0,3,4,5,6],609282048⟩

theorem verified8133_0686 : state8133_0686.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0686 (by kernel_check_true)

def state8133_0687 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,3),(2,0,2)],[0,3,4,5,6],620126208⟩

theorem verified8133_0687 : state8133_0687.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0687 (by kernel_check_true)

def state8133_0688 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,3),(2,0,10)],[0,3,4,5,6],579846144⟩

theorem verified8133_0688 : state8133_0688.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0688 (by kernel_check_true)

def state8133_0689 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,4),(2,0,2)],[0,3,4,5,6],620464128⟩

theorem verified8133_0689 : state8133_0689.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0689 (by kernel_check_true)

def state8133_0690 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,2),(7,0,4),(2,0,10)],[0,3,4,5,6],581750784⟩

theorem verified8133_0690 : state8133_0690.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0690 (by kernel_check_true)

def state8133_0691 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,5),(2,0,2)],[0,3,4,5,6],607592448⟩

theorem verified8133_0691 : state8133_0691.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0691 (by kernel_check_true)

def state8133_0692 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(7,0,6),(2,0,2)],[0,3,4,5,6],605724672⟩

theorem verified8133_0692 : state8133_0692.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0692 (by kernel_check_true)

def state8133_0693 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,7)],[0,2,3,4,5,6],441556992⟩

private def saved8133_0693 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0655 verified8133_0655 (
    PriceSearch.Saved.insert state8133_0656 verified8133_0656 (
    PriceSearch.Saved.insert state8133_0657 verified8133_0657 (
    PriceSearch.Saved.insert state8133_0658 verified8133_0658 (
    PriceSearch.Saved.insert state8133_0659 verified8133_0659 (
    PriceSearch.Saved.insert state8133_0660 verified8133_0660 (
    PriceSearch.Saved.insert state8133_0661 verified8133_0661 (
    PriceSearch.Saved.insert state8133_0662 verified8133_0662 (
    PriceSearch.Saved.insert state8133_0663 verified8133_0663 (
    PriceSearch.Saved.insert state8133_0664 verified8133_0664 (
    PriceSearch.Saved.insert state8133_0665 verified8133_0665 (
    PriceSearch.Saved.insert state8133_0666 verified8133_0666 (
    PriceSearch.Saved.insert state8133_0667 verified8133_0667 (
    PriceSearch.Saved.insert state8133_0668 verified8133_0668 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))))))

theorem verified8133_0693 : state8133_0693.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0693 state8133_0693 (by kernel_check_true)

def state8133_0694 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,2)],[0,2,3,4,5,6],401799168⟩

private def saved8133_0694 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0686 verified8133_0686 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0694 : state8133_0694.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0694 state8133_0694 (by kernel_check_true)

def state8133_0695 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,0,10)],[0,2,3,4,5,6],408972288⟩

private def saved8133_0695 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0679 verified8133_0679 (
    PriceSearch.Saved.insert state8133_0680 verified8133_0680 (
    PriceSearch.Saved.insert state8133_0681 verified8133_0681 (
    PriceSearch.Saved.insert state8133_0682 verified8133_0682 (
    PriceSearch.Saved.insert state8133_0683 verified8133_0683 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))

theorem verified8133_0695 : state8133_0695.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0695 state8133_0695 (by kernel_check_true)

def state8133_0696 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,1)],[0,2,3,4,5,6],403488768⟩

private def saved8133_0696 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0684 verified8133_0684 (
    PriceSearch.Saved.insert state8133_0685 verified8133_0685 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0696 : state8133_0696.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0696 state8133_0696 (by kernel_check_true)

def state8133_0697 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,6)],[0,2,3,4,5,6],391170048⟩

private def saved8133_0697 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0692 verified8133_0692 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0697 : state8133_0697.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0697 state8133_0697 (by kernel_check_true)

def state8133_0698 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,4)],[0,2,3,4,5,6],410640384⟩

private def saved8133_0698 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0689 verified8133_0689 (
    PriceSearch.Saved.insert state8133_0690 verified8133_0690 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0698 : state8133_0698.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0698 state8133_0698 (by kernel_check_true)

def state8133_0699 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,5)],[0,2,3,4,5,6],408059904⟩

private def saved8133_0699 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0691 verified8133_0691 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0699 : state8133_0699.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0699 state8133_0699 (by kernel_check_true)

def state8133_0700 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,3)],[0,2,3,4,5,6],407076864⟩

private def saved8133_0700 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0687 verified8133_0687 (
    PriceSearch.Saved.insert state8133_0688 verified8133_0688 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0700 : state8133_0700.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0700 state8133_0700 (by kernel_check_true)

def state8133_0701 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,9)],[0,2,3,4,5,6],438239232⟩

private def saved8133_0701 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0669 verified8133_0669 (
    PriceSearch.Saved.insert state8133_0670 verified8133_0670 (
    PriceSearch.Saved.insert state8133_0671 verified8133_0671 (
    PriceSearch.Saved.insert state8133_0672 verified8133_0672 (
    PriceSearch.Saved.insert state8133_0673 verified8133_0673 (
    PriceSearch.Saved.insert state8133_0674 verified8133_0674 (
    PriceSearch.Saved.insert state8133_0675 verified8133_0675 (
    PriceSearch.Saved.insert state8133_0676 verified8133_0676 (
    PriceSearch.Saved.insert state8133_0677 verified8133_0677 (
    PriceSearch.Saved.insert state8133_0678 verified8133_0678 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0701 : state8133_0701.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0701 state8133_0701 (by kernel_check_true)

def state8133_0702 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,0,8)],[0,2,3,4,5,6],380289024⟩

theorem verified8133_0702 : state8133_0702.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0702 (by kernel_check_true)

def state8133_0703 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,8,7)],[0,2,3,4,5,6],333852672⟩

theorem verified8133_0703 : state8133_0703.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0703 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0704 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,8,9)],[0,2,3,4,5,6],328937472⟩

theorem verified8133_0704 : state8133_0704.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0704 (by kernel_check_true)

def state8133_0705 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,6,7)],[0,2,3,4,5,6],327149568⟩

theorem verified8133_0705 : state8133_0705.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0705 (by kernel_check_true)

def state8133_0706 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,6,9)],[0,2,3,4,5,6],332279808⟩

theorem verified8133_0706 : state8133_0706.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0706 (by kernel_check_true)

def state8133_0707 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,5,7)],[0,2,3,4,5,6],318148608⟩

theorem verified8133_0707 : state8133_0707.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0707 (by kernel_check_true)

def state8133_0708 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,10,7)],[0,2,3,4,5,6],321558528⟩

theorem verified8133_0708 : state8133_0708.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0708 (by kernel_check_true)

def state8133_0709 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,5,9)],[0,2,3,4,5,6],320151552⟩

theorem verified8133_0709 : state8133_0709.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0709 (by kernel_check_true)

def state8133_0710 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,3,7)],[0,2,3,4,5,6],322572288⟩

theorem verified8133_0710 : state8133_0710.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0710 (by kernel_check_true)

def state8133_0711 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,1,7)],[0,2,3,4,5,6],317196288⟩

theorem verified8133_0711 : state8133_0711.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0711 (by kernel_check_true)

def state8133_0712 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,2,7)],[0,2,3,4,5,6],320667648⟩

theorem verified8133_0712 : state8133_0712.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0712 (by kernel_check_true)

def state8133_0713 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,10,9)],[0,2,3,4,5,6],323908608⟩

theorem verified8133_0713 : state8133_0713.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0713 (by kernel_check_true)

def state8133_0714 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,1,9)],[0,2,3,4,5,6],322301952⟩

theorem verified8133_0714 : state8133_0714.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0714 (by kernel_check_true)

def state8133_0715 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,2,9)],[0,2,3,4,5,6],314370048⟩

theorem verified8133_0715 : state8133_0715.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0715 (by kernel_check_true)

def state8133_0716 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,3,9)],[0,2,3,4,5,6],321564672⟩

theorem verified8133_0716 : state8133_0716.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0716 (by kernel_check_true)

def state8133_0717 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,4,7)],[0,2,3,4,5,6],310321152⟩

theorem verified8133_0717 : state8133_0717.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0717 (by kernel_check_true)

def state8133_0718 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,4,9)],[0,2,3,4,5,6],308785152⟩

theorem verified8133_0718 : state8133_0718.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0718 (by kernel_check_true)

def state8133_0719 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,8,10)],[0,2,3,4,5,6],299655168⟩

theorem verified8133_0719 : state8133_0719.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0719 (by kernel_check_true)

def state8133_0720 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,6,10)],[0,2,3,4,5,6],288313344⟩

theorem verified8133_0720 : state8133_0720.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0720 (by kernel_check_true)

def state8133_0721 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,10,4)],[0,2,3,4,5,6],281124864⟩

theorem verified8133_0721 : state8133_0721.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0721 (by kernel_check_true)

def state8133_0722 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,8,1)],[0,2,3,4,5,6],298702848⟩

theorem verified8133_0722 : state8133_0722.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0722 (by kernel_check_true)

def state8133_0723 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,8,2)],[0,2,3,4,5,6],293449728⟩

theorem verified8133_0723 : state8133_0723.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0723 (by kernel_check_true)

def state8133_0724 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,8,3)],[0,2,3,4,5,6],291852288⟩

theorem verified8133_0724 : state8133_0724.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0724 (by kernel_check_true)

def state8133_0725 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,8,4)],[0,2,3,4,5,6],302481408⟩

theorem verified8133_0725 : state8133_0725.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0725 (by kernel_check_true)

def state8133_0726 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,8,5)],[0,2,3,4,5,6],294893568⟩

theorem verified8133_0726 : state8133_0726.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0726 (by kernel_check_true)

def state8133_0727 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,8,6)],[0,2,3,4,5,6],281745408⟩

theorem verified8133_0727 : state8133_0727.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0727 (by kernel_check_true)

def state8133_0728 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,3,10)],[0,2,3,4,5,6],279656448⟩

theorem verified8133_0728 : state8133_0728.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0728 (by kernel_check_true)

def state8133_0729 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,5,10)],[0,2,3,4,5,6],276354048⟩

theorem verified8133_0729 : state8133_0729.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0729 (by kernel_check_true)

def state8133_0730 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,3,4)],[0,2,3,4,5,6],284811264⟩

theorem verified8133_0730 : state8133_0730.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0730 (by kernel_check_true)

def state8133_0731 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,6,1)],[0,2,3,4,5,6],288743424⟩

theorem verified8133_0731 : state8133_0731.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0731 (by kernel_check_true)

def state8133_0732 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,2),(7,10,11)],[0,2,3,4,5,6],276639744⟩

theorem verified8133_0732 : state8133_0732.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0732 (by kernel_check_true)

def state8133_0733 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(7,10,1)],[0,2,3,4,5,6],276332544⟩

theorem verified8133_0733 : state8133_0733.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0733 (by kernel_check_true)

def state8133_0734 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,2,4)],[0,2,3,4,5,6],281247744⟩

theorem verified8133_0734 : state8133_0734.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0734 (by kernel_check_true)

def state8133_0735 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,3,1)],[0,2,3,4,5,6],280264704⟩

theorem verified8133_0735 : state8133_0735.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0735 (by kernel_check_true)

def state8133_0736 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,6,2)],[0,2,3,4,5,6],285794304⟩

theorem verified8133_0736 : state8133_0736.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0736 (by kernel_check_true)

def state8133_0737 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,6,3)],[0,2,3,4,5,6],282599424⟩

theorem verified8133_0737 : state8133_0737.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0737 (by kernel_check_true)

def state8133_0738 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,6,4)],[0,2,3,4,5,6],290955264⟩

theorem verified8133_0738 : state8133_0738.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0738 (by kernel_check_true)

def state8133_0739 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(7,7,9)],[0,2,3,4,5,6],283213824⟩

theorem verified8133_0739 : state8133_0739.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0739 (by kernel_check_true)

def state8133_0740 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,3),(7,0,7),(2,0,2),(5,0,5)],[0,3,4,6],858857472⟩

theorem verified8133_0740 : state8133_0740.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0740 (by kernel_check_true)

def state8133_0741 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,3),(7,0,7),(2,0,2),(5,0,10)],[0,3,4,6],819283968⟩

theorem verified8133_0741 : state8133_0741.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0741 (by kernel_check_true)

def state8133_0742 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,0,2)],[0,3,4,5,6],659791872⟩

private def saved8133_0742 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0740 verified8133_0740 (
    PriceSearch.Saved.insert state8133_0741 verified8133_0741 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0742 : state8133_0742.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0742 state8133_0742 (by kernel_check_true)

def state8133_0743 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,0,7)],[0,3,4,5,6],606486528⟩

theorem verified8133_0743 : state8133_0743.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0743 (by kernel_check_true)

def state8133_0744 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(7,0,7),(2,0,10)],[0,3,4,5,6],603798528⟩

theorem verified8133_0744 : state8133_0744.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0744 (by kernel_check_true)

def state8133_0745 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,0,4)],[0,3,4,5,6],604520448⟩

theorem verified8133_0745 : state8133_0745.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0745 (by kernel_check_true)

def state8133_0746 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,0,1)],[0,3,4,5,6],606394368⟩

theorem verified8133_0746 : state8133_0746.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0746 (by kernel_check_true)

def state8133_0747 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,0,6)],[0,3,4,5,6],602677248⟩

theorem verified8133_0747 : state8133_0747.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0747 (by kernel_check_true)

def state8133_0748 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,0,8)],[0,3,4,5,6],602431488⟩

theorem verified8133_0748 : state8133_0748.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0748 (by kernel_check_true)

def state8133_0749 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,0,9)],[0,3,4,5,6],594167808⟩

theorem verified8133_0749 : state8133_0749.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0749 (by kernel_check_true)

def state8133_0750 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(7,0,7),(2,10,2)],[0,3,4,5,6],561036288⟩

theorem verified8133_0750 : state8133_0750.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0750 (by kernel_check_true)

def state8133_0751 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,0,5)],[0,3,4,5,6],587409408⟩

theorem verified8133_0751 : state8133_0751.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0751 (by kernel_check_true)

def state8133_0752 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,1,2)],[0,3,4,5,6],555343872⟩

theorem verified8133_0752 : state8133_0752.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0752 (by kernel_check_true)

def state8133_0753 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,7,2)],[0,3,4,5,6],554299392⟩

theorem verified8133_0753 : state8133_0753.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0753 (by kernel_check_true)

def state8133_0754 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,3,2)],[0,3,4,5,6],556627968⟩

theorem verified8133_0754 : state8133_0754.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0754 (by kernel_check_true)

def state8133_0755 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,7),(2,5,2)],[0,3,4,5,6],560744448⟩

theorem verified8133_0755 : state8133_0755.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0755 (by kernel_check_true)

def state8133_0756 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(2,0,2)],[0,3,4,5,6],638349312⟩

theorem verified8133_0756 : state8133_0756.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0756 (by kernel_check_true)

def state8133_0757 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(2,0,7)],[0,3,4,5,6],605319168⟩

theorem verified8133_0757 : state8133_0757.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0757 (by kernel_check_true)

def state8133_0758 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(2,0,1)],[0,3,4,5,6],603475968⟩

theorem verified8133_0758 : state8133_0758.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0758 (by kernel_check_true)

def state8133_0759 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(2,0,6)],[0,3,4,5,6],597946368⟩

theorem verified8133_0759 : state8133_0759.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0759 (by kernel_check_true)

def state8133_0760 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(2,0,4)],[0,3,4,5,6],598345728⟩

theorem verified8133_0760 : state8133_0760.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0760 (by kernel_check_true)

def state8133_0761 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(7,0,9),(2,0,10)],[0,3,4,5,6],594966528⟩

theorem verified8133_0761 : state8133_0761.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0761 (by kernel_check_true)

def state8133_0762 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(2,0,8)],[0,3,4,5,6],588730368⟩

theorem verified8133_0762 : state8133_0762.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0762 (by kernel_check_true)

def state8133_0763 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(2,0,9)],[0,3,4,5,6],577671168⟩

theorem verified8133_0763 : state8133_0763.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0763 (by kernel_check_true)

def state8133_0764 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,9),(2,0,5)],[0,3,4,5,6],574636032⟩

theorem verified8133_0764 : state8133_0764.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0764 (by kernel_check_true)

def state8133_0765 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(7,0,10),(2,0,2)],[0,3,4,5,6],618442752⟩

theorem verified8133_0765 : state8133_0765.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0765 (by kernel_check_true)

def state8133_0766 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,3),(7,0,10),(2,0,11)],[0,3,4,5,6],564599808⟩

theorem verified8133_0766 : state8133_0766.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0766 (by kernel_check_true)

def state8133_0767 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(7,0,10),(2,0,7)],[0,3,4,5,6],572657664⟩

theorem verified8133_0767 : state8133_0767.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0767 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0768 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,3),(7,0,10),(2,0,8)],[0,3,4,5,6],563033088⟩

theorem verified8133_0768 : state8133_0768.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0768 (by kernel_check_true)

def state8133_0769 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,1),(2,0,2)],[0,3,4,5,6],613158912⟩

theorem verified8133_0769 : state8133_0769.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0769 (by kernel_check_true)

def state8133_0770 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,2),(2,0,2)],[0,3,4,5,6],611254272⟩

theorem verified8133_0770 : state8133_0770.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0770 (by kernel_check_true)

def state8133_0771 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,3),(2,0,2)],[0,3,4,5,6],612753408⟩

theorem verified8133_0771 : state8133_0771.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0771 (by kernel_check_true)

def state8133_0772 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,4),(2,0,2)],[0,3,4,5,6],616962048⟩

theorem verified8133_0772 : state8133_0772.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0772 (by kernel_check_true)

def state8133_0773 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(7,0,5),(2,0,2)],[0,3,4,5,6],609288192⟩

theorem verified8133_0773 : state8133_0773.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0773 (by kernel_check_true)

def state8133_0774 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,1)],[0,2,3,4,5,6],403488768⟩

private def saved8133_0774 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0769 verified8133_0769 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0774 : state8133_0774.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0774 state8133_0774 (by kernel_check_true)

def state8133_0775 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,2)],[0,2,3,4,5,6],407076864⟩

private def saved8133_0775 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0770 verified8133_0770 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0775 : state8133_0775.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0775 state8133_0775 (by kernel_check_true)

def state8133_0776 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,9)],[0,2,3,4,5,6],438239232⟩

private def saved8133_0776 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0756 verified8133_0756 (
    PriceSearch.Saved.insert state8133_0757 verified8133_0757 (
    PriceSearch.Saved.insert state8133_0758 verified8133_0758 (
    PriceSearch.Saved.insert state8133_0759 verified8133_0759 (
    PriceSearch.Saved.insert state8133_0760 verified8133_0760 (
    PriceSearch.Saved.insert state8133_0761 verified8133_0761 (
    PriceSearch.Saved.insert state8133_0762 verified8133_0762 (
    PriceSearch.Saved.insert state8133_0763 verified8133_0763 (
    PriceSearch.Saved.insert state8133_0764 verified8133_0764 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))))

theorem verified8133_0776 : state8133_0776.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0776 state8133_0776 (by kernel_check_true)

def state8133_0777 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,7)],[0,2,3,4,5,6],441556992⟩

private def saved8133_0777 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0742 verified8133_0742 (
    PriceSearch.Saved.insert state8133_0743 verified8133_0743 (
    PriceSearch.Saved.insert state8133_0744 verified8133_0744 (
    PriceSearch.Saved.insert state8133_0745 verified8133_0745 (
    PriceSearch.Saved.insert state8133_0746 verified8133_0746 (
    PriceSearch.Saved.insert state8133_0747 verified8133_0747 (
    PriceSearch.Saved.insert state8133_0748 verified8133_0748 (
    PriceSearch.Saved.insert state8133_0749 verified8133_0749 (
    PriceSearch.Saved.insert state8133_0750 verified8133_0750 (
    PriceSearch.Saved.insert state8133_0751 verified8133_0751 (
    PriceSearch.Saved.insert state8133_0752 verified8133_0752 (
    PriceSearch.Saved.insert state8133_0753 verified8133_0753 (
    PriceSearch.Saved.insert state8133_0754 verified8133_0754 (
    PriceSearch.Saved.insert state8133_0755 verified8133_0755 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))))))

theorem verified8133_0777 : state8133_0777.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0777 state8133_0777 (by kernel_check_true)

def state8133_0778 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,0,10)],[0,2,3,4,5,6],408972288⟩

private def saved8133_0778 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0765 verified8133_0765 (
    PriceSearch.Saved.insert state8133_0766 verified8133_0766 (
    PriceSearch.Saved.insert state8133_0767 verified8133_0767 (
    PriceSearch.Saved.insert state8133_0768 verified8133_0768 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))

theorem verified8133_0778 : state8133_0778.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0778 state8133_0778 (by kernel_check_true)

def state8133_0779 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,6)],[0,2,3,4,5,6],391170048⟩

theorem verified8133_0779 : state8133_0779.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0779 (by kernel_check_true)

def state8133_0780 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,3)],[0,2,3,4,5,6],401799168⟩

private def saved8133_0780 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0771 verified8133_0771 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0780 : state8133_0780.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0780 state8133_0780 (by kernel_check_true)

def state8133_0781 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,4)],[0,2,3,4,5,6],408059904⟩

private def saved8133_0781 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0772 verified8133_0772 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0781 : state8133_0781.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0781 state8133_0781 (by kernel_check_true)

def state8133_0782 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,5)],[0,2,3,4,5,6],410640384⟩

private def saved8133_0782 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0773 verified8133_0773 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0782 : state8133_0782.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0782 state8133_0782 (by kernel_check_true)

def state8133_0783 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,0,8)],[0,2,3,4,5,6],380289024⟩

theorem verified8133_0783 : state8133_0783.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0783 (by kernel_check_true)

def state8133_0784 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,8,7)],[0,2,3,4,5,6],333852672⟩

theorem verified8133_0784 : state8133_0784.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0784 (by kernel_check_true)

def state8133_0785 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,6,7)],[0,2,3,4,5,6],327149568⟩

theorem verified8133_0785 : state8133_0785.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0785 (by kernel_check_true)

def state8133_0786 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,6,9)],[0,2,3,4,5,6],332279808⟩

theorem verified8133_0786 : state8133_0786.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0786 (by kernel_check_true)

def state8133_0787 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,10,7)],[0,2,3,4,5,6],321558528⟩

theorem verified8133_0787 : state8133_0787.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0787 (by kernel_check_true)

def state8133_0788 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,2,7)],[0,2,3,4,5,6],322572288⟩

theorem verified8133_0788 : state8133_0788.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0788 (by kernel_check_true)

def state8133_0789 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,4,7)],[0,2,3,4,5,6],318148608⟩

theorem verified8133_0789 : state8133_0789.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0789 (by kernel_check_true)

def state8133_0790 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,8,9)],[0,2,3,4,5,6],328937472⟩

theorem verified8133_0790 : state8133_0790.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0790 (by kernel_check_true)

def state8133_0791 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,1,7)],[0,2,3,4,5,6],317196288⟩

theorem verified8133_0791 : state8133_0791.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0791 (by kernel_check_true)

def state8133_0792 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,3,7)],[0,2,3,4,5,6],320667648⟩

theorem verified8133_0792 : state8133_0792.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0792 (by kernel_check_true)

def state8133_0793 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,5,7)],[0,2,3,4,5,6],310321152⟩

theorem verified8133_0793 : state8133_0793.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0793 (by kernel_check_true)

def state8133_0794 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,10,9)],[0,2,3,4,5,6],323908608⟩

theorem verified8133_0794 : state8133_0794.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0794 (by kernel_check_true)

def state8133_0795 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,8,10)],[0,2,3,4,5,6],299655168⟩

theorem verified8133_0795 : state8133_0795.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0795 (by kernel_check_true)

def state8133_0796 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,6,10)],[0,2,3,4,5,6],288313344⟩

theorem verified8133_0796 : state8133_0796.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0796 (by kernel_check_true)

def state8133_0797 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,1,9)],[0,2,3,4,5,6],322301952⟩

theorem verified8133_0797 : state8133_0797.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0797 (by kernel_check_true)

def state8133_0798 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,2,9)],[0,2,3,4,5,6],321564672⟩

theorem verified8133_0798 : state8133_0798.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0798 (by kernel_check_true)

def state8133_0799 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,3,9)],[0,2,3,4,5,6],314370048⟩

theorem verified8133_0799 : state8133_0799.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0799 (by kernel_check_true)

def state8133_0800 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,4,9)],[0,2,3,4,5,6],320151552⟩

theorem verified8133_0800 : state8133_0800.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0800 (by kernel_check_true)

def state8133_0801 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,5,9)],[0,2,3,4,5,6],308785152⟩

theorem verified8133_0801 : state8133_0801.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0801 (by kernel_check_true)

def state8133_0802 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,8,1)],[0,2,3,4,5,6],298702848⟩

theorem verified8133_0802 : state8133_0802.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0802 (by kernel_check_true)

def state8133_0803 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,8,2)],[0,2,3,4,5,6],291852288⟩

theorem verified8133_0803 : state8133_0803.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0803 (by kernel_check_true)

def state8133_0804 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,8,3)],[0,2,3,4,5,6],293449728⟩

theorem verified8133_0804 : state8133_0804.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0804 (by kernel_check_true)

def state8133_0805 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,8,4)],[0,2,3,4,5,6],294893568⟩

theorem verified8133_0805 : state8133_0805.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0805 (by kernel_check_true)

def state8133_0806 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,8,5)],[0,2,3,4,5,6],302481408⟩

theorem verified8133_0806 : state8133_0806.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0806 (by kernel_check_true)

def state8133_0807 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,2,10)],[0,2,3,4,5,6],279656448⟩

theorem verified8133_0807 : state8133_0807.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0807 (by kernel_check_true)

def state8133_0808 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,6,1)],[0,2,3,4,5,6],288743424⟩

theorem verified8133_0808 : state8133_0808.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0808 (by kernel_check_true)

def state8133_0809 : PriceSearch.SearchPosition := ⟨6,12,[(1,0,3),(7,10,11)],[0,2,3,4,5,6],276639744⟩

theorem verified8133_0809 : state8133_0809.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0809 (by kernel_check_true)

def state8133_0810 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,10,5)],[0,2,3,4,5,6],281124864⟩

theorem verified8133_0810 : state8133_0810.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0810 (by kernel_check_true)

def state8133_0811 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,6,2)],[0,2,3,4,5,6],282599424⟩

theorem verified8133_0811 : state8133_0811.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0811 (by kernel_check_true)

def state8133_0812 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,6,3)],[0,2,3,4,5,6],285794304⟩

theorem verified8133_0812 : state8133_0812.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0812 (by kernel_check_true)

def state8133_0813 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,6,4)],[0,2,3,4,5,6],284811264⟩

theorem verified8133_0813 : state8133_0813.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0813 (by kernel_check_true)

def state8133_0814 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,6,5)],[0,2,3,4,5,6],290955264⟩

theorem verified8133_0814 : state8133_0814.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0814 (by kernel_check_true)

def state8133_0815 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,8,6)],[0,2,3,4,5,6],281745408⟩

theorem verified8133_0815 : state8133_0815.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0815 (by kernel_check_true)

def state8133_0816 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,7,9)],[0,2,3,4,5,6],283213824⟩

theorem verified8133_0816 : state8133_0816.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0816 (by kernel_check_true)

def state8133_0817 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,1,10)],[0,2,3,4,5,6],276461568⟩

theorem verified8133_0817 : state8133_0817.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0817 (by kernel_check_true)

def state8133_0818 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,3,10)],[0,2,3,4,5,6],278175744⟩

theorem verified8133_0818 : state8133_0818.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0818 (by kernel_check_true)

def state8133_0819 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(7,4,10)],[0,2,3,4,5,6],276354048⟩

theorem verified8133_0819 : state8133_0819.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0819 (by kernel_check_true)

def state8133_0820 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(7,2,5)],[0,2,3,4,5,6],284811264⟩

theorem verified8133_0820 : state8133_0820.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0820 (by kernel_check_true)

def state8133_0821 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(7,0,7),(2,0,2),(3,0,3)],[0,4,5,6],881836032⟩

theorem verified8133_0821 : state8133_0821.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0821 (by kernel_check_true)

def state8133_0822 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,4),(7,0,7),(2,0,2),(3,0,10)],[0,4,5,6],838821888⟩

theorem verified8133_0822 : state8133_0822.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0822 (by kernel_check_true)

def state8133_0823 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(7,0,7),(2,0,2),(3,0,5)],[0,4,5,6],838207488⟩

theorem verified8133_0823 : state8133_0823.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0823 (by kernel_check_true)

def state8133_0824 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(7,0,7),(2,0,2),(3,0,6)],[0,4,5,6],837623808⟩

theorem verified8133_0824 : state8133_0824.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0824 (by kernel_check_true)

def state8133_0825 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(7,0,7),(2,0,2),(3,0,8)],[0,4,5,6],838606848⟩

theorem verified8133_0825 : state8133_0825.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0825 (by kernel_check_true)

def state8133_0826 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(7,0,7),(2,0,2),(3,0,9)],[0,4,5,6],832770048⟩

theorem verified8133_0826 : state8133_0826.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0826 (by kernel_check_true)

def state8133_0827 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(7,0,7),(2,0,2),(3,0,1)],[0,4,5,6],822417408⟩

theorem verified8133_0827 : state8133_0827.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0827 (by kernel_check_true)

def state8133_0828 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,2)],[0,3,4,5,6],670113792⟩

private def saved8133_0828 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0821 verified8133_0821 (
    PriceSearch.Saved.insert state8133_0822 verified8133_0822 (
    PriceSearch.Saved.insert state8133_0823 verified8133_0823 (
    PriceSearch.Saved.insert state8133_0824 verified8133_0824 (
    PriceSearch.Saved.insert state8133_0825 verified8133_0825 (
    PriceSearch.Saved.insert state8133_0826 verified8133_0826 (
    PriceSearch.Saved.insert state8133_0827 verified8133_0827 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))))))

theorem verified8133_0828 : state8133_0828.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0828 state8133_0828 (by kernel_check_true)

def state8133_0829 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,7),(2,0,10)],[0,3,4,5,6],620510208⟩

theorem verified8133_0829 : state8133_0829.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0829 (by kernel_check_true)

def state8133_0830 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,7)],[0,3,4,5,6],625963008⟩

theorem verified8133_0830 : state8133_0830.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0830 (by kernel_check_true)

def state8133_0831 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,8)],[0,3,4,5,6],618989568⟩

theorem verified8133_0831 : state8133_0831.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0831 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8133_0832 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,6)],[0,3,4,5,6],622116864⟩

theorem verified8133_0832 : state8133_0832.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0832 (by kernel_check_true)

def state8133_0833 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,9)],[0,3,4,5,6],612292608⟩

theorem verified8133_0833 : state8133_0833.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0833 (by kernel_check_true)

def state8133_0834 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,4)],[0,3,4,5,6],613337088⟩

theorem verified8133_0834 : state8133_0834.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0834 (by kernel_check_true)

def state8133_0835 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,5)],[0,3,4,5,6],607408128⟩

theorem verified8133_0835 : state8133_0835.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0835 (by kernel_check_true)

def state8133_0836 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,1)],[0,3,4,5,6],615794688⟩

theorem verified8133_0836 : state8133_0836.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0836 (by kernel_check_true)

def state8133_0837 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,0,3)],[0,3,4,5,6],604520448⟩

theorem verified8133_0837 : state8133_0837.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0837 (by kernel_check_true)

def state8133_0838 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,7),(2,10,2)],[0,3,4,5,6],564123648⟩

theorem verified8133_0838 : state8133_0838.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0838 (by kernel_check_true)

def state8133_0839 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,1,2)],[0,3,4,5,6],560099328⟩

theorem verified8133_0839 : state8133_0839.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0839 (by kernel_check_true)

def state8133_0840 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,3,2)],[0,3,4,5,6],564799488⟩

theorem verified8133_0840 : state8133_0840.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0840 (by kernel_check_true)

def state8133_0841 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,7),(2,6,2)],[0,3,4,5,6],558968832⟩

theorem verified8133_0841 : state8133_0841.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0841 (by kernel_check_true)

def state8133_0842 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,2)],[0,3,4,5,6],653156352⟩

theorem verified8133_0842 : state8133_0842.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0842 (by kernel_check_true)

def state8133_0843 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,9),(2,0,10)],[0,3,4,5,6],614350848⟩

theorem verified8133_0843 : state8133_0843.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0843 (by kernel_check_true)

def state8133_0844 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,6)],[0,3,4,5,6],617975808⟩

theorem verified8133_0844 : state8133_0844.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0844 (by kernel_check_true)

def state8133_0845 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,8)],[0,3,4,5,6],611002368⟩

theorem verified8133_0845 : state8133_0845.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0845 (by kernel_check_true)

def state8133_0846 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,1)],[0,3,4,5,6],616224768⟩

theorem verified8133_0846 : state8133_0846.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0846 (by kernel_check_true)

def state8133_0847 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,7)],[0,3,4,5,6],633520128⟩

theorem verified8133_0847 : state8133_0847.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0847 (by kernel_check_true)

def state8133_0848 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,4)],[0,3,4,5,6],599998464⟩

theorem verified8133_0848 : state8133_0848.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0848 (by kernel_check_true)

def state8133_0849 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,3)],[0,3,4,5,6],598345728⟩

theorem verified8133_0849 : state8133_0849.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0849 (by kernel_check_true)

def state8133_0850 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,5)],[0,3,4,5,6],596840448⟩

theorem verified8133_0850 : state8133_0850.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0850 (by kernel_check_true)

def state8133_0851 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,9),(2,0,9)],[0,3,4,5,6],592416768⟩

theorem verified8133_0851 : state8133_0851.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0851 (by kernel_check_true)

def state8133_0852 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(2,0,2)],[0,3,4,5,6],630939648⟩

theorem verified8133_0852 : state8133_0852.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0852 (by kernel_check_true)

def state8133_0853 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(2,0,7)],[0,3,4,5,6],596434944⟩

theorem verified8133_0853 : state8133_0853.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0853 (by kernel_check_true)

def state8133_0854 : PriceSearch.SearchPosition := ⟨5,12,[(1,0,4),(7,0,10),(2,0,11)],[0,3,4,5,6],581720064⟩

theorem verified8133_0854 : state8133_0854.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0854 (by kernel_check_true)

def state8133_0855 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(2,0,8)],[0,3,4,5,6],581812224⟩

theorem verified8133_0855 : state8133_0855.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0855 (by kernel_check_true)

def state8133_0856 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(2,0,10)],[0,3,4,5,6],573216768⟩

theorem verified8133_0856 : state8133_0856.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0856 (by kernel_check_true)

def state8133_0857 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,10),(2,0,1)],[0,3,4,5,6],580153344⟩

theorem verified8133_0857 : state8133_0857.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0857 (by kernel_check_true)

def state8133_0858 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(2,0,2)],[0,3,4,5,6],627775488⟩

theorem verified8133_0858 : state8133_0858.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0858 (by kernel_check_true)

def state8133_0859 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,1),(2,0,6)],[0,3,4,5,6],579846144⟩

theorem verified8133_0859 : state8133_0859.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0859 (by kernel_check_true)

def state8133_0860 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,1),(2,0,10)],[0,3,4,5,6],579661824⟩

theorem verified8133_0860 : state8133_0860.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0860 (by kernel_check_true)

def state8133_0861 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(2,0,2)],[0,3,4,5,6],625778688⟩

theorem verified8133_0861 : state8133_0861.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0861 (by kernel_check_true)

def state8133_0862 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,2),(2,0,10)],[0,3,4,5,6],583839744⟩

theorem verified8133_0862 : state8133_0862.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0862 (by kernel_check_true)

def state8133_0863 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,2),(2,0,4)],[0,3,4,5,6],572841984⟩

theorem verified8133_0863 : state8133_0863.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0863 (by kernel_check_true)

def state8133_0864 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(2,0,2)],[0,3,4,5,6],630878208⟩

theorem verified8133_0864 : state8133_0864.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0864 (by kernel_check_true)

def state8133_0865 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,3),(2,0,10)],[0,3,4,5,6],582180864⟩

theorem verified8133_0865 : state8133_0865.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0865 (by kernel_check_true)

def state8133_0866 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,3),(2,0,7)],[0,3,4,5,6],596557824⟩

theorem verified8133_0866 : state8133_0866.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0866 (by kernel_check_true)

def state8133_0867 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,4),(2,0,2)],[0,3,4,5,6],622614528⟩

theorem verified8133_0867 : state8133_0867.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0867 (by kernel_check_true)

def state8133_0868 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,4),(2,0,10)],[0,3,4,5,6],574746624⟩

theorem verified8133_0868 : state8133_0868.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0868 (by kernel_check_true)

def state8133_0869 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,5),(2,0,2)],[0,3,4,5,6],618006528⟩

theorem verified8133_0869 : state8133_0869.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0869 (by kernel_check_true)

def state8133_0870 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,6),(2,0,2)],[0,3,4,5,6],614019072⟩

theorem verified8133_0870 : state8133_0870.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0870 (by kernel_check_true)

def state8133_0871 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(7,0,6),(2,0,10)],[0,3,4,5,6],567318528⟩

theorem verified8133_0871 : state8133_0871.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0871 (by kernel_check_true)

def state8133_0872 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(7,0,8),(2,0,2)],[0,3,4,5,6],606265344⟩

theorem verified8133_0872 : state8133_0872.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0872 (by kernel_check_true)

def state8133_0873 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,5)],[0,2,3,4,5,6],407076864⟩

private def saved8133_0873 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0869 verified8133_0869 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0873 : state8133_0873.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0873 state8133_0873 (by kernel_check_true)

def state8133_0874 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,9)],[0,2,3,4,5,6],438239232⟩

private def saved8133_0874 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0842 verified8133_0842 (
    PriceSearch.Saved.insert state8133_0843 verified8133_0843 (
    PriceSearch.Saved.insert state8133_0844 verified8133_0844 (
    PriceSearch.Saved.insert state8133_0845 verified8133_0845 (
    PriceSearch.Saved.insert state8133_0846 verified8133_0846 (
    PriceSearch.Saved.insert state8133_0847 verified8133_0847 (
    PriceSearch.Saved.insert state8133_0848 verified8133_0848 (
    PriceSearch.Saved.insert state8133_0849 verified8133_0849 (
    PriceSearch.Saved.insert state8133_0850 verified8133_0850 (
    PriceSearch.Saved.insert state8133_0851 verified8133_0851 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))

theorem verified8133_0874 : state8133_0874.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0874 state8133_0874 (by kernel_check_true)

def state8133_0875 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,7)],[0,2,3,4,5,6],441556992⟩

private def saved8133_0875 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0828 verified8133_0828 (
    PriceSearch.Saved.insert state8133_0829 verified8133_0829 (
    PriceSearch.Saved.insert state8133_0830 verified8133_0830 (
    PriceSearch.Saved.insert state8133_0831 verified8133_0831 (
    PriceSearch.Saved.insert state8133_0832 verified8133_0832 (
    PriceSearch.Saved.insert state8133_0833 verified8133_0833 (
    PriceSearch.Saved.insert state8133_0834 verified8133_0834 (
    PriceSearch.Saved.insert state8133_0835 verified8133_0835 (
    PriceSearch.Saved.insert state8133_0836 verified8133_0836 (
    PriceSearch.Saved.insert state8133_0837 verified8133_0837 (
    PriceSearch.Saved.insert state8133_0838 verified8133_0838 (
    PriceSearch.Saved.insert state8133_0839 verified8133_0839 (
    PriceSearch.Saved.insert state8133_0840 verified8133_0840 (
    PriceSearch.Saved.insert state8133_0841 verified8133_0841 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))))))))))

theorem verified8133_0875 : state8133_0875.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0875 state8133_0875 (by kernel_check_true)

def state8133_0876 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,1)],[0,2,3,4,5,6],403488768⟩

private def saved8133_0876 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0858 verified8133_0858 (
    PriceSearch.Saved.insert state8133_0859 verified8133_0859 (
    PriceSearch.Saved.insert state8133_0860 verified8133_0860 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0876 : state8133_0876.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0876 state8133_0876 (by kernel_check_true)

def state8133_0877 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,2)],[0,2,3,4,5,6],410640384⟩

private def saved8133_0877 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0861 verified8133_0861 (
    PriceSearch.Saved.insert state8133_0862 verified8133_0862 (
    PriceSearch.Saved.insert state8133_0863 verified8133_0863 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0877 : state8133_0877.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0877 state8133_0877 (by kernel_check_true)

def state8133_0878 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,6)],[0,2,3,4,5,6],391170048⟩

private def saved8133_0878 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0870 verified8133_0870 (
    PriceSearch.Saved.insert state8133_0871 verified8133_0871 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0878 : state8133_0878.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0878 state8133_0878 (by kernel_check_true)

def state8133_0879 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,3)],[0,2,3,4,5,6],408059904⟩

private def saved8133_0879 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0864 verified8133_0864 (
    PriceSearch.Saved.insert state8133_0865 verified8133_0865 (
    PriceSearch.Saved.insert state8133_0866 verified8133_0866 (
    PriceSearch.Saved.empty ledger8133 ranks8133)))

theorem verified8133_0879 : state8133_0879.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0879 state8133_0879 (by kernel_check_true)

def state8133_0880 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,4)],[0,2,3,4,5,6],401799168⟩

private def saved8133_0880 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0867 verified8133_0867 (
    PriceSearch.Saved.insert state8133_0868 verified8133_0868 (
    PriceSearch.Saved.empty ledger8133 ranks8133))

theorem verified8133_0880 : state8133_0880.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0880 state8133_0880 (by kernel_check_true)

def state8133_0881 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,0,10)],[0,2,3,4,5,6],408972288⟩

private def saved8133_0881 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0852 verified8133_0852 (
    PriceSearch.Saved.insert state8133_0853 verified8133_0853 (
    PriceSearch.Saved.insert state8133_0854 verified8133_0854 (
    PriceSearch.Saved.insert state8133_0855 verified8133_0855 (
    PriceSearch.Saved.insert state8133_0856 verified8133_0856 (
    PriceSearch.Saved.insert state8133_0857 verified8133_0857 (
    PriceSearch.Saved.empty ledger8133 ranks8133))))))

theorem verified8133_0881 : state8133_0881.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0881 state8133_0881 (by kernel_check_true)

def state8133_0882 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,0,8)],[0,2,3,4,5,6],380289024⟩

private def saved8133_0882 : PriceSearch.Saved ledger8133 ranks8133 :=
  PriceSearch.Saved.insert state8133_0872 verified8133_0872 (
    PriceSearch.Saved.empty ledger8133 ranks8133)

theorem verified8133_0882 : state8133_0882.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8133_ok saved8133_0882 state8133_0882 (by kernel_check_true)

def state8133_0883 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,8,7)],[0,2,3,4,5,6],333852672⟩

theorem verified8133_0883 : state8133_0883.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0883 (by kernel_check_true)

def state8133_0884 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,6,9)],[0,2,3,4,5,6],332279808⟩

theorem verified8133_0884 : state8133_0884.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0884 (by kernel_check_true)

def state8133_0885 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,10,7)],[0,2,3,4,5,6],321558528⟩

theorem verified8133_0885 : state8133_0885.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0885 (by kernel_check_true)

def state8133_0886 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,6,7)],[0,2,3,4,5,6],327149568⟩

theorem verified8133_0886 : state8133_0886.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0886 (by kernel_check_true)

def state8133_0887 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,5,7)],[0,2,3,4,5,6],322572288⟩

theorem verified8133_0887 : state8133_0887.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0887 (by kernel_check_true)

def state8133_0888 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,3,7)],[0,2,3,4,5,6],318148608⟩

theorem verified8133_0888 : state8133_0888.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0888 (by kernel_check_true)

def state8133_0889 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,4,7)],[0,2,3,4,5,6],320667648⟩

theorem verified8133_0889 : state8133_0889.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0889 (by kernel_check_true)

def state8133_0890 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,5,9)],[0,2,3,4,5,6],321564672⟩

theorem verified8133_0890 : state8133_0890.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0890 (by kernel_check_true)

def state8133_0891 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,1,7)],[0,2,3,4,5,6],317196288⟩

theorem verified8133_0891 : state8133_0891.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0891 (by kernel_check_true)

def state8133_0892 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,8,9)],[0,2,3,4,5,6],328937472⟩

theorem verified8133_0892 : state8133_0892.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0892 (by kernel_check_true)

def state8133_0893 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(7,10,9)],[0,2,3,4,5,6],323908608⟩

theorem verified8133_0893 : state8133_0893.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0893 (by kernel_check_true)

def state8133_0894 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,1,9)],[0,2,3,4,5,6],322301952⟩

theorem verified8133_0894 : state8133_0894.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0894 (by kernel_check_true)

def state8133_0895 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(7,2,7)],[0,2,3,4,5,6],310321152⟩

theorem verified8133_0895 : state8133_0895.Tested ledger8133 ranks8133 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8133 ranks8133 rack8133_ok state8133_0895 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
