import Levine.BookPairPriceData.Part031
import Levine.BookPairPriceData.Part032
import Levine.BookPairPriceData.Part035
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part031
import Levine.BookPairPriceRankData.Part032
import Levine.BookPairPriceRankData.Part035
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0233_0000 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,2),(7,0,3)],[0],1585446912⟩

theorem verified0233_0000 : state0233_0000.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0001 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,2),(7,0,9)],[0],1544159232⟩

theorem verified0233_0001 : state0233_0001.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0002 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,2),(7,0,5)],[0],1542193152⟩

theorem verified0233_0002 : state0233_0002.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0003 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,2),(7,0,8)],[0],1542193152⟩

theorem verified0233_0003 : state0233_0003.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0004 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,2)],[0,7],1392771072⟩

private def saved0233_0004 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0000 verified0233_0000 (
    PriceSearch.Saved.insert state0233_0001 verified0233_0001 (
    PriceSearch.Saved.insert state0233_0002 verified0233_0002 (
    PriceSearch.Saved.insert state0233_0003 verified0233_0003 (
    PriceSearch.Saved.empty ledger0233 ranks0233))))

theorem verified0233_0004 : state0233_0004.Tested ledger0233 ranks0233 :=
  saved0233_0004.completes state0233_0004 (by decide +kernel)

def state0233_0005 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,9)],[0,7],1333788672⟩

theorem verified0233_0005 : state0233_0005.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0006 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,5)],[0,7],1333788672⟩

theorem verified0233_0006 : state0233_0006.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0007 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,8)],[0,7],1333788672⟩

theorem verified0233_0007 : state0233_0007.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0008 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,6)],[0,7],1320026112⟩

theorem verified0233_0008 : state0233_0008.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0009 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4),(2,1,7)],[0,7],1325924352⟩

theorem verified0233_0009 : state0233_0009.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0010 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,4)],[0,2,7],1174536192⟩

private def saved0233_0010 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0004 verified0233_0004 (
    PriceSearch.Saved.insert state0233_0005 verified0233_0005 (
    PriceSearch.Saved.insert state0233_0006 verified0233_0006 (
    PriceSearch.Saved.insert state0233_0007 verified0233_0007 (
    PriceSearch.Saved.insert state0233_0008 verified0233_0008 (
    PriceSearch.Saved.insert state0233_0009 verified0233_0009 (
    PriceSearch.Saved.empty ledger0233 ranks0233))))))

theorem verified0233_0010 : state0233_0010.Tested ledger0233 ranks0233 :=
  saved0233_0010.completes state0233_0010 (by decide +kernel)

def state0233_0011 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,9)],[0,2,7],1106706432⟩

theorem verified0233_0011 : state0233_0011.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0012 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,6)],[0,2,7],1109655552⟩

theorem verified0233_0012 : state0233_0012.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0013 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,5)],[0,2,7],1106706432⟩

theorem verified0233_0013 : state0233_0013.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0014 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,8)],[0,2,7],1106706432⟩

theorem verified0233_0014 : state0233_0014.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0015 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,7)],[0,2,7],1103757312⟩

theorem verified0233_0015 : state0233_0015.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0016 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,3)],[0,2,7],1099825152⟩

theorem verified0233_0016 : state0233_0016.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0017 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4),(6,1,2)],[0,2,7],1088028672⟩

theorem verified0233_0017 : state0233_0017.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0018 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,9),(6,1,4)],[0,2,7],1104740352⟩

theorem verified0233_0018 : state0233_0018.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0019 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,4)],[0,2,6,7],940572672⟩

private def saved0233_0019 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0010 verified0233_0010 (
    PriceSearch.Saved.insert state0233_0011 verified0233_0011 (
    PriceSearch.Saved.insert state0233_0012 verified0233_0012 (
    PriceSearch.Saved.insert state0233_0013 verified0233_0013 (
    PriceSearch.Saved.insert state0233_0014 verified0233_0014 (
    PriceSearch.Saved.insert state0233_0015 verified0233_0015 (
    PriceSearch.Saved.insert state0233_0016 verified0233_0016 (
    PriceSearch.Saved.insert state0233_0017 verified0233_0017 (
    PriceSearch.Saved.empty ledger0233 ranks0233))))))))

theorem verified0233_0019 : state0233_0019.Tested ledger0233 ranks0233 :=
  saved0233_0019.completes state0233_0019 (by decide +kernel)

def state0233_0020 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,5)],[0,2,6,7],893386752⟩

theorem verified0233_0020 : state0233_0020.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0021 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,8)],[0,2,6,7],893386752⟩

theorem verified0233_0021 : state0233_0021.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0022 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,6)],[0,2,6,7],893386752⟩

theorem verified0233_0022 : state0233_0022.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0023 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,0,9)],[0,2,6,7],897318912⟩

private def saved0233_0023 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0018 verified0233_0018 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0023 : state0233_0023.Tested ledger0233 ranks0233 :=
  saved0233_0023.completes state0233_0023 (by decide +kernel)

def state0233_0024 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,7)],[0,2,6,7],891420672⟩

theorem verified0233_0024 : state0233_0024.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0025 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,3)],[0,2,6,7],887488512⟩

theorem verified0233_0025 : state0233_0025.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0026 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,2)],[0,2,6,7],867827712⟩

theorem verified0233_0026 : state0233_0026.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0027 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,0,1)],[0,2,6,7],885522432⟩

theorem verified0233_0027 : state0233_0027.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0028 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,3),(5,9,4)],[0,2,6,7],848166912⟩

theorem verified0233_0028 : state0233_0028.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0029 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,3),(5,5,4)],[0,2,6,7],846200832⟩

theorem verified0233_0029 : state0233_0029.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0030 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,7),(5,0,4)],[0,2,6,7],893386752⟩

theorem verified0233_0030 : state0233_0030.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0031 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,5),(2,1,2),(5,0,4)],[0,6,7],1131282432⟩

theorem verified0233_0031 : state0233_0031.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0032 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,5),(2,1,2)],[0,5,6,7],913047552⟩

private def saved0233_0032 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0031 verified0233_0031 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0032 : state0233_0032.Tested ledger0233 ranks0233 :=
  saved0233_0032.completes state0233_0032 (by decide +kernel)

def state0233_0033 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(4,1,8),(2,1,2),(5,0,4)],[0,6,7],1131282432⟩

theorem verified0233_0033 : state0233_0033.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0034 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,8),(2,1,2)],[0,5,6,7],913047552⟩

private def saved0233_0034 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0033 verified0233_0033 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0034 : state0233_0034.Tested ledger0233 ranks0233 :=
  saved0233_0034.completes state0233_0034 (by decide +kernel)

def state0233_0035 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(1,0,2),(4,1,9),(2,1,2),(6,1,4),(5,0,4)],[0,7],1363279872⟩

theorem verified0233_0035 : state0233_0035.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0036 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,2),(4,1,9),(2,1,2)],[0,5,6,7],915013632⟩

private def saved0233_0036 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0035 verified0233_0035 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0036 : state0233_0036.Tested ledger0233 ranks0233 :=
  saved0233_0036.completes state0233_0036 (by decide +kernel)

def state0233_0037 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(4,1,6),(5,0,4)],[0,2,6,7],891420672⟩

theorem verified0233_0037 : state0233_0037.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0038 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],734134272⟩

private def saved0233_0038 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0019 verified0233_0019 (
    PriceSearch.Saved.insert state0233_0020 verified0233_0020 (
    PriceSearch.Saved.insert state0233_0021 verified0233_0021 (
    PriceSearch.Saved.insert state0233_0022 verified0233_0022 (
    PriceSearch.Saved.insert state0233_0023 verified0233_0023 (
    PriceSearch.Saved.insert state0233_0024 verified0233_0024 (
    PriceSearch.Saved.insert state0233_0025 verified0233_0025 (
    PriceSearch.Saved.insert state0233_0026 verified0233_0026 (
    PriceSearch.Saved.insert state0233_0027 verified0233_0027 (
    PriceSearch.Saved.insert state0233_0028 verified0233_0028 (
    PriceSearch.Saved.insert state0233_0029 verified0233_0029 (
    PriceSearch.Saved.empty ledger0233 ranks0233)))))))))))

theorem verified0233_0038 : state0233_0038.Tested ledger0233 ranks0233 :=
  saved0233_0038.completes state0233_0038 (by decide +kernel)

def state0233_0039 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,1,9)],[0,2,5,6,7],677117952⟩

private def saved0233_0039 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0036 verified0233_0036 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0039 : state0233_0039.Tested ledger0233 ranks0233 :=
  saved0233_0039.completes state0233_0039 (by decide +kernel)

def state0233_0040 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,4)],[0,2,5,6,7],669253632⟩

theorem verified0233_0040 : state0233_0040.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0041 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,0)],[0,2,5,6,7],663355392⟩

theorem verified0233_0041 : state0233_0041.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0042 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,7)],[0,2,5,6,7],683016192⟩

private def saved0233_0042 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0030 verified0233_0030 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0042 : state0233_0042.Tested ledger0233 ranks0233 :=
  saved0233_0042.completes state0233_0042 (by decide +kernel)

def state0233_0043 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,5)],[0,2,5,6,7],675151872⟩

private def saved0233_0043 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0032 verified0233_0032 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0043 : state0233_0043.Tested ledger0233 ranks0233 :=
  saved0233_0043.completes state0233_0043 (by decide +kernel)

def state0233_0044 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,8)],[0,2,5,6,7],675151872⟩

private def saved0233_0044 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0034 verified0233_0034 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0044 : state0233_0044.Tested ledger0233 ranks0233 :=
  saved0233_0044.completes state0233_0044 (by decide +kernel)

def state0233_0045 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,2)],[0,2,5,6,7],663355392⟩

theorem verified0233_0045 : state0233_0045.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0046 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,6)],[0,2,5,6,7],669253632⟩

private def saved0233_0046 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0037 verified0233_0037 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0046 : state0233_0046.Tested ledger0233 ranks0233 :=
  saved0233_0046.completes state0233_0046 (by decide +kernel)

def state0233_0047 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,2),(4,9,3)],[0,2,5,6,7],627965952⟩

theorem verified0233_0047 : state0233_0047.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0048 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,5,3)],[0,2,5,6,7],625999872⟩

theorem verified0233_0048 : state0233_0048.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0049 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,8,3)],[0,2,5,6,7],625999872⟩

theorem verified0233_0049 : state0233_0049.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0050 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,4,3)],[0,2,5,6,7],625999872⟩

theorem verified0233_0050 : state0233_0050.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0051 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,6,3)],[0,2,5,6,7],625999872⟩

theorem verified0233_0051 : state0233_0051.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0052 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(1,0,9),(4,1,3),(5,0,4),(2,1,2)],[0,6,7],1106706432⟩

theorem verified0233_0052 : state0233_0052.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0053 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,9),(4,1,3),(5,0,4)],[0,2,6,7],903217152⟩

private def saved0233_0053 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0052 verified0233_0052 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0053 : state0233_0053.Tested ledger0233 ranks0233 :=
  saved0233_0053.completes state0233_0053 (by decide +kernel)

def state0233_0054 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,3)],[0,2,5,6,7],683016192⟩

private def saved0233_0054 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0053 verified0233_0053 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0054 : state0233_0054.Tested ledger0233 ranks0233 :=
  saved0233_0054.completes state0233_0054 (by decide +kernel)

def state0233_0055 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,0,9),(4,1,10)],[0,2,5,6,7],627474432⟩

theorem verified0233_0055 : state0233_0055.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0056 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,7)],[0,2,5,6,7],635830272⟩

theorem verified0233_0056 : state0233_0056.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0057 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,5)],[0,2,5,6,7],626982912⟩

theorem verified0233_0057 : state0233_0057.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0058 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,8)],[0,2,5,6,7],626982912⟩

theorem verified0233_0058 : state0233_0058.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0059 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,9),(4,1,9)],[0,2,5,6,7],615186432⟩

theorem verified0233_0059 : state0233_0059.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0060 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,3),(4,1,3)],[0,2,5,6,7],671219712⟩

theorem verified0233_0060 : state0233_0060.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0061 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,3),(4,1,9)],[0,2,5,6,7],627965952⟩

theorem verified0233_0061 : state0233_0061.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0062 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,4),(4,1,3)],[0,2,5,6,7],669253632⟩

theorem verified0233_0062 : state0233_0062.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0063 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,5),(4,1,3),(2,1,2)],[0,5,6,7],898301952⟩

theorem verified0233_0063 : state0233_0063.Tested ledger0233 ranks0233 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0233_0064 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(4,1,3)],[0,2,5,6,7],679084032⟩

private def saved0233_0064 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0063 verified0233_0063 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0064 : state0233_0064.Tested ledger0233 ranks0233 :=
  saved0233_0064.completes state0233_0064 (by decide +kernel)

def state0233_0065 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,5),(4,1,9)],[0,2,5,6,7],623050752⟩

theorem verified0233_0065 : state0233_0065.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0066 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(4,1,7)],[0,2,5,6,7],629932032⟩

theorem verified0233_0066 : state0233_0066.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0067 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(4,1,3),(2,1,2)],[0,5,6,7],898301952⟩

theorem verified0233_0067 : state0233_0067.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0068 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,3)],[0,2,5,6,7],679084032⟩

private def saved0233_0068 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0067 verified0233_0067 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0068 : state0233_0068.Tested ledger0233 ranks0233 :=
  saved0233_0068.completes state0233_0068 (by decide +kernel)

def state0233_0069 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,0,8),(4,1,9)],[0,2,5,6,7],623050752⟩

theorem verified0233_0069 : state0233_0069.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0070 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(4,1,7)],[0,2,5,6,7],629932032⟩

theorem verified0233_0070 : state0233_0070.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0071 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(4,1,3)],[0,2,5,6,7],669253632⟩

theorem verified0233_0071 : state0233_0071.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0072 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,6),(5,0,4),(7,0,3)],[0,2,4,6],895352832⟩

theorem verified0233_0072 : state0233_0072.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0073 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(5,0,4)],[0,2,4,6,7],669253632⟩

private def saved0233_0073 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0072 verified0233_0072 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0073 : state0233_0073.Tested ledger0233 ranks0233 :=
  saved0233_0073.completes state0233_0073 (by decide +kernel)

def state0233_0074 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,7),(5,0,4),(2,1,2)],[0,4,6,7],887488512⟩

theorem verified0233_0074 : state0233_0074.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0075 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(5,0,4)],[0,2,4,6,7],675151872⟩

