import Levine.BookPairPriceData.Part022
import Levine.BookPairPriceData.Part024
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part022
import Levine.BookPairPriceRankData.Part024
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0130_0000 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,3)],[0],1581514752⟩

theorem verified0130_0000 : state0130_0000.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0001 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,9)],[0],1542438912⟩

theorem verified0130_0001 : state0130_0001.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0002 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,8)],[0],1542930432⟩

theorem verified0130_0002 : state0130_0002.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0003 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4),(7,0,6)],[0],1539489792⟩

theorem verified0130_0003 : state0130_0003.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0004 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0,7],1392033792⟩

private def saved0130_0004 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0000 verified0130_0000 (
    PriceSearch.Saved.insert state0130_0001 verified0130_0001 (
    PriceSearch.Saved.insert state0130_0002 verified0130_0002 (
    PriceSearch.Saved.insert state0130_0003 verified0130_0003 (
    PriceSearch.Saved.empty ledger0130 ranks0130))))

theorem verified0130_0004 : state0130_0004.Tested ledger0130 ranks0130 :=
  saved0130_0004.completes state0130_0004 (by decide +kernel)

def state0130_0005 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,9)],[0,7],1331638272⟩

theorem verified0130_0005 : state0130_0005.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0006 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,7)],[0,7],1333420032⟩

theorem verified0130_0006 : state0130_0006.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0007 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,6)],[0,7],1327398912⟩

theorem verified0130_0007 : state0130_0007.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0008 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(6,1,5)],[0,7],1325678592⟩

theorem verified0130_0008 : state0130_0008.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0009 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1176993792⟩

private def saved0130_0009 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0004 verified0130_0004 (
    PriceSearch.Saved.insert state0130_0005 verified0130_0005 (
    PriceSearch.Saved.insert state0130_0006 verified0130_0006 (
    PriceSearch.Saved.insert state0130_0007 verified0130_0007 (
    PriceSearch.Saved.insert state0130_0008 verified0130_0008 (
    PriceSearch.Saved.empty ledger0130 ranks0130)))))

theorem verified0130_0009 : state0130_0009.Tested ledger0130 ranks0130 :=
  saved0130_0009.completes state0130_0009 (by decide +kernel)

def state0130_0010 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1136320512⟩

theorem verified0130_0010 : state0130_0010.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0011 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1135828992⟩

theorem verified0130_0011 : state0130_0011.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0012 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1132105728⟩

theorem verified0130_0012 : state0130_0012.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0013 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1131491328⟩

theorem verified0130_0013 : state0130_0013.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0014 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1128087552⟩

theorem verified0130_0014 : state0130_0014.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0015 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0,6,7],1125384192⟩

theorem verified0130_0015 : state0130_0015.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0016 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1105231872⟩

theorem verified0130_0016 : state0130_0016.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0017 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0,6,7],1125900288⟩

theorem verified0130_0017 : state0130_0017.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0018 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,9,4)],[0,6,7],1077706752⟩

theorem verified0130_0018 : state0130_0018.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0019 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8),(6,1,4)],[0,5,7],1136689152⟩

theorem verified0130_0019 : state0130_0019.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0020 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4),(6,1,4)],[0,7],1361215488⟩

theorem verified0130_0020 : state0130_0020.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0021 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4)],[0,6,7],1136320512⟩

private def saved0130_0021 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0020 verified0130_0020 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0021 : state0130_0021.Tested ledger0130 ranks0130 :=
  saved0130_0021.completes state0130_0021 (by decide +kernel)

def state0130_0022 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(5,0,4)],[0,6,7],1132388352⟩

theorem verified0130_0022 : state0130_0022.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0023 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],917225472⟩

theorem verified0130_0023 : state0130_0023.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0024 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],976330752⟩

private def saved0130_0024 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0009 verified0130_0009 (
    PriceSearch.Saved.insert state0130_0010 verified0130_0010 (
    PriceSearch.Saved.insert state0130_0011 verified0130_0011 (
    PriceSearch.Saved.insert state0130_0012 verified0130_0012 (
    PriceSearch.Saved.insert state0130_0013 verified0130_0013 (
    PriceSearch.Saved.insert state0130_0014 verified0130_0014 (
    PriceSearch.Saved.insert state0130_0015 verified0130_0015 (
    PriceSearch.Saved.insert state0130_0016 verified0130_0016 (
    PriceSearch.Saved.insert state0130_0017 verified0130_0017 (
    PriceSearch.Saved.insert state0130_0018 verified0130_0018 (
    PriceSearch.Saved.empty ledger0130 ranks0130))))))))))

theorem verified0130_0024 : state0130_0024.Tested ledger0130 ranks0130 :=
  saved0130_0024.completes state0130_0024 (by decide +kernel)

def state0130_0025 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],922017792⟩

private def saved0130_0025 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0021 verified0130_0021 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0025 : state0130_0025.Tested ledger0130 ranks0130 :=
  saved0130_0025.completes state0130_0025 (by decide +kernel)

def state0130_0026 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],912580608⟩

theorem verified0130_0026 : state0130_0026.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0027 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],924721152⟩

private def saved0130_0027 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0019 verified0130_0019 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0027 : state0130_0027.Tested ledger0130 ranks0130 :=
  saved0130_0027.completes state0130_0027 (by decide +kernel)

def state0130_0028 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],912187392⟩

theorem verified0130_0028 : state0130_0028.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0029 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],915505152⟩

private def saved0130_0029 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0022 verified0130_0022 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0029 : state0130_0029.Tested ledger0130 ranks0130 :=
  saved0130_0029.completes state0130_0029 (by decide +kernel)

def state0130_0030 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],910737408⟩

theorem verified0130_0030 : state0130_0030.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0031 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],911572992⟩

theorem verified0130_0031 : state0130_0031.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0032 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,3)],[0,5,6,7],870100992⟩

theorem verified0130_0032 : state0130_0032.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0033 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,3)],[0,5,6,7],867950592⟩

theorem verified0130_0033 : state0130_0033.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0034 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,3)],[0,5,6,7],865370112⟩

theorem verified0130_0034 : state0130_0034.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0035 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,3)],[0,5,6,7],865124352⟩

theorem verified0130_0035 : state0130_0035.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0036 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,3)],[0,5,6,7],864264192⟩

theorem verified0130_0036 : state0130_0036.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0037 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,3)],[0,5,6,7],859348992⟩

theorem verified0130_0037 : state0130_0037.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0038 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,3)],[0,5,6,7],854188032⟩

theorem verified0130_0038 : state0130_0038.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0039 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,8)],[0,5,6,7],815603712⟩

theorem verified0130_0039 : state0130_0039.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0040 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,0,3)],[0,5,6,7],851361792⟩

theorem verified0130_0040 : state0130_0040.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0041 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,8)],[0,5,6,7],814129152⟩

theorem verified0130_0041 : state0130_0041.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0042 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,0)],[0,5,6,7],810528768⟩

theorem verified0130_0042 : state0130_0042.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0043 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,8)],[0,5,6,7],820518912⟩

theorem verified0130_0043 : state0130_0043.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0044 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,2)],[0,5,6,7],808685568⟩

theorem verified0130_0044 : state0130_0044.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0045 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,2)],[0,5,6,7],816918528⟩

theorem verified0130_0045 : state0130_0045.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0046 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,0)],[0,5,6,7],814645248⟩

theorem verified0130_0046 : state0130_0046.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0047 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,6)],[0,5,6,7],812986368⟩

theorem verified0130_0047 : state0130_0047.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0048 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,9)],[0,5,6,7],811849728⟩

theorem verified0130_0048 : state0130_0048.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0049 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3)],[0,5,6,7],905859072⟩

theorem verified0130_0049 : state0130_0049.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0050 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,5),(4,1,3)],[0,5,6,7],904077312⟩

theorem verified0130_0050 : state0130_0050.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0051 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,7),(5,0,4)],[0,4,6,7],902356992⟩

theorem verified0130_0051 : state0130_0051.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0052 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,8),(5,0,4)],[0,4,6,7],901496832⟩

theorem verified0130_0052 : state0130_0052.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0053 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],746422272⟩

private def saved0130_0053 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0023 verified0130_0023 (
    PriceSearch.Saved.insert state0130_0024 verified0130_0024 (
    PriceSearch.Saved.insert state0130_0025 verified0130_0025 (
    PriceSearch.Saved.insert state0130_0026 verified0130_0026 (
    PriceSearch.Saved.insert state0130_0027 verified0130_0027 (
    PriceSearch.Saved.insert state0130_0028 verified0130_0028 (
    PriceSearch.Saved.insert state0130_0029 verified0130_0029 (
    PriceSearch.Saved.insert state0130_0030 verified0130_0030 (
    PriceSearch.Saved.insert state0130_0031 verified0130_0031 (
    PriceSearch.Saved.insert state0130_0032 verified0130_0032 (
    PriceSearch.Saved.insert state0130_0033 verified0130_0033 (
    PriceSearch.Saved.insert state0130_0034 verified0130_0034 (
    PriceSearch.Saved.insert state0130_0035 verified0130_0035 (
    PriceSearch.Saved.insert state0130_0036 verified0130_0036 (
    PriceSearch.Saved.insert state0130_0037 verified0130_0037 (
    PriceSearch.Saved.insert state0130_0038 verified0130_0038 (
    PriceSearch.Saved.insert state0130_0039 verified0130_0039 (
    PriceSearch.Saved.insert state0130_0040 verified0130_0040 (
    PriceSearch.Saved.insert state0130_0041 verified0130_0041 (
    PriceSearch.Saved.insert state0130_0042 verified0130_0042 (
    PriceSearch.Saved.insert state0130_0043 verified0130_0043 (
    PriceSearch.Saved.insert state0130_0044 verified0130_0044 (
    PriceSearch.Saved.insert state0130_0045 verified0130_0045 (
    PriceSearch.Saved.insert state0130_0046 verified0130_0046 (
    PriceSearch.Saved.insert state0130_0047 verified0130_0047 (
    PriceSearch.Saved.insert state0130_0048 verified0130_0048 (
    PriceSearch.Saved.empty ledger0130 ranks0130))))))))))))))))))))))))))

theorem verified0130_0053 : state0130_0053.Tested ledger0130 ranks0130 :=
  saved0130_0053.completes state0130_0053 (by decide +kernel)

def state0130_0054 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],683753472⟩

theorem verified0130_0054 : state0130_0054.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0055 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],685719552⟩

private def saved0130_0055 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0049 verified0130_0049 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0055 : state0130_0055.Tested ledger0130 ranks0130 :=
  saved0130_0055.completes state0130_0055 (by decide +kernel)

def state0130_0056 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],679084032⟩

theorem verified0130_0056 : state0130_0056.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0057 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],687685632⟩

private def saved0130_0057 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0050 verified0130_0050 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0057 : state0130_0057.Tested ledger0130 ranks0130 :=
  saved0130_0057.completes state0130_0057 (by decide +kernel)

def state0130_0058 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],683753472⟩

theorem verified0130_0058 : state0130_0058.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0059 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],643817472⟩

theorem verified0130_0059 : state0130_0059.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0060 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],658685952⟩

theorem verified0130_0060 : state0130_0060.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0061 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],680804352⟩

private def saved0130_0061 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0052 verified0130_0052 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0061 : state0130_0061.Tested ledger0130 ranks0130 :=
  saved0130_0061.completes state0130_0061 (by decide +kernel)

def state0130_0062 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],680804352⟩

private def saved0130_0062 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0051 verified0130_0051 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0062 : state0130_0062.Tested ledger0130 ranks0130 :=
  saved0130_0062.completes state0130_0062 (by decide +kernel)

def state0130_0063 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],636444672⟩

theorem verified0130_0063 : state0130_0063.Tested ledger0130 ranks0130 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0130_0064 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],636444672⟩

theorem verified0130_0064 : state0130_0064.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0065 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],636321792⟩

theorem verified0130_0065 : state0130_0065.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0066 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,2)],[0,4,5,6,7],634601472⟩

theorem verified0130_0066 : state0130_0066.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0067 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,2)],[0,4,5,6,7],633741312⟩

theorem verified0130_0067 : state0130_0067.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0068 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(4,1,3),(5,0,4)],[0,2,6,7],903278592⟩

theorem verified0130_0068 : state0130_0068.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0069 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,3)],[0,2,5,6,7],687378432⟩

private def saved0130_0069 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0068 verified0130_0068 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0069 : state0130_0069.Tested ledger0130 ranks0130 :=
  saved0130_0069.completes state0130_0069 (by decide +kernel)

def state0130_0070 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,9)],[0,2,5,6,7],624893952⟩

theorem verified0130_0070 : state0130_0070.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0071 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,0)],[0,2,5,6,7],626429952⟩

theorem verified0130_0071 : state0130_0071.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0072 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,6)],[0,2,5,6,7],628764672⟩

