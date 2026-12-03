import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceData.Part067
import Levine.BookPairPriceData.Part068
import Levine.BookPairPriceData.Part071
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part067
import Levine.BookPairPriceRankData.Part068
import Levine.BookPairPriceRankData.Part071
import Levine.BookPairPriceSlotChecks


namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8136_0000 : PriceSearch.SearchPosition := ⟨3,9,[(2,0,2),(4,0,4),(6,0,6),(5,0,5),(7,0,7)],[0,1,3],1125998592⟩

theorem verified8136_0000 : state8136_0000.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0001 : PriceSearch.SearchPosition := ⟨4,9,[(2,0,2),(4,0,4),(6,0,6),(5,0,5)],[0,1,3,7],920788992⟩

private def saved8136_0001 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0000 verified8136_0000 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0001 : state8136_0001.Tested ledger8136 ranks8136 :=
  saved8136_0001.completes state8136_0001 (by decide +kernel)

def state8136_0002 : PriceSearch.SearchPosition := ⟨4,10,[(2,0,2),(4,0,4),(6,0,6),(5,0,9)],[0,1,3,7],870100992⟩

theorem verified8136_0002 : state8136_0002.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0003 : PriceSearch.SearchPosition := ⟨4,9,[(2,0,2),(4,0,4),(6,0,6),(5,0,2)],[0,1,3,7],871145472⟩

theorem verified8136_0003 : state8136_0003.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0004 : PriceSearch.SearchPosition := ⟨4,9,[(2,0,2),(4,0,4),(6,0,6),(5,0,6)],[0,1,3,7],866844672⟩

theorem verified8136_0004 : state8136_0004.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0005 : PriceSearch.SearchPosition := ⟨4,9,[(2,0,2),(4,0,4),(6,0,6),(5,0,8)],[0,1,3,7],863895552⟩

theorem verified8136_0005 : state8136_0005.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0006 : PriceSearch.SearchPosition := ⟨4,9,[(2,0,2),(4,0,4),(6,0,6),(5,0,4)],[0,1,3,7],863404032⟩

theorem verified8136_0006 : state8136_0006.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0007 : PriceSearch.SearchPosition := ⟨4,9,[(2,0,2),(4,0,4),(6,0,6),(5,0,3)],[0,1,3,7],855416832⟩

theorem verified8136_0007 : state8136_0007.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0008 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,0,6)],[0,1,3,5,7],691740672⟩

private def saved8136_0008 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0001 verified8136_0001 (
    PriceSearch.Saved.insert state8136_0002 verified8136_0002 (
    PriceSearch.Saved.insert state8136_0003 verified8136_0003 (
    PriceSearch.Saved.insert state8136_0004 verified8136_0004 (
    PriceSearch.Saved.insert state8136_0005 verified8136_0005 (
    PriceSearch.Saved.insert state8136_0006 verified8136_0006 (
    PriceSearch.Saved.insert state8136_0007 verified8136_0007 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))

theorem verified8136_0008 : state8136_0008.Tested ledger8136 ranks8136 :=
  saved8136_0008.completes state8136_0008 (by decide +kernel)

def state8136_0009 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,4),(6,0,9)],[0,1,3,5,7],655177728⟩

theorem verified8136_0009 : state8136_0009.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0010 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,0,7)],[0,1,3,5,7],652836864⟩

theorem verified8136_0010 : state8136_0010.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0011 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,0,1)],[0,1,3,5,7],640794624⟩

theorem verified8136_0011 : state8136_0011.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0012 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,0,8)],[0,1,3,5,7],653242368⟩

theorem verified8136_0012 : state8136_0012.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0013 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,0,5)],[0,1,3,5,7],656523264⟩

theorem verified8136_0013 : state8136_0013.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0014 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,0,3)],[0,1,3,5,7],654802944⟩

theorem verified8136_0014 : state8136_0014.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0015 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,0,2)],[0,1,3,5,7],627597312⟩

theorem verified8136_0015 : state8136_0015.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0016 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,0,4)],[0,1,3,5,7],612974592⟩

theorem verified8136_0016 : state8136_0016.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0017 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,4),(6,9,6)],[0,1,3,5,7],602836992⟩

theorem verified8136_0017 : state8136_0017.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0018 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,3,6)],[0,1,3,5,7],595894272⟩

theorem verified8136_0018 : state8136_0018.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0019 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,4),(6,5,6)],[0,1,3,5,7],587169792⟩

theorem verified8136_0019 : state8136_0019.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0020 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,7),(3,0,3)],[0,1,5,6,7],651952128⟩

theorem verified8136_0020 : state8136_0020.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0021 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,7),(3,0,9)],[0,1,5,6,7],586850304⟩

theorem verified8136_0021 : state8136_0021.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0022 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,7),(3,0,4)],[0,1,5,6,7],590413824⟩

theorem verified8136_0022 : state8136_0022.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0023 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,7),(3,0,2)],[0,1,5,6,7],597946368⟩

theorem verified8136_0023 : state8136_0023.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0024 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,8),(6,0,6)],[0,1,3,5,7],653242368⟩

theorem verified8136_0024 : state8136_0024.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0025 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,2),(6,0,6)],[0,1,3,5,7],627597312⟩

theorem verified8136_0025 : state8136_0025.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0026 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,3),(6,0,6)],[0,1,3,5,7],654802944⟩

theorem verified8136_0026 : state8136_0026.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0027 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,3)],[0,1,5,6,7],662611968⟩

theorem verified8136_0027 : state8136_0027.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0028 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,9)],[0,1,5,6,7],593608704⟩

theorem verified8136_0028 : state8136_0028.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0029 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,2)],[0,1,5,6,7],609067008⟩

theorem verified8136_0029 : state8136_0029.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0030 : PriceSearch.SearchPosition := ⟨5,11,[(2,0,2),(4,0,9),(3,0,10)],[0,1,5,6,7],599937024⟩

theorem verified8136_0030 : state8136_0030.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0031 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,4)],[0,1,5,6,7],598032384⟩

theorem verified8136_0031 : state8136_0031.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0032 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,8)],[0,1,5,6,7],596557824⟩

theorem verified8136_0032 : state8136_0032.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0033 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,5)],[0,1,5,6,7],599629824⟩

theorem verified8136_0033 : state8136_0033.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0034 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,6)],[0,1,5,6,7],596926464⟩

theorem verified8136_0034 : state8136_0034.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0035 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,7)],[0,1,5,6,7],583999488⟩

theorem verified8136_0035 : state8136_0035.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0036 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,2),(4,0,9),(3,0,1)],[0,1,5,6,7],574439424⟩

theorem verified8136_0036 : state8136_0036.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0037 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,5),(6,0,6)],[0,1,3,5,7],652836864⟩

theorem verified8136_0037 : state8136_0037.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0038 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,2),(4,0,1),(6,0,6)],[0,1,3,5,7],640794624⟩

theorem verified8136_0038 : state8136_0038.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0039 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,0,3)],[0,1,3,5,6,7],436813824⟩

private def saved8136_0039 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0026 verified8136_0026 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0039 : state8136_0039.Tested ledger8136 ranks8136 :=
  saved8136_0039.completes state8136_0039 (by decide +kernel)

def state8136_0040 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,0,7)],[0,1,3,5,6,7],440254464⟩

private def saved8136_0040 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0020 verified8136_0020 (
    PriceSearch.Saved.insert state8136_0021 verified8136_0021 (
    PriceSearch.Saved.insert state8136_0022 verified8136_0022 (
    PriceSearch.Saved.insert state8136_0023 verified8136_0023 (
    PriceSearch.Saved.empty ledger8136 ranks8136))))

theorem verified8136_0040 : state8136_0040.Tested ledger8136 ranks8136 :=
  saved8136_0040.completes state8136_0040 (by decide +kernel)

def state8136_0041 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,0,5)],[0,1,3,5,6,7],434601984⟩

private def saved8136_0041 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0037 verified8136_0037 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0041 : state8136_0041.Tested ledger8136 ranks8136 :=
  saved8136_0041.completes state8136_0041 (by decide +kernel)

def state8136_0042 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,0,8)],[0,1,3,5,6,7],436076544⟩

private def saved8136_0042 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0024 verified8136_0024 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0042 : state8136_0042.Tested ledger8136 ranks8136 :=
  saved8136_0042.completes state8136_0042 (by decide +kernel)

def state8136_0043 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,0,4)],[0,1,3,5,6,7],488742912⟩

private def saved8136_0043 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0008 verified8136_0008 (
    PriceSearch.Saved.insert state8136_0009 verified8136_0009 (
    PriceSearch.Saved.insert state8136_0010 verified8136_0010 (
    PriceSearch.Saved.insert state8136_0011 verified8136_0011 (
    PriceSearch.Saved.insert state8136_0012 verified8136_0012 (
    PriceSearch.Saved.insert state8136_0013 verified8136_0013 (
    PriceSearch.Saved.insert state8136_0014 verified8136_0014 (
    PriceSearch.Saved.insert state8136_0015 verified8136_0015 (
    PriceSearch.Saved.insert state8136_0016 verified8136_0016 (
    PriceSearch.Saved.insert state8136_0017 verified8136_0017 (
    PriceSearch.Saved.insert state8136_0018 verified8136_0018 (
    PriceSearch.Saved.insert state8136_0019 verified8136_0019 (
    PriceSearch.Saved.empty ledger8136 ranks8136))))))))))))

theorem verified8136_0043 : state8136_0043.Tested ledger8136 ranks8136 :=
  saved8136_0043.completes state8136_0043 (by decide +kernel)

def state8136_0044 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,0,9)],[0,1,3,5,6,7],440690688⟩

private def saved8136_0044 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0027 verified8136_0027 (
    PriceSearch.Saved.insert state8136_0028 verified8136_0028 (
    PriceSearch.Saved.insert state8136_0029 verified8136_0029 (
    PriceSearch.Saved.insert state8136_0030 verified8136_0030 (
    PriceSearch.Saved.insert state8136_0031 verified8136_0031 (
    PriceSearch.Saved.insert state8136_0032 verified8136_0032 (
    PriceSearch.Saved.insert state8136_0033 verified8136_0033 (
    PriceSearch.Saved.insert state8136_0034 verified8136_0034 (
    PriceSearch.Saved.insert state8136_0035 verified8136_0035 (
    PriceSearch.Saved.insert state8136_0036 verified8136_0036 (
    PriceSearch.Saved.empty ledger8136 ranks8136))))))))))

theorem verified8136_0044 : state8136_0044.Tested ledger8136 ranks8136 :=
  saved8136_0044.completes state8136_0044 (by decide +kernel)

def state8136_0045 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,0,6)],[0,1,3,5,6,7],420667392⟩

theorem verified8136_0045 : state8136_0045.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0046 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,0,1)],[0,1,3,5,6,7],427720704⟩

private def saved8136_0046 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0038 verified8136_0038 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0046 : state8136_0046.Tested ledger8136 ranks8136 :=
  saved8136_0046.completes state8136_0046 (by decide +kernel)

def state8136_0047 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,0,2)],[0,1,3,5,6,7],435290112⟩

private def saved8136_0047 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0025 verified8136_0025 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0047 : state8136_0047.Tested ledger8136 ranks8136 :=
  saved8136_0047.completes state8136_0047 (by decide +kernel)

def state8136_0048 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,9,4)],[0,1,3,5,6,7],387551232⟩

theorem verified8136_0048 : state8136_0048.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0049 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,6,4)],[0,1,3,5,6,7],385032192⟩