private def saved0233_0075 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0074 verified0233_0074 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0075 : state0233_0075.Tested ledger0233 ranks0233 :=
  saved0233_0075.completes state0233_0075 (by decide +kernel)

def state0233_0076 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],433324032⟩

private def saved0233_0076 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0071 verified0233_0071 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0076 : state0233_0076.Tested ledger0233 ranks0233 :=
  saved0233_0076.completes state0233_0076 (by decide +kernel)

def state0233_0077 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],451018752⟩

private def saved0233_0077 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0064 verified0233_0064 (
    PriceSearch.Saved.insert state0233_0065 verified0233_0065 (
    PriceSearch.Saved.insert state0233_0066 verified0233_0066 (
    PriceSearch.Saved.empty ledger0233 ranks0233)))

theorem verified0233_0077 : state0233_0077.Tested ledger0233 ranks0233 :=
  saved0233_0077.completes state0233_0077 (by decide +kernel)

def state0233_0078 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],451018752⟩

private def saved0233_0078 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0068 verified0233_0068 (
    PriceSearch.Saved.insert state0233_0069 verified0233_0069 (
    PriceSearch.Saved.insert state0233_0070 verified0233_0070 (
    PriceSearch.Saved.empty ledger0233 ranks0233)))

theorem verified0233_0078 : state0233_0078.Tested ledger0233 ranks0233 :=
  saved0233_0078.completes state0233_0078 (by decide +kernel)

def state0233_0079 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],452984832⟩

private def saved0233_0079 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0060 verified0233_0060 (
    PriceSearch.Saved.insert state0233_0061 verified0233_0061 (
    PriceSearch.Saved.empty ledger0233 ranks0233))

theorem verified0233_0079 : state0233_0079.Tested ledger0233 ranks0233 :=
  saved0233_0079.completes state0233_0079 (by decide +kernel)

def state0233_0080 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],500170752⟩

private def saved0233_0080 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0038 verified0233_0038 (
    PriceSearch.Saved.insert state0233_0039 verified0233_0039 (
    PriceSearch.Saved.insert state0233_0040 verified0233_0040 (
    PriceSearch.Saved.insert state0233_0041 verified0233_0041 (
    PriceSearch.Saved.insert state0233_0042 verified0233_0042 (
    PriceSearch.Saved.insert state0233_0043 verified0233_0043 (
    PriceSearch.Saved.insert state0233_0044 verified0233_0044 (
    PriceSearch.Saved.insert state0233_0045 verified0233_0045 (
    PriceSearch.Saved.insert state0233_0046 verified0233_0046 (
    PriceSearch.Saved.insert state0233_0047 verified0233_0047 (
    PriceSearch.Saved.insert state0233_0048 verified0233_0048 (
    PriceSearch.Saved.insert state0233_0049 verified0233_0049 (
    PriceSearch.Saved.insert state0233_0050 verified0233_0050 (
    PriceSearch.Saved.insert state0233_0051 verified0233_0051 (
    PriceSearch.Saved.empty ledger0233 ranks0233))))))))))))))

theorem verified0233_0080 : state0233_0080.Tested ledger0233 ranks0233 :=
  saved0233_0080.completes state0233_0080 (by decide +kernel)

def state0233_0081 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],455933952⟩

private def saved0233_0081 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0054 verified0233_0054 (
    PriceSearch.Saved.insert state0233_0055 verified0233_0055 (
    PriceSearch.Saved.insert state0233_0056 verified0233_0056 (
    PriceSearch.Saved.insert state0233_0057 verified0233_0057 (
    PriceSearch.Saved.insert state0233_0058 verified0233_0058 (
    PriceSearch.Saved.insert state0233_0059 verified0233_0059 (
    PriceSearch.Saved.empty ledger0233 ranks0233))))))

theorem verified0233_0081 : state0233_0081.Tested ledger0233 ranks0233 :=
  saved0233_0081.completes state0233_0081 (by decide +kernel)

def state0233_0082 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],443154432⟩

private def saved0233_0082 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0075 verified0233_0075 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0082 : state0233_0082.Tested ledger0233 ranks0233 :=
  saved0233_0082.completes state0233_0082 (by decide +kernel)

def state0233_0083 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],443154432⟩

private def saved0233_0083 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0073 verified0233_0073 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0083 : state0233_0083.Tested ledger0233 ranks0233 :=
  saved0233_0083.completes state0233_0083 (by decide +kernel)

def state0233_0084 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],452984832⟩

private def saved0233_0084 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0062 verified0233_0062 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0084 : state0233_0084.Tested ledger0233 ranks0233 :=
  saved0233_0084.completes state0233_0084 (by decide +kernel)

def state0233_0085 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],406781952⟩

theorem verified0233_0085 : state0233_0085.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0086 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],397934592⟩

theorem verified0233_0086 : state0233_0086.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0087 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],403832832⟩

theorem verified0233_0087 : state0233_0087.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0088 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],403832832⟩

theorem verified0233_0088 : state0233_0088.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0089 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],397934592⟩

theorem verified0233_0089 : state0233_0089.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0090 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],392036352⟩

theorem verified0233_0090 : state0233_0090.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0091 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],392036352⟩

theorem verified0233_0091 : state0233_0091.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0092 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],374341632⟩

theorem verified0233_0092 : state0233_0092.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0093 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,1)],[0,2,4,5,6,7],360579072⟩

theorem verified0233_0093 : state0233_0093.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0094 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,1)],[0,2,4,5,6,7],360579072⟩

theorem verified0233_0094 : state0233_0094.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0095 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,1)],[0,2,4,5,6,7],344850432⟩

theorem verified0233_0095 : state0233_0095.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0096 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,3)],[0,2,4,5,6,7],344850432⟩

theorem verified0233_0096 : state0233_0096.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0097 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,1)],[0,2,4,5,6,7],352714752⟩

theorem verified0233_0097 : state0233_0097.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0098 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,9)],[0,2,4,5,6,7],338952192⟩

theorem verified0233_0098 : state0233_0098.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0099 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,5)],[0,2,4,5,6,7],338952192⟩

theorem verified0233_0099 : state0233_0099.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0100 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,8)],[0,2,4,5,6,7],338952192⟩

theorem verified0233_0100 : state0233_0100.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0101 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,4,7)],[0,2,4,5,6,7],338952192⟩

theorem verified0233_0101 : state0233_0101.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0102 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,10)],[0,2,4,5,6,7],341409792⟩

theorem verified0233_0102 : state0233_0102.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0103 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,7)],[0,2,4,5,6,7],340918272⟩

theorem verified0233_0103 : state0233_0103.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0104 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0,2,4,5,6,7],343867392⟩

theorem verified0233_0104 : state0233_0104.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0105 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0,2,4,5,6,7],343867392⟩

theorem verified0233_0105 : state0233_0105.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0106 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,5)],[0,2,4,5,6,7],340918272⟩

theorem verified0233_0106 : state0233_0106.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0107 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,6)],[0,2,4,5,6,7],341901312⟩

theorem verified0233_0107 : state0233_0107.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0108 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0,2,4,5,6,7],341901312⟩

theorem verified0233_0108 : state0233_0108.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0109 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,8)],[0,2,4,5,6,7],340918272⟩

theorem verified0233_0109 : state0233_0109.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0110 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,9)],[0,2,4,5,6,7],341901312⟩

theorem verified0233_0110 : state0233_0110.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0111 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,9)],[0,2,4,5,6,7],340918272⟩

theorem verified0233_0111 : state0233_0111.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0112 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],340918272⟩

theorem verified0233_0112 : state0233_0112.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0113 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,9)],[0,2,4,5,6,7],341901312⟩

theorem verified0233_0113 : state0233_0113.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0114 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,7)],[0,2,4,5,6,7],340918272⟩

theorem verified0233_0114 : state0233_0114.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0115 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,7)],[0,2,4,5,6,7],340918272⟩

theorem verified0233_0115 : state0233_0115.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0116 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,9)],[0,2,4,5,6,7],338952192⟩

theorem verified0233_0116 : state0233_0116.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0117 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,3)],[0,2,4,5,6,7],344850432⟩

theorem verified0233_0117 : state0233_0117.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0118 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,5,4)],[0,2,4,5,6,7],344850432⟩

theorem verified0233_0118 : state0233_0118.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0119 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,3)],[0,2,4,5,6,7],344850432⟩

theorem verified0233_0119 : state0233_0119.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0120 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,4)],[0,2,4,5,6,7],344850432⟩

theorem verified0233_0120 : state0233_0120.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0121 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,1)],[0,2,4,5,6,7],344850432⟩

theorem verified0233_0121 : state0233_0121.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0122 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,4)],[0,2,4,5,6,7],344850432⟩

theorem verified0233_0122 : state0233_0122.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0123 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,6,3)],[0,2,4,5,6,7],342884352⟩

theorem verified0233_0123 : state0233_0123.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0124 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,7,4)],[0,2,4,5,6,7],342884352⟩

theorem verified0233_0124 : state0233_0124.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0125 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,5)],[0,2,4,5,6,7],338952192⟩

theorem verified0233_0125 : state0233_0125.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0126 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(1,0,3)],[0,2,4,5,6,7],409731072⟩

theorem verified0233_0126 : state0233_0126.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0127 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(2,1,2)],[0,1,4,5,6,7],402849792⟩