theorem verified0130_0072 : state0130_0072.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0073 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,5)],[0,2,5,6,7],627167232⟩

theorem verified0130_0073 : state0130_0073.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0074 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,2)],[0,2,5,6,7],631283712⟩

theorem verified0130_0074 : state0130_0074.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0075 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(4,1,3),(5,0,4)],[0,2,6,7],897564672⟩

theorem verified0130_0075 : state0130_0075.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0076 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(4,1,3)],[0,2,5,6,7],682156032⟩

private def saved0130_0076 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0075 verified0130_0075 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0076 : state0130_0076.Tested ledger0130 ranks0130 :=
  saved0130_0076.completes state0130_0076 (by decide +kernel)

def state0130_0077 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(4,1,9)],[0,2,5,6,7],630239232⟩

theorem verified0130_0077 : state0130_0077.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0078 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,3),(5,0,4),(4,1,3)],[0,2,6,7],898424832⟩

theorem verified0130_0078 : state0130_0078.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0079 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(5,0,4)],[0,2,4,6,7],682033152⟩

private def saved0130_0079 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0078 verified0130_0078 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0079 : state0130_0079.Tested ledger0130 ranks0130 :=
  saved0130_0079.completes state0130_0079 (by decide +kernel)

def state0130_0080 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(5,0,1)],[0,2,4,6,7],637206528⟩

theorem verified0130_0080 : state0130_0080.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0081 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(5,0,9)],[0,2,4,6,7],625876992⟩

theorem verified0130_0081 : state0130_0081.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0082 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(5,0,4)],[0,2,4,6,7],677240832⟩

theorem verified0130_0082 : state0130_0082.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0083 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0,2,5,6,7],677732352⟩

theorem verified0130_0083 : state0130_0083.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0084 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(4,1,3),(5,0,4)],[0,2,6,7],897564672⟩

theorem verified0130_0084 : state0130_0084.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0085 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(4,1,3)],[0,2,5,6,7],681295872⟩

private def saved0130_0085 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0084 verified0130_0084 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0085 : state0130_0085.Tested ledger0130 ranks0130 :=
  saved0130_0085.completes state0130_0085 (by decide +kernel)

def state0130_0086 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(4,1,9)],[0,2,5,6,7],629624832⟩

theorem verified0130_0086 : state0130_0086.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0087 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(4,1,8)],[0,2,5,6,7],629932032⟩

theorem verified0130_0087 : state0130_0087.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0088 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(4,1,3),(5,0,4)],[0,2,6,7],897564672⟩

theorem verified0130_0088 : state0130_0088.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0089 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,3)],[0,2,5,6,7],681910272⟩

private def saved0130_0089 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0088 verified0130_0088 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0089 : state0130_0089.Tested ledger0130 ranks0130 :=
  saved0130_0089.completes state0130_0089 (by decide +kernel)

def state0130_0090 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(4,1,9)],[0,2,5,6,7],628027392⟩

theorem verified0130_0090 : state0130_0090.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0091 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,6)],[0,2,5,6,7],621207552⟩

theorem verified0130_0091 : state0130_0091.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0092 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(4,1,3),(5,0,4)],[0,2,6,7],892403712⟩

theorem verified0130_0092 : state0130_0092.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0093 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(4,1,3)],[0,2,5,6,7],675889152⟩

private def saved0130_0093 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0092 verified0130_0092 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0093 : state0130_0093.Tested ledger0130 ranks0130 :=
  saved0130_0093.completes state0130_0093 (by decide +kernel)

def state0130_0094 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,6),(4,1,9)],[0,2,5,6,7],620900352⟩

theorem verified0130_0094 : state0130_0094.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0095 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],507789312⟩

private def saved0130_0095 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0053 verified0130_0053 (
    PriceSearch.Saved.insert state0130_0054 verified0130_0054 (
    PriceSearch.Saved.insert state0130_0055 verified0130_0055 (
    PriceSearch.Saved.insert state0130_0056 verified0130_0056 (
    PriceSearch.Saved.insert state0130_0057 verified0130_0057 (
    PriceSearch.Saved.insert state0130_0058 verified0130_0058 (
    PriceSearch.Saved.insert state0130_0059 verified0130_0059 (
    PriceSearch.Saved.insert state0130_0060 verified0130_0060 (
    PriceSearch.Saved.insert state0130_0061 verified0130_0061 (
    PriceSearch.Saved.insert state0130_0062 verified0130_0062 (
    PriceSearch.Saved.insert state0130_0063 verified0130_0063 (
    PriceSearch.Saved.insert state0130_0064 verified0130_0064 (
    PriceSearch.Saved.insert state0130_0065 verified0130_0065 (
    PriceSearch.Saved.insert state0130_0066 verified0130_0066 (
    PriceSearch.Saved.insert state0130_0067 verified0130_0067 (
    PriceSearch.Saved.empty ledger0130 ranks0130)))))))))))))))

theorem verified0130_0095 : state0130_0095.Tested ledger0130 ranks0130 :=
  saved0130_0095.completes state0130_0095 (by decide +kernel)

def state0130_0096 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],457162752⟩

private def saved0130_0096 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0082 verified0130_0082 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0096 : state0130_0096.Tested ledger0130 ranks0130 :=
  saved0130_0096.completes state0130_0096 (by decide +kernel)

def state0130_0097 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],457162752⟩

private def saved0130_0097 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0079 verified0130_0079 (
    PriceSearch.Saved.insert state0130_0080 verified0130_0080 (
    PriceSearch.Saved.insert state0130_0081 verified0130_0081 (
    PriceSearch.Saved.empty ledger0130 ranks0130)))

theorem verified0130_0097 : state0130_0097.Tested ledger0130 ranks0130 :=
  saved0130_0097.completes state0130_0097 (by decide +kernel)

def state0130_0098 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],453967872⟩

private def saved0130_0098 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0076 verified0130_0076 (
    PriceSearch.Saved.insert state0130_0077 verified0130_0077 (
    PriceSearch.Saved.empty ledger0130 ranks0130))

theorem verified0130_0098 : state0130_0098.Tested ledger0130 ranks0130 :=
  saved0130_0098.completes state0130_0098 (by decide +kernel)

def state0130_0099 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],454213632⟩

private def saved0130_0099 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0085 verified0130_0085 (
    PriceSearch.Saved.insert state0130_0086 verified0130_0086 (
    PriceSearch.Saved.insert state0130_0087 verified0130_0087 (
    PriceSearch.Saved.empty ledger0130 ranks0130)))

theorem verified0130_0099 : state0130_0099.Tested ledger0130 ranks0130 :=
  saved0130_0099.completes state0130_0099 (by decide +kernel)

def state0130_0100 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],459988992⟩

private def saved0130_0100 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0069 verified0130_0069 (
    PriceSearch.Saved.insert state0130_0070 verified0130_0070 (
    PriceSearch.Saved.insert state0130_0071 verified0130_0071 (
    PriceSearch.Saved.insert state0130_0072 verified0130_0072 (
    PriceSearch.Saved.insert state0130_0073 verified0130_0073 (
    PriceSearch.Saved.insert state0130_0074 verified0130_0074 (
    PriceSearch.Saved.empty ledger0130 ranks0130))))))

theorem verified0130_0100 : state0130_0100.Tested ledger0130 ranks0130 :=
  saved0130_0100.completes state0130_0100 (by decide +kernel)

def state0130_0101 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],454213632⟩

private def saved0130_0101 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0089 verified0130_0089 (
    PriceSearch.Saved.insert state0130_0090 verified0130_0090 (
    PriceSearch.Saved.insert state0130_0091 verified0130_0091 (
    PriceSearch.Saved.empty ledger0130 ranks0130)))

theorem verified0130_0101 : state0130_0101.Tested ledger0130 ranks0130 :=
  saved0130_0101.completes state0130_0101 (by decide +kernel)

def state0130_0102 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],448806912⟩

private def saved0130_0102 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0093 verified0130_0093 (
    PriceSearch.Saved.insert state0130_0094 verified0130_0094 (
    PriceSearch.Saved.empty ledger0130 ranks0130))

theorem verified0130_0102 : state0130_0102.Tested ledger0130 ranks0130 :=
  saved0130_0102.completes state0130_0102 (by decide +kernel)

def state0130_0103 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],445857792⟩

private def saved0130_0103 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0083 verified0130_0083 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0103 : state0130_0103.Tested ledger0130 ranks0130 :=
  saved0130_0103.completes state0130_0103 (by decide +kernel)

def state0130_0104 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],406659072⟩

theorem verified0130_0104 : state0130_0104.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0105 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],400146432⟩

theorem verified0130_0105 : state0130_0105.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0106 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],394248192⟩

theorem verified0130_0106 : state0130_0106.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0107 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],400146432⟩

theorem verified0130_0107 : state0130_0107.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0108 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],381960192⟩

theorem verified0130_0108 : state0130_0108.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0109 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],397443072⟩

theorem verified0130_0109 : state0130_0109.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0110 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],399409152⟩

theorem verified0130_0110 : state0130_0110.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0111 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],397443072⟩

theorem verified0130_0111 : state0130_0111.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0112 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,10)],[0,2,4,5,6,7],347738112⟩

theorem verified0130_0112 : state0130_0112.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0113 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,9)],[0,2,4,5,6,7],335020032⟩

theorem verified0130_0113 : state0130_0113.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0114 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,5)],[0,2,4,5,6,7],352960512⟩

theorem verified0130_0114 : state0130_0114.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0115 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,5)],[0,2,4,5,6,7],352960512⟩

theorem verified0130_0115 : state0130_0115.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0116 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,4)],[0,2,4,5,6,7],354680832⟩

theorem verified0130_0116 : state0130_0116.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0117 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,3)],[0,2,4,5,6,7],354680832⟩

theorem verified0130_0117 : state0130_0117.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0118 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0,2,4,5,6,7],351793152⟩

theorem verified0130_0118 : state0130_0118.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0119 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,8)],[0,2,4,5,6,7],351793152⟩

theorem verified0130_0119 : state0130_0119.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0120 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0,2,4,5,6,7],350072832⟩

theorem verified0130_0120 : state0130_0120.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0121 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0,2,4,5,6,7],350072832⟩

theorem verified0130_0121 : state0130_0121.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0122 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,9)],[0,2,4,5,6,7],349028352⟩

theorem verified0130_0122 : state0130_0122.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0123 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,6)],[0,2,4,5,6,7],346447872⟩

theorem verified0130_0123 : state0130_0123.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0124 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,9)],[0,2,4,5,6,7],345403392⟩

theorem verified0130_0124 : state0130_0124.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0125 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,9)],[0,2,4,5,6,7],345403392⟩

theorem verified0130_0125 : state0130_0125.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0126 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,8)],[0,2,4,5,6,7],346816512⟩

theorem verified0130_0126 : state0130_0126.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0127 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,7)],[0,2,4,5,6,7],346816512⟩

theorem verified0130_0127 : state0130_0127.Tested ledger0130 ranks0130 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0130_0128 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],343683072⟩

theorem verified0130_0128 : state0130_0128.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0129 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,9)],[0,2,4,5,6,7],343683072⟩

theorem verified0130_0129 : state0130_0129.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0130 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,9)],[0,2,4,5,6,7],342515712⟩

theorem verified0130_0130 : state0130_0130.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0131 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,6)],[0,2,4,5,6,7],339935232⟩

theorem verified0130_0131 : state0130_0131.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0132 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,1)],[0,2,4,5,6,7],360456192⟩

theorem verified0130_0132 : state0130_0132.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0133 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,5)],[0,2,4,5,6,7],347676672⟩

theorem verified0130_0133 : state0130_0133.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0134 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,5)],[0,2,4,5,6,7],347676672⟩

theorem verified0130_0134 : state0130_0134.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0135 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,8)],[0,2,4,5,6,7],348291072⟩

theorem verified0130_0135 : state0130_0135.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0136 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,7)],[0,2,4,5,6,7],348291072⟩

theorem verified0130_0136 : state0130_0136.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0137 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,3)],[0,2,4,5,6,7],348536832⟩

theorem verified0130_0137 : state0130_0137.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0138 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,4)],[0,2,4,5,6,7],348536832⟩

theorem verified0130_0138 : state0130_0138.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0139 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,4)],[0,2,4,5,6,7],344850432⟩

theorem verified0130_0139 : state0130_0139.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0140 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,3)],[0,2,4,5,6,7],344850432⟩

theorem verified0130_0140 : state0130_0140.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0141 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,7)],[0,2,4,5,6,7],346324992⟩

theorem verified0130_0141 : state0130_0141.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0142 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,8)],[0,2,4,5,6,7],346324992⟩

theorem verified0130_0142 : state0130_0142.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0143 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,5)],[0,2,4,5,6,7],342024192⟩

theorem verified0130_0143 : state0130_0143.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0144 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,5)],[0,2,4,5,6,7],342024192⟩

