import Levine.BookPairPriceData.Part002
import Levine.BookPairPriceData.Part003
import Levine.BookPairPriceData.Part004
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part002
import Levine.BookPairPriceRankData.Part003
import Levine.BookPairPriceRankData.Part004
import Levine.BookPairPriceSlotChecks
import Levine.Quotient.CensusBoolean

namespace Levine.BookPair.Verified.Endpoints.Subtrees
open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0003_0000 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,3),(2,1,2)],[0],1564606464⟩

theorem verified0003_0000 : state0003_0000.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0001 : PriceSearch.SearchPosition := ⟨1,11,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,3),(2,1,10)],[0],1511620608⟩

theorem verified0003_0001 : state0003_0001.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0002 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,3),(2,1,7)],[0],1508671488⟩

theorem verified0003_0002 : state0003_0002.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0003 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,3),(2,1,9)],[0],1508671488⟩

theorem verified0003_0003 : state0003_0003.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0004 : PriceSearch.SearchPosition := ⟨1,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,3),(2,1,5)],[0],1508179968⟩

theorem verified0003_0004 : state0003_0004.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0005 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,3)],[0,2],1374093312⟩

private def saved0003_0005 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0000 verified0003_0000 (
    PriceSearch.Saved.insert state0003_0001 verified0003_0001 (
    PriceSearch.Saved.insert state0003_0002 verified0003_0002 (
    PriceSearch.Saved.insert state0003_0003 verified0003_0003 (
    PriceSearch.Saved.insert state0003_0004 verified0003_0004 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))))

theorem verified0003_0005 : state0003_0005.Tested ledger0003 ranks0003 :=
  saved0003_0005.completes state0003_0005 (by decide +kernel)

def state0003_0006 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,10)],[0,2],1309704192⟩

theorem verified0003_0006 : state0003_0006.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0007 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,7)],[0,2],1307246592⟩

theorem verified0003_0007 : state0003_0007.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0008 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,9)],[0,2],1307246592⟩

theorem verified0003_0008 : state0003_0008.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0009 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,8)],[0,2],1306263552⟩

theorem verified0003_0009 : state0003_0009.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0010 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,5)],[0,2],1305280512⟩

theorem verified0003_0010 : state0003_0010.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0011 : PriceSearch.SearchPosition := ⟨2,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(7,0,6)],[0,2],1305280512⟩

theorem verified0003_0011 : state0003_0011.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0012 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4)],[0,2,7],1156841472⟩

private def saved0003_0012 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0005 verified0003_0005 (
    PriceSearch.Saved.insert state0003_0006 verified0003_0006 (
    PriceSearch.Saved.insert state0003_0007 verified0003_0007 (
    PriceSearch.Saved.insert state0003_0008 verified0003_0008 (
    PriceSearch.Saved.insert state0003_0009 verified0003_0009 (
    PriceSearch.Saved.insert state0003_0010 verified0003_0010 (
    PriceSearch.Saved.insert state0003_0011 verified0003_0011 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))))))

theorem verified0003_0012 : state0003_0012.Tested ledger0003 ranks0003 :=
  saved0003_0012.completes state0003_0012 (by decide +kernel)

def state0003_0013 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,10)],[0,2,7],1084096512⟩

theorem verified0003_0013 : state0003_0013.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0014 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,7)],[0,2,7],1081147392⟩

theorem verified0003_0014 : state0003_0014.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0015 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,9)],[0,2,7],1081147392⟩

theorem verified0003_0015 : state0003_0015.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0016 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,8)],[0,2,7],1080164352⟩

theorem verified0003_0016 : state0003_0016.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0017 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,5)],[0,2,7],1079181312⟩

theorem verified0003_0017 : state0003_0017.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0018 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,6)],[0,2,7],1079181312⟩

theorem verified0003_0018 : state0003_0018.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0019 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,2)],[0,2,7],1072300032⟩

theorem verified0003_0019 : state0003_0019.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0020 : PriceSearch.SearchPosition := ⟨3,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,3)],[0,2,7],1078198272⟩

theorem verified0003_0020 : state0003_0020.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0021 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,2)],[0,2,6,7],923860992⟩

private def saved0003_0021 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0012 verified0003_0012 (
    PriceSearch.Saved.insert state0003_0013 verified0003_0013 (
    PriceSearch.Saved.insert state0003_0014 verified0003_0014 (
    PriceSearch.Saved.insert state0003_0015 verified0003_0015 (
    PriceSearch.Saved.insert state0003_0016 verified0003_0016 (
    PriceSearch.Saved.insert state0003_0017 verified0003_0017 (
    PriceSearch.Saved.insert state0003_0018 verified0003_0018 (
    PriceSearch.Saved.insert state0003_0019 verified0003_0019 (
    PriceSearch.Saved.insert state0003_0020 verified0003_0020 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))))))))

theorem verified0003_0021 : state0003_0021.Tested ledger0003 ranks0003 :=
  saved0003_0021.completes state0003_0021 (by decide +kernel)

def state0003_0022 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(1,0,10)],[0,2,6,7],875692032⟩

theorem verified0003_0022 : state0003_0022.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0023 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,1)],[0,2,6,7],879624192⟩

theorem verified0003_0023 : state0003_0023.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0024 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,7)],[0,2,6,7],872742912⟩

theorem verified0003_0024 : state0003_0024.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0025 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,9)],[0,2,6,7],872742912⟩

theorem verified0003_0025 : state0003_0025.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0026 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,5)],[0,2,6,7],871759872⟩

theorem verified0003_0026 : state0003_0026.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0027 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,6)],[0,2,6,7],871759872⟩

theorem verified0003_0027 : state0003_0027.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0028 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,8)],[0,2,6,7],868810752⟩

theorem verified0003_0028 : state0003_0028.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0029 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,4)],[0,2,6,7],857014272⟩

theorem verified0003_0029 : state0003_0029.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0030 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,0,3)],[0,2,6,7],872742912⟩

theorem verified0003_0030 : state0003_0030.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0031 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,4,2)],[0,2,6,7],822607872⟩

theorem verified0003_0031 : state0003_0031.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0032 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,4),(1,10,2)],[0,2,6,7],816709632⟩

theorem verified0003_0032 : state0003_0032.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0033 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,3,2)],[0,2,6,7],814743552⟩

theorem verified0003_0033 : state0003_0033.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0034 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,4),(1,5,2)],[0,2,6,7],813760512⟩

theorem verified0003_0034 : state0003_0034.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0035 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(6,1,4)],[0,1,2,7],881590272⟩

