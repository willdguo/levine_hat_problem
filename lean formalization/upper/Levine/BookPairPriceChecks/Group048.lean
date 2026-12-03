import Levine.BookPairPriceData.Part076
import Levine.BookPairPriceData.Part079
import Levine.BookPairPriceData.Part080
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part076
import Levine.BookPairPriceRankData.Part079
import Levine.BookPairPriceRankData.Part080
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8229_0000 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,4),(4,1,5),(5,0,8),(3,0,2),(6,1,7)],[0,2,7],1129439232⟩

theorem verified8229_0000 : state8229_0000.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0001 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(3,0,2)],[0,2,6,7],919928832⟩

private def saved8229_0001 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0000 verified8229_0000 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0001 : state8229_0001.Tested ledger8229 ranks8229 :=
  saved8229_0001.completes state8229_0001 (by decide +kernel)

def state8229_0002 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(3,0,1)],[0,2,6,7],871636992⟩

theorem verified8229_0002 : state8229_0002.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0003 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(4,1,5),(5,0,8),(3,0,9)],[0,2,6,7],867950592⟩

theorem verified8229_0003 : state8229_0003.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0004 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(3,0,4)],[0,2,6,7],870653952⟩

theorem verified8229_0004 : state8229_0004.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0005 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(3,0,5)],[0,2,6,7],865861632⟩

theorem verified8229_0005 : state8229_0005.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0006 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(3,0,7)],[0,2,6,7],865370112⟩

theorem verified8229_0006 : state8229_0006.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0007 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,8)],[0,2,3,6,7],689283072⟩

private def saved8229_0007 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0001 verified8229_0001 (
    PriceSearch.Saved.insert state8229_0002 verified8229_0002 (
    PriceSearch.Saved.insert state8229_0003 verified8229_0003 (
    PriceSearch.Saved.insert state8229_0004 verified8229_0004 (
    PriceSearch.Saved.insert state8229_0005 verified8229_0005 (
    PriceSearch.Saved.insert state8229_0006 verified8229_0006 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))))

theorem verified8229_0007 : state8229_0007.Tested ledger8229 ranks8229 :=
  saved8229_0007.completes state8229_0007 (by decide +kernel)

def state8229_0008 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,5),(5,0,9)],[0,2,3,6,7],653703168⟩

theorem verified8229_0008 : state8229_0008.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0009 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,7)],[0,2,3,6,7],649863168⟩

theorem verified8229_0009 : state8229_0009.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0010 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,6)],[0,2,3,6,7],652996608⟩

theorem verified8229_0010 : state8229_0010.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0011 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,1)],[0,2,3,6,7],650969088⟩

theorem verified8229_0011 : state8229_0011.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0012 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,5)],[0,2,3,6,7],640339968⟩

theorem verified8229_0012 : state8229_0012.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0013 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,3)],[0,2,3,6,7],637108224⟩

theorem verified8229_0013 : state8229_0013.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0014 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,2)],[0,2,3,6,7],654962688⟩

theorem verified8229_0014 : state8229_0014.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0015 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,4)],[0,2,3,6,7],627843072⟩

theorem verified8229_0015 : state8229_0015.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0016 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,4,8)],[0,2,3,6,7],614203392⟩

theorem verified8229_0016 : state8229_0016.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0017 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,5),(5,9,8)],[0,2,3,6,7],601485312⟩

theorem verified8229_0017 : state8229_0017.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0018 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,6,8)],[0,2,3,6,7],596508672⟩

theorem verified8229_0018 : state8229_0018.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0019 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,6),(3,0,2)],[0,2,5,6,7],665038848⟩

theorem verified8229_0019 : state8229_0019.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0020 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,6),(3,0,1)],[0,2,5,6,7],636616704⟩

theorem verified8229_0020 : state8229_0020.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0021 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,0),(3,0,2)],[0,2,5,6,7],666144768⟩

theorem verified8229_0021 : state8229_0021.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0022 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(3,0,2)],[0,2,5,6,7],668639232⟩

theorem verified8229_0022 : state8229_0022.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0023 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(3,0,1)],[0,2,5,6,7],627769344⟩

theorem verified8229_0023 : state8229_0023.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0024 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(4,1,9),(3,0,10)],[0,2,5,6,7],615174144⟩

theorem verified8229_0024 : state8229_0024.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0025 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,7),(3,0,2)],[0,2,5,6,7],666796032⟩

theorem verified8229_0025 : state8229_0025.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0026 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,3),(3,0,2)],[0,2,5,6,7],665161728⟩

theorem verified8229_0026 : state8229_0026.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0027 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,2),(3,0,2)],[0,2,5,6,7],660676608⟩

theorem verified8229_0027 : state8229_0027.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0028 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,4),(3,0,2)],[0,2,5,6,7],659914752⟩

theorem verified8229_0028 : state8229_0028.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0029 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,8),(3,0,2)],[0,2,5,6,7],657481728⟩

theorem verified8229_0029 : state8229_0029.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0030 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,5)],[0,2,3,5,6,7],487391232⟩

private def saved8229_0030 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0007 verified8229_0007 (
    PriceSearch.Saved.insert state8229_0008 verified8229_0008 (
    PriceSearch.Saved.insert state8229_0009 verified8229_0009 (
    PriceSearch.Saved.insert state8229_0010 verified8229_0010 (
    PriceSearch.Saved.insert state8229_0011 verified8229_0011 (
    PriceSearch.Saved.insert state8229_0012 verified8229_0012 (
    PriceSearch.Saved.insert state8229_0013 verified8229_0013 (
    PriceSearch.Saved.insert state8229_0014 verified8229_0014 (
    PriceSearch.Saved.insert state8229_0015 verified8229_0015 (
    PriceSearch.Saved.insert state8229_0016 verified8229_0016 (
    PriceSearch.Saved.insert state8229_0017 verified8229_0017 (
    PriceSearch.Saved.insert state8229_0018 verified8229_0018 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))))))))))

theorem verified8229_0030 : state8229_0030.Tested ledger8229 ranks8229 :=
  saved8229_0030.completes state8229_0030 (by decide +kernel)

def state8229_0031 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,1,9)],[0,2,3,5,6,7],438976512⟩

private def saved8229_0031 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0022 verified8229_0022 (
    PriceSearch.Saved.insert state8229_0023 verified8229_0023 (
    PriceSearch.Saved.insert state8229_0024 verified8229_0024 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))

theorem verified8229_0031 : state8229_0031.Tested ledger8229 ranks8229 :=
  saved8229_0031.completes state8229_0031 (by decide +kernel)

def state8229_0032 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,7)],[0,2,3,5,6,7],436420608⟩

private def saved8229_0032 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0025 verified8229_0025 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0032 : state8229_0032.Tested ledger8229 ranks8229 :=
  saved8229_0032.completes state8229_0032 (by decide +kernel)

def state8229_0033 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,3)],[0,2,3,5,6,7],435560448⟩

private def saved8229_0033 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0026 verified8229_0026 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0033 : state8229_0033.Tested ledger8229 ranks8229 :=
  saved8229_0033.completes state8229_0033 (by decide +kernel)

def state8229_0034 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,0)],[0,2,3,5,6,7],433594368⟩

private def saved8229_0034 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0021 verified8229_0021 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0034 : state8229_0034.Tested ledger8229 ranks8229 :=
  saved8229_0034.completes state8229_0034 (by decide +kernel)

def state8229_0035 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,2)],[0,2,3,5,6,7],433655808⟩

private def saved8229_0035 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0027 verified8229_0027 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0035 : state8229_0035.Tested ledger8229 ranks8229 :=
  saved8229_0035.completes state8229_0035 (by decide +kernel)

def state8229_0036 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,4)],[0,2,3,5,6,7],431357952⟩

private def saved8229_0036 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0028 verified8229_0028 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0036 : state8229_0036.Tested ledger8229 ranks8229 :=
  saved8229_0036.completes state8229_0036 (by decide +kernel)

def state8229_0037 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,6)],[0,2,3,5,6,7],436727808⟩

private def saved8229_0037 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0019 verified8229_0019 (
    PriceSearch.Saved.insert state8229_0020 verified8229_0020 (
    PriceSearch.Saved.empty ledger8229 ranks8229))

theorem verified8229_0037 : state8229_0037.Tested ledger8229 ranks8229 :=
  saved8229_0037.completes state8229_0037 (by decide +kernel)

def state8229_0038 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,8)],[0,2,3,5,6,7],428163072⟩

private def saved8229_0038 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0029 verified8229_0029 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0038 : state8229_0038.Tested ledger8229 ranks8229 :=
  saved8229_0038.completes state8229_0038 (by decide +kernel)

def state8229_0039 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,5)],[0,2,3,5,6,7],382451712⟩

theorem verified8229_0039 : state8229_0039.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0040 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,5)],[0,2,3,5,6,7],382697472⟩

theorem verified8229_0040 : state8229_0040.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0041 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,2,5)],[0,2,3,5,6,7],382820352⟩

theorem verified8229_0041 : state8229_0041.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0042 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,5)],[0,2,3,5,6,7],386076672⟩

theorem verified8229_0042 : state8229_0042.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0043 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,5)],[0,2,3,5,6,7],378028032⟩

theorem verified8229_0043 : state8229_0043.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0044 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,0,5)],[0,2,3,5,6,7],372006912⟩

theorem verified8229_0044 : state8229_0044.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0045 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,6,5)],[0,2,3,5,6,7],371269632⟩

theorem verified8229_0045 : state8229_0045.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0046 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,3,5)],[0,2,3,5,6,7],373235712⟩

theorem verified8229_0046 : state8229_0046.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0047 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,2,6)],[0,2,3,5,6,7],329908224⟩

theorem verified8229_0047 : state8229_0047.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0048 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(4,9,10)],[0,2,3,5,6,7],320345088⟩

theorem verified8229_0048 : state8229_0048.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0049 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,6)],[0,2,3,5,6,7],325853184⟩

theorem verified8229_0049 : state8229_0049.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0050 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,7,9)],[0,2,3,5,6,7],320237568⟩

theorem verified8229_0050 : state8229_0050.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0051 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,6)],[0,2,3,5,6,7],324255744⟩

theorem verified8229_0051 : state8229_0051.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0052 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,6)],[0,2,3,5,6,7],325976064⟩

theorem verified8229_0052 : state8229_0052.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0053 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,8,9)],[0,2,3,5,6,7],322818048⟩

theorem verified8229_0053 : state8229_0053.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0054 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,2)],[0,2,3,5,6,7],320114688⟩

theorem verified8229_0054 : state8229_0054.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0055 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,4,9)],[0,2,3,5,6,7],323708928⟩

theorem verified8229_0055 : state8229_0055.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0056 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,3)],[0,2,3,5,6,7],322658304⟩

theorem verified8229_0056 : state8229_0056.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0057 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,7)],[0,2,3,5,6,7],320446464⟩

theorem verified8229_0057 : state8229_0057.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0058 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,2)],[0,2,3,5,6,7],318210048⟩

theorem verified8229_0058 : state8229_0058.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0059 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,2,9)],[0,2,3,5,6,7],322480128⟩

theorem verified8229_0059 : state8229_0059.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0060 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,0)],[0,2,3,5,6,7],321220608⟩

theorem verified8229_0060 : state8229_0060.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0061 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,4)],[0,2,3,5,6,7],316981248⟩

theorem verified8229_0061 : state8229_0061.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0062 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,3,9)],[0,2,3,5,6,7],317841408⟩

theorem verified8229_0062 : state8229_0062.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0063 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,3)],[0,2,3,5,6,7],323063808⟩

theorem verified8229_0063 : state8229_0063.Tested ledger8229 ranks8229 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8229_0064 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,0)],[0,2,3,5,6,7],321871872⟩

theorem verified8229_0064 : state8229_0064.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0065 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,0,6)],[0,2,3,5,6,7],318603264⟩

theorem verified8229_0065 : state8229_0065.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0066 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,3,6)],[0,2,3,5,6,7],321220608⟩

theorem verified8229_0066 : state8229_0066.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0067 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,7)],[0,2,3,5,6,7],320077824⟩

theorem verified8229_0067 : state8229_0067.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0068 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,3)],[0,2,3,5,6,7],316637184⟩

theorem verified8229_0068 : state8229_0068.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0069 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,4)],[0,2,3,5,6,7],322572288⟩

theorem verified8229_0069 : state8229_0069.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0070 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,6)],[0,2,3,5,6,7],323493888⟩

theorem verified8229_0070 : state8229_0070.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0071 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,7)],[0,2,3,5,6,7],323063808⟩

theorem verified8229_0071 : state8229_0071.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0072 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,3)],[0,2,3,5,6,7],325214208⟩

theorem verified8229_0072 : state8229_0072.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0073 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,2)],[0,2,3,5,6,7],316674048⟩

theorem verified8229_0073 : state8229_0073.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0074 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,0,9)],[0,2,3,5,6,7],319463424⟩

theorem verified8229_0074 : state8229_0074.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0075 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,2,4)],[0,2,3,5,6,7],317657088⟩

theorem verified8229_0075 : state8229_0075.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0076 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,2,7)],[0,2,3,5,6,7],321097728⟩

theorem verified8229_0076 : state8229_0076.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0077 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,2)],[0,2,3,5,6,7],316612608⟩

theorem verified8229_0077 : state8229_0077.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0078 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,8)],[0,2,3,5,6,7],324354048⟩

theorem verified8229_0078 : state8229_0078.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0079 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,3,7)],[0,2,3,5,6,7],320421888⟩

theorem verified8229_0079 : state8229_0079.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0080 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,4)],[0,2,3,5,6,7],316096512⟩

theorem verified8229_0080 : state8229_0080.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0081 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,2,3)],[0,2,3,5,6,7],321343488⟩

theorem verified8229_0081 : state8229_0081.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0082 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,3),(4,1,5),(2,1,3),(3,0,2)],[0,5,6,7],891297792⟩

theorem verified8229_0082 : state8229_0082.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0083 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,3),(4,1,5),(2,1,3),(3,0,1)],[0,5,6,7],868159488⟩

theorem verified8229_0083 : state8229_0083.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0084 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,1,3)],[0,3,5,6,7],680927232⟩

private def saved8229_0084 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0082 verified8229_0082 (
    PriceSearch.Saved.insert state8229_0083 verified8229_0083 (
    PriceSearch.Saved.empty ledger8229 ranks8229))

theorem verified8229_0084 : state8229_0084.Tested ledger8229 ranks8229 :=
  saved8229_0084.completes state8229_0084 (by decide +kernel)

def state8229_0085 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,5),(2,1,9)],[0,3,5,6,7],639694848⟩

theorem verified8229_0085 : state8229_0085.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0086 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,1,8)],[0,3,5,6,7],632659968⟩

theorem verified8229_0086 : state8229_0086.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0087 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,1,4)],[0,3,5,6,7],640339968⟩