theorem verified0130_0144 : state0130_0144.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0145 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,7)],[0,2,4,5,6,7],344113152⟩

theorem verified0130_0145 : state0130_0145.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0146 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,8)],[0,2,4,5,6,7],344113152⟩

theorem verified0130_0146 : state0130_0146.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0147 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,6)],[0,2,4,5,6,7],341286912⟩

theorem verified0130_0147 : state0130_0147.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0148 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,6)],[0,2,4,5,6,7],341286912⟩

theorem verified0130_0148 : state0130_0148.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0149 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,3)],[0,2,4,5,6,7],340672512⟩

theorem verified0130_0149 : state0130_0149.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0150 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,4)],[0,2,4,5,6,7],340672512⟩

theorem verified0130_0150 : state0130_0150.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0151 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(5,0,4)],[0,1,2,4,6,7],423493632⟩

theorem verified0130_0151 : state0130_0151.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0152 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],274808832⟩

private def saved0130_0152 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0095 verified0130_0095 (
    PriceSearch.Saved.insert state0130_0096 verified0130_0096 (
    PriceSearch.Saved.insert state0130_0097 verified0130_0097 (
    PriceSearch.Saved.insert state0130_0098 verified0130_0098 (
    PriceSearch.Saved.insert state0130_0099 verified0130_0099 (
    PriceSearch.Saved.insert state0130_0100 verified0130_0100 (
    PriceSearch.Saved.insert state0130_0101 verified0130_0101 (
    PriceSearch.Saved.insert state0130_0102 verified0130_0102 (
    PriceSearch.Saved.insert state0130_0103 verified0130_0103 (
    PriceSearch.Saved.insert state0130_0104 verified0130_0104 (
    PriceSearch.Saved.insert state0130_0105 verified0130_0105 (
    PriceSearch.Saved.insert state0130_0106 verified0130_0106 (
    PriceSearch.Saved.insert state0130_0107 verified0130_0107 (
    PriceSearch.Saved.insert state0130_0108 verified0130_0108 (
    PriceSearch.Saved.insert state0130_0109 verified0130_0109 (
    PriceSearch.Saved.insert state0130_0110 verified0130_0110 (
    PriceSearch.Saved.insert state0130_0111 verified0130_0111 (
    PriceSearch.Saved.insert state0130_0112 verified0130_0112 (
    PriceSearch.Saved.insert state0130_0113 verified0130_0113 (
    PriceSearch.Saved.insert state0130_0114 verified0130_0114 (
    PriceSearch.Saved.insert state0130_0115 verified0130_0115 (
    PriceSearch.Saved.insert state0130_0116 verified0130_0116 (
    PriceSearch.Saved.insert state0130_0117 verified0130_0117 (
    PriceSearch.Saved.insert state0130_0118 verified0130_0118 (
    PriceSearch.Saved.insert state0130_0119 verified0130_0119 (
    PriceSearch.Saved.insert state0130_0120 verified0130_0120 (
    PriceSearch.Saved.insert state0130_0121 verified0130_0121 (
    PriceSearch.Saved.insert state0130_0122 verified0130_0122 (
    PriceSearch.Saved.insert state0130_0123 verified0130_0123 (
    PriceSearch.Saved.insert state0130_0124 verified0130_0124 (
    PriceSearch.Saved.insert state0130_0125 verified0130_0125 (
    PriceSearch.Saved.insert state0130_0126 verified0130_0126 (
    PriceSearch.Saved.insert state0130_0127 verified0130_0127 (
    PriceSearch.Saved.insert state0130_0128 verified0130_0128 (
    PriceSearch.Saved.insert state0130_0129 verified0130_0129 (
    PriceSearch.Saved.insert state0130_0130 verified0130_0130 (
    PriceSearch.Saved.insert state0130_0131 verified0130_0131 (
    PriceSearch.Saved.insert state0130_0132 verified0130_0132 (
    PriceSearch.Saved.insert state0130_0133 verified0130_0133 (
    PriceSearch.Saved.insert state0130_0134 verified0130_0134 (
    PriceSearch.Saved.insert state0130_0135 verified0130_0135 (
    PriceSearch.Saved.insert state0130_0136 verified0130_0136 (
    PriceSearch.Saved.insert state0130_0137 verified0130_0137 (
    PriceSearch.Saved.insert state0130_0138 verified0130_0138 (
    PriceSearch.Saved.insert state0130_0139 verified0130_0139 (
    PriceSearch.Saved.insert state0130_0140 verified0130_0140 (
    PriceSearch.Saved.insert state0130_0141 verified0130_0141 (
    PriceSearch.Saved.insert state0130_0142 verified0130_0142 (
    PriceSearch.Saved.insert state0130_0143 verified0130_0143 (
    PriceSearch.Saved.insert state0130_0144 verified0130_0144 (
    PriceSearch.Saved.insert state0130_0145 verified0130_0145 (
    PriceSearch.Saved.insert state0130_0146 verified0130_0146 (
    PriceSearch.Saved.insert state0130_0147 verified0130_0147 (
    PriceSearch.Saved.insert state0130_0148 verified0130_0148 (
    PriceSearch.Saved.insert state0130_0149 verified0130_0149 (
    PriceSearch.Saved.insert state0130_0150 verified0130_0150 (
    PriceSearch.Saved.empty ledger0130 ranks0130))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0130_0152 : state0130_0152.Tested ledger0130 ranks0130 :=
  saved0130_0152.completes state0130_0152 (by decide +kernel)

def state0130_0153 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],206487552⟩

private def saved0130_0153 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0151 verified0130_0151 (
    PriceSearch.Saved.empty ledger0130 ranks0130)

theorem verified0130_0153 : state0130_0153.Tested ledger0130 ranks0130 :=
  saved0130_0153.completes state0130_0153 (by decide +kernel)

def state0130_0154 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],194322432⟩

theorem verified0130_0154 : state0130_0154.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0155 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],198623232⟩

theorem verified0130_0155 : state0130_0155.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0156 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],190021632⟩

theorem verified0130_0156 : state0130_0156.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0157 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],198623232⟩

theorem verified0130_0157 : state0130_0157.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0158 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],196411392⟩

theorem verified0130_0158 : state0130_0158.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0159 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],183631872⟩

theorem verified0130_0159 : state0130_0159.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0160 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],190021632⟩

theorem verified0130_0160 : state0130_0160.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0161 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],159424512⟩

theorem verified0130_0161 : state0130_0161.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0162 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,1)],[0,1,2,4,5,6,7],158810112⟩

theorem verified0130_0162 : state0130_0162.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0163 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,1)],[0,1,2,4,5,6,7],149962752⟩

theorem verified0130_0163 : state0130_0163.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0164 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,1)],[0,1,2,4,5,6,7],150700032⟩

theorem verified0130_0164 : state0130_0164.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0165 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,1)],[0,1,2,4,5,6,7],150208512⟩

theorem verified0130_0165 : state0130_0165.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0166 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],150208512⟩

theorem verified0130_0166 : state0130_0166.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0167 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,1)],[0,1,2,4,5,6,7],158810112⟩

theorem verified0130_0167 : state0130_0167.Tested ledger0130 ranks0130 :=
  by decide +kernel

def state0130_0168 : PriceSearch.SearchPosition := ledger0130.rootPosition

private def saved0130_0168 : PriceSearch.Saved ledger0130 ranks0130 :=
  PriceSearch.Saved.insert state0130_0152 verified0130_0152 (
    PriceSearch.Saved.insert state0130_0153 verified0130_0153 (
    PriceSearch.Saved.insert state0130_0154 verified0130_0154 (
    PriceSearch.Saved.insert state0130_0155 verified0130_0155 (
    PriceSearch.Saved.insert state0130_0156 verified0130_0156 (
    PriceSearch.Saved.insert state0130_0157 verified0130_0157 (
    PriceSearch.Saved.insert state0130_0158 verified0130_0158 (
    PriceSearch.Saved.insert state0130_0159 verified0130_0159 (
    PriceSearch.Saved.insert state0130_0160 verified0130_0160 (
    PriceSearch.Saved.insert state0130_0161 verified0130_0161 (
    PriceSearch.Saved.insert state0130_0162 verified0130_0162 (
    PriceSearch.Saved.insert state0130_0163 verified0130_0163 (
    PriceSearch.Saved.insert state0130_0164 verified0130_0164 (
    PriceSearch.Saved.insert state0130_0165 verified0130_0165 (
    PriceSearch.Saved.insert state0130_0166 verified0130_0166 (
    PriceSearch.Saved.insert state0130_0167 verified0130_0167 (
    PriceSearch.Saved.empty ledger0130 ranks0130))))))))))))))))

theorem verified0130_0168 : state0130_0168.Tested ledger0130 ranks0130 :=
  saved0130_0168.completes state0130_0168 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0130 : ledger0130.sortedSlot ranks0130 0=true :=
  by decide +kernel

private theorem ordered_1_0130 : ledger0130.sortedSlot ranks0130 1=true :=
  by decide +kernel

private theorem ordered_2_0130 : ledger0130.sortedSlot ranks0130 2=true :=
  by decide +kernel

private theorem ordered_3_0130 : ledger0130.sortedSlot ranks0130 3=true :=
  by decide +kernel

private theorem ordered_4_0130 : ledger0130.sortedSlot ranks0130 4=true :=
  by decide +kernel

private theorem ordered_5_0130 : ledger0130.sortedSlot ranks0130 5=true :=
  by decide +kernel

private theorem ordered_6_0130 : ledger0130.sortedSlot ranks0130 6=true :=
  by decide +kernel

private theorem ordered_7_0130 : ledger0130.sortedSlot ranks0130 7=true :=
  by decide +kernel

private theorem names_0_0130 : ledger0130.coveredSlot ranks0130 0=true :=
  by decide +kernel

private theorem names_1_0130 : ledger0130.coveredSlot ranks0130 1=true :=
  by decide +kernel

private theorem names_2_0130 : ledger0130.coveredSlot ranks0130 2=true :=
  by decide +kernel

private theorem names_3_0130 : ledger0130.coveredSlot ranks0130 3=true :=
  by decide +kernel

private theorem names_4_0130 : ledger0130.coveredSlot ranks0130 4=true :=
  by decide +kernel

private theorem names_5_0130 : ledger0130.coveredSlot ranks0130 5=true :=
  by decide +kernel

private theorem names_6_0130 : ledger0130.coveredSlot ranks0130 6=true :=
  by decide +kernel

private theorem names_7_0130 : ledger0130.coveredSlot ranks0130 7=true :=
  by decide +kernel

private theorem checkedSlots0130 : ledger0130.slotChecks ranks0130=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0130.sortedSlot ranks0130 u && ledger0130.coveredSlot ranks0130 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0130,names_0_0130⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0130,names_1_0130⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0130,names_2_0130⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0130,names_3_0130⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0130,names_4_0130⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0130,names_5_0130⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0130,names_6_0130⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0130,names_7_0130⟩)

private theorem pair0_1_0130 : ledger0130.rawTestPair ranks0130 0 1=true :=
  by decide +kernel

private theorem pair0_2_0130 : ledger0130.rawTestPair ranks0130 0 2=true :=
  by decide +kernel

private theorem pair0_3_0130 : ledger0130.rawTestPair ranks0130 0 3=true :=
  by decide +kernel

private theorem pair0_4_0130 : ledger0130.rawTestPair ranks0130 0 4=true :=
  by decide +kernel

private theorem pair0_5_0130 : ledger0130.rawTestPair ranks0130 0 5=true :=
  by decide +kernel

private theorem pair0_6_0130 : ledger0130.rawTestPair ranks0130 0 6=true :=
  by decide +kernel

private theorem pair0_7_0130 : ledger0130.rawTestPair ranks0130 0 7=true :=
  by decide +kernel

private theorem pairs0_0130 : (List.finRange 8).all (ledger0130.rawTestPair ranks0130 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0130.rawTestPair ranks0130 0)
    (by decide +kernel) pair0_1_0130 pair0_2_0130 pair0_3_0130 pair0_4_0130 pair0_5_0130 pair0_6_0130 pair0_7_0130

private theorem pairs1_0130 : (List.finRange 8).all (ledger0130.rawTestPair ranks0130 1)=true :=
  by decide +kernel

private theorem pairs2_0130 : (List.finRange 8).all (ledger0130.rawTestPair ranks0130 2)=true :=
  by decide +kernel

private theorem pairs3_0130 : (List.finRange 8).all (ledger0130.rawTestPair ranks0130 3)=true :=
  by decide +kernel

private theorem pairs4_0130 : (List.finRange 8).all (ledger0130.rawTestPair ranks0130 4)=true :=
  by decide +kernel

private theorem pairs5_0130 : (List.finRange 8).all (ledger0130.rawTestPair ranks0130 5)=true :=
  by decide +kernel

private theorem pairs6_0130 : (List.finRange 8).all (ledger0130.rawTestPair ranks0130 6)=true :=
  by decide +kernel

private theorem pairs7_0130 : (List.finRange 8).all (ledger0130.rawTestPair ranks0130 7)=true :=
  by decide +kernel

private theorem tail_0_0130 : ledger0130.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0130 : ledger0130.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0130 : ledger0130.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0130 : ledger0130.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0130 : ledger0130.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0130 : ledger0130.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0130 : ledger0130.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0130 : ledger0130.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0130 : ledger0130.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0130 : ledger0130.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0130 : ledger0130.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0130 : ledger0130.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0130 : ledger0130.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0130 : ledger0130.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0130 : ledger0130.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0130 : ledger0130.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0130 : ledger0130.searchHeader ranks0130=true :=
  ledger0130.header_of_parts ranks0130 checkedSlots0130
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0130.rawTestPair ranks0130 u)) pairs0_0130 pairs1_0130 pairs2_0130 pairs3_0130 pairs4_0130 pairs5_0130 pairs6_0130 pairs7_0130)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0130.tailWindow) tail_0_0130 tail_1_0130 tail_2_0130 tail_3_0130 tail_4_0130 tail_5_0130 tail_6_0130 tail_7_0130 tail_8_0130 tail_9_0130 tail_10_0130 tail_11_0130 tail_12_0130 tail_13_0130 tail_14_0130 tail_15_0130)

theorem covered0130 : ledger0130.Certificate :=
  ledger0130.certificate_search ranks0130 checkedHeader0130 Subtrees.verified0130_0168

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0154 : ledger0154.sortedSlot ranks0154 0=true :=
  by decide +kernel

private theorem ordered_1_0154 : ledger0154.sortedSlot ranks0154 1=true :=
  by decide +kernel

private theorem ordered_2_0154 : ledger0154.sortedSlot ranks0154 2=true :=
  by decide +kernel

private theorem ordered_3_0154 : ledger0154.sortedSlot ranks0154 3=true :=
  by decide +kernel

private theorem ordered_4_0154 : ledger0154.sortedSlot ranks0154 4=true :=
  by decide +kernel

private theorem ordered_5_0154 : ledger0154.sortedSlot ranks0154 5=true :=
  by decide +kernel

private theorem ordered_6_0154 : ledger0154.sortedSlot ranks0154 6=true :=
  by decide +kernel

private theorem ordered_7_0154 : ledger0154.sortedSlot ranks0154 7=true :=
  by decide +kernel

private theorem names_0_0154 : ledger0154.coveredSlot ranks0154 0=true :=
  by decide +kernel

private theorem names_1_0154 : ledger0154.coveredSlot ranks0154 1=true :=
  by decide +kernel

private theorem names_2_0154 : ledger0154.coveredSlot ranks0154 2=true :=
  by decide +kernel

private theorem names_3_0154 : ledger0154.coveredSlot ranks0154 3=true :=
  by decide +kernel

private theorem names_4_0154 : ledger0154.coveredSlot ranks0154 4=true :=
  by decide +kernel

private theorem names_5_0154 : ledger0154.coveredSlot ranks0154 5=true :=
  by decide +kernel

private theorem names_6_0154 : ledger0154.coveredSlot ranks0154 6=true :=
  by decide +kernel

private theorem names_7_0154 : ledger0154.coveredSlot ranks0154 7=true :=
  by decide +kernel

private theorem checkedSlots0154 : ledger0154.slotChecks ranks0154=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0154.sortedSlot ranks0154 u && ledger0154.coveredSlot ranks0154 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0154,names_0_0154⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0154,names_1_0154⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0154,names_2_0154⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0154,names_3_0154⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0154,names_4_0154⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0154,names_5_0154⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0154,names_6_0154⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0154,names_7_0154⟩)

private theorem pair0_1_0154 : ledger0154.rawTestPair ranks0154 0 1=true :=
  by decide +kernel

private theorem pair0_2_0154 : ledger0154.rawTestPair ranks0154 0 2=true :=
  by decide +kernel

private theorem pair0_3_0154 : ledger0154.rawTestPair ranks0154 0 3=true :=
  by decide +kernel

private theorem pair0_4_0154 : ledger0154.rawTestPair ranks0154 0 4=true :=
  by decide +kernel

private theorem pair0_5_0154 : ledger0154.rawTestPair ranks0154 0 5=true :=
  by decide +kernel

private theorem pair0_6_0154 : ledger0154.rawTestPair ranks0154 0 6=true :=
  by decide +kernel

private theorem pair0_7_0154 : ledger0154.rawTestPair ranks0154 0 7=true :=
  by decide +kernel

private theorem pairs0_0154 : (List.finRange 8).all (ledger0154.rawTestPair ranks0154 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0154.rawTestPair ranks0154 0)
    (by decide +kernel) pair0_1_0154 pair0_2_0154 pair0_3_0154 pair0_4_0154 pair0_5_0154 pair0_6_0154 pair0_7_0154

private theorem pairs1_0154 : (List.finRange 8).all (ledger0154.rawTestPair ranks0154 1)=true :=
  by decide +kernel

private theorem pairs2_0154 : (List.finRange 8).all (ledger0154.rawTestPair ranks0154 2)=true :=
  by decide +kernel

private theorem pairs3_0154 : (List.finRange 8).all (ledger0154.rawTestPair ranks0154 3)=true :=
  by decide +kernel

private theorem pairs4_0154 : (List.finRange 8).all (ledger0154.rawTestPair ranks0154 4)=true :=
  by decide +kernel

private theorem pairs5_0154 : (List.finRange 8).all (ledger0154.rawTestPair ranks0154 5)=true :=
  by decide +kernel

private theorem pairs6_0154 : (List.finRange 8).all (ledger0154.rawTestPair ranks0154 6)=true :=
  by decide +kernel

private theorem pairs7_0154 : (List.finRange 8).all (ledger0154.rawTestPair ranks0154 7)=true :=
  by decide +kernel

private theorem tail_0_0154 : ledger0154.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0154 : ledger0154.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0154 : ledger0154.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0154 : ledger0154.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0154 : ledger0154.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0154 : ledger0154.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0154 : ledger0154.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0154 : ledger0154.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0154 : ledger0154.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0154 : ledger0154.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0154 : ledger0154.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0154 : ledger0154.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0154 : ledger0154.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0154 : ledger0154.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0154 : ledger0154.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0154 : ledger0154.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0154 : ledger0154.searchHeader ranks0154=true :=
  ledger0154.header_of_parts ranks0154 checkedSlots0154
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0154.rawTestPair ranks0154 u)) pairs0_0154 pairs1_0154 pairs2_0154 pairs3_0154 pairs4_0154 pairs5_0154 pairs6_0154 pairs7_0154)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0154.tailWindow) tail_0_0154 tail_1_0154 tail_2_0154 tail_3_0154 tail_4_0154 tail_5_0154 tail_6_0154 tail_7_0154 tail_8_0154 tail_9_0154 tail_10_0154 tail_11_0154 tail_12_0154 tail_13_0154 tail_14_0154 tail_15_0154)

theorem covered0154 : ledger0154.Certificate :=
  ledger0154.certificate_search ranks0154 checkedHeader0154 (by decide +kernel)

private theorem ordered_0_0152 : ledger0152.sortedSlot ranks0152 0=true :=
  by decide +kernel

private theorem ordered_1_0152 : ledger0152.sortedSlot ranks0152 1=true :=
  by decide +kernel

private theorem ordered_2_0152 : ledger0152.sortedSlot ranks0152 2=true :=
  by decide +kernel

private theorem ordered_3_0152 : ledger0152.sortedSlot ranks0152 3=true :=
  by decide +kernel

private theorem ordered_4_0152 : ledger0152.sortedSlot ranks0152 4=true :=
  by decide +kernel

private theorem ordered_5_0152 : ledger0152.sortedSlot ranks0152 5=true :=
  by decide +kernel

private theorem ordered_6_0152 : ledger0152.sortedSlot ranks0152 6=true :=
  by decide +kernel

private theorem ordered_7_0152 : ledger0152.sortedSlot ranks0152 7=true :=
  by decide +kernel

private theorem names_0_0152 : ledger0152.coveredSlot ranks0152 0=true :=
  by decide +kernel

private theorem names_1_0152 : ledger0152.coveredSlot ranks0152 1=true :=
  by decide +kernel

private theorem names_2_0152 : ledger0152.coveredSlot ranks0152 2=true :=
  by decide +kernel

private theorem names_3_0152 : ledger0152.coveredSlot ranks0152 3=true :=
  by decide +kernel

private theorem names_4_0152 : ledger0152.coveredSlot ranks0152 4=true :=
  by decide +kernel

private theorem names_5_0152 : ledger0152.coveredSlot ranks0152 5=true :=
  by decide +kernel

private theorem names_6_0152 : ledger0152.coveredSlot ranks0152 6=true :=
  by decide +kernel

private theorem names_7_0152 : ledger0152.coveredSlot ranks0152 7=true :=
  by decide +kernel

private theorem checkedSlots0152 : ledger0152.slotChecks ranks0152=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0152.sortedSlot ranks0152 u && ledger0152.coveredSlot ranks0152 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0152,names_0_0152⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0152,names_1_0152⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0152,names_2_0152⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0152,names_3_0152⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0152,names_4_0152⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0152,names_5_0152⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0152,names_6_0152⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0152,names_7_0152⟩)

private theorem pair0_2_0152 : ledger0152.rawTestPair ranks0152 0 2=true :=
  by decide +kernel

private theorem pairs0_0152 : (List.finRange 8).all (ledger0152.rawTestPair ranks0152 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0152.rawTestPair ranks0152 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0152 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0152 : (List.finRange 8).all (ledger0152.rawTestPair ranks0152 1)=true :=
  by decide +kernel

private theorem pairs2_0152 : (List.finRange 8).all (ledger0152.rawTestPair ranks0152 2)=true :=
  by decide +kernel

private theorem pairs3_0152 : (List.finRange 8).all (ledger0152.rawTestPair ranks0152 3)=true :=
  by decide +kernel

private theorem pairs4_0152 : (List.finRange 8).all (ledger0152.rawTestPair ranks0152 4)=true :=
  by decide +kernel

private theorem pairs5_0152 : (List.finRange 8).all (ledger0152.rawTestPair ranks0152 5)=true :=
  by decide +kernel

private theorem pairs6_0152 : (List.finRange 8).all (ledger0152.rawTestPair ranks0152 6)=true :=
  by decide +kernel

private theorem pairs7_0152 : (List.finRange 8).all (ledger0152.rawTestPair ranks0152 7)=true :=
  by decide +kernel

private theorem tail_0_0152 : ledger0152.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0152 : ledger0152.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0152 : ledger0152.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0152 : ledger0152.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0152 : ledger0152.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0152 : ledger0152.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0152 : ledger0152.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0152 : ledger0152.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0152 : ledger0152.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0152 : ledger0152.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0152 : ledger0152.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0152 : ledger0152.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0152 : ledger0152.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0152 : ledger0152.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0152 : ledger0152.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0152 : ledger0152.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0152 : ledger0152.searchHeader ranks0152=true :=
  ledger0152.header_of_parts ranks0152 checkedSlots0152
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0152.rawTestPair ranks0152 u)) pairs0_0152 pairs1_0152 pairs2_0152 pairs3_0152 pairs4_0152 pairs5_0152 pairs6_0152 pairs7_0152)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0152.tailWindow) tail_0_0152 tail_1_0152 tail_2_0152 tail_3_0152 tail_4_0152 tail_5_0152 tail_6_0152 tail_7_0152 tail_8_0152 tail_9_0152 tail_10_0152 tail_11_0152 tail_12_0152 tail_13_0152 tail_14_0152 tail_15_0152)

private def state0152_0000 : PriceSearch.SearchPosition := ledger0152.rootPosition

private theorem verified0152_0000 : state0152_0000.Tested ledger0152 ranks0152 :=
  by decide +kernel

theorem covered0152 : ledger0152.Certificate :=
  ledger0152.certificate_search ranks0152 checkedHeader0152 verified0152_0000

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0151 : ledger0151.sortedSlot ranks0151 0=true :=
  by decide +kernel

private theorem ordered_1_0151 : ledger0151.sortedSlot ranks0151 1=true :=
  by decide +kernel

private theorem ordered_2_0151 : ledger0151.sortedSlot ranks0151 2=true :=
  by decide +kernel

private theorem ordered_3_0151 : ledger0151.sortedSlot ranks0151 3=true :=
  by decide +kernel

private theorem ordered_4_0151 : ledger0151.sortedSlot ranks0151 4=true :=
  by decide +kernel

private theorem ordered_5_0151 : ledger0151.sortedSlot ranks0151 5=true :=
  by decide +kernel

private theorem ordered_6_0151 : ledger0151.sortedSlot ranks0151 6=true :=
  by decide +kernel

private theorem ordered_7_0151 : ledger0151.sortedSlot ranks0151 7=true :=
  by decide +kernel

private theorem names_0_0151 : ledger0151.coveredSlot ranks0151 0=true :=
  by decide +kernel

private theorem names_1_0151 : ledger0151.coveredSlot ranks0151 1=true :=
  by decide +kernel

private theorem names_2_0151 : ledger0151.coveredSlot ranks0151 2=true :=
  by decide +kernel

private theorem names_3_0151 : ledger0151.coveredSlot ranks0151 3=true :=
  by decide +kernel

private theorem names_4_0151 : ledger0151.coveredSlot ranks0151 4=true :=
  by decide +kernel

private theorem names_5_0151 : ledger0151.coveredSlot ranks0151 5=true :=
  by decide +kernel

private theorem names_6_0151 : ledger0151.coveredSlot ranks0151 6=true :=
  by decide +kernel

private theorem names_7_0151 : ledger0151.coveredSlot ranks0151 7=true :=
  by decide +kernel

private theorem checkedSlots0151 : ledger0151.slotChecks ranks0151=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0151.sortedSlot ranks0151 u && ledger0151.coveredSlot ranks0151 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0151,names_0_0151⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0151,names_1_0151⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0151,names_2_0151⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0151,names_3_0151⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0151,names_4_0151⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0151,names_5_0151⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0151,names_6_0151⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0151,names_7_0151⟩)

private theorem pair0_1_0151 : ledger0151.rawTestPair ranks0151 0 1=true :=
  by decide +kernel

private theorem pair0_2_0151 : ledger0151.rawTestPair ranks0151 0 2=true :=
  by decide +kernel

private theorem pair0_3_0151 : ledger0151.rawTestPair ranks0151 0 3=true :=
  by decide +kernel

private theorem pair0_4_0151 : ledger0151.rawTestPair ranks0151 0 4=true :=
  by decide +kernel

private theorem pair0_5_0151 : ledger0151.rawTestPair ranks0151 0 5=true :=
  by decide +kernel

private theorem pair0_6_0151 : ledger0151.rawTestPair ranks0151 0 6=true :=
  by decide +kernel

private theorem pair0_7_0151 : ledger0151.rawTestPair ranks0151 0 7=true :=
  by decide +kernel

private theorem pairs0_0151 : (List.finRange 8).all (ledger0151.rawTestPair ranks0151 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0151.rawTestPair ranks0151 0)
    (by decide +kernel) pair0_1_0151 pair0_2_0151 pair0_3_0151 pair0_4_0151 pair0_5_0151 pair0_6_0151 pair0_7_0151

private theorem pairs1_0151 : (List.finRange 8).all (ledger0151.rawTestPair ranks0151 1)=true :=
  by decide +kernel

private theorem pairs2_0151 : (List.finRange 8).all (ledger0151.rawTestPair ranks0151 2)=true :=
  by decide +kernel

private theorem pairs3_0151 : (List.finRange 8).all (ledger0151.rawTestPair ranks0151 3)=true :=
  by decide +kernel

private theorem pairs4_0151 : (List.finRange 8).all (ledger0151.rawTestPair ranks0151 4)=true :=
  by decide +kernel

private theorem pairs5_0151 : (List.finRange 8).all (ledger0151.rawTestPair ranks0151 5)=true :=
  by decide +kernel

private theorem pairs6_0151 : (List.finRange 8).all (ledger0151.rawTestPair ranks0151 6)=true :=
  by decide +kernel

private theorem pairs7_0151 : (List.finRange 8).all (ledger0151.rawTestPair ranks0151 7)=true :=
  by decide +kernel

private theorem tail_0_0151 : ledger0151.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0151 : ledger0151.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0151 : ledger0151.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0151 : ledger0151.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0151 : ledger0151.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0151 : ledger0151.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0151 : ledger0151.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0151 : ledger0151.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0151 : ledger0151.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0151 : ledger0151.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0151 : ledger0151.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0151 : ledger0151.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0151 : ledger0151.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0151 : ledger0151.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0151 : ledger0151.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0151 : ledger0151.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0151 : ledger0151.searchHeader ranks0151=true :=
  ledger0151.header_of_parts ranks0151 checkedSlots0151
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0151.rawTestPair ranks0151 u)) pairs0_0151 pairs1_0151 pairs2_0151 pairs3_0151 pairs4_0151 pairs5_0151 pairs6_0151 pairs7_0151)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0151.tailWindow) tail_0_0151 tail_1_0151 tail_2_0151 tail_3_0151 tail_4_0151 tail_5_0151 tail_6_0151 tail_7_0151 tail_8_0151 tail_9_0151 tail_10_0151 tail_11_0151 tail_12_0151 tail_13_0151 tail_14_0151 tail_15_0151)

private def state0151_0000 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(7,0,3),(5,0,4),(4,1,3),(6,1,4)],[0,2],1370456064⟩

private theorem verified0151_0000 : state0151_0000.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0001 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(7,0,3),(5,0,4)],[0,2,4,6],929808384⟩

private def saved0151_0001 : PriceSearch.Saved ledger0151 ranks0151 :=
  PriceSearch.Saved.insert state0151_0000 verified0151_0000 (
    PriceSearch.Saved.empty ledger0151 ranks0151)

private theorem verified0151_0001 : state0151_0001.Tested ledger0151 ranks0151 :=
  saved0151_0001.completes state0151_0001 (by decide +kernel)

private def state0151_0002 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(7,0,3),(5,0,10)],[0,2,4,6],874819584⟩

private theorem verified0151_0002 : state0151_0002.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0003 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(7,0,3),(5,0,8)],[0,2,4,6],873283584⟩

private theorem verified0151_0003 : state0151_0003.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0004 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(7,0,3),(5,0,9)],[0,2,4,6],870825984⟩

private theorem verified0151_0004 : state0151_0004.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0005 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,3)],[0,2,4,5,6],715481088⟩

private def saved0151_0005 : PriceSearch.Saved ledger0151 ranks0151 :=
  PriceSearch.Saved.insert state0151_0001 verified0151_0001 (
    PriceSearch.Saved.insert state0151_0002 verified0151_0002 (
    PriceSearch.Saved.insert state0151_0003 verified0151_0003 (
    PriceSearch.Saved.insert state0151_0004 verified0151_0004 (
    PriceSearch.Saved.empty ledger0151 ranks0151))))

private theorem verified0151_0005 : state0151_0005.Tested ledger0151 ranks0151 :=
  saved0151_0005.completes state0151_0005 (by decide +kernel)

private def state0151_0006 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,2),(7,0,10)],[0,2,4,5,6],654311424⟩

private theorem verified0151_0006 : state0151_0006.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0007 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,2)],[0,2,4,5,6],644972544⟩