theorem verified0003_0035 : state0003_0035.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0036 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,3),(5,0,10),(6,1,10)],[0,1,2,7],860356608⟩

theorem verified0003_0036 : state0003_0036.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0037 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,7),(6,1,4)],[0,1,2,7],878641152⟩

theorem verified0003_0037 : state0003_0037.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0038 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,9),(6,1,4)],[0,1,2,7],878641152⟩

theorem verified0003_0038 : state0003_0038.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0039 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,8),(1,0,2)],[0,2,6,7],871759872⟩

theorem verified0003_0039 : state0003_0039.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0040 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,5),(1,0,2)],[0,2,6,7],870776832⟩

theorem verified0003_0040 : state0003_0040.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0041 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,3),(5,0,6),(1,0,2)],[0,2,6,7],870776832⟩

theorem verified0003_0041 : state0003_0041.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0042 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,3)],[0,1,2,6,7],665321472⟩

theorem verified0003_0042 : state0003_0042.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0043 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,1)],[0,1,2,6,7],656474112⟩

theorem verified0003_0043 : state0003_0043.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0044 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,4)],[0,1,2,6,7],722337792⟩

private def saved0003_0044 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0021 verified0003_0021 (
    PriceSearch.Saved.insert state0003_0022 verified0003_0022 (
    PriceSearch.Saved.insert state0003_0023 verified0003_0023 (
    PriceSearch.Saved.insert state0003_0024 verified0003_0024 (
    PriceSearch.Saved.insert state0003_0025 verified0003_0025 (
    PriceSearch.Saved.insert state0003_0026 verified0003_0026 (
    PriceSearch.Saved.insert state0003_0027 verified0003_0027 (
    PriceSearch.Saved.insert state0003_0028 verified0003_0028 (
    PriceSearch.Saved.insert state0003_0029 verified0003_0029 (
    PriceSearch.Saved.insert state0003_0030 verified0003_0030 (
    PriceSearch.Saved.insert state0003_0031 verified0003_0031 (
    PriceSearch.Saved.insert state0003_0032 verified0003_0032 (
    PriceSearch.Saved.insert state0003_0033 verified0003_0033 (
    PriceSearch.Saved.insert state0003_0034 verified0003_0034 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))))))))))))

theorem verified0003_0044 : state0003_0044.Tested ledger0003 ranks0003 :=
  saved0003_0044.completes state0003_0044 (by decide +kernel)

def state0003_0045 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,0,10)],[0,1,2,6,7],666304512⟩

private def saved0003_0045 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0035 verified0003_0035 (
    PriceSearch.Saved.insert state0003_0036 verified0003_0036 (
    PriceSearch.Saved.empty ledger0003 ranks0003))

theorem verified0003_0045 : state0003_0045.Tested ledger0003 ranks0003 :=
  saved0003_0045.completes state0003_0045 (by decide +kernel)

def state0003_0046 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,2)],[0,1,2,6,7],651558912⟩

theorem verified0003_0046 : state0003_0046.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0047 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,7)],[0,1,2,6,7],663355392⟩

private def saved0003_0047 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0037 verified0003_0037 (
    PriceSearch.Saved.empty ledger0003 ranks0003)

theorem verified0003_0047 : state0003_0047.Tested ledger0003 ranks0003 :=
  saved0003_0047.completes state0003_0047 (by decide +kernel)

def state0003_0048 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,9)],[0,1,2,6,7],663355392⟩

private def saved0003_0048 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0038 verified0003_0038 (
    PriceSearch.Saved.empty ledger0003 ranks0003)

theorem verified0003_0048 : state0003_0048.Tested ledger0003 ranks0003 :=
  saved0003_0048.completes state0003_0048 (by decide +kernel)

def state0003_0049 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,8)],[0,1,2,6,7],660406272⟩

private def saved0003_0049 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0039 verified0003_0039 (
    PriceSearch.Saved.empty ledger0003 ranks0003)

theorem verified0003_0049 : state0003_0049.Tested ledger0003 ranks0003 :=
  saved0003_0049.completes state0003_0049 (by decide +kernel)

def state0003_0050 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,5)],[0,1,2,6,7],659423232⟩

private def saved0003_0050 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0040 verified0003_0040 (
    PriceSearch.Saved.empty ledger0003 ranks0003)

theorem verified0003_0050 : state0003_0050.Tested ledger0003 ranks0003 :=
  saved0003_0050.completes state0003_0050 (by decide +kernel)

def state0003_0051 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,0,6)],[0,1,2,6,7],659423232⟩

private def saved0003_0051 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0041 verified0003_0041 (
    PriceSearch.Saved.empty ledger0003 ranks0003)

theorem verified0003_0051 : state0003_0051.Tested ledger0003 ranks0003 :=
  saved0003_0051.completes state0003_0051 (by decide +kernel)

def state0003_0052 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,1,4)],[0,1,2,6,7],596508672⟩

theorem verified0003_0052 : state0003_0052.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0053 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,3),(5,10,4)],[0,1,2,6,7],612237312⟩

theorem verified0003_0053 : state0003_0053.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0054 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,2,4)],[0,1,2,6,7],619118592⟩

theorem verified0003_0054 : state0003_0054.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0055 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,7,4)],[0,1,2,6,7],608305152⟩

theorem verified0003_0055 : state0003_0055.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0056 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,9,4)],[0,1,2,6,7],608305152⟩

theorem verified0003_0056 : state0003_0056.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0057 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,3),(5,5,4)],[0,1,2,6,7],605356032⟩

theorem verified0003_0057 : state0003_0057.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0058 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,4),(6,1,4)],[0,1,2,5,7],661389312⟩

theorem verified0003_0058 : state0003_0058.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0059 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,4),(6,1,3)],[0,1,2,5,7],639762432⟩

theorem verified0003_0059 : state0003_0059.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0060 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,4),(6,1,10)],[0,1,2,5,7],624033792⟩

theorem verified0003_0060 : state0003_0060.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0061 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,4),(6,1,7)],[0,1,2,5,7],621084672⟩

theorem verified0003_0061 : state0003_0061.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0062 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,4),(6,1,9)],[0,1,2,5,7],621084672⟩

theorem verified0003_0062 : state0003_0062.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0063 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,4),(6,1,8)],[0,1,2,5,7],618135552⟩

theorem verified0003_0063 : state0003_0063.Tested ledger0003 ranks0003 :=
  by decide +kernel