theorem verified8229_0087 : state8229_0087.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0088 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,1,6)],[0,3,5,6,7],630325248⟩

theorem verified8229_0088 : state8229_0088.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0089 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,1,0)],[0,3,5,6,7],629833728⟩

theorem verified8229_0089 : state8229_0089.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0090 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,1,5)],[0,3,5,6,7],629833728⟩

theorem verified8229_0090 : state8229_0090.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0091 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,1,2)],[0,3,5,6,7],634687488⟩

theorem verified8229_0091 : state8229_0091.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0092 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,1,7)],[0,3,5,6,7],624893952⟩

theorem verified8229_0092 : state8229_0092.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0093 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,5),(2,9,3)],[0,3,5,6,7],588828672⟩

theorem verified8229_0093 : state8229_0093.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0094 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,5),(2,7,3)],[0,3,5,6,7],585326592⟩

theorem verified8229_0094 : state8229_0094.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0095 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,6),(3,0,2)],[0,2,5,6,7],651952128⟩

theorem verified8229_0095 : state8229_0095.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0096 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,6),(3,0,1)],[0,2,5,6,7],651608064⟩

theorem verified8229_0096 : state8229_0096.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0097 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,9),(3,0,2)],[0,2,5,6,7],647135232⟩

theorem verified8229_0097 : state8229_0097.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0098 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(4,1,9),(3,0,1)],[0,2,5,6,7],632193024⟩

theorem verified8229_0098 : state8229_0098.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0099 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,7),(3,0,2)],[0,2,5,6,7],649224192⟩

theorem verified8229_0099 : state8229_0099.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0100 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,7),(3,0,1)],[0,2,5,6,7],636862464⟩

theorem verified8229_0100 : state8229_0100.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0101 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,3),(3,0,2)],[0,2,5,6,7],648609792⟩

theorem verified8229_0101 : state8229_0101.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0102 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,2)],[0,2,3,5,6,7],423026688⟩

theorem verified8229_0102 : state8229_0102.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0103 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,1,9)],[0,2,3,5,6,7],426958848⟩

private def saved8229_0103 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0097 verified8229_0097 (
    PriceSearch.Saved.insert state8229_0098 verified8229_0098 (
    PriceSearch.Saved.empty ledger8229 ranks8229))

theorem verified8229_0103 : state8229_0103.Tested ledger8229 ranks8229 :=
  saved8229_0103.completes state8229_0103 (by decide +kernel)

def state8229_0104 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,3)],[0,2,3,5,6,7],430989312⟩

private def saved8229_0104 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0101 verified8229_0101 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0104 : state8229_0104.Tested ledger8229 ranks8229 :=
  saved8229_0104.completes state8229_0104 (by decide +kernel)

def state8229_0105 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,5)],[0,2,3,5,6,7],461463552⟩

private def saved8229_0105 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0084 verified8229_0084 (
    PriceSearch.Saved.insert state8229_0085 verified8229_0085 (
    PriceSearch.Saved.insert state8229_0086 verified8229_0086 (
    PriceSearch.Saved.insert state8229_0087 verified8229_0087 (
    PriceSearch.Saved.insert state8229_0088 verified8229_0088 (
    PriceSearch.Saved.insert state8229_0089 verified8229_0089 (
    PriceSearch.Saved.insert state8229_0090 verified8229_0090 (
    PriceSearch.Saved.insert state8229_0091 verified8229_0091 (
    PriceSearch.Saved.insert state8229_0092 verified8229_0092 (
    PriceSearch.Saved.insert state8229_0093 verified8229_0093 (
    PriceSearch.Saved.insert state8229_0094 verified8229_0094 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))))))))))

theorem verified8229_0105 : state8229_0105.Tested ledger8229 ranks8229 :=
  saved8229_0105.completes state8229_0105 (by decide +kernel)

def state8229_0106 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,4)],[0,2,3,5,6,7],410615808⟩

theorem verified8229_0106 : state8229_0106.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0107 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,0)],[0,2,3,5,6,7],419770368⟩

theorem verified8229_0107 : state8229_0107.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0108 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,7)],[0,2,3,5,6,7],430497792⟩

private def saved8229_0108 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0099 verified8229_0099 (
    PriceSearch.Saved.insert state8229_0100 verified8229_0100 (
    PriceSearch.Saved.empty ledger8229 ranks8229))

theorem verified8229_0108 : state8229_0108.Tested ledger8229 ranks8229 :=
  saved8229_0108.completes state8229_0108 (by decide +kernel)

def state8229_0109 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,6)],[0,2,3,5,6,7],430952448⟩

private def saved8229_0109 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0095 verified8229_0095 (
    PriceSearch.Saved.insert state8229_0096 verified8229_0096 (
    PriceSearch.Saved.empty ledger8229 ranks8229))

theorem verified8229_0109 : state8229_0109.Tested ledger8229 ranks8229 :=
  saved8229_0109.completes state8229_0109 (by decide +kernel)

def state8229_0110 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,8)],[0,2,3,5,6,7],412520448⟩

theorem verified8229_0110 : state8229_0110.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0111 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,9,5)],[0,2,3,5,6,7],363773952⟩

theorem verified8229_0111 : state8229_0111.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0112 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,4,5)],[0,2,3,5,6,7],362668032⟩

theorem verified8229_0112 : state8229_0112.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0113 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,2,5)],[0,2,3,5,6,7],362545152⟩

theorem verified8229_0113 : state8229_0113.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0114 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,7,5)],[0,2,3,5,6,7],354926592⟩

theorem verified8229_0114 : state8229_0114.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0115 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,3,5)],[0,2,3,5,6,7],348659712⟩

theorem verified8229_0115 : state8229_0115.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0116 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,8,5)],[0,2,3,5,6,7],358367232⟩

theorem verified8229_0116 : state8229_0116.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0117 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,0,5)],[0,2,3,5,6,7],350625792⟩

theorem verified8229_0117 : state8229_0117.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0118 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,6,5)],[0,2,3,5,6,7],339320832⟩

theorem verified8229_0118 : state8229_0118.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0119 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,9,6)],[0,2,3,5,6,7],326836224⟩

theorem verified8229_0119 : state8229_0119.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0120 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,8,7)],[0,2,3,5,6,7],324747264⟩

theorem verified8229_0120 : state8229_0120.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0121 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,2,6)],[0,2,3,5,6,7],333594624⟩

theorem verified8229_0121 : state8229_0121.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0122 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,8,6)],[0,2,3,5,6,7],328433664⟩

theorem verified8229_0122 : state8229_0122.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0123 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,4,6)],[0,2,3,5,6,7],330153984⟩

theorem verified8229_0123 : state8229_0123.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0124 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,8,3)],[0,2,3,5,6,7],323432448⟩

theorem verified8229_0124 : state8229_0124.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0125 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,0,6)],[0,2,3,5,6,7],325976064⟩

theorem verified8229_0125 : state8229_0125.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0126 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,4,3)],[0,2,3,5,6,7],324722688⟩

theorem verified8229_0126 : state8229_0126.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0127 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,8,9)],[0,2,3,5,6,7],319746048⟩

theorem verified8229_0127 : state8229_0127.Tested ledger8229 ranks8229 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8229_0128 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,4,7)],[0,2,3,5,6,7],322289664⟩

theorem verified8229_0128 : state8229_0128.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0129 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,3),(4,9,10)],[0,2,3,5,6,7],312895488⟩

theorem verified8229_0129 : state8229_0129.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0130 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,3,6)],[0,2,3,5,6,7],320053248⟩

theorem verified8229_0130 : state8229_0130.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0131 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,4,9)],[0,2,3,5,6,7],317810688⟩

theorem verified8229_0131 : state8229_0131.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0132 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,9,3)],[0,2,3,5,6,7],316950528⟩

theorem verified8229_0132 : state8229_0132.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0133 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,9,7)],[0,2,3,5,6,7],317933568⟩

theorem verified8229_0133 : state8229_0133.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0134 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,0,9)],[0,2,3,5,6,7],315752448⟩

theorem verified8229_0134 : state8229_0134.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0135 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(4,2,9)],[0,2,3,5,6,7],316796928⟩

theorem verified8229_0135 : state8229_0135.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0136 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(3,0,2),(2,1,3)],[0,4,5,6,7],655429632⟩

theorem verified8229_0136 : state8229_0136.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0137 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(3,0,2),(2,1,10)],[0,4,5,6,7],612615168⟩

theorem verified8229_0137 : state8229_0137.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0138 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(3,0,2),(2,1,5)],[0,4,5,6,7],612139008⟩

theorem verified8229_0138 : state8229_0138.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0139 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(3,0,2),(2,1,4)],[0,4,5,6,7],606486528⟩

theorem verified8229_0139 : state8229_0139.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0140 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(3,0,2),(2,1,9)],[0,4,5,6,7],606117888⟩

theorem verified8229_0140 : state8229_0140.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0141 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(3,0,2),(2,1,6)],[0,4,5,6,7],604674048⟩

theorem verified8229_0141 : state8229_0141.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0142 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(3,0,2),(2,1,8)],[0,4,5,6,7],604674048⟩

theorem verified8229_0142 : state8229_0142.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0143 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(3,0,2),(2,1,0)],[0,4,5,6,7],614688768⟩

theorem verified8229_0143 : state8229_0143.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0144 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(3,0,1),(5,0,8)],[0,2,4,6,7],639172608⟩

theorem verified8229_0144 : state8229_0144.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0145 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,2)],[0,2,4,5,6,7],448806912⟩

private def saved8229_0145 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0136 verified8229_0136 (
    PriceSearch.Saved.insert state8229_0137 verified8229_0137 (
    PriceSearch.Saved.insert state8229_0138 verified8229_0138 (
    PriceSearch.Saved.insert state8229_0139 verified8229_0139 (
    PriceSearch.Saved.insert state8229_0140 verified8229_0140 (
    PriceSearch.Saved.insert state8229_0141 verified8229_0141 (
    PriceSearch.Saved.insert state8229_0142 verified8229_0142 (
    PriceSearch.Saved.insert state8229_0143 verified8229_0143 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))))))

theorem verified8229_0145 : state8229_0145.Tested ledger8229 ranks8229 :=
  saved8229_0145.completes state8229_0145 (by decide +kernel)

def state8229_0146 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,1)],[0,2,4,5,6,7],421890048⟩

private def saved8229_0146 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0144 verified8229_0144 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0146 : state8229_0146.Tested ledger8229 ranks8229 :=
  saved8229_0146.completes state8229_0146 (by decide +kernel)

def state8229_0147 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,4)],[0,2,4,5,6,7],413442048⟩

theorem verified8229_0147 : state8229_0147.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0148 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(3,0,10)],[0,2,4,5,6,7],405040128⟩

theorem verified8229_0148 : state8229_0148.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0149 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,8)],[0,2,4,5,6,7],404471808⟩

theorem verified8229_0149 : state8229_0149.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0150 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,5)],[0,2,4,5,6,7],397928448⟩

theorem verified8229_0150 : state8229_0150.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0151 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,9)],[0,2,4,5,6,7],398235648⟩

theorem verified8229_0151 : state8229_0151.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0152 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,7)],[0,2,4,5,6,7],397928448⟩

theorem verified8229_0152 : state8229_0152.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0153 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,6)],[0,2,4,5,6,7],404471808⟩

theorem verified8229_0153 : state8229_0153.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0154 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,3)],[0,2,4,5,6,7],382906368⟩

theorem verified8229_0154 : state8229_0154.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0155 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(3,0,2),(4,1,5)],[0,2,5,6,7],666427392⟩

theorem verified8229_0155 : state8229_0155.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0156 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(3,0,2),(4,1,7)],[0,2,5,6,7],625041408⟩

theorem verified8229_0156 : state8229_0156.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0157 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(3,0,2)],[0,2,4,5,6,7],437993472⟩

private def saved8229_0157 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0155 verified8229_0155 (
    PriceSearch.Saved.insert state8229_0156 verified8229_0156 (
    PriceSearch.Saved.empty ledger8229 ranks8229))

theorem verified8229_0157 : state8229_0157.Tested ledger8229 ranks8229 :=
  saved8229_0157.completes state8229_0157 (by decide +kernel)

def state8229_0158 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(3,0,1)],[0,2,4,5,6,7],422559744⟩

theorem verified8229_0158 : state8229_0158.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0159 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(3,0,4)],[0,2,4,5,6,7],416944128⟩

theorem verified8229_0159 : state8229_0159.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0160 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(3,0,9)],[0,2,4,5,6,7],402505728⟩

theorem verified8229_0160 : state8229_0160.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0161 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(3,0,8)],[0,2,4,5,6,7],400601088⟩

theorem verified8229_0161 : state8229_0161.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0162 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(3,0,5)],[0,2,4,5,6,7],396791808⟩

theorem verified8229_0162 : state8229_0162.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0163 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(3,0,7)],[0,2,4,5,6,7],396791808⟩

theorem verified8229_0163 : state8229_0163.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0164 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(3,0,2),(2,1,3)],[0,4,5,6,7],655982592⟩

theorem verified8229_0164 : state8229_0164.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0165 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(3,0,2),(2,1,9)],[0,4,5,6,7],613367808⟩

theorem verified8229_0165 : state8229_0165.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0166 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(3,0,2),(2,1,5)],[0,4,5,6,7],614006784⟩

theorem verified8229_0166 : state8229_0166.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0167 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(3,0,2),(2,1,4)],[0,4,5,6,7],605405184⟩

theorem verified8229_0167 : state8229_0167.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0168 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(3,0,2)],[0,2,4,5,6,7],447332352⟩

private def saved8229_0168 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0164 verified8229_0164 (
    PriceSearch.Saved.insert state8229_0165 verified8229_0165 (
    PriceSearch.Saved.insert state8229_0166 verified8229_0166 (
    PriceSearch.Saved.insert state8229_0167 verified8229_0167 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))

theorem verified8229_0168 : state8229_0168.Tested ledger8229 ranks8229 :=
  saved8229_0168.completes state8229_0168 (by decide +kernel)

def state8229_0169 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(3,0,1)],[0,2,4,5,6,7],419610624⟩

theorem verified8229_0169 : state8229_0169.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0170 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(3,0,4)],[0,2,4,5,6,7],409571328⟩

theorem verified8229_0170 : state8229_0170.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0171 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(3,0,9)],[0,2,4,5,6,7],403734528⟩

theorem verified8229_0171 : state8229_0171.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0172 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(3,0,8)],[0,2,4,5,6,7],404373504⟩

theorem verified8229_0172 : state8229_0172.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0173 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(3,0,5)],[0,2,4,5,6,7],397221888⟩

theorem verified8229_0173 : state8229_0173.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0174 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(3,0,7)],[0,2,4,5,6,7],393412608⟩