private theorem verified0151_0007 : state0151_0007.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0008 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,9)],[0,2,4,5,6],650870784⟩

private theorem verified0151_0008 : state0151_0008.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0009 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,7)],[0,2,4,5,6],649150464⟩

private theorem verified0151_0009 : state0151_0009.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0010 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,6)],[0,2,4,5,6],648419328⟩

private theorem verified0151_0010 : state0151_0010.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0011 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(7,0,4)],[0,2,4,5,6],656683008⟩

private theorem verified0151_0011 : state0151_0011.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0012 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],492183552⟩

private def saved0151_0012 : PriceSearch.Saved ledger0151 ranks0151 :=
  PriceSearch.Saved.insert state0151_0005 verified0151_0005 (
    PriceSearch.Saved.insert state0151_0006 verified0151_0006 (
    PriceSearch.Saved.insert state0151_0007 verified0151_0007 (
    PriceSearch.Saved.insert state0151_0008 verified0151_0008 (
    PriceSearch.Saved.insert state0151_0009 verified0151_0009 (
    PriceSearch.Saved.insert state0151_0010 verified0151_0010 (
    PriceSearch.Saved.insert state0151_0011 verified0151_0011 (
    PriceSearch.Saved.empty ledger0151 ranks0151)))))))

private theorem verified0151_0012 : state0151_0012.Tested ledger0151 ranks0151 :=
  saved0151_0012.completes state0151_0012 (by decide +kernel)