theorem verified0233_0127 : state0233_0127.Tested ledger0233 ranks0233 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0233_0128 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0233_0128 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0076 verified0233_0076 (
    PriceSearch.Saved.insert state0233_0077 verified0233_0077 (
    PriceSearch.Saved.insert state0233_0078 verified0233_0078 (
    PriceSearch.Saved.insert state0233_0079 verified0233_0079 (
    PriceSearch.Saved.insert state0233_0080 verified0233_0080 (
    PriceSearch.Saved.insert state0233_0081 verified0233_0081 (
    PriceSearch.Saved.insert state0233_0082 verified0233_0082 (
    PriceSearch.Saved.insert state0233_0083 verified0233_0083 (
    PriceSearch.Saved.insert state0233_0084 verified0233_0084 (
    PriceSearch.Saved.insert state0233_0085 verified0233_0085 (
    PriceSearch.Saved.insert state0233_0086 verified0233_0086 (
    PriceSearch.Saved.insert state0233_0087 verified0233_0087 (
    PriceSearch.Saved.insert state0233_0088 verified0233_0088 (
    PriceSearch.Saved.insert state0233_0089 verified0233_0089 (
    PriceSearch.Saved.insert state0233_0090 verified0233_0090 (
    PriceSearch.Saved.insert state0233_0091 verified0233_0091 (
    PriceSearch.Saved.insert state0233_0092 verified0233_0092 (
    PriceSearch.Saved.insert state0233_0093 verified0233_0093 (
    PriceSearch.Saved.insert state0233_0094 verified0233_0094 (
    PriceSearch.Saved.insert state0233_0095 verified0233_0095 (
    PriceSearch.Saved.insert state0233_0096 verified0233_0096 (
    PriceSearch.Saved.insert state0233_0097 verified0233_0097 (
    PriceSearch.Saved.insert state0233_0098 verified0233_0098 (
    PriceSearch.Saved.insert state0233_0099 verified0233_0099 (
    PriceSearch.Saved.insert state0233_0100 verified0233_0100 (
    PriceSearch.Saved.insert state0233_0101 verified0233_0101 (
    PriceSearch.Saved.insert state0233_0102 verified0233_0102 (
    PriceSearch.Saved.insert state0233_0103 verified0233_0103 (
    PriceSearch.Saved.insert state0233_0104 verified0233_0104 (
    PriceSearch.Saved.insert state0233_0105 verified0233_0105 (
    PriceSearch.Saved.insert state0233_0106 verified0233_0106 (
    PriceSearch.Saved.insert state0233_0107 verified0233_0107 (
    PriceSearch.Saved.insert state0233_0108 verified0233_0108 (
    PriceSearch.Saved.insert state0233_0109 verified0233_0109 (
    PriceSearch.Saved.insert state0233_0110 verified0233_0110 (
    PriceSearch.Saved.insert state0233_0111 verified0233_0111 (
    PriceSearch.Saved.insert state0233_0112 verified0233_0112 (
    PriceSearch.Saved.insert state0233_0113 verified0233_0113 (
    PriceSearch.Saved.insert state0233_0114 verified0233_0114 (
    PriceSearch.Saved.insert state0233_0115 verified0233_0115 (
    PriceSearch.Saved.insert state0233_0116 verified0233_0116 (
    PriceSearch.Saved.insert state0233_0117 verified0233_0117 (
    PriceSearch.Saved.insert state0233_0118 verified0233_0118 (
    PriceSearch.Saved.insert state0233_0119 verified0233_0119 (
    PriceSearch.Saved.insert state0233_0120 verified0233_0120 (
    PriceSearch.Saved.insert state0233_0121 verified0233_0121 (
    PriceSearch.Saved.insert state0233_0122 verified0233_0122 (
    PriceSearch.Saved.insert state0233_0123 verified0233_0123 (
    PriceSearch.Saved.insert state0233_0124 verified0233_0124 (
    PriceSearch.Saved.insert state0233_0125 verified0233_0125 (
    PriceSearch.Saved.empty ledger0233 ranks0233))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0233_0128 : state0233_0128.Tested ledger0233 ranks0233 :=
  saved0233_0128.completes state0233_0128 (by decide +kernel)

def state0233_0129 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],199360512⟩

private def saved0233_0129 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0126 verified0233_0126 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0129 : state0233_0129.Tested ledger0233 ranks0233 :=
  saved0233_0129.completes state0233_0129 (by decide +kernel)

def state0233_0130 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],197394432⟩

theorem verified0233_0130 : state0233_0130.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0131 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],197394432⟩

theorem verified0233_0131 : state0233_0131.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0132 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],193462272⟩

private def saved0233_0132 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0127 verified0233_0127 (
    PriceSearch.Saved.empty ledger0233 ranks0233)

theorem verified0233_0132 : state0233_0132.Tested ledger0233 ranks0233 :=
  saved0233_0132.completes state0233_0132 (by decide +kernel)

def state0233_0133 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],199360512⟩

theorem verified0233_0133 : state0233_0133.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0134 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],193462272⟩

theorem verified0233_0134 : state0233_0134.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0135 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],181665792⟩

theorem verified0233_0135 : state0233_0135.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0136 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],181665792⟩

theorem verified0233_0136 : state0233_0136.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0137 : PriceSearch.SearchPosition := ⟨7,9,[(3,3,1)],[0,1,2,4,5,6,7],158072832⟩

theorem verified0233_0137 : state0233_0137.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0138 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],158072832⟩

theorem verified0233_0138 : state0233_0138.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0139 : PriceSearch.SearchPosition := ⟨7,9,[(3,5,1)],[0,1,2,4,5,6,7],154140672⟩

theorem verified0233_0139 : state0233_0139.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0140 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],154140672⟩

theorem verified0233_0140 : state0233_0140.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0141 : PriceSearch.SearchPosition := ⟨7,9,[(3,6,1)],[0,1,2,4,5,6,7],146276352⟩

theorem verified0233_0141 : state0233_0141.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0142 : PriceSearch.SearchPosition := ⟨7,9,[(3,4,1)],[0,1,2,4,5,6,7],158072832⟩

theorem verified0233_0142 : state0233_0142.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0143 : PriceSearch.SearchPosition := ⟨7,9,[(3,7,1)],[0,1,2,4,5,6,7],146276352⟩

theorem verified0233_0143 : state0233_0143.Tested ledger0233 ranks0233 :=
  by decide +kernel

def state0233_0144 : PriceSearch.SearchPosition := ledger0233.rootPosition

private def saved0233_0144 : PriceSearch.Saved ledger0233 ranks0233 :=
  PriceSearch.Saved.insert state0233_0128 verified0233_0128 (
    PriceSearch.Saved.insert state0233_0129 verified0233_0129 (
    PriceSearch.Saved.insert state0233_0130 verified0233_0130 (
    PriceSearch.Saved.insert state0233_0131 verified0233_0131 (
    PriceSearch.Saved.insert state0233_0132 verified0233_0132 (
    PriceSearch.Saved.insert state0233_0133 verified0233_0133 (
    PriceSearch.Saved.insert state0233_0134 verified0233_0134 (
    PriceSearch.Saved.insert state0233_0135 verified0233_0135 (
    PriceSearch.Saved.insert state0233_0136 verified0233_0136 (
    PriceSearch.Saved.insert state0233_0137 verified0233_0137 (
    PriceSearch.Saved.insert state0233_0138 verified0233_0138 (
    PriceSearch.Saved.insert state0233_0139 verified0233_0139 (
    PriceSearch.Saved.insert state0233_0140 verified0233_0140 (
    PriceSearch.Saved.insert state0233_0141 verified0233_0141 (
    PriceSearch.Saved.insert state0233_0142 verified0233_0142 (
    PriceSearch.Saved.insert state0233_0143 verified0233_0143 (
    PriceSearch.Saved.empty ledger0233 ranks0233))))))))))))))))

theorem verified0233_0144 : state0233_0144.Tested ledger0233 ranks0233 :=
  saved0233_0144.completes state0233_0144 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0233 : ledger0233.sortedSlot ranks0233 0=true :=
  by decide +kernel

private theorem ordered_1_0233 : ledger0233.sortedSlot ranks0233 1=true :=
  by decide +kernel

private theorem ordered_2_0233 : ledger0233.sortedSlot ranks0233 2=true :=
  by decide +kernel

private theorem ordered_3_0233 : ledger0233.sortedSlot ranks0233 3=true :=
  by decide +kernel

private theorem ordered_4_0233 : ledger0233.sortedSlot ranks0233 4=true :=
  by decide +kernel

private theorem ordered_5_0233 : ledger0233.sortedSlot ranks0233 5=true :=
  by decide +kernel

private theorem ordered_6_0233 : ledger0233.sortedSlot ranks0233 6=true :=
  by decide +kernel

private theorem ordered_7_0233 : ledger0233.sortedSlot ranks0233 7=true :=
  by decide +kernel

private theorem names_0_0233 : ledger0233.coveredSlot ranks0233 0=true :=
  by decide +kernel

private theorem names_1_0233 : ledger0233.coveredSlot ranks0233 1=true :=
  by decide +kernel

private theorem names_2_0233 : ledger0233.coveredSlot ranks0233 2=true :=
  by decide +kernel

private theorem names_3_0233 : ledger0233.coveredSlot ranks0233 3=true :=
  by decide +kernel

private theorem names_4_0233 : ledger0233.coveredSlot ranks0233 4=true :=
  by decide +kernel

private theorem names_5_0233 : ledger0233.coveredSlot ranks0233 5=true :=
  by decide +kernel

private theorem names_6_0233 : ledger0233.coveredSlot ranks0233 6=true :=
  by decide +kernel

private theorem names_7_0233 : ledger0233.coveredSlot ranks0233 7=true :=
  by decide +kernel

private theorem checkedSlots0233 : ledger0233.slotChecks ranks0233=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0233.sortedSlot ranks0233 u && ledger0233.coveredSlot ranks0233 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0233,names_0_0233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0233,names_1_0233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0233,names_2_0233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0233,names_3_0233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0233,names_4_0233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0233,names_5_0233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0233,names_6_0233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0233,names_7_0233⟩)

private theorem pair0_1_0233 : ledger0233.rawTestPair ranks0233 0 1=true :=
  by decide +kernel

private theorem pair0_2_0233 : ledger0233.rawTestPair ranks0233 0 2=true :=
  by decide +kernel

private theorem pair0_3_0233 : ledger0233.rawTestPair ranks0233 0 3=true :=
  by decide +kernel

private theorem pair0_4_0233 : ledger0233.rawTestPair ranks0233 0 4=true :=
  by decide +kernel

private theorem pair0_5_0233 : ledger0233.rawTestPair ranks0233 0 5=true :=
  by decide +kernel

private theorem pair0_6_0233 : ledger0233.rawTestPair ranks0233 0 6=true :=
  by decide +kernel

private theorem pair0_7_0233 : ledger0233.rawTestPair ranks0233 0 7=true :=
  by decide +kernel

private theorem pairs0_0233 : (List.finRange 8).all (ledger0233.rawTestPair ranks0233 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0233.rawTestPair ranks0233 0)
    (by decide +kernel) pair0_1_0233 pair0_2_0233 pair0_3_0233 pair0_4_0233 pair0_5_0233 pair0_6_0233 pair0_7_0233

private theorem pairs1_0233 : (List.finRange 8).all (ledger0233.rawTestPair ranks0233 1)=true :=
  by decide +kernel

private theorem pairs2_0233 : (List.finRange 8).all (ledger0233.rawTestPair ranks0233 2)=true :=
  by decide +kernel

private theorem pairs3_0233 : (List.finRange 8).all (ledger0233.rawTestPair ranks0233 3)=true :=
  by decide +kernel

private theorem pairs4_0233 : (List.finRange 8).all (ledger0233.rawTestPair ranks0233 4)=true :=
  by decide +kernel

private theorem pairs5_0233 : (List.finRange 8).all (ledger0233.rawTestPair ranks0233 5)=true :=
  by decide +kernel

private theorem pairs6_0233 : (List.finRange 8).all (ledger0233.rawTestPair ranks0233 6)=true :=
  by decide +kernel

private theorem pairs7_0233 : (List.finRange 8).all (ledger0233.rawTestPair ranks0233 7)=true :=
  by decide +kernel

private theorem tail_0_0233 : ledger0233.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0233 : ledger0233.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0233 : ledger0233.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0233 : ledger0233.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0233 : ledger0233.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0233 : ledger0233.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0233 : ledger0233.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0233 : ledger0233.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0233 : ledger0233.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0233 : ledger0233.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0233 : ledger0233.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0233 : ledger0233.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0233 : ledger0233.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0233 : ledger0233.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0233 : ledger0233.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0233 : ledger0233.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0233 : ledger0233.searchHeader ranks0233=true :=
  ledger0233.header_of_parts ranks0233 checkedSlots0233
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0233.rawTestPair ranks0233 u)) pairs0_0233 pairs1_0233 pairs2_0233 pairs3_0233 pairs4_0233 pairs5_0233 pairs6_0233 pairs7_0233)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0233.tailWindow) tail_0_0233 tail_1_0233 tail_2_0233 tail_3_0233 tail_4_0233 tail_5_0233 tail_6_0233 tail_7_0233 tail_8_0233 tail_9_0233 tail_10_0233 tail_11_0233 tail_12_0233 tail_13_0233 tail_14_0233 tail_15_0233)

theorem covered0233 : ledger0233.Certificate :=
  ledger0233.certificate_search ranks0233 checkedHeader0233 Subtrees.verified0233_0144

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0256 : ledger0256.sortedSlot ranks0256 0=true :=
  by decide +kernel

private theorem ordered_1_0256 : ledger0256.sortedSlot ranks0256 1=true :=
  by decide +kernel

private theorem ordered_2_0256 : ledger0256.sortedSlot ranks0256 2=true :=
  by decide +kernel

private theorem ordered_3_0256 : ledger0256.sortedSlot ranks0256 3=true :=
  by decide +kernel

private theorem ordered_4_0256 : ledger0256.sortedSlot ranks0256 4=true :=
  by decide +kernel

private theorem ordered_5_0256 : ledger0256.sortedSlot ranks0256 5=true :=
  by decide +kernel

private theorem ordered_6_0256 : ledger0256.sortedSlot ranks0256 6=true :=
  by decide +kernel

private theorem ordered_7_0256 : ledger0256.sortedSlot ranks0256 7=true :=
  by decide +kernel

private theorem names_0_0256 : ledger0256.coveredSlot ranks0256 0=true :=
  by decide +kernel

private theorem names_1_0256 : ledger0256.coveredSlot ranks0256 1=true :=
  by decide +kernel

private theorem names_2_0256 : ledger0256.coveredSlot ranks0256 2=true :=
  by decide +kernel

private theorem names_3_0256 : ledger0256.coveredSlot ranks0256 3=true :=
  by decide +kernel

private theorem names_4_0256 : ledger0256.coveredSlot ranks0256 4=true :=
  by decide +kernel

private theorem names_5_0256 : ledger0256.coveredSlot ranks0256 5=true :=
  by decide +kernel

private theorem names_6_0256 : ledger0256.coveredSlot ranks0256 6=true :=
  by decide +kernel

private theorem names_7_0256 : ledger0256.coveredSlot ranks0256 7=true :=
  by decide +kernel

private theorem checkedSlots0256 : ledger0256.slotChecks ranks0256=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0256.sortedSlot ranks0256 u && ledger0256.coveredSlot ranks0256 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0256,names_0_0256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0256,names_1_0256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0256,names_2_0256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0256,names_3_0256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0256,names_4_0256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0256,names_5_0256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0256,names_6_0256⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0256,names_7_0256⟩)

private theorem pairs0_0256 : (List.finRange 8).all (ledger0256.rawTestPair ranks0256 0)=true :=
  by decide +kernel

private theorem pairs1_0256 : (List.finRange 8).all (ledger0256.rawTestPair ranks0256 1)=true :=
  by decide +kernel

private theorem pairs2_0256 : (List.finRange 8).all (ledger0256.rawTestPair ranks0256 2)=true :=
  by decide +kernel

private theorem pairs3_0256 : (List.finRange 8).all (ledger0256.rawTestPair ranks0256 3)=true :=
  by decide +kernel

private theorem pair4_6_0256 : ledger0256.rawTestPair ranks0256 4 6=true :=
  by decide +kernel

private theorem pair4_7_0256 : ledger0256.rawTestPair ranks0256 4 7=true :=
  by decide +kernel

private theorem pairs4_0256 : (List.finRange 8).all (ledger0256.rawTestPair ranks0256 4)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0256.rawTestPair ranks0256 4)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) pair4_6_0256 pair4_7_0256

private theorem pairs5_0256 : (List.finRange 8).all (ledger0256.rawTestPair ranks0256 5)=true :=
  by decide +kernel

private theorem pairs6_0256 : (List.finRange 8).all (ledger0256.rawTestPair ranks0256 6)=true :=
  by decide +kernel

private theorem pairs7_0256 : (List.finRange 8).all (ledger0256.rawTestPair ranks0256 7)=true :=
  by decide +kernel

private theorem tail_0_0256 : ledger0256.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0256 : ledger0256.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0256 : ledger0256.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0256 : ledger0256.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0256 : ledger0256.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0256 : ledger0256.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0256 : ledger0256.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0256 : ledger0256.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0256 : ledger0256.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0256 : ledger0256.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0256 : ledger0256.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0256 : ledger0256.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0256 : ledger0256.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0256 : ledger0256.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0256 : ledger0256.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0256 : ledger0256.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0256 : ledger0256.searchHeader ranks0256=true :=
  ledger0256.header_of_parts ranks0256 checkedSlots0256
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0256.rawTestPair ranks0256 u)) pairs0_0256 pairs1_0256 pairs2_0256 pairs3_0256 pairs4_0256 pairs5_0256 pairs6_0256 pairs7_0256)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0256.tailWindow) tail_0_0256 tail_1_0256 tail_2_0256 tail_3_0256 tail_4_0256 tail_5_0256 tail_6_0256 tail_7_0256 tail_8_0256 tail_9_0256 tail_10_0256 tail_11_0256 tail_12_0256 tail_13_0256 tail_14_0256 tail_15_0256)

private def state0256_0000 : PriceSearch.SearchPosition := ⟨3,9,[(7,0,1),(0,1,3),(1,0,4),(2,1,4),(5,0,2)],[3,4,6],1132855296⟩

private theorem verified0256_0000 : state0256_0000.Tested ledger0256 ranks0256 :=
  by decide +kernel

private def state0256_0001 : PriceSearch.SearchPosition := ⟨4,9,[(7,0,1),(0,1,3),(1,0,4),(2,1,4)],[3,4,5,6],933494784⟩

private def saved0256_0001 : PriceSearch.Saved ledger0256 ranks0256 :=
  PriceSearch.Saved.insert state0256_0000 verified0256_0000 (
    PriceSearch.Saved.empty ledger0256 ranks0256)

private theorem verified0256_0001 : state0256_0001.Tested ledger0256 ranks0256 :=
  saved0256_0001.completes state0256_0001 (by decide +kernel)

private def state0256_0002 : PriceSearch.SearchPosition := ⟨5,9,[(7,0,1),(0,1,3),(1,0,4)],[2,3,4,5,6],700710912⟩

private def saved0256_0002 : PriceSearch.Saved ledger0256 ranks0256 :=
  PriceSearch.Saved.insert state0256_0001 verified0256_0001 (
    PriceSearch.Saved.empty ledger0256 ranks0256)

private theorem verified0256_0002 : state0256_0002.Tested ledger0256 ranks0256 :=
  saved0256_0002.completes state0256_0002 (by decide +kernel)

private def state0256_0003 : PriceSearch.SearchPosition := ⟨6,9,[(7,0,1),(0,1,3)],[1,2,3,4,5,6],466747392⟩

private def saved0256_0003 : PriceSearch.Saved ledger0256 ranks0256 :=
  PriceSearch.Saved.insert state0256_0002 verified0256_0002 (
    PriceSearch.Saved.empty ledger0256 ranks0256)

private theorem verified0256_0003 : state0256_0003.Tested ledger0256 ranks0256 :=
  saved0256_0003.completes state0256_0003 (by decide +kernel)

private def state0256_0004 : PriceSearch.SearchPosition := ⟨6,10,[(7,0,1),(0,1,9)],[1,2,3,4,5,6],424476672⟩

private theorem verified0256_0004 : state0256_0004.Tested ledger0256 ranks0256 :=
  by decide +kernel

private def state0256_0005 : PriceSearch.SearchPosition := ⟨6,9,[(7,0,1),(0,1,4)],[1,2,3,4,5,6],425459712⟩

private theorem verified0256_0005 : state0256_0005.Tested ledger0256 ranks0256 :=
  by decide +kernel

private def state0256_0006 : PriceSearch.SearchPosition := ⟨6,9,[(7,0,1),(0,1,2)],[1,2,3,4,5,6],429391872⟩

private theorem verified0256_0006 : state0256_0006.Tested ledger0256 ranks0256 :=
  by decide +kernel

private def state0256_0007 : PriceSearch.SearchPosition := ⟨6,9,[(7,0,1),(0,1,5)],[1,2,3,4,5,6],421527552⟩

private theorem verified0256_0007 : state0256_0007.Tested ledger0256 ranks0256 :=
  by decide +kernel

private def state0256_0008 : PriceSearch.SearchPosition := ⟨7,9,[(7,0,1)],[0,1,2,3,4,5,6],250478592⟩

private def saved0256_0008 : PriceSearch.Saved ledger0256 ranks0256 :=
  PriceSearch.Saved.insert state0256_0003 verified0256_0003 (
    PriceSearch.Saved.insert state0256_0004 verified0256_0004 (
    PriceSearch.Saved.insert state0256_0005 verified0256_0005 (
    PriceSearch.Saved.insert state0256_0006 verified0256_0006 (
    PriceSearch.Saved.insert state0256_0007 verified0256_0007 (
    PriceSearch.Saved.empty ledger0256 ranks0256)))))

private theorem verified0256_0008 : state0256_0008.Tested ledger0256 ranks0256 :=
  saved0256_0008.completes state0256_0008 (by decide +kernel)

private def state0256_0009 : PriceSearch.SearchPosition := ⟨7,9,[(7,0,2)],[0,1,2,3,4,5,6],209190912⟩

private theorem verified0256_0009 : state0256_0009.Tested ledger0256 ranks0256 :=
  by decide +kernel

private def state0256_0010 : PriceSearch.SearchPosition := ledger0256.rootPosition

private def saved0256_0010 : PriceSearch.Saved ledger0256 ranks0256 :=
  PriceSearch.Saved.insert state0256_0008 verified0256_0008 (
    PriceSearch.Saved.insert state0256_0009 verified0256_0009 (
    PriceSearch.Saved.empty ledger0256 ranks0256))

private theorem verified0256_0010 : state0256_0010.Tested ledger0256 ranks0256 :=
  saved0256_0010.completes state0256_0010 (by decide +kernel)

theorem covered0256 : ledger0256.Certificate :=
  ledger0256.certificate_search ranks0256 checkedHeader0256 verified0256_0010

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0240 : ledger0240.sortedSlot ranks0240 0=true :=
  by decide +kernel

private theorem ordered_1_0240 : ledger0240.sortedSlot ranks0240 1=true :=
  by decide +kernel

private theorem ordered_2_0240 : ledger0240.sortedSlot ranks0240 2=true :=
  by decide +kernel

private theorem ordered_3_0240 : ledger0240.sortedSlot ranks0240 3=true :=
  by decide +kernel

private theorem ordered_4_0240 : ledger0240.sortedSlot ranks0240 4=true :=
  by decide +kernel

private theorem ordered_5_0240 : ledger0240.sortedSlot ranks0240 5=true :=
  by decide +kernel

private theorem ordered_6_0240 : ledger0240.sortedSlot ranks0240 6=true :=
  by decide +kernel

private theorem ordered_7_0240 : ledger0240.sortedSlot ranks0240 7=true :=
  by decide +kernel

private theorem names_0_0240 : ledger0240.coveredSlot ranks0240 0=true :=
  by decide +kernel

private theorem names_1_0240 : ledger0240.coveredSlot ranks0240 1=true :=
  by decide +kernel

private theorem names_2_0240 : ledger0240.coveredSlot ranks0240 2=true :=
  by decide +kernel

private theorem names_3_0240 : ledger0240.coveredSlot ranks0240 3=true :=
  by decide +kernel

private theorem names_4_0240 : ledger0240.coveredSlot ranks0240 4=true :=
  by decide +kernel

private theorem names_5_0240 : ledger0240.coveredSlot ranks0240 5=true :=
  by decide +kernel

private theorem names_6_0240 : ledger0240.coveredSlot ranks0240 6=true :=
  by decide +kernel

private theorem names_7_0240 : ledger0240.coveredSlot ranks0240 7=true :=
  by decide +kernel

private theorem checkedSlots0240 : ledger0240.slotChecks ranks0240=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0240.sortedSlot ranks0240 u && ledger0240.coveredSlot ranks0240 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0240,names_0_0240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0240,names_1_0240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0240,names_2_0240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0240,names_3_0240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0240,names_4_0240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0240,names_5_0240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0240,names_6_0240⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0240,names_7_0240⟩)

private theorem pairs0_0240 : (List.finRange 8).all (ledger0240.rawTestPair ranks0240 0)=true :=
  by decide +kernel

private theorem pairs1_0240 : (List.finRange 8).all (ledger0240.rawTestPair ranks0240 1)=true :=
  by decide +kernel

private theorem pairs2_0240 : (List.finRange 8).all (ledger0240.rawTestPair ranks0240 2)=true :=
  by decide +kernel

private theorem pairs3_0240 : (List.finRange 8).all (ledger0240.rawTestPair ranks0240 3)=true :=
  by decide +kernel

private theorem pairs4_0240 : (List.finRange 8).all (ledger0240.rawTestPair ranks0240 4)=true :=
  by decide +kernel

private theorem pairs5_0240 : (List.finRange 8).all (ledger0240.rawTestPair ranks0240 5)=true :=
  by decide +kernel

private theorem pairs6_0240 : (List.finRange 8).all (ledger0240.rawTestPair ranks0240 6)=true :=
  by decide +kernel

private theorem pairs7_0240 : (List.finRange 8).all (ledger0240.rawTestPair ranks0240 7)=true :=
  by decide +kernel

private theorem tail_0_0240 : ledger0240.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0240 : ledger0240.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0240 : ledger0240.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0240 : ledger0240.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0240 : ledger0240.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0240 : ledger0240.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0240 : ledger0240.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0240 : ledger0240.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0240 : ledger0240.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0240 : ledger0240.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0240 : ledger0240.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0240 : ledger0240.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0240 : ledger0240.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0240 : ledger0240.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0240 : ledger0240.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0240 : ledger0240.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0240 : ledger0240.searchHeader ranks0240=true :=
  ledger0240.header_of_parts ranks0240 checkedSlots0240
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0240.rawTestPair ranks0240 u)) pairs0_0240 pairs1_0240 pairs2_0240 pairs3_0240 pairs4_0240 pairs5_0240 pairs6_0240 pairs7_0240)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0240.tailWindow) tail_0_0240 tail_1_0240 tail_2_0240 tail_3_0240 tail_4_0240 tail_5_0240 tail_6_0240 tail_7_0240 tail_8_0240 tail_9_0240 tail_10_0240 tail_11_0240 tail_12_0240 tail_13_0240 tail_14_0240 tail_15_0240)

private def state0240_0000 : PriceSearch.SearchPosition := ⟨4,8,[(4,1,4),(1,0,1),(3,0,2),(5,0,3)],[0,2,6,7],905969664⟩

private theorem verified0240_0000 : state0240_0000.Tested ledger0240 ranks0240 :=
  by decide +kernel

private def state0240_0001 : PriceSearch.SearchPosition := ⟨5,8,[(4,1,4),(1,0,1),(3,0,2)],[0,2,5,6,7],708575232⟩

private def saved0240_0001 : PriceSearch.Saved ledger0240 ranks0240 :=
  PriceSearch.Saved.insert state0240_0000 verified0240_0000 (
    PriceSearch.Saved.empty ledger0240 ranks0240)

private theorem verified0240_0001 : state0240_0001.Tested ledger0240 ranks0240 :=
  saved0240_0001.completes state0240_0001 (by decide +kernel)

private def state0240_0002 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(1,0,1),(3,0,8)],[0,2,5,6,7],655491072⟩

private theorem verified0240_0002 : state0240_0002.Tested ledger0240 ranks0240 :=
  by decide +kernel

private def state0240_0003 : PriceSearch.SearchPosition := ⟨5,8,[(4,1,4),(1,0,1),(3,0,6)],[0,2,5,6,7],653524992⟩

private theorem verified0240_0003 : state0240_0003.Tested ledger0240 ranks0240 :=
  by decide +kernel

private def state0240_0004 : PriceSearch.SearchPosition := ⟨6,8,[(4,1,4),(1,0,1)],[0,2,3,5,6,7],496238592⟩

private def saved0240_0004 : PriceSearch.Saved ledger0240 ranks0240 :=
  PriceSearch.Saved.insert state0240_0001 verified0240_0001 (
    PriceSearch.Saved.insert state0240_0002 verified0240_0002 (
    PriceSearch.Saved.insert state0240_0003 verified0240_0003 (
    PriceSearch.Saved.empty ledger0240 ranks0240)))

private theorem verified0240_0004 : state0240_0004.Tested ledger0240 ranks0240 :=
  saved0240_0004.completes state0240_0004 (by decide +kernel)

private def state0240_0005 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,8)],[0,1,2,3,5,6,7],203292672⟩

private theorem verified0240_0005 : state0240_0005.Tested ledger0240 ranks0240 :=
  by decide +kernel

private def state0240_0006 : PriceSearch.SearchPosition := ⟨7,8,[(4,1,2)],[0,1,2,3,5,6,7],213123072⟩

private theorem verified0240_0006 : state0240_0006.Tested ledger0240 ranks0240 :=
  by decide +kernel

private def state0240_0007 : PriceSearch.SearchPosition := ⟨7,8,[(4,1,6)],[0,1,2,3,5,6,7],201326592⟩

private theorem verified0240_0007 : state0240_0007.Tested ledger0240 ranks0240 :=
  by decide +kernel

private def state0240_0008 : PriceSearch.SearchPosition := ⟨7,8,[(4,1,4)],[0,1,2,3,5,6,7],252444672⟩

private def saved0240_0008 : PriceSearch.Saved ledger0240 ranks0240 :=
  PriceSearch.Saved.insert state0240_0004 verified0240_0004 (
    PriceSearch.Saved.empty ledger0240 ranks0240)

private theorem verified0240_0008 : state0240_0008.Tested ledger0240 ranks0240 :=
  saved0240_0008.completes state0240_0008 (by decide +kernel)

private def state0240_0009 : PriceSearch.SearchPosition := ⟨7,8,[(4,1,3)],[0,1,2,3,5,6,7],213123072⟩

private theorem verified0240_0009 : state0240_0009.Tested ledger0240 ranks0240 :=
  by decide +kernel

private def state0240_0010 : PriceSearch.SearchPosition := ledger0240.rootPosition

private def saved0240_0010 : PriceSearch.Saved ledger0240 ranks0240 :=
  PriceSearch.Saved.insert state0240_0005 verified0240_0005 (
    PriceSearch.Saved.insert state0240_0006 verified0240_0006 (
    PriceSearch.Saved.insert state0240_0007 verified0240_0007 (
    PriceSearch.Saved.insert state0240_0008 verified0240_0008 (
    PriceSearch.Saved.insert state0240_0009 verified0240_0009 (
    PriceSearch.Saved.empty ledger0240 ranks0240)))))

private theorem verified0240_0010 : state0240_0010.Tested ledger0240 ranks0240 :=
  saved0240_0010.completes state0240_0010 (by decide +kernel)

theorem covered0240 : ledger0240.Certificate :=
  ledger0240.certificate_search ranks0240 checkedHeader0240 verified0240_0010

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0254 : ledger0254.sortedSlot ranks0254 0=true :=
  by decide +kernel

private theorem ordered_1_0254 : ledger0254.sortedSlot ranks0254 1=true :=
  by decide +kernel

private theorem ordered_2_0254 : ledger0254.sortedSlot ranks0254 2=true :=
  by decide +kernel

private theorem ordered_3_0254 : ledger0254.sortedSlot ranks0254 3=true :=
  by decide +kernel

private theorem ordered_4_0254 : ledger0254.sortedSlot ranks0254 4=true :=
  by decide +kernel

private theorem ordered_5_0254 : ledger0254.sortedSlot ranks0254 5=true :=
  by decide +kernel

private theorem ordered_6_0254 : ledger0254.sortedSlot ranks0254 6=true :=
  by decide +kernel

private theorem ordered_7_0254 : ledger0254.sortedSlot ranks0254 7=true :=
  by decide +kernel

private theorem names_0_0254 : ledger0254.coveredSlot ranks0254 0=true :=
  by decide +kernel

private theorem names_1_0254 : ledger0254.coveredSlot ranks0254 1=true :=
  by decide +kernel

private theorem names_2_0254 : ledger0254.coveredSlot ranks0254 2=true :=
  by decide +kernel

private theorem names_3_0254 : ledger0254.coveredSlot ranks0254 3=true :=
  by decide +kernel

private theorem names_4_0254 : ledger0254.coveredSlot ranks0254 4=true :=
  by decide +kernel

private theorem names_5_0254 : ledger0254.coveredSlot ranks0254 5=true :=
  by decide +kernel

private theorem names_6_0254 : ledger0254.coveredSlot ranks0254 6=true :=
  by decide +kernel

private theorem names_7_0254 : ledger0254.coveredSlot ranks0254 7=true :=
  by decide +kernel

private theorem checkedSlots0254 : ledger0254.slotChecks ranks0254=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0254.sortedSlot ranks0254 u && ledger0254.coveredSlot ranks0254 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0254,names_0_0254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0254,names_1_0254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0254,names_2_0254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0254,names_3_0254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0254,names_4_0254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0254,names_5_0254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0254,names_6_0254⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0254,names_7_0254⟩)

private theorem pairs0_0254 : (List.finRange 8).all (ledger0254.rawTestPair ranks0254 0)=true :=
  by decide +kernel

private theorem pairs1_0254 : (List.finRange 8).all (ledger0254.rawTestPair ranks0254 1)=true :=
  by decide +kernel

private theorem pairs2_0254 : (List.finRange 8).all (ledger0254.rawTestPair ranks0254 2)=true :=
  by decide +kernel

private theorem pairs3_0254 : (List.finRange 8).all (ledger0254.rawTestPair ranks0254 3)=true :=
  by decide +kernel

private theorem pairs4_0254 : (List.finRange 8).all (ledger0254.rawTestPair ranks0254 4)=true :=
  by decide +kernel

private theorem pairs5_0254 : (List.finRange 8).all (ledger0254.rawTestPair ranks0254 5)=true :=
  by decide +kernel

private theorem pairs6_0254 : (List.finRange 8).all (ledger0254.rawTestPair ranks0254 6)=true :=
  by decide +kernel

private theorem pairs7_0254 : (List.finRange 8).all (ledger0254.rawTestPair ranks0254 7)=true :=
  by decide +kernel

private theorem tail_0_0254 : ledger0254.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0254 : ledger0254.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0254 : ledger0254.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0254 : ledger0254.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0254 : ledger0254.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0254 : ledger0254.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0254 : ledger0254.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0254 : ledger0254.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0254 : ledger0254.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0254 : ledger0254.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0254 : ledger0254.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0254 : ledger0254.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0254 : ledger0254.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0254 : ledger0254.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0254 : ledger0254.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0254 : ledger0254.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0254 : ledger0254.searchHeader ranks0254=true :=
  ledger0254.header_of_parts ranks0254 checkedSlots0254
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0254.rawTestPair ranks0254 u)) pairs0_0254 pairs1_0254 pairs2_0254 pairs3_0254 pairs4_0254 pairs5_0254 pairs6_0254 pairs7_0254)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0254.tailWindow) tail_0_0254 tail_1_0254 tail_2_0254 tail_3_0254 tail_4_0254 tail_5_0254 tail_6_0254 tail_7_0254 tail_8_0254 tail_9_0254 tail_10_0254 tail_11_0254 tail_12_0254 tail_13_0254 tail_14_0254 tail_15_0254)

private def state0254_0000 : PriceSearch.SearchPosition := ⟨4,8,[(2,1,4),(7,0,1),(3,0,3),(5,0,2)],[0,1,4,6],905969664⟩

private theorem verified0254_0000 : state0254_0000.Tested ledger0254 ranks0254 :=
  by decide +kernel

private def state0254_0001 : PriceSearch.SearchPosition := ⟨5,8,[(2,1,4),(7,0,1),(3,0,3)],[0,1,4,5,6],708575232⟩

private def saved0254_0001 : PriceSearch.Saved ledger0254 ranks0254 :=
  PriceSearch.Saved.insert state0254_0000 verified0254_0000 (
    PriceSearch.Saved.empty ledger0254 ranks0254)

private theorem verified0254_0001 : state0254_0001.Tested ledger0254 ranks0254 :=
  saved0254_0001.completes state0254_0001 (by decide +kernel)

private def state0254_0002 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,4),(7,0,1),(3,0,8)],[0,1,4,5,6],655491072⟩

private theorem verified0254_0002 : state0254_0002.Tested ledger0254 ranks0254 :=
  by decide +kernel

private def state0254_0003 : PriceSearch.SearchPosition := ⟨5,8,[(2,1,4),(7,0,1),(3,0,4)],[0,1,4,5,6],653524992⟩

private theorem verified0254_0003 : state0254_0003.Tested ledger0254 ranks0254 :=
  by decide +kernel

private def state0254_0004 : PriceSearch.SearchPosition := ⟨5,8,[(2,1,4),(7,0,1),(3,0,6)],[0,1,4,5,6],649592832⟩

private theorem verified0254_0004 : state0254_0004.Tested ledger0254 ranks0254 :=
  by decide +kernel

private def state0254_0005 : PriceSearch.SearchPosition := ⟨6,8,[(2,1,4),(7,0,1)],[0,1,3,4,5,6],496238592⟩

private def saved0254_0005 : PriceSearch.Saved ledger0254 ranks0254 :=
  PriceSearch.Saved.insert state0254_0001 verified0254_0001 (
    PriceSearch.Saved.insert state0254_0002 verified0254_0002 (
    PriceSearch.Saved.insert state0254_0003 verified0254_0003 (
    PriceSearch.Saved.insert state0254_0004 verified0254_0004 (
    PriceSearch.Saved.empty ledger0254 ranks0254))))

private theorem verified0254_0005 : state0254_0005.Tested ledger0254 ranks0254 :=
  saved0254_0005.completes state0254_0005 (by decide +kernel)

private def state0254_0006 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,8)],[0,1,3,4,5,6,7],203292672⟩

private theorem verified0254_0006 : state0254_0006.Tested ledger0254 ranks0254 :=
  by decide +kernel

private def state0254_0007 : PriceSearch.SearchPosition := ⟨7,8,[(2,1,4)],[0,1,3,4,5,6,7],252444672⟩

private def saved0254_0007 : PriceSearch.Saved ledger0254 ranks0254 :=
  PriceSearch.Saved.insert state0254_0005 verified0254_0005 (
    PriceSearch.Saved.empty ledger0254 ranks0254)

private theorem verified0254_0007 : state0254_0007.Tested ledger0254 ranks0254 :=
  saved0254_0007.completes state0254_0007 (by decide +kernel)

private def state0254_0008 : PriceSearch.SearchPosition := ⟨7,8,[(2,1,3)],[0,1,3,4,5,6,7],213123072⟩

private theorem verified0254_0008 : state0254_0008.Tested ledger0254 ranks0254 :=
  by decide +kernel

private def state0254_0009 : PriceSearch.SearchPosition := ⟨7,8,[(2,1,7)],[0,1,3,4,5,6,7],201326592⟩

private theorem verified0254_0009 : state0254_0009.Tested ledger0254 ranks0254 :=
  by decide +kernel

private def state0254_0010 : PriceSearch.SearchPosition := ⟨7,8,[(2,1,2)],[0,1,3,4,5,6,7],213123072⟩

private theorem verified0254_0010 : state0254_0010.Tested ledger0254 ranks0254 :=
  by decide +kernel

private def state0254_0011 : PriceSearch.SearchPosition := ledger0254.rootPosition

private def saved0254_0011 : PriceSearch.Saved ledger0254 ranks0254 :=
  PriceSearch.Saved.insert state0254_0006 verified0254_0006 (
    PriceSearch.Saved.insert state0254_0007 verified0254_0007 (
    PriceSearch.Saved.insert state0254_0008 verified0254_0008 (
    PriceSearch.Saved.insert state0254_0009 verified0254_0009 (
    PriceSearch.Saved.insert state0254_0010 verified0254_0010 (
    PriceSearch.Saved.empty ledger0254 ranks0254)))))

private theorem verified0254_0011 : state0254_0011.Tested ledger0254 ranks0254 :=
  saved0254_0011.completes state0254_0011 (by decide +kernel)

theorem covered0254 : ledger0254.Certificate :=
  ledger0254.certificate_search ranks0254 checkedHeader0254 verified0254_0011

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0239 : ledger0239.sortedSlot ranks0239 0=true :=
  by decide +kernel

private theorem ordered_1_0239 : ledger0239.sortedSlot ranks0239 1=true :=
  by decide +kernel

private theorem ordered_2_0239 : ledger0239.sortedSlot ranks0239 2=true :=
  by decide +kernel

private theorem ordered_3_0239 : ledger0239.sortedSlot ranks0239 3=true :=
  by decide +kernel

private theorem ordered_4_0239 : ledger0239.sortedSlot ranks0239 4=true :=
  by decide +kernel

private theorem ordered_5_0239 : ledger0239.sortedSlot ranks0239 5=true :=
  by decide +kernel

private theorem ordered_6_0239 : ledger0239.sortedSlot ranks0239 6=true :=
  by decide +kernel

private theorem ordered_7_0239 : ledger0239.sortedSlot ranks0239 7=true :=
  by decide +kernel

private theorem names_0_0239 : ledger0239.coveredSlot ranks0239 0=true :=
  by decide +kernel

private theorem names_1_0239 : ledger0239.coveredSlot ranks0239 1=true :=
  by decide +kernel

private theorem names_2_0239 : ledger0239.coveredSlot ranks0239 2=true :=
  by decide +kernel

private theorem names_3_0239 : ledger0239.coveredSlot ranks0239 3=true :=
  by decide +kernel

private theorem names_4_0239 : ledger0239.coveredSlot ranks0239 4=true :=
  by decide +kernel

private theorem names_5_0239 : ledger0239.coveredSlot ranks0239 5=true :=
  by decide +kernel

private theorem names_6_0239 : ledger0239.coveredSlot ranks0239 6=true :=
  by decide +kernel

private theorem names_7_0239 : ledger0239.coveredSlot ranks0239 7=true :=
  by decide +kernel

private theorem checkedSlots0239 : ledger0239.slotChecks ranks0239=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0239.sortedSlot ranks0239 u && ledger0239.coveredSlot ranks0239 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0239,names_0_0239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0239,names_1_0239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0239,names_2_0239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0239,names_3_0239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0239,names_4_0239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0239,names_5_0239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0239,names_6_0239⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0239,names_7_0239⟩)

private theorem pair0_1_0239 : ledger0239.rawTestPair ranks0239 0 1=true :=
  by decide +kernel

private theorem pair0_2_0239 : ledger0239.rawTestPair ranks0239 0 2=true :=
  by decide +kernel

private theorem pair0_3_0239 : ledger0239.rawTestPair ranks0239 0 3=true :=
  by decide +kernel

private theorem pair0_4_0239 : ledger0239.rawTestPair ranks0239 0 4=true :=
  by decide +kernel

private theorem pair0_5_0239 : ledger0239.rawTestPair ranks0239 0 5=true :=
  by decide +kernel

private theorem pair0_6_0239 : ledger0239.rawTestPair ranks0239 0 6=true :=
  by decide +kernel

private theorem pair0_7_0239 : ledger0239.rawTestPair ranks0239 0 7=true :=
  by decide +kernel

private theorem pairs0_0239 : (List.finRange 8).all (ledger0239.rawTestPair ranks0239 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0239.rawTestPair ranks0239 0)
    (by decide +kernel) pair0_1_0239 pair0_2_0239 pair0_3_0239 pair0_4_0239 pair0_5_0239 pair0_6_0239 pair0_7_0239

private theorem pairs1_0239 : (List.finRange 8).all (ledger0239.rawTestPair ranks0239 1)=true :=
  by decide +kernel

private theorem pairs2_0239 : (List.finRange 8).all (ledger0239.rawTestPair ranks0239 2)=true :=
  by decide +kernel

private theorem pairs3_0239 : (List.finRange 8).all (ledger0239.rawTestPair ranks0239 3)=true :=
  by decide +kernel

private theorem pairs4_0239 : (List.finRange 8).all (ledger0239.rawTestPair ranks0239 4)=true :=
  by decide +kernel

private theorem pairs5_0239 : (List.finRange 8).all (ledger0239.rawTestPair ranks0239 5)=true :=
  by decide +kernel

private theorem pairs6_0239 : (List.finRange 8).all (ledger0239.rawTestPair ranks0239 6)=true :=
  by decide +kernel

private theorem pairs7_0239 : (List.finRange 8).all (ledger0239.rawTestPair ranks0239 7)=true :=
  by decide +kernel

private theorem tail_0_0239 : ledger0239.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0239 : ledger0239.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0239 : ledger0239.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0239 : ledger0239.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0239 : ledger0239.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0239 : ledger0239.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0239 : ledger0239.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0239 : ledger0239.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0239 : ledger0239.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0239 : ledger0239.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0239 : ledger0239.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0239 : ledger0239.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0239 : ledger0239.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0239 : ledger0239.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0239 : ledger0239.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0239 : ledger0239.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0239 : ledger0239.searchHeader ranks0239=true :=
  ledger0239.header_of_parts ranks0239 checkedSlots0239
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0239.rawTestPair ranks0239 u)) pairs0_0239 pairs1_0239 pairs2_0239 pairs3_0239 pairs4_0239 pairs5_0239 pairs6_0239 pairs7_0239)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0239.tailWindow) tail_0_0239 tail_1_0239 tail_2_0239 tail_3_0239 tail_4_0239 tail_5_0239 tail_6_0239 tail_7_0239 tail_8_0239 tail_9_0239 tail_10_0239 tail_11_0239 tail_12_0239 tail_13_0239 tail_14_0239 tail_15_0239)