theorem verified8229_0174 : state8229_0174.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0175 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(3,0,2),(2,1,3)],[0,4,5,6,7],655982592⟩

theorem verified8229_0175 : state8229_0175.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0176 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(3,0,2),(2,1,9)],[0,4,5,6,7],613367808⟩

theorem verified8229_0176 : state8229_0176.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0177 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(3,0,2)],[0,2,4,5,6,7],447332352⟩

private def saved8229_0177 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0175 verified8229_0175 (
    PriceSearch.Saved.insert state8229_0176 verified8229_0176 (
    PriceSearch.Saved.empty ledger8229 ranks8229))

theorem verified8229_0177 : state8229_0177.Tested ledger8229 ranks8229 :=
  saved8229_0177.completes state8229_0177 (by decide +kernel)

def state8229_0178 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(3,0,1)],[0,2,4,5,6,7],419610624⟩

theorem verified8229_0178 : state8229_0178.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0179 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(3,0,4)],[0,2,4,5,6,7],409571328⟩

theorem verified8229_0179 : state8229_0179.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0180 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(3,0,9)],[0,2,4,5,6,7],403734528⟩

theorem verified8229_0180 : state8229_0180.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0181 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(3,0,8)],[0,2,4,5,6,7],396361728⟩

theorem verified8229_0181 : state8229_0181.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0182 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(3,0,6)],[0,2,4,5,6,7],404373504⟩

theorem verified8229_0182 : state8229_0182.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0183 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(3,0,5)],[0,2,4,5,6,7],393412608⟩

theorem verified8229_0183 : state8229_0183.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0184 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(3,0,2),(2,1,3)],[0,4,5,6,7],648609792⟩

theorem verified8229_0184 : state8229_0184.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0185 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,5),(3,0,2),(2,1,9)],[0,4,5,6,7],605411328⟩

theorem verified8229_0185 : state8229_0185.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0186 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(3,0,2),(2,1,5)],[0,4,5,6,7],597786624⟩

theorem verified8229_0186 : state8229_0186.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0187 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(3,0,2)],[0,2,4,5,6,7],442908672⟩

private def saved8229_0187 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0184 verified8229_0184 (
    PriceSearch.Saved.insert state8229_0185 verified8229_0185 (
    PriceSearch.Saved.insert state8229_0186 verified8229_0186 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))

theorem verified8229_0187 : state8229_0187.Tested ledger8229 ranks8229 :=
  saved8229_0187.completes state8229_0187 (by decide +kernel)

def state8229_0188 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(3,0,1)],[0,2,4,5,6,7],410800128⟩

theorem verified8229_0188 : state8229_0188.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0189 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(3,0,4)],[0,2,4,5,6,7],406192128⟩

theorem verified8229_0189 : state8229_0189.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0190 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(3,0,9)],[0,2,4,5,6,7],397191168⟩

theorem verified8229_0190 : state8229_0190.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0191 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(3,0,8)],[0,2,4,5,6,7],393412608⟩

theorem verified8229_0191 : state8229_0191.Tested ledger8229 ranks8229 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8229_0192 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(3,0,7)],[0,2,4,5,6,7],393596928⟩

theorem verified8229_0192 : state8229_0192.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0193 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(3,0,6)],[0,2,4,5,6,7],397221888⟩

theorem verified8229_0193 : state8229_0193.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0194 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(3,0,2),(2,1,3)],[0,4,5,6,7],648609792⟩

theorem verified8229_0194 : state8229_0194.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0195 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(3,0,2),(2,1,5)],[0,4,5,6,7],606793728⟩

theorem verified8229_0195 : state8229_0195.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0196 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(3,0,2),(2,1,9)],[0,4,5,6,7],605411328⟩

theorem verified8229_0196 : state8229_0196.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0197 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(3,0,2)],[0,2,4,5,6,7],442908672⟩

private def saved8229_0197 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0194 verified8229_0194 (
    PriceSearch.Saved.insert state8229_0195 verified8229_0195 (
    PriceSearch.Saved.insert state8229_0196 verified8229_0196 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))

theorem verified8229_0197 : state8229_0197.Tested ledger8229 ranks8229 :=
  saved8229_0197.completes state8229_0197 (by decide +kernel)

def state8229_0198 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(3,0,1)],[0,2,4,5,6,7],410800128⟩

theorem verified8229_0198 : state8229_0198.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0199 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(3,0,4)],[0,2,4,5,6,7],406192128⟩

theorem verified8229_0199 : state8229_0199.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0200 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(3,0,9)],[0,2,4,5,6,7],397191168⟩

theorem verified8229_0200 : state8229_0200.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0201 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(3,0,8)],[0,2,4,5,6,7],397221888⟩

theorem verified8229_0201 : state8229_0201.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0202 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(3,0,5)],[0,2,4,5,6,7],393596928⟩

theorem verified8229_0202 : state8229_0202.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0203 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(3,0,6)],[0,2,4,5,6,7],393412608⟩

theorem verified8229_0203 : state8229_0203.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0204 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(4,1,5)],[0,2,5,6,7],651706368⟩

theorem verified8229_0204 : state8229_0204.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0205 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],426491904⟩

private def saved8229_0205 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0204 verified8229_0204 (
    PriceSearch.Saved.empty ledger8229 ranks8229)

theorem verified8229_0205 : state8229_0205.Tested ledger8229 ranks8229 :=
  saved8229_0205.completes state8229_0205 (by decide +kernel)

def state8229_0206 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,1)],[0,2,4,5,6,7],383729664⟩

theorem verified8229_0206 : state8229_0206.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0207 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,9)],[0,2,4,5,6,7],373284864⟩

theorem verified8229_0207 : state8229_0207.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0208 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,8)],[0,2,4,5,6,7],371933184⟩

theorem verified8229_0208 : state8229_0208.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0209 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],236961792⟩

private def saved8229_0209 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0102 verified8229_0102 (
    PriceSearch.Saved.insert state8229_0103 verified8229_0103 (
    PriceSearch.Saved.insert state8229_0104 verified8229_0104 (
    PriceSearch.Saved.insert state8229_0105 verified8229_0105 (
    PriceSearch.Saved.insert state8229_0106 verified8229_0106 (
    PriceSearch.Saved.insert state8229_0107 verified8229_0107 (
    PriceSearch.Saved.insert state8229_0108 verified8229_0108 (
    PriceSearch.Saved.insert state8229_0109 verified8229_0109 (
    PriceSearch.Saved.insert state8229_0110 verified8229_0110 (
    PriceSearch.Saved.insert state8229_0111 verified8229_0111 (
    PriceSearch.Saved.insert state8229_0112 verified8229_0112 (
    PriceSearch.Saved.insert state8229_0113 verified8229_0113 (
    PriceSearch.Saved.insert state8229_0114 verified8229_0114 (
    PriceSearch.Saved.insert state8229_0115 verified8229_0115 (
    PriceSearch.Saved.insert state8229_0116 verified8229_0116 (
    PriceSearch.Saved.insert state8229_0117 verified8229_0117 (
    PriceSearch.Saved.insert state8229_0118 verified8229_0118 (
    PriceSearch.Saved.insert state8229_0119 verified8229_0119 (
    PriceSearch.Saved.insert state8229_0120 verified8229_0120 (
    PriceSearch.Saved.insert state8229_0121 verified8229_0121 (
    PriceSearch.Saved.insert state8229_0122 verified8229_0122 (
    PriceSearch.Saved.insert state8229_0123 verified8229_0123 (
    PriceSearch.Saved.insert state8229_0124 verified8229_0124 (
    PriceSearch.Saved.insert state8229_0125 verified8229_0125 (
    PriceSearch.Saved.insert state8229_0126 verified8229_0126 (
    PriceSearch.Saved.insert state8229_0127 verified8229_0127 (
    PriceSearch.Saved.insert state8229_0128 verified8229_0128 (
    PriceSearch.Saved.insert state8229_0129 verified8229_0129 (
    PriceSearch.Saved.insert state8229_0130 verified8229_0130 (
    PriceSearch.Saved.insert state8229_0131 verified8229_0131 (
    PriceSearch.Saved.insert state8229_0132 verified8229_0132 (
    PriceSearch.Saved.insert state8229_0133 verified8229_0133 (
    PriceSearch.Saved.insert state8229_0134 verified8229_0134 (
    PriceSearch.Saved.insert state8229_0135 verified8229_0135 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))))))))))))))))))))))))))))))))

theorem verified8229_0209 : state8229_0209.Tested ledger8229 ranks8229 :=
  saved8229_0209.completes state8229_0209 (by decide +kernel)

def state8229_0210 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],216440832⟩

private def saved8229_0210 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0157 verified8229_0157 (
    PriceSearch.Saved.insert state8229_0158 verified8229_0158 (
    PriceSearch.Saved.insert state8229_0159 verified8229_0159 (
    PriceSearch.Saved.insert state8229_0160 verified8229_0160 (
    PriceSearch.Saved.insert state8229_0161 verified8229_0161 (
    PriceSearch.Saved.insert state8229_0162 verified8229_0162 (
    PriceSearch.Saved.insert state8229_0163 verified8229_0163 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))))))

theorem verified8229_0210 : state8229_0210.Tested ledger8229 ranks8229 :=
  saved8229_0210.completes state8229_0210 (by decide +kernel)

def state8229_0211 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],214843392⟩

private def saved8229_0211 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0168 verified8229_0168 (
    PriceSearch.Saved.insert state8229_0169 verified8229_0169 (
    PriceSearch.Saved.insert state8229_0170 verified8229_0170 (
    PriceSearch.Saved.insert state8229_0171 verified8229_0171 (
    PriceSearch.Saved.insert state8229_0172 verified8229_0172 (
    PriceSearch.Saved.insert state8229_0173 verified8229_0173 (
    PriceSearch.Saved.insert state8229_0174 verified8229_0174 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))))))

theorem verified8229_0211 : state8229_0211.Tested ledger8229 ranks8229 :=
  saved8229_0211.completes state8229_0211 (by decide +kernel)

def state8229_0212 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],214843392⟩

private def saved8229_0212 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0177 verified8229_0177 (
    PriceSearch.Saved.insert state8229_0178 verified8229_0178 (
    PriceSearch.Saved.insert state8229_0179 verified8229_0179 (
    PriceSearch.Saved.insert state8229_0180 verified8229_0180 (
    PriceSearch.Saved.insert state8229_0181 verified8229_0181 (
    PriceSearch.Saved.insert state8229_0182 verified8229_0182 (
    PriceSearch.Saved.insert state8229_0183 verified8229_0183 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))))))

theorem verified8229_0212 : state8229_0212.Tested ledger8229 ranks8229 :=
  saved8229_0212.completes state8229_0212 (by decide +kernel)

def state8229_0213 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],251461632⟩