theorem verified8136_0049 : state8136_0049.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0050 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,3,4)],[0,1,3,5,6,7],384417792⟩

theorem verified8136_0050 : state8136_0050.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0051 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,5,4)],[0,1,3,5,6,7],381468672⟩

theorem verified8136_0051 : state8136_0051.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0052 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,7,4)],[0,1,3,5,6,7],372867072⟩

theorem verified8136_0052 : state8136_0052.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0053 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,2,4)],[0,1,3,5,6,7],379502592⟩

theorem verified8136_0053 : state8136_0053.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0054 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,1,4)],[0,1,3,5,6,7],379625472⟩

theorem verified8136_0054 : state8136_0054.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0055 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,8,4)],[0,1,3,5,6,7],373604352⟩

theorem verified8136_0055 : state8136_0055.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0056 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,6,9)],[0,1,3,5,6,7],334823424⟩

theorem verified8136_0056 : state8136_0056.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0057 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,6,2)],[0,1,3,5,6,7],337526784⟩

theorem verified8136_0057 : state8136_0057.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0058 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,6,1)],[0,1,3,5,6,7],332120064⟩

theorem verified8136_0058 : state8136_0058.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0059 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,6,3)],[0,1,3,5,6,7],328925184⟩

theorem verified8136_0059 : state8136_0059.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0060 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,6,5)],[0,1,3,5,6,7],328679424⟩

theorem verified8136_0060 : state8136_0060.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0061 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,7,3)],[0,1,3,5,6,7],315813888⟩

theorem verified8136_0061 : state8136_0061.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0062 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,7,9)],[0,1,3,5,6,7],316305408⟩

theorem verified8136_0062 : state8136_0062.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0063 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,3,2)],[0,1,3,5,6,7],326221824⟩

theorem verified8136_0063 : state8136_0063.Tested ledger8136 ranks8136 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8136_0064 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,6,8)],[0,1,3,5,6,7],328433664⟩

theorem verified8136_0064 : state8136_0064.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0065 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,6,7)],[0,1,3,5,6,7],334086144⟩

theorem verified8136_0065 : state8136_0065.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0066 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,2,7)],[0,1,3,5,6,7],326221824⟩

theorem verified8136_0066 : state8136_0066.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0067 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,3,9)],[0,1,3,5,6,7],324323328⟩

theorem verified8136_0067 : state8136_0067.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0068 : PriceSearch.SearchPosition := ⟨6,11,[(2,0,2),(4,9,10)],[0,1,3,5,6,7],322157568⟩

theorem verified8136_0068 : state8136_0068.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0069 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,9,8)],[0,1,3,5,6,7],322756608⟩

theorem verified8136_0069 : state8136_0069.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0070 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,3,8)],[0,1,3,5,6,7],321220608⟩

theorem verified8136_0070 : state8136_0070.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0071 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,5,9)],[0,1,3,5,6,7],323493888⟩

theorem verified8136_0071 : state8136_0071.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0072 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,1,9)],[0,1,3,5,6,7],323026944⟩

theorem verified8136_0072 : state8136_0072.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0073 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,2,9)],[0,1,3,5,6,7],322234368⟩

theorem verified8136_0073 : state8136_0073.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0074 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,8,9)],[0,1,3,5,6,7],320937984⟩

theorem verified8136_0074 : state8136_0074.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0075 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,2,3)],[0,1,3,5,6,7],323272704⟩

theorem verified8136_0075 : state8136_0075.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0076 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,9,2)],[0,1,3,5,6,7],321306624⟩

theorem verified8136_0076 : state8136_0076.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0077 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,9,1)],[0,1,3,5,6,7],320944128⟩

theorem verified8136_0077 : state8136_0077.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0078 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,9,3)],[0,1,3,5,6,7],319832064⟩

theorem verified8136_0078 : state8136_0078.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0079 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,9,5)],[0,1,3,5,6,7],318971904⟩

theorem verified8136_0079 : state8136_0079.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0080 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,3,7)],[0,1,3,5,6,7],330399744⟩

theorem verified8136_0080 : state8136_0080.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0081 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,2,1)],[0,1,3,5,6,7],314179584⟩

theorem verified8136_0081 : state8136_0081.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0082 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,2),(4,9,7)],[0,1,3,5,6,7],326590464⟩

theorem verified8136_0082 : state8136_0082.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0083 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,5,2)],[0,1,3,5,6,7],324046848⟩

theorem verified8136_0083 : state8136_0083.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0084 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,5,1)],[0,1,3,5,6,7],322940928⟩

theorem verified8136_0084 : state8136_0084.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0085 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,1,5)],[0,1,3,5,6,7],320815104⟩

theorem verified8136_0085 : state8136_0085.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0086 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,2,5)],[0,1,3,5,6,7],320569344⟩

theorem verified8136_0086 : state8136_0086.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0087 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,3,5)],[0,1,3,5,6,7],318849024⟩

theorem verified8136_0087 : state8136_0087.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0088 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,2),(4,3,1)],[0,1,3,5,6,7],316305408⟩

theorem verified8136_0088 : state8136_0088.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0089 : PriceSearch.SearchPosition := ⟨4,9,[(2,0,1),(4,0,4),(5,0,5),(6,0,6)],[0,1,3,7],897933312⟩

theorem verified8136_0089 : state8136_0089.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0090 : PriceSearch.SearchPosition := ⟨4,9,[(2,0,1),(4,0,4),(5,0,5),(6,0,7)],[0,1,3,7],859926528⟩

theorem verified8136_0090 : state8136_0090.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0091 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,4),(5,0,5)],[0,1,3,6,7],689160192⟩

private def saved8136_0091 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0089 verified8136_0089 (
    PriceSearch.Saved.insert state8136_0090 verified8136_0090 (
    PriceSearch.Saved.empty ledger8136 ranks8136))

theorem verified8136_0091 : state8136_0091.Tested ledger8136 ranks8136 :=
  saved8136_0091.completes state8136_0091 (by decide +kernel)

def state8136_0092 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,1),(4,0,4),(5,0,9)],[0,1,3,6,7],653217792⟩

theorem verified8136_0092 : state8136_0092.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0093 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,4),(5,0,2)],[0,1,3,6,7],659300352⟩

theorem verified8136_0093 : state8136_0093.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0094 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,4),(5,0,6)],[0,1,3,6,7],657727488⟩

theorem verified8136_0094 : state8136_0094.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0095 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,4),(5,0,4)],[0,1,3,6,7],639356928⟩

theorem verified8136_0095 : state8136_0095.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0096 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,4),(5,0,8)],[0,1,3,6,7],649592832⟩

theorem verified8136_0096 : state8136_0096.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0097 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,4),(5,0,3)],[0,1,3,6,7],654348288⟩

theorem verified8136_0097 : state8136_0097.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0098 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,4),(5,0,7)],[0,1,3,6,7],629686272⟩

theorem verified8136_0098 : state8136_0098.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0099 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,4),(5,0,1)],[0,1,3,6,7],624734208⟩

theorem verified8136_0099 : state8136_0099.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0100 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,7),(3,0,3)],[0,1,5,6,7],620470272⟩

theorem verified8136_0100 : state8136_0100.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0101 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,8),(6,0,6)],[0,1,3,5,7],643350528⟩

theorem verified8136_0101 : state8136_0101.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0102 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,3),(6,0,6)],[0,1,3,5,7],650575872⟩

theorem verified8136_0102 : state8136_0102.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0103 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,1),(4,0,9),(6,0,6)],[0,1,3,5,7],648486912⟩

theorem verified8136_0103 : state8136_0103.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0104 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,1),(4,0,9),(6,0,5)],[0,1,3,5,7],617816064⟩

theorem verified8136_0104 : state8136_0104.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0105 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,1),(4,0,5),(6,0,6)],[0,1,3,5,7],650575872⟩

theorem verified8136_0105 : state8136_0105.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0106 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,0,9)],[0,1,3,5,6,7],436604928⟩

private def saved8136_0106 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0103 verified8136_0103 (
    PriceSearch.Saved.insert state8136_0104 verified8136_0104 (
    PriceSearch.Saved.empty ledger8136 ranks8136))

theorem verified8136_0106 : state8136_0106.Tested ledger8136 ranks8136 :=
  saved8136_0106.completes state8136_0106 (by decide +kernel)

def state8136_0107 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,0,3)],[0,1,3,5,6,7],439615488⟩

private def saved8136_0107 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0102 verified8136_0102 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0107 : state8136_0107.Tested ledger8136 ranks8136 :=
  saved8136_0107.completes state8136_0107 (by decide +kernel)

def state8136_0108 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,0,4)],[0,1,3,5,6,7],469082112⟩

private def saved8136_0108 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0091 verified8136_0091 (
    PriceSearch.Saved.insert state8136_0092 verified8136_0092 (
    PriceSearch.Saved.insert state8136_0093 verified8136_0093 (
    PriceSearch.Saved.insert state8136_0094 verified8136_0094 (
    PriceSearch.Saved.insert state8136_0095 verified8136_0095 (
    PriceSearch.Saved.insert state8136_0096 verified8136_0096 (
    PriceSearch.Saved.insert state8136_0097 verified8136_0097 (
    PriceSearch.Saved.insert state8136_0098 verified8136_0098 (
    PriceSearch.Saved.insert state8136_0099 verified8136_0099 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))))

theorem verified8136_0108 : state8136_0108.Tested ledger8136 ranks8136 :=
  saved8136_0108.completes state8136_0108 (by decide +kernel)

def state8136_0109 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,0,5)],[0,1,3,5,6,7],436568064⟩

private def saved8136_0109 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0105 verified8136_0105 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0109 : state8136_0109.Tested ledger8136 ranks8136 :=
  saved8136_0109.completes state8136_0109 (by decide +kernel)

def state8136_0110 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,0,7)],[0,1,3,5,6,7],446644224⟩

private def saved8136_0110 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0100 verified8136_0100 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0110 : state8136_0110.Tested ledger8136 ranks8136 :=
  saved8136_0110.completes state8136_0110 (by decide +kernel)

def state8136_0111 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,0,2)],[0,1,3,5,6,7],438288384⟩

theorem verified8136_0111 : state8136_0111.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0112 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,0,8)],[0,1,3,5,6,7],436322304⟩

private def saved8136_0112 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0101 verified8136_0101 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0112 : state8136_0112.Tested ledger8136 ranks8136 :=
  saved8136_0112.completes state8136_0112 (by decide +kernel)

def state8136_0113 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,0,1)],[0,1,3,5,6,7],421281792⟩

theorem verified8136_0113 : state8136_0113.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0114 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,0,6)],[0,1,3,5,6,7],413786112⟩

theorem verified8136_0114 : state8136_0114.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0115 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,9,4)],[0,1,3,5,6,7],367644672⟩

theorem verified8136_0115 : state8136_0115.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0116 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,1,4)],[0,1,3,5,6,7],357138432⟩

theorem verified8136_0116 : state8136_0116.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0117 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,2,4)],[0,1,3,5,6,7],362176512⟩

theorem verified8136_0117 : state8136_0117.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0118 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,5,4)],[0,1,3,5,6,7],358735872⟩

theorem verified8136_0118 : state8136_0118.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0119 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,3,4)],[0,1,3,5,6,7],363651072⟩

theorem verified8136_0119 : state8136_0119.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0120 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,6,4)],[0,1,3,5,6,7],369917952⟩

theorem verified8136_0120 : state8136_0120.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0121 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,7,4)],[0,1,3,5,6,7],340426752⟩

theorem verified8136_0121 : state8136_0121.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0122 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,8,4)],[0,1,3,5,6,7],350748672⟩