end Levine.BookPair.Verified.Endpoints.Subtrees

namespace Levine.BookPair.Verified.Endpoints.Subtrees
open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0003_0064 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,2),(6,1,4)],[0,1,2,5,7],655491072⟩

theorem verified0003_0064 : state0003_0064.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0065 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(6,1,4),(1,0,2)],[0,2,5,7],879624192⟩

theorem verified0003_0065 : state0003_0065.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0066 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(4,1,10),(6,1,4),(1,0,1)],[0,2,5,7],833421312⟩

theorem verified0003_0066 : state0003_0066.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0067 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(6,1,4)],[0,1,2,5,7],665321472⟩

private def saved0003_0067 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0065 verified0003_0065 (
    PriceSearch.Saved.insert state0003_0066 verified0003_0066 (
    PriceSearch.Saved.empty ledger0003 ranks0003))

theorem verified0003_0067 : state0003_0067.Tested ledger0003 ranks0003 :=
  saved0003_0067.completes state0003_0067 (by decide +kernel)

def state0003_0068 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(4,1,10),(6,1,11)],[0,1,2,5,7],612974592⟩

theorem verified0003_0068 : state0003_0068.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0069 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(6,1,7)],[0,1,2,5,7],610271232⟩

theorem verified0003_0069 : state0003_0069.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0070 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(6,1,9)],[0,1,2,5,7],610271232⟩

theorem verified0003_0070 : state0003_0070.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0071 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(6,1,3)],[0,1,2,5,7],624033792⟩

theorem verified0003_0071 : state0003_0071.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0072 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,10),(6,1,8)],[0,1,2,5,7],607322112⟩

theorem verified0003_0072 : state0003_0072.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0073 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,0),(6,1,4)],[0,1,2,5,7],654508032⟩

theorem verified0003_0073 : state0003_0073.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0074 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(4,1,0),(6,1,10)],[0,1,2,5,7],607322112⟩

theorem verified0003_0074 : state0003_0074.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0075 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,7),(1,0,2),(6,1,4)],[0,2,5,7],876675072⟩

theorem verified0003_0075 : state0003_0075.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0076 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,7),(1,0,2)],[0,2,5,6,7],653524992⟩

private def saved0003_0076 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0075 verified0003_0075 (
    PriceSearch.Saved.empty ledger0003 ranks0003)

theorem verified0003_0076 : state0003_0076.Tested ledger0003 ranks0003 :=
  saved0003_0076.completes state0003_0076 (by decide +kernel)

def state0003_0077 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,7),(1,0,7)],[0,2,5,6,7],588644352⟩

theorem verified0003_0077 : state0003_0077.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0078 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,7),(1,0,4)],[0,2,5,6,7],580780032⟩

theorem verified0003_0078 : state0003_0078.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0079 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,7),(1,0,1)],[0,2,5,6,7],617152512⟩

theorem verified0003_0079 : state0003_0079.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0080 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(4,1,9),(1,0,2),(6,1,4)],[0,2,5,7],876675072⟩

theorem verified0003_0080 : state0003_0080.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0081 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,9),(1,0,2)],[0,2,5,6,7],653524992⟩

private def saved0003_0081 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0080 verified0003_0080 (
    PriceSearch.Saved.empty ledger0003 ranks0003)

theorem verified0003_0081 : state0003_0081.Tested ledger0003 ranks0003 :=
  saved0003_0081.completes state0003_0081 (by decide +kernel)

def state0003_0082 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,9),(1,0,9)],[0,2,5,6,7],588644352⟩

theorem verified0003_0082 : state0003_0082.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0083 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,9),(1,0,4)],[0,2,5,6,7],580780032⟩

theorem verified0003_0083 : state0003_0083.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0084 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,9),(1,0,1)],[0,2,5,6,7],617152512⟩

theorem verified0003_0084 : state0003_0084.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0085 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,8),(1,0,2)],[0,2,5,6,7],650575872⟩

theorem verified0003_0085 : state0003_0085.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0086 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,8),(1,0,5)],[0,2,5,6,7],596508672⟩

theorem verified0003_0086 : state0003_0086.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0087 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,8),(1,0,6)],[0,2,5,6,7],596508672⟩

theorem verified0003_0087 : state0003_0087.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0088 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,8),(1,0,8)],[0,2,5,6,7],582746112⟩

theorem verified0003_0088 : state0003_0088.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0089 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,5),(1,0,2)],[0,2,5,6,7],649592832⟩

theorem verified0003_0089 : state0003_0089.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0090 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,5),(1,0,8)],[0,2,5,6,7],592576512⟩

theorem verified0003_0090 : state0003_0090.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0091 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,5),(1,0,5)],[0,2,5,6,7],583729152⟩

theorem verified0003_0091 : state0003_0091.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0092 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,6),(1,0,2)],[0,2,5,6,7],649592832⟩

theorem verified0003_0092 : state0003_0092.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0093 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,6),(1,0,8)],[0,2,5,6,7],592576512⟩

theorem verified0003_0093 : state0003_0093.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0094 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,6),(1,0,6)],[0,2,5,6,7],583729152⟩

theorem verified0003_0094 : state0003_0094.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0095 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],445120512⟩

private def saved0003_0095 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0076 verified0003_0076 (
    PriceSearch.Saved.insert state0003_0077 verified0003_0077 (
    PriceSearch.Saved.insert state0003_0078 verified0003_0078 (
    PriceSearch.Saved.insert state0003_0079 verified0003_0079 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))

theorem verified0003_0095 : state0003_0095.Tested ledger0003 ranks0003 :=
  saved0003_0095.completes state0003_0095 (by decide +kernel)

def state0003_0096 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,9)],[0,1,2,5,6,7],445120512⟩

private def saved0003_0096 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0081 verified0003_0081 (
    PriceSearch.Saved.insert state0003_0082 verified0003_0082 (
    PriceSearch.Saved.insert state0003_0083 verified0003_0083 (
    PriceSearch.Saved.insert state0003_0084 verified0003_0084 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))

theorem verified0003_0096 : state0003_0096.Tested ledger0003 ranks0003 :=
  saved0003_0096.completes state0003_0096 (by decide +kernel)

def state0003_0097 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],457900032⟩