private def state0239_0000 : PriceSearch.SearchPosition := ⟨2,9,[(5,0,4),(6,1,4),(3,0,1),(1,0,2),(2,1,2),(4,1,3)],[0,7],1349124096⟩

private theorem verified0239_0000 : state0239_0000.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0001 : PriceSearch.SearchPosition := ⟨3,9,[(5,0,4),(6,1,4),(3,0,1),(1,0,2),(2,1,2)],[0,4,7],1158414336⟩

private def saved0239_0001 : PriceSearch.Saved ledger0239 ranks0239 :=
  PriceSearch.Saved.insert state0239_0000 verified0239_0000 (
    PriceSearch.Saved.empty ledger0239 ranks0239)

private theorem verified0239_0001 : state0239_0001.Tested ledger0239 ranks0239 :=
  saved0239_0001.completes state0239_0001 (by decide +kernel)

private def state0239_0002 : PriceSearch.SearchPosition := ⟨4,9,[(5,0,4),(6,1,4),(3,0,1),(1,0,2)],[0,2,4,7],927596544⟩

private def saved0239_0002 : PriceSearch.Saved ledger0239 ranks0239 :=
  PriceSearch.Saved.insert state0239_0001 verified0239_0001 (
    PriceSearch.Saved.empty ledger0239 ranks0239)