private def state0151_0013 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],441243648⟩

private theorem verified0151_0013 : state0151_0013.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],440475648⟩

private theorem verified0151_0014 : state0151_0014.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0015 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],443209728⟩

private theorem verified0151_0015 : state0151_0015.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0016 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],441243648⟩

private theorem verified0151_0016 : state0151_0016.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0017 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],437010432⟩

private theorem verified0151_0017 : state0151_0017.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],437311488⟩

private theorem verified0151_0018 : state0151_0018.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],443209728⟩

private theorem verified0151_0019 : state0151_0019.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0020 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],261906432⟩

private def saved0151_0020 : PriceSearch.Saved ledger0151 ranks0151 :=
  PriceSearch.Saved.insert state0151_0012 verified0151_0012 (
    PriceSearch.Saved.insert state0151_0013 verified0151_0013 (
    PriceSearch.Saved.insert state0151_0014 verified0151_0014 (
    PriceSearch.Saved.insert state0151_0015 verified0151_0015 (
    PriceSearch.Saved.insert state0151_0016 verified0151_0016 (
    PriceSearch.Saved.insert state0151_0017 verified0151_0017 (
    PriceSearch.Saved.insert state0151_0018 verified0151_0018 (
    PriceSearch.Saved.insert state0151_0019 verified0151_0019 (
    PriceSearch.Saved.empty ledger0151 ranks0151))))))))

private theorem verified0151_0020 : state0151_0020.Tested ledger0151 ranks0151 :=
  saved0151_0020.completes state0151_0020 (by decide +kernel)

private def state0151_0021 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],203046912⟩

private theorem verified0151_0021 : state0151_0021.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0022 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],201326592⟩

private theorem verified0151_0022 : state0151_0022.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0023 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],197025792⟩

private theorem verified0151_0023 : state0151_0023.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0024 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],197025792⟩

private theorem verified0151_0024 : state0151_0024.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0025 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],211034112⟩

private theorem verified0151_0025 : state0151_0025.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],198008832⟩

private theorem verified0151_0026 : state0151_0026.Tested ledger0151 ranks0151 :=
  by decide +kernel

private def state0151_0027 : PriceSearch.SearchPosition := ledger0151.rootPosition

private def saved0151_0027 : PriceSearch.Saved ledger0151 ranks0151 :=
  PriceSearch.Saved.insert state0151_0020 verified0151_0020 (
    PriceSearch.Saved.insert state0151_0021 verified0151_0021 (
    PriceSearch.Saved.insert state0151_0022 verified0151_0022 (
    PriceSearch.Saved.insert state0151_0023 verified0151_0023 (
    PriceSearch.Saved.insert state0151_0024 verified0151_0024 (
    PriceSearch.Saved.insert state0151_0025 verified0151_0025 (
    PriceSearch.Saved.insert state0151_0026 verified0151_0026 (
    PriceSearch.Saved.empty ledger0151 ranks0151)))))))

private theorem verified0151_0027 : state0151_0027.Tested ledger0151 ranks0151 :=
  saved0151_0027.completes state0151_0027 (by decide +kernel)

theorem covered0151 : ledger0151.Certificate :=
  ledger0151.certificate_search ranks0151 checkedHeader0151 verified0151_0027

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0150_0000 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,4)],[0],1578074112⟩

theorem verified0150_0000 : state0150_0000.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0001 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,9)],[0],1539858432⟩

theorem verified0150_0001 : state0150_0001.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0002 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3),(6,1,8)],[0],1537769472⟩

theorem verified0150_0002 : state0150_0002.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0003 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,3)],[0,6],1390313472⟩

private def saved0150_0003 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0000 verified0150_0000 (
    PriceSearch.Saved.insert state0150_0001 verified0150_0001 (
    PriceSearch.Saved.insert state0150_0002 verified0150_0002 (
    PriceSearch.Saved.empty ledger0150 ranks0150)))

theorem verified0150_0003 : state0150_0003.Tested ledger0150 ranks0150 :=
  saved0150_0003.completes state0150_0003 (by decide +kernel)

def state0150_0004 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,9)],[0,6],1329057792⟩

theorem verified0150_0004 : state0150_0004.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0005 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,7)],[0,6],1327398912⟩

theorem verified0150_0005 : state0150_0005.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0006 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,6)],[0,6],1323958272⟩

theorem verified0150_0006 : state0150_0006.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0007 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4),(7,0,5)],[0,6],1321377792⟩

theorem verified0150_0007 : state0150_0007.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0008 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,9)],[0,6,7],1133309952⟩

theorem verified0150_0008 : state0150_0008.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0009 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,4)],[0,6,7],1172692992⟩

private def saved0150_0009 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0003 verified0150_0003 (
    PriceSearch.Saved.insert state0150_0004 verified0150_0004 (
    PriceSearch.Saved.insert state0150_0005 verified0150_0005 (
    PriceSearch.Saved.insert state0150_0006 verified0150_0006 (
    PriceSearch.Saved.insert state0150_0007 verified0150_0007 (
    PriceSearch.Saved.empty ledger0150 ranks0150)))))