private def saved0003_0097 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0058 verified0003_0058 (
    PriceSearch.Saved.insert state0003_0059 verified0003_0059 (
    PriceSearch.Saved.insert state0003_0060 verified0003_0060 (
    PriceSearch.Saved.insert state0003_0061 verified0003_0061 (
    PriceSearch.Saved.insert state0003_0062 verified0003_0062 (
    PriceSearch.Saved.insert state0003_0063 verified0003_0063 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))))

theorem verified0003_0097 : state0003_0097.Tested ledger0003 ranks0003 :=
  saved0003_0097.completes state0003_0097 (by decide +kernel)

def state0003_0098 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],499187712⟩

private def saved0003_0098 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0042 verified0003_0042 (
    PriceSearch.Saved.insert state0003_0043 verified0003_0043 (
    PriceSearch.Saved.insert state0003_0044 verified0003_0044 (
    PriceSearch.Saved.insert state0003_0045 verified0003_0045 (
    PriceSearch.Saved.insert state0003_0046 verified0003_0046 (
    PriceSearch.Saved.insert state0003_0047 verified0003_0047 (
    PriceSearch.Saved.insert state0003_0048 verified0003_0048 (
    PriceSearch.Saved.insert state0003_0049 verified0003_0049 (
    PriceSearch.Saved.insert state0003_0050 verified0003_0050 (
    PriceSearch.Saved.insert state0003_0051 verified0003_0051 (
    PriceSearch.Saved.insert state0003_0052 verified0003_0052 (
    PriceSearch.Saved.insert state0003_0053 verified0003_0053 (
    PriceSearch.Saved.insert state0003_0054 verified0003_0054 (
    PriceSearch.Saved.insert state0003_0055 verified0003_0055 (
    PriceSearch.Saved.insert state0003_0056 verified0003_0056 (
    PriceSearch.Saved.insert state0003_0057 verified0003_0057 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))))))))))))))

theorem verified0003_0098 : state0003_0098.Tested ledger0003 ranks0003 :=
  saved0003_0098.completes state0003_0098 (by decide +kernel)

def state0003_0099 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,0)],[0,1,2,5,6,7],427425792⟩

private def saved0003_0099 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0073 verified0003_0073 (
    PriceSearch.Saved.insert state0003_0074 verified0003_0074 (
    PriceSearch.Saved.empty ledger0003 ranks0003))

theorem verified0003_0099 : state0003_0099.Tested ledger0003 ranks0003 :=
  saved0003_0099.completes state0003_0099 (by decide +kernel)

def state0003_0100 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,2)],[0,1,2,5,6,7],453967872⟩

private def saved0003_0100 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0064 verified0003_0064 (
    PriceSearch.Saved.empty ledger0003 ranks0003)

theorem verified0003_0100 : state0003_0100.Tested ledger0003 ranks0003 :=
  saved0003_0100.completes state0003_0100 (by decide +kernel)

def state0003_0101 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],440205312⟩

private def saved0003_0101 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0089 verified0003_0089 (
    PriceSearch.Saved.insert state0003_0090 verified0003_0090 (
    PriceSearch.Saved.insert state0003_0091 verified0003_0091 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))

theorem verified0003_0101 : state0003_0101.Tested ledger0003 ranks0003 :=
  saved0003_0101.completes state0003_0101 (by decide +kernel)

def state0003_0102 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,6)],[0,1,2,5,6,7],440205312⟩

private def saved0003_0102 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0092 verified0003_0092 (
    PriceSearch.Saved.insert state0003_0093 verified0003_0093 (
    PriceSearch.Saved.insert state0003_0094 verified0003_0094 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))

theorem verified0003_0102 : state0003_0102.Tested ledger0003 ranks0003 :=
  saved0003_0102.completes state0003_0102 (by decide +kernel)

def state0003_0103 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,1,10)],[0,1,2,5,6,7],448069632⟩

private def saved0003_0103 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0067 verified0003_0067 (
    PriceSearch.Saved.insert state0003_0068 verified0003_0068 (
    PriceSearch.Saved.insert state0003_0069 verified0003_0069 (
    PriceSearch.Saved.insert state0003_0070 verified0003_0070 (
    PriceSearch.Saved.insert state0003_0071 verified0003_0071 (
    PriceSearch.Saved.insert state0003_0072 verified0003_0072 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))))

theorem verified0003_0103 : state0003_0103.Tested ledger0003 ranks0003 :=
  saved0003_0103.completes state0003_0103 (by decide +kernel)

def state0003_0104 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],441188352⟩

private def saved0003_0104 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0085 verified0003_0085 (
    PriceSearch.Saved.insert state0003_0086 verified0003_0086 (
    PriceSearch.Saved.insert state0003_0087 verified0003_0087 (
    PriceSearch.Saved.insert state0003_0088 verified0003_0088 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))

theorem verified0003_0104 : state0003_0104.Tested ledger0003 ranks0003 :=
  saved0003_0104.completes state0003_0104 (by decide +kernel)

def state0003_0105 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,3)],[0,1,2,5,6,7],387612672⟩

theorem verified0003_0105 : state0003_0105.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0106 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,2,3)],[0,1,2,5,6,7],387121152⟩

theorem verified0003_0106 : state0003_0106.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0107 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,7,3)],[0,1,2,5,6,7],383188992⟩

theorem verified0003_0107 : state0003_0107.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0108 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,9,3)],[0,1,2,5,6,7],383188992⟩

theorem verified0003_0108 : state0003_0108.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0109 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,0,3)],[0,1,2,5,6,7],373358592⟩

theorem verified0003_0109 : state0003_0109.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0110 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,5,3)],[0,1,2,5,6,7],380239872⟩

theorem verified0003_0110 : state0003_0110.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0111 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,6,3)],[0,1,2,5,6,7],380239872⟩

theorem verified0003_0111 : state0003_0111.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0112 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,8,3)],[0,1,2,5,6,7],380239872⟩

theorem verified0003_0112 : state0003_0112.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0113 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,4,3)],[0,1,2,5,6,7],373358592⟩

theorem verified0003_0113 : state0003_0113.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0114 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,7,4)],[0,1,2,5,6,7],342884352⟩

theorem verified0003_0114 : state0003_0114.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0115 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,9,4)],[0,1,2,5,6,7],342884352⟩

theorem verified0003_0115 : state0003_0115.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0116 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,8,4)],[0,1,2,5,6,7],340918272⟩

theorem verified0003_0116 : state0003_0116.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0117 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,0)],[0,1,2,5,6,7],341901312⟩

theorem verified0003_0117 : state0003_0117.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0118 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,4)],[0,1,2,5,6,7],345341952⟩

theorem verified0003_0118 : state0003_0118.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0119 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,2,4)],[0,1,2,5,6,7],345833472⟩