private theorem verified0239_0002 : state0239_0002.Tested ledger0239 ranks0239 :=
  saved0239_0002.completes state0239_0002 (by decide +kernel)

private def state0239_0003 : PriceSearch.SearchPosition := ⟨4,9,[(5,0,4),(6,1,4),(3,0,1),(1,0,7)],[0,2,4,7],872546304⟩

private theorem verified0239_0003 : state0239_0003.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0004 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(6,1,4),(3,0,1),(1,0,9)],[0,2,4,7],868614144⟩

private theorem verified0239_0004 : state0239_0004.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0005 : PriceSearch.SearchPosition := ⟨5,9,[(5,0,4),(6,1,4),(3,0,1)],[0,1,2,4,7],693633024⟩

private def saved0239_0005 : PriceSearch.Saved ledger0239 ranks0239 :=
  PriceSearch.Saved.insert state0239_0002 verified0239_0002 (
    PriceSearch.Saved.insert state0239_0003 verified0239_0003 (
    PriceSearch.Saved.insert state0239_0004 verified0239_0004 (
    PriceSearch.Saved.empty ledger0239 ranks0239)))

private theorem verified0239_0005 : state0239_0005.Tested ledger0239 ranks0239 :=
  saved0239_0005.completes state0239_0005 (by decide +kernel)