private def saved8229_0213 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0030 verified8229_0030 (
    PriceSearch.Saved.insert state8229_0031 verified8229_0031 (
    PriceSearch.Saved.insert state8229_0032 verified8229_0032 (
    PriceSearch.Saved.insert state8229_0033 verified8229_0033 (
    PriceSearch.Saved.insert state8229_0034 verified8229_0034 (
    PriceSearch.Saved.insert state8229_0035 verified8229_0035 (
    PriceSearch.Saved.insert state8229_0036 verified8229_0036 (
    PriceSearch.Saved.insert state8229_0037 verified8229_0037 (
    PriceSearch.Saved.insert state8229_0038 verified8229_0038 (
    PriceSearch.Saved.insert state8229_0039 verified8229_0039 (
    PriceSearch.Saved.insert state8229_0040 verified8229_0040 (
    PriceSearch.Saved.insert state8229_0041 verified8229_0041 (
    PriceSearch.Saved.insert state8229_0042 verified8229_0042 (
    PriceSearch.Saved.insert state8229_0043 verified8229_0043 (
    PriceSearch.Saved.insert state8229_0044 verified8229_0044 (
    PriceSearch.Saved.insert state8229_0045 verified8229_0045 (
    PriceSearch.Saved.insert state8229_0046 verified8229_0046 (
    PriceSearch.Saved.insert state8229_0047 verified8229_0047 (
    PriceSearch.Saved.insert state8229_0048 verified8229_0048 (
    PriceSearch.Saved.insert state8229_0049 verified8229_0049 (
    PriceSearch.Saved.insert state8229_0050 verified8229_0050 (
    PriceSearch.Saved.insert state8229_0051 verified8229_0051 (
    PriceSearch.Saved.insert state8229_0052 verified8229_0052 (
    PriceSearch.Saved.insert state8229_0053 verified8229_0053 (
    PriceSearch.Saved.insert state8229_0054 verified8229_0054 (
    PriceSearch.Saved.insert state8229_0055 verified8229_0055 (
    PriceSearch.Saved.insert state8229_0056 verified8229_0056 (
    PriceSearch.Saved.insert state8229_0057 verified8229_0057 (
    PriceSearch.Saved.insert state8229_0058 verified8229_0058 (
    PriceSearch.Saved.insert state8229_0059 verified8229_0059 (
    PriceSearch.Saved.insert state8229_0060 verified8229_0060 (
    PriceSearch.Saved.insert state8229_0061 verified8229_0061 (
    PriceSearch.Saved.insert state8229_0062 verified8229_0062 (
    PriceSearch.Saved.insert state8229_0063 verified8229_0063 (
    PriceSearch.Saved.insert state8229_0064 verified8229_0064 (
    PriceSearch.Saved.insert state8229_0065 verified8229_0065 (
    PriceSearch.Saved.insert state8229_0066 verified8229_0066 (
    PriceSearch.Saved.insert state8229_0067 verified8229_0067 (
    PriceSearch.Saved.insert state8229_0068 verified8229_0068 (
    PriceSearch.Saved.insert state8229_0069 verified8229_0069 (
    PriceSearch.Saved.insert state8229_0070 verified8229_0070 (
    PriceSearch.Saved.insert state8229_0071 verified8229_0071 (
    PriceSearch.Saved.insert state8229_0072 verified8229_0072 (
    PriceSearch.Saved.insert state8229_0073 verified8229_0073 (
    PriceSearch.Saved.insert state8229_0074 verified8229_0074 (
    PriceSearch.Saved.insert state8229_0075 verified8229_0075 (
    PriceSearch.Saved.insert state8229_0076 verified8229_0076 (
    PriceSearch.Saved.insert state8229_0077 verified8229_0077 (
    PriceSearch.Saved.insert state8229_0078 verified8229_0078 (
    PriceSearch.Saved.insert state8229_0079 verified8229_0079 (
    PriceSearch.Saved.insert state8229_0080 verified8229_0080 (
    PriceSearch.Saved.insert state8229_0081 verified8229_0081 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8229_0213 : state8229_0213.Tested ledger8229 ranks8229 :=
  saved8229_0213.completes state8229_0213 (by decide +kernel)

def state8229_0214 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],211034112⟩

private def saved8229_0214 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0187 verified8229_0187 (
    PriceSearch.Saved.insert state8229_0188 verified8229_0188 (
    PriceSearch.Saved.insert state8229_0189 verified8229_0189 (
    PriceSearch.Saved.insert state8229_0190 verified8229_0190 (
    PriceSearch.Saved.insert state8229_0191 verified8229_0191 (
    PriceSearch.Saved.insert state8229_0192 verified8229_0192 (
    PriceSearch.Saved.insert state8229_0193 verified8229_0193 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))))))

theorem verified8229_0214 : state8229_0214.Tested ledger8229 ranks8229 :=
  saved8229_0214.completes state8229_0214 (by decide +kernel)

def state8229_0215 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],211034112⟩

private def saved8229_0215 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0197 verified8229_0197 (
    PriceSearch.Saved.insert state8229_0198 verified8229_0198 (
    PriceSearch.Saved.insert state8229_0199 verified8229_0199 (
    PriceSearch.Saved.insert state8229_0200 verified8229_0200 (
    PriceSearch.Saved.insert state8229_0201 verified8229_0201 (
    PriceSearch.Saved.insert state8229_0202 verified8229_0202 (
    PriceSearch.Saved.insert state8229_0203 verified8229_0203 (
    PriceSearch.Saved.empty ledger8229 ranks8229)))))))

theorem verified8229_0215 : state8229_0215.Tested ledger8229 ranks8229 :=
  saved8229_0215.completes state8229_0215 (by decide +kernel)

def state8229_0216 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],218284032⟩

private def saved8229_0216 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0145 verified8229_0145 (
    PriceSearch.Saved.insert state8229_0146 verified8229_0146 (
    PriceSearch.Saved.insert state8229_0147 verified8229_0147 (
    PriceSearch.Saved.insert state8229_0148 verified8229_0148 (
    PriceSearch.Saved.insert state8229_0149 verified8229_0149 (
    PriceSearch.Saved.insert state8229_0150 verified8229_0150 (
    PriceSearch.Saved.insert state8229_0151 verified8229_0151 (
    PriceSearch.Saved.insert state8229_0152 verified8229_0152 (
    PriceSearch.Saved.insert state8229_0153 verified8229_0153 (
    PriceSearch.Saved.insert state8229_0154 verified8229_0154 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))))))))

theorem verified8229_0216 : state8229_0216.Tested ledger8229 ranks8229 :=
  saved8229_0216.completes state8229_0216 (by decide +kernel)

def state8229_0217 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],191545344⟩

private def saved8229_0217 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0205 verified8229_0205 (
    PriceSearch.Saved.insert state8229_0206 verified8229_0206 (
    PriceSearch.Saved.insert state8229_0207 verified8229_0207 (
    PriceSearch.Saved.insert state8229_0208 verified8229_0208 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))

theorem verified8229_0217 : state8229_0217.Tested ledger8229 ranks8229 :=
  saved8229_0217.completes state8229_0217 (by decide +kernel)

def state8229_0218 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,4)],[0,2,3,4,5,6,7],138473472⟩

theorem verified8229_0218 : state8229_0218.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0219 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,4)],[0,2,3,4,5,6,7],140009472⟩

theorem verified8229_0219 : state8229_0219.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0220 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,4)],[0,2,3,4,5,6,7],142958592⟩

theorem verified8229_0220 : state8229_0220.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0221 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,4)],[0,2,3,4,5,6,7],134479872⟩

theorem verified8229_0221 : state8229_0221.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0222 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,4)],[0,2,3,4,5,6,7],132145152⟩

theorem verified8229_0222 : state8229_0222.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0223 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,3)],[0,2,3,4,5,6,7],138743808⟩

theorem verified8229_0223 : state8229_0223.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0224 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,3)],[0,2,3,4,5,6,7],144187392⟩

theorem verified8229_0224 : state8229_0224.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0225 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,4)],[0,2,3,4,5,6,7],134479872⟩

theorem verified8229_0225 : state8229_0225.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0226 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,3)],[0,2,3,4,5,6,7],133496832⟩

theorem verified8229_0226 : state8229_0226.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0227 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,4)],[0,2,3,4,5,6,7],132145152⟩

theorem verified8229_0227 : state8229_0227.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0228 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,3)],[0,2,3,4,5,6,7],131407872⟩

theorem verified8229_0228 : state8229_0228.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0229 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,3)],[0,2,3,4,5,6,7],133496832⟩

theorem verified8229_0229 : state8229_0229.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0230 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,3)],[0,2,3,4,5,6,7],131407872⟩

theorem verified8229_0230 : state8229_0230.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0231 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,3)],[0,2,3,4,5,6,7],128458752⟩

theorem verified8229_0231 : state8229_0231.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0232 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,2)],[0,2,3,4,5,6,7],114966528⟩

theorem verified8229_0232 : state8229_0232.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0233 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,7)],[0,2,3,4,5,6,7],110358528⟩

theorem verified8229_0233 : state8229_0233.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0234 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,6)],[0,2,3,4,5,6,7],105074688⟩

theorem verified8229_0234 : state8229_0234.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0235 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,5)],[0,2,3,4,5,6,7],110358528⟩

theorem verified8229_0235 : state8229_0235.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0236 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,8)],[0,2,3,4,5,6,7],105074688⟩

theorem verified8229_0236 : state8229_0236.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0237 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,9)],[0,2,3,4,5,6,7],113276928⟩

theorem verified8229_0237 : state8229_0237.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0238 : PriceSearch.SearchPosition := ⟨7,11,[(1,9,10)],[0,2,3,4,5,6,7],91250688⟩

theorem verified8229_0238 : state8229_0238.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0239 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,2)],[0,2,3,4,5,6,7],92264448⟩

theorem verified8229_0239 : state8229_0239.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0240 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,9)],[0,2,3,4,5,6,7],92110848⟩

theorem verified8229_0240 : state8229_0240.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0241 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,7)],[0,2,3,4,5,6,7],91889664⟩

theorem verified8229_0241 : state8229_0241.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0242 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,9)],[0,2,3,4,5,6,7],90482688⟩

theorem verified8229_0242 : state8229_0242.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0243 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,9)],[0,2,3,4,5,6,7],90482688⟩

theorem verified8229_0243 : state8229_0243.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0244 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,6)],[0,2,3,4,5,6,7],90390528⟩

theorem verified8229_0244 : state8229_0244.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0245 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,8)],[0,2,3,4,5,6,7],90390528⟩

theorem verified8229_0245 : state8229_0245.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0246 : PriceSearch.SearchPosition := ⟨7,10,[(1,2,9)],[0,2,3,4,5,6,7],90236928⟩

theorem verified8229_0246 : state8229_0246.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0247 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,9)],[0,2,3,4,5,6,7],92110848⟩

theorem verified8229_0247 : state8229_0247.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0248 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,5)],[0,2,3,4,5,6,7],91889664⟩

theorem verified8229_0248 : state8229_0248.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0249 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,4)],[0,2,3,4,5,6,7],91766784⟩

theorem verified8229_0249 : state8229_0249.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0250 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,7)],[0,2,3,4,5,6,7],90697728⟩

theorem verified8229_0250 : state8229_0250.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0251 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,8)],[0,2,3,4,5,6,7],90697728⟩

theorem verified8229_0251 : state8229_0251.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0252 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,5)],[0,2,3,4,5,6,7],90697728⟩

theorem verified8229_0252 : state8229_0252.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0253 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,6)],[0,2,3,4,5,6,7],90697728⟩

theorem verified8229_0253 : state8229_0253.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0254 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,2)],[0,2,3,4,5,6,7],90513408⟩

theorem verified8229_0254 : state8229_0254.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0255 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,2)],[0,2,3,4,5,6,7],90513408⟩

theorem verified8229_0255 : state8229_0255.Tested ledger8229 ranks8229 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8229_0256 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,2)],[0,2,3,4,5,6,7],90329088⟩

theorem verified8229_0256 : state8229_0256.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0257 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,2)],[0,2,3,4,5,6,7],90329088⟩

theorem verified8229_0257 : state8229_0257.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0258 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,5)],[0,2,3,4,5,6,7],90021888⟩

theorem verified8229_0258 : state8229_0258.Tested ledger8229 ranks8229 :=
  by decide +kernel

def state8229_0259 : PriceSearch.SearchPosition := ledger8229.rootPosition