theorem verified0003_0119 : state0003_0119.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0120 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,2,0)],[0,1,2,5,6,7],338952192⟩

theorem verified0003_0120 : state0003_0120.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0121 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,2,10)],[0,1,2,5,6,7],330596352⟩

theorem verified0003_0121 : state0003_0121.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0122 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,5)],[0,1,2,5,6,7],336003072⟩

theorem verified0003_0122 : state0003_0122.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0123 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,6)],[0,1,2,5,6,7],336003072⟩

theorem verified0003_0123 : state0003_0123.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0124 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,5,4)],[0,1,2,5,6,7],336003072⟩

theorem verified0003_0124 : state0003_0124.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0125 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,6,4)],[0,1,2,5,6,7],336003072⟩

theorem verified0003_0125 : state0003_0125.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0126 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,7,0)],[0,1,2,5,6,7],336003072⟩

theorem verified0003_0126 : state0003_0126.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0127 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,9,0)],[0,1,2,5,6,7],336003072⟩

theorem verified0003_0127 : state0003_0127.Tested ledger0003 ranks0003 :=
  by decide +kernel

end Levine.BookPair.Verified.Endpoints.Subtrees

namespace Levine.BookPair.Verified.Endpoints.Subtrees
open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0003_0128 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,7)],[0,1,2,5,6,7],333545472⟩

theorem verified0003_0128 : state0003_0128.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0129 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,9)],[0,1,2,5,6,7],333545472⟩

theorem verified0003_0129 : state0003_0129.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0130 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(4,10,8)],[0,1,2,5,6,7],335511552⟩

theorem verified0003_0130 : state0003_0130.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0131 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,7,5)],[0,1,2,5,6,7],334036992⟩

theorem verified0003_0131 : state0003_0131.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0132 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,9,6)],[0,1,2,5,6,7],334036992⟩

theorem verified0003_0132 : state0003_0132.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0133 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,1),(5,0,3)],[0,2,4,6,7],668073984⟩

theorem verified0003_0133 : state0003_0133.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0134 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,1),(5,0,4)],[0,2,4,6,7],629932032⟩

theorem verified0003_0134 : state0003_0134.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0135 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,1),(5,0,1)],[0,2,4,6,7],611254272⟩

theorem verified0003_0135 : state0003_0135.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0136 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,1)],[0,2,4,5,6,7],432340992⟩

private def saved0003_0136 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0133 verified0003_0133 (
    PriceSearch.Saved.insert state0003_0134 verified0003_0134 (
    PriceSearch.Saved.insert state0003_0135 verified0003_0135 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))

theorem verified0003_0136 : state0003_0136.Tested ledger0003 ranks0003 :=
  saved0003_0136.completes state0003_0136 (by decide +kernel)

def state0003_0137 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,3)],[0,2,4,5,6,7],395968512⟩

theorem verified0003_0137 : state0003_0137.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0138 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,2)],[0,2,4,5,6,7],387121152⟩

theorem verified0003_0138 : state0003_0138.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0139 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,10)],[0,2,4,5,6,7],386629632⟩

theorem verified0003_0139 : state0003_0139.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0140 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,7)],[0,2,4,5,6,7],384172032⟩

theorem verified0003_0140 : state0003_0140.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0141 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,9)],[0,2,4,5,6,7],384172032⟩

theorem verified0003_0141 : state0003_0141.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0142 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,5)],[0,2,4,5,6,7],382205952⟩

theorem verified0003_0142 : state0003_0142.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0143 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,6)],[0,2,4,5,6,7],382205952⟩

theorem verified0003_0143 : state0003_0143.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0144 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,4)],[0,2,4,5,6,7],415629312⟩

theorem verified0003_0144 : state0003_0144.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0145 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,2)],[0,2,4,5,6,7],411697152⟩

theorem verified0003_0145 : state0003_0145.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0146 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(4,1,10)],[0,2,5,6,7],596508672⟩

theorem verified0003_0146 : state0003_0146.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0147 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(4,1,0)],[0,2,5,6,7],596508672⟩

theorem verified0003_0147 : state0003_0147.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0148 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(4,1,3)],[0,2,5,6,7],619118592⟩

theorem verified0003_0148 : state0003_0148.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0149 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(4,1,7)],[0,2,5,6,7],593559552⟩

theorem verified0003_0149 : state0003_0149.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0150 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,2)],[0,2,4,5,6,7],411697152⟩

private def saved0003_0150 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0146 verified0003_0146 (
    PriceSearch.Saved.insert state0003_0147 verified0003_0147 (
    PriceSearch.Saved.insert state0003_0148 verified0003_0148 (
    PriceSearch.Saved.insert state0003_0149 verified0003_0149 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))

theorem verified0003_0150 : state0003_0150.Tested ledger0003 ranks0003 :=
  saved0003_0150.completes state0003_0150 (by decide +kernel)

def state0003_0151 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,1)],[0,2,4,5,6,7],404815872⟩

theorem verified0003_0151 : state0003_0151.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0152 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(1,0,10)],[0,2,4,5,6,7],390070272⟩

theorem verified0003_0152 : state0003_0152.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0153 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,3)],[0,2,4,5,6,7],415629312⟩

theorem verified0003_0153 : state0003_0153.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0154 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,7)],[0,2,4,5,6,7],387121152⟩

theorem verified0003_0154 : state0003_0154.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0155 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,9)],[0,2,4,5,6,7],387121152⟩

theorem verified0003_0155 : state0003_0155.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0156 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,4),(1,0,5)],[0,2,4,5,6,7],385155072⟩

theorem verified0003_0156 : state0003_0156.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0157 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,1)],[0,2,4,5,6,7],399900672⟩

theorem verified0003_0157 : state0003_0157.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0158 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,2)],[0,2,4,5,6,7],400392192⟩

theorem verified0003_0158 : state0003_0158.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0159 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,3)],[0,2,4,5,6,7],388104192⟩

theorem verified0003_0159 : state0003_0159.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0160 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,10),(1,0,10)],[0,2,4,5,6,7],359104512⟩

theorem verified0003_0160 : state0003_0160.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0161 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,2)],[0,2,4,5,6,7],398917632⟩

theorem verified0003_0161 : state0003_0161.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0162 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,1)],[0,2,4,5,6,7],397934592⟩

theorem verified0003_0162 : state0003_0162.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0163 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,3)],[0,2,4,5,6,7],386138112⟩

theorem verified0003_0163 : state0003_0163.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0164 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,2)],[0,2,4,5,6,7],398917632⟩