private def state0239_0006 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,4),(6,1,4)],[0,1,2,3,4,7],457703424⟩

private def saved0239_0006 : PriceSearch.Saved ledger0239 ranks0239 :=
  PriceSearch.Saved.insert state0239_0005 verified0239_0005 (
    PriceSearch.Saved.empty ledger0239 ranks0239)

private theorem verified0239_0006 : state0239_0006.Tested ledger0239 ranks0239 :=
  saved0239_0006.completes state0239_0006 (by decide +kernel)

private def state0239_0007 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,4),(6,1,5)],[0,1,2,3,4,7],401866752⟩

private theorem verified0239_0007 : state0239_0007.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0008 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(6,1,9)],[0,1,2,3,4,7],397934592⟩

private theorem verified0239_0008 : state0239_0008.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0009 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,4),(6,1,6)],[0,1,2,3,4,7],401866752⟩

private theorem verified0239_0009 : state0239_0009.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0010 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,4),(6,1,8)],[0,1,2,3,4,7],394002432⟩

private theorem verified0239_0010 : state0239_0010.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0011 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,4)],[0,1,2,3,4,6,7],230817792⟩

private def saved0239_0011 : PriceSearch.Saved ledger0239 ranks0239 :=
  PriceSearch.Saved.insert state0239_0006 verified0239_0006 (
    PriceSearch.Saved.insert state0239_0007 verified0239_0007 (
    PriceSearch.Saved.insert state0239_0008 verified0239_0008 (
    PriceSearch.Saved.insert state0239_0009 verified0239_0009 (
    PriceSearch.Saved.insert state0239_0010 verified0239_0010 (
    PriceSearch.Saved.empty ledger0239 ranks0239)))))

private theorem verified0239_0011 : state0239_0011.Tested ledger0239 ranks0239 :=
  saved0239_0011.completes state0239_0011 (by decide +kernel)

private def state0239_0012 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,9)],[0,1,2,3,4,6,7],205258752⟩

private theorem verified0239_0012 : state0239_0012.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0013 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,6)],[0,1,2,3,4,6,7],205258752⟩

private theorem verified0239_0013 : state0239_0013.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0014 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,5)],[0,1,2,3,4,6,7],205258752⟩

private theorem verified0239_0014 : state0239_0014.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0015 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,1)],[0,1,2,3,4,6,7],205258752⟩

private theorem verified0239_0015 : state0239_0015.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0016 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,8)],[0,1,2,3,4,6,7],201326592⟩

private theorem verified0239_0016 : state0239_0016.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0017 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,7)],[0,1,2,3,4,6,7],201326592⟩

private theorem verified0239_0017 : state0239_0017.Tested ledger0239 ranks0239 :=
  by decide +kernel

private def state0239_0018 : PriceSearch.SearchPosition := ledger0239.rootPosition

private def saved0239_0018 : PriceSearch.Saved ledger0239 ranks0239 :=
  PriceSearch.Saved.insert state0239_0011 verified0239_0011 (
    PriceSearch.Saved.insert state0239_0012 verified0239_0012 (
    PriceSearch.Saved.insert state0239_0013 verified0239_0013 (
    PriceSearch.Saved.insert state0239_0014 verified0239_0014 (
    PriceSearch.Saved.insert state0239_0015 verified0239_0015 (
    PriceSearch.Saved.insert state0239_0016 verified0239_0016 (
    PriceSearch.Saved.insert state0239_0017 verified0239_0017 (
    PriceSearch.Saved.empty ledger0239 ranks0239)))))))

private theorem verified0239_0018 : state0239_0018.Tested ledger0239 ranks0239 :=
  saved0239_0018.completes state0239_0018 (by decide +kernel)

theorem covered0239 : ledger0239.Certificate :=
  ledger0239.certificate_search ranks0239 checkedHeader0239 verified0239_0018

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0238_0000 : PriceSearch.SearchPosition := ⟨1,9,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3),(5,0,4),(6,1,8)],[0],1546125312⟩

theorem verified0238_0000 : state0238_0000.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0001 : PriceSearch.SearchPosition := ⟨1,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3),(5,0,4),(6,1,4)],[0],1585446912⟩

theorem verified0238_0001 : state0238_0001.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0002 : PriceSearch.SearchPosition := ⟨1,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3),(5,0,4),(6,1,5)],[0],1542193152⟩

theorem verified0238_0002 : state0238_0002.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0003 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3),(5,0,4)],[0,6],1404567552⟩

private def saved0238_0003 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0000 verified0238_0000 (
    PriceSearch.Saved.insert state0238_0001 verified0238_0001 (
    PriceSearch.Saved.insert state0238_0002 verified0238_0002 (
    PriceSearch.Saved.empty ledger0238 ranks0238)))

theorem verified0238_0003 : state0238_0003.Tested ledger0238 ranks0238 :=
  saved0238_0003.completes state0238_0003 (by decide +kernel)

def state0238_0004 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3),(5,0,8)],[0,6],1365245952⟩

theorem verified0238_0004 : state0238_0004.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0005 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3),(5,0,5)],[0,6],1361313792⟩

theorem verified0238_0005 : state0238_0005.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0006 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3),(5,0,6)],[0,6],1361313792⟩

theorem verified0238_0006 : state0238_0006.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0007 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3),(5,0,7)],[0,6],1361313792⟩

theorem verified0238_0007 : state0238_0007.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0008 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,3)],[0,5,6],1207959552⟩

private def saved0238_0008 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0003 verified0238_0003 (
    PriceSearch.Saved.insert state0238_0004 verified0238_0004 (
    PriceSearch.Saved.insert state0238_0005 verified0238_0005 (
    PriceSearch.Saved.insert state0238_0006 verified0238_0006 (
    PriceSearch.Saved.insert state0238_0007 verified0238_0007 (
    PriceSearch.Saved.empty ledger0238 ranks0238)))))

theorem verified0238_0008 : state0238_0008.Tested ledger0238 ranks0238 :=
  saved0238_0008.completes state0238_0008 (by decide +kernel)

def state0238_0009 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,8)],[0,5,6],1133248512⟩

theorem verified0238_0009 : state0238_0009.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0010 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,6)],[0,5,6],1133248512⟩

theorem verified0238_0010 : state0238_0010.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0011 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,5)],[0,5,6],1129316352⟩

theorem verified0238_0011 : state0238_0011.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0012 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,7)],[0,5,6],1133248512⟩

theorem verified0238_0012 : state0238_0012.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0013 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,8,3)],[0,5,6],1107689472⟩

theorem verified0238_0013 : state0238_0013.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0014 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,4,3)],[0,5,6],1101791232⟩

theorem verified0238_0014 : state0238_0014.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0015 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2),(4,1,0)],[0,5,6],1097859072⟩

theorem verified0238_0015 : state0238_0015.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0016 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,2)],[0,4,5,6],972029952⟩

private def saved0238_0016 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0008 verified0238_0008 (
    PriceSearch.Saved.insert state0238_0009 verified0238_0009 (
    PriceSearch.Saved.insert state0238_0010 verified0238_0010 (
    PriceSearch.Saved.insert state0238_0011 verified0238_0011 (
    PriceSearch.Saved.insert state0238_0012 verified0238_0012 (
    PriceSearch.Saved.insert state0238_0013 verified0238_0013 (
    PriceSearch.Saved.insert state0238_0014 verified0238_0014 (
    PriceSearch.Saved.insert state0238_0015 verified0238_0015 (
    PriceSearch.Saved.empty ledger0238 ranks0238))))))))

theorem verified0238_0016 : state0238_0016.Tested ledger0238 ranks0238 :=
  saved0238_0016.completes state0238_0016 (by decide +kernel)

def state0238_0017 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(7,0,3),(2,1,8)],[0,4,5,6],899284992⟩

theorem verified0238_0017 : state0238_0017.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0018 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,5)],[0,4,5,6],899284992⟩

theorem verified0238_0018 : state0238_0018.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0019 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,7)],[0,4,5,6],899284992⟩

theorem verified0238_0019 : state0238_0019.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0020 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,6)],[0,4,5,6],895352832⟩

theorem verified0238_0020 : state0238_0020.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0021 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,4)],[0,4,5,6],885522432⟩

theorem verified0238_0021 : state0238_0021.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0022 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,3),(2,3,2)],[0,4,5,6],854065152⟩

theorem verified0238_0022 : state0238_0022.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0023 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(7,0,3),(2,8,2)],[0,4,5,6],871759872⟩

theorem verified0238_0023 : state0238_0023.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0024 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,3),(2,1,3)],[0,4,5,6],889454592⟩

theorem verified0238_0024 : state0238_0024.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0025 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,2),(7,0,8),(5,0,4)],[0,2,4,6],909115392⟩

theorem verified0238_0025 : state0238_0025.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0026 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,7),(5,0,4)],[0,2,4,6],901251072⟩

theorem verified0238_0026 : state0238_0026.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0027 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,6),(5,0,4)],[0,2,4,6],901251072⟩

theorem verified0238_0027 : state0238_0027.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0028 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,2),(7,0,5),(5,0,4)],[0,2,4,6],897318912⟩

theorem verified0238_0028 : state0238_0028.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0029 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(7,0,8)],[0,2,4,5,6],684982272⟩

private def saved0238_0029 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0025 verified0238_0025 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0029 : state0238_0029.Tested ledger0238 ranks0238 :=
  saved0238_0029.completes state0238_0029 (by decide +kernel)

def state0238_0030 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,0,3)],[0,2,4,5,6],736100352⟩

private def saved0238_0030 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0016 verified0238_0016 (
    PriceSearch.Saved.insert state0238_0017 verified0238_0017 (
    PriceSearch.Saved.insert state0238_0018 verified0238_0018 (
    PriceSearch.Saved.insert state0238_0019 verified0238_0019 (
    PriceSearch.Saved.insert state0238_0020 verified0238_0020 (
    PriceSearch.Saved.insert state0238_0021 verified0238_0021 (
    PriceSearch.Saved.insert state0238_0022 verified0238_0022 (
    PriceSearch.Saved.insert state0238_0023 verified0238_0023 (
    PriceSearch.Saved.insert state0238_0024 verified0238_0024 (
    PriceSearch.Saved.empty ledger0238 ranks0238)))))))))

theorem verified0238_0030 : state0238_0030.Tested ledger0238 ranks0238 :=
  saved0238_0030.completes state0238_0030 (by decide +kernel)

def state0238_0031 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,0,1)],[0,2,4,5,6],673185792⟩

theorem verified0238_0031 : state0238_0031.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0032 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,0,4)],[0,2,4,5,6],677117952⟩

theorem verified0238_0032 : state0238_0032.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0033 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,0,7)],[0,2,4,5,6],681050112⟩

private def saved0238_0033 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0026 verified0238_0026 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0033 : state0238_0033.Tested ledger0238 ranks0238 :=
  saved0238_0033.completes state0238_0033 (by decide +kernel)

def state0238_0034 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,0,6)],[0,2,4,5,6],677117952⟩

private def saved0238_0034 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0027 verified0238_0027 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0034 : state0238_0034.Tested ledger0238 ranks0238 :=
  saved0238_0034.completes state0238_0034 (by decide +kernel)

def state0238_0035 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,0,5)],[0,2,4,5,6],677117952⟩

private def saved0238_0035 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0028 verified0238_0028 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0035 : state0238_0035.Tested ledger0238 ranks0238 :=
  saved0238_0035.completes state0238_0035 (by decide +kernel)

def state0238_0036 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,0,2)],[0,2,4,5,6],669253632⟩

theorem verified0238_0036 : state0238_0036.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0037 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,2,3)],[0,2,4,5,6],610271232⟩

theorem verified0238_0037 : state0238_0037.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0038 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(7,8,3)],[0,2,4,5,6],633864192⟩

theorem verified0238_0038 : state0238_0038.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0039 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,4,3)],[0,2,4,5,6],629932032⟩

theorem verified0238_0039 : state0238_0039.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0040 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,6,3)],[0,2,4,5,6],629932032⟩

theorem verified0238_0040 : state0238_0040.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0041 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,2),(7,1,3)],[0,2,4,5,6],610271232⟩

theorem verified0238_0041 : state0238_0041.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0042 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,3),(5,0,4)],[0,2,4,6,7],665321472⟩

theorem verified0238_0042 : state0238_0042.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0043 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(1,0,8),(5,0,4),(2,1,2)],[0,4,6,7],897318912⟩

theorem verified0238_0043 : state0238_0043.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0044 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,0,8),(5,0,4),(2,1,9)],[0,4,6,7],850132992⟩

theorem verified0238_0044 : state0238_0044.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0045 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,4)],[0,2,4,6,7],681050112⟩

private def saved0238_0045 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0043 verified0238_0043 (
    PriceSearch.Saved.insert state0238_0044 verified0238_0044 (
    PriceSearch.Saved.empty ledger0238 ranks0238))

theorem verified0238_0045 : state0238_0045.Tested ledger0238 ranks0238 :=
  saved0238_0045.completes state0238_0045 (by decide +kernel)

def state0238_0046 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,5)],[0,2,4,6,7],625999872⟩

theorem verified0238_0046 : state0238_0046.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0047 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,6)],[0,2,4,6,7],625999872⟩

theorem verified0238_0047 : state0238_0047.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0048 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,8)],[0,2,4,6,7],622067712⟩

theorem verified0238_0048 : state0238_0048.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0049 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,7)],[0,2,4,6,7],622067712⟩

theorem verified0238_0049 : state0238_0049.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0050 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,8),(5,0,3)],[0,2,4,6,7],622067712⟩