private def saved8229_0259 : PriceSearch.Saved ledger8229 ranks8229 :=
  PriceSearch.Saved.insert state8229_0209 verified8229_0209 (
    PriceSearch.Saved.insert state8229_0210 verified8229_0210 (
    PriceSearch.Saved.insert state8229_0211 verified8229_0211 (
    PriceSearch.Saved.insert state8229_0212 verified8229_0212 (
    PriceSearch.Saved.insert state8229_0213 verified8229_0213 (
    PriceSearch.Saved.insert state8229_0214 verified8229_0214 (
    PriceSearch.Saved.insert state8229_0215 verified8229_0215 (
    PriceSearch.Saved.insert state8229_0216 verified8229_0216 (
    PriceSearch.Saved.insert state8229_0217 verified8229_0217 (
    PriceSearch.Saved.insert state8229_0218 verified8229_0218 (
    PriceSearch.Saved.insert state8229_0219 verified8229_0219 (
    PriceSearch.Saved.insert state8229_0220 verified8229_0220 (
    PriceSearch.Saved.insert state8229_0221 verified8229_0221 (
    PriceSearch.Saved.insert state8229_0222 verified8229_0222 (
    PriceSearch.Saved.insert state8229_0223 verified8229_0223 (
    PriceSearch.Saved.insert state8229_0224 verified8229_0224 (
    PriceSearch.Saved.insert state8229_0225 verified8229_0225 (
    PriceSearch.Saved.insert state8229_0226 verified8229_0226 (
    PriceSearch.Saved.insert state8229_0227 verified8229_0227 (
    PriceSearch.Saved.insert state8229_0228 verified8229_0228 (
    PriceSearch.Saved.insert state8229_0229 verified8229_0229 (
    PriceSearch.Saved.insert state8229_0230 verified8229_0230 (
    PriceSearch.Saved.insert state8229_0231 verified8229_0231 (
    PriceSearch.Saved.insert state8229_0232 verified8229_0232 (
    PriceSearch.Saved.insert state8229_0233 verified8229_0233 (
    PriceSearch.Saved.insert state8229_0234 verified8229_0234 (
    PriceSearch.Saved.insert state8229_0235 verified8229_0235 (
    PriceSearch.Saved.insert state8229_0236 verified8229_0236 (
    PriceSearch.Saved.insert state8229_0237 verified8229_0237 (
    PriceSearch.Saved.insert state8229_0238 verified8229_0238 (
    PriceSearch.Saved.insert state8229_0239 verified8229_0239 (
    PriceSearch.Saved.insert state8229_0240 verified8229_0240 (
    PriceSearch.Saved.insert state8229_0241 verified8229_0241 (
    PriceSearch.Saved.insert state8229_0242 verified8229_0242 (
    PriceSearch.Saved.insert state8229_0243 verified8229_0243 (
    PriceSearch.Saved.insert state8229_0244 verified8229_0244 (
    PriceSearch.Saved.insert state8229_0245 verified8229_0245 (
    PriceSearch.Saved.insert state8229_0246 verified8229_0246 (
    PriceSearch.Saved.insert state8229_0247 verified8229_0247 (
    PriceSearch.Saved.insert state8229_0248 verified8229_0248 (
    PriceSearch.Saved.insert state8229_0249 verified8229_0249 (
    PriceSearch.Saved.insert state8229_0250 verified8229_0250 (
    PriceSearch.Saved.insert state8229_0251 verified8229_0251 (
    PriceSearch.Saved.insert state8229_0252 verified8229_0252 (
    PriceSearch.Saved.insert state8229_0253 verified8229_0253 (
    PriceSearch.Saved.insert state8229_0254 verified8229_0254 (
    PriceSearch.Saved.insert state8229_0255 verified8229_0255 (
    PriceSearch.Saved.insert state8229_0256 verified8229_0256 (
    PriceSearch.Saved.insert state8229_0257 verified8229_0257 (
    PriceSearch.Saved.insert state8229_0258 verified8229_0258 (
    PriceSearch.Saved.empty ledger8229 ranks8229))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8229_0259 : state8229_0259.Tested ledger8229 ranks8229 :=
  saved8229_0259.completes state8229_0259 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8229 : ledger8229.sortedSlot ranks8229 0=true :=
  by decide +kernel

private theorem ordered_1_8229 : ledger8229.sortedSlot ranks8229 1=true :=
  by decide +kernel

private theorem ordered_2_8229 : ledger8229.sortedSlot ranks8229 2=true :=
  by decide +kernel

private theorem ordered_3_8229 : ledger8229.sortedSlot ranks8229 3=true :=
  by decide +kernel

private theorem ordered_4_8229 : ledger8229.sortedSlot ranks8229 4=true :=
  by decide +kernel

private theorem ordered_5_8229 : ledger8229.sortedSlot ranks8229 5=true :=
  by decide +kernel

private theorem ordered_6_8229 : ledger8229.sortedSlot ranks8229 6=true :=
  by decide +kernel

private theorem ordered_7_8229 : ledger8229.sortedSlot ranks8229 7=true :=
  by decide +kernel

private theorem names_0_8229 : ledger8229.coveredSlot ranks8229 0=true :=
  by decide +kernel

private theorem names_1_8229 : ledger8229.coveredSlot ranks8229 1=true :=
  by decide +kernel

private theorem names_2_8229 : ledger8229.coveredSlot ranks8229 2=true :=
  by decide +kernel

private theorem names_3_8229 : ledger8229.coveredSlot ranks8229 3=true :=
  by decide +kernel

private theorem names_4_8229 : ledger8229.coveredSlot ranks8229 4=true :=
  by decide +kernel

private theorem names_5_8229 : ledger8229.coveredSlot ranks8229 5=true :=
  by decide +kernel

private theorem names_6_8229 : ledger8229.coveredSlot ranks8229 6=true :=
  by decide +kernel

private theorem names_7_8229 : ledger8229.coveredSlot ranks8229 7=true :=
  by decide +kernel

private theorem checkedSlots8229 : ledger8229.slotChecks ranks8229=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8229.sortedSlot ranks8229 u && ledger8229.coveredSlot ranks8229 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8229,names_0_8229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8229,names_1_8229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8229,names_2_8229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8229,names_3_8229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8229,names_4_8229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8229,names_5_8229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8229,names_6_8229⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8229,names_7_8229⟩)

private theorem pair0_1_8229 : ledger8229.rawTestPair ranks8229 0 1=true :=
  by decide +kernel

private theorem pair0_2_8229 : ledger8229.rawTestPair ranks8229 0 2=true :=
  by decide +kernel

private theorem pair0_3_8229 : ledger8229.rawTestPair ranks8229 0 3=true :=
  by decide +kernel

private theorem pair0_4_8229 : ledger8229.rawTestPair ranks8229 0 4=true :=
  by decide +kernel

private theorem pair0_5_8229 : ledger8229.rawTestPair ranks8229 0 5=true :=
  by decide +kernel

private theorem pair0_6_8229 : ledger8229.rawTestPair ranks8229 0 6=true :=
  by decide +kernel

private theorem pair0_7_8229 : ledger8229.rawTestPair ranks8229 0 7=true :=
  by decide +kernel

private theorem pairs0_8229 : (List.finRange 8).all (ledger8229.rawTestPair ranks8229 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8229.rawTestPair ranks8229 0)
    (by decide +kernel) pair0_1_8229 pair0_2_8229 pair0_3_8229 pair0_4_8229 pair0_5_8229 pair0_6_8229 pair0_7_8229

private theorem pairs1_8229 : (List.finRange 8).all (ledger8229.rawTestPair ranks8229 1)=true :=
  by decide +kernel

private theorem pairs2_8229 : (List.finRange 8).all (ledger8229.rawTestPair ranks8229 2)=true :=
  by decide +kernel

private theorem pairs3_8229 : (List.finRange 8).all (ledger8229.rawTestPair ranks8229 3)=true :=
  by decide +kernel

private theorem pairs4_8229 : (List.finRange 8).all (ledger8229.rawTestPair ranks8229 4)=true :=
  by decide +kernel

private theorem pairs5_8229 : (List.finRange 8).all (ledger8229.rawTestPair ranks8229 5)=true :=
  by decide +kernel

private theorem pairs6_8229 : (List.finRange 8).all (ledger8229.rawTestPair ranks8229 6)=true :=
  by decide +kernel

private theorem pairs7_8229 : (List.finRange 8).all (ledger8229.rawTestPair ranks8229 7)=true :=
  by decide +kernel

private theorem tail_0_8229 : ledger8229.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8229 : ledger8229.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8229 : ledger8229.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8229 : ledger8229.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8229 : ledger8229.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8229 : ledger8229.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8229 : ledger8229.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8229 : ledger8229.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8229 : ledger8229.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8229 : ledger8229.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8229 : ledger8229.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8229 : ledger8229.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8229 : ledger8229.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8229 : ledger8229.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8229 : ledger8229.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8229 : ledger8229.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8229 : ledger8229.searchHeader ranks8229=true :=
  ledger8229.header_of_parts ranks8229 checkedSlots8229
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8229.rawTestPair ranks8229 u)) pairs0_8229 pairs1_8229 pairs2_8229 pairs3_8229 pairs4_8229 pairs5_8229 pairs6_8229 pairs7_8229)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8229.tailWindow) tail_0_8229 tail_1_8229 tail_2_8229 tail_3_8229 tail_4_8229 tail_5_8229 tail_6_8229 tail_7_8229 tail_8_8229 tail_9_8229 tail_10_8229 tail_11_8229 tail_12_8229 tail_13_8229 tail_14_8229 tail_15_8229)

theorem covered8229 : ledger8229.Certificate :=
  ledger8229.certificate_search ranks8229 checkedHeader8229 Subtrees.verified8229_0259

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8235 : ledger8235.sortedSlot ranks8235 0=true :=
  by decide +kernel

private theorem ordered_1_8235 : ledger8235.sortedSlot ranks8235 1=true :=
  by decide +kernel

private theorem ordered_2_8235 : ledger8235.sortedSlot ranks8235 2=true :=
  by decide +kernel

private theorem ordered_3_8235 : ledger8235.sortedSlot ranks8235 3=true :=
  by decide +kernel

private theorem ordered_4_8235 : ledger8235.sortedSlot ranks8235 4=true :=
  by decide +kernel

private theorem ordered_5_8235 : ledger8235.sortedSlot ranks8235 5=true :=
  by decide +kernel

private theorem ordered_6_8235 : ledger8235.sortedSlot ranks8235 6=true :=
  by decide +kernel

private theorem ordered_7_8235 : ledger8235.sortedSlot ranks8235 7=true :=
  by decide +kernel

private theorem names_0_8235 : ledger8235.coveredSlot ranks8235 0=true :=
  by decide +kernel

private theorem names_1_8235 : ledger8235.coveredSlot ranks8235 1=true :=
  by decide +kernel

private theorem names_2_8235 : ledger8235.coveredSlot ranks8235 2=true :=
  by decide +kernel

private theorem names_3_8235 : ledger8235.coveredSlot ranks8235 3=true :=
  by decide +kernel

private theorem names_4_8235 : ledger8235.coveredSlot ranks8235 4=true :=
  by decide +kernel

private theorem names_5_8235 : ledger8235.coveredSlot ranks8235 5=true :=
  by decide +kernel

private theorem names_6_8235 : ledger8235.coveredSlot ranks8235 6=true :=
  by decide +kernel

private theorem names_7_8235 : ledger8235.coveredSlot ranks8235 7=true :=
  by decide +kernel

private theorem checkedSlots8235 : ledger8235.slotChecks ranks8235=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8235.sortedSlot ranks8235 u && ledger8235.coveredSlot ranks8235 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8235,names_0_8235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8235,names_1_8235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8235,names_2_8235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8235,names_3_8235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8235,names_4_8235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8235,names_5_8235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8235,names_6_8235⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8235,names_7_8235⟩)

private theorem pair0_1_8235 : ledger8235.rawTestPair ranks8235 0 1=true :=
  by decide +kernel

private theorem pair0_2_8235 : ledger8235.rawTestPair ranks8235 0 2=true :=
  by decide +kernel

private theorem pair0_3_8235 : ledger8235.rawTestPair ranks8235 0 3=true :=
  by decide +kernel

private theorem pairs0_8235 : (List.finRange 8).all (ledger8235.rawTestPair ranks8235 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8235.rawTestPair ranks8235 0)
    (by decide +kernel) pair0_1_8235 pair0_2_8235 pair0_3_8235 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_8235 : (List.finRange 8).all (ledger8235.rawTestPair ranks8235 1)=true :=
  by decide +kernel

private theorem pairs2_8235 : (List.finRange 8).all (ledger8235.rawTestPair ranks8235 2)=true :=
  by decide +kernel

private theorem pairs3_8235 : (List.finRange 8).all (ledger8235.rawTestPair ranks8235 3)=true :=
  by decide +kernel

private theorem pairs4_8235 : (List.finRange 8).all (ledger8235.rawTestPair ranks8235 4)=true :=
  by decide +kernel

private theorem pairs5_8235 : (List.finRange 8).all (ledger8235.rawTestPair ranks8235 5)=true :=
  by decide +kernel

private theorem pairs6_8235 : (List.finRange 8).all (ledger8235.rawTestPair ranks8235 6)=true :=
  by decide +kernel

private theorem pairs7_8235 : (List.finRange 8).all (ledger8235.rawTestPair ranks8235 7)=true :=
  by decide +kernel

private theorem tail_0_8235 : ledger8235.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8235 : ledger8235.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8235 : ledger8235.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8235 : ledger8235.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8235 : ledger8235.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8235 : ledger8235.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8235 : ledger8235.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8235 : ledger8235.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8235 : ledger8235.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8235 : ledger8235.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8235 : ledger8235.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8235 : ledger8235.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8235 : ledger8235.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8235 : ledger8235.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8235 : ledger8235.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8235 : ledger8235.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8235 : ledger8235.searchHeader ranks8235=true :=
  ledger8235.header_of_parts ranks8235 checkedSlots8235
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8235.rawTestPair ranks8235 u)) pairs0_8235 pairs1_8235 pairs2_8235 pairs3_8235 pairs4_8235 pairs5_8235 pairs6_8235 pairs7_8235)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8235.tailWindow) tail_0_8235 tail_1_8235 tail_2_8235 tail_3_8235 tail_4_8235 tail_5_8235 tail_6_8235 tail_7_8235 tail_8_8235 tail_9_8235 tail_10_8235 tail_11_8235 tail_12_8235 tail_13_8235 tail_14_8235 tail_15_8235)

private def state8235_0000 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,3),(3,0,2),(5,0,7)],[0,2,4,6,7],721027072⟩

private theorem verified8235_0000 : state8235_0000.Tested ledger8235 ranks8235 :=
  by decide +kernel

private def state8235_0001 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(3,0,2)],[0,2,4,5,6,7],492961792⟩

private def saved8235_0001 : PriceSearch.Saved ledger8235 ranks8235 :=
  PriceSearch.Saved.insert state8235_0000 verified8235_0000 (
    PriceSearch.Saved.empty ledger8235 ranks8235)

private theorem verified8235_0001 : state8235_0001.Tested ledger8235 ranks8235 :=
  saved8235_0001.completes state8235_0001 (by decide +kernel)

private def state8235_0002 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(3,0,1)],[0,2,4,5,6,7],434143232⟩

private theorem verified8235_0002 : state8235_0002.Tested ledger8235 ranks8235 :=
  by decide +kernel

private def state8235_0003 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(3,0,8)],[0,2,4,5,6,7],434577408⟩

private theorem verified8235_0003 : state8235_0003.Tested ledger8235 ranks8235 :=
  by decide +kernel

private def state8235_0004 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,3)],[0,2,3,4,5,6,7],255393792⟩

private def saved8235_0004 : PriceSearch.Saved ledger8235 ranks8235 :=
  PriceSearch.Saved.insert state8235_0001 verified8235_0001 (
    PriceSearch.Saved.insert state8235_0002 verified8235_0002 (
    PriceSearch.Saved.insert state8235_0003 verified8235_0003 (
    PriceSearch.Saved.empty ledger8235 ranks8235)))

private theorem verified8235_0004 : state8235_0004.Tested ledger8235 ranks8235 :=
  saved8235_0004.completes state8235_0004 (by decide +kernel)

private def state8235_0005 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],216530944⟩

private theorem verified8235_0005 : state8235_0005.Tested ledger8235 ranks8235 :=
  by decide +kernel

private def state8235_0006 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],202702848⟩

private theorem verified8235_0006 : state8235_0006.Tested ledger8235 ranks8235 :=
  by decide +kernel

private def state8235_0007 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,4)],[0,2,3,4,5,6,7],194838528⟩

private theorem verified8235_0007 : state8235_0007.Tested ledger8235 ranks8235 :=
  by decide +kernel

private def state8235_0008 : PriceSearch.SearchPosition := ledger8235.rootPosition

private def saved8235_0008 : PriceSearch.Saved ledger8235 ranks8235 :=
  PriceSearch.Saved.insert state8235_0004 verified8235_0004 (
    PriceSearch.Saved.insert state8235_0005 verified8235_0005 (
    PriceSearch.Saved.insert state8235_0006 verified8235_0006 (
    PriceSearch.Saved.insert state8235_0007 verified8235_0007 (
    PriceSearch.Saved.empty ledger8235 ranks8235))))

private theorem verified8235_0008 : state8235_0008.Tested ledger8235 ranks8235 :=
  saved8235_0008.completes state8235_0008 (by decide +kernel)

theorem covered8235 : ledger8235.Certificate :=
  ledger8235.certificate_search ranks8235 checkedHeader8235 verified8235_0008

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8237 : ledger8237.sortedSlot ranks8237 0=true :=
  by decide +kernel

private theorem ordered_1_8237 : ledger8237.sortedSlot ranks8237 1=true :=
  by decide +kernel

private theorem ordered_2_8237 : ledger8237.sortedSlot ranks8237 2=true :=
  by decide +kernel

private theorem ordered_3_8237 : ledger8237.sortedSlot ranks8237 3=true :=
  by decide +kernel

private theorem ordered_4_8237 : ledger8237.sortedSlot ranks8237 4=true :=
  by decide +kernel

private theorem ordered_5_8237 : ledger8237.sortedSlot ranks8237 5=true :=
  by decide +kernel

private theorem ordered_6_8237 : ledger8237.sortedSlot ranks8237 6=true :=
  by decide +kernel

private theorem ordered_7_8237 : ledger8237.sortedSlot ranks8237 7=true :=
  by decide +kernel

private theorem names_0_8237 : ledger8237.coveredSlot ranks8237 0=true :=
  by decide +kernel

private theorem names_1_8237 : ledger8237.coveredSlot ranks8237 1=true :=
  by decide +kernel

private theorem names_2_8237 : ledger8237.coveredSlot ranks8237 2=true :=
  by decide +kernel

private theorem names_3_8237 : ledger8237.coveredSlot ranks8237 3=true :=
  by decide +kernel

private theorem names_4_8237 : ledger8237.coveredSlot ranks8237 4=true :=
  by decide +kernel

private theorem names_5_8237 : ledger8237.coveredSlot ranks8237 5=true :=
  by decide +kernel

private theorem names_6_8237 : ledger8237.coveredSlot ranks8237 6=true :=
  by decide +kernel

private theorem names_7_8237 : ledger8237.coveredSlot ranks8237 7=true :=
  by decide +kernel

private theorem checkedSlots8237 : ledger8237.slotChecks ranks8237=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8237.sortedSlot ranks8237 u && ledger8237.coveredSlot ranks8237 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8237,names_0_8237⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8237,names_1_8237⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8237,names_2_8237⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8237,names_3_8237⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8237,names_4_8237⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8237,names_5_8237⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8237,names_6_8237⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8237,names_7_8237⟩)

private theorem pair0_1_8237 : ledger8237.rawTestPair ranks8237 0 1=true :=
  by decide +kernel

private theorem pair0_2_8237 : ledger8237.rawTestPair ranks8237 0 2=true :=
  by decide +kernel

private theorem pair0_3_8237 : ledger8237.rawTestPair ranks8237 0 3=true :=
  by decide +kernel

private theorem pair0_4_8237 : ledger8237.rawTestPair ranks8237 0 4=true :=
  by decide +kernel

private theorem pair0_5_8237 : ledger8237.rawTestPair ranks8237 0 5=true :=
  by decide +kernel

private theorem pair0_6_8237 : ledger8237.rawTestPair ranks8237 0 6=true :=
  by decide +kernel

private theorem pair0_7_8237 : ledger8237.rawTestPair ranks8237 0 7=true :=
  by decide +kernel

private theorem pairs0_8237 : (List.finRange 8).all (ledger8237.rawTestPair ranks8237 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8237.rawTestPair ranks8237 0)
    (by decide +kernel) pair0_1_8237 pair0_2_8237 pair0_3_8237 pair0_4_8237 pair0_5_8237 pair0_6_8237 pair0_7_8237

private theorem pairs1_8237 : (List.finRange 8).all (ledger8237.rawTestPair ranks8237 1)=true :=
  by decide +kernel

private theorem pairs2_8237 : (List.finRange 8).all (ledger8237.rawTestPair ranks8237 2)=true :=
  by decide +kernel

private theorem pairs3_8237 : (List.finRange 8).all (ledger8237.rawTestPair ranks8237 3)=true :=
  by decide +kernel

private theorem pairs4_8237 : (List.finRange 8).all (ledger8237.rawTestPair ranks8237 4)=true :=
  by decide +kernel

private theorem pairs5_8237 : (List.finRange 8).all (ledger8237.rawTestPair ranks8237 5)=true :=
  by decide +kernel

private theorem pairs6_8237 : (List.finRange 8).all (ledger8237.rawTestPair ranks8237 6)=true :=
  by decide +kernel

private theorem pairs7_8237 : (List.finRange 8).all (ledger8237.rawTestPair ranks8237 7)=true :=
  by decide +kernel

private theorem tail_0_8237 : ledger8237.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8237 : ledger8237.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8237 : ledger8237.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8237 : ledger8237.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8237 : ledger8237.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8237 : ledger8237.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8237 : ledger8237.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8237 : ledger8237.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8237 : ledger8237.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8237 : ledger8237.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8237 : ledger8237.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8237 : ledger8237.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8237 : ledger8237.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8237 : ledger8237.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8237 : ledger8237.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8237 : ledger8237.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8237 : ledger8237.searchHeader ranks8237=true :=
  ledger8237.header_of_parts ranks8237 checkedSlots8237
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8237.rawTestPair ranks8237 u)) pairs0_8237 pairs1_8237 pairs2_8237 pairs3_8237 pairs4_8237 pairs5_8237 pairs6_8237 pairs7_8237)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8237.tailWindow) tail_0_8237 tail_1_8237 tail_2_8237 tail_3_8237 tail_4_8237 tail_5_8237 tail_6_8237 tail_7_8237 tail_8_8237 tail_9_8237 tail_10_8237 tail_11_8237 tail_12_8237 tail_13_8237 tail_14_8237 tail_15_8237)

private def state8237_0000 : PriceSearch.SearchPosition := ⟨5,8,[(5,0,7),(7,0,5),(4,1,4)],[0,1,2,3,6],732168192⟩

private theorem verified8237_0000 : state8237_0000.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0001 : PriceSearch.SearchPosition := ⟨6,8,[(5,0,7),(7,0,5)],[0,1,2,3,4,6],500170752⟩

private def saved8237_0001 : PriceSearch.Saved ledger8237 ranks8237 :=
  PriceSearch.Saved.insert state8237_0000 verified8237_0000 (
    PriceSearch.Saved.empty ledger8237 ranks8237)

private theorem verified8237_0001 : state8237_0001.Tested ledger8237 ranks8237 :=
  saved8237_0001.completes state8237_0001 (by decide +kernel)

private def state8237_0002 : PriceSearch.SearchPosition := ⟨6,9,[(5,0,7),(7,0,8)],[0,1,2,3,4,6],456916992⟩

private theorem verified8237_0002 : state8237_0002.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0003 : PriceSearch.SearchPosition := ⟨6,8,[(5,0,7),(7,0,3)],[0,1,2,3,4,6],449052672⟩

private theorem verified8237_0003 : state8237_0003.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0004 : PriceSearch.SearchPosition := ⟨6,8,[(5,0,7),(7,0,1)],[0,1,2,3,4,6],447086592⟩

private theorem verified8237_0004 : state8237_0004.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0005 : PriceSearch.SearchPosition := ⟨6,8,[(5,0,7),(7,0,4)],[0,1,2,3,4,6],447086592⟩

private theorem verified8237_0005 : state8237_0005.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0006 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,7)],[0,1,2,3,4,6,7],260308992⟩

private def saved8237_0006 : PriceSearch.Saved ledger8237 ranks8237 :=
  PriceSearch.Saved.insert state8237_0001 verified8237_0001 (
    PriceSearch.Saved.insert state8237_0002 verified8237_0002 (
    PriceSearch.Saved.insert state8237_0003 verified8237_0003 (
    PriceSearch.Saved.insert state8237_0004 verified8237_0004 (
    PriceSearch.Saved.insert state8237_0005 verified8237_0005 (
    PriceSearch.Saved.empty ledger8237 ranks8237)))))

private theorem verified8237_0006 : state8237_0006.Tested ledger8237 ranks8237 :=
  saved8237_0006.completes state8237_0006 (by decide +kernel)

private def state8237_0007 : PriceSearch.SearchPosition := ⟨7,9,[(5,0,8)],[0,1,2,3,4,6,7],215089152⟩

private theorem verified8237_0007 : state8237_0007.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0008 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,3)],[0,1,2,3,4,6,7],205258752⟩

private theorem verified8237_0008 : state8237_0008.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0009 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,6)],[0,1,2,3,4,6,7],207224832⟩

private theorem verified8237_0009 : state8237_0009.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0010 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,4)],[0,1,2,3,4,6,7],207224832⟩

private theorem verified8237_0010 : state8237_0010.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0011 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,1)],[0,1,2,3,4,6,7],205258752⟩

private theorem verified8237_0011 : state8237_0011.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0012 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,5)],[0,1,2,3,4,6,7],217055232⟩

private theorem verified8237_0012 : state8237_0012.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0013 : PriceSearch.SearchPosition := ⟨7,8,[(5,0,2)],[0,1,2,3,4,6,7],203292672⟩

private theorem verified8237_0013 : state8237_0013.Tested ledger8237 ranks8237 :=
  by decide +kernel

private def state8237_0014 : PriceSearch.SearchPosition := ledger8237.rootPosition

private def saved8237_0014 : PriceSearch.Saved ledger8237 ranks8237 :=
  PriceSearch.Saved.insert state8237_0006 verified8237_0006 (
    PriceSearch.Saved.insert state8237_0007 verified8237_0007 (
    PriceSearch.Saved.insert state8237_0008 verified8237_0008 (
    PriceSearch.Saved.insert state8237_0009 verified8237_0009 (
    PriceSearch.Saved.insert state8237_0010 verified8237_0010 (
    PriceSearch.Saved.insert state8237_0011 verified8237_0011 (
    PriceSearch.Saved.insert state8237_0012 verified8237_0012 (
    PriceSearch.Saved.insert state8237_0013 verified8237_0013 (
    PriceSearch.Saved.empty ledger8237 ranks8237))))))))

private theorem verified8237_0014 : state8237_0014.Tested ledger8237 ranks8237 :=
  saved8237_0014.completes state8237_0014 (by decide +kernel)

theorem covered8237 : ledger8237.Certificate :=
  ledger8237.certificate_search ranks8237 checkedHeader8237 verified8237_0014

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8234 : ledger8234.sortedSlot ranks8234 0=true :=
  by decide +kernel

private theorem ordered_1_8234 : ledger8234.sortedSlot ranks8234 1=true :=
  by decide +kernel

private theorem ordered_2_8234 : ledger8234.sortedSlot ranks8234 2=true :=
  by decide +kernel

private theorem ordered_3_8234 : ledger8234.sortedSlot ranks8234 3=true :=
  by decide +kernel

private theorem ordered_4_8234 : ledger8234.sortedSlot ranks8234 4=true :=
  by decide +kernel

private theorem ordered_5_8234 : ledger8234.sortedSlot ranks8234 5=true :=
  by decide +kernel

private theorem ordered_6_8234 : ledger8234.sortedSlot ranks8234 6=true :=
  by decide +kernel

private theorem ordered_7_8234 : ledger8234.sortedSlot ranks8234 7=true :=
  by decide +kernel

private theorem names_0_8234 : ledger8234.coveredSlot ranks8234 0=true :=
  by decide +kernel

private theorem names_1_8234 : ledger8234.coveredSlot ranks8234 1=true :=
  by decide +kernel

private theorem names_2_8234 : ledger8234.coveredSlot ranks8234 2=true :=
  by decide +kernel

private theorem names_3_8234 : ledger8234.coveredSlot ranks8234 3=true :=
  by decide +kernel

private theorem names_4_8234 : ledger8234.coveredSlot ranks8234 4=true :=
  by decide +kernel

private theorem names_5_8234 : ledger8234.coveredSlot ranks8234 5=true :=
  by decide +kernel

private theorem names_6_8234 : ledger8234.coveredSlot ranks8234 6=true :=
  by decide +kernel

private theorem names_7_8234 : ledger8234.coveredSlot ranks8234 7=true :=
  by decide +kernel

private theorem checkedSlots8234 : ledger8234.slotChecks ranks8234=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8234.sortedSlot ranks8234 u && ledger8234.coveredSlot ranks8234 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8234,names_0_8234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8234,names_1_8234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8234,names_2_8234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8234,names_3_8234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8234,names_4_8234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8234,names_5_8234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8234,names_6_8234⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8234,names_7_8234⟩)

private theorem pair0_1_8234 : ledger8234.rawTestPair ranks8234 0 1=true :=
  by decide +kernel

private theorem pair0_3_8234 : ledger8234.rawTestPair ranks8234 0 3=true :=
  by decide +kernel

private theorem pairs0_8234 : (List.finRange 8).all (ledger8234.rawTestPair ranks8234 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8234.rawTestPair ranks8234 0)
    (by decide +kernel) pair0_1_8234 (by decide +kernel) pair0_3_8234 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_8234 : (List.finRange 8).all (ledger8234.rawTestPair ranks8234 1)=true :=
  by decide +kernel

private theorem pairs2_8234 : (List.finRange 8).all (ledger8234.rawTestPair ranks8234 2)=true :=
  by decide +kernel

private theorem pairs3_8234 : (List.finRange 8).all (ledger8234.rawTestPair ranks8234 3)=true :=
  by decide +kernel

private theorem pairs4_8234 : (List.finRange 8).all (ledger8234.rawTestPair ranks8234 4)=true :=
  by decide +kernel

private theorem pairs5_8234 : (List.finRange 8).all (ledger8234.rawTestPair ranks8234 5)=true :=
  by decide +kernel

private theorem pairs6_8234 : (List.finRange 8).all (ledger8234.rawTestPair ranks8234 6)=true :=
  by decide +kernel

private theorem pairs7_8234 : (List.finRange 8).all (ledger8234.rawTestPair ranks8234 7)=true :=
  by decide +kernel

private theorem tail_0_8234 : ledger8234.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8234 : ledger8234.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8234 : ledger8234.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8234 : ledger8234.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8234 : ledger8234.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8234 : ledger8234.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8234 : ledger8234.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8234 : ledger8234.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8234 : ledger8234.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8234 : ledger8234.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8234 : ledger8234.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8234 : ledger8234.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8234 : ledger8234.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8234 : ledger8234.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8234 : ledger8234.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8234 : ledger8234.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8234 : ledger8234.searchHeader ranks8234=true :=
  ledger8234.header_of_parts ranks8234 checkedSlots8234
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8234.rawTestPair ranks8234 u)) pairs0_8234 pairs1_8234 pairs2_8234 pairs3_8234 pairs4_8234 pairs5_8234 pairs6_8234 pairs7_8234)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8234.tailWindow) tail_0_8234 tail_1_8234 tail_2_8234 tail_3_8234 tail_4_8234 tail_5_8234 tail_6_8234 tail_7_8234 tail_8_8234 tail_9_8234 tail_10_8234 tail_11_8234 tail_12_8234 tail_13_8234 tail_14_8234 tail_15_8234)

private def state8234_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,2),(2,1,2),(4,1,4)],[0,1,5,6,7],704937984⟩