theorem verified8136_0122 : state8136_0122.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0123 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,6,9)],[0,1,3,5,6,7],331014144⟩

theorem verified8136_0123 : state8136_0123.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0124 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,9,7)],[0,1,3,5,6,7],332488704⟩

theorem verified8136_0124 : state8136_0124.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0125 : PriceSearch.SearchPosition := ⟨6,11,[(2,0,1),(4,9,10)],[0,1,3,5,6,7],317288448⟩

theorem verified8136_0125 : state8136_0125.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0126 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,3,7)],[0,1,3,5,6,7],336543744⟩

theorem verified8136_0126 : state8136_0126.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0127 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,6,2)],[0,1,3,5,6,7],332857344⟩

theorem verified8136_0127 : state8136_0127.Tested ledger8136 ranks8136 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8136_0128 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,6,7)],[0,1,3,5,6,7],342933504⟩

theorem verified8136_0128 : state8136_0128.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0129 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,1,7)],[0,1,3,5,6,7],331137024⟩

theorem verified8136_0129 : state8136_0129.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0130 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,3,9)],[0,1,3,5,6,7],318148608⟩

theorem verified8136_0130 : state8136_0130.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0131 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,1,9)],[0,1,3,5,6,7],317933568⟩

theorem verified8136_0131 : state8136_0131.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0132 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,2,9)],[0,1,3,5,6,7],317933568⟩

theorem verified8136_0132 : state8136_0132.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0133 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,6,1)],[0,1,3,5,6,7],329170944⟩

theorem verified8136_0133 : state8136_0133.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0134 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,9,8)],[0,1,3,5,6,7],319684608⟩

theorem verified8136_0134 : state8136_0134.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0135 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,6,5)],[0,1,3,5,6,7],331628544⟩

theorem verified8136_0135 : state8136_0135.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0136 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,9,2)],[0,1,3,5,6,7],316643328⟩

theorem verified8136_0136 : state8136_0136.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0137 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,9,1)],[0,1,3,5,6,7],316643328⟩

theorem verified8136_0137 : state8136_0137.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0138 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,9,3)],[0,1,3,5,6,7],316391424⟩

theorem verified8136_0138 : state8136_0138.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0139 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,1),(4,9,5)],[0,1,3,5,6,7],319463424⟩

theorem verified8136_0139 : state8136_0139.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0140 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,1),(4,2,7)],[0,1,3,5,6,7],331382784⟩

theorem verified8136_0140 : state8136_0140.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0141 : PriceSearch.SearchPosition := ⟨4,10,[(2,0,9),(3,0,3),(4,0,4),(1,0,1)],[0,5,6,7],865241088⟩

theorem verified8136_0141 : state8136_0141.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0142 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,4)],[0,1,5,6,7],665812992⟩

private def saved8136_0142 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0141 verified8136_0141 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0142 : state8136_0142.Tested ledger8136 ranks8136 :=
  saved8136_0142.completes state8136_0142 (by decide +kernel)

def state8136_0143 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,2)],[0,1,5,6,7],618098688⟩

theorem verified8136_0143 : state8136_0143.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0144 : PriceSearch.SearchPosition := ⟨5,11,[(2,0,9),(3,0,3),(4,0,10)],[0,1,5,6,7],615948288⟩

theorem verified8136_0144 : state8136_0144.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0145 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,8)],[0,1,5,6,7],612384768⟩

theorem verified8136_0145 : state8136_0145.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0146 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,9)],[0,1,5,6,7],611371008⟩

theorem verified8136_0146 : state8136_0146.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0147 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,5)],[0,1,5,6,7],613761024⟩

theorem verified8136_0147 : state8136_0147.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0148 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,7)],[0,1,5,6,7],606547968⟩

theorem verified8136_0148 : state8136_0148.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0149 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,3)],[0,1,5,6,7],602087424⟩

theorem verified8136_0149 : state8136_0149.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0150 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,6)],[0,1,5,6,7],594137088⟩

theorem verified8136_0150 : state8136_0150.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0151 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,9),(3,0,3),(4,0,1)],[0,1,5,6,7],602333184⟩

theorem verified8136_0151 : state8136_0151.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0152 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,3)],[0,1,4,5,6,7],441556992⟩

private def saved8136_0152 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0142 verified8136_0142 (
    PriceSearch.Saved.insert state8136_0143 verified8136_0143 (
    PriceSearch.Saved.insert state8136_0144 verified8136_0144 (
    PriceSearch.Saved.insert state8136_0145 verified8136_0145 (
    PriceSearch.Saved.insert state8136_0146 verified8136_0146 (
    PriceSearch.Saved.insert state8136_0147 verified8136_0147 (
    PriceSearch.Saved.insert state8136_0148 verified8136_0148 (
    PriceSearch.Saved.insert state8136_0149 verified8136_0149 (
    PriceSearch.Saved.insert state8136_0150 verified8136_0150 (
    PriceSearch.Saved.insert state8136_0151 verified8136_0151 (
    PriceSearch.Saved.empty ledger8136 ranks8136))))))))))

theorem verified8136_0152 : state8136_0152.Tested ledger8136 ranks8136 :=
  saved8136_0152.completes state8136_0152 (by decide +kernel)

def state8136_0153 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,2)],[0,1,4,5,6,7],398475264⟩

theorem verified8136_0153 : state8136_0153.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0154 : PriceSearch.SearchPosition := ⟨6,11,[(2,0,9),(3,0,10)],[0,1,4,5,6,7],387170304⟩

theorem verified8136_0154 : state8136_0154.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0155 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,4)],[0,1,4,5,6,7],384466944⟩

theorem verified8136_0155 : state8136_0155.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0156 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,5)],[0,1,4,5,6,7],384466944⟩

theorem verified8136_0156 : state8136_0156.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0157 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,9)],[0,1,4,5,6,7],384780288⟩

theorem verified8136_0157 : state8136_0157.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0158 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,6)],[0,1,4,5,6,7],384466944⟩

theorem verified8136_0158 : state8136_0158.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0159 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,8)],[0,1,4,5,6,7],381640704⟩

theorem verified8136_0159 : state8136_0159.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0160 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,7)],[0,1,4,5,6,7],384466944⟩

theorem verified8136_0160 : state8136_0160.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0161 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,0,1)],[0,1,4,5,6,7],355074048⟩

theorem verified8136_0161 : state8136_0161.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0162 : PriceSearch.SearchPosition := ⟨6,11,[(2,0,9),(3,10,3)],[0,1,4,5,6,7],342709248⟩

theorem verified8136_0162 : state8136_0162.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0163 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,7,3)],[0,1,4,5,6,7],336427008⟩

theorem verified8136_0163 : state8136_0163.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0164 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,9,3)],[0,1,4,5,6,7],342048768⟩

theorem verified8136_0164 : state8136_0164.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0165 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,1,3)],[0,1,4,5,6,7],339492864⟩

theorem verified8136_0165 : state8136_0165.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0166 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,6,3)],[0,1,4,5,6,7],336427008⟩

theorem verified8136_0166 : state8136_0166.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0167 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,2,3)],[0,1,4,5,6,7],335081472⟩

theorem verified8136_0167 : state8136_0167.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0168 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,8,3)],[0,1,4,5,6,7],331849728⟩

theorem verified8136_0168 : state8136_0168.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0169 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,4,3)],[0,1,4,5,6,7],336427008⟩

theorem verified8136_0169 : state8136_0169.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0170 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,5,3)],[0,1,4,5,6,7],336427008⟩

theorem verified8136_0170 : state8136_0170.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0171 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,1,2)],[0,1,4,5,6,7],306929664⟩

theorem verified8136_0171 : state8136_0171.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0172 : PriceSearch.SearchPosition := ⟨6,11,[(2,0,9),(3,1,10)],[0,1,4,5,6,7],299679744⟩

theorem verified8136_0172 : state8136_0172.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0173 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,1,9)],[0,1,4,5,6,7],294273024⟩

theorem verified8136_0173 : state8136_0173.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0174 : PriceSearch.SearchPosition := ⟨6,11,[(2,0,9),(3,8,10)],[0,1,4,5,6,7],287391744⟩

theorem verified8136_0174 : state8136_0174.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0175 : PriceSearch.SearchPosition := ⟨6,11,[(2,0,9),(3,10,2)],[0,1,4,5,6,7],288436224⟩

theorem verified8136_0175 : state8136_0175.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0176 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,1,4)],[0,1,4,5,6,7],293535744⟩

theorem verified8136_0176 : state8136_0176.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0177 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,9),(3,1,5)],[0,1,4,5,6,7],293535744⟩

theorem verified8136_0177 : state8136_0177.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0178 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,3),(3,0,3),(4,0,4)],[0,1,5,6,7],657702912⟩

theorem verified8136_0178 : state8136_0178.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0179 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,3),(3,0,3),(4,0,3)],[0,1,5,6,7],595120128⟩

theorem verified8136_0179 : state8136_0179.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0180 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,3),(3,0,3),(4,0,9)],[0,1,5,6,7],612200448⟩

theorem verified8136_0180 : state8136_0180.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0181 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,3),(3,0,3),(4,0,2)],[0,1,5,6,7],614412288⟩

theorem verified8136_0181 : state8136_0181.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0182 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,3),(3,0,3),(4,0,8)],[0,1,5,6,7],608698368⟩

theorem verified8136_0182 : state8136_0182.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0183 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,0,3)],[0,1,4,5,6,7],433324032⟩

private def saved8136_0183 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0178 verified8136_0178 (
    PriceSearch.Saved.insert state8136_0179 verified8136_0179 (
    PriceSearch.Saved.insert state8136_0180 verified8136_0180 (
    PriceSearch.Saved.insert state8136_0181 verified8136_0181 (
    PriceSearch.Saved.insert state8136_0182 verified8136_0182 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))

theorem verified8136_0183 : state8136_0183.Tested ledger8136 ranks8136 :=
  saved8136_0183.completes state8136_0183 (by decide +kernel)

def state8136_0184 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,0,2)],[0,1,4,5,6,7],400195584⟩

theorem verified8136_0184 : state8136_0184.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0185 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,0,4)],[0,1,4,5,6,7],380043264⟩

theorem verified8136_0185 : state8136_0185.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0186 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,3),(3,0,9)],[0,1,4,5,6,7],382746624⟩

theorem verified8136_0186 : state8136_0186.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0187 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,0,5)],[0,1,4,5,6,7],380043264⟩

theorem verified8136_0187 : state8136_0187.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0188 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,0,6)],[0,1,4,5,6,7],380043264⟩

theorem verified8136_0188 : state8136_0188.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0189 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,0,8)],[0,1,4,5,6,7],377831424⟩

theorem verified8136_0189 : state8136_0189.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0190 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,0,7)],[0,1,4,5,6,7],380043264⟩

theorem verified8136_0190 : state8136_0190.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0191 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,3),(3,9,3)],[0,1,4,5,6,7],343001088⟩

theorem verified8136_0191 : state8136_0191.Tested ledger8136 ranks8136 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8136_0192 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,7,3)],[0,1,4,5,6,7],336027648⟩

theorem verified8136_0192 : state8136_0192.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0193 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,1,3)],[0,1,4,5,6,7],337772544⟩

theorem verified8136_0193 : state8136_0193.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0194 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,6,3)],[0,1,4,5,6,7],336027648⟩

theorem verified8136_0194 : state8136_0194.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0195 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,4,3)],[0,1,4,5,6,7],336027648⟩