theorem verified0238_0050 : state0238_0050.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0051 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,7),(5,0,4),(7,0,3)],[0,2,4,6],901251072⟩

theorem verified0238_0051 : state0238_0051.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0052 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,7),(5,0,4)],[0,2,4,6,7],673185792⟩

private def saved0238_0052 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0051 verified0238_0051 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0052 : state0238_0052.Tested ledger0238 ranks0238 :=
  saved0238_0052.completes state0238_0052 (by decide +kernel)

def state0238_0053 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,7),(5,0,8)],[0,2,4,6,7],624033792⟩

theorem verified0238_0053 : state0238_0053.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0054 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,7),(5,0,6)],[0,2,4,6,7],622067712⟩

theorem verified0238_0054 : state0238_0054.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0055 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,4),(5,0,4)],[0,2,4,6,7],673185792⟩

theorem verified0238_0055 : state0238_0055.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0056 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,4),(5,0,5)],[0,2,4,6,7],625999872⟩

theorem verified0238_0056 : state0238_0056.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0057 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,4),(5,0,6)],[0,2,4,6,7],622067712⟩

theorem verified0238_0057 : state0238_0057.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0058 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,5),(5,0,4),(7,0,3)],[0,2,4,6],901251072⟩

theorem verified0238_0058 : state0238_0058.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0059 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,5),(5,0,4)],[0,2,4,6,7],673185792⟩

private def saved0238_0059 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0058 verified0238_0058 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0059 : state0238_0059.Tested ledger0238 ranks0238 :=
  saved0238_0059.completes state0238_0059 (by decide +kernel)

def state0238_0060 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,5),(5,0,8)],[0,2,4,6,7],620101632⟩

theorem verified0238_0060 : state0238_0060.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0061 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,1),(5,0,4)],[0,2,4,6,7],669253632⟩

theorem verified0238_0061 : state0238_0061.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0062 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,1),(5,0,8)],[0,2,4,6,7],616169472⟩

theorem verified0238_0062 : state0238_0062.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0063 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(1,0,6),(5,0,4),(7,0,3)],[0,2,4,6],897318912⟩

theorem verified0238_0063 : state0238_0063.Tested ledger0238 ranks0238 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0238_0064 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(1,0,6),(5,0,4)],[0,2,4,6,7],669253632⟩

private def saved0238_0064 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0063 verified0238_0063 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0064 : state0238_0064.Tested ledger0238 ranks0238 :=
  saved0238_0064.completes state0238_0064 (by decide +kernel)

def state0238_0065 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,6),(5,0,8)],[0,2,4,6,7],620101632⟩

theorem verified0238_0065 : state0238_0065.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0066 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],504102912⟩

private def saved0238_0066 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0029 verified0238_0029 (
    PriceSearch.Saved.insert state0238_0030 verified0238_0030 (
    PriceSearch.Saved.insert state0238_0031 verified0238_0031 (
    PriceSearch.Saved.insert state0238_0032 verified0238_0032 (
    PriceSearch.Saved.insert state0238_0033 verified0238_0033 (
    PriceSearch.Saved.insert state0238_0034 verified0238_0034 (
    PriceSearch.Saved.insert state0238_0035 verified0238_0035 (
    PriceSearch.Saved.insert state0238_0036 verified0238_0036 (
    PriceSearch.Saved.insert state0238_0037 verified0238_0037 (
    PriceSearch.Saved.insert state0238_0038 verified0238_0038 (
    PriceSearch.Saved.insert state0238_0039 verified0238_0039 (
    PriceSearch.Saved.insert state0238_0040 verified0238_0040 (
    PriceSearch.Saved.insert state0238_0041 verified0238_0041 (
    PriceSearch.Saved.empty ledger0238 ranks0238)))))))))))))

theorem verified0238_0066 : state0238_0066.Tested ledger0238 ranks0238 :=
  saved0238_0066.completes state0238_0066 (by decide +kernel)

def state0238_0067 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],449052672⟩

private def saved0238_0067 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0064 verified0238_0064 (
    PriceSearch.Saved.insert state0238_0065 verified0238_0065 (
    PriceSearch.Saved.empty ledger0238 ranks0238))

theorem verified0238_0067 : state0238_0067.Tested ledger0238 ranks0238 :=
  saved0238_0067.completes state0238_0067 (by decide +kernel)

def state0238_0068 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],449052672⟩

private def saved0238_0068 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0059 verified0238_0059 (
    PriceSearch.Saved.insert state0238_0060 verified0238_0060 (
    PriceSearch.Saved.empty ledger0238 ranks0238))

theorem verified0238_0068 : state0238_0068.Tested ledger0238 ranks0238 :=
  saved0238_0068.completes state0238_0068 (by decide +kernel)

def state0238_0069 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],433324032⟩

private def saved0238_0069 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0061 verified0238_0061 (
    PriceSearch.Saved.insert state0238_0062 verified0238_0062 (
    PriceSearch.Saved.empty ledger0238 ranks0238))

theorem verified0238_0069 : state0238_0069.Tested ledger0238 ranks0238 :=
  saved0238_0069.completes state0238_0069 (by decide +kernel)

def state0238_0070 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],452984832⟩

private def saved0238_0070 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0052 verified0238_0052 (
    PriceSearch.Saved.insert state0238_0053 verified0238_0053 (
    PriceSearch.Saved.insert state0238_0054 verified0238_0054 (
    PriceSearch.Saved.empty ledger0238 ranks0238)))

theorem verified0238_0070 : state0238_0070.Tested ledger0238 ranks0238 :=
  saved0238_0070.completes state0238_0070 (by decide +kernel)

def state0238_0071 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],458883072⟩

private def saved0238_0071 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0045 verified0238_0045 (
    PriceSearch.Saved.insert state0238_0046 verified0238_0046 (
    PriceSearch.Saved.insert state0238_0047 verified0238_0047 (
    PriceSearch.Saved.insert state0238_0048 verified0238_0048 (
    PriceSearch.Saved.insert state0238_0049 verified0238_0049 (
    PriceSearch.Saved.insert state0238_0050 verified0238_0050 (
    PriceSearch.Saved.empty ledger0238 ranks0238))))))

theorem verified0238_0071 : state0238_0071.Tested ledger0238 ranks0238 :=
  saved0238_0071.completes state0238_0071 (by decide +kernel)

def state0238_0072 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],460849152⟩

private def saved0238_0072 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0055 verified0238_0055 (
    PriceSearch.Saved.insert state0238_0056 verified0238_0056 (
    PriceSearch.Saved.insert state0238_0057 verified0238_0057 (
    PriceSearch.Saved.empty ledger0238 ranks0238)))

theorem verified0238_0072 : state0238_0072.Tested ledger0238 ranks0238 :=
  saved0238_0072.completes state0238_0072 (by decide +kernel)

def state0238_0073 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],449052672⟩

private def saved0238_0073 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0042 verified0238_0042 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0073 : state0238_0073.Tested ledger0238 ranks0238 :=
  saved0238_0073.completes state0238_0073 (by decide +kernel)

def state0238_0074 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],382205952⟩

theorem verified0238_0074 : state0238_0074.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0075 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],397934592⟩

theorem verified0238_0075 : state0238_0075.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0076 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],397934592⟩

theorem verified0238_0076 : state0238_0076.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0077 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],403832832⟩

theorem verified0238_0077 : state0238_0077.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0078 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],382205952⟩

theorem verified0238_0078 : state0238_0078.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0079 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],401866752⟩

theorem verified0238_0079 : state0238_0079.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0080 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],378273792⟩

theorem verified0238_0080 : state0238_0080.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0081 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,7)],[0,2,4,5,6,7],352714752⟩

theorem verified0238_0081 : state0238_0081.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0082 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,8,1)],[0,2,4,5,6,7],352714752⟩

theorem verified0238_0082 : state0238_0082.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0083 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,6,7)],[0,2,4,5,6,7],350748672⟩

theorem verified0238_0083 : state0238_0083.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0084 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,5,1)],[0,2,4,5,6,7],350748672⟩

theorem verified0238_0084 : state0238_0084.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0085 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,4,7)],[0,2,4,5,6,7],350748672⟩

theorem verified0238_0085 : state0238_0085.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0086 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(1,4,1)],[0,2,4,5,6,7],362545152⟩

theorem verified0238_0086 : state0238_0086.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0087 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,3,8)],[0,2,4,5,6,7],338952192⟩

theorem verified0238_0087 : state0238_0087.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0088 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,7),(5,0,4)],[0,1,2,4,6,7],394002432⟩

theorem verified0238_0088 : state0238_0088.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0089 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0238_0089 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0066 verified0238_0066 (
    PriceSearch.Saved.insert state0238_0067 verified0238_0067 (
    PriceSearch.Saved.insert state0238_0068 verified0238_0068 (
    PriceSearch.Saved.insert state0238_0069 verified0238_0069 (
    PriceSearch.Saved.insert state0238_0070 verified0238_0070 (
    PriceSearch.Saved.insert state0238_0071 verified0238_0071 (
    PriceSearch.Saved.insert state0238_0072 verified0238_0072 (
    PriceSearch.Saved.insert state0238_0073 verified0238_0073 (
    PriceSearch.Saved.insert state0238_0074 verified0238_0074 (
    PriceSearch.Saved.insert state0238_0075 verified0238_0075 (
    PriceSearch.Saved.insert state0238_0076 verified0238_0076 (
    PriceSearch.Saved.insert state0238_0077 verified0238_0077 (
    PriceSearch.Saved.insert state0238_0078 verified0238_0078 (
    PriceSearch.Saved.insert state0238_0079 verified0238_0079 (
    PriceSearch.Saved.insert state0238_0080 verified0238_0080 (
    PriceSearch.Saved.insert state0238_0081 verified0238_0081 (
    PriceSearch.Saved.insert state0238_0082 verified0238_0082 (
    PriceSearch.Saved.insert state0238_0083 verified0238_0083 (
    PriceSearch.Saved.insert state0238_0084 verified0238_0084 (
    PriceSearch.Saved.insert state0238_0085 verified0238_0085 (
    PriceSearch.Saved.insert state0238_0086 verified0238_0086 (
    PriceSearch.Saved.insert state0238_0087 verified0238_0087 (
    PriceSearch.Saved.empty ledger0238 ranks0238))))))))))))))))))))))

theorem verified0238_0089 : state0238_0089.Tested ledger0238 ranks0238 :=
  saved0238_0089.completes state0238_0089 (by decide +kernel)

def state0238_0090 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],197394432⟩

theorem verified0238_0090 : state0238_0090.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0091 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],195428352⟩

theorem verified0238_0091 : state0238_0091.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0092 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],205258752⟩

theorem verified0238_0092 : state0238_0092.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0093 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],193462272⟩

theorem verified0238_0093 : state0238_0093.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0094 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],193462272⟩

theorem verified0238_0094 : state0238_0094.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0095 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],185597952⟩

private def saved0238_0095 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0088 verified0238_0088 (
    PriceSearch.Saved.empty ledger0238 ranks0238)

theorem verified0238_0095 : state0238_0095.Tested ledger0238 ranks0238 :=
  saved0238_0095.completes state0238_0095 (by decide +kernel)

def state0238_0096 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],197394432⟩

theorem verified0238_0096 : state0238_0096.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0097 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],158072832⟩

theorem verified0238_0097 : state0238_0097.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0098 : PriceSearch.SearchPosition := ⟨7,8,[(3,2,1)],[0,1,2,4,5,6,7],154140672⟩

theorem verified0238_0098 : state0238_0098.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0099 : PriceSearch.SearchPosition := ⟨7,8,[(3,3,1)],[0,1,2,4,5,6,7],154140672⟩

theorem verified0238_0099 : state0238_0099.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0100 : PriceSearch.SearchPosition := ⟨7,8,[(3,4,1)],[0,1,2,4,5,6,7],158072832⟩

theorem verified0238_0100 : state0238_0100.Tested ledger0238 ranks0238 :=
  by decide +kernel

def state0238_0101 : PriceSearch.SearchPosition := ledger0238.rootPosition

private def saved0238_0101 : PriceSearch.Saved ledger0238 ranks0238 :=
  PriceSearch.Saved.insert state0238_0089 verified0238_0089 (
    PriceSearch.Saved.insert state0238_0090 verified0238_0090 (
    PriceSearch.Saved.insert state0238_0091 verified0238_0091 (
    PriceSearch.Saved.insert state0238_0092 verified0238_0092 (
    PriceSearch.Saved.insert state0238_0093 verified0238_0093 (
    PriceSearch.Saved.insert state0238_0094 verified0238_0094 (
    PriceSearch.Saved.insert state0238_0095 verified0238_0095 (
    PriceSearch.Saved.insert state0238_0096 verified0238_0096 (
    PriceSearch.Saved.insert state0238_0097 verified0238_0097 (
    PriceSearch.Saved.insert state0238_0098 verified0238_0098 (
    PriceSearch.Saved.insert state0238_0099 verified0238_0099 (
    PriceSearch.Saved.insert state0238_0100 verified0238_0100 (
    PriceSearch.Saved.empty ledger0238 ranks0238))))))))))))

theorem verified0238_0101 : state0238_0101.Tested ledger0238 ranks0238 :=
  saved0238_0101.completes state0238_0101 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0238 : ledger0238.sortedSlot ranks0238 0=true :=
  by decide +kernel

private theorem ordered_1_0238 : ledger0238.sortedSlot ranks0238 1=true :=
  by decide +kernel

private theorem ordered_2_0238 : ledger0238.sortedSlot ranks0238 2=true :=
  by decide +kernel

private theorem ordered_3_0238 : ledger0238.sortedSlot ranks0238 3=true :=
  by decide +kernel

private theorem ordered_4_0238 : ledger0238.sortedSlot ranks0238 4=true :=
  by decide +kernel

private theorem ordered_5_0238 : ledger0238.sortedSlot ranks0238 5=true :=
  by decide +kernel

private theorem ordered_6_0238 : ledger0238.sortedSlot ranks0238 6=true :=
  by decide +kernel

private theorem ordered_7_0238 : ledger0238.sortedSlot ranks0238 7=true :=
  by decide +kernel

private theorem names_0_0238 : ledger0238.coveredSlot ranks0238 0=true :=
  by decide +kernel

private theorem names_1_0238 : ledger0238.coveredSlot ranks0238 1=true :=
  by decide +kernel

private theorem names_2_0238 : ledger0238.coveredSlot ranks0238 2=true :=
  by decide +kernel