private theorem verified8234_0000 : state8234_0000.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0001 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,2),(2,1,2),(4,1,7)],[0,1,5,6,7],658243584⟩

private theorem verified8234_0001 : state8234_0001.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0002 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,2),(2,1,2),(4,1,8)],[0,1,5,6,7],645955584⟩

private theorem verified8234_0002 : state8234_0002.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0003 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,2)],[0,1,4,5,6,7],474451968⟩

private def saved8234_0003 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0000 verified8234_0000 (
    PriceSearch.Saved.insert state8234_0001 verified8234_0001 (
    PriceSearch.Saved.insert state8234_0002 verified8234_0002 (
    PriceSearch.Saved.empty ledger8234 ranks8234)))

private theorem verified8234_0003 : state8234_0003.Tested ledger8234 ranks8234 :=
  saved8234_0003.completes state8234_0003 (by decide +kernel)

private def state8234_0004 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,3)],[0,1,4,5,6,7],433618944⟩

private theorem verified8234_0004 : state8234_0004.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0005 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(2,1,9)],[0,1,4,5,6,7],424525824⟩

private theorem verified8234_0005 : state8234_0005.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0006 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,4)],[0,1,4,5,6,7],418381824⟩

private theorem verified8234_0006 : state8234_0006.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0007 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,8)],[0,1,4,5,6,7],421085184⟩

private theorem verified8234_0007 : state8234_0007.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0008 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,0)],[0,1,4,5,6,7],419119104⟩

private theorem verified8234_0008 : state8234_0008.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0009 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,6)],[0,1,4,5,6,7],418381824⟩

private theorem verified8234_0009 : state8234_0009.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0010 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,2),(2,1,5)],[0,1,4,5,6,7],417644544⟩

private theorem verified8234_0010 : state8234_0010.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0011 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,8),(2,1,2),(5,0,7)],[0,1,4,6,7],681910272⟩

private theorem verified8234_0011 : state8234_0011.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0012 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(2,1,2)],[0,1,4,5,6,7],458637312⟩

private def saved8234_0012 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0011 verified8234_0011 (
    PriceSearch.Saved.empty ledger8234 ranks8234)

private theorem verified8234_0012 : state8234_0012.Tested ledger8234 ranks8234 :=
  saved8234_0012.completes state8234_0012 (by decide +kernel)

private def state8234_0013 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(2,1,8)],[0,1,4,5,6,7],443940864⟩

private theorem verified8234_0013 : state8234_0013.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0014 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,8),(2,1,9)],[0,1,4,5,6,7],429846528⟩

private theorem verified8234_0014 : state8234_0014.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0015 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(2,1,3)],[0,1,4,5,6,7],432488448⟩

private theorem verified8234_0015 : state8234_0015.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0016 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(2,1,4)],[0,1,4,5,6,7],429232128⟩

private theorem verified8234_0016 : state8234_0016.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0017 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,8),(2,1,0)],[0,1,4,5,6,7],427819008⟩

private theorem verified8234_0017 : state8234_0017.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0018 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(4,1,4)],[0,1,2,5,6,7],440500224⟩

private theorem verified8234_0018 : state8234_0018.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0019 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(4,1,3)],[0,1,2,5,6,7],385327104⟩

private theorem verified8234_0019 : state8234_0019.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0020 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,3),(4,1,4)],[0,1,2,5,6,7],437551104⟩

private theorem verified8234_0020 : state8234_0020.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0021 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,5),(4,1,4)],[0,1,2,5,6,7],427474944⟩

private theorem verified8234_0021 : state8234_0021.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0022 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,7),(4,1,4)],[0,1,2,5,6,7],432390144⟩