theorem verified0150_0009 : state0150_0009.Tested ledger0150 ranks0150 :=
  saved0150_0009.completes state0150_0009 (by decide +kernel)

def state0150_0010 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,8)],[0,6,7],1128603648⟩

theorem verified0150_0010 : state0150_0010.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0011 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,5)],[0,6,7],1125285888⟩

theorem verified0150_0011 : state0150_0011.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0012 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,6)],[0,6,7],1130508288⟩

theorem verified0150_0012 : state0150_0012.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0013 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,7)],[0,6,7],1123995648⟩

theorem verified0150_0013 : state0150_0013.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0014 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,3)],[0,6,7],1123663872⟩

theorem verified0150_0014 : state0150_0014.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0015 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,1)],[0,6,7],1122336768⟩

theorem verified0150_0015 : state0150_0015.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0016 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,0,2)],[0,6,7],1105231872⟩

theorem verified0150_0016 : state0150_0016.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0017 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3),(5,2,4)],[0,6,7],1093558272⟩

theorem verified0150_0017 : state0150_0017.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0018 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9),(5,0,4)],[0,6,7],1133309952⟩

theorem verified0150_0018 : state0150_0018.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0019 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6),(6,1,4)],[0,5,7],1130668032⟩

theorem verified0150_0019 : state0150_0019.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0020 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7),(5,0,4)],[0,6,7],1128603648⟩

theorem verified0150_0020 : state0150_0020.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0021 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5),(6,1,4)],[0,5,7],1128087552⟩

theorem verified0150_0021 : state0150_0021.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0022 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],919560192⟩

private def saved0150_0022 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0018 verified0150_0018 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0022 : state0150_0022.Tested ledger0150 ranks0150 :=
  saved0150_0022.completes state0150_0022 (by decide +kernel)

def state0150_0023 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],974610432⟩

private def saved0150_0023 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0008 verified0150_0008 (
    PriceSearch.Saved.insert state0150_0009 verified0150_0009 (
    PriceSearch.Saved.insert state0150_0010 verified0150_0010 (
    PriceSearch.Saved.insert state0150_0011 verified0150_0011 (
    PriceSearch.Saved.insert state0150_0012 verified0150_0012 (
    PriceSearch.Saved.insert state0150_0013 verified0150_0013 (
    PriceSearch.Saved.insert state0150_0014 verified0150_0014 (
    PriceSearch.Saved.insert state0150_0015 verified0150_0015 (
    PriceSearch.Saved.insert state0150_0016 verified0150_0016 (
    PriceSearch.Saved.insert state0150_0017 verified0150_0017 (
    PriceSearch.Saved.empty ledger0150 ranks0150))))))))))

theorem verified0150_0023 : state0150_0023.Tested ledger0150 ranks0150 :=
  saved0150_0023.completes state0150_0023 (by decide +kernel)

def state0150_0024 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],911572992⟩

theorem verified0150_0024 : state0150_0024.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0025 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],909238272⟩

theorem verified0150_0025 : state0150_0025.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0026 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],909385728⟩

theorem verified0150_0026 : state0150_0026.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0027 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,4)],[0,5,6,7],910712832⟩

theorem verified0150_0027 : state0150_0027.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0028 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],916365312⟩

private def saved0150_0028 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0020 verified0150_0020 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0028 : state0150_0028.Tested ledger0150 ranks0150 :=
  saved0150_0028.completes state0150_0028 (by decide +kernel)

def state0150_0029 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,6)],[0,5,6,7],915505152⟩

private def saved0150_0029 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0019 verified0150_0019 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0029 : state0150_0029.Tested ledger0150 ranks0150 :=
  saved0150_0029.completes state0150_0029 (by decide +kernel)

def state0150_0030 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],910589952⟩

private def saved0150_0030 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0021 verified0150_0021 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0030 : state0150_0030.Tested ledger0150 ranks0150 :=
  saved0150_0030.completes state0150_0030 (by decide +kernel)

def state0150_0031 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,3)],[0,5,6,7],868380672⟩

theorem verified0150_0031 : state0150_0031.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0032 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,2,3)],[0,5,6,7],862789632⟩

theorem verified0150_0032 : state0150_0032.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0033 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,3)],[0,5,6,7],863649792⟩

theorem verified0150_0033 : state0150_0033.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0034 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,3)],[0,5,6,7],863404032⟩

theorem verified0150_0034 : state0150_0034.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0035 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,3)],[0,5,6,7],862789632⟩

theorem verified0150_0035 : state0150_0035.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0036 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,3)],[0,5,6,7],859348992⟩

theorem verified0150_0036 : state0150_0036.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0037 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,5,3)],[0,5,6,7],857382912⟩

theorem verified0150_0037 : state0150_0037.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0038 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,0,3)],[0,5,6,7],849641472⟩

theorem verified0150_0038 : state0150_0038.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0039 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,0)],[0,5,6,7],810528768⟩

theorem verified0150_0039 : state0150_0039.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0040 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,5)],[0,5,6,7],806903808⟩

theorem verified0150_0040 : state0150_0040.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0041 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,0,2),(2,1,2),(4,9,10)],[0,5,6,7],803960832⟩

theorem verified0150_0041 : state0150_0041.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0042 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,2)],[0,5,6,7],806535168⟩

theorem verified0150_0042 : state0150_0042.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0043 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,4,9)],[0,5,6,7],809029632⟩

theorem verified0150_0043 : state0150_0043.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0044 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,6)],[0,5,6,7],807739392⟩

theorem verified0150_0044 : state0150_0044.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0045 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,6)],[0,5,6,7],804630528⟩

theorem verified0150_0045 : state0150_0045.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0046 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,7)],[0,5,6,7],805337088⟩

theorem verified0150_0046 : state0150_0046.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0047 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,8,9)],[0,5,6,7],806019072⟩

theorem verified0150_0047 : state0150_0047.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0048 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,7,9)],[0,5,6,7],801902592⟩

theorem verified0150_0048 : state0150_0048.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0049 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,6,9)],[0,5,6,7],802639872⟩

theorem verified0150_0049 : state0150_0049.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0050 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,2)],[0,5,6,7],814891008⟩

theorem verified0150_0050 : state0150_0050.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0051 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,6)],[0,5,6,7],807456768⟩

theorem verified0150_0051 : state0150_0051.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0052 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,5)],[0,5,6,7],809730048⟩

theorem verified0150_0052 : state0150_0052.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0053 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,4,7)],[0,5,6,7],806903808⟩

theorem verified0150_0053 : state0150_0053.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0054 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,2,9)],[0,5,6,7],800980992⟩

theorem verified0150_0054 : state0150_0054.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0055 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,5)],[0,5,6,7],805281792⟩

theorem verified0150_0055 : state0150_0055.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0056 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,0)],[0,5,6,7],805773312⟩

theorem verified0150_0056 : state0150_0056.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0057 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,8,2)],[0,5,6,7],803807232⟩

theorem verified0150_0057 : state0150_0057.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0058 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,5)],[0,5,6,7],804630528⟩

theorem verified0150_0058 : state0150_0058.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0059 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,7,0)],[0,5,6,7],803807232⟩

theorem verified0150_0059 : state0150_0059.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0060 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,9,8)],[0,5,6,7],800913408⟩

theorem verified0150_0060 : state0150_0060.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0061 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,2),(4,5,9)],[0,5,6,7],800243712⟩

theorem verified0150_0061 : state0150_0061.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0062 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(2,1,2),(4,6,2)],[0,5,6,7],804790272⟩

theorem verified0150_0062 : state0150_0062.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0063 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(2,1,9),(4,1,3)],[0,5,6,7],895537152⟩

theorem verified0150_0063 : state0150_0063.Tested ledger0150 ranks0150 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0150_0064 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,6)],[0,4,5,6,7],674906112⟩

theorem verified0150_0064 : state0150_0064.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0065 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,2)],[0,4,5,6,7],744701952⟩

private def saved0150_0065 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0022 verified0150_0022 (
    PriceSearch.Saved.insert state0150_0023 verified0150_0023 (
    PriceSearch.Saved.insert state0150_0024 verified0150_0024 (
    PriceSearch.Saved.insert state0150_0025 verified0150_0025 (
    PriceSearch.Saved.insert state0150_0026 verified0150_0026 (
    PriceSearch.Saved.insert state0150_0027 verified0150_0027 (
    PriceSearch.Saved.insert state0150_0028 verified0150_0028 (
    PriceSearch.Saved.insert state0150_0029 verified0150_0029 (
    PriceSearch.Saved.insert state0150_0030 verified0150_0030 (
    PriceSearch.Saved.insert state0150_0031 verified0150_0031 (
    PriceSearch.Saved.insert state0150_0032 verified0150_0032 (
    PriceSearch.Saved.insert state0150_0033 verified0150_0033 (
    PriceSearch.Saved.insert state0150_0034 verified0150_0034 (
    PriceSearch.Saved.insert state0150_0035 verified0150_0035 (
    PriceSearch.Saved.insert state0150_0036 verified0150_0036 (
    PriceSearch.Saved.insert state0150_0037 verified0150_0037 (
    PriceSearch.Saved.insert state0150_0038 verified0150_0038 (
    PriceSearch.Saved.insert state0150_0039 verified0150_0039 (
    PriceSearch.Saved.insert state0150_0040 verified0150_0040 (
    PriceSearch.Saved.insert state0150_0041 verified0150_0041 (
    PriceSearch.Saved.insert state0150_0042 verified0150_0042 (
    PriceSearch.Saved.insert state0150_0043 verified0150_0043 (
    PriceSearch.Saved.insert state0150_0044 verified0150_0044 (
    PriceSearch.Saved.insert state0150_0045 verified0150_0045 (
    PriceSearch.Saved.insert state0150_0046 verified0150_0046 (
    PriceSearch.Saved.insert state0150_0047 verified0150_0047 (
    PriceSearch.Saved.insert state0150_0048 verified0150_0048 (
    PriceSearch.Saved.insert state0150_0049 verified0150_0049 (
    PriceSearch.Saved.insert state0150_0050 verified0150_0050 (
    PriceSearch.Saved.insert state0150_0051 verified0150_0051 (
    PriceSearch.Saved.insert state0150_0052 verified0150_0052 (
    PriceSearch.Saved.insert state0150_0053 verified0150_0053 (
    PriceSearch.Saved.insert state0150_0054 verified0150_0054 (
    PriceSearch.Saved.insert state0150_0055 verified0150_0055 (
    PriceSearch.Saved.insert state0150_0056 verified0150_0056 (
    PriceSearch.Saved.insert state0150_0057 verified0150_0057 (
    PriceSearch.Saved.insert state0150_0058 verified0150_0058 (
    PriceSearch.Saved.insert state0150_0059 verified0150_0059 (
    PriceSearch.Saved.insert state0150_0060 verified0150_0060 (
    PriceSearch.Saved.insert state0150_0061 verified0150_0061 (
    PriceSearch.Saved.insert state0150_0062 verified0150_0062 (
    PriceSearch.Saved.empty ledger0150 ranks0150)))))))))))))))))))))))))))))))))))))))))

theorem verified0150_0065 : state0150_0065.Tested ledger0150 ranks0150 :=
  saved0150_0065.completes state0150_0065 (by decide +kernel)

def state0150_0066 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,7)],[0,4,5,6,7],670236672⟩

theorem verified0150_0066 : state0150_0066.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0067 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,1,9)],[0,4,5,6,7],674045952⟩

private def saved0150_0067 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0063 verified0150_0063 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0067 : state0150_0067.Tested ledger0150 ranks0150 :=
  saved0150_0067.completes state0150_0067 (by decide +kernel)

def state0150_0068 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,8)],[0,4,5,6,7],670236672⟩

theorem verified0150_0068 : state0150_0068.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0069 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,3)],[0,4,5,6,7],674414592⟩

theorem verified0150_0069 : state0150_0069.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0070 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,4)],[0,4,5,6,7],674414592⟩

theorem verified0150_0070 : state0150_0070.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0071 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(2,9,2)],[0,4,5,6,7],638656512⟩

theorem verified0150_0071 : state0150_0071.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0072 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,5)],[0,4,5,6,7],657457152⟩

theorem verified0150_0072 : state0150_0072.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0073 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,1,0)],[0,4,5,6,7],649838592⟩

theorem verified0150_0073 : state0150_0073.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0074 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,4,2)],[0,4,5,6,7],634478592⟩

theorem verified0150_0074 : state0150_0074.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0075 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,6,2)],[0,4,5,6,7],634601472⟩

theorem verified0150_0075 : state0150_0075.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0076 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,8,2)],[0,4,5,6,7],632020992⟩

theorem verified0150_0076 : state0150_0076.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0077 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,3,2)],[0,4,5,6,7],634478592⟩