private theorem names_3_0238 : ledger0238.coveredSlot ranks0238 3=true :=
  by decide +kernel

private theorem names_4_0238 : ledger0238.coveredSlot ranks0238 4=true :=
  by decide +kernel

private theorem names_5_0238 : ledger0238.coveredSlot ranks0238 5=true :=
  by decide +kernel

private theorem names_6_0238 : ledger0238.coveredSlot ranks0238 6=true :=
  by decide +kernel

private theorem names_7_0238 : ledger0238.coveredSlot ranks0238 7=true :=
  by decide +kernel

private theorem checkedSlots0238 : ledger0238.slotChecks ranks0238=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0238.sortedSlot ranks0238 u && ledger0238.coveredSlot ranks0238 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0238,names_0_0238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0238,names_1_0238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0238,names_2_0238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0238,names_3_0238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0238,names_4_0238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0238,names_5_0238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0238,names_6_0238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0238,names_7_0238⟩)

private theorem pair0_1_0238 : ledger0238.rawTestPair ranks0238 0 1=true :=
  by decide +kernel

private theorem pair0_2_0238 : ledger0238.rawTestPair ranks0238 0 2=true :=
  by decide +kernel

private theorem pair0_3_0238 : ledger0238.rawTestPair ranks0238 0 3=true :=
  by decide +kernel

private theorem pair0_4_0238 : ledger0238.rawTestPair ranks0238 0 4=true :=
  by decide +kernel

private theorem pair0_5_0238 : ledger0238.rawTestPair ranks0238 0 5=true :=
  by decide +kernel

private theorem pair0_6_0238 : ledger0238.rawTestPair ranks0238 0 6=true :=
  by decide +kernel

private theorem pair0_7_0238 : ledger0238.rawTestPair ranks0238 0 7=true :=
  by decide +kernel

private theorem pairs0_0238 : (List.finRange 8).all (ledger0238.rawTestPair ranks0238 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0238.rawTestPair ranks0238 0)
    (by decide +kernel) pair0_1_0238 pair0_2_0238 pair0_3_0238 pair0_4_0238 pair0_5_0238 pair0_6_0238 pair0_7_0238

private theorem pairs1_0238 : (List.finRange 8).all (ledger0238.rawTestPair ranks0238 1)=true :=
  by decide +kernel

private theorem pairs2_0238 : (List.finRange 8).all (ledger0238.rawTestPair ranks0238 2)=true :=
  by decide +kernel

private theorem pairs3_0238 : (List.finRange 8).all (ledger0238.rawTestPair ranks0238 3)=true :=
  by decide +kernel

private theorem pairs4_0238 : (List.finRange 8).all (ledger0238.rawTestPair ranks0238 4)=true :=
  by decide +kernel

private theorem pairs5_0238 : (List.finRange 8).all (ledger0238.rawTestPair ranks0238 5)=true :=
  by decide +kernel

private theorem pairs6_0238 : (List.finRange 8).all (ledger0238.rawTestPair ranks0238 6)=true :=
  by decide +kernel

private theorem pairs7_0238 : (List.finRange 8).all (ledger0238.rawTestPair ranks0238 7)=true :=
  by decide +kernel

private theorem tail_0_0238 : ledger0238.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0238 : ledger0238.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0238 : ledger0238.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0238 : ledger0238.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0238 : ledger0238.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0238 : ledger0238.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0238 : ledger0238.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0238 : ledger0238.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0238 : ledger0238.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0238 : ledger0238.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0238 : ledger0238.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0238 : ledger0238.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0238 : ledger0238.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0238 : ledger0238.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0238 : ledger0238.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0238 : ledger0238.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0238 : ledger0238.searchHeader ranks0238=true :=
  ledger0238.header_of_parts ranks0238 checkedSlots0238
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0238.rawTestPair ranks0238 u)) pairs0_0238 pairs1_0238 pairs2_0238 pairs3_0238 pairs4_0238 pairs5_0238 pairs6_0238 pairs7_0238)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0238.tailWindow) tail_0_0238 tail_1_0238 tail_2_0238 tail_3_0238 tail_4_0238 tail_5_0238 tail_6_0238 tail_7_0238 tail_8_0238 tail_9_0238 tail_10_0238 tail_11_0238 tail_12_0238 tail_13_0238 tail_14_0238 tail_15_0238)

theorem covered0238 : ledger0238.Certificate :=
  ledger0238.certificate_search ranks0238 checkedHeader0238 Subtrees.verified0238_0101

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0325 : ledger0325.sortedSlot ranks0325 0=true :=
  by decide +kernel

private theorem ordered_1_0325 : ledger0325.sortedSlot ranks0325 1=true :=
  by decide +kernel

private theorem ordered_2_0325 : ledger0325.sortedSlot ranks0325 2=true :=
  by decide +kernel

private theorem ordered_3_0325 : ledger0325.sortedSlot ranks0325 3=true :=
  by decide +kernel

private theorem ordered_4_0325 : ledger0325.sortedSlot ranks0325 4=true :=
  by decide +kernel

private theorem ordered_5_0325 : ledger0325.sortedSlot ranks0325 5=true :=
  by decide +kernel

private theorem ordered_6_0325 : ledger0325.sortedSlot ranks0325 6=true :=
  by decide +kernel

private theorem ordered_7_0325 : ledger0325.sortedSlot ranks0325 7=true :=
  by decide +kernel

private theorem names_0_0325 : ledger0325.coveredSlot ranks0325 0=true :=
  by decide +kernel

private theorem names_1_0325 : ledger0325.coveredSlot ranks0325 1=true :=
  by decide +kernel

private theorem names_2_0325 : ledger0325.coveredSlot ranks0325 2=true :=
  by decide +kernel

private theorem names_3_0325 : ledger0325.coveredSlot ranks0325 3=true :=
  by decide +kernel

private theorem names_4_0325 : ledger0325.coveredSlot ranks0325 4=true :=
  by decide +kernel

private theorem names_5_0325 : ledger0325.coveredSlot ranks0325 5=true :=
  by decide +kernel

private theorem names_6_0325 : ledger0325.coveredSlot ranks0325 6=true :=
  by decide +kernel

private theorem names_7_0325 : ledger0325.coveredSlot ranks0325 7=true :=
  by decide +kernel

private theorem checkedSlots0325 : ledger0325.slotChecks ranks0325=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0325.sortedSlot ranks0325 u && ledger0325.coveredSlot ranks0325 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0325,names_0_0325⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0325,names_1_0325⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0325,names_2_0325⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0325,names_3_0325⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0325,names_4_0325⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0325,names_5_0325⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0325,names_6_0325⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0325,names_7_0325⟩)

private theorem pair0_2_0325 : ledger0325.rawTestPair ranks0325 0 2=true :=
  by decide +kernel

private theorem pairs0_0325 : (List.finRange 8).all (ledger0325.rawTestPair ranks0325 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0325.rawTestPair ranks0325 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0325 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0325 : (List.finRange 8).all (ledger0325.rawTestPair ranks0325 1)=true :=
  by decide +kernel

private theorem pair2_3_0325 : ledger0325.rawTestPair ranks0325 2 3=true :=
  by decide +kernel

private theorem pair2_4_0325 : ledger0325.rawTestPair ranks0325 2 4=true :=
  by decide +kernel

private theorem pair2_5_0325 : ledger0325.rawTestPair ranks0325 2 5=true :=
  by decide +kernel

private theorem pair2_6_0325 : ledger0325.rawTestPair ranks0325 2 6=true :=
  by decide +kernel

private theorem pair2_7_0325 : ledger0325.rawTestPair ranks0325 2 7=true :=
  by decide +kernel

private theorem pairs2_0325 : (List.finRange 8).all (ledger0325.rawTestPair ranks0325 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0325.rawTestPair ranks0325 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0325 pair2_4_0325 pair2_5_0325 pair2_6_0325 pair2_7_0325

private theorem pairs3_0325 : (List.finRange 8).all (ledger0325.rawTestPair ranks0325 3)=true :=
  by decide +kernel

private theorem pairs4_0325 : (List.finRange 8).all (ledger0325.rawTestPair ranks0325 4)=true :=
  by decide +kernel

private theorem pairs5_0325 : (List.finRange 8).all (ledger0325.rawTestPair ranks0325 5)=true :=
  by decide +kernel

private theorem pairs6_0325 : (List.finRange 8).all (ledger0325.rawTestPair ranks0325 6)=true :=
  by decide +kernel

private theorem pairs7_0325 : (List.finRange 8).all (ledger0325.rawTestPair ranks0325 7)=true :=
  by decide +kernel

private theorem tail_0_0325 : ledger0325.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0325 : ledger0325.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0325 : ledger0325.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0325 : ledger0325.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0325 : ledger0325.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0325 : ledger0325.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0325 : ledger0325.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0325 : ledger0325.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0325 : ledger0325.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0325 : ledger0325.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0325 : ledger0325.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0325 : ledger0325.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0325 : ledger0325.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0325 : ledger0325.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0325 : ledger0325.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0325 : ledger0325.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0325 : ledger0325.searchHeader ranks0325=true :=
  ledger0325.header_of_parts ranks0325 checkedSlots0325
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0325.rawTestPair ranks0325 u)) pairs0_0325 pairs1_0325 pairs2_0325 pairs3_0325 pairs4_0325 pairs5_0325 pairs6_0325 pairs7_0325)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0325.tailWindow) tail_0_0325 tail_1_0325 tail_2_0325 tail_3_0325 tail_4_0325 tail_5_0325 tail_6_0325 tail_7_0325 tail_8_0325 tail_9_0325 tail_10_0325 tail_11_0325 tail_12_0325 tail_13_0325 tail_14_0325 tail_15_0325)

private def state0325_0000 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(5,0,3),(6,1,3),(3,0,2),(0,1,2),(7,0,4)],[2,4],1358905344⟩

private theorem verified0325_0000 : state0325_0000.Tested ledger0325 ranks0325 :=
  by decide +kernel

private def state0325_0001 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(5,0,3),(6,1,3),(3,0,2),(0,1,2)],[2,4,7],1157431296⟩

private def saved0325_0001 : PriceSearch.Saved ledger0325 ranks0325 :=
  PriceSearch.Saved.insert state0325_0000 verified0325_0000 (
    PriceSearch.Saved.empty ledger0325 ranks0325)

private theorem verified0325_0001 : state0325_0001.Tested ledger0325 ranks0325 :=
  saved0325_0001.completes state0325_0001 (by decide +kernel)

private def state0325_0002 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(5,0,3),(6,1,3),(3,0,2)],[0,2,4,7],935079936⟩

private def saved0325_0002 : PriceSearch.Saved ledger0325 ranks0325 :=
  PriceSearch.Saved.insert state0325_0001 verified0325_0001 (
    PriceSearch.Saved.empty ledger0325 ranks0325)

private theorem verified0325_0002 : state0325_0002.Tested ledger0325 ranks0325 :=
  saved0325_0002.completes state0325_0002 (by decide +kernel)

private def state0325_0003 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(5,0,3),(6,1,3)],[0,2,3,4,7],712310784⟩

private def saved0325_0003 : PriceSearch.Saved ledger0325 ranks0325 :=
  PriceSearch.Saved.insert state0325_0002 verified0325_0002 (
    PriceSearch.Saved.empty ledger0325 ranks0325)

private theorem verified0325_0003 : state0325_0003.Tested ledger0325 ranks0325 :=
  saved0325_0003.completes state0325_0003 (by decide +kernel)

private def state0325_0004 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(5,0,3),(6,1,10)],[0,2,3,4,7],647245824⟩

private theorem verified0325_0004 : state0325_0004.Tested ledger0325 ranks0325 :=
  by decide +kernel

private def state0325_0005 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,3)],[0,2,3,4,6,7],485056512⟩

private def saved0325_0005 : PriceSearch.Saved ledger0325 ranks0325 :=
  PriceSearch.Saved.insert state0325_0003 verified0325_0003 (
    PriceSearch.Saved.insert state0325_0004 verified0325_0004 (
    PriceSearch.Saved.empty ledger0325 ranks0325))

private theorem verified0325_0005 : state0325_0005.Tested ledger0325 ranks0325 :=
  saved0325_0005.completes state0325_0005 (by decide +kernel)

private def state0325_0006 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(5,0,10)],[0,2,3,4,6,7],431382528⟩

private theorem verified0325_0006 : state0325_0006.Tested ledger0325 ranks0325 :=
  by decide +kernel

private def state0325_0007 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,6)],[0,2,3,4,6,7],426067968⟩

private theorem verified0325_0007 : state0325_0007.Tested ledger0325 ranks0325 :=
  by decide +kernel

private def state0325_0008 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,5)],[0,2,3,4,6,7],427573248⟩

private theorem verified0325_0008 : state0325_0008.Tested ledger0325 ranks0325 :=
  by decide +kernel

private def state0325_0009 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,8)],[0,2,3,4,6,7],426006528⟩

private theorem verified0325_0009 : state0325_0009.Tested ledger0325 ranks0325 :=
  by decide +kernel

private def state0325_0010 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,1)],[0,2,3,4,5,6,7],258097152⟩

private def saved0325_0010 : PriceSearch.Saved ledger0325 ranks0325 :=
  PriceSearch.Saved.insert state0325_0005 verified0325_0005 (
    PriceSearch.Saved.insert state0325_0006 verified0325_0006 (
    PriceSearch.Saved.insert state0325_0007 verified0325_0007 (
    PriceSearch.Saved.insert state0325_0008 verified0325_0008 (
    PriceSearch.Saved.insert state0325_0009 verified0325_0009 (
    PriceSearch.Saved.empty ledger0325 ranks0325)))))

private theorem verified0325_0010 : state0325_0010.Tested ledger0325 ranks0325 :=
  saved0325_0010.completes state0325_0010 (by decide +kernel)

private def state0325_0011 : PriceSearch.SearchPosition := ledger0325.rootPosition

private def saved0325_0011 : PriceSearch.Saved ledger0325 ranks0325 :=
  PriceSearch.Saved.insert state0325_0010 verified0325_0010 (
    PriceSearch.Saved.empty ledger0325 ranks0325)

private theorem verified0325_0011 : state0325_0011.Tested ledger0325 ranks0325 :=
  saved0325_0011.completes state0325_0011 (by decide +kernel)

theorem covered0325 : ledger0325.Certificate :=
  ledger0325.certificate_search ranks0325 checkedHeader0325 verified0325_0011

end Levine.BookPair.PriceChecks