theorem verified0003_0164 : state0003_0164.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0165 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,1)],[0,2,4,5,6,7],397934592⟩

theorem verified0003_0165 : state0003_0165.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0166 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,0,3)],[0,2,4,5,6,7],386138112⟩

theorem verified0003_0166 : state0003_0166.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0167 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,2)],[0,2,4,5,6,7],395968512⟩

theorem verified0003_0167 : state0003_0167.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0168 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,3)],[0,2,4,5,6,7],383188992⟩

theorem verified0003_0168 : state0003_0168.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0169 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(1,0,1)],[0,2,4,5,6,7],394002432⟩

theorem verified0003_0169 : state0003_0169.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0170 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,2)],[0,2,4,5,6,7],394985472⟩

theorem verified0003_0170 : state0003_0170.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0171 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,1)],[0,2,4,5,6,7],393019392⟩

theorem verified0003_0171 : state0003_0171.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0172 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,3)],[0,2,4,5,6,7],382205952⟩

theorem verified0003_0172 : state0003_0172.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0173 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,2)],[0,2,4,5,6,7],394985472⟩

theorem verified0003_0173 : state0003_0173.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0174 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,1)],[0,2,4,5,6,7],393019392⟩

theorem verified0003_0174 : state0003_0174.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0175 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,3)],[0,2,4,5,6,7],382205952⟩

theorem verified0003_0175 : state0003_0175.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0176 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,1)],[0,1,2,4,5,6,7],156106752⟩

theorem verified0003_0176 : state0003_0176.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0177 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,1)],[0,1,2,4,5,6,7],268173312⟩

private def saved0003_0177 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0095 verified0003_0095 (
    PriceSearch.Saved.insert state0003_0096 verified0003_0096 (
    PriceSearch.Saved.insert state0003_0097 verified0003_0097 (
    PriceSearch.Saved.insert state0003_0098 verified0003_0098 (
    PriceSearch.Saved.insert state0003_0099 verified0003_0099 (
    PriceSearch.Saved.insert state0003_0100 verified0003_0100 (
    PriceSearch.Saved.insert state0003_0101 verified0003_0101 (
    PriceSearch.Saved.insert state0003_0102 verified0003_0102 (
    PriceSearch.Saved.insert state0003_0103 verified0003_0103 (
    PriceSearch.Saved.insert state0003_0104 verified0003_0104 (
    PriceSearch.Saved.insert state0003_0105 verified0003_0105 (
    PriceSearch.Saved.insert state0003_0106 verified0003_0106 (
    PriceSearch.Saved.insert state0003_0107 verified0003_0107 (
    PriceSearch.Saved.insert state0003_0108 verified0003_0108 (
    PriceSearch.Saved.insert state0003_0109 verified0003_0109 (
    PriceSearch.Saved.insert state0003_0110 verified0003_0110 (
    PriceSearch.Saved.insert state0003_0111 verified0003_0111 (
    PriceSearch.Saved.insert state0003_0112 verified0003_0112 (
    PriceSearch.Saved.insert state0003_0113 verified0003_0113 (
    PriceSearch.Saved.insert state0003_0114 verified0003_0114 (
    PriceSearch.Saved.insert state0003_0115 verified0003_0115 (
    PriceSearch.Saved.insert state0003_0116 verified0003_0116 (
    PriceSearch.Saved.insert state0003_0117 verified0003_0117 (
    PriceSearch.Saved.insert state0003_0118 verified0003_0118 (
    PriceSearch.Saved.insert state0003_0119 verified0003_0119 (
    PriceSearch.Saved.insert state0003_0120 verified0003_0120 (
    PriceSearch.Saved.insert state0003_0121 verified0003_0121 (
    PriceSearch.Saved.insert state0003_0122 verified0003_0122 (
    PriceSearch.Saved.insert state0003_0123 verified0003_0123 (
    PriceSearch.Saved.insert state0003_0124 verified0003_0124 (
    PriceSearch.Saved.insert state0003_0125 verified0003_0125 (
    PriceSearch.Saved.insert state0003_0126 verified0003_0126 (
    PriceSearch.Saved.insert state0003_0127 verified0003_0127 (
    PriceSearch.Saved.insert state0003_0128 verified0003_0128 (
    PriceSearch.Saved.insert state0003_0129 verified0003_0129 (
    PriceSearch.Saved.insert state0003_0130 verified0003_0130 (
    PriceSearch.Saved.insert state0003_0131 verified0003_0131 (
    PriceSearch.Saved.insert state0003_0132 verified0003_0132 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))))))))))))))))))))))))))))))))))))

theorem verified0003_0177 : state0003_0177.Tested ledger0003 ranks0003 :=
  saved0003_0177.completes state0003_0177 (by decide +kernel)

def state0003_0178 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,7)],[0,1,2,4,5,6,7],209190912⟩

private def saved0003_0178 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0161 verified0003_0161 (
    PriceSearch.Saved.insert state0003_0162 verified0003_0162 (
    PriceSearch.Saved.insert state0003_0163 verified0003_0163 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))

theorem verified0003_0178 : state0003_0178.Tested ledger0003 ranks0003 :=
  saved0003_0178.completes state0003_0178 (by decide +kernel)

def state0003_0179 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],209190912⟩

private def saved0003_0179 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0164 verified0003_0164 (
    PriceSearch.Saved.insert state0003_0165 verified0003_0165 (
    PriceSearch.Saved.insert state0003_0166 verified0003_0166 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))

theorem verified0003_0179 : state0003_0179.Tested ledger0003 ranks0003 :=
  saved0003_0179.completes state0003_0179 (by decide +kernel)

def state0003_0180 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,4)],[0,1,2,4,5,6,7],216072192⟩

private def saved0003_0180 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0150 verified0003_0150 (
    PriceSearch.Saved.insert state0003_0151 verified0003_0151 (
    PriceSearch.Saved.insert state0003_0152 verified0003_0152 (
    PriceSearch.Saved.insert state0003_0153 verified0003_0153 (
    PriceSearch.Saved.insert state0003_0154 verified0003_0154 (
    PriceSearch.Saved.insert state0003_0155 verified0003_0155 (
    PriceSearch.Saved.insert state0003_0156 verified0003_0156 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))))))

theorem verified0003_0180 : state0003_0180.Tested ledger0003 ranks0003 :=
  saved0003_0180.completes state0003_0180 (by decide +kernel)