theorem verified8136_0195 : state8136_0195.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0196 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,5,3)],[0,1,4,5,6,7],336027648⟩

theorem verified8136_0196 : state8136_0196.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0197 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,8,3)],[0,1,4,5,6,7],332156928⟩

theorem verified8136_0197 : state8136_0197.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0198 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,3),(3,2,3)],[0,1,4,5,6,7],329637888⟩

theorem verified8136_0198 : state8136_0198.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0199 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,4),(4,0,4),(6,0,6)],[0,1,3,5,7],635461632⟩

theorem verified8136_0199 : state8136_0199.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0200 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,4),(4,0,4)],[0,1,3,5,6,7],437993472⟩

private def saved8136_0200 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0199 verified8136_0199 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0200 : state8136_0200.Tested ledger8136 ranks8136 :=
  saved8136_0200.completes state8136_0200 (by decide +kernel)

def state8136_0201 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,4),(4,0,9)],[0,1,3,5,6,7],401055744⟩

theorem verified8136_0201 : state8136_0201.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0202 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,4),(4,0,8)],[0,1,3,5,6,7],400195584⟩

theorem verified8136_0202 : state8136_0202.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0203 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,4),(4,0,7)],[0,1,3,5,6,7],401670144⟩

theorem verified8136_0203 : state8136_0203.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0204 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,4),(4,0,3)],[0,1,3,5,6,7],395771904⟩

theorem verified8136_0204 : state8136_0204.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0205 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,4),(4,0,5)],[0,1,3,5,6,7],395771904⟩

theorem verified8136_0205 : state8136_0205.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0206 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,4),(4,0,6)],[0,1,3,5,6,7],383889408⟩

theorem verified8136_0206 : state8136_0206.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0207 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,4),(4,0,1)],[0,1,3,5,6,7],381517824⟩

theorem verified8136_0207 : state8136_0207.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0208 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,4),(4,0,2)],[0,1,3,5,6,7],408797184⟩

theorem verified8136_0208 : state8136_0208.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0209 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,5),(4,0,4),(3,0,3)],[0,1,5,6,7],663846912⟩

theorem verified8136_0209 : state8136_0209.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0210 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,5),(4,0,4),(3,0,4)],[0,1,5,6,7],596066304⟩

theorem verified8136_0210 : state8136_0210.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0211 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,5),(4,0,4),(3,0,5)],[0,1,5,6,7],604950528⟩

theorem verified8136_0211 : state8136_0211.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0212 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,5),(4,0,4),(3,0,2)],[0,1,5,6,7],616710144⟩

theorem verified8136_0212 : state8136_0212.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0213 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,5),(4,0,4),(3,0,9)],[0,1,5,6,7],608600064⟩

theorem verified8136_0213 : state8136_0213.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0214 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,5),(4,0,4),(3,0,7)],[0,1,5,6,7],593117184⟩

theorem verified8136_0214 : state8136_0214.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0215 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,5),(4,0,4),(3,0,8)],[0,1,5,6,7],600244224⟩

theorem verified8136_0215 : state8136_0215.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0216 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,5),(4,0,4)],[0,1,3,5,6,7],450772992⟩

private def saved8136_0216 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0209 verified8136_0209 (
    PriceSearch.Saved.insert state8136_0210 verified8136_0210 (
    PriceSearch.Saved.insert state8136_0211 verified8136_0211 (
    PriceSearch.Saved.insert state8136_0212 verified8136_0212 (
    PriceSearch.Saved.insert state8136_0213 verified8136_0213 (
    PriceSearch.Saved.insert state8136_0214 verified8136_0214 (
    PriceSearch.Saved.insert state8136_0215 verified8136_0215 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))

theorem verified8136_0216 : state8136_0216.Tested ledger8136 ranks8136 :=
  saved8136_0216.completes state8136_0216 (by decide +kernel)

def state8136_0217 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,5),(4,0,2)],[0,1,3,5,6,7],403636224⟩

theorem verified8136_0217 : state8136_0217.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0218 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,5),(4,0,3)],[0,1,3,5,6,7],407076864⟩

theorem verified8136_0218 : state8136_0218.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0219 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,5),(4,0,9)],[0,1,3,5,6,7],404619264⟩

theorem verified8136_0219 : state8136_0219.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0220 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,5),(4,0,7)],[0,1,3,5,6,7],408551424⟩

theorem verified8136_0220 : state8136_0220.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0221 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,5),(4,0,5)],[0,1,3,5,6,7],398966784⟩

theorem verified8136_0221 : state8136_0221.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0222 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,5),(4,0,8)],[0,1,3,5,6,7],404373504⟩

theorem verified8136_0222 : state8136_0222.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0223 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,5),(4,0,1)],[0,1,3,5,6,7],395034624⟩

theorem verified8136_0223 : state8136_0223.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0224 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,5),(4,0,6)],[0,1,3,5,6,7],382500864⟩

theorem verified8136_0224 : state8136_0224.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0225 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,6),(4,0,4),(6,0,6)],[0,1,3,5,7],635461632⟩

theorem verified8136_0225 : state8136_0225.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0226 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,6),(4,0,4)],[0,1,3,5,6,7],437379072⟩

private def saved8136_0226 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0225 verified8136_0225 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0226 : state8136_0226.Tested ledger8136 ranks8136 :=
  saved8136_0226.completes state8136_0226 (by decide +kernel)

def state8136_0227 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,6),(4,0,9)],[0,1,3,5,6,7],387760128⟩

theorem verified8136_0227 : state8136_0227.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0228 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,6),(4,0,2)],[0,1,3,5,6,7],395132928⟩

theorem verified8136_0228 : state8136_0228.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0229 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,6),(4,0,3)],[0,1,3,5,6,7],386162688⟩

theorem verified8136_0229 : state8136_0229.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0230 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,6),(4,0,8)],[0,1,3,5,6,7],387268608⟩

theorem verified8136_0230 : state8136_0230.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0231 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,6),(4,0,5)],[0,1,3,5,6,7],384958464⟩

theorem verified8136_0231 : state8136_0231.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0232 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,6),(4,0,7)],[0,1,3,5,6,7],390365184⟩

theorem verified8136_0232 : state8136_0232.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0233 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,6),(4,0,1)],[0,1,3,5,6,7],380448768⟩

theorem verified8136_0233 : state8136_0233.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0234 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,6),(4,0,6)],[0,1,3,5,6,7],354926592⟩

theorem verified8136_0234 : state8136_0234.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0235 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,7),(4,0,4),(3,0,3)],[0,1,5,6,7],662372352⟩

theorem verified8136_0235 : state8136_0235.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0236 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,7),(4,0,4),(3,0,2)],[0,1,5,6,7],620126208⟩

theorem verified8136_0236 : state8136_0236.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0237 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,7),(4,0,4),(3,0,5)],[0,1,5,6,7],605405184⟩

theorem verified8136_0237 : state8136_0237.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0238 : PriceSearch.SearchPosition := ⟨5,10,[(2,0,7),(4,0,4),(3,0,9)],[0,1,5,6,7],608722944⟩

theorem verified8136_0238 : state8136_0238.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0239 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,7),(4,0,4),(3,0,4)],[0,1,5,6,7],597786624⟩

theorem verified8136_0239 : state8136_0239.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0240 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,7),(4,0,4),(3,0,8)],[0,1,5,6,7],603930624⟩

theorem verified8136_0240 : state8136_0240.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0241 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,7),(4,0,4)],[0,1,3,5,6,7],447209472⟩

private def saved8136_0241 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0235 verified8136_0235 (
    PriceSearch.Saved.insert state8136_0236 verified8136_0236 (
    PriceSearch.Saved.insert state8136_0237 verified8136_0237 (
    PriceSearch.Saved.insert state8136_0238 verified8136_0238 (
    PriceSearch.Saved.insert state8136_0239 verified8136_0239 (
    PriceSearch.Saved.insert state8136_0240 verified8136_0240 (
    PriceSearch.Saved.empty ledger8136 ranks8136))))))

theorem verified8136_0241 : state8136_0241.Tested ledger8136 ranks8136 :=
  saved8136_0241.completes state8136_0241 (by decide +kernel)

def state8136_0242 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,7),(4,0,3)],[0,1,3,5,6,7],400195584⟩

theorem verified8136_0242 : state8136_0242.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0243 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,7),(4,0,9)],[0,1,3,5,6,7],401301504⟩

theorem verified8136_0243 : state8136_0243.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0244 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,7),(4,0,2)],[0,1,3,5,6,7],399458304⟩

theorem verified8136_0244 : state8136_0244.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0245 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,7),(4,0,7)],[0,1,3,5,6,7],402161664⟩

theorem verified8136_0245 : state8136_0245.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0246 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,7),(4,0,5)],[0,1,3,5,6,7],398721024⟩

theorem verified8136_0246 : state8136_0246.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0247 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,7),(4,0,8)],[0,1,3,5,6,7],399704064⟩

theorem verified8136_0247 : state8136_0247.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0248 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,7),(4,0,1)],[0,1,3,5,6,7],395280384⟩

theorem verified8136_0248 : state8136_0248.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0249 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,7),(4,0,6)],[0,1,3,5,6,7],377438208⟩

theorem verified8136_0249 : state8136_0249.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0250 : PriceSearch.SearchPosition := ⟨5,9,[(2,0,8),(4,0,4),(6,0,6)],[0,1,3,5,7],640548864⟩

theorem verified8136_0250 : state8136_0250.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0251 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,8),(4,0,4)],[0,1,3,5,6,7],427229184⟩

private def saved8136_0251 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0250 verified8136_0250 (
    PriceSearch.Saved.empty ledger8136 ranks8136)

theorem verified8136_0251 : state8136_0251.Tested ledger8136 ranks8136 :=
  saved8136_0251.completes state8136_0251 (by decide +kernel)

def state8136_0252 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,8),(4,0,2)],[0,1,3,5,6,7],373653504⟩

theorem verified8136_0252 : state8136_0252.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0253 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,8),(4,0,3)],[0,1,3,5,6,7],373899264⟩

theorem verified8136_0253 : state8136_0253.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0254 : PriceSearch.SearchPosition := ⟨6,10,[(2,0,8),(4,0,9)],[0,1,3,5,6,7],376356864⟩

theorem verified8136_0254 : state8136_0254.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0255 : PriceSearch.SearchPosition := ⟨6,9,[(2,0,8),(4,0,7)],[0,1,3,5,6,7],378077184⟩

theorem verified8136_0255 : state8136_0255.Tested ledger8136 ranks8136 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8136_0256 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,1)],[0,1,3,4,5,6,7],241876992⟩