theorem verified0150_0077 : state0150_0077.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0078 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,7,2)],[0,4,5,6,7],632020992⟩

theorem verified0150_0078 : state0150_0078.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0079 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,0,2)],[0,4,5,6,7],625016832⟩

theorem verified0150_0079 : state0150_0079.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0080 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(2,5,2)],[0,4,5,6,7],624525312⟩

theorem verified0150_0080 : state0150_0080.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0081 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0,2,5,6,7],688914432⟩

theorem verified0150_0081 : state0150_0081.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0082 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,4)],[0,2,5,6,7],658440192⟩

theorem verified0150_0082 : state0150_0082.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0083 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(4,1,3)],[0,2,5,6,7],680927232⟩

theorem verified0150_0083 : state0150_0083.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0084 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(4,1,7)],[0,2,5,6,7],630423552⟩

theorem verified0150_0084 : state0150_0084.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0085 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(4,1,3)],[0,2,5,6,7],673062912⟩

theorem verified0150_0085 : state0150_0085.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0086 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(4,1,3),(5,0,4)],[0,2,6,7],901128192⟩

theorem verified0150_0086 : state0150_0086.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0087 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,3)],[0,2,5,6,7],685228032⟩

private def saved0150_0087 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0086 verified0150_0086 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0087 : state0150_0087.Tested ledger0150 ranks0150 :=
  saved0150_0087.completes state0150_0087 (by decide +kernel)

def state0150_0088 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,7)],[0,2,5,6,7],628518912⟩

theorem verified0150_0088 : state0150_0088.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0089 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,6)],[0,2,5,6,7],627597312⟩

theorem verified0150_0089 : state0150_0089.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0090 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,5)],[0,2,5,6,7],625078272⟩

theorem verified0150_0090 : state0150_0090.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0091 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,0)],[0,2,5,6,7],625324032⟩

theorem verified0150_0091 : state0150_0091.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0092 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(4,1,3),(5,0,4)],[0,2,6,7],898424832⟩

theorem verified0150_0092 : state0150_0092.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0093 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(4,1,3)],[0,2,5,6,7],684736512⟩

private def saved0150_0093 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0092 verified0150_0092 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0093 : state0150_0093.Tested ledger0150 ranks0150 :=
  saved0150_0093.completes state0150_0093 (by decide +kernel)

def state0150_0094 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(4,1,0)],[0,2,5,6,7],625754112⟩

theorem verified0150_0094 : state0150_0094.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0095 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(4,1,3)],[0,2,5,6,7],681910272⟩

theorem verified0150_0095 : state0150_0095.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0096 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,7),(4,1,9)],[0,2,5,6,7],629747712⟩

theorem verified0150_0096 : state0150_0096.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0097 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,3)],[0,2,5,6,7],680435712⟩

theorem verified0150_0097 : state0150_0097.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0098 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,7)],[0,2,5,6,7],624525312⟩

theorem verified0150_0098 : state0150_0098.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0099 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,5)],[0,2,5,6,7],620740608⟩

theorem verified0150_0099 : state0150_0099.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0100 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(5,0,4)],[0,2,4,6,7],669007872⟩

theorem verified0150_0100 : state0150_0100.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0101 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],454582272⟩

private def saved0150_0101 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0095 verified0150_0095 (
    PriceSearch.Saved.insert state0150_0096 verified0150_0096 (
    PriceSearch.Saved.empty ledger0150 ranks0150))

theorem verified0150_0101 : state0150_0101.Tested ledger0150 ranks0150 :=
  saved0150_0101.completes state0150_0101 (by decide +kernel)

def state0150_0102 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],457900032⟩

private def saved0150_0102 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0081 verified0150_0081 (
    PriceSearch.Saved.insert state0150_0082 verified0150_0082 (
    PriceSearch.Saved.empty ledger0150 ranks0150))

theorem verified0150_0102 : state0150_0102.Tested ledger0150 ranks0150 :=
  saved0150_0102.completes state0150_0102 (by decide +kernel)

def state0150_0103 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],458760192⟩

private def saved0150_0103 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0083 verified0150_0083 (
    PriceSearch.Saved.insert state0150_0084 verified0150_0084 (
    PriceSearch.Saved.empty ledger0150 ranks0150))

theorem verified0150_0103 : state0150_0103.Tested ledger0150 ranks0150 :=
  saved0150_0103.completes state0150_0103 (by decide +kernel)

def state0150_0104 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],458760192⟩

private def saved0150_0104 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0085 verified0150_0085 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0104 : state0150_0104.Tested ledger0150 ranks0150 :=
  saved0150_0104.completes state0150_0104 (by decide +kernel)

def state0150_0105 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],456916992⟩

private def saved0150_0105 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0093 verified0150_0093 (
    PriceSearch.Saved.insert state0150_0094 verified0150_0094 (
    PriceSearch.Saved.empty ledger0150 ranks0150))

theorem verified0150_0105 : state0150_0105.Tested ledger0150 ranks0150 :=
  saved0150_0105.completes state0150_0105 (by decide +kernel)

def state0150_0106 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],458637312⟩

private def saved0150_0106 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0087 verified0150_0087 (
    PriceSearch.Saved.insert state0150_0088 verified0150_0088 (
    PriceSearch.Saved.insert state0150_0089 verified0150_0089 (
    PriceSearch.Saved.insert state0150_0090 verified0150_0090 (
    PriceSearch.Saved.insert state0150_0091 verified0150_0091 (
    PriceSearch.Saved.empty ledger0150 ranks0150)))))

theorem verified0150_0106 : state0150_0106.Tested ledger0150 ranks0150 :=
  saved0150_0106.completes state0150_0106 (by decide +kernel)

def state0150_0107 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],454582272⟩

private def saved0150_0107 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0097 verified0150_0097 (
    PriceSearch.Saved.insert state0150_0098 verified0150_0098 (
    PriceSearch.Saved.insert state0150_0099 verified0150_0099 (
    PriceSearch.Saved.empty ledger0150 ranks0150)))

theorem verified0150_0107 : state0150_0107.Tested ledger0150 ranks0150 :=
  saved0150_0107.completes state0150_0107 (by decide +kernel)

def state0150_0108 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],444628992⟩

private def saved0150_0108 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0100 verified0150_0100 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0108 : state0150_0108.Tested ledger0150 ranks0150 :=
  saved0150_0108.completes state0150_0108 (by decide +kernel)

def state0150_0109 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],509263872⟩

private def saved0150_0109 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0064 verified0150_0064 (
    PriceSearch.Saved.insert state0150_0065 verified0150_0065 (
    PriceSearch.Saved.insert state0150_0066 verified0150_0066 (
    PriceSearch.Saved.insert state0150_0067 verified0150_0067 (
    PriceSearch.Saved.insert state0150_0068 verified0150_0068 (
    PriceSearch.Saved.insert state0150_0069 verified0150_0069 (
    PriceSearch.Saved.insert state0150_0070 verified0150_0070 (
    PriceSearch.Saved.insert state0150_0071 verified0150_0071 (
    PriceSearch.Saved.insert state0150_0072 verified0150_0072 (
    PriceSearch.Saved.insert state0150_0073 verified0150_0073 (
    PriceSearch.Saved.insert state0150_0074 verified0150_0074 (
    PriceSearch.Saved.insert state0150_0075 verified0150_0075 (
    PriceSearch.Saved.insert state0150_0076 verified0150_0076 (
    PriceSearch.Saved.insert state0150_0077 verified0150_0077 (
    PriceSearch.Saved.insert state0150_0078 verified0150_0078 (
    PriceSearch.Saved.insert state0150_0079 verified0150_0079 (
    PriceSearch.Saved.insert state0150_0080 verified0150_0080 (
    PriceSearch.Saved.empty ledger0150 ranks0150)))))))))))))))))

theorem verified0150_0109 : state0150_0109.Tested ledger0150 ranks0150 :=
  saved0150_0109.completes state0150_0109 (by decide +kernel)

def state0150_0110 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],400637952⟩

theorem verified0150_0110 : state0150_0110.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0111 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],396705792⟩

theorem verified0150_0111 : state0150_0111.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0112 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],395722752⟩

theorem verified0150_0112 : state0150_0112.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0113 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],394248192⟩

theorem verified0150_0113 : state0150_0113.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0114 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],394248192⟩

theorem verified0150_0114 : state0150_0114.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0115 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],396705792⟩

theorem verified0150_0115 : state0150_0115.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0116 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],379994112⟩

theorem verified0150_0116 : state0150_0116.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0117 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],387366912⟩

theorem verified0150_0117 : state0150_0117.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0118 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,10)],[0,2,4,5,6,7],342577152⟩

theorem verified0150_0118 : state0150_0118.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0119 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,6)],[0,2,4,5,6,7],346939392⟩

theorem verified0150_0119 : state0150_0119.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0120 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0,2,4,5,6,7],346017792⟩

theorem verified0150_0120 : state0150_0120.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0121 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,8)],[0,2,4,5,6,7],346017792⟩

theorem verified0150_0121 : state0150_0121.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0122 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,3)],[0,2,4,5,6,7],346939392⟩

theorem verified0150_0122 : state0150_0122.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0123 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0,2,4,5,6,7],343805952⟩

theorem verified0150_0123 : state0150_0123.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0124 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0,2,4,5,6,7],343805952⟩

theorem verified0150_0124 : state0150_0124.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0125 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,9)],[0,2,4,5,6,7],343007232⟩

theorem verified0150_0125 : state0150_0125.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0126 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,9)],[0,2,4,5,6,7],341348352⟩

theorem verified0150_0126 : state0150_0126.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0127 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,9)],[0,2,4,5,6,7],341348352⟩

theorem verified0150_0127 : state0150_0127.Tested ledger0150 ranks0150 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0150_0128 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],339136512⟩

theorem verified0150_0128 : state0150_0128.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0129 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,9)],[0,2,4,5,6,7],339136512⟩

theorem verified0150_0129 : state0150_0129.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0130 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,9)],[0,2,4,5,6,7],338214912⟩

theorem verified0150_0130 : state0150_0130.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0131 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,1)],[0,2,4,5,6,7],363528192⟩

theorem verified0150_0131 : state0150_0131.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0132 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,6)],[0,2,4,5,6,7],346324992⟩

theorem verified0150_0132 : state0150_0132.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0133 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,6)],[0,2,4,5,6,7],346324992⟩

theorem verified0150_0133 : state0150_0133.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0134 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,4)],[0,2,4,5,6,7],346939392⟩

theorem verified0150_0134 : state0150_0134.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0135 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,7)],[0,2,4,5,6,7],343498752⟩

theorem verified0150_0135 : state0150_0135.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0136 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,8)],[0,2,4,5,6,7],343498752⟩

theorem verified0150_0136 : state0150_0136.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0137 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,5)],[0,2,4,5,6,7],342147072⟩

theorem verified0150_0137 : state0150_0137.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0138 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,3)],[0,2,4,5,6,7],340058112⟩

theorem verified0150_0138 : state0150_0138.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0139 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,4)],[0,2,4,5,6,7],340058112⟩

theorem verified0150_0139 : state0150_0139.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0140 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,3)],[0,2,4,5,6,7],339935232⟩

theorem verified0150_0140 : state0150_0140.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0141 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,4)],[0,2,4,5,6,7],339935232⟩

theorem verified0150_0141 : state0150_0141.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0142 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,3)],[0,2,4,5,6,7],339075072⟩

theorem verified0150_0142 : state0150_0142.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0143 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,4)],[0,2,4,5,6,7],339075072⟩

theorem verified0150_0143 : state0150_0143.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0144 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,1)],[0,2,4,5,6,7],361193472⟩

theorem verified0150_0144 : state0150_0144.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0145 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,1)],[0,2,4,5,6,7],361193472⟩

theorem verified0150_0145 : state0150_0145.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0146 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,1)],[0,2,4,5,6,7],353943552⟩

theorem verified0150_0146 : state0150_0146.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0147 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,1)],[0,2,4,5,6,7],352591872⟩

theorem verified0150_0147 : state0150_0147.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0148 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,1)],[0,2,4,5,6,7],352591872⟩

theorem verified0150_0148 : state0150_0148.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0149 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,6)],[0,2,4,5,6,7],339443712⟩

theorem verified0150_0149 : state0150_0149.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0150 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,3)],[0,1,2,5,6,7],420298752⟩

theorem verified0150_0150 : state0150_0150.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0151 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(5,0,4)],[0,1,2,4,6,7],409485312⟩

theorem verified0150_0151 : state0150_0151.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0152 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],274808832⟩