def state0003_0181 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,2)],[0,1,2,4,5,6,7],227868672⟩

private def saved0003_0181 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0136 verified0003_0136 (
    PriceSearch.Saved.insert state0003_0137 verified0003_0137 (
    PriceSearch.Saved.insert state0003_0138 verified0003_0138 (
    PriceSearch.Saved.insert state0003_0139 verified0003_0139 (
    PriceSearch.Saved.insert state0003_0140 verified0003_0140 (
    PriceSearch.Saved.insert state0003_0141 verified0003_0141 (
    PriceSearch.Saved.insert state0003_0142 verified0003_0142 (
    PriceSearch.Saved.insert state0003_0143 verified0003_0143 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))))))

theorem verified0003_0181 : state0003_0181.Tested ledger0003 ranks0003 :=
  saved0003_0181.completes state0003_0181 (by decide +kernel)

def state0003_0182 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,8)],[0,1,2,4,5,6,7],205258752⟩

private def saved0003_0182 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0167 verified0003_0167 (
    PriceSearch.Saved.insert state0003_0168 verified0003_0168 (
    PriceSearch.Saved.insert state0003_0169 verified0003_0169 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))

theorem verified0003_0182 : state0003_0182.Tested ledger0003 ranks0003 :=
  saved0003_0182.completes state0003_0182 (by decide +kernel)

def state0003_0183 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],211156992⟩

private def saved0003_0183 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0157 verified0003_0157 (
    PriceSearch.Saved.insert state0003_0158 verified0003_0158 (
    PriceSearch.Saved.insert state0003_0159 verified0003_0159 (
    PriceSearch.Saved.insert state0003_0160 verified0003_0160 (
    PriceSearch.Saved.empty ledger0003 ranks0003))))

theorem verified0003_0183 : state0003_0183.Tested ledger0003 ranks0003 :=
  saved0003_0183.completes state0003_0183 (by decide +kernel)

def state0003_0184 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,5)],[0,1,2,4,5,6,7],204275712⟩

private def saved0003_0184 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0170 verified0003_0170 (
    PriceSearch.Saved.insert state0003_0171 verified0003_0171 (
    PriceSearch.Saved.insert state0003_0172 verified0003_0172 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))

theorem verified0003_0184 : state0003_0184.Tested ledger0003 ranks0003 :=
  saved0003_0184.completes state0003_0184 (by decide +kernel)

def state0003_0185 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,6)],[0,1,2,4,5,6,7],204275712⟩

private def saved0003_0185 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0173 verified0003_0173 (
    PriceSearch.Saved.insert state0003_0174 verified0003_0174 (
    PriceSearch.Saved.insert state0003_0175 verified0003_0175 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))

theorem verified0003_0185 : state0003_0185.Tested ledger0003 ranks0003 :=
  saved0003_0185.completes state0003_0185 (by decide +kernel)

def state0003_0186 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],156106752⟩

theorem verified0003_0186 : state0003_0186.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0187 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,3)],[0,1,2,4,5,6,7],216072192⟩

private def saved0003_0187 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0144 verified0003_0144 (
    PriceSearch.Saved.insert state0003_0145 verified0003_0145 (
    PriceSearch.Saved.empty ledger0003 ranks0003))

theorem verified0003_0187 : state0003_0187.Tested ledger0003 ranks0003 :=
  saved0003_0187.completes state0003_0187 (by decide +kernel)

def state0003_0188 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,1)],[0,1,2,4,5,6,7],152174592⟩

theorem verified0003_0188 : state0003_0188.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0189 : PriceSearch.SearchPosition := ⟨7,10,[(3,9,1)],[0,1,2,4,5,6,7],152174592⟩

theorem verified0003_0189 : state0003_0189.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0190 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,1)],[0,1,2,4,5,6,7],156106752⟩

theorem verified0003_0190 : state0003_0190.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0191 : PriceSearch.SearchPosition := ⟨7,10,[(3,8,1)],[0,1,2,4,5,6,7],144310272⟩

theorem verified0003_0191 : state0003_0191.Tested ledger0003 ranks0003 :=
  by decide +kernel

end Levine.BookPair.Verified.Endpoints.Subtrees

namespace Levine.BookPair.Verified.Endpoints.Subtrees
open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0003_0192 : PriceSearch.SearchPosition := ⟨7,10,[(3,5,1)],[0,1,2,4,5,6,7],142344192⟩

theorem verified0003_0192 : state0003_0192.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0193 : PriceSearch.SearchPosition := ⟨7,10,[(3,6,1)],[0,1,2,4,5,6,7],142344192⟩

theorem verified0003_0193 : state0003_0193.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0194 : PriceSearch.SearchPosition := ⟨7,10,[(3,2,1)],[0,1,2,4,5,6,7],144310272⟩

theorem verified0003_0194 : state0003_0194.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0195 : PriceSearch.SearchPosition := ⟨7,10,[(3,3,2)],[0,1,2,4,5,6,7],113836032⟩

theorem verified0003_0195 : state0003_0195.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0196 : PriceSearch.SearchPosition := ⟨7,10,[(3,4,2)],[0,1,2,4,5,6,7],113836032⟩

theorem verified0003_0196 : state0003_0196.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0197 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,2)],[0,1,2,4,5,6,7],113344512⟩

theorem verified0003_0197 : state0003_0197.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0198 : PriceSearch.SearchPosition := ⟨7,10,[(3,7,2)],[0,1,2,4,5,6,7],111869952⟩

theorem verified0003_0198 : state0003_0198.Tested ledger0003 ranks0003 :=
  by decide +kernel

def state0003_0199 : PriceSearch.SearchPosition := ledger0003.rootPosition