private def saved8136_0256 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0106 verified8136_0106 (
    PriceSearch.Saved.insert state8136_0107 verified8136_0107 (
    PriceSearch.Saved.insert state8136_0108 verified8136_0108 (
    PriceSearch.Saved.insert state8136_0109 verified8136_0109 (
    PriceSearch.Saved.insert state8136_0110 verified8136_0110 (
    PriceSearch.Saved.insert state8136_0111 verified8136_0111 (
    PriceSearch.Saved.insert state8136_0112 verified8136_0112 (
    PriceSearch.Saved.insert state8136_0113 verified8136_0113 (
    PriceSearch.Saved.insert state8136_0114 verified8136_0114 (
    PriceSearch.Saved.insert state8136_0115 verified8136_0115 (
    PriceSearch.Saved.insert state8136_0116 verified8136_0116 (
    PriceSearch.Saved.insert state8136_0117 verified8136_0117 (
    PriceSearch.Saved.insert state8136_0118 verified8136_0118 (
    PriceSearch.Saved.insert state8136_0119 verified8136_0119 (
    PriceSearch.Saved.insert state8136_0120 verified8136_0120 (
    PriceSearch.Saved.insert state8136_0121 verified8136_0121 (
    PriceSearch.Saved.insert state8136_0122 verified8136_0122 (
    PriceSearch.Saved.insert state8136_0123 verified8136_0123 (
    PriceSearch.Saved.insert state8136_0124 verified8136_0124 (
    PriceSearch.Saved.insert state8136_0125 verified8136_0125 (
    PriceSearch.Saved.insert state8136_0126 verified8136_0126 (
    PriceSearch.Saved.insert state8136_0127 verified8136_0127 (
    PriceSearch.Saved.insert state8136_0128 verified8136_0128 (
    PriceSearch.Saved.insert state8136_0129 verified8136_0129 (
    PriceSearch.Saved.insert state8136_0130 verified8136_0130 (
    PriceSearch.Saved.insert state8136_0131 verified8136_0131 (
    PriceSearch.Saved.insert state8136_0132 verified8136_0132 (
    PriceSearch.Saved.insert state8136_0133 verified8136_0133 (
    PriceSearch.Saved.insert state8136_0134 verified8136_0134 (
    PriceSearch.Saved.insert state8136_0135 verified8136_0135 (
    PriceSearch.Saved.insert state8136_0136 verified8136_0136 (
    PriceSearch.Saved.insert state8136_0137 verified8136_0137 (
    PriceSearch.Saved.insert state8136_0138 verified8136_0138 (
    PriceSearch.Saved.insert state8136_0139 verified8136_0139 (
    PriceSearch.Saved.insert state8136_0140 verified8136_0140 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))))))))))))))))))))))))))))))

theorem verified8136_0256 : state8136_0256.Tested ledger8136 ranks8136 :=
  saved8136_0256.completes state8136_0256 (by decide +kernel)

def state8136_0257 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,2)],[0,1,3,4,5,6,7],251707392⟩

private def saved8136_0257 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0039 verified8136_0039 (
    PriceSearch.Saved.insert state8136_0040 verified8136_0040 (
    PriceSearch.Saved.insert state8136_0041 verified8136_0041 (
    PriceSearch.Saved.insert state8136_0042 verified8136_0042 (
    PriceSearch.Saved.insert state8136_0043 verified8136_0043 (
    PriceSearch.Saved.insert state8136_0044 verified8136_0044 (
    PriceSearch.Saved.insert state8136_0045 verified8136_0045 (
    PriceSearch.Saved.insert state8136_0046 verified8136_0046 (
    PriceSearch.Saved.insert state8136_0047 verified8136_0047 (
    PriceSearch.Saved.insert state8136_0048 verified8136_0048 (
    PriceSearch.Saved.insert state8136_0049 verified8136_0049 (
    PriceSearch.Saved.insert state8136_0050 verified8136_0050 (
    PriceSearch.Saved.insert state8136_0051 verified8136_0051 (
    PriceSearch.Saved.insert state8136_0052 verified8136_0052 (
    PriceSearch.Saved.insert state8136_0053 verified8136_0053 (
    PriceSearch.Saved.insert state8136_0054 verified8136_0054 (
    PriceSearch.Saved.insert state8136_0055 verified8136_0055 (
    PriceSearch.Saved.insert state8136_0056 verified8136_0056 (
    PriceSearch.Saved.insert state8136_0057 verified8136_0057 (
    PriceSearch.Saved.insert state8136_0058 verified8136_0058 (
    PriceSearch.Saved.insert state8136_0059 verified8136_0059 (
    PriceSearch.Saved.insert state8136_0060 verified8136_0060 (
    PriceSearch.Saved.insert state8136_0061 verified8136_0061 (
    PriceSearch.Saved.insert state8136_0062 verified8136_0062 (
    PriceSearch.Saved.insert state8136_0063 verified8136_0063 (
    PriceSearch.Saved.insert state8136_0064 verified8136_0064 (
    PriceSearch.Saved.insert state8136_0065 verified8136_0065 (
    PriceSearch.Saved.insert state8136_0066 verified8136_0066 (
    PriceSearch.Saved.insert state8136_0067 verified8136_0067 (
    PriceSearch.Saved.insert state8136_0068 verified8136_0068 (
    PriceSearch.Saved.insert state8136_0069 verified8136_0069 (
    PriceSearch.Saved.insert state8136_0070 verified8136_0070 (
    PriceSearch.Saved.insert state8136_0071 verified8136_0071 (
    PriceSearch.Saved.insert state8136_0072 verified8136_0072 (
    PriceSearch.Saved.insert state8136_0073 verified8136_0073 (
    PriceSearch.Saved.insert state8136_0074 verified8136_0074 (
    PriceSearch.Saved.insert state8136_0075 verified8136_0075 (
    PriceSearch.Saved.insert state8136_0076 verified8136_0076 (
    PriceSearch.Saved.insert state8136_0077 verified8136_0077 (
    PriceSearch.Saved.insert state8136_0078 verified8136_0078 (
    PriceSearch.Saved.insert state8136_0079 verified8136_0079 (
    PriceSearch.Saved.insert state8136_0080 verified8136_0080 (
    PriceSearch.Saved.insert state8136_0081 verified8136_0081 (
    PriceSearch.Saved.insert state8136_0082 verified8136_0082 (
    PriceSearch.Saved.insert state8136_0083 verified8136_0083 (
    PriceSearch.Saved.insert state8136_0084 verified8136_0084 (
    PriceSearch.Saved.insert state8136_0085 verified8136_0085 (
    PriceSearch.Saved.insert state8136_0086 verified8136_0086 (
    PriceSearch.Saved.insert state8136_0087 verified8136_0087 (
    PriceSearch.Saved.insert state8136_0088 verified8136_0088 (
    PriceSearch.Saved.empty ledger8136 ranks8136))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8136_0257 : state8136_0257.Tested ledger8136 ranks8136 :=
  saved8136_0257.completes state8136_0257 (by decide +kernel)

def state8136_0258 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,9)],[0,1,3,4,5,6,7],220741632⟩

private def saved8136_0258 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0152 verified8136_0152 (
    PriceSearch.Saved.insert state8136_0153 verified8136_0153 (
    PriceSearch.Saved.insert state8136_0154 verified8136_0154 (
    PriceSearch.Saved.insert state8136_0155 verified8136_0155 (
    PriceSearch.Saved.insert state8136_0156 verified8136_0156 (
    PriceSearch.Saved.insert state8136_0157 verified8136_0157 (
    PriceSearch.Saved.insert state8136_0158 verified8136_0158 (
    PriceSearch.Saved.insert state8136_0159 verified8136_0159 (
    PriceSearch.Saved.insert state8136_0160 verified8136_0160 (
    PriceSearch.Saved.insert state8136_0161 verified8136_0161 (
    PriceSearch.Saved.insert state8136_0162 verified8136_0162 (
    PriceSearch.Saved.insert state8136_0163 verified8136_0163 (
    PriceSearch.Saved.insert state8136_0164 verified8136_0164 (
    PriceSearch.Saved.insert state8136_0165 verified8136_0165 (
    PriceSearch.Saved.insert state8136_0166 verified8136_0166 (
    PriceSearch.Saved.insert state8136_0167 verified8136_0167 (
    PriceSearch.Saved.insert state8136_0168 verified8136_0168 (
    PriceSearch.Saved.insert state8136_0169 verified8136_0169 (
    PriceSearch.Saved.insert state8136_0170 verified8136_0170 (
    PriceSearch.Saved.insert state8136_0171 verified8136_0171 (
    PriceSearch.Saved.insert state8136_0172 verified8136_0172 (
    PriceSearch.Saved.insert state8136_0173 verified8136_0173 (
    PriceSearch.Saved.insert state8136_0174 verified8136_0174 (
    PriceSearch.Saved.insert state8136_0175 verified8136_0175 (
    PriceSearch.Saved.insert state8136_0176 verified8136_0176 (
    PriceSearch.Saved.insert state8136_0177 verified8136_0177 (
    PriceSearch.Saved.empty ledger8136 ranks8136))))))))))))))))))))))))))

theorem verified8136_0258 : state8136_0258.Tested ledger8136 ranks8136 :=
  saved8136_0258.completes state8136_0258 (by decide +kernel)

def state8136_0259 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,4)],[0,1,3,4,5,6,7],215912448⟩

private def saved8136_0259 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0200 verified8136_0200 (
    PriceSearch.Saved.insert state8136_0201 verified8136_0201 (
    PriceSearch.Saved.insert state8136_0202 verified8136_0202 (
    PriceSearch.Saved.insert state8136_0203 verified8136_0203 (
    PriceSearch.Saved.insert state8136_0204 verified8136_0204 (
    PriceSearch.Saved.insert state8136_0205 verified8136_0205 (
    PriceSearch.Saved.insert state8136_0206 verified8136_0206 (
    PriceSearch.Saved.insert state8136_0207 verified8136_0207 (
    PriceSearch.Saved.insert state8136_0208 verified8136_0208 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))))

theorem verified8136_0259 : state8136_0259.Tested ledger8136 ranks8136 :=
  saved8136_0259.completes state8136_0259 (by decide +kernel)

def state8136_0260 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,5)],[0,1,3,4,5,6,7],215912448⟩

private def saved8136_0260 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0216 verified8136_0216 (
    PriceSearch.Saved.insert state8136_0217 verified8136_0217 (
    PriceSearch.Saved.insert state8136_0218 verified8136_0218 (
    PriceSearch.Saved.insert state8136_0219 verified8136_0219 (
    PriceSearch.Saved.insert state8136_0220 verified8136_0220 (
    PriceSearch.Saved.insert state8136_0221 verified8136_0221 (
    PriceSearch.Saved.insert state8136_0222 verified8136_0222 (
    PriceSearch.Saved.insert state8136_0223 verified8136_0223 (
    PriceSearch.Saved.insert state8136_0224 verified8136_0224 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))))

theorem verified8136_0260 : state8136_0260.Tested ledger8136 ranks8136 :=
  saved8136_0260.completes state8136_0260 (by decide +kernel)

def state8136_0261 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,3)],[0,1,3,4,5,6,7],220299264⟩

private def saved8136_0261 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0183 verified8136_0183 (
    PriceSearch.Saved.insert state8136_0184 verified8136_0184 (
    PriceSearch.Saved.insert state8136_0185 verified8136_0185 (
    PriceSearch.Saved.insert state8136_0186 verified8136_0186 (
    PriceSearch.Saved.insert state8136_0187 verified8136_0187 (
    PriceSearch.Saved.insert state8136_0188 verified8136_0188 (
    PriceSearch.Saved.insert state8136_0189 verified8136_0189 (
    PriceSearch.Saved.insert state8136_0190 verified8136_0190 (
    PriceSearch.Saved.insert state8136_0191 verified8136_0191 (
    PriceSearch.Saved.insert state8136_0192 verified8136_0192 (
    PriceSearch.Saved.insert state8136_0193 verified8136_0193 (
    PriceSearch.Saved.insert state8136_0194 verified8136_0194 (
    PriceSearch.Saved.insert state8136_0195 verified8136_0195 (
    PriceSearch.Saved.insert state8136_0196 verified8136_0196 (
    PriceSearch.Saved.insert state8136_0197 verified8136_0197 (
    PriceSearch.Saved.insert state8136_0198 verified8136_0198 (
    PriceSearch.Saved.empty ledger8136 ranks8136))))))))))))))))

theorem verified8136_0261 : state8136_0261.Tested ledger8136 ranks8136 :=
  saved8136_0261.completes state8136_0261 (by decide +kernel)

def state8136_0262 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,7)],[0,1,3,4,5,6,7],215912448⟩

private def saved8136_0262 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0241 verified8136_0241 (
    PriceSearch.Saved.insert state8136_0242 verified8136_0242 (
    PriceSearch.Saved.insert state8136_0243 verified8136_0243 (
    PriceSearch.Saved.insert state8136_0244 verified8136_0244 (
    PriceSearch.Saved.insert state8136_0245 verified8136_0245 (
    PriceSearch.Saved.insert state8136_0246 verified8136_0246 (
    PriceSearch.Saved.insert state8136_0247 verified8136_0247 (
    PriceSearch.Saved.insert state8136_0248 verified8136_0248 (
    PriceSearch.Saved.insert state8136_0249 verified8136_0249 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))))

theorem verified8136_0262 : state8136_0262.Tested ledger8136 ranks8136 :=
  saved8136_0262.completes state8136_0262 (by decide +kernel)

def state8136_0263 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,6)],[0,1,3,4,5,6,7],215912448⟩

private def saved8136_0263 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0226 verified8136_0226 (
    PriceSearch.Saved.insert state8136_0227 verified8136_0227 (
    PriceSearch.Saved.insert state8136_0228 verified8136_0228 (
    PriceSearch.Saved.insert state8136_0229 verified8136_0229 (
    PriceSearch.Saved.insert state8136_0230 verified8136_0230 (
    PriceSearch.Saved.insert state8136_0231 verified8136_0231 (
    PriceSearch.Saved.insert state8136_0232 verified8136_0232 (
    PriceSearch.Saved.insert state8136_0233 verified8136_0233 (
    PriceSearch.Saved.insert state8136_0234 verified8136_0234 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))))

theorem verified8136_0263 : state8136_0263.Tested ledger8136 ranks8136 :=
  saved8136_0263.completes state8136_0263 (by decide +kernel)

def state8136_0264 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,8)],[0,1,3,4,5,6,7],192528384⟩

private def saved8136_0264 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0251 verified8136_0251 (
    PriceSearch.Saved.insert state8136_0252 verified8136_0252 (
    PriceSearch.Saved.insert state8136_0253 verified8136_0253 (
    PriceSearch.Saved.insert state8136_0254 verified8136_0254 (
    PriceSearch.Saved.insert state8136_0255 verified8136_0255 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))

theorem verified8136_0264 : state8136_0264.Tested ledger8136 ranks8136 :=
  saved8136_0264.completes state8136_0264 (by decide +kernel)

def state8136_0265 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,2)],[0,1,3,4,5,6,7],140863488⟩

theorem verified8136_0265 : state8136_0265.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0266 : PriceSearch.SearchPosition := ⟨7,9,[(2,3,2)],[0,1,3,4,5,6,7],148488192⟩

theorem verified8136_0266 : state8136_0266.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0267 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,2)],[0,1,3,4,5,6,7],148451328⟩

theorem verified8136_0267 : state8136_0267.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0268 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,2)],[0,1,3,4,5,6,7],138436608⟩

theorem verified8136_0268 : state8136_0268.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0269 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,1)],[0,1,3,4,5,6,7],137883648⟩

theorem verified8136_0269 : state8136_0269.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0270 : PriceSearch.SearchPosition := ⟨7,9,[(2,7,2)],[0,1,3,4,5,6,7],138436608⟩

theorem verified8136_0270 : state8136_0270.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0271 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,1)],[0,1,3,4,5,6,7],137306112⟩

theorem verified8136_0271 : state8136_0271.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0272 : PriceSearch.SearchPosition := ⟨7,9,[(2,5,2)],[0,1,3,4,5,6,7],138436608⟩

theorem verified8136_0272 : state8136_0272.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0273 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,1)],[0,1,3,4,5,6,7],131407872⟩

theorem verified8136_0273 : state8136_0273.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0274 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,2)],[0,1,3,4,5,6,7],138436608⟩

theorem verified8136_0274 : state8136_0274.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0275 : PriceSearch.SearchPosition := ⟨7,9,[(2,7,1)],[0,1,3,4,5,6,7],131407872⟩

theorem verified8136_0275 : state8136_0275.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0276 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,1)],[0,1,3,4,5,6,7],131407872⟩

theorem verified8136_0276 : state8136_0276.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0277 : PriceSearch.SearchPosition := ⟨7,9,[(2,3,1)],[0,1,3,4,5,6,7],137674752⟩

theorem verified8136_0277 : state8136_0277.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0278 : PriceSearch.SearchPosition := ⟨7,9,[(2,5,1)],[0,1,3,4,5,6,7],131407872⟩

theorem verified8136_0278 : state8136_0278.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0279 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,9)],[0,1,3,4,5,6,7],115734528⟩

theorem verified8136_0279 : state8136_0279.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0280 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,2)],[0,1,3,4,5,6,7],94715904⟩

theorem verified8136_0280 : state8136_0280.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0281 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,3)],[0,1,3,4,5,6,7],102678528⟩

theorem verified8136_0281 : state8136_0281.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0282 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,4)],[0,1,3,4,5,6,7],105934848⟩

theorem verified8136_0282 : state8136_0282.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0283 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,5)],[0,1,3,4,5,6,7],105934848⟩

theorem verified8136_0283 : state8136_0283.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0284 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,4)],[0,1,3,4,5,6,7],94015488⟩

theorem verified8136_0284 : state8136_0284.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0285 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,7)],[0,1,3,4,5,6,7],105934848⟩

theorem verified8136_0285 : state8136_0285.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0286 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,9)],[0,1,3,4,5,6,7],95152128⟩

theorem verified8136_0286 : state8136_0286.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0287 : PriceSearch.SearchPosition := ⟨7,10,[(2,3,9)],[0,1,3,4,5,6,7],98316288⟩

theorem verified8136_0287 : state8136_0287.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0288 : PriceSearch.SearchPosition := ⟨7,11,[(2,9,10)],[0,1,3,4,5,6,7],93155328⟩

theorem verified8136_0288 : state8136_0288.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0289 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,7)],[0,1,3,4,5,6,7],89407488⟩

theorem verified8136_0289 : state8136_0289.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0290 : PriceSearch.SearchPosition := ⟨7,9,[(2,5,7)],[0,1,3,4,5,6,7],94015488⟩

theorem verified8136_0290 : state8136_0290.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0291 : PriceSearch.SearchPosition := ⟨7,9,[(2,7,5)],[0,1,3,4,5,6,7],94015488⟩

theorem verified8136_0291 : state8136_0291.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0292 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,9)],[0,1,3,4,5,6,7],95152128⟩

theorem verified8136_0292 : state8136_0292.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0293 : PriceSearch.SearchPosition := ⟨7,9,[(2,3,5)],[0,1,3,4,5,6,7],93155328⟩

theorem verified8136_0293 : state8136_0293.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0294 : PriceSearch.SearchPosition := ⟨7,9,[(2,3,7)],[0,1,3,4,5,6,7],93155328⟩

theorem verified8136_0294 : state8136_0294.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0295 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,6)],[0,1,3,4,5,6,7],105934848⟩

theorem verified8136_0295 : state8136_0295.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0296 : PriceSearch.SearchPosition := ⟨7,10,[(2,5,9)],[0,1,3,4,5,6,7],95152128⟩

theorem verified8136_0296 : state8136_0296.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0297 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,9)],[0,1,3,4,5,6,7],95152128⟩

theorem verified8136_0297 : state8136_0297.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0298 : PriceSearch.SearchPosition := ⟨7,9,[(2,3,4)],[0,1,3,4,5,6,7],93155328⟩

theorem verified8136_0298 : state8136_0298.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0299 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,4)],[0,1,3,4,5,6,7],91158528⟩

theorem verified8136_0299 : state8136_0299.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0300 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,5)],[0,1,3,4,5,6,7],91158528⟩

theorem verified8136_0300 : state8136_0300.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0301 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,7)],[0,1,3,4,5,6,7],91158528⟩

theorem verified8136_0301 : state8136_0301.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0302 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,3)],[0,1,3,4,5,6,7],86827008⟩

theorem verified8136_0302 : state8136_0302.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0303 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,5)],[0,1,3,4,5,6,7],89407488⟩

theorem verified8136_0303 : state8136_0303.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0304 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,6)],[0,1,3,4,5,6,7],94015488⟩

theorem verified8136_0304 : state8136_0304.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0305 : PriceSearch.SearchPosition := ⟨7,9,[(2,3,6)],[0,1,3,4,5,6,7],93155328⟩

theorem verified8136_0305 : state8136_0305.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0306 : PriceSearch.SearchPosition := ⟨7,9,[(2,5,4)],[0,1,3,4,5,6,7],89407488⟩

theorem verified8136_0306 : state8136_0306.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0307 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,5)],[0,1,3,4,5,6,7],86642688⟩