private theorem verified8234_0022 : state8234_0022.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0023 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,4),(4,1,4)],[0,1,2,5,6,7],430424064⟩

private theorem verified8234_0023 : state8234_0023.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0024 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,6),(4,1,4)],[0,1,2,5,6,7],433864704⟩

private theorem verified8234_0024 : state8234_0024.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0025 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],235044864⟩

private def saved8234_0025 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0012 verified8234_0012 (
    PriceSearch.Saved.insert state8234_0013 verified8234_0013 (
    PriceSearch.Saved.insert state8234_0014 verified8234_0014 (
    PriceSearch.Saved.insert state8234_0015 verified8234_0015 (
    PriceSearch.Saved.insert state8234_0016 verified8234_0016 (
    PriceSearch.Saved.insert state8234_0017 verified8234_0017 (
    PriceSearch.Saved.empty ledger8234 ranks8234))))))

private theorem verified8234_0025 : state8234_0025.Tested ledger8234 ranks8234 :=
  saved8234_0025.completes state8234_0025 (by decide +kernel)

private def state8234_0026 : PriceSearch.SearchPosition := ⟨7,10,[(3,0,9)],[0,1,2,4,5,6,7],206536704⟩

private def saved8234_0026 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0018 verified8234_0018 (
    PriceSearch.Saved.insert state8234_0019 verified8234_0019 (
    PriceSearch.Saved.empty ledger8234 ranks8234))

private theorem verified8234_0026 : state8234_0026.Tested ledger8234 ranks8234 :=
  saved8234_0026.completes state8234_0026 (by decide +kernel)

private def state8234_0027 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,3)],[0,1,2,4,5,6,7],204324864⟩

private def saved8234_0027 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0020 verified8234_0020 (
    PriceSearch.Saved.empty ledger8234 ranks8234)

private theorem verified8234_0027 : state8234_0027.Tested ledger8234 ranks8234 :=
  saved8234_0027.completes state8234_0027 (by decide +kernel)

private def state8234_0028 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,2)],[0,1,2,4,5,6,7],239665152⟩

private def saved8234_0028 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0003 verified8234_0003 (
    PriceSearch.Saved.insert state8234_0004 verified8234_0004 (
    PriceSearch.Saved.insert state8234_0005 verified8234_0005 (
    PriceSearch.Saved.insert state8234_0006 verified8234_0006 (
    PriceSearch.Saved.insert state8234_0007 verified8234_0007 (
    PriceSearch.Saved.insert state8234_0008 verified8234_0008 (
    PriceSearch.Saved.insert state8234_0009 verified8234_0009 (
    PriceSearch.Saved.insert state8234_0010 verified8234_0010 (
    PriceSearch.Saved.empty ledger8234 ranks8234))))))))

private theorem verified8234_0028 : state8234_0028.Tested ledger8234 ranks8234 :=
  saved8234_0028.completes state8234_0028 (by decide +kernel)

private def state8234_0029 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,6)],[0,1,2,4,5,6,7],198918144⟩

private def saved8234_0029 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0024 verified8234_0024 (
    PriceSearch.Saved.empty ledger8234 ranks8234)

private theorem verified8234_0029 : state8234_0029.Tested ledger8234 ranks8234 :=
  saved8234_0029.completes state8234_0029 (by decide +kernel)

private def state8234_0030 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,7)],[0,1,2,4,5,6,7],199163904⟩

private def saved8234_0030 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0022 verified8234_0022 (
    PriceSearch.Saved.empty ledger8234 ranks8234)

private theorem verified8234_0030 : state8234_0030.Tested ledger8234 ranks8234 :=
  saved8234_0030.completes state8234_0030 (by decide +kernel)

private def state8234_0031 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,4)],[0,1,2,4,5,6,7],198918144⟩

private def saved8234_0031 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0023 verified8234_0023 (
    PriceSearch.Saved.empty ledger8234 ranks8234)

private theorem verified8234_0031 : state8234_0031.Tested ledger8234 ranks8234 :=
  saved8234_0031.completes state8234_0031 (by decide +kernel)

private def state8234_0032 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,5)],[0,1,2,4,5,6,7],199163904⟩

private def saved8234_0032 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0021 verified8234_0021 (
    PriceSearch.Saved.empty ledger8234 ranks8234)

private theorem verified8234_0032 : state8234_0032.Tested ledger8234 ranks8234 :=
  saved8234_0032.completes state8234_0032 (by decide +kernel)

private def state8234_0033 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],172867584⟩

private theorem verified8234_0033 : state8234_0033.Tested ledger8234 ranks8234 :=
  by decide +kernel

private def state8234_0034 : PriceSearch.SearchPosition := ledger8234.rootPosition

private def saved8234_0034 : PriceSearch.Saved ledger8234 ranks8234 :=
  PriceSearch.Saved.insert state8234_0025 verified8234_0025 (
    PriceSearch.Saved.insert state8234_0026 verified8234_0026 (
    PriceSearch.Saved.insert state8234_0027 verified8234_0027 (
    PriceSearch.Saved.insert state8234_0028 verified8234_0028 (
    PriceSearch.Saved.insert state8234_0029 verified8234_0029 (
    PriceSearch.Saved.insert state8234_0030 verified8234_0030 (
    PriceSearch.Saved.insert state8234_0031 verified8234_0031 (
    PriceSearch.Saved.insert state8234_0032 verified8234_0032 (
    PriceSearch.Saved.insert state8234_0033 verified8234_0033 (
    PriceSearch.Saved.empty ledger8234 ranks8234)))))))))

private theorem verified8234_0034 : state8234_0034.Tested ledger8234 ranks8234 :=
  saved8234_0034.completes state8234_0034 (by decide +kernel)

theorem covered8234 : ledger8234.Certificate :=
  ledger8234.certificate_search ranks8234 checkedHeader8234 verified8234_0034

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8233 : ledger8233.sortedSlot ranks8233 0=true :=
  by decide +kernel

private theorem ordered_1_8233 : ledger8233.sortedSlot ranks8233 1=true :=
  by decide +kernel

private theorem ordered_2_8233 : ledger8233.sortedSlot ranks8233 2=true :=
  by decide +kernel

private theorem ordered_3_8233 : ledger8233.sortedSlot ranks8233 3=true :=
  by decide +kernel

private theorem ordered_4_8233 : ledger8233.sortedSlot ranks8233 4=true :=
  by decide +kernel

private theorem ordered_5_8233 : ledger8233.sortedSlot ranks8233 5=true :=
  by decide +kernel

private theorem ordered_6_8233 : ledger8233.sortedSlot ranks8233 6=true :=
  by decide +kernel

private theorem ordered_7_8233 : ledger8233.sortedSlot ranks8233 7=true :=
  by decide +kernel

private theorem names_0_8233 : ledger8233.coveredSlot ranks8233 0=true :=
  by decide +kernel

private theorem names_1_8233 : ledger8233.coveredSlot ranks8233 1=true :=
  by decide +kernel

private theorem names_2_8233 : ledger8233.coveredSlot ranks8233 2=true :=
  by decide +kernel

private theorem names_3_8233 : ledger8233.coveredSlot ranks8233 3=true :=
  by decide +kernel

private theorem names_4_8233 : ledger8233.coveredSlot ranks8233 4=true :=
  by decide +kernel

private theorem names_5_8233 : ledger8233.coveredSlot ranks8233 5=true :=
  by decide +kernel

private theorem names_6_8233 : ledger8233.coveredSlot ranks8233 6=true :=
  by decide +kernel

private theorem names_7_8233 : ledger8233.coveredSlot ranks8233 7=true :=
  by decide +kernel

private theorem checkedSlots8233 : ledger8233.slotChecks ranks8233=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8233.sortedSlot ranks8233 u && ledger8233.coveredSlot ranks8233 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8233,names_0_8233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8233,names_1_8233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8233,names_2_8233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8233,names_3_8233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8233,names_4_8233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8233,names_5_8233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8233,names_6_8233⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8233,names_7_8233⟩)

private theorem pair0_1_8233 : ledger8233.rawTestPair ranks8233 0 1=true :=
  by decide +kernel

private theorem pair0_2_8233 : ledger8233.rawTestPair ranks8233 0 2=true :=
  by decide +kernel

private theorem pairs0_8233 : (List.finRange 8).all (ledger8233.rawTestPair ranks8233 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8233.rawTestPair ranks8233 0)
    (by decide +kernel) pair0_1_8233 pair0_2_8233 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_8233 : (List.finRange 8).all (ledger8233.rawTestPair ranks8233 1)=true :=
  by decide +kernel

private theorem pairs2_8233 : (List.finRange 8).all (ledger8233.rawTestPair ranks8233 2)=true :=
  by decide +kernel

private theorem pairs3_8233 : (List.finRange 8).all (ledger8233.rawTestPair ranks8233 3)=true :=
  by decide +kernel

private theorem pairs4_8233 : (List.finRange 8).all (ledger8233.rawTestPair ranks8233 4)=true :=
  by decide +kernel

private theorem pairs5_8233 : (List.finRange 8).all (ledger8233.rawTestPair ranks8233 5)=true :=
  by decide +kernel

private theorem pairs6_8233 : (List.finRange 8).all (ledger8233.rawTestPair ranks8233 6)=true :=
  by decide +kernel

private theorem pairs7_8233 : (List.finRange 8).all (ledger8233.rawTestPair ranks8233 7)=true :=
  by decide +kernel

private theorem tail_0_8233 : ledger8233.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8233 : ledger8233.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8233 : ledger8233.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8233 : ledger8233.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8233 : ledger8233.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8233 : ledger8233.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8233 : ledger8233.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8233 : ledger8233.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8233 : ledger8233.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8233 : ledger8233.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8233 : ledger8233.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8233 : ledger8233.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8233 : ledger8233.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8233 : ledger8233.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8233 : ledger8233.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8233 : ledger8233.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8233 : ledger8233.searchHeader ranks8233=true :=
  ledger8233.header_of_parts ranks8233 checkedSlots8233
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8233.rawTestPair ranks8233 u)) pairs0_8233 pairs1_8233 pairs2_8233 pairs3_8233 pairs4_8233 pairs5_8233 pairs6_8233 pairs7_8233)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8233.tailWindow) tail_0_8233 tail_1_8233 tail_2_8233 tail_3_8233 tail_4_8233 tail_5_8233 tail_6_8233 tail_7_8233 tail_8_8233 tail_9_8233 tail_10_8233 tail_11_8233 tail_12_8233 tail_13_8233 tail_14_8233 tail_15_8233)

private def state8233_0000 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(3,0,2),(1,0,3)],[0,4,5,6,7],672006144⟩

private theorem verified8233_0000 : state8233_0000.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0001 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(3,0,2),(1,0,1)],[0,4,5,6,7],680116224⟩

private theorem verified8233_0001 : state8233_0001.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0002 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(3,0,2),(1,0,8)],[0,4,5,6,7],641040384⟩

private theorem verified8233_0002 : state8233_0002.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0003 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(3,0,2),(1,0,9)],[0,4,5,6,7],633053184⟩

private theorem verified8233_0003 : state8233_0003.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0004 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(3,0,2),(1,0,5)],[0,4,5,6,7],626786304⟩

private theorem verified8233_0004 : state8233_0004.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0005 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(3,0,2)],[0,1,4,5,6,7],474451968⟩

private def saved8233_0005 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0000 verified8233_0000 (
    PriceSearch.Saved.insert state8233_0001 verified8233_0001 (
    PriceSearch.Saved.insert state8233_0002 verified8233_0002 (
    PriceSearch.Saved.insert state8233_0003 verified8233_0003 (
    PriceSearch.Saved.insert state8233_0004 verified8233_0004 (
    PriceSearch.Saved.empty ledger8233 ranks8233)))))

private theorem verified8233_0005 : state8233_0005.Tested ledger8233 ranks8233 :=
  saved8233_0005.completes state8233_0005 (by decide +kernel)

private def state8233_0006 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(3,0,9)],[0,1,4,5,6,7],424525824⟩

private theorem verified8233_0006 : state8233_0006.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0007 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(3,0,8)],[0,1,4,5,6,7],421085184⟩

private theorem verified8233_0007 : state8233_0007.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0008 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(3,0,1)],[0,1,4,5,6,7],419119104⟩

private theorem verified8233_0008 : state8233_0008.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0009 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(3,0,5)],[0,1,4,5,6,7],418381824⟩

private theorem verified8233_0009 : state8233_0009.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0010 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(3,0,4)],[0,1,4,5,6,7],417644544⟩

private theorem verified8233_0010 : state8233_0010.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0011 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(3,0,6)],[0,1,4,5,6,7],417644544⟩

private theorem verified8233_0011 : state8233_0011.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0012 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,8),(3,0,2),(4,1,4)],[0,1,5,6,7],681910272⟩

private theorem verified8233_0012 : state8233_0012.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0013 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(3,0,2)],[0,1,4,5,6,7],458637312⟩

private def saved8233_0013 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0012 verified8233_0012 (
    PriceSearch.Saved.empty ledger8233 ranks8233)

private theorem verified8233_0013 : state8233_0013.Tested ledger8233 ranks8233 :=
  saved8233_0013.completes state8233_0013 (by decide +kernel)

private def state8233_0014 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(3,0,9)],[0,1,4,5,6,7],429846528⟩

private theorem verified8233_0014 : state8233_0014.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0015 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(3,0,8)],[0,1,4,5,6,7],443940864⟩

private theorem verified8233_0015 : state8233_0015.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0016 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(3,0,7)],[0,1,4,5,6,7],429232128⟩

private theorem verified8233_0016 : state8233_0016.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0017 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(3,0,1)],[0,1,4,5,6,7],427819008⟩

private theorem verified8233_0017 : state8233_0017.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0018 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(3,0,4)],[0,1,4,5,6,7],423948288⟩

private theorem verified8233_0018 : state8233_0018.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0019 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(4,1,4)],[0,1,3,5,6,7],447381504⟩

private theorem verified8233_0019 : state8233_0019.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0020 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(4,1,4)],[0,1,3,5,6,7],440500224⟩

private theorem verified8233_0020 : state8233_0020.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0021 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,9),(4,1,10)],[0,1,3,5,6,7],389382144⟩

private theorem verified8233_0021 : state8233_0021.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0022 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,4),(4,1,4)],[0,1,3,5,6,7],429637632⟩

private theorem verified8233_0022 : state8233_0022.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0023 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,5),(4,1,4)],[0,1,3,5,6,7],433864704⟩

private theorem verified8233_0023 : state8233_0023.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0024 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,7),(4,1,4)],[0,1,3,5,6,7],433373184⟩

private theorem verified8233_0024 : state8233_0024.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0025 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,2)],[0,1,3,4,5,6,7],239665152⟩