private def saved0003_0199 : PriceSearch.Saved ledger0003 ranks0003 :=
  PriceSearch.Saved.insert state0003_0176 verified0003_0176 (
    PriceSearch.Saved.insert state0003_0177 verified0003_0177 (
    PriceSearch.Saved.insert state0003_0178 verified0003_0178 (
    PriceSearch.Saved.insert state0003_0179 verified0003_0179 (
    PriceSearch.Saved.insert state0003_0180 verified0003_0180 (
    PriceSearch.Saved.insert state0003_0181 verified0003_0181 (
    PriceSearch.Saved.insert state0003_0182 verified0003_0182 (
    PriceSearch.Saved.insert state0003_0183 verified0003_0183 (
    PriceSearch.Saved.insert state0003_0184 verified0003_0184 (
    PriceSearch.Saved.insert state0003_0185 verified0003_0185 (
    PriceSearch.Saved.insert state0003_0186 verified0003_0186 (
    PriceSearch.Saved.insert state0003_0187 verified0003_0187 (
    PriceSearch.Saved.insert state0003_0188 verified0003_0188 (
    PriceSearch.Saved.insert state0003_0189 verified0003_0189 (
    PriceSearch.Saved.insert state0003_0190 verified0003_0190 (
    PriceSearch.Saved.insert state0003_0191 verified0003_0191 (
    PriceSearch.Saved.insert state0003_0192 verified0003_0192 (
    PriceSearch.Saved.insert state0003_0193 verified0003_0193 (
    PriceSearch.Saved.insert state0003_0194 verified0003_0194 (
    PriceSearch.Saved.insert state0003_0195 verified0003_0195 (
    PriceSearch.Saved.insert state0003_0196 verified0003_0196 (
    PriceSearch.Saved.insert state0003_0197 verified0003_0197 (
    PriceSearch.Saved.insert state0003_0198 verified0003_0198 (
    PriceSearch.Saved.empty ledger0003 ranks0003)))))))))))))))))))))))

theorem verified0003_0199 : state0003_0199.Tested ledger0003 ranks0003 :=
  saved0003_0199.completes state0003_0199 (by decide +kernel)

end Levine.BookPair.Verified.Endpoints.Subtrees


namespace Levine.BookPair.Verified.Endpoints
open PriceData
set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0003 : ledger0003.sortedSlot ranks0003 0=true :=
  by kernel_check_true

private theorem ordered_1_0003 : ledger0003.sortedSlot ranks0003 1=true :=
  by kernel_check_true

private theorem ordered_2_0003 : ledger0003.sortedSlot ranks0003 2=true :=
  by kernel_check_true

private theorem ordered_3_0003 : ledger0003.sortedSlot ranks0003 3=true :=
  by kernel_check_true

private theorem ordered_4_0003 : ledger0003.sortedSlot ranks0003 4=true :=
  by kernel_check_true

private theorem ordered_5_0003 : ledger0003.sortedSlot ranks0003 5=true :=
  by kernel_check_true

private theorem ordered_6_0003 : ledger0003.sortedSlot ranks0003 6=true :=
  by kernel_check_true

private theorem ordered_7_0003 : ledger0003.sortedSlot ranks0003 7=true :=
  by kernel_check_true

private theorem names_0_0003 : ledger0003.coveredSlot ranks0003 0=true :=
  by kernel_check_true

private theorem names_1_0003 : ledger0003.coveredSlot ranks0003 1=true :=
  by kernel_check_true

private theorem names_2_0003 : ledger0003.coveredSlot ranks0003 2=true :=
  by kernel_check_true

private theorem names_3_0003 : ledger0003.coveredSlot ranks0003 3=true :=
  by kernel_check_true

private theorem names_4_0003 : ledger0003.coveredSlot ranks0003 4=true :=
  by kernel_check_true

private theorem names_5_0003 : ledger0003.coveredSlot ranks0003 5=true :=
  by kernel_check_true

private theorem names_6_0003 : ledger0003.coveredSlot ranks0003 6=true :=
  by kernel_check_true

private theorem names_7_0003 : ledger0003.coveredSlot ranks0003 7=true :=
  by kernel_check_true

private theorem checkedSlots0003 : ledger0003.slotChecks ranks0003=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0003.sortedSlot ranks0003 u && ledger0003.coveredSlot ranks0003 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0003,names_0_0003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0003,names_1_0003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0003,names_2_0003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0003,names_3_0003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0003,names_4_0003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0003,names_5_0003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0003,names_6_0003⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0003,names_7_0003⟩)

private theorem pair0_2_0003 : ledger0003.rawTestPair ranks0003 0 2=true :=
  by kernel_check_true

private theorem pair0_3_0003 : ledger0003.rawTestPair ranks0003 0 3=true :=
  by kernel_check_true

private theorem pairs0_0003 : (List.finRange 8).all (ledger0003.rawTestPair ranks0003 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0003.rawTestPair ranks0003 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0003 pair0_3_0003 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_0003 : (List.finRange 8).all (ledger0003.rawTestPair ranks0003 1)=true :=
  by kernel_check_true

private theorem pairs2_0003 : (List.finRange 8).all (ledger0003.rawTestPair ranks0003 2)=true :=
  by kernel_check_true

private theorem pairs3_0003 : (List.finRange 8).all (ledger0003.rawTestPair ranks0003 3)=true :=
  by kernel_check_true

private theorem pairs4_0003 : (List.finRange 8).all (ledger0003.rawTestPair ranks0003 4)=true :=
  by kernel_check_true

private theorem pairs5_0003 : (List.finRange 8).all (ledger0003.rawTestPair ranks0003 5)=true :=
  by kernel_check_true

private theorem pairs6_0003 : (List.finRange 8).all (ledger0003.rawTestPair ranks0003 6)=true :=
  by kernel_check_true

private theorem pairs7_0003 : (List.finRange 8).all (ledger0003.rawTestPair ranks0003 7)=true :=
  by kernel_check_true

private theorem tail_0_0003 : ledger0003.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_0003 : ledger0003.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_0003 : ledger0003.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_0003 : ledger0003.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_0003 : ledger0003.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_0003 : ledger0003.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_0003 : ledger0003.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_0003 : ledger0003.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_0003 : ledger0003.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_0003 : ledger0003.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_0003 : ledger0003.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_0003 : ledger0003.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_0003 : ledger0003.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_0003 : ledger0003.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_0003 : ledger0003.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_0003 : ledger0003.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader0003 : ledger0003.searchHeader ranks0003=true :=
  ledger0003.header_of_parts ranks0003 checkedSlots0003
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0003.rawTestPair ranks0003 u)) pairs0_0003 pairs1_0003 pairs2_0003 pairs3_0003 pairs4_0003 pairs5_0003 pairs6_0003 pairs7_0003)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0003.tailWindow) tail_0_0003 tail_1_0003 tail_2_0003 tail_3_0003 tail_4_0003 tail_5_0003 tail_6_0003 tail_7_0003 tail_8_0003 tail_9_0003 tail_10_0003 tail_11_0003 tail_12_0003 tail_13_0003 tail_14_0003 tail_15_0003)

theorem covered0003 : ledger0003.Certificate :=
  ledger0003.certificate_search ranks0003 checkedHeader0003 Subtrees.verified0003_0199

end Levine.BookPair.Verified.Endpoints