theorem verified8136_0307 : state8136_0307.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0308 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,3)],[0,1,3,4,5,6,7],87834624⟩

theorem verified8136_0308 : state8136_0308.Tested ledger8136 ranks8136 :=
  by decide +kernel

def state8136_0309 : PriceSearch.SearchPosition := ledger8136.rootPosition

private def saved8136_0309 : PriceSearch.Saved ledger8136 ranks8136 :=
  PriceSearch.Saved.insert state8136_0256 verified8136_0256 (
    PriceSearch.Saved.insert state8136_0257 verified8136_0257 (
    PriceSearch.Saved.insert state8136_0258 verified8136_0258 (
    PriceSearch.Saved.insert state8136_0259 verified8136_0259 (
    PriceSearch.Saved.insert state8136_0260 verified8136_0260 (
    PriceSearch.Saved.insert state8136_0261 verified8136_0261 (
    PriceSearch.Saved.insert state8136_0262 verified8136_0262 (
    PriceSearch.Saved.insert state8136_0263 verified8136_0263 (
    PriceSearch.Saved.insert state8136_0264 verified8136_0264 (
    PriceSearch.Saved.insert state8136_0265 verified8136_0265 (
    PriceSearch.Saved.insert state8136_0266 verified8136_0266 (
    PriceSearch.Saved.insert state8136_0267 verified8136_0267 (
    PriceSearch.Saved.insert state8136_0268 verified8136_0268 (
    PriceSearch.Saved.insert state8136_0269 verified8136_0269 (
    PriceSearch.Saved.insert state8136_0270 verified8136_0270 (
    PriceSearch.Saved.insert state8136_0271 verified8136_0271 (
    PriceSearch.Saved.insert state8136_0272 verified8136_0272 (
    PriceSearch.Saved.insert state8136_0273 verified8136_0273 (
    PriceSearch.Saved.insert state8136_0274 verified8136_0274 (
    PriceSearch.Saved.insert state8136_0275 verified8136_0275 (
    PriceSearch.Saved.insert state8136_0276 verified8136_0276 (
    PriceSearch.Saved.insert state8136_0277 verified8136_0277 (
    PriceSearch.Saved.insert state8136_0278 verified8136_0278 (
    PriceSearch.Saved.insert state8136_0279 verified8136_0279 (
    PriceSearch.Saved.insert state8136_0280 verified8136_0280 (
    PriceSearch.Saved.insert state8136_0281 verified8136_0281 (
    PriceSearch.Saved.insert state8136_0282 verified8136_0282 (
    PriceSearch.Saved.insert state8136_0283 verified8136_0283 (
    PriceSearch.Saved.insert state8136_0284 verified8136_0284 (
    PriceSearch.Saved.insert state8136_0285 verified8136_0285 (
    PriceSearch.Saved.insert state8136_0286 verified8136_0286 (
    PriceSearch.Saved.insert state8136_0287 verified8136_0287 (
    PriceSearch.Saved.insert state8136_0288 verified8136_0288 (
    PriceSearch.Saved.insert state8136_0289 verified8136_0289 (
    PriceSearch.Saved.insert state8136_0290 verified8136_0290 (
    PriceSearch.Saved.insert state8136_0291 verified8136_0291 (
    PriceSearch.Saved.insert state8136_0292 verified8136_0292 (
    PriceSearch.Saved.insert state8136_0293 verified8136_0293 (
    PriceSearch.Saved.insert state8136_0294 verified8136_0294 (
    PriceSearch.Saved.insert state8136_0295 verified8136_0295 (
    PriceSearch.Saved.insert state8136_0296 verified8136_0296 (
    PriceSearch.Saved.insert state8136_0297 verified8136_0297 (
    PriceSearch.Saved.insert state8136_0298 verified8136_0298 (
    PriceSearch.Saved.insert state8136_0299 verified8136_0299 (
    PriceSearch.Saved.insert state8136_0300 verified8136_0300 (
    PriceSearch.Saved.insert state8136_0301 verified8136_0301 (
    PriceSearch.Saved.insert state8136_0302 verified8136_0302 (
    PriceSearch.Saved.insert state8136_0303 verified8136_0303 (
    PriceSearch.Saved.insert state8136_0304 verified8136_0304 (
    PriceSearch.Saved.insert state8136_0305 verified8136_0305 (
    PriceSearch.Saved.insert state8136_0306 verified8136_0306 (
    PriceSearch.Saved.insert state8136_0307 verified8136_0307 (
    PriceSearch.Saved.insert state8136_0308 verified8136_0308 (
    PriceSearch.Saved.empty ledger8136 ranks8136)))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8136_0309 : state8136_0309.Tested ledger8136 ranks8136 :=
  saved8136_0309.completes state8136_0309 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8136 : ledger8136.sortedSlot ranks8136 0=true :=
  by kernel_check_true

private theorem ordered_1_8136 : ledger8136.sortedSlot ranks8136 1=true :=
  by kernel_check_true

private theorem ordered_2_8136 : ledger8136.sortedSlot ranks8136 2=true :=
  by kernel_check_true

private theorem ordered_3_8136 : ledger8136.sortedSlot ranks8136 3=true :=
  by kernel_check_true

private theorem ordered_4_8136 : ledger8136.sortedSlot ranks8136 4=true :=
  by kernel_check_true

private theorem ordered_5_8136 : ledger8136.sortedSlot ranks8136 5=true :=
  by kernel_check_true

private theorem ordered_6_8136 : ledger8136.sortedSlot ranks8136 6=true :=
  by kernel_check_true

private theorem ordered_7_8136 : ledger8136.sortedSlot ranks8136 7=true :=
  by kernel_check_true

private theorem names_0_8136 : ledger8136.coveredSlot ranks8136 0=true :=
  by kernel_check_true

private theorem names_1_8136 : ledger8136.coveredSlot ranks8136 1=true :=
  by kernel_check_true

private theorem names_2_8136 : ledger8136.coveredSlot ranks8136 2=true :=
  by kernel_check_true

private theorem names_3_8136 : ledger8136.coveredSlot ranks8136 3=true :=
  by kernel_check_true

private theorem names_4_8136 : ledger8136.coveredSlot ranks8136 4=true :=
  by kernel_check_true

private theorem names_5_8136 : ledger8136.coveredSlot ranks8136 5=true :=
  by kernel_check_true

private theorem names_6_8136 : ledger8136.coveredSlot ranks8136 6=true :=
  by kernel_check_true

private theorem names_7_8136 : ledger8136.coveredSlot ranks8136 7=true :=
  by kernel_check_true

private theorem checkedSlots8136 : ledger8136.slotChecks ranks8136=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8136.sortedSlot ranks8136 u && ledger8136.coveredSlot ranks8136 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8136,names_0_8136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8136,names_1_8136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8136,names_2_8136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8136,names_3_8136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8136,names_4_8136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8136,names_5_8136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8136,names_6_8136⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8136,names_7_8136⟩)

private theorem pair0_1_8136 : ledger8136.rawTestPair ranks8136 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8136 : ledger8136.rawTestPair ranks8136 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8136 : ledger8136.rawTestPair ranks8136 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8136 : ledger8136.rawTestPair ranks8136 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8136 : ledger8136.rawTestPair ranks8136 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8136 : ledger8136.rawTestPair ranks8136 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8136 : ledger8136.rawTestPair ranks8136 0 7=true :=
  by kernel_check_true

private theorem pairs0_8136 : (List.finRange 8).all (ledger8136.rawTestPair ranks8136 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8136.rawTestPair ranks8136 0)
    (by decide +kernel) pair0_1_8136 pair0_2_8136 pair0_3_8136 pair0_4_8136 pair0_5_8136 pair0_6_8136 pair0_7_8136

private theorem pairs1_8136 : (List.finRange 8).all (ledger8136.rawTestPair ranks8136 1)=true :=
  by kernel_check_true

private theorem pairs2_8136 : (List.finRange 8).all (ledger8136.rawTestPair ranks8136 2)=true :=
  by kernel_check_true

private theorem pairs3_8136 : (List.finRange 8).all (ledger8136.rawTestPair ranks8136 3)=true :=
  by kernel_check_true

private theorem pairs4_8136 : (List.finRange 8).all (ledger8136.rawTestPair ranks8136 4)=true :=
  by kernel_check_true

private theorem pairs5_8136 : (List.finRange 8).all (ledger8136.rawTestPair ranks8136 5)=true :=
  by kernel_check_true

private theorem pairs6_8136 : (List.finRange 8).all (ledger8136.rawTestPair ranks8136 6)=true :=
  by kernel_check_true

private theorem pairs7_8136 : (List.finRange 8).all (ledger8136.rawTestPair ranks8136 7)=true :=
  by kernel_check_true

private theorem tail_0_8136 : ledger8136.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8136 : ledger8136.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8136 : ledger8136.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8136 : ledger8136.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8136 : ledger8136.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8136 : ledger8136.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8136 : ledger8136.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8136 : ledger8136.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8136 : ledger8136.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8136 : ledger8136.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8136 : ledger8136.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8136 : ledger8136.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8136 : ledger8136.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8136 : ledger8136.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8136 : ledger8136.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8136 : ledger8136.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8136 : ledger8136.searchHeader ranks8136=true :=
  ledger8136.header_of_parts ranks8136 checkedSlots8136
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8136.rawTestPair ranks8136 u)) pairs0_8136 pairs1_8136 pairs2_8136 pairs3_8136 pairs4_8136 pairs5_8136 pairs6_8136 pairs7_8136)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8136.tailWindow) tail_0_8136 tail_1_8136 tail_2_8136 tail_3_8136 tail_4_8136 tail_5_8136 tail_6_8136 tail_7_8136 tail_8_8136 tail_9_8136 tail_10_8136 tail_11_8136 tail_12_8136 tail_13_8136 tail_14_8136 tail_15_8136)

theorem covered8136 : ledger8136.Certificate :=
  ledger8136.certificate_search ranks8136 checkedHeader8136 Subtrees.verified8136_0309

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8203 : ledger8203.sortedSlot ranks8203 0=true :=
  by kernel_check_true

private theorem ordered_1_8203 : ledger8203.sortedSlot ranks8203 1=true :=
  by kernel_check_true

private theorem ordered_2_8203 : ledger8203.sortedSlot ranks8203 2=true :=
  by kernel_check_true

private theorem ordered_3_8203 : ledger8203.sortedSlot ranks8203 3=true :=
  by kernel_check_true

private theorem ordered_4_8203 : ledger8203.sortedSlot ranks8203 4=true :=
  by kernel_check_true

private theorem ordered_5_8203 : ledger8203.sortedSlot ranks8203 5=true :=
  by kernel_check_true

private theorem ordered_6_8203 : ledger8203.sortedSlot ranks8203 6=true :=
  by kernel_check_true

private theorem ordered_7_8203 : ledger8203.sortedSlot ranks8203 7=true :=
  by kernel_check_true

private theorem names_0_8203 : ledger8203.coveredSlot ranks8203 0=true :=
  by kernel_check_true

private theorem names_1_8203 : ledger8203.coveredSlot ranks8203 1=true :=
  by kernel_check_true

private theorem names_2_8203 : ledger8203.coveredSlot ranks8203 2=true :=
  by kernel_check_true

private theorem names_3_8203 : ledger8203.coveredSlot ranks8203 3=true :=
  by kernel_check_true

private theorem names_4_8203 : ledger8203.coveredSlot ranks8203 4=true :=
  by kernel_check_true

private theorem names_5_8203 : ledger8203.coveredSlot ranks8203 5=true :=
  by kernel_check_true

private theorem names_6_8203 : ledger8203.coveredSlot ranks8203 6=true :=
  by kernel_check_true

private theorem names_7_8203 : ledger8203.coveredSlot ranks8203 7=true :=
  by kernel_check_true

private theorem checkedSlots8203 : ledger8203.slotChecks ranks8203=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8203.sortedSlot ranks8203 u && ledger8203.coveredSlot ranks8203 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8203,names_0_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8203,names_1_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8203,names_2_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8203,names_3_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8203,names_4_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8203,names_5_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8203,names_6_8203⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8203,names_7_8203⟩)

private theorem pair0_1_8203 : ledger8203.rawTestPair ranks8203 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8203 : ledger8203.rawTestPair ranks8203 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8203 : ledger8203.rawTestPair ranks8203 0 3=true :=
  by kernel_check_true

private theorem pairs0_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8203.rawTestPair ranks8203 0)
    (by decide +kernel) pair0_1_8203 pair0_2_8203 pair0_3_8203 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pairs1_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 1)=true :=
  by kernel_check_true

private theorem pairs2_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 2)=true :=
  by kernel_check_true

private theorem pairs3_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 3)=true :=
  by kernel_check_true

private theorem pairs4_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 4)=true :=
  by kernel_check_true

private theorem pairs5_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 5)=true :=
  by kernel_check_true

private theorem pairs6_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 6)=true :=
  by kernel_check_true

private theorem pairs7_8203 : (List.finRange 8).all (ledger8203.rawTestPair ranks8203 7)=true :=
  by kernel_check_true

private theorem tail_0_8203 : ledger8203.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8203 : ledger8203.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8203 : ledger8203.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8203 : ledger8203.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8203 : ledger8203.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8203 : ledger8203.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8203 : ledger8203.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8203 : ledger8203.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8203 : ledger8203.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8203 : ledger8203.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8203 : ledger8203.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8203 : ledger8203.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8203 : ledger8203.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8203 : ledger8203.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8203 : ledger8203.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8203 : ledger8203.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8203 : ledger8203.searchHeader ranks8203=true :=
  ledger8203.header_of_parts ranks8203 checkedSlots8203
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8203.rawTestPair ranks8203 u)) pairs0_8203 pairs1_8203 pairs2_8203 pairs3_8203 pairs4_8203 pairs5_8203 pairs6_8203 pairs7_8203)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8203.tailWindow) tail_0_8203 tail_1_8203 tail_2_8203 tail_3_8203 tail_4_8203 tail_5_8203 tail_6_8203 tail_7_8203 tail_8_8203 tail_9_8203 tail_10_8203 tail_11_8203 tail_12_8203 tail_13_8203 tail_14_8203 tail_15_8203)

theorem covered8203 : ledger8203.Certificate :=
  ledger8203.certificate_search ranks8203 checkedHeader8203 (by decide +kernel)

private theorem ordered_0_8221 : ledger8221.sortedSlot ranks8221 0=true :=
  by kernel_check_true

private theorem ordered_1_8221 : ledger8221.sortedSlot ranks8221 1=true :=
  by kernel_check_true

private theorem ordered_2_8221 : ledger8221.sortedSlot ranks8221 2=true :=
  by kernel_check_true

private theorem ordered_3_8221 : ledger8221.sortedSlot ranks8221 3=true :=
  by kernel_check_true

private theorem ordered_4_8221 : ledger8221.sortedSlot ranks8221 4=true :=
  by kernel_check_true

private theorem ordered_5_8221 : ledger8221.sortedSlot ranks8221 5=true :=
  by kernel_check_true

private theorem ordered_6_8221 : ledger8221.sortedSlot ranks8221 6=true :=
  by kernel_check_true

private theorem ordered_7_8221 : ledger8221.sortedSlot ranks8221 7=true :=
  by kernel_check_true

private theorem names_0_8221 : ledger8221.coveredSlot ranks8221 0=true :=
  by kernel_check_true

private theorem names_1_8221 : ledger8221.coveredSlot ranks8221 1=true :=
  by kernel_check_true

private theorem names_2_8221 : ledger8221.coveredSlot ranks8221 2=true :=
  by kernel_check_true

private theorem names_3_8221 : ledger8221.coveredSlot ranks8221 3=true :=
  by kernel_check_true

private theorem names_4_8221 : ledger8221.coveredSlot ranks8221 4=true :=
  by kernel_check_true

private theorem names_5_8221 : ledger8221.coveredSlot ranks8221 5=true :=
  by kernel_check_true

private theorem names_6_8221 : ledger8221.coveredSlot ranks8221 6=true :=
  by kernel_check_true

private theorem names_7_8221 : ledger8221.coveredSlot ranks8221 7=true :=
  by kernel_check_true

private theorem checkedSlots8221 : ledger8221.slotChecks ranks8221=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8221.sortedSlot ranks8221 u && ledger8221.coveredSlot ranks8221 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8221,names_0_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8221,names_1_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8221,names_2_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8221,names_3_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8221,names_4_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8221,names_5_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8221,names_6_8221⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8221,names_7_8221⟩)

private theorem pair0_1_8221 : ledger8221.rawTestPair ranks8221 0 1=true :=
  by kernel_check_true

private theorem pair0_2_8221 : ledger8221.rawTestPair ranks8221 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8221 : ledger8221.rawTestPair ranks8221 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8221 : ledger8221.rawTestPair ranks8221 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8221 : ledger8221.rawTestPair ranks8221 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8221 : ledger8221.rawTestPair ranks8221 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8221 : ledger8221.rawTestPair ranks8221 0 7=true :=
  by kernel_check_true

private theorem pairs0_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8221.rawTestPair ranks8221 0)
    (by decide +kernel) pair0_1_8221 pair0_2_8221 pair0_3_8221 pair0_4_8221 pair0_5_8221 pair0_6_8221 pair0_7_8221

private theorem pairs1_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 1)=true :=
  by kernel_check_true

private theorem pairs2_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 2)=true :=
  by kernel_check_true

private theorem pairs3_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 3)=true :=
  by kernel_check_true

private theorem pairs4_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 4)=true :=
  by kernel_check_true

private theorem pairs5_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 5)=true :=
  by kernel_check_true

private theorem pairs6_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 6)=true :=
  by kernel_check_true

private theorem pairs7_8221 : (List.finRange 8).all (ledger8221.rawTestPair ranks8221 7)=true :=
  by kernel_check_true

private theorem tail_0_8221 : ledger8221.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8221 : ledger8221.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8221 : ledger8221.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8221 : ledger8221.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8221 : ledger8221.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8221 : ledger8221.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8221 : ledger8221.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8221 : ledger8221.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8221 : ledger8221.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8221 : ledger8221.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8221 : ledger8221.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8221 : ledger8221.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8221 : ledger8221.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8221 : ledger8221.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8221 : ledger8221.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8221 : ledger8221.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8221 : ledger8221.searchHeader ranks8221=true :=
  ledger8221.header_of_parts ranks8221 checkedSlots8221
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8221.rawTestPair ranks8221 u)) pairs0_8221 pairs1_8221 pairs2_8221 pairs3_8221 pairs4_8221 pairs5_8221 pairs6_8221 pairs7_8221)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8221.tailWindow) tail_0_8221 tail_1_8221 tail_2_8221 tail_3_8221 tail_4_8221 tail_5_8221 tail_6_8221 tail_7_8221 tail_8_8221 tail_9_8221 tail_10_8221 tail_11_8221 tail_12_8221 tail_13_8221 tail_14_8221 tail_15_8221)

theorem covered8221 : ledger8221.Certificate :=
  ledger8221.certificate_search ranks8221 checkedHeader8221 (by decide +kernel)

private theorem ordered_0_8191 : ledger8191.sortedSlot ranks8191 0=true :=
  by kernel_check_true

private theorem ordered_1_8191 : ledger8191.sortedSlot ranks8191 1=true :=
  by kernel_check_true

private theorem ordered_2_8191 : ledger8191.sortedSlot ranks8191 2=true :=
  by kernel_check_true

private theorem ordered_3_8191 : ledger8191.sortedSlot ranks8191 3=true :=
  by kernel_check_true

private theorem ordered_4_8191 : ledger8191.sortedSlot ranks8191 4=true :=
  by kernel_check_true

private theorem ordered_5_8191 : ledger8191.sortedSlot ranks8191 5=true :=
  by kernel_check_true

private theorem ordered_6_8191 : ledger8191.sortedSlot ranks8191 6=true :=
  by kernel_check_true

private theorem ordered_7_8191 : ledger8191.sortedSlot ranks8191 7=true :=
  by kernel_check_true

private theorem names_0_8191 : ledger8191.coveredSlot ranks8191 0=true :=
  by kernel_check_true

private theorem names_1_8191 : ledger8191.coveredSlot ranks8191 1=true :=
  by kernel_check_true

private theorem names_2_8191 : ledger8191.coveredSlot ranks8191 2=true :=
  by kernel_check_true

private theorem names_3_8191 : ledger8191.coveredSlot ranks8191 3=true :=
  by kernel_check_true

private theorem names_4_8191 : ledger8191.coveredSlot ranks8191 4=true :=
  by kernel_check_true

private theorem names_5_8191 : ledger8191.coveredSlot ranks8191 5=true :=
  by kernel_check_true

private theorem names_6_8191 : ledger8191.coveredSlot ranks8191 6=true :=
  by kernel_check_true

private theorem names_7_8191 : ledger8191.coveredSlot ranks8191 7=true :=
  by kernel_check_true

private theorem checkedSlots8191 : ledger8191.slotChecks ranks8191=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8191.sortedSlot ranks8191 u && ledger8191.coveredSlot ranks8191 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8191,names_0_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8191,names_1_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8191,names_2_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8191,names_3_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8191,names_4_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8191,names_5_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8191,names_6_8191⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8191,names_7_8191⟩)

private theorem pair0_2_8191 : ledger8191.rawTestPair ranks8191 0 2=true :=
  by kernel_check_true

private theorem pair0_3_8191 : ledger8191.rawTestPair ranks8191 0 3=true :=
  by kernel_check_true

private theorem pair0_4_8191 : ledger8191.rawTestPair ranks8191 0 4=true :=
  by kernel_check_true

private theorem pair0_5_8191 : ledger8191.rawTestPair ranks8191 0 5=true :=
  by kernel_check_true

private theorem pair0_6_8191 : ledger8191.rawTestPair ranks8191 0 6=true :=
  by kernel_check_true

private theorem pair0_7_8191 : ledger8191.rawTestPair ranks8191 0 7=true :=
  by kernel_check_true

private theorem pairs0_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8191.rawTestPair ranks8191 0)
    (by decide +kernel) (by decide +kernel) pair0_2_8191 pair0_3_8191 pair0_4_8191 pair0_5_8191 pair0_6_8191 pair0_7_8191

private theorem pairs1_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 1)=true :=
  by kernel_check_true

private theorem pairs2_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 2)=true :=
  by kernel_check_true

private theorem pairs3_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 3)=true :=
  by kernel_check_true

private theorem pairs4_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 4)=true :=
  by kernel_check_true

private theorem pairs5_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 5)=true :=
  by kernel_check_true

private theorem pairs6_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 6)=true :=
  by kernel_check_true

private theorem pairs7_8191 : (List.finRange 8).all (ledger8191.rawTestPair ranks8191 7)=true :=
  by kernel_check_true

private theorem tail_0_8191 : ledger8191.tailWindow 0=true :=
  by kernel_check_true

private theorem tail_1_8191 : ledger8191.tailWindow 1=true :=
  by kernel_check_true

private theorem tail_2_8191 : ledger8191.tailWindow 2=true :=
  by kernel_check_true

private theorem tail_3_8191 : ledger8191.tailWindow 3=true :=
  by kernel_check_true

private theorem tail_4_8191 : ledger8191.tailWindow 4=true :=
  by kernel_check_true

private theorem tail_5_8191 : ledger8191.tailWindow 5=true :=
  by kernel_check_true

private theorem tail_6_8191 : ledger8191.tailWindow 6=true :=
  by kernel_check_true

private theorem tail_7_8191 : ledger8191.tailWindow 7=true :=
  by kernel_check_true

private theorem tail_8_8191 : ledger8191.tailWindow 8=true :=
  by kernel_check_true

private theorem tail_9_8191 : ledger8191.tailWindow 9=true :=
  by kernel_check_true

private theorem tail_10_8191 : ledger8191.tailWindow 10=true :=
  by kernel_check_true

private theorem tail_11_8191 : ledger8191.tailWindow 11=true :=
  by kernel_check_true

private theorem tail_12_8191 : ledger8191.tailWindow 12=true :=
  by kernel_check_true

private theorem tail_13_8191 : ledger8191.tailWindow 13=true :=
  by kernel_check_true

private theorem tail_14_8191 : ledger8191.tailWindow 14=true :=
  by kernel_check_true

private theorem tail_15_8191 : ledger8191.tailWindow 15=true :=
  by kernel_check_true

private theorem checkedHeader8191 : ledger8191.searchHeader ranks8191=true :=
  ledger8191.header_of_parts ranks8191 checkedSlots8191
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8191.rawTestPair ranks8191 u)) pairs0_8191 pairs1_8191 pairs2_8191 pairs3_8191 pairs4_8191 pairs5_8191 pairs6_8191 pairs7_8191)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8191.tailWindow) tail_0_8191 tail_1_8191 tail_2_8191 tail_3_8191 tail_4_8191 tail_5_8191 tail_6_8191 tail_7_8191 tail_8_8191 tail_9_8191 tail_10_8191 tail_11_8191 tail_12_8191 tail_13_8191 tail_14_8191 tail_15_8191)

private def state8191_0000 : PriceSearch.SearchPosition := ledger8191.rootPosition

private theorem verified8191_0000 : state8191_0000.Tested ledger8191 ranks8191 :=
  by decide +kernel

theorem covered8191 : ledger8191.Certificate :=
  ledger8191.certificate_search ranks8191 checkedHeader8191 verified8191_0000

end Levine.BookPair.PriceChecks