private def saved8233_0025 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0005 verified8233_0005 (
    PriceSearch.Saved.insert state8233_0006 verified8233_0006 (
    PriceSearch.Saved.insert state8233_0007 verified8233_0007 (
    PriceSearch.Saved.insert state8233_0008 verified8233_0008 (
    PriceSearch.Saved.insert state8233_0009 verified8233_0009 (
    PriceSearch.Saved.insert state8233_0010 verified8233_0010 (
    PriceSearch.Saved.insert state8233_0011 verified8233_0011 (
    PriceSearch.Saved.empty ledger8233 ranks8233)))))))

private theorem verified8233_0025 : state8233_0025.Tested ledger8233 ranks8233 :=
  saved8233_0025.completes state8233_0025 (by decide +kernel)

private def state8233_0026 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,8)],[0,1,3,4,5,6,7],235044864⟩

private def saved8233_0026 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0013 verified8233_0013 (
    PriceSearch.Saved.insert state8233_0014 verified8233_0014 (
    PriceSearch.Saved.insert state8233_0015 verified8233_0015 (
    PriceSearch.Saved.insert state8233_0016 verified8233_0016 (
    PriceSearch.Saved.insert state8233_0017 verified8233_0017 (
    PriceSearch.Saved.insert state8233_0018 verified8233_0018 (
    PriceSearch.Saved.empty ledger8233 ranks8233))))))

private theorem verified8233_0026 : state8233_0026.Tested ledger8233 ranks8233 :=
  saved8233_0026.completes state8233_0026 (by decide +kernel)

private def state8233_0027 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,6)],[0,1,3,4,5,6,7],199163904⟩

private theorem verified8233_0027 : state8233_0027.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0028 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,9)],[0,1,3,4,5,6,7],206536704⟩

private def saved8233_0028 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0020 verified8233_0020 (
    PriceSearch.Saved.insert state8233_0021 verified8233_0021 (
    PriceSearch.Saved.empty ledger8233 ranks8233))

private theorem verified8233_0028 : state8233_0028.Tested ledger8233 ranks8233 :=
  saved8233_0028.completes state8233_0028 (by decide +kernel)

private def state8233_0029 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,3)],[0,1,3,4,5,6,7],212434944⟩

private def saved8233_0029 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0019 verified8233_0019 (
    PriceSearch.Saved.empty ledger8233 ranks8233)

private theorem verified8233_0029 : state8233_0029.Tested ledger8233 ranks8233 :=
  saved8233_0029.completes state8233_0029 (by decide +kernel)

private def state8233_0030 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,4)],[0,1,3,4,5,6,7],199163904⟩

private def saved8233_0030 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0022 verified8233_0022 (
    PriceSearch.Saved.empty ledger8233 ranks8233)

private theorem verified8233_0030 : state8233_0030.Tested ledger8233 ranks8233 :=
  saved8233_0030.completes state8233_0030 (by decide +kernel)

private def state8233_0031 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,5)],[0,1,3,4,5,6,7],198918144⟩

private def saved8233_0031 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0023 verified8233_0023 (
    PriceSearch.Saved.empty ledger8233 ranks8233)

private theorem verified8233_0031 : state8233_0031.Tested ledger8233 ranks8233 :=
  saved8233_0031.completes state8233_0031 (by decide +kernel)

private def state8233_0032 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,7)],[0,1,3,4,5,6,7],198918144⟩

private def saved8233_0032 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0024 verified8233_0024 (
    PriceSearch.Saved.empty ledger8233 ranks8233)

private theorem verified8233_0032 : state8233_0032.Tested ledger8233 ranks8233 :=
  saved8233_0032.completes state8233_0032 (by decide +kernel)

private def state8233_0033 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,0)],[0,1,3,4,5,6,7],172867584⟩

private theorem verified8233_0033 : state8233_0033.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0034 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,2)],[0,1,3,4,5,6,7],131088384⟩

private theorem verified8233_0034 : state8233_0034.Tested ledger8233 ranks8233 :=
  by decide +kernel

private def state8233_0035 : PriceSearch.SearchPosition := ledger8233.rootPosition

private def saved8233_0035 : PriceSearch.Saved ledger8233 ranks8233 :=
  PriceSearch.Saved.insert state8233_0025 verified8233_0025 (
    PriceSearch.Saved.insert state8233_0026 verified8233_0026 (
    PriceSearch.Saved.insert state8233_0027 verified8233_0027 (
    PriceSearch.Saved.insert state8233_0028 verified8233_0028 (
    PriceSearch.Saved.insert state8233_0029 verified8233_0029 (
    PriceSearch.Saved.insert state8233_0030 verified8233_0030 (
    PriceSearch.Saved.insert state8233_0031 verified8233_0031 (
    PriceSearch.Saved.insert state8233_0032 verified8233_0032 (
    PriceSearch.Saved.insert state8233_0033 verified8233_0033 (
    PriceSearch.Saved.insert state8233_0034 verified8233_0034 (
    PriceSearch.Saved.empty ledger8233 ranks8233))))))))))

private theorem verified8233_0035 : state8233_0035.Tested ledger8233 ranks8233 :=
  saved8233_0035.completes state8233_0035 (by decide +kernel)

theorem covered8233 : ledger8233.Certificate :=
  ledger8233.certificate_search ranks8233 checkedHeader8233 verified8233_0035

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8246 : ledger8246.sortedSlot ranks8246 0=true :=
  by decide +kernel

private theorem ordered_1_8246 : ledger8246.sortedSlot ranks8246 1=true :=
  by decide +kernel

private theorem ordered_2_8246 : ledger8246.sortedSlot ranks8246 2=true :=
  by decide +kernel

private theorem ordered_3_8246 : ledger8246.sortedSlot ranks8246 3=true :=
  by decide +kernel

private theorem ordered_4_8246 : ledger8246.sortedSlot ranks8246 4=true :=
  by decide +kernel

private theorem ordered_5_8246 : ledger8246.sortedSlot ranks8246 5=true :=
  by decide +kernel

private theorem ordered_6_8246 : ledger8246.sortedSlot ranks8246 6=true :=
  by decide +kernel

private theorem ordered_7_8246 : ledger8246.sortedSlot ranks8246 7=true :=
  by decide +kernel

private theorem names_0_8246 : ledger8246.coveredSlot ranks8246 0=true :=
  by decide +kernel

private theorem names_1_8246 : ledger8246.coveredSlot ranks8246 1=true :=
  by decide +kernel

private theorem names_2_8246 : ledger8246.coveredSlot ranks8246 2=true :=
  by decide +kernel

private theorem names_3_8246 : ledger8246.coveredSlot ranks8246 3=true :=
  by decide +kernel

private theorem names_4_8246 : ledger8246.coveredSlot ranks8246 4=true :=
  by decide +kernel

private theorem names_5_8246 : ledger8246.coveredSlot ranks8246 5=true :=
  by decide +kernel

private theorem names_6_8246 : ledger8246.coveredSlot ranks8246 6=true :=
  by decide +kernel

private theorem names_7_8246 : ledger8246.coveredSlot ranks8246 7=true :=
  by decide +kernel

private theorem checkedSlots8246 : ledger8246.slotChecks ranks8246=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8246.sortedSlot ranks8246 u && ledger8246.coveredSlot ranks8246 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8246,names_0_8246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8246,names_1_8246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8246,names_2_8246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8246,names_3_8246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8246,names_4_8246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8246,names_5_8246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8246,names_6_8246⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8246,names_7_8246⟩)

private theorem pair0_1_8246 : ledger8246.rawTestPair ranks8246 0 1=true :=
  by decide +kernel

private theorem pair0_2_8246 : ledger8246.rawTestPair ranks8246 0 2=true :=
  by decide +kernel

private theorem pair0_3_8246 : ledger8246.rawTestPair ranks8246 0 3=true :=
  by decide +kernel

private theorem pair0_4_8246 : ledger8246.rawTestPair ranks8246 0 4=true :=
  by decide +kernel

private theorem pair0_5_8246 : ledger8246.rawTestPair ranks8246 0 5=true :=
  by decide +kernel

private theorem pair0_6_8246 : ledger8246.rawTestPair ranks8246 0 6=true :=
  by decide +kernel

private theorem pair0_7_8246 : ledger8246.rawTestPair ranks8246 0 7=true :=
  by decide +kernel

private theorem pairs0_8246 : (List.finRange 8).all (ledger8246.rawTestPair ranks8246 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8246.rawTestPair ranks8246 0)
    (by decide +kernel) pair0_1_8246 pair0_2_8246 pair0_3_8246 pair0_4_8246 pair0_5_8246 pair0_6_8246 pair0_7_8246

private theorem pairs1_8246 : (List.finRange 8).all (ledger8246.rawTestPair ranks8246 1)=true :=
  by decide +kernel

private theorem pairs2_8246 : (List.finRange 8).all (ledger8246.rawTestPair ranks8246 2)=true :=
  by decide +kernel

private theorem pairs3_8246 : (List.finRange 8).all (ledger8246.rawTestPair ranks8246 3)=true :=
  by decide +kernel

private theorem pairs4_8246 : (List.finRange 8).all (ledger8246.rawTestPair ranks8246 4)=true :=
  by decide +kernel

private theorem pairs5_8246 : (List.finRange 8).all (ledger8246.rawTestPair ranks8246 5)=true :=
  by decide +kernel

private theorem pairs6_8246 : (List.finRange 8).all (ledger8246.rawTestPair ranks8246 6)=true :=
  by decide +kernel

private theorem pairs7_8246 : (List.finRange 8).all (ledger8246.rawTestPair ranks8246 7)=true :=
  by decide +kernel

private theorem tail_0_8246 : ledger8246.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8246 : ledger8246.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8246 : ledger8246.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8246 : ledger8246.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8246 : ledger8246.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8246 : ledger8246.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8246 : ledger8246.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8246 : ledger8246.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8246 : ledger8246.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8246 : ledger8246.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8246 : ledger8246.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8246 : ledger8246.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8246 : ledger8246.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8246 : ledger8246.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8246 : ledger8246.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8246 : ledger8246.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8246 : ledger8246.searchHeader ranks8246=true :=
  ledger8246.header_of_parts ranks8246 checkedSlots8246
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8246.rawTestPair ranks8246 u)) pairs0_8246 pairs1_8246 pairs2_8246 pairs3_8246 pairs4_8246 pairs5_8246 pairs6_8246 pairs7_8246)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8246.tailWindow) tail_0_8246 tail_1_8246 tail_2_8246 tail_3_8246 tail_4_8246 tail_5_8246 tail_6_8246 tail_7_8246 tail_8_8246 tail_9_8246 tail_10_8246 tail_11_8246 tail_12_8246 tail_13_8246 tail_14_8246 tail_15_8246)

private def state8246_0000 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,8),(3,0,2),(1,0,4)],[0,2,4,6,7],671576064⟩

private theorem verified8246_0000 : state8246_0000.Tested ledger8246 ranks8246 :=
  by decide +kernel

private def state8246_0001 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(3,0,2)],[0,1,2,4,6,7],443756544⟩

private def saved8246_0001 : PriceSearch.Saved ledger8246 ranks8246 :=
  PriceSearch.Saved.insert state8246_0000 verified8246_0000 (
    PriceSearch.Saved.empty ledger8246 ranks8246)

private theorem verified8246_0001 : state8246_0001.Tested ledger8246 ranks8246 :=
  saved8246_0001.completes state8246_0001 (by decide +kernel)

private def state8246_0002 : PriceSearch.SearchPosition := ⟨6,12,[(5,0,8),(3,0,11)],[0,1,2,4,6,7],395065344⟩

private theorem verified8246_0002 : state8246_0002.Tested ledger8246 ranks8246 :=
  by decide +kernel

private def state8246_0003 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,9),(3,0,2)],[0,1,2,4,6,7],424587264⟩

private theorem verified8246_0003 : state8246_0003.Tested ledger8246 ranks8246 :=
  by decide +kernel

private def state8246_0004 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,8)],[0,1,2,3,4,6,7],242393088⟩

private def saved8246_0004 : PriceSearch.Saved ledger8246 ranks8246 :=
  PriceSearch.Saved.insert state8246_0001 verified8246_0001 (
    PriceSearch.Saved.insert state8246_0002 verified8246_0002 (
    PriceSearch.Saved.empty ledger8246 ranks8246))

private theorem verified8246_0004 : state8246_0004.Tested ledger8246 ranks8246 :=
  saved8246_0004.completes state8246_0004 (by decide +kernel)

private def state8246_0005 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,9)],[0,1,2,3,4,6,7],224538624⟩

private def saved8246_0005 : PriceSearch.Saved ledger8246 ranks8246 :=
  PriceSearch.Saved.insert state8246_0003 verified8246_0003 (
    PriceSearch.Saved.empty ledger8246 ranks8246)

private theorem verified8246_0005 : state8246_0005.Tested ledger8246 ranks8246 :=
  saved8246_0005.completes state8246_0005 (by decide +kernel)

private def state8246_0006 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,10)],[0,1,2,3,4,6,7],208318464⟩

private theorem verified8246_0006 : state8246_0006.Tested ledger8246 ranks8246 :=
  by decide +kernel

private def state8246_0007 : PriceSearch.SearchPosition := ⟨7,12,[(5,0,11)],[0,1,2,3,4,6,7],203126784⟩

private theorem verified8246_0007 : state8246_0007.Tested ledger8246 ranks8246 :=
  by decide +kernel

private def state8246_0008 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,7)],[0,1,2,3,4,6,7],191483904⟩

private theorem verified8246_0008 : state8246_0008.Tested ledger8246 ranks8246 :=
  by decide +kernel

private def state8246_0009 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,6)],[0,1,2,3,4,6,7],199163904⟩

private theorem verified8246_0009 : state8246_0009.Tested ledger8246 ranks8246 :=
  by decide +kernel

private def state8246_0010 : PriceSearch.SearchPosition := ledger8246.rootPosition

private def saved8246_0010 : PriceSearch.Saved ledger8246 ranks8246 :=
  PriceSearch.Saved.insert state8246_0004 verified8246_0004 (
    PriceSearch.Saved.insert state8246_0005 verified8246_0005 (
    PriceSearch.Saved.insert state8246_0006 verified8246_0006 (
    PriceSearch.Saved.insert state8246_0007 verified8246_0007 (
    PriceSearch.Saved.insert state8246_0008 verified8246_0008 (
    PriceSearch.Saved.insert state8246_0009 verified8246_0009 (
    PriceSearch.Saved.empty ledger8246 ranks8246))))))

private theorem verified8246_0010 : state8246_0010.Tested ledger8246 ranks8246 :=
  saved8246_0010.completes state8246_0010 (by decide +kernel)

theorem covered8246 : ledger8246.Certificate :=
  ledger8246.certificate_search ranks8246 checkedHeader8246 verified8246_0010

end Levine.BookPair.PriceChecks