private def saved0150_0152 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0101 verified0150_0101 (
    PriceSearch.Saved.insert state0150_0102 verified0150_0102 (
    PriceSearch.Saved.insert state0150_0103 verified0150_0103 (
    PriceSearch.Saved.insert state0150_0104 verified0150_0104 (
    PriceSearch.Saved.insert state0150_0105 verified0150_0105 (
    PriceSearch.Saved.insert state0150_0106 verified0150_0106 (
    PriceSearch.Saved.insert state0150_0107 verified0150_0107 (
    PriceSearch.Saved.insert state0150_0108 verified0150_0108 (
    PriceSearch.Saved.insert state0150_0109 verified0150_0109 (
    PriceSearch.Saved.insert state0150_0110 verified0150_0110 (
    PriceSearch.Saved.insert state0150_0111 verified0150_0111 (
    PriceSearch.Saved.insert state0150_0112 verified0150_0112 (
    PriceSearch.Saved.insert state0150_0113 verified0150_0113 (
    PriceSearch.Saved.insert state0150_0114 verified0150_0114 (
    PriceSearch.Saved.insert state0150_0115 verified0150_0115 (
    PriceSearch.Saved.insert state0150_0116 verified0150_0116 (
    PriceSearch.Saved.insert state0150_0117 verified0150_0117 (
    PriceSearch.Saved.insert state0150_0118 verified0150_0118 (
    PriceSearch.Saved.insert state0150_0119 verified0150_0119 (
    PriceSearch.Saved.insert state0150_0120 verified0150_0120 (
    PriceSearch.Saved.insert state0150_0121 verified0150_0121 (
    PriceSearch.Saved.insert state0150_0122 verified0150_0122 (
    PriceSearch.Saved.insert state0150_0123 verified0150_0123 (
    PriceSearch.Saved.insert state0150_0124 verified0150_0124 (
    PriceSearch.Saved.insert state0150_0125 verified0150_0125 (
    PriceSearch.Saved.insert state0150_0126 verified0150_0126 (
    PriceSearch.Saved.insert state0150_0127 verified0150_0127 (
    PriceSearch.Saved.insert state0150_0128 verified0150_0128 (
    PriceSearch.Saved.insert state0150_0129 verified0150_0129 (
    PriceSearch.Saved.insert state0150_0130 verified0150_0130 (
    PriceSearch.Saved.insert state0150_0131 verified0150_0131 (
    PriceSearch.Saved.insert state0150_0132 verified0150_0132 (
    PriceSearch.Saved.insert state0150_0133 verified0150_0133 (
    PriceSearch.Saved.insert state0150_0134 verified0150_0134 (
    PriceSearch.Saved.insert state0150_0135 verified0150_0135 (
    PriceSearch.Saved.insert state0150_0136 verified0150_0136 (
    PriceSearch.Saved.insert state0150_0137 verified0150_0137 (
    PriceSearch.Saved.insert state0150_0138 verified0150_0138 (
    PriceSearch.Saved.insert state0150_0139 verified0150_0139 (
    PriceSearch.Saved.insert state0150_0140 verified0150_0140 (
    PriceSearch.Saved.insert state0150_0141 verified0150_0141 (
    PriceSearch.Saved.insert state0150_0142 verified0150_0142 (
    PriceSearch.Saved.insert state0150_0143 verified0150_0143 (
    PriceSearch.Saved.insert state0150_0144 verified0150_0144 (
    PriceSearch.Saved.insert state0150_0145 verified0150_0145 (
    PriceSearch.Saved.insert state0150_0146 verified0150_0146 (
    PriceSearch.Saved.insert state0150_0147 verified0150_0147 (
    PriceSearch.Saved.insert state0150_0148 verified0150_0148 (
    PriceSearch.Saved.insert state0150_0149 verified0150_0149 (
    PriceSearch.Saved.empty ledger0150 ranks0150)))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0150_0152 : state0150_0152.Tested ledger0150 ranks0150 :=
  saved0150_0152.completes state0150_0152 (by decide +kernel)

def state0150_0153 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],197394432⟩

theorem verified0150_0153 : state0150_0153.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0154 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],205012992⟩

theorem verified0150_0154 : state0150_0154.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0155 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],198623232⟩

theorem verified0150_0155 : state0150_0155.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0156 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],190513152⟩

theorem verified0150_0156 : state0150_0156.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0157 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],190513152⟩

theorem verified0150_0157 : state0150_0157.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0158 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],184369152⟩

theorem verified0150_0158 : state0150_0158.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0159 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],198623232⟩

private def saved0150_0159 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0150 verified0150_0150 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0159 : state0150_0159.Tested ledger0150 ranks0150 :=
  saved0150_0159.completes state0150_0159 (by decide +kernel)

def state0150_0160 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],160530432⟩

theorem verified0150_0160 : state0150_0160.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0161 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],194076672⟩

private def saved0150_0161 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0151 verified0150_0151 (
    PriceSearch.Saved.empty ledger0150 ranks0150)

theorem verified0150_0161 : state0150_0161.Tested ledger0150 ranks0150 :=
  saved0150_0161.completes state0150_0161 (by decide +kernel)

def state0150_0162 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,1)],[0,1,2,4,5,6,7],160038912⟩

theorem verified0150_0162 : state0150_0162.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0163 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,1)],[0,1,2,4,5,6,7],160038912⟩

theorem verified0150_0163 : state0150_0163.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0164 : PriceSearch.SearchPosition := ⟨7,9,[(3,2,1)],[0,1,2,4,5,6,7],159793152⟩

theorem verified0150_0164 : state0150_0164.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0165 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,1)],[0,1,2,4,5,6,7],151683072⟩

theorem verified0150_0165 : state0150_0165.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0166 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],150945792⟩

theorem verified0150_0166 : state0150_0166.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0167 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,1)],[0,1,2,4,5,6,7],150945792⟩

theorem verified0150_0167 : state0150_0167.Tested ledger0150 ranks0150 :=
  by decide +kernel

def state0150_0168 : PriceSearch.SearchPosition := ledger0150.rootPosition

private def saved0150_0168 : PriceSearch.Saved ledger0150 ranks0150 :=
  PriceSearch.Saved.insert state0150_0152 verified0150_0152 (
    PriceSearch.Saved.insert state0150_0153 verified0150_0153 (
    PriceSearch.Saved.insert state0150_0154 verified0150_0154 (
    PriceSearch.Saved.insert state0150_0155 verified0150_0155 (
    PriceSearch.Saved.insert state0150_0156 verified0150_0156 (
    PriceSearch.Saved.insert state0150_0157 verified0150_0157 (
    PriceSearch.Saved.insert state0150_0158 verified0150_0158 (
    PriceSearch.Saved.insert state0150_0159 verified0150_0159 (
    PriceSearch.Saved.insert state0150_0160 verified0150_0160 (
    PriceSearch.Saved.insert state0150_0161 verified0150_0161 (
    PriceSearch.Saved.insert state0150_0162 verified0150_0162 (
    PriceSearch.Saved.insert state0150_0163 verified0150_0163 (
    PriceSearch.Saved.insert state0150_0164 verified0150_0164 (
    PriceSearch.Saved.insert state0150_0165 verified0150_0165 (
    PriceSearch.Saved.insert state0150_0166 verified0150_0166 (
    PriceSearch.Saved.insert state0150_0167 verified0150_0167 (
    PriceSearch.Saved.empty ledger0150 ranks0150))))))))))))))))

theorem verified0150_0168 : state0150_0168.Tested ledger0150 ranks0150 :=
  saved0150_0168.completes state0150_0168 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0150 : ledger0150.sortedSlot ranks0150 0=true :=
  by decide +kernel

private theorem ordered_1_0150 : ledger0150.sortedSlot ranks0150 1=true :=
  by decide +kernel

private theorem ordered_2_0150 : ledger0150.sortedSlot ranks0150 2=true :=
  by decide +kernel

private theorem ordered_3_0150 : ledger0150.sortedSlot ranks0150 3=true :=
  by decide +kernel

private theorem ordered_4_0150 : ledger0150.sortedSlot ranks0150 4=true :=
  by decide +kernel

private theorem ordered_5_0150 : ledger0150.sortedSlot ranks0150 5=true :=
  by decide +kernel

private theorem ordered_6_0150 : ledger0150.sortedSlot ranks0150 6=true :=
  by decide +kernel

private theorem ordered_7_0150 : ledger0150.sortedSlot ranks0150 7=true :=
  by decide +kernel

private theorem names_0_0150 : ledger0150.coveredSlot ranks0150 0=true :=
  by decide +kernel

private theorem names_1_0150 : ledger0150.coveredSlot ranks0150 1=true :=
  by decide +kernel

private theorem names_2_0150 : ledger0150.coveredSlot ranks0150 2=true :=
  by decide +kernel

private theorem names_3_0150 : ledger0150.coveredSlot ranks0150 3=true :=
  by decide +kernel

private theorem names_4_0150 : ledger0150.coveredSlot ranks0150 4=true :=
  by decide +kernel

private theorem names_5_0150 : ledger0150.coveredSlot ranks0150 5=true :=
  by decide +kernel

private theorem names_6_0150 : ledger0150.coveredSlot ranks0150 6=true :=
  by decide +kernel

private theorem names_7_0150 : ledger0150.coveredSlot ranks0150 7=true :=
  by decide +kernel

private theorem checkedSlots0150 : ledger0150.slotChecks ranks0150=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0150.sortedSlot ranks0150 u && ledger0150.coveredSlot ranks0150 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0150,names_0_0150⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0150,names_1_0150⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0150,names_2_0150⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0150,names_3_0150⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0150,names_4_0150⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0150,names_5_0150⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0150,names_6_0150⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0150,names_7_0150⟩)

private theorem pair0_1_0150 : ledger0150.rawTestPair ranks0150 0 1=true :=
  by decide +kernel

private theorem pair0_2_0150 : ledger0150.rawTestPair ranks0150 0 2=true :=
  by decide +kernel

private theorem pair0_3_0150 : ledger0150.rawTestPair ranks0150 0 3=true :=
  by decide +kernel

private theorem pair0_4_0150 : ledger0150.rawTestPair ranks0150 0 4=true :=
  by decide +kernel

private theorem pair0_5_0150 : ledger0150.rawTestPair ranks0150 0 5=true :=
  by decide +kernel

private theorem pair0_6_0150 : ledger0150.rawTestPair ranks0150 0 6=true :=
  by decide +kernel

private theorem pair0_7_0150 : ledger0150.rawTestPair ranks0150 0 7=true :=
  by decide +kernel

private theorem pairs0_0150 : (List.finRange 8).all (ledger0150.rawTestPair ranks0150 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0150.rawTestPair ranks0150 0)
    (by decide +kernel) pair0_1_0150 pair0_2_0150 pair0_3_0150 pair0_4_0150 pair0_5_0150 pair0_6_0150 pair0_7_0150

private theorem pairs1_0150 : (List.finRange 8).all (ledger0150.rawTestPair ranks0150 1)=true :=
  by decide +kernel

private theorem pairs2_0150 : (List.finRange 8).all (ledger0150.rawTestPair ranks0150 2)=true :=
  by decide +kernel

private theorem pairs3_0150 : (List.finRange 8).all (ledger0150.rawTestPair ranks0150 3)=true :=
  by decide +kernel

private theorem pairs4_0150 : (List.finRange 8).all (ledger0150.rawTestPair ranks0150 4)=true :=
  by decide +kernel

private theorem pairs5_0150 : (List.finRange 8).all (ledger0150.rawTestPair ranks0150 5)=true :=
  by decide +kernel

private theorem pairs6_0150 : (List.finRange 8).all (ledger0150.rawTestPair ranks0150 6)=true :=
  by decide +kernel

private theorem pairs7_0150 : (List.finRange 8).all (ledger0150.rawTestPair ranks0150 7)=true :=
  by decide +kernel

private theorem tail_0_0150 : ledger0150.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0150 : ledger0150.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0150 : ledger0150.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0150 : ledger0150.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0150 : ledger0150.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0150 : ledger0150.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0150 : ledger0150.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0150 : ledger0150.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0150 : ledger0150.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0150 : ledger0150.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0150 : ledger0150.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0150 : ledger0150.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0150 : ledger0150.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0150 : ledger0150.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0150 : ledger0150.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0150 : ledger0150.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0150 : ledger0150.searchHeader ranks0150=true :=
  ledger0150.header_of_parts ranks0150 checkedSlots0150
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0150.rawTestPair ranks0150 u)) pairs0_0150 pairs1_0150 pairs2_0150 pairs3_0150 pairs4_0150 pairs5_0150 pairs6_0150 pairs7_0150)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0150.tailWindow) tail_0_0150 tail_1_0150 tail_2_0150 tail_3_0150 tail_4_0150 tail_5_0150 tail_6_0150 tail_7_0150 tail_8_0150 tail_9_0150 tail_10_0150 tail_11_0150 tail_12_0150 tail_13_0150 tail_14_0150 tail_15_0150)

theorem covered0150 : ledger0150.Certificate :=
  ledger0150.certificate_search ranks0150 checkedHeader0150 Subtrees.verified0150_0168

end Levine.BookPair.PriceChecks
