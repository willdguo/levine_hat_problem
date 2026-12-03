import Levine.BookPairPriceData.Part075
import Levine.BookPairPriceData.Part077
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part075
import Levine.BookPairPriceRankData.Part077
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8228_0000 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,4),(4,1,5),(5,0,8),(6,1,7),(7,0,6)],[0,2,3],1125998592⟩

theorem verified8228_0000 : state8228_0000.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0001 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(6,1,7)],[0,2,3,7],920788992⟩

private def saved8228_0001 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0000 verified8228_0000 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0001 : state8228_0001.Tested ledger8228 ranks8228 :=
  saved8228_0001.completes state8228_0001 (by decide +kernel)

def state8228_0002 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,4),(4,1,5),(5,0,8),(6,1,9)],[0,2,3,7],870100992⟩

theorem verified8228_0002 : state8228_0002.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0003 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(6,1,8)],[0,2,3,7],866967552⟩

theorem verified8228_0003 : state8228_0003.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0004 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(6,1,5)],[0,2,3,7],866844672⟩

theorem verified8228_0004 : state8228_0004.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0005 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(6,1,4)],[0,2,3,7],864387072⟩

theorem verified8228_0005 : state8228_0005.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0006 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(6,1,2)],[0,2,3,7],864387072⟩

theorem verified8228_0006 : state8228_0006.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0007 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,4),(4,1,5),(5,0,8),(6,1,0)],[0,2,3,7],863895552⟩

theorem verified8228_0007 : state8228_0007.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0008 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,8)],[0,2,3,6,7],691740672⟩

private def saved8228_0008 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0001 verified8228_0001 (
    PriceSearch.Saved.insert state8228_0002 verified8228_0002 (
    PriceSearch.Saved.insert state8228_0003 verified8228_0003 (
    PriceSearch.Saved.insert state8228_0004 verified8228_0004 (
    PriceSearch.Saved.insert state8228_0005 verified8228_0005 (
    PriceSearch.Saved.insert state8228_0006 verified8228_0006 (
    PriceSearch.Saved.insert state8228_0007 verified8228_0007 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))

theorem verified8228_0008 : state8228_0008.Tested ledger8228 ranks8228 :=
  saved8228_0008.completes state8228_0008 (by decide +kernel)

def state8228_0009 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,5),(5,0,9)],[0,2,3,6,7],655177728⟩

theorem verified8228_0009 : state8228_0009.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0010 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,7)],[0,2,3,6,7],649248768⟩

theorem verified8228_0010 : state8228_0010.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0011 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,3)],[0,2,3,6,7],651214848⟩

theorem verified8228_0011 : state8228_0011.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0012 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,1)],[0,2,3,6,7],653242368⟩

theorem verified8228_0012 : state8228_0012.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0013 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,6)],[0,2,3,6,7],656523264⟩

theorem verified8228_0013 : state8228_0013.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0014 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,5)],[0,2,3,6,7],643411968⟩

theorem verified8228_0014 : state8228_0014.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0015 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,4)],[0,2,3,6,7],627597312⟩

theorem verified8228_0015 : state8228_0015.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0016 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,0,2)],[0,2,3,6,7],640794624⟩

theorem verified8228_0016 : state8228_0016.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0017 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,5),(5,9,8)],[0,2,3,6,7],602836992⟩

theorem verified8228_0017 : state8228_0017.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0018 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,4,8)],[0,2,3,6,7],616415232⟩

theorem verified8228_0018 : state8228_0018.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0019 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,5,8)],[0,2,3,6,7],598228992⟩

theorem verified8228_0019 : state8228_0019.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0020 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,5),(5,7,8)],[0,2,3,6,7],600072192⟩

theorem verified8228_0020 : state8228_0020.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0021 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,7),(2,1,3)],[0,3,5,6,7],651952128⟩

theorem verified8228_0021 : state8228_0021.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0022 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,7),(2,1,9)],[0,3,5,6,7],586850304⟩

theorem verified8228_0022 : state8228_0022.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0023 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,7),(2,1,0)],[0,3,5,6,7],583532544⟩

theorem verified8228_0023 : state8228_0023.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0024 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,0),(5,0,8)],[0,2,3,6,7],653242368⟩

theorem verified8228_0024 : state8228_0024.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0025 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,3),(5,0,8)],[0,2,3,6,7],654802944⟩

theorem verified8228_0025 : state8228_0025.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0026 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(2,1,3)],[0,3,5,6,7],662611968⟩

theorem verified8228_0026 : state8228_0026.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0027 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(2,1,8)],[0,3,5,6,7],592625664⟩

theorem verified8228_0027 : state8228_0027.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0028 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(2,1,0)],[0,3,5,6,7],596557824⟩

theorem verified8228_0028 : state8228_0028.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0029 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,4),(4,1,9),(2,1,10)],[0,3,5,6,7],599937024⟩

theorem verified8228_0029 : state8228_0029.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0030 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(2,1,4)],[0,3,5,6,7],595697664⟩

theorem verified8228_0030 : state8228_0030.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0031 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(2,1,6)],[0,3,5,6,7],596066304⟩

theorem verified8228_0031 : state8228_0031.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0032 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(2,1,9)],[0,3,5,6,7],593608704⟩

theorem verified8228_0032 : state8228_0032.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0033 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,4),(4,1,9),(2,1,5)],[0,3,5,6,7],598032384⟩

theorem verified8228_0033 : state8228_0033.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0034 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,6),(5,0,8)],[0,2,3,6,7],649248768⟩

theorem verified8228_0034 : state8228_0034.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0035 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,2),(5,0,8)],[0,2,3,6,7],649187328⟩

theorem verified8228_0035 : state8228_0035.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0036 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,4),(5,0,8)],[0,2,3,6,7],647184384⟩

theorem verified8228_0036 : state8228_0036.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0037 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,4),(4,1,8),(5,0,8)],[0,2,3,6,7],643411968⟩

theorem verified8228_0037 : state8228_0037.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0038 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,5)],[0,2,3,5,6,7],488742912⟩

private def saved8228_0038 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0008 verified8228_0008 (
    PriceSearch.Saved.insert state8228_0009 verified8228_0009 (
    PriceSearch.Saved.insert state8228_0010 verified8228_0010 (
    PriceSearch.Saved.insert state8228_0011 verified8228_0011 (
    PriceSearch.Saved.insert state8228_0012 verified8228_0012 (
    PriceSearch.Saved.insert state8228_0013 verified8228_0013 (
    PriceSearch.Saved.insert state8228_0014 verified8228_0014 (
    PriceSearch.Saved.insert state8228_0015 verified8228_0015 (
    PriceSearch.Saved.insert state8228_0016 verified8228_0016 (
    PriceSearch.Saved.insert state8228_0017 verified8228_0017 (
    PriceSearch.Saved.insert state8228_0018 verified8228_0018 (
    PriceSearch.Saved.insert state8228_0019 verified8228_0019 (
    PriceSearch.Saved.insert state8228_0020 verified8228_0020 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))))))

theorem verified8228_0038 : state8228_0038.Tested ledger8228 ranks8228 :=
  saved8228_0038.completes state8228_0038 (by decide +kernel)

def state8228_0039 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,6)],[0,2,3,5,6,7],435437568⟩

private def saved8228_0039 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0034 verified8228_0034 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0039 : state8228_0039.Tested ledger8228 ranks8228 :=
  saved8228_0039.completes state8228_0039 (by decide +kernel)

def state8228_0040 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,7)],[0,2,3,5,6,7],440254464⟩

private def saved8228_0040 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0021 verified8228_0021 (
    PriceSearch.Saved.insert state8228_0022 verified8228_0022 (
    PriceSearch.Saved.insert state8228_0023 verified8228_0023 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))

theorem verified8228_0040 : state8228_0040.Tested ledger8228 ranks8228 :=
  saved8228_0040.completes state8228_0040 (by decide +kernel)

def state8228_0041 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,4)],[0,2,3,5,6,7],434601984⟩

private def saved8228_0041 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0036 verified8228_0036 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0041 : state8228_0041.Tested ledger8228 ranks8228 :=
  saved8228_0041.completes state8228_0041 (by decide +kernel)

def state8228_0042 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,2)],[0,2,3,5,6,7],434577408⟩

private def saved8228_0042 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0035 verified8228_0035 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0042 : state8228_0042.Tested ledger8228 ranks8228 :=
  saved8228_0042.completes state8228_0042 (by decide +kernel)

def state8228_0043 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,1,9)],[0,2,3,5,6,7],440690688⟩

private def saved8228_0043 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0026 verified8228_0026 (
    PriceSearch.Saved.insert state8228_0027 verified8228_0027 (
    PriceSearch.Saved.insert state8228_0028 verified8228_0028 (
    PriceSearch.Saved.insert state8228_0029 verified8228_0029 (
    PriceSearch.Saved.insert state8228_0030 verified8228_0030 (
    PriceSearch.Saved.insert state8228_0031 verified8228_0031 (
    PriceSearch.Saved.insert state8228_0032 verified8228_0032 (
    PriceSearch.Saved.insert state8228_0033 verified8228_0033 (
    PriceSearch.Saved.empty ledger8228 ranks8228))))))))

theorem verified8228_0043 : state8228_0043.Tested ledger8228 ranks8228 :=
  saved8228_0043.completes state8228_0043 (by decide +kernel)

def state8228_0044 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,3)],[0,2,3,5,6,7],436813824⟩

private def saved8228_0044 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0025 verified8228_0025 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0044 : state8228_0044.Tested ledger8228 ranks8228 :=
  saved8228_0044.completes state8228_0044 (by decide +kernel)

def state8228_0045 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,0)],[0,2,3,5,6,7],436076544⟩

private def saved8228_0045 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0024 verified8228_0024 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0045 : state8228_0045.Tested ledger8228 ranks8228 :=
  saved8228_0045.completes state8228_0045 (by decide +kernel)

def state8228_0046 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,1,8)],[0,2,3,5,6,7],431013888⟩

private def saved8228_0046 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0037 verified8228_0037 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0046 : state8228_0046.Tested ledger8228 ranks8228 :=
  saved8228_0046.completes state8228_0046 (by decide +kernel)

def state8228_0047 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,5)],[0,2,3,5,6,7],387551232⟩

theorem verified8228_0047 : state8228_0047.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0048 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,3,5)],[0,2,3,5,6,7],384417792⟩

theorem verified8228_0048 : state8228_0048.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0049 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,5)],[0,2,3,5,6,7],384540672⟩

theorem verified8228_0049 : state8228_0049.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0050 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,5)],[0,2,3,5,6,7],372867072⟩

theorem verified8228_0050 : state8228_0050.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0051 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,6,5)],[0,2,3,5,6,7],383803392⟩

theorem verified8228_0051 : state8228_0051.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0052 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,5)],[0,2,3,5,6,7],378273792⟩

theorem verified8228_0052 : state8228_0052.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0053 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,2,5)],[0,2,3,5,6,7],374587392⟩

theorem verified8228_0053 : state8228_0053.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0054 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,0,5)],[0,2,3,5,6,7],373604352⟩

theorem verified8228_0054 : state8228_0054.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0055 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,4)],[0,2,3,5,6,7],323248128⟩

theorem verified8228_0055 : state8228_0055.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0056 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,8,9)],[0,2,3,5,6,7],323493888⟩

theorem verified8228_0056 : state8228_0056.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0057 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,0)],[0,2,3,5,6,7],322756608⟩

theorem verified8228_0057 : state8228_0057.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0058 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,3,9)],[0,2,3,5,6,7],324323328⟩

theorem verified8228_0058 : state8228_0058.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0059 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,4,9)],[0,2,3,5,6,7],325853184⟩

theorem verified8228_0059 : state8228_0059.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0060 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,4),(4,9,10)],[0,2,3,5,6,7],322157568⟩

theorem verified8228_0060 : state8228_0060.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0061 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,2)],[0,2,3,5,6,7],323518464⟩

theorem verified8228_0061 : state8228_0061.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0062 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,6,2)],[0,2,3,5,6,7],325214208⟩

theorem verified8228_0062 : state8228_0062.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0063 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,8)],[0,2,3,5,6,7],328187904⟩

theorem verified8228_0063 : state8228_0063.Tested ledger8228 ranks8228 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8228_0064 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,3,0)],[0,2,3,5,6,7],321220608⟩

theorem verified8228_0064 : state8228_0064.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0065 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,6)],[0,2,3,5,6,7],326221824⟩

theorem verified8228_0065 : state8228_0065.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0066 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,0)],[0,2,3,5,6,7],322240512⟩

theorem verified8228_0066 : state8228_0066.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0067 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,2)],[0,2,3,5,6,7],324132864⟩

theorem verified8228_0067 : state8228_0067.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0068 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,6)],[0,2,3,5,6,7],321921024⟩

theorem verified8228_0068 : state8228_0068.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0069 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,0,9)],[0,2,3,5,6,7],320937984⟩

theorem verified8228_0069 : state8228_0069.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0070 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,6,9)],[0,2,3,5,6,7],322019328⟩

theorem verified8228_0070 : state8228_0070.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0071 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,8)],[0,2,3,5,6,7],320821248⟩

theorem verified8228_0071 : state8228_0071.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0072 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,3,7)],[0,2,3,5,6,7],330399744⟩

theorem verified8228_0072 : state8228_0072.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0073 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,7)],[0,2,3,5,6,7],326590464⟩

theorem verified8228_0073 : state8228_0073.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0074 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,3,6)],[0,2,3,5,6,7],323432448⟩

theorem verified8228_0074 : state8228_0074.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0075 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,3,2)],[0,2,3,5,6,7],325029888⟩

theorem verified8228_0075 : state8228_0075.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0076 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,3)],[0,2,3,5,6,7],320974848⟩

theorem verified8228_0076 : state8228_0076.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0077 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,7)],[0,2,3,5,6,7],324501504⟩

theorem verified8228_0077 : state8228_0077.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0078 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,4,7)],[0,2,3,5,6,7],326467584⟩

theorem verified8228_0078 : state8228_0078.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0079 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,3)],[0,2,3,5,6,7],315813888⟩

theorem verified8228_0079 : state8228_0079.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0080 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,2,7)],[0,2,3,5,6,7],324255744⟩

theorem verified8228_0080 : state8228_0080.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0081 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,6,7)],[0,2,3,5,6,7],325484544⟩

theorem verified8228_0081 : state8228_0081.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0082 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,7,9)],[0,2,3,5,6,7],316305408⟩

theorem verified8228_0082 : state8228_0082.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0083 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,8)],[0,2,3,5,6,7],312066048⟩

theorem verified8228_0083 : state8228_0083.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0084 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,6)],[0,2,3,5,6,7],320323584⟩

theorem verified8228_0084 : state8228_0084.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0085 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,8,3)],[0,2,3,5,6,7],317349888⟩

theorem verified8228_0085 : state8228_0085.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0086 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,4),(4,9,4)],[0,2,3,5,6,7],318332928⟩

theorem verified8228_0086 : state8228_0086.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0087 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,4),(4,7,2)],[0,2,3,5,6,7],318148608⟩

theorem verified8228_0087 : state8228_0087.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0088 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,2),(4,1,5),(5,0,8),(6,1,7)],[0,2,3,7],897933312⟩

theorem verified8228_0088 : state8228_0088.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0089 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,8)],[0,2,3,6,7],682524672⟩

private def saved8228_0089 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0088 verified8228_0088 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0089 : state8228_0089.Tested ledger8228 ranks8228 :=
  saved8228_0089.completes state8228_0089 (by decide +kernel)

def state8228_0090 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,5),(5,0,9)],[0,2,3,6,7],648486912⟩

theorem verified8228_0090 : state8228_0090.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0091 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,6)],[0,2,3,6,7],658464768⟩

theorem verified8228_0091 : state8228_0091.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0092 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,7)],[0,2,3,6,7],644431872⟩

theorem verified8228_0092 : state8228_0092.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0093 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,1)],[0,2,3,6,7],643350528⟩

theorem verified8228_0093 : state8228_0093.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0094 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,3)],[0,2,3,6,7],642711552⟩

theorem verified8228_0094 : state8228_0094.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0095 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,5)],[0,2,3,6,7],642465792⟩

theorem verified8228_0095 : state8228_0095.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0096 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,5),(5,0,4)],[0,2,3,6,7],625139712⟩

theorem verified8228_0096 : state8228_0096.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0097 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,7),(2,1,3)],[0,3,5,6,7],620470272⟩

theorem verified8228_0097 : state8228_0097.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0098 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,0),(5,0,8)],[0,2,3,6,7],643350528⟩

theorem verified8228_0098 : state8228_0098.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0099 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,3),(2,1,3)],[0,3,5,6,7],613429248⟩

theorem verified8228_0099 : state8228_0099.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0100 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,9),(5,0,8)],[0,2,3,6,7],648486912⟩

theorem verified8228_0100 : state8228_0100.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0101 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,2),(4,1,9),(5,0,6)],[0,2,3,6,7],617816064⟩

theorem verified8228_0101 : state8228_0101.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0102 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,6),(5,0,8)],[0,2,3,6,7],644431872⟩

theorem verified8228_0102 : state8228_0102.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0103 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,2),(5,0,8)],[0,2,3,6,7],639025152⟩

theorem verified8228_0103 : state8228_0103.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0104 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,2),(4,1,4),(5,0,8)],[0,2,3,6,7],645292032⟩

theorem verified8228_0104 : state8228_0104.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0105 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,1,9)],[0,2,3,5,6,7],436604928⟩

private def saved8228_0105 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0100 verified8228_0100 (
    PriceSearch.Saved.insert state8228_0101 verified8228_0101 (
    PriceSearch.Saved.empty ledger8228 ranks8228))

theorem verified8228_0105 : state8228_0105.Tested ledger8228 ranks8228 :=
  saved8228_0105.completes state8228_0105 (by decide +kernel)

def state8228_0106 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,8)],[0,2,3,5,6,7],423825408⟩

theorem verified8228_0106 : state8228_0106.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0107 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,5)],[0,2,3,5,6,7],469082112⟩

private def saved8228_0107 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0089 verified8228_0089 (
    PriceSearch.Saved.insert state8228_0090 verified8228_0090 (
    PriceSearch.Saved.insert state8228_0091 verified8228_0091 (
    PriceSearch.Saved.insert state8228_0092 verified8228_0092 (
    PriceSearch.Saved.insert state8228_0093 verified8228_0093 (
    PriceSearch.Saved.insert state8228_0094 verified8228_0094 (
    PriceSearch.Saved.insert state8228_0095 verified8228_0095 (
    PriceSearch.Saved.insert state8228_0096 verified8228_0096 (
    PriceSearch.Saved.empty ledger8228 ranks8228))))))))

theorem verified8228_0107 : state8228_0107.Tested ledger8228 ranks8228 :=
  saved8228_0107.completes state8228_0107 (by decide +kernel)

def state8228_0108 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,3)],[0,2,3,5,6,7],439615488⟩

private def saved8228_0108 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0099 verified8228_0099 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0108 : state8228_0108.Tested ledger8228 ranks8228 :=
  saved8228_0108.completes state8228_0108 (by decide +kernel)

def state8228_0109 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,4)],[0,2,3,5,6,7],425852928⟩

private def saved8228_0109 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0104 verified8228_0104 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0109 : state8228_0109.Tested ledger8228 ranks8228 :=
  saved8228_0109.completes state8228_0109 (by decide +kernel)

def state8228_0110 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,7)],[0,2,3,5,6,7],446644224⟩

private def saved8228_0110 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0097 verified8228_0097 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0110 : state8228_0110.Tested ledger8228 ranks8228 :=
  saved8228_0110.completes state8228_0110 (by decide +kernel)

def state8228_0111 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,6)],[0,2,3,5,6,7],433655808⟩

private def saved8228_0111 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0102 verified8228_0102 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0111 : state8228_0111.Tested ledger8228 ranks8228 :=
  saved8228_0111.completes state8228_0111 (by decide +kernel)

def state8228_0112 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,2)],[0,2,3,5,6,7],435621888⟩

private def saved8228_0112 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0103 verified8228_0103 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0112 : state8228_0112.Tested ledger8228 ranks8228 :=
  saved8228_0112.completes state8228_0112 (by decide +kernel)

def state8228_0113 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,1,0)],[0,2,3,5,6,7],436322304⟩

private def saved8228_0113 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0098 verified8228_0098 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0113 : state8228_0113.Tested ledger8228 ranks8228 :=
  saved8228_0113.completes state8228_0113 (by decide +kernel)

def state8228_0114 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,9,5)],[0,2,3,5,6,7],367644672⟩

theorem verified8228_0114 : state8228_0114.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0115 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,3,5)],[0,2,3,5,6,7],363651072⟩

theorem verified8228_0115 : state8228_0115.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0116 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,6,5)],[0,2,3,5,6,7],361562112⟩

theorem verified8228_0116 : state8228_0116.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0117 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,8,5)],[0,2,3,5,6,7],362422272⟩

theorem verified8228_0117 : state8228_0117.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0118 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,4,5)],[0,2,3,5,6,7],364019712⟩

theorem verified8228_0118 : state8228_0118.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0119 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,2,5)],[0,2,3,5,6,7],355295232⟩

theorem verified8228_0119 : state8228_0119.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0120 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,0,5)],[0,2,3,5,6,7],350748672⟩

theorem verified8228_0120 : state8228_0120.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0121 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,7,5)],[0,2,3,5,6,7],340426752⟩

theorem verified8228_0121 : state8228_0121.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0122 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,9,7)],[0,2,3,5,6,7],332488704⟩

theorem verified8228_0122 : state8228_0122.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0123 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,8,9)],[0,2,3,5,6,7],323831808⟩

theorem verified8228_0123 : state8228_0123.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0124 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,3,7)],[0,2,3,5,6,7],336543744⟩

theorem verified8228_0124 : state8228_0124.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0125 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,8,7)],[0,2,3,5,6,7],333840384⟩

theorem verified8228_0125 : state8228_0125.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0126 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,4,2)],[0,2,3,5,6,7],324722688⟩

theorem verified8228_0126 : state8228_0126.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0127 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,4,7)],[0,2,3,5,6,7],331628544⟩

theorem verified8228_0127 : state8228_0127.Tested ledger8228 ranks8228 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8228_0128 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,8,2)],[0,2,3,5,6,7],324009984⟩

theorem verified8228_0128 : state8228_0128.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0129 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,4,6)],[0,2,3,5,6,7],322289664⟩

theorem verified8228_0129 : state8228_0129.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0130 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,8,6)],[0,2,3,5,6,7],324993024⟩

theorem verified8228_0130 : state8228_0130.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0131 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,8,4)],[0,2,3,5,6,7],323555328⟩

theorem verified8228_0131 : state8228_0131.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0132 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,4,0)],[0,2,3,5,6,7],323026944⟩

theorem verified8228_0132 : state8228_0132.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0133 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,2),(4,9,10)],[0,2,3,5,6,7],317288448⟩

theorem verified8228_0133 : state8228_0133.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0134 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,9,2)],[0,2,3,5,6,7],318234624⟩

theorem verified8228_0134 : state8228_0134.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0135 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,3,9)],[0,2,3,5,6,7],318148608⟩

theorem verified8228_0135 : state8228_0135.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0136 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,9,6)],[0,2,3,5,6,7],319217664⟩

theorem verified8228_0136 : state8228_0136.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0137 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,4,9)],[0,2,3,5,6,7],319592448⟩

theorem verified8228_0137 : state8228_0137.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0138 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,2,7)],[0,2,3,5,6,7],330891264⟩

theorem verified8228_0138 : state8228_0138.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0139 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,0,9)],[0,2,3,5,6,7],314892288⟩

theorem verified8228_0139 : state8228_0139.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0140 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,2),(4,0,7)],[0,2,3,5,6,7],324993024⟩

theorem verified8228_0140 : state8228_0140.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0141 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,2),(4,9,0)],[0,2,3,5,6,7],319684608⟩

theorem verified8228_0141 : state8228_0141.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0142 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,3),(4,1,5)],[0,3,5,6,7],665812992⟩

theorem verified8228_0142 : state8228_0142.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0143 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,9),(2,1,3),(4,1,10)],[0,3,5,6,7],615948288⟩

theorem verified8228_0143 : state8228_0143.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0144 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,3),(4,1,9)],[0,3,5,6,7],613761024⟩

theorem verified8228_0144 : state8228_0144.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0145 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,3),(4,1,6)],[0,3,5,6,7],611432448⟩

theorem verified8228_0145 : state8228_0145.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0146 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,3),(4,1,7)],[0,3,5,6,7],606547968⟩

theorem verified8228_0146 : state8228_0146.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0147 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,3),(4,1,0)],[0,3,5,6,7],612384768⟩

theorem verified8228_0147 : state8228_0147.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0148 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,3),(4,1,2)],[0,3,5,6,7],610449408⟩

theorem verified8228_0148 : state8228_0148.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0149 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,3),(4,1,4)],[0,3,5,6,7],610695168⟩

theorem verified8228_0149 : state8228_0149.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0150 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,9),(2,1,3),(4,1,3)],[0,3,5,6,7],602087424⟩

theorem verified8228_0150 : state8228_0150.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0151 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,3)],[0,3,4,5,6,7],441556992⟩

private def saved8228_0151 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0142 verified8228_0142 (
    PriceSearch.Saved.insert state8228_0143 verified8228_0143 (
    PriceSearch.Saved.insert state8228_0144 verified8228_0144 (
    PriceSearch.Saved.insert state8228_0145 verified8228_0145 (
    PriceSearch.Saved.insert state8228_0146 verified8228_0146 (
    PriceSearch.Saved.insert state8228_0147 verified8228_0147 (
    PriceSearch.Saved.insert state8228_0148 verified8228_0148 (
    PriceSearch.Saved.insert state8228_0149 verified8228_0149 (
    PriceSearch.Saved.insert state8228_0150 verified8228_0150 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))

theorem verified8228_0151 : state8228_0151.Tested ledger8228 ranks8228 :=
  saved8228_0151.completes state8228_0151 (by decide +kernel)

def state8228_0152 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,1,10)],[0,3,4,5,6,7],387170304⟩

theorem verified8228_0152 : state8228_0152.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0153 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,5)],[0,3,4,5,6,7],384466944⟩

theorem verified8228_0153 : state8228_0153.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0154 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,4)],[0,3,4,5,6,7],382869504⟩

theorem verified8228_0154 : state8228_0154.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0155 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,9)],[0,3,4,5,6,7],386310144⟩

theorem verified8228_0155 : state8228_0155.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0156 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,6)],[0,3,4,5,6,7],381585408⟩

theorem verified8228_0156 : state8228_0156.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0157 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,8)],[0,3,4,5,6,7],381585408⟩

theorem verified8228_0157 : state8228_0157.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0158 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,0)],[0,3,4,5,6,7],381640704⟩

theorem verified8228_0158 : state8228_0158.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0159 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,2)],[0,3,4,5,6,7],379428864⟩

theorem verified8228_0159 : state8228_0159.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0160 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,1,7)],[0,3,4,5,6,7],384466944⟩

theorem verified8228_0160 : state8228_0160.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0161 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,9),(2,10,3)],[0,3,4,5,6,7],342709248⟩

theorem verified8228_0161 : state8228_0161.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0162 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,7,3)],[0,3,4,5,6,7],336427008⟩

theorem verified8228_0162 : state8228_0162.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0163 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,9,3)],[0,3,4,5,6,7],343799808⟩

theorem verified8228_0163 : state8228_0163.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0164 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,4,3)],[0,3,4,5,6,7],342018048⟩

theorem verified8228_0164 : state8228_0164.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0165 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,8,3)],[0,3,4,5,6,7],337563648⟩

theorem verified8228_0165 : state8228_0165.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0166 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,6,3)],[0,3,4,5,6,7],337563648⟩

theorem verified8228_0166 : state8228_0166.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0167 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,5,3)],[0,3,4,5,6,7],336427008⟩

theorem verified8228_0167 : state8228_0167.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0168 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,2,3)],[0,3,4,5,6,7],330129408⟩

theorem verified8228_0168 : state8228_0168.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0169 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(2,0,3)],[0,3,4,5,6,7],331849728⟩

theorem verified8228_0169 : state8228_0169.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0170 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(4,1,5)],[0,3,5,6,7],660529152⟩

theorem verified8228_0170 : state8228_0170.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0171 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,3),(2,1,3),(4,1,9)],[0,3,5,6,7],610320384⟩

theorem verified8228_0171 : state8228_0171.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0172 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(4,1,6)],[0,3,5,6,7],606142464⟩

theorem verified8228_0172 : state8228_0172.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0173 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(2,1,3),(4,1,0)],[0,3,5,6,7],604274688⟩

theorem verified8228_0173 : state8228_0173.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0174 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,3)],[0,3,4,5,6,7],437010432⟩

private def saved8228_0174 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0170 verified8228_0170 (
    PriceSearch.Saved.insert state8228_0171 verified8228_0171 (
    PriceSearch.Saved.insert state8228_0172 verified8228_0172 (
    PriceSearch.Saved.insert state8228_0173 verified8228_0173 (
    PriceSearch.Saved.empty ledger8228 ranks8228))))

theorem verified8228_0174 : state8228_0174.Tested ledger8228 ranks8228 :=
  saved8228_0174.completes state8228_0174 (by decide +kernel)

def state8228_0175 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,4)],[0,3,4,5,6,7],384221184⟩

theorem verified8228_0175 : state8228_0175.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0176 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,1,9)],[0,3,4,5,6,7],382377984⟩

theorem verified8228_0176 : state8228_0176.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0177 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,5)],[0,3,4,5,6,7],379797504⟩

theorem verified8228_0177 : state8228_0177.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0178 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,8)],[0,3,4,5,6,7],376455168⟩

theorem verified8228_0178 : state8228_0178.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0179 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,0)],[0,3,4,5,6,7],378814464⟩

theorem verified8228_0179 : state8228_0179.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0180 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,6)],[0,3,4,5,6,7],376455168⟩

theorem verified8228_0180 : state8228_0180.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0181 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,2)],[0,3,4,5,6,7],372178944⟩

theorem verified8228_0181 : state8228_0181.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0182 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,1,7)],[0,3,4,5,6,7],379797504⟩

theorem verified8228_0182 : state8228_0182.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0183 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,3),(2,9,3)],[0,3,4,5,6,7],337502208⟩

theorem verified8228_0183 : state8228_0183.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0184 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,7,3)],[0,3,4,5,6,7],330842112⟩

theorem verified8228_0184 : state8228_0184.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0185 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(2,2,3)],[0,3,4,5,6,7],327057408⟩

theorem verified8228_0185 : state8228_0185.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0186 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(4,1,5)],[0,3,5,6,7],663846912⟩

theorem verified8228_0186 : state8228_0186.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0187 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,6),(2,1,3),(4,1,9)],[0,3,5,6,7],614252544⟩

theorem verified8228_0187 : state8228_0187.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0188 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(4,1,6)],[0,3,5,6,7],606879744⟩

theorem verified8228_0188 : state8228_0188.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0189 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,6),(2,1,3),(4,1,0)],[0,3,5,6,7],609091584⟩

theorem verified8228_0189 : state8228_0189.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0190 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,3)],[0,3,4,5,6,7],440205312⟩

private def saved8228_0190 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0186 verified8228_0186 (
    PriceSearch.Saved.insert state8228_0187 verified8228_0187 (
    PriceSearch.Saved.insert state8228_0188 verified8228_0188 (
    PriceSearch.Saved.insert state8228_0189 verified8228_0189 (
    PriceSearch.Saved.empty ledger8228 ranks8228))))

theorem verified8228_0190 : state8228_0190.Tested ledger8228 ranks8228 :=
  saved8228_0190.completes state8228_0190 (by decide +kernel)

def state8228_0191 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,1,9)],[0,3,4,5,6,7],383483904⟩

theorem verified8228_0191 : state8228_0191.Tested ledger8228 ranks8228 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8228_0192 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,4)],[0,3,4,5,6,7],379305984⟩

theorem verified8228_0192 : state8228_0192.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0193 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,5)],[0,3,4,5,6,7],382992384⟩

theorem verified8228_0193 : state8228_0193.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0194 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,8)],[0,3,4,5,6,7],378814464⟩

theorem verified8228_0194 : state8228_0194.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0195 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,6)],[0,3,4,5,6,7],377585664⟩

theorem verified8228_0195 : state8228_0195.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0196 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,0)],[0,3,4,5,6,7],378077184⟩

theorem verified8228_0196 : state8228_0196.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0197 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,2)],[0,3,4,5,6,7],375619584⟩

theorem verified8228_0197 : state8228_0197.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0198 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,1,7)],[0,3,4,5,6,7],380534784⟩

theorem verified8228_0198 : state8228_0198.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0199 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,6),(2,9,3)],[0,3,4,5,6,7],338178048⟩

theorem verified8228_0199 : state8228_0199.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0200 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,6),(2,7,3)],[0,3,4,5,6,7],336396288⟩

theorem verified8228_0200 : state8228_0200.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0201 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(4,1,5)],[0,3,5,6,7],652419072⟩

theorem verified8228_0201 : state8228_0201.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0202 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,8),(2,1,3),(4,1,9)],[0,3,5,6,7],600864768⟩

theorem verified8228_0202 : state8228_0202.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0203 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,8),(2,1,3),(4,1,7)],[0,3,5,6,7],590389248⟩

theorem verified8228_0203 : state8228_0203.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0204 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,3)],[0,3,4,5,6,7],440205312⟩

private def saved8228_0204 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0201 verified8228_0201 (
    PriceSearch.Saved.insert state8228_0202 verified8228_0202 (
    PriceSearch.Saved.insert state8228_0203 verified8228_0203 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))

theorem verified8228_0204 : state8228_0204.Tested ledger8228 ranks8228 :=
  saved8228_0204.completes state8228_0204 (by decide +kernel)

def state8228_0205 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,8),(2,1,9)],[0,3,4,5,6,7],383483904⟩

theorem verified8228_0205 : state8228_0205.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0206 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,5)],[0,3,4,5,6,7],380534784⟩

theorem verified8228_0206 : state8228_0206.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0207 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,6)],[0,3,4,5,6,7],378814464⟩

theorem verified8228_0207 : state8228_0207.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0208 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,4)],[0,3,4,5,6,7],379305984⟩

theorem verified8228_0208 : state8228_0208.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0209 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,0)],[0,3,4,5,6,7],378077184⟩

theorem verified8228_0209 : state8228_0209.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0210 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,8)],[0,3,4,5,6,7],377585664⟩

theorem verified8228_0210 : state8228_0210.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0211 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,7)],[0,3,4,5,6,7],382992384⟩

theorem verified8228_0211 : state8228_0211.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0212 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(2,1,2)],[0,3,4,5,6,7],375619584⟩

theorem verified8228_0212 : state8228_0212.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0213 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(4,1,5),(2,1,3)],[0,3,5,6,7],659668992⟩

theorem verified8228_0213 : state8228_0213.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0214 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(4,1,5),(2,1,4)],[0,3,5,6,7],602001408⟩

theorem verified8228_0214 : state8228_0214.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0215 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(4,1,5),(2,1,6)],[0,3,5,6,7],597049344⟩

theorem verified8228_0215 : state8228_0215.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0216 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,5),(4,1,5),(2,1,5)],[0,3,5,6,7],591151104⟩

theorem verified8228_0216 : state8228_0216.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0217 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,5)],[0,2,3,5,6,7],446103552⟩

private def saved8228_0217 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0213 verified8228_0213 (
    PriceSearch.Saved.insert state8228_0214 verified8228_0214 (
    PriceSearch.Saved.insert state8228_0215 verified8228_0215 (
    PriceSearch.Saved.insert state8228_0216 verified8228_0216 (
    PriceSearch.Saved.empty ledger8228 ranks8228))))

theorem verified8228_0217 : state8228_0217.Tested ledger8228 ranks8228 :=
  saved8228_0217.completes state8228_0217 (by decide +kernel)

def state8228_0218 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,5),(4,1,9)],[0,2,3,5,6,7],400072704⟩

theorem verified8228_0218 : state8228_0218.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0219 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,4)],[0,2,3,5,6,7],398475264⟩

theorem verified8228_0219 : state8228_0219.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0220 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,7)],[0,2,3,5,6,7],402653184⟩

theorem verified8228_0220 : state8228_0220.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0221 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,3)],[0,2,3,5,6,7],398475264⟩

theorem verified8228_0221 : state8228_0221.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0222 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,0)],[0,2,3,5,6,7],398475264⟩

theorem verified8228_0222 : state8228_0222.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0223 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,6)],[0,2,3,5,6,7],393781248⟩

theorem verified8228_0223 : state8228_0223.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0224 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,2)],[0,2,3,5,6,7],390402048⟩

theorem verified8228_0224 : state8228_0224.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0225 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,5),(4,1,8)],[0,2,3,5,6,7],392822784⟩

theorem verified8228_0225 : state8228_0225.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0226 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(4,1,5),(2,1,3)],[0,3,5,6,7],659054592⟩

theorem verified8228_0226 : state8228_0226.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0227 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(4,1,5),(2,1,4)],[0,3,5,6,7],602247168⟩

theorem verified8228_0227 : state8228_0227.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0228 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,7),(4,1,5),(2,1,9)],[0,3,5,6,7],604489728⟩

theorem verified8228_0228 : state8228_0228.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0229 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(4,1,5),(2,1,6)],[0,3,5,6,7],596779008⟩

theorem verified8228_0229 : state8228_0229.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0230 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,7),(4,1,5),(2,1,0)],[0,3,5,6,7],595574784⟩

theorem verified8228_0230 : state8228_0230.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0231 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,5)],[0,2,3,5,6,7],445489152⟩

private def saved8228_0231 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0226 verified8228_0226 (
    PriceSearch.Saved.insert state8228_0227 verified8228_0227 (
    PriceSearch.Saved.insert state8228_0228 verified8228_0228 (
    PriceSearch.Saved.insert state8228_0229 verified8228_0229 (
    PriceSearch.Saved.insert state8228_0230 verified8228_0230 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))

theorem verified8228_0231 : state8228_0231.Tested ledger8228 ranks8228 :=
  saved8228_0231.completes state8228_0231 (by decide +kernel)

def state8228_0232 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,4)],[0,2,3,5,6,7],389627904⟩

theorem verified8228_0232 : state8228_0232.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0233 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,7),(4,1,9)],[0,2,3,5,6,7],400809984⟩

theorem verified8228_0233 : state8228_0233.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0234 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,2)],[0,2,3,5,6,7],406007808⟩

theorem verified8228_0234 : state8228_0234.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0235 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,3)],[0,2,3,5,6,7],399949824⟩

theorem verified8228_0235 : state8228_0235.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0236 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,7)],[0,2,3,5,6,7],402653184⟩

theorem verified8228_0236 : state8228_0236.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0237 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,6)],[0,2,3,5,6,7],398721024⟩

theorem verified8228_0237 : state8228_0237.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0238 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,0)],[0,2,3,5,6,7],398966784⟩

theorem verified8228_0238 : state8228_0238.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0239 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,7),(4,1,8)],[0,2,3,5,6,7],386347008⟩

theorem verified8228_0239 : state8228_0239.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0240 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(5,0,8),(4,1,5)],[0,2,3,6,7],640548864⟩

theorem verified8228_0240 : state8228_0240.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0241 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,8)],[0,2,3,4,6,7],427229184⟩

private def saved8228_0241 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0240 verified8228_0240 (
    PriceSearch.Saved.empty ledger8228 ranks8228)

theorem verified8228_0241 : state8228_0241.Tested ledger8228 ranks8228 :=
  saved8228_0241.completes state8228_0241 (by decide +kernel)

def state8228_0242 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(5,0,9)],[0,2,3,4,6,7],376356864⟩

theorem verified8228_0242 : state8228_0242.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0243 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,6)],[0,2,3,4,6,7],378077184⟩

theorem verified8228_0243 : state8228_0243.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0244 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(5,0,5)],[0,2,3,4,6,7],374636544⟩

theorem verified8228_0244 : state8228_0244.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0245 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],241876992⟩

private def saved8228_0245 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0105 verified8228_0105 (
    PriceSearch.Saved.insert state8228_0106 verified8228_0106 (
    PriceSearch.Saved.insert state8228_0107 verified8228_0107 (
    PriceSearch.Saved.insert state8228_0108 verified8228_0108 (
    PriceSearch.Saved.insert state8228_0109 verified8228_0109 (
    PriceSearch.Saved.insert state8228_0110 verified8228_0110 (
    PriceSearch.Saved.insert state8228_0111 verified8228_0111 (
    PriceSearch.Saved.insert state8228_0112 verified8228_0112 (
    PriceSearch.Saved.insert state8228_0113 verified8228_0113 (
    PriceSearch.Saved.insert state8228_0114 verified8228_0114 (
    PriceSearch.Saved.insert state8228_0115 verified8228_0115 (
    PriceSearch.Saved.insert state8228_0116 verified8228_0116 (
    PriceSearch.Saved.insert state8228_0117 verified8228_0117 (
    PriceSearch.Saved.insert state8228_0118 verified8228_0118 (
    PriceSearch.Saved.insert state8228_0119 verified8228_0119 (
    PriceSearch.Saved.insert state8228_0120 verified8228_0120 (
    PriceSearch.Saved.insert state8228_0121 verified8228_0121 (
    PriceSearch.Saved.insert state8228_0122 verified8228_0122 (
    PriceSearch.Saved.insert state8228_0123 verified8228_0123 (
    PriceSearch.Saved.insert state8228_0124 verified8228_0124 (
    PriceSearch.Saved.insert state8228_0125 verified8228_0125 (
    PriceSearch.Saved.insert state8228_0126 verified8228_0126 (
    PriceSearch.Saved.insert state8228_0127 verified8228_0127 (
    PriceSearch.Saved.insert state8228_0128 verified8228_0128 (
    PriceSearch.Saved.insert state8228_0129 verified8228_0129 (
    PriceSearch.Saved.insert state8228_0130 verified8228_0130 (
    PriceSearch.Saved.insert state8228_0131 verified8228_0131 (
    PriceSearch.Saved.insert state8228_0132 verified8228_0132 (
    PriceSearch.Saved.insert state8228_0133 verified8228_0133 (
    PriceSearch.Saved.insert state8228_0134 verified8228_0134 (
    PriceSearch.Saved.insert state8228_0135 verified8228_0135 (
    PriceSearch.Saved.insert state8228_0136 verified8228_0136 (
    PriceSearch.Saved.insert state8228_0137 verified8228_0137 (
    PriceSearch.Saved.insert state8228_0138 verified8228_0138 (
    PriceSearch.Saved.insert state8228_0139 verified8228_0139 (
    PriceSearch.Saved.insert state8228_0140 verified8228_0140 (
    PriceSearch.Saved.insert state8228_0141 verified8228_0141 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))))))))))))))))))))))))))))))

theorem verified8228_0245 : state8228_0245.Tested ledger8228 ranks8228 :=
  saved8228_0245.completes state8228_0245 (by decide +kernel)

def state8228_0246 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],251707392⟩

private def saved8228_0246 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0038 verified8228_0038 (
    PriceSearch.Saved.insert state8228_0039 verified8228_0039 (
    PriceSearch.Saved.insert state8228_0040 verified8228_0040 (
    PriceSearch.Saved.insert state8228_0041 verified8228_0041 (
    PriceSearch.Saved.insert state8228_0042 verified8228_0042 (
    PriceSearch.Saved.insert state8228_0043 verified8228_0043 (
    PriceSearch.Saved.insert state8228_0044 verified8228_0044 (
    PriceSearch.Saved.insert state8228_0045 verified8228_0045 (
    PriceSearch.Saved.insert state8228_0046 verified8228_0046 (
    PriceSearch.Saved.insert state8228_0047 verified8228_0047 (
    PriceSearch.Saved.insert state8228_0048 verified8228_0048 (
    PriceSearch.Saved.insert state8228_0049 verified8228_0049 (
    PriceSearch.Saved.insert state8228_0050 verified8228_0050 (
    PriceSearch.Saved.insert state8228_0051 verified8228_0051 (
    PriceSearch.Saved.insert state8228_0052 verified8228_0052 (
    PriceSearch.Saved.insert state8228_0053 verified8228_0053 (
    PriceSearch.Saved.insert state8228_0054 verified8228_0054 (
    PriceSearch.Saved.insert state8228_0055 verified8228_0055 (
    PriceSearch.Saved.insert state8228_0056 verified8228_0056 (
    PriceSearch.Saved.insert state8228_0057 verified8228_0057 (
    PriceSearch.Saved.insert state8228_0058 verified8228_0058 (
    PriceSearch.Saved.insert state8228_0059 verified8228_0059 (
    PriceSearch.Saved.insert state8228_0060 verified8228_0060 (
    PriceSearch.Saved.insert state8228_0061 verified8228_0061 (
    PriceSearch.Saved.insert state8228_0062 verified8228_0062 (
    PriceSearch.Saved.insert state8228_0063 verified8228_0063 (
    PriceSearch.Saved.insert state8228_0064 verified8228_0064 (
    PriceSearch.Saved.insert state8228_0065 verified8228_0065 (
    PriceSearch.Saved.insert state8228_0066 verified8228_0066 (
    PriceSearch.Saved.insert state8228_0067 verified8228_0067 (
    PriceSearch.Saved.insert state8228_0068 verified8228_0068 (
    PriceSearch.Saved.insert state8228_0069 verified8228_0069 (
    PriceSearch.Saved.insert state8228_0070 verified8228_0070 (
    PriceSearch.Saved.insert state8228_0071 verified8228_0071 (
    PriceSearch.Saved.insert state8228_0072 verified8228_0072 (
    PriceSearch.Saved.insert state8228_0073 verified8228_0073 (
    PriceSearch.Saved.insert state8228_0074 verified8228_0074 (
    PriceSearch.Saved.insert state8228_0075 verified8228_0075 (
    PriceSearch.Saved.insert state8228_0076 verified8228_0076 (
    PriceSearch.Saved.insert state8228_0077 verified8228_0077 (
    PriceSearch.Saved.insert state8228_0078 verified8228_0078 (
    PriceSearch.Saved.insert state8228_0079 verified8228_0079 (
    PriceSearch.Saved.insert state8228_0080 verified8228_0080 (
    PriceSearch.Saved.insert state8228_0081 verified8228_0081 (
    PriceSearch.Saved.insert state8228_0082 verified8228_0082 (
    PriceSearch.Saved.insert state8228_0083 verified8228_0083 (
    PriceSearch.Saved.insert state8228_0084 verified8228_0084 (
    PriceSearch.Saved.insert state8228_0085 verified8228_0085 (
    PriceSearch.Saved.insert state8228_0086 verified8228_0086 (
    PriceSearch.Saved.insert state8228_0087 verified8228_0087 (
    PriceSearch.Saved.empty ledger8228 ranks8228))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8228_0246 : state8228_0246.Tested ledger8228 ranks8228 :=
  saved8228_0246.completes state8228_0246 (by decide +kernel)

def state8228_0247 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],215912448⟩

private def saved8228_0247 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0190 verified8228_0190 (
    PriceSearch.Saved.insert state8228_0191 verified8228_0191 (
    PriceSearch.Saved.insert state8228_0192 verified8228_0192 (
    PriceSearch.Saved.insert state8228_0193 verified8228_0193 (
    PriceSearch.Saved.insert state8228_0194 verified8228_0194 (
    PriceSearch.Saved.insert state8228_0195 verified8228_0195 (
    PriceSearch.Saved.insert state8228_0196 verified8228_0196 (
    PriceSearch.Saved.insert state8228_0197 verified8228_0197 (
    PriceSearch.Saved.insert state8228_0198 verified8228_0198 (
    PriceSearch.Saved.insert state8228_0199 verified8228_0199 (
    PriceSearch.Saved.insert state8228_0200 verified8228_0200 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))))

theorem verified8228_0247 : state8228_0247.Tested ledger8228 ranks8228 :=
  saved8228_0247.completes state8228_0247 (by decide +kernel)

def state8228_0248 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],192528384⟩

private def saved8228_0248 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0241 verified8228_0241 (
    PriceSearch.Saved.insert state8228_0242 verified8228_0242 (
    PriceSearch.Saved.insert state8228_0243 verified8228_0243 (
    PriceSearch.Saved.insert state8228_0244 verified8228_0244 (
    PriceSearch.Saved.empty ledger8228 ranks8228))))

theorem verified8228_0248 : state8228_0248.Tested ledger8228 ranks8228 :=
  saved8228_0248.completes state8228_0248 (by decide +kernel)

def state8228_0249 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],216440832⟩

private def saved8228_0249 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0174 verified8228_0174 (
    PriceSearch.Saved.insert state8228_0175 verified8228_0175 (
    PriceSearch.Saved.insert state8228_0176 verified8228_0176 (
    PriceSearch.Saved.insert state8228_0177 verified8228_0177 (
    PriceSearch.Saved.insert state8228_0178 verified8228_0178 (
    PriceSearch.Saved.insert state8228_0179 verified8228_0179 (
    PriceSearch.Saved.insert state8228_0180 verified8228_0180 (
    PriceSearch.Saved.insert state8228_0181 verified8228_0181 (
    PriceSearch.Saved.insert state8228_0182 verified8228_0182 (
    PriceSearch.Saved.insert state8228_0183 verified8228_0183 (
    PriceSearch.Saved.insert state8228_0184 verified8228_0184 (
    PriceSearch.Saved.insert state8228_0185 verified8228_0185 (
    PriceSearch.Saved.empty ledger8228 ranks8228))))))))))))

theorem verified8228_0249 : state8228_0249.Tested ledger8228 ranks8228 :=
  saved8228_0249.completes state8228_0249 (by decide +kernel)

def state8228_0250 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],220741632⟩

private def saved8228_0250 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0151 verified8228_0151 (
    PriceSearch.Saved.insert state8228_0152 verified8228_0152 (
    PriceSearch.Saved.insert state8228_0153 verified8228_0153 (
    PriceSearch.Saved.insert state8228_0154 verified8228_0154 (
    PriceSearch.Saved.insert state8228_0155 verified8228_0155 (
    PriceSearch.Saved.insert state8228_0156 verified8228_0156 (
    PriceSearch.Saved.insert state8228_0157 verified8228_0157 (
    PriceSearch.Saved.insert state8228_0158 verified8228_0158 (
    PriceSearch.Saved.insert state8228_0159 verified8228_0159 (
    PriceSearch.Saved.insert state8228_0160 verified8228_0160 (
    PriceSearch.Saved.insert state8228_0161 verified8228_0161 (
    PriceSearch.Saved.insert state8228_0162 verified8228_0162 (
    PriceSearch.Saved.insert state8228_0163 verified8228_0163 (
    PriceSearch.Saved.insert state8228_0164 verified8228_0164 (
    PriceSearch.Saved.insert state8228_0165 verified8228_0165 (
    PriceSearch.Saved.insert state8228_0166 verified8228_0166 (
    PriceSearch.Saved.insert state8228_0167 verified8228_0167 (
    PriceSearch.Saved.insert state8228_0168 verified8228_0168 (
    PriceSearch.Saved.insert state8228_0169 verified8228_0169 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))))))))))))

theorem verified8228_0250 : state8228_0250.Tested ledger8228 ranks8228 :=
  saved8228_0250.completes state8228_0250 (by decide +kernel)

def state8228_0251 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],215912448⟩

private def saved8228_0251 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0204 verified8228_0204 (
    PriceSearch.Saved.insert state8228_0205 verified8228_0205 (
    PriceSearch.Saved.insert state8228_0206 verified8228_0206 (
    PriceSearch.Saved.insert state8228_0207 verified8228_0207 (
    PriceSearch.Saved.insert state8228_0208 verified8228_0208 (
    PriceSearch.Saved.insert state8228_0209 verified8228_0209 (
    PriceSearch.Saved.insert state8228_0210 verified8228_0210 (
    PriceSearch.Saved.insert state8228_0211 verified8228_0211 (
    PriceSearch.Saved.insert state8228_0212 verified8228_0212 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))

theorem verified8228_0251 : state8228_0251.Tested ledger8228 ranks8228 :=
  saved8228_0251.completes state8228_0251 (by decide +kernel)

def state8228_0252 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],214843392⟩

private def saved8228_0252 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0231 verified8228_0231 (
    PriceSearch.Saved.insert state8228_0232 verified8228_0232 (
    PriceSearch.Saved.insert state8228_0233 verified8228_0233 (
    PriceSearch.Saved.insert state8228_0234 verified8228_0234 (
    PriceSearch.Saved.insert state8228_0235 verified8228_0235 (
    PriceSearch.Saved.insert state8228_0236 verified8228_0236 (
    PriceSearch.Saved.insert state8228_0237 verified8228_0237 (
    PriceSearch.Saved.insert state8228_0238 verified8228_0238 (
    PriceSearch.Saved.insert state8228_0239 verified8228_0239 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))

theorem verified8228_0252 : state8228_0252.Tested ledger8228 ranks8228 :=
  saved8228_0252.completes state8228_0252 (by decide +kernel)

def state8228_0253 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],214843392⟩

private def saved8228_0253 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0217 verified8228_0217 (
    PriceSearch.Saved.insert state8228_0218 verified8228_0218 (
    PriceSearch.Saved.insert state8228_0219 verified8228_0219 (
    PriceSearch.Saved.insert state8228_0220 verified8228_0220 (
    PriceSearch.Saved.insert state8228_0221 verified8228_0221 (
    PriceSearch.Saved.insert state8228_0222 verified8228_0222 (
    PriceSearch.Saved.insert state8228_0223 verified8228_0223 (
    PriceSearch.Saved.insert state8228_0224 verified8228_0224 (
    PriceSearch.Saved.insert state8228_0225 verified8228_0225 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))

theorem verified8228_0253 : state8228_0253.Tested ledger8228 ranks8228 :=
  saved8228_0253.completes state8228_0253 (by decide +kernel)

def state8228_0254 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,4)],[0,2,3,4,5,6,7],140863488⟩

theorem verified8228_0254 : state8228_0254.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0255 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,4)],[0,2,3,4,5,6,7],148451328⟩

theorem verified8228_0255 : state8228_0255.Tested ledger8228 ranks8228 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8228_0256 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,4)],[0,2,3,4,5,6,7],139272192⟩

theorem verified8228_0256 : state8228_0256.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0257 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,4)],[0,2,3,4,5,6,7],138436608⟩

theorem verified8228_0257 : state8228_0257.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0258 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,2)],[0,2,3,4,5,6,7],137883648⟩

theorem verified8228_0258 : state8228_0258.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0259 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,4)],[0,2,3,4,5,6,7],133742592⟩

theorem verified8228_0259 : state8228_0259.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0260 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,2)],[0,2,3,4,5,6,7],131407872⟩

theorem verified8228_0260 : state8228_0260.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0261 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,4)],[0,2,3,4,5,6,7],133742592⟩

theorem verified8228_0261 : state8228_0261.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0262 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,4)],[0,2,3,4,5,6,7],138436608⟩

theorem verified8228_0262 : state8228_0262.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0263 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,2)],[0,2,3,4,5,6,7],137306112⟩

theorem verified8228_0263 : state8228_0263.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0264 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,2)],[0,2,3,4,5,6,7],131530752⟩

theorem verified8228_0264 : state8228_0264.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0265 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,2)],[0,2,3,4,5,6,7],131530752⟩

theorem verified8228_0265 : state8228_0265.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0266 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,2)],[0,2,3,4,5,6,7],126492672⟩

theorem verified8228_0266 : state8228_0266.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0267 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,2)],[0,2,3,4,5,6,7],131407872⟩

theorem verified8228_0267 : state8228_0267.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0268 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,3)],[0,2,3,4,5,6,7],122486784⟩

theorem verified8228_0268 : state8228_0268.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0269 : PriceSearch.SearchPosition := ⟨7,10,[(1,1,9)],[0,2,3,4,5,6,7],115734528⟩

theorem verified8228_0269 : state8228_0269.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0270 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,4)],[0,2,3,4,5,6,7],94715904⟩

theorem verified8228_0270 : state8228_0270.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0271 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,6)],[0,2,3,4,5,6,7],105934848⟩

theorem verified8228_0271 : state8228_0271.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0272 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,5)],[0,2,3,4,5,6,7],113885184⟩

theorem verified8228_0272 : state8228_0272.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0273 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,7)],[0,2,3,4,5,6,7],113885184⟩

theorem verified8228_0273 : state8228_0273.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0274 : PriceSearch.SearchPosition := ⟨7,11,[(1,9,10)],[0,2,3,4,5,6,7],93155328⟩

theorem verified8228_0274 : state8228_0274.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0275 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,7)],[0,2,3,4,5,6,7],98156544⟩

theorem verified8228_0275 : state8228_0275.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0276 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,3)],[0,2,3,4,5,6,7],97665024⟩

theorem verified8228_0276 : state8228_0276.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0277 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,5)],[0,2,3,4,5,6,7],93978624⟩

theorem verified8228_0277 : state8228_0277.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0278 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,7)],[0,2,3,4,5,6,7],93978624⟩

theorem verified8228_0278 : state8228_0278.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0279 : PriceSearch.SearchPosition := ⟨7,10,[(1,5,9)],[0,2,3,4,5,6,7],91250688⟩

theorem verified8228_0279 : state8228_0279.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0280 : PriceSearch.SearchPosition := ⟨7,10,[(1,7,9)],[0,2,3,4,5,6,7],91250688⟩

theorem verified8228_0280 : state8228_0280.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0281 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,6)],[0,2,3,4,5,6,7],91158528⟩

theorem verified8228_0281 : state8228_0281.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0282 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,9)],[0,2,3,4,5,6,7],95152128⟩

theorem verified8228_0282 : state8228_0282.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0283 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,9)],[0,2,3,4,5,6,7],89376768⟩

theorem verified8228_0283 : state8228_0283.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0284 : PriceSearch.SearchPosition := ⟨7,9,[(1,1,8)],[0,2,3,4,5,6,7],105934848⟩

theorem verified8228_0284 : state8228_0284.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0285 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,5)],[0,2,3,4,5,6,7],98156544⟩

theorem verified8228_0285 : state8228_0285.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0286 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,3)],[0,2,3,4,5,6,7],97665024⟩

theorem verified8228_0286 : state8228_0286.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0287 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,3)],[0,2,3,4,5,6,7],95821824⟩

theorem verified8228_0287 : state8228_0287.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0288 : PriceSearch.SearchPosition := ⟨7,10,[(1,6,9)],[0,2,3,4,5,6,7],95152128⟩

theorem verified8228_0288 : state8228_0288.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0289 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,6)],[0,2,3,4,5,6,7],90882048⟩

theorem verified8228_0289 : state8228_0289.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0290 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,5)],[0,2,3,4,5,6,7],88117248⟩

theorem verified8228_0290 : state8228_0290.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0291 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,5)],[0,2,3,4,5,6,7],93487104⟩

theorem verified8228_0291 : state8228_0291.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0292 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,7)],[0,2,3,4,5,6,7],88117248⟩

theorem verified8228_0292 : state8228_0292.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0293 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,6)],[0,2,3,4,5,6,7],86765568⟩

theorem verified8228_0293 : state8228_0293.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0294 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,3)],[0,2,3,4,5,6,7],91865088⟩

theorem verified8228_0294 : state8228_0294.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0295 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,8)],[0,2,3,4,5,6,7],86765568⟩

theorem verified8228_0295 : state8228_0295.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0296 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,6)],[0,2,3,4,5,6,7],85905408⟩

theorem verified8228_0296 : state8228_0296.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0297 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,8)],[0,2,3,4,5,6,7],91158528⟩

theorem verified8228_0297 : state8228_0297.Tested ledger8228 ranks8228 :=
  by decide +kernel

def state8228_0298 : PriceSearch.SearchPosition := ledger8228.rootPosition

private def saved8228_0298 : PriceSearch.Saved ledger8228 ranks8228 :=
  PriceSearch.Saved.insert state8228_0245 verified8228_0245 (
    PriceSearch.Saved.insert state8228_0246 verified8228_0246 (
    PriceSearch.Saved.insert state8228_0247 verified8228_0247 (
    PriceSearch.Saved.insert state8228_0248 verified8228_0248 (
    PriceSearch.Saved.insert state8228_0249 verified8228_0249 (
    PriceSearch.Saved.insert state8228_0250 verified8228_0250 (
    PriceSearch.Saved.insert state8228_0251 verified8228_0251 (
    PriceSearch.Saved.insert state8228_0252 verified8228_0252 (
    PriceSearch.Saved.insert state8228_0253 verified8228_0253 (
    PriceSearch.Saved.insert state8228_0254 verified8228_0254 (
    PriceSearch.Saved.insert state8228_0255 verified8228_0255 (
    PriceSearch.Saved.insert state8228_0256 verified8228_0256 (
    PriceSearch.Saved.insert state8228_0257 verified8228_0257 (
    PriceSearch.Saved.insert state8228_0258 verified8228_0258 (
    PriceSearch.Saved.insert state8228_0259 verified8228_0259 (
    PriceSearch.Saved.insert state8228_0260 verified8228_0260 (
    PriceSearch.Saved.insert state8228_0261 verified8228_0261 (
    PriceSearch.Saved.insert state8228_0262 verified8228_0262 (
    PriceSearch.Saved.insert state8228_0263 verified8228_0263 (
    PriceSearch.Saved.insert state8228_0264 verified8228_0264 (
    PriceSearch.Saved.insert state8228_0265 verified8228_0265 (
    PriceSearch.Saved.insert state8228_0266 verified8228_0266 (
    PriceSearch.Saved.insert state8228_0267 verified8228_0267 (
    PriceSearch.Saved.insert state8228_0268 verified8228_0268 (
    PriceSearch.Saved.insert state8228_0269 verified8228_0269 (
    PriceSearch.Saved.insert state8228_0270 verified8228_0270 (
    PriceSearch.Saved.insert state8228_0271 verified8228_0271 (
    PriceSearch.Saved.insert state8228_0272 verified8228_0272 (
    PriceSearch.Saved.insert state8228_0273 verified8228_0273 (
    PriceSearch.Saved.insert state8228_0274 verified8228_0274 (
    PriceSearch.Saved.insert state8228_0275 verified8228_0275 (
    PriceSearch.Saved.insert state8228_0276 verified8228_0276 (
    PriceSearch.Saved.insert state8228_0277 verified8228_0277 (
    PriceSearch.Saved.insert state8228_0278 verified8228_0278 (
    PriceSearch.Saved.insert state8228_0279 verified8228_0279 (
    PriceSearch.Saved.insert state8228_0280 verified8228_0280 (
    PriceSearch.Saved.insert state8228_0281 verified8228_0281 (
    PriceSearch.Saved.insert state8228_0282 verified8228_0282 (
    PriceSearch.Saved.insert state8228_0283 verified8228_0283 (
    PriceSearch.Saved.insert state8228_0284 verified8228_0284 (
    PriceSearch.Saved.insert state8228_0285 verified8228_0285 (
    PriceSearch.Saved.insert state8228_0286 verified8228_0286 (
    PriceSearch.Saved.insert state8228_0287 verified8228_0287 (
    PriceSearch.Saved.insert state8228_0288 verified8228_0288 (
    PriceSearch.Saved.insert state8228_0289 verified8228_0289 (
    PriceSearch.Saved.insert state8228_0290 verified8228_0290 (
    PriceSearch.Saved.insert state8228_0291 verified8228_0291 (
    PriceSearch.Saved.insert state8228_0292 verified8228_0292 (
    PriceSearch.Saved.insert state8228_0293 verified8228_0293 (
    PriceSearch.Saved.insert state8228_0294 verified8228_0294 (
    PriceSearch.Saved.insert state8228_0295 verified8228_0295 (
    PriceSearch.Saved.insert state8228_0296 verified8228_0296 (
    PriceSearch.Saved.insert state8228_0297 verified8228_0297 (
    PriceSearch.Saved.empty ledger8228 ranks8228)))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8228_0298 : state8228_0298.Tested ledger8228 ranks8228 :=
  saved8228_0298.completes state8228_0298 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8228 : ledger8228.sortedSlot ranks8228 0=true :=
  by decide +kernel

private theorem ordered_1_8228 : ledger8228.sortedSlot ranks8228 1=true :=
  by decide +kernel

private theorem ordered_2_8228 : ledger8228.sortedSlot ranks8228 2=true :=
  by decide +kernel

private theorem ordered_3_8228 : ledger8228.sortedSlot ranks8228 3=true :=
  by decide +kernel

private theorem ordered_4_8228 : ledger8228.sortedSlot ranks8228 4=true :=
  by decide +kernel

private theorem ordered_5_8228 : ledger8228.sortedSlot ranks8228 5=true :=
  by decide +kernel

private theorem ordered_6_8228 : ledger8228.sortedSlot ranks8228 6=true :=
  by decide +kernel

private theorem ordered_7_8228 : ledger8228.sortedSlot ranks8228 7=true :=
  by decide +kernel

private theorem names_0_8228 : ledger8228.coveredSlot ranks8228 0=true :=
  by decide +kernel

private theorem names_1_8228 : ledger8228.coveredSlot ranks8228 1=true :=
  by decide +kernel

private theorem names_2_8228 : ledger8228.coveredSlot ranks8228 2=true :=
  by decide +kernel

private theorem names_3_8228 : ledger8228.coveredSlot ranks8228 3=true :=
  by decide +kernel

private theorem names_4_8228 : ledger8228.coveredSlot ranks8228 4=true :=
  by decide +kernel

private theorem names_5_8228 : ledger8228.coveredSlot ranks8228 5=true :=
  by decide +kernel

private theorem names_6_8228 : ledger8228.coveredSlot ranks8228 6=true :=
  by decide +kernel

private theorem names_7_8228 : ledger8228.coveredSlot ranks8228 7=true :=
  by decide +kernel

private theorem checkedSlots8228 : ledger8228.slotChecks ranks8228=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8228.sortedSlot ranks8228 u && ledger8228.coveredSlot ranks8228 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8228,names_0_8228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8228,names_1_8228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8228,names_2_8228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8228,names_3_8228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8228,names_4_8228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8228,names_5_8228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8228,names_6_8228⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8228,names_7_8228⟩)

private theorem pair0_1_8228 : ledger8228.rawTestPair ranks8228 0 1=true :=
  by decide +kernel

private theorem pair0_2_8228 : ledger8228.rawTestPair ranks8228 0 2=true :=
  by decide +kernel

private theorem pair0_3_8228 : ledger8228.rawTestPair ranks8228 0 3=true :=
  by decide +kernel

private theorem pair0_4_8228 : ledger8228.rawTestPair ranks8228 0 4=true :=
  by decide +kernel

private theorem pair0_5_8228 : ledger8228.rawTestPair ranks8228 0 5=true :=
  by decide +kernel

private theorem pair0_6_8228 : ledger8228.rawTestPair ranks8228 0 6=true :=
  by decide +kernel

private theorem pair0_7_8228 : ledger8228.rawTestPair ranks8228 0 7=true :=
  by decide +kernel

private theorem pairs0_8228 : (List.finRange 8).all (ledger8228.rawTestPair ranks8228 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8228.rawTestPair ranks8228 0)
    (by decide +kernel) pair0_1_8228 pair0_2_8228 pair0_3_8228 pair0_4_8228 pair0_5_8228 pair0_6_8228 pair0_7_8228

private theorem pairs1_8228 : (List.finRange 8).all (ledger8228.rawTestPair ranks8228 1)=true :=
  by decide +kernel

private theorem pairs2_8228 : (List.finRange 8).all (ledger8228.rawTestPair ranks8228 2)=true :=
  by decide +kernel

private theorem pairs3_8228 : (List.finRange 8).all (ledger8228.rawTestPair ranks8228 3)=true :=
  by decide +kernel

private theorem pairs4_8228 : (List.finRange 8).all (ledger8228.rawTestPair ranks8228 4)=true :=
  by decide +kernel

private theorem pairs5_8228 : (List.finRange 8).all (ledger8228.rawTestPair ranks8228 5)=true :=
  by decide +kernel

private theorem pairs6_8228 : (List.finRange 8).all (ledger8228.rawTestPair ranks8228 6)=true :=
  by decide +kernel

private theorem pairs7_8228 : (List.finRange 8).all (ledger8228.rawTestPair ranks8228 7)=true :=
  by decide +kernel

private theorem tail_0_8228 : ledger8228.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8228 : ledger8228.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8228 : ledger8228.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8228 : ledger8228.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8228 : ledger8228.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8228 : ledger8228.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8228 : ledger8228.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8228 : ledger8228.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8228 : ledger8228.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8228 : ledger8228.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8228 : ledger8228.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8228 : ledger8228.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8228 : ledger8228.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8228 : ledger8228.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8228 : ledger8228.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8228 : ledger8228.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8228 : ledger8228.searchHeader ranks8228=true :=
  ledger8228.header_of_parts ranks8228 checkedSlots8228
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8228.rawTestPair ranks8228 u)) pairs0_8228 pairs1_8228 pairs2_8228 pairs3_8228 pairs4_8228 pairs5_8228 pairs6_8228 pairs7_8228)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8228.tailWindow) tail_0_8228 tail_1_8228 tail_2_8228 tail_3_8228 tail_4_8228 tail_5_8228 tail_6_8228 tail_7_8228 tail_8_8228 tail_9_8228 tail_10_8228 tail_11_8228 tail_12_8228 tail_13_8228 tail_14_8228 tail_15_8228)

theorem covered8228 : ledger8228.Certificate :=
  ledger8228.certificate_search ranks8228 checkedHeader8228 Subtrees.verified8228_0298

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8230_0000 : PriceSearch.SearchPosition := ⟨3,9,[(2,1,3),(5,0,8),(7,0,6),(1,0,4),(4,1,5)],[0,3,6],1129439232⟩

theorem verified8230_0000 : state8230_0000.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0001 : PriceSearch.SearchPosition := ⟨4,9,[(2,1,3),(5,0,8),(7,0,6),(1,0,4)],[0,3,4,6],919928832⟩

private def saved8230_0001 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0000 verified8230_0000 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0001 : state8230_0001.Tested ledger8230 ranks8230 :=
  saved8230_0001.completes state8230_0001 (by decide +kernel)

def state8230_0002 : PriceSearch.SearchPosition := ⟨4,9,[(2,1,3),(5,0,8),(7,0,6),(1,0,1)],[0,3,4,6],871636992⟩

theorem verified8230_0002 : state8230_0002.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0003 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(5,0,8),(7,0,6),(1,0,9)],[0,3,4,6],867950592⟩

theorem verified8230_0003 : state8230_0003.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0004 : PriceSearch.SearchPosition := ⟨4,9,[(2,1,3),(5,0,8),(7,0,6),(1,0,3)],[0,3,4,6],866721792⟩

theorem verified8230_0004 : state8230_0004.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0005 : PriceSearch.SearchPosition := ⟨4,9,[(2,1,3),(5,0,8),(7,0,6),(1,0,6)],[0,3,4,6],862912512⟩

theorem verified8230_0005 : state8230_0005.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0006 : PriceSearch.SearchPosition := ⟨4,9,[(2,1,3),(5,0,8),(7,0,6),(1,0,5)],[0,3,4,6],865370112⟩

theorem verified8230_0006 : state8230_0006.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0007 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,0,6)],[0,1,3,4,6],689283072⟩

private def saved8230_0007 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0001 verified8230_0001 (
    PriceSearch.Saved.insert state8230_0002 verified8230_0002 (
    PriceSearch.Saved.insert state8230_0003 verified8230_0003 (
    PriceSearch.Saved.insert state8230_0004 verified8230_0004 (
    PriceSearch.Saved.insert state8230_0005 verified8230_0005 (
    PriceSearch.Saved.insert state8230_0006 verified8230_0006 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))))

theorem verified8230_0007 : state8230_0007.Tested ledger8230 ranks8230 :=
  saved8230_0007.completes state8230_0007 (by decide +kernel)

def state8230_0008 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(5,0,8),(7,0,9)],[0,1,3,4,6],653703168⟩

theorem verified8230_0008 : state8230_0008.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0009 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,0,7)],[0,1,3,4,6],649863168⟩

theorem verified8230_0009 : state8230_0009.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0010 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,0,1)],[0,1,3,4,6],650969088⟩

theorem verified8230_0010 : state8230_0010.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0011 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,0,4)],[0,1,3,4,6],654962688⟩

theorem verified8230_0011 : state8230_0011.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0012 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,0,5)],[0,1,3,4,6],646606848⟩

theorem verified8230_0012 : state8230_0012.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0013 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,0,3)],[0,1,3,4,6],644235264⟩

theorem verified8230_0013 : state8230_0013.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0014 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,0,2)],[0,1,3,4,6],652935168⟩

theorem verified8230_0014 : state8230_0014.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0015 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,0,8)],[0,1,3,4,6],614080512⟩

theorem verified8230_0015 : state8230_0015.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0016 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,8,6)],[0,1,3,4,6],611254272⟩

theorem verified8230_0016 : state8230_0016.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0017 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,2,6)],[0,1,3,4,6],584097792⟩

theorem verified8230_0017 : state8230_0017.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0018 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(5,0,8),(7,9,6)],[0,1,3,4,6],601485312⟩

theorem verified8230_0018 : state8230_0018.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0019 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,8),(7,4,6)],[0,1,3,4,6],592945152⟩

theorem verified8230_0019 : state8230_0019.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0020 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,5),(1,0,4)],[0,3,4,6,7],665038848⟩

theorem verified8230_0020 : state8230_0020.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0021 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,5),(1,0,1)],[0,3,4,6,7],636616704⟩

theorem verified8230_0021 : state8230_0021.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0022 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,1),(1,0,4)],[0,3,4,6,7],666144768⟩

theorem verified8230_0022 : state8230_0022.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0023 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(5,0,9),(1,0,4)],[0,3,4,6,7],668639232⟩

theorem verified8230_0023 : state8230_0023.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0024 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(5,0,9),(1,0,1)],[0,3,4,6,7],627769344⟩

theorem verified8230_0024 : state8230_0024.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0025 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(5,0,9),(1,0,10)],[0,3,4,6,7],615174144⟩

theorem verified8230_0025 : state8230_0025.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0026 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,2),(1,0,4)],[0,3,4,6,7],665161728⟩

theorem verified8230_0026 : state8230_0026.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0027 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,4),(1,0,4)],[0,3,4,6,7],663109632⟩

theorem verified8230_0027 : state8230_0027.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0028 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,6),(1,0,4)],[0,3,4,6,7],651190272⟩

theorem verified8230_0028 : state8230_0028.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0029 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,7),(7,0,6)],[0,1,3,4,6],646606848⟩

theorem verified8230_0029 : state8230_0029.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0030 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,3),(5,0,3),(7,0,6)],[0,1,3,4,6],644235264⟩

theorem verified8230_0030 : state8230_0030.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0031 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,0,9)],[0,1,3,4,6,7],438976512⟩

private def saved8230_0031 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0023 verified8230_0023 (
    PriceSearch.Saved.insert state8230_0024 verified8230_0024 (
    PriceSearch.Saved.insert state8230_0025 verified8230_0025 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))

theorem verified8230_0031 : state8230_0031.Tested ledger8230 ranks8230 :=
  saved8230_0031.completes state8230_0031 (by decide +kernel)

def state8230_0032 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,4)],[0,1,3,4,6,7],438202368⟩

private def saved8230_0032 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0027 verified8230_0027 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0032 : state8230_0032.Tested ledger8230 ranks8230 :=
  saved8230_0032.completes state8230_0032 (by decide +kernel)

def state8230_0033 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,8)],[0,1,3,4,6,7],487391232⟩

private def saved8230_0033 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0007 verified8230_0007 (
    PriceSearch.Saved.insert state8230_0008 verified8230_0008 (
    PriceSearch.Saved.insert state8230_0009 verified8230_0009 (
    PriceSearch.Saved.insert state8230_0010 verified8230_0010 (
    PriceSearch.Saved.insert state8230_0011 verified8230_0011 (
    PriceSearch.Saved.insert state8230_0012 verified8230_0012 (
    PriceSearch.Saved.insert state8230_0013 verified8230_0013 (
    PriceSearch.Saved.insert state8230_0014 verified8230_0014 (
    PriceSearch.Saved.insert state8230_0015 verified8230_0015 (
    PriceSearch.Saved.insert state8230_0016 verified8230_0016 (
    PriceSearch.Saved.insert state8230_0017 verified8230_0017 (
    PriceSearch.Saved.insert state8230_0018 verified8230_0018 (
    PriceSearch.Saved.insert state8230_0019 verified8230_0019 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))))))))))))

theorem verified8230_0033 : state8230_0033.Tested ledger8230 ranks8230 :=
  saved8230_0033.completes state8230_0033 (by decide +kernel)

def state8230_0034 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,7)],[0,1,3,4,6,7],431505408⟩

private def saved8230_0034 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0029 verified8230_0029 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0034 : state8230_0034.Tested ledger8230 ranks8230 :=
  saved8230_0034.completes state8230_0034 (by decide +kernel)

def state8230_0035 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,2)],[0,1,3,4,6,7],435560448⟩

private def saved8230_0035 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0026 verified8230_0026 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0035 : state8230_0035.Tested ledger8230 ranks8230 :=
  saved8230_0035.completes state8230_0035 (by decide +kernel)

def state8230_0036 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,1)],[0,1,3,4,6,7],433594368⟩

private def saved8230_0036 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0022 verified8230_0022 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0036 : state8230_0036.Tested ledger8230 ranks8230 :=
  saved8230_0036.completes state8230_0036 (by decide +kernel)

def state8230_0037 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,3)],[0,1,3,4,6,7],431357952⟩

private def saved8230_0037 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0030 verified8230_0030 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0037 : state8230_0037.Tested ledger8230 ranks8230 :=
  saved8230_0037.completes state8230_0037 (by decide +kernel)

def state8230_0038 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,5)],[0,1,3,4,6,7],436727808⟩

private def saved8230_0038 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0020 verified8230_0020 (
    PriceSearch.Saved.insert state8230_0021 verified8230_0021 (
    PriceSearch.Saved.empty ledger8230 ranks8230))

theorem verified8230_0038 : state8230_0038.Tested ledger8230 ranks8230 :=
  saved8230_0038.completes state8230_0038 (by decide +kernel)

def state8230_0039 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,0,6)],[0,1,3,4,6,7],419192832⟩

private def saved8230_0039 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0028 verified8230_0028 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0039 : state8230_0039.Tested ledger8230 ranks8230 :=
  saved8230_0039.completes state8230_0039 (by decide +kernel)

def state8230_0040 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,6,8)],[0,1,3,4,6,7],382328832⟩

theorem verified8230_0040 : state8230_0040.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0041 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,3,8)],[0,1,3,4,6,7],382697472⟩

theorem verified8230_0041 : state8230_0041.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0042 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,9,8)],[0,1,3,4,6,7],386076672⟩

theorem verified8230_0042 : state8230_0042.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0043 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,7,8)],[0,1,3,4,6,7],379871232⟩

theorem verified8230_0043 : state8230_0043.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0044 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,1,8)],[0,1,3,4,6,7],372006912⟩

theorem verified8230_0044 : state8230_0044.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0045 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,4,8)],[0,1,3,4,6,7],378765312⟩

theorem verified8230_0045 : state8230_0045.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0046 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,2,8)],[0,1,3,4,6,7],373235712⟩

theorem verified8230_0046 : state8230_0046.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0047 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,5,8)],[0,1,3,4,6,7],371269632⟩

theorem verified8230_0047 : state8230_0047.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0048 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,6,5)],[0,1,3,4,6,7],332857344⟩

theorem verified8230_0048 : state8230_0048.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0049 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,6,9)],[0,1,3,4,6,7],332857344⟩

theorem verified8230_0049 : state8230_0049.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0050 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,9,5)],[0,1,3,4,6,7],325853184⟩

theorem verified8230_0050 : state8230_0050.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0051 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,6,2)],[0,1,3,4,6,7],332611584⟩

theorem verified8230_0051 : state8230_0051.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0052 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,6,4)],[0,1,3,4,6,7],328433664⟩

theorem verified8230_0052 : state8230_0052.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0053 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(5,9,10)],[0,1,3,4,6,7],320345088⟩

theorem verified8230_0053 : state8230_0053.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0054 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,3,5)],[0,1,3,4,6,7],325976064⟩

theorem verified8230_0054 : state8230_0054.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0055 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,3,4)],[0,1,3,4,6,7],325238784⟩

theorem verified8230_0055 : state8230_0055.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0056 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,3,9)],[0,1,3,4,6,7],323708928⟩

theorem verified8230_0056 : state8230_0056.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0057 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,6,3)],[0,1,3,4,6,7],329662464⟩

theorem verified8230_0057 : state8230_0057.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0058 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,9,2)],[0,1,3,4,6,7],322658304⟩

theorem verified8230_0058 : state8230_0058.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0059 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,1,9)],[0,1,3,4,6,7],319463424⟩

theorem verified8230_0059 : state8230_0059.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0060 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,4,9)],[0,1,3,4,6,7],320145408⟩

theorem verified8230_0060 : state8230_0060.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0061 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,9,4)],[0,1,3,4,6,7],320544768⟩

theorem verified8230_0061 : state8230_0061.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0062 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,9,1)],[0,1,3,4,6,7],321220608⟩

theorem verified8230_0062 : state8230_0062.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0063 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,7,9)],[0,1,3,4,6,7],321650688⟩

theorem verified8230_0063 : state8230_0063.Tested ledger8230 ranks8230 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8230_0064 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,4,5)],[0,1,3,4,6,7],324538368⟩

theorem verified8230_0064 : state8230_0064.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0065 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,7,5)],[0,1,3,4,6,7],322203648⟩

theorem verified8230_0065 : state8230_0065.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0066 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,3,1)],[0,1,3,4,6,7],321871872⟩

theorem verified8230_0066 : state8230_0066.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0067 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,1,5)],[0,1,3,4,6,7],318603264⟩

theorem verified8230_0067 : state8230_0067.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0068 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,2,5)],[0,1,3,4,6,7],321220608⟩

theorem verified8230_0068 : state8230_0068.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0069 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,6,7)],[0,1,3,4,6,7],327450624⟩

theorem verified8230_0069 : state8230_0069.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0070 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,4,3)],[0,1,3,4,6,7],318885888⟩

theorem verified8230_0070 : state8230_0070.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0071 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,3,7)],[0,1,3,4,6,7],320323584⟩

theorem verified8230_0071 : state8230_0071.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0072 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,7,2)],[0,1,3,4,6,7],321650688⟩

theorem verified8230_0072 : state8230_0072.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0073 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,7,4)],[0,1,3,4,6,7],320360448⟩

theorem verified8230_0073 : state8230_0073.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0074 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,7,1)],[0,1,3,4,6,7],319684608⟩

theorem verified8230_0074 : state8230_0074.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0075 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,3),(5,6,1)],[0,1,3,4,6,7],326504448⟩

theorem verified8230_0075 : state8230_0075.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0076 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,9,7)],[0,1,3,4,6,7],318234624⟩

theorem verified8230_0076 : state8230_0076.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0077 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(5,9,3)],[0,1,3,4,6,7],316981248⟩

theorem verified8230_0077 : state8230_0077.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0078 : PriceSearch.SearchPosition := ⟨4,9,[(2,1,2),(1,0,4),(5,0,8),(7,0,6)],[0,3,4,6],895721472⟩

theorem verified8230_0078 : state8230_0078.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0079 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(5,0,8)],[0,3,4,6,7],686333952⟩

private def saved8230_0079 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0078 verified8230_0078 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0079 : state8230_0079.Tested ledger8230 ranks8230 :=
  saved8230_0079.completes state8230_0079 (by decide +kernel)

def state8230_0080 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(1,0,4),(5,0,9)],[0,3,4,6,7],647135232⟩

theorem verified8230_0080 : state8230_0080.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0081 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(5,0,5)],[0,3,4,6,7],651952128⟩

theorem verified8230_0081 : state8230_0081.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0082 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(5,0,2)],[0,3,4,6,7],648609792⟩

theorem verified8230_0082 : state8230_0082.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0083 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(5,0,1)],[0,3,4,6,7],642711552⟩

theorem verified8230_0083 : state8230_0083.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0084 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(5,0,3)],[0,3,4,6,7],634355712⟩

theorem verified8230_0084 : state8230_0084.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0085 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(5,0,7)],[0,3,4,6,7],639602688⟩

theorem verified8230_0085 : state8230_0085.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0086 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(5,0,4)],[0,3,4,6,7],637181952⟩

theorem verified8230_0086 : state8230_0086.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0087 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,4),(5,0,6)],[0,3,4,6,7],623419392⟩

theorem verified8230_0087 : state8230_0087.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0088 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,1),(3,0,2)],[0,4,5,6,7],655761408⟩

theorem verified8230_0088 : state8230_0088.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0089 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,1),(3,0,3)],[0,4,5,6,7],642514944⟩

theorem verified8230_0089 : state8230_0089.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0090 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(1,0,1),(3,0,9)],[0,4,5,6,7],617693184⟩

theorem verified8230_0090 : state8230_0090.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0091 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,1),(3,0,8)],[0,4,5,6,7],618676224⟩

theorem verified8230_0091 : state8230_0091.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0092 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,2),(1,0,9),(5,0,8)],[0,3,4,6,7],645722112⟩

theorem verified8230_0092 : state8230_0092.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0093 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,2),(1,0,9),(5,0,10)],[0,3,4,6,7],605626368⟩

theorem verified8230_0093 : state8230_0093.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0094 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,6),(5,0,8)],[0,3,4,6,7],645537792⟩

theorem verified8230_0094 : state8230_0094.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0095 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,8),(5,0,8)],[0,3,4,6,7],634847232⟩

theorem verified8230_0095 : state8230_0095.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0096 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,5),(5,0,8)],[0,3,4,6,7],643448832⟩

theorem verified8230_0096 : state8230_0096.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0097 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,7),(5,0,8)],[0,3,4,6,7],639516672⟩

theorem verified8230_0097 : state8230_0097.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0098 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,2),(1,0,3),(5,0,8)],[0,3,4,6,7],648081408⟩

theorem verified8230_0098 : state8230_0098.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0099 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(1,0,9)],[0,3,4,5,6,7],432095232⟩

private def saved8230_0099 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0092 verified8230_0092 (
    PriceSearch.Saved.insert state8230_0093 verified8230_0093 (
    PriceSearch.Saved.empty ledger8230 ranks8230))

theorem verified8230_0099 : state8230_0099.Tested ledger8230 ranks8230 :=
  saved8230_0099.completes state8230_0099 (by decide +kernel)

def state8230_0100 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,1)],[0,3,4,5,6,7],459890688⟩

private def saved8230_0100 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0088 verified8230_0088 (
    PriceSearch.Saved.insert state8230_0089 verified8230_0089 (
    PriceSearch.Saved.insert state8230_0090 verified8230_0090 (
    PriceSearch.Saved.insert state8230_0091 verified8230_0091 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))

theorem verified8230_0100 : state8230_0100.Tested ledger8230 ranks8230 :=
  saved8230_0100.completes state8230_0100 (by decide +kernel)

def state8230_0101 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,4)],[0,3,4,5,6,7],463921152⟩

private def saved8230_0101 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0079 verified8230_0079 (
    PriceSearch.Saved.insert state8230_0080 verified8230_0080 (
    PriceSearch.Saved.insert state8230_0081 verified8230_0081 (
    PriceSearch.Saved.insert state8230_0082 verified8230_0082 (
    PriceSearch.Saved.insert state8230_0083 verified8230_0083 (
    PriceSearch.Saved.insert state8230_0084 verified8230_0084 (
    PriceSearch.Saved.insert state8230_0085 verified8230_0085 (
    PriceSearch.Saved.insert state8230_0086 verified8230_0086 (
    PriceSearch.Saved.insert state8230_0087 verified8230_0087 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))))))))

theorem verified8230_0101 : state8230_0101.Tested ledger8230 ranks8230 :=
  saved8230_0101.completes state8230_0101 (by decide +kernel)

def state8230_0102 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,8)],[0,3,4,5,6,7],432095232⟩

private def saved8230_0102 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0095 verified8230_0095 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0102 : state8230_0102.Tested ledger8230 ranks8230 :=
  saved8230_0102.completes state8230_0102 (by decide +kernel)

def state8230_0103 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,3)],[0,3,4,5,6,7],431628288⟩

private def saved8230_0103 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0098 verified8230_0098 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0103 : state8230_0103.Tested ledger8230 ranks8230 :=
  saved8230_0103.completes state8230_0103 (by decide +kernel)

def state8230_0104 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,6)],[0,3,4,5,6,7],432095232⟩

private def saved8230_0104 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0094 verified8230_0094 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0104 : state8230_0104.Tested ledger8230 ranks8230 :=
  saved8230_0104.completes state8230_0104 (by decide +kernel)

def state8230_0105 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,5)],[0,3,4,5,6,7],424931328⟩

private def saved8230_0105 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0096 verified8230_0096 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0105 : state8230_0105.Tested ledger8230 ranks8230 :=
  saved8230_0105.completes state8230_0105 (by decide +kernel)

def state8230_0106 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,7)],[0,3,4,5,6,7],424931328⟩

private def saved8230_0106 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0097 verified8230_0097 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0106 : state8230_0106.Tested ledger8230 ranks8230 :=
  saved8230_0106.completes state8230_0106 (by decide +kernel)

def state8230_0107 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,0,2)],[0,3,4,5,6,7],411205632⟩

theorem verified8230_0107 : state8230_0107.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0108 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(1,9,4)],[0,3,4,5,6,7],361807872⟩

theorem verified8230_0108 : state8230_0108.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0109 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,7,4)],[0,3,4,5,6,7],356646912⟩

theorem verified8230_0109 : state8230_0109.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0110 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,5,4)],[0,3,4,5,6,7],356646912⟩

theorem verified8230_0110 : state8230_0110.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0111 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,3,4)],[0,3,4,5,6,7],351240192⟩

theorem verified8230_0111 : state8230_0111.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0112 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,2,4)],[0,3,4,5,6,7],356892672⟩

theorem verified8230_0112 : state8230_0112.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0113 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,8,4)],[0,3,4,5,6,7],354066432⟩

theorem verified8230_0113 : state8230_0113.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0114 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,6,4)],[0,3,4,5,6,7],354066432⟩

theorem verified8230_0114 : state8230_0114.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0115 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(1,9,1)],[0,3,4,5,6,7],338700288⟩

theorem verified8230_0115 : state8230_0115.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0116 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,5,1)],[0,3,4,5,6,7],339345408⟩

theorem verified8230_0116 : state8230_0116.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0117 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,7,1)],[0,3,4,5,6,7],339345408⟩

theorem verified8230_0117 : state8230_0117.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0118 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(1,2,9)],[0,3,4,5,6,7],324624384⟩

theorem verified8230_0118 : state8230_0118.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0119 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,1,4)],[0,3,4,5,6,7],335511552⟩

theorem verified8230_0119 : state8230_0119.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0120 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,3,1)],[0,3,4,5,6,7],338264064⟩

theorem verified8230_0120 : state8230_0120.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0121 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,6,1)],[0,3,4,5,6,7],330743808⟩

theorem verified8230_0121 : state8230_0121.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0122 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,8,1)],[0,3,4,5,6,7],330743808⟩

theorem verified8230_0122 : state8230_0122.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0123 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,2,3)],[0,3,4,5,6,7],335069184⟩

theorem verified8230_0123 : state8230_0123.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0124 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(1,9,3)],[0,3,4,5,6,7],318855168⟩

theorem verified8230_0124 : state8230_0124.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0125 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(1,9,6)],[0,3,4,5,6,7],313909248⟩

theorem verified8230_0125 : state8230_0125.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0126 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,2),(1,9,8)],[0,3,4,5,6,7],313909248⟩

theorem verified8230_0126 : state8230_0126.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0127 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,2,1)],[0,3,4,5,6,7],332120064⟩

theorem verified8230_0127 : state8230_0127.Tested ledger8230 ranks8230 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8230_0128 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,2),(1,6,3)],[0,3,4,5,6,7],316919808⟩

theorem verified8230_0128 : state8230_0128.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0129 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,9),(1,0,4),(3,0,2)],[0,4,5,6,7],655429632⟩

theorem verified8230_0129 : state8230_0129.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0130 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,9),(1,0,4),(3,0,10)],[0,4,5,6,7],612615168⟩

theorem verified8230_0130 : state8230_0130.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0131 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,9),(1,0,4),(3,0,8)],[0,4,5,6,7],612139008⟩

theorem verified8230_0131 : state8230_0131.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0132 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,9),(1,0,4),(3,0,6)],[0,4,5,6,7],612139008⟩

theorem verified8230_0132 : state8230_0132.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0133 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,9),(1,0,4),(3,0,3)],[0,4,5,6,7],606486528⟩

theorem verified8230_0133 : state8230_0133.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0134 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,9),(1,0,4),(3,0,1)],[0,4,5,6,7],614688768⟩

theorem verified8230_0134 : state8230_0134.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0135 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,9),(1,0,4),(3,0,7)],[0,4,5,6,7],604674048⟩

theorem verified8230_0135 : state8230_0135.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0136 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,9),(1,0,4),(3,0,9)],[0,4,5,6,7],606117888⟩

theorem verified8230_0136 : state8230_0136.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0137 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,1)],[0,3,4,5,6,7],421890048⟩

theorem verified8230_0137 : state8230_0137.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0138 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,4)],[0,3,4,5,6,7],448806912⟩

private def saved8230_0138 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0129 verified8230_0129 (
    PriceSearch.Saved.insert state8230_0130 verified8230_0130 (
    PriceSearch.Saved.insert state8230_0131 verified8230_0131 (
    PriceSearch.Saved.insert state8230_0132 verified8230_0132 (
    PriceSearch.Saved.insert state8230_0133 verified8230_0133 (
    PriceSearch.Saved.insert state8230_0134 verified8230_0134 (
    PriceSearch.Saved.insert state8230_0135 verified8230_0135 (
    PriceSearch.Saved.insert state8230_0136 verified8230_0136 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))))))

theorem verified8230_0138 : state8230_0138.Tested ledger8230 ranks8230 :=
  saved8230_0138.completes state8230_0138 (by decide +kernel)

def state8230_0139 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,9),(1,0,10)],[0,3,4,5,6,7],405040128⟩

theorem verified8230_0139 : state8230_0139.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0140 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,6)],[0,3,4,5,6,7],404471808⟩

theorem verified8230_0140 : state8230_0140.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0141 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,9)],[0,3,4,5,6,7],408035328⟩

theorem verified8230_0141 : state8230_0141.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0142 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,3)],[0,3,4,5,6,7],405178368⟩

theorem verified8230_0142 : state8230_0142.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0143 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,8)],[0,3,4,5,6,7],404471808⟩

theorem verified8230_0143 : state8230_0143.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0144 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,5)],[0,3,4,5,6,7],397928448⟩

theorem verified8230_0144 : state8230_0144.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0145 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,7)],[0,3,4,5,6,7],397928448⟩

theorem verified8230_0145 : state8230_0145.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0146 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,9),(1,0,2)],[0,3,4,5,6,7],385769472⟩

theorem verified8230_0146 : state8230_0146.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0147 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,4),(1,0,4),(3,0,2)],[0,4,5,6,7],658771968⟩

theorem verified8230_0147 : state8230_0147.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0148 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,4),(1,0,4),(3,0,1)],[0,4,5,6,7],617201664⟩

theorem verified8230_0148 : state8230_0148.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0149 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,4),(1,0,4),(3,0,9)],[0,4,5,6,7],607862784⟩

theorem verified8230_0149 : state8230_0149.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0150 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,4),(1,0,4)],[0,3,4,5,6,7],446840832⟩

private def saved8230_0150 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0147 verified8230_0147 (
    PriceSearch.Saved.insert state8230_0148 verified8230_0148 (
    PriceSearch.Saved.insert state8230_0149 verified8230_0149 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))

theorem verified8230_0150 : state8230_0150.Tested ledger8230 ranks8230 :=
  saved8230_0150.completes state8230_0150 (by decide +kernel)

def state8230_0151 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,4),(1,0,1)],[0,3,4,5,6,7],414695424⟩

theorem verified8230_0151 : state8230_0151.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0152 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,4),(1,0,3)],[0,3,4,5,6,7],405356544⟩

theorem verified8230_0152 : state8230_0152.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0153 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,4),(1,0,9)],[0,3,4,5,6,7],399587328⟩

theorem verified8230_0153 : state8230_0153.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0154 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,4),(1,0,8)],[0,3,4,5,6,7],399458304⟩

theorem verified8230_0154 : state8230_0154.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0155 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,4),(1,0,6)],[0,3,4,5,6,7],399458304⟩

theorem verified8230_0155 : state8230_0155.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0156 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,4),(1,0,5)],[0,3,4,5,6,7],391139328⟩

theorem verified8230_0156 : state8230_0156.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0157 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,4),(1,0,7)],[0,3,4,5,6,7],391139328⟩

theorem verified8230_0157 : state8230_0157.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0158 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,5),(1,0,4),(3,0,2)],[0,4,5,6,7],655982592⟩

theorem verified8230_0158 : state8230_0158.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0159 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,5),(1,0,4),(3,0,6)],[0,4,5,6,7],613515264⟩

theorem verified8230_0159 : state8230_0159.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0160 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,5),(1,0,4),(3,0,9)],[0,4,5,6,7],613367808⟩

theorem verified8230_0160 : state8230_0160.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0161 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,5),(1,0,4),(3,0,8)],[0,4,5,6,7],614006784⟩

theorem verified8230_0161 : state8230_0161.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0162 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,5),(1,0,4),(3,0,3)],[0,4,5,6,7],605405184⟩

theorem verified8230_0162 : state8230_0162.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0163 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,5),(1,0,1)],[0,3,4,5,6,7],419610624⟩

theorem verified8230_0163 : state8230_0163.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0164 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,5),(1,0,4)],[0,3,4,5,6,7],447332352⟩

private def saved8230_0164 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0158 verified8230_0158 (
    PriceSearch.Saved.insert state8230_0159 verified8230_0159 (
    PriceSearch.Saved.insert state8230_0160 verified8230_0160 (
    PriceSearch.Saved.insert state8230_0161 verified8230_0161 (
    PriceSearch.Saved.insert state8230_0162 verified8230_0162 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))))

theorem verified8230_0164 : state8230_0164.Tested ledger8230 ranks8230 :=
  saved8230_0164.completes state8230_0164 (by decide +kernel)

def state8230_0165 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,5),(1,0,6)],[0,3,4,5,6,7],404373504⟩

theorem verified8230_0165 : state8230_0165.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0166 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,5),(1,0,9)],[0,3,4,5,6,7],403734528⟩

theorem verified8230_0166 : state8230_0166.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0167 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,5),(1,0,3)],[0,3,4,5,6,7],403636224⟩

theorem verified8230_0167 : state8230_0167.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0168 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,5),(1,0,5)],[0,3,4,5,6,7],399618048⟩

theorem verified8230_0168 : state8230_0168.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0169 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,5),(1,0,8)],[0,3,4,5,6,7],401670144⟩

theorem verified8230_0169 : state8230_0169.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0170 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,7),(1,0,4),(3,0,2)],[0,4,5,6,7],655982592⟩

theorem verified8230_0170 : state8230_0170.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0171 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,7),(1,0,4),(3,0,9)],[0,4,5,6,7],613367808⟩

theorem verified8230_0171 : state8230_0171.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0172 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,7),(1,0,4),(3,0,8)],[0,4,5,6,7],613515264⟩

theorem verified8230_0172 : state8230_0172.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0173 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,7),(1,0,4),(3,0,6)],[0,4,5,6,7],614006784⟩

theorem verified8230_0173 : state8230_0173.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0174 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,7),(1,0,4)],[0,3,4,5,6,7],447332352⟩

private def saved8230_0174 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0170 verified8230_0170 (
    PriceSearch.Saved.insert state8230_0171 verified8230_0171 (
    PriceSearch.Saved.insert state8230_0172 verified8230_0172 (
    PriceSearch.Saved.insert state8230_0173 verified8230_0173 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))

theorem verified8230_0174 : state8230_0174.Tested ledger8230 ranks8230 :=
  saved8230_0174.completes state8230_0174 (by decide +kernel)

def state8230_0175 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,7),(1,0,1)],[0,3,4,5,6,7],419610624⟩

theorem verified8230_0175 : state8230_0175.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0176 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,7),(1,0,9)],[0,3,4,5,6,7],403734528⟩

theorem verified8230_0176 : state8230_0176.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0177 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,7),(1,0,3)],[0,3,4,5,6,7],403636224⟩

theorem verified8230_0177 : state8230_0177.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0178 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,7),(1,0,6)],[0,3,4,5,6,7],401670144⟩

theorem verified8230_0178 : state8230_0178.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0179 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,7),(1,0,8)],[0,3,4,5,6,7],404373504⟩

theorem verified8230_0179 : state8230_0179.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0180 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,7),(1,0,7)],[0,3,4,5,6,7],399618048⟩

theorem verified8230_0180 : state8230_0180.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0181 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,6),(1,0,4),(3,0,2)],[0,4,5,6,7],648609792⟩

theorem verified8230_0181 : state8230_0181.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0182 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,6),(1,0,4),(3,0,9)],[0,4,5,6,7],605411328⟩

theorem verified8230_0182 : state8230_0182.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0183 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,6),(1,0,4),(3,0,8)],[0,4,5,6,7],604151808⟩

theorem verified8230_0183 : state8230_0183.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0184 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,6),(1,0,4)],[0,3,4,5,6,7],442908672⟩

private def saved8230_0184 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0181 verified8230_0181 (
    PriceSearch.Saved.insert state8230_0182 verified8230_0182 (
    PriceSearch.Saved.insert state8230_0183 verified8230_0183 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))

theorem verified8230_0184 : state8230_0184.Tested ledger8230 ranks8230 :=
  saved8230_0184.completes state8230_0184 (by decide +kernel)

def state8230_0185 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,6),(1,0,1)],[0,3,4,5,6,7],410800128⟩

theorem verified8230_0185 : state8230_0185.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0186 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,6),(1,0,6)],[0,3,4,5,6,7],399618048⟩

theorem verified8230_0186 : state8230_0186.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0187 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,6),(1,0,9)],[0,3,4,5,6,7],397191168⟩

theorem verified8230_0187 : state8230_0187.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0188 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,6),(1,0,5)],[0,3,4,5,6,7],393596928⟩

theorem verified8230_0188 : state8230_0188.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0189 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,6),(1,0,8)],[0,3,4,5,6,7],393412608⟩

theorem verified8230_0189 : state8230_0189.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0190 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,6),(1,0,3)],[0,3,4,5,6,7],394764288⟩

theorem verified8230_0190 : state8230_0190.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0191 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,8),(1,0,4),(3,0,2)],[0,4,5,6,7],648609792⟩

theorem verified8230_0191 : state8230_0191.Tested ledger8230 ranks8230 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8230_0192 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,8),(1,0,4),(3,0,7)],[0,4,5,6,7],600158208⟩

theorem verified8230_0192 : state8230_0192.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0193 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,8),(1,0,4),(3,0,9)],[0,4,5,6,7],605411328⟩

theorem verified8230_0193 : state8230_0193.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0194 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(1,0,4)],[0,3,4,5,6,7],442908672⟩

private def saved8230_0194 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0191 verified8230_0191 (
    PriceSearch.Saved.insert state8230_0192 verified8230_0192 (
    PriceSearch.Saved.insert state8230_0193 verified8230_0193 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))

theorem verified8230_0194 : state8230_0194.Tested ledger8230 ranks8230 :=
  saved8230_0194.completes state8230_0194 (by decide +kernel)

def state8230_0195 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(1,0,1)],[0,3,4,5,6,7],410800128⟩

theorem verified8230_0195 : state8230_0195.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0196 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(1,0,8)],[0,3,4,5,6,7],399618048⟩

theorem verified8230_0196 : state8230_0196.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0197 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,8),(1,0,9)],[0,3,4,5,6,7],397191168⟩

theorem verified8230_0197 : state8230_0197.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0198 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(1,0,6)],[0,3,4,5,6,7],393412608⟩

theorem verified8230_0198 : state8230_0198.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0199 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(1,0,5)],[0,3,4,5,6,7],389603328⟩

theorem verified8230_0199 : state8230_0199.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0200 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,8),(1,0,7)],[0,3,4,5,6,7],393596928⟩

theorem verified8230_0200 : state8230_0200.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0201 : PriceSearch.SearchPosition := ⟨5,9,[(2,1,0),(1,0,4),(5,0,8)],[0,3,4,6,7],651706368⟩

theorem verified8230_0201 : state8230_0201.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0202 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,0),(1,0,4)],[0,3,4,5,6,7],426491904⟩

private def saved8230_0202 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0201 verified8230_0201 (
    PriceSearch.Saved.empty ledger8230 ranks8230)

theorem verified8230_0202 : state8230_0202.Tested ledger8230 ranks8230 :=
  saved8230_0202.completes state8230_0202 (by decide +kernel)

def state8230_0203 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,0),(1,0,1)],[0,3,4,5,6,7],383729664⟩

theorem verified8230_0203 : state8230_0203.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0204 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,0),(1,0,9)],[0,3,4,5,6,7],373284864⟩

theorem verified8230_0204 : state8230_0204.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0205 : PriceSearch.SearchPosition := ⟨6,9,[(2,1,0),(1,0,3)],[0,3,4,5,6,7],378322944⟩

theorem verified8230_0205 : state8230_0205.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0206 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,2)],[0,1,3,4,5,6,7],236961792⟩

private def saved8230_0206 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0099 verified8230_0099 (
    PriceSearch.Saved.insert state8230_0100 verified8230_0100 (
    PriceSearch.Saved.insert state8230_0101 verified8230_0101 (
    PriceSearch.Saved.insert state8230_0102 verified8230_0102 (
    PriceSearch.Saved.insert state8230_0103 verified8230_0103 (
    PriceSearch.Saved.insert state8230_0104 verified8230_0104 (
    PriceSearch.Saved.insert state8230_0105 verified8230_0105 (
    PriceSearch.Saved.insert state8230_0106 verified8230_0106 (
    PriceSearch.Saved.insert state8230_0107 verified8230_0107 (
    PriceSearch.Saved.insert state8230_0108 verified8230_0108 (
    PriceSearch.Saved.insert state8230_0109 verified8230_0109 (
    PriceSearch.Saved.insert state8230_0110 verified8230_0110 (
    PriceSearch.Saved.insert state8230_0111 verified8230_0111 (
    PriceSearch.Saved.insert state8230_0112 verified8230_0112 (
    PriceSearch.Saved.insert state8230_0113 verified8230_0113 (
    PriceSearch.Saved.insert state8230_0114 verified8230_0114 (
    PriceSearch.Saved.insert state8230_0115 verified8230_0115 (
    PriceSearch.Saved.insert state8230_0116 verified8230_0116 (
    PriceSearch.Saved.insert state8230_0117 verified8230_0117 (
    PriceSearch.Saved.insert state8230_0118 verified8230_0118 (
    PriceSearch.Saved.insert state8230_0119 verified8230_0119 (
    PriceSearch.Saved.insert state8230_0120 verified8230_0120 (
    PriceSearch.Saved.insert state8230_0121 verified8230_0121 (
    PriceSearch.Saved.insert state8230_0122 verified8230_0122 (
    PriceSearch.Saved.insert state8230_0123 verified8230_0123 (
    PriceSearch.Saved.insert state8230_0124 verified8230_0124 (
    PriceSearch.Saved.insert state8230_0125 verified8230_0125 (
    PriceSearch.Saved.insert state8230_0126 verified8230_0126 (
    PriceSearch.Saved.insert state8230_0127 verified8230_0127 (
    PriceSearch.Saved.insert state8230_0128 verified8230_0128 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))))))))))))))))))))))))))))

theorem verified8230_0206 : state8230_0206.Tested ledger8230 ranks8230 :=
  saved8230_0206.completes state8230_0206 (by decide +kernel)

def state8230_0207 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,3)],[0,1,3,4,5,6,7],251461632⟩

private def saved8230_0207 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0031 verified8230_0031 (
    PriceSearch.Saved.insert state8230_0032 verified8230_0032 (
    PriceSearch.Saved.insert state8230_0033 verified8230_0033 (
    PriceSearch.Saved.insert state8230_0034 verified8230_0034 (
    PriceSearch.Saved.insert state8230_0035 verified8230_0035 (
    PriceSearch.Saved.insert state8230_0036 verified8230_0036 (
    PriceSearch.Saved.insert state8230_0037 verified8230_0037 (
    PriceSearch.Saved.insert state8230_0038 verified8230_0038 (
    PriceSearch.Saved.insert state8230_0039 verified8230_0039 (
    PriceSearch.Saved.insert state8230_0040 verified8230_0040 (
    PriceSearch.Saved.insert state8230_0041 verified8230_0041 (
    PriceSearch.Saved.insert state8230_0042 verified8230_0042 (
    PriceSearch.Saved.insert state8230_0043 verified8230_0043 (
    PriceSearch.Saved.insert state8230_0044 verified8230_0044 (
    PriceSearch.Saved.insert state8230_0045 verified8230_0045 (
    PriceSearch.Saved.insert state8230_0046 verified8230_0046 (
    PriceSearch.Saved.insert state8230_0047 verified8230_0047 (
    PriceSearch.Saved.insert state8230_0048 verified8230_0048 (
    PriceSearch.Saved.insert state8230_0049 verified8230_0049 (
    PriceSearch.Saved.insert state8230_0050 verified8230_0050 (
    PriceSearch.Saved.insert state8230_0051 verified8230_0051 (
    PriceSearch.Saved.insert state8230_0052 verified8230_0052 (
    PriceSearch.Saved.insert state8230_0053 verified8230_0053 (
    PriceSearch.Saved.insert state8230_0054 verified8230_0054 (
    PriceSearch.Saved.insert state8230_0055 verified8230_0055 (
    PriceSearch.Saved.insert state8230_0056 verified8230_0056 (
    PriceSearch.Saved.insert state8230_0057 verified8230_0057 (
    PriceSearch.Saved.insert state8230_0058 verified8230_0058 (
    PriceSearch.Saved.insert state8230_0059 verified8230_0059 (
    PriceSearch.Saved.insert state8230_0060 verified8230_0060 (
    PriceSearch.Saved.insert state8230_0061 verified8230_0061 (
    PriceSearch.Saved.insert state8230_0062 verified8230_0062 (
    PriceSearch.Saved.insert state8230_0063 verified8230_0063 (
    PriceSearch.Saved.insert state8230_0064 verified8230_0064 (
    PriceSearch.Saved.insert state8230_0065 verified8230_0065 (
    PriceSearch.Saved.insert state8230_0066 verified8230_0066 (
    PriceSearch.Saved.insert state8230_0067 verified8230_0067 (
    PriceSearch.Saved.insert state8230_0068 verified8230_0068 (
    PriceSearch.Saved.insert state8230_0069 verified8230_0069 (
    PriceSearch.Saved.insert state8230_0070 verified8230_0070 (
    PriceSearch.Saved.insert state8230_0071 verified8230_0071 (
    PriceSearch.Saved.insert state8230_0072 verified8230_0072 (
    PriceSearch.Saved.insert state8230_0073 verified8230_0073 (
    PriceSearch.Saved.insert state8230_0074 verified8230_0074 (
    PriceSearch.Saved.insert state8230_0075 verified8230_0075 (
    PriceSearch.Saved.insert state8230_0076 verified8230_0076 (
    PriceSearch.Saved.insert state8230_0077 verified8230_0077 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8230_0207 : state8230_0207.Tested ledger8230 ranks8230 :=
  saved8230_0207.completes state8230_0207 (by decide +kernel)

def state8230_0208 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,7)],[0,1,3,4,5,6,7],214843392⟩

private def saved8230_0208 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0174 verified8230_0174 (
    PriceSearch.Saved.insert state8230_0175 verified8230_0175 (
    PriceSearch.Saved.insert state8230_0176 verified8230_0176 (
    PriceSearch.Saved.insert state8230_0177 verified8230_0177 (
    PriceSearch.Saved.insert state8230_0178 verified8230_0178 (
    PriceSearch.Saved.insert state8230_0179 verified8230_0179 (
    PriceSearch.Saved.insert state8230_0180 verified8230_0180 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))))))

theorem verified8230_0208 : state8230_0208.Tested ledger8230 ranks8230 :=
  saved8230_0208.completes state8230_0208 (by decide +kernel)

def state8230_0209 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,6)],[0,1,3,4,5,6,7],211034112⟩

private def saved8230_0209 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0184 verified8230_0184 (
    PriceSearch.Saved.insert state8230_0185 verified8230_0185 (
    PriceSearch.Saved.insert state8230_0186 verified8230_0186 (
    PriceSearch.Saved.insert state8230_0187 verified8230_0187 (
    PriceSearch.Saved.insert state8230_0188 verified8230_0188 (
    PriceSearch.Saved.insert state8230_0189 verified8230_0189 (
    PriceSearch.Saved.insert state8230_0190 verified8230_0190 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))))))

theorem verified8230_0209 : state8230_0209.Tested ledger8230 ranks8230 :=
  saved8230_0209.completes state8230_0209 (by decide +kernel)

def state8230_0210 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,5)],[0,1,3,4,5,6,7],214843392⟩

private def saved8230_0210 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0163 verified8230_0163 (
    PriceSearch.Saved.insert state8230_0164 verified8230_0164 (
    PriceSearch.Saved.insert state8230_0165 verified8230_0165 (
    PriceSearch.Saved.insert state8230_0166 verified8230_0166 (
    PriceSearch.Saved.insert state8230_0167 verified8230_0167 (
    PriceSearch.Saved.insert state8230_0168 verified8230_0168 (
    PriceSearch.Saved.insert state8230_0169 verified8230_0169 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))))))

theorem verified8230_0210 : state8230_0210.Tested ledger8230 ranks8230 :=
  saved8230_0210.completes state8230_0210 (by decide +kernel)

def state8230_0211 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,8)],[0,1,3,4,5,6,7],211034112⟩

private def saved8230_0211 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0194 verified8230_0194 (
    PriceSearch.Saved.insert state8230_0195 verified8230_0195 (
    PriceSearch.Saved.insert state8230_0196 verified8230_0196 (
    PriceSearch.Saved.insert state8230_0197 verified8230_0197 (
    PriceSearch.Saved.insert state8230_0198 verified8230_0198 (
    PriceSearch.Saved.insert state8230_0199 verified8230_0199 (
    PriceSearch.Saved.insert state8230_0200 verified8230_0200 (
    PriceSearch.Saved.empty ledger8230 ranks8230)))))))

theorem verified8230_0211 : state8230_0211.Tested ledger8230 ranks8230 :=
  saved8230_0211.completes state8230_0211 (by decide +kernel)

def state8230_0212 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,4)],[0,1,3,4,5,6,7],218062848⟩

private def saved8230_0212 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0150 verified8230_0150 (
    PriceSearch.Saved.insert state8230_0151 verified8230_0151 (
    PriceSearch.Saved.insert state8230_0152 verified8230_0152 (
    PriceSearch.Saved.insert state8230_0153 verified8230_0153 (
    PriceSearch.Saved.insert state8230_0154 verified8230_0154 (
    PriceSearch.Saved.insert state8230_0155 verified8230_0155 (
    PriceSearch.Saved.insert state8230_0156 verified8230_0156 (
    PriceSearch.Saved.insert state8230_0157 verified8230_0157 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))))))

theorem verified8230_0212 : state8230_0212.Tested ledger8230 ranks8230 :=
  saved8230_0212.completes state8230_0212 (by decide +kernel)

def state8230_0213 : PriceSearch.SearchPosition := ⟨7,9,[(2,1,0)],[0,1,3,4,5,6,7],191545344⟩

private def saved8230_0213 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0202 verified8230_0202 (
    PriceSearch.Saved.insert state8230_0203 verified8230_0203 (
    PriceSearch.Saved.insert state8230_0204 verified8230_0204 (
    PriceSearch.Saved.insert state8230_0205 verified8230_0205 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))

theorem verified8230_0213 : state8230_0213.Tested ledger8230 ranks8230 :=
  saved8230_0213.completes state8230_0213 (by decide +kernel)

def state8230_0214 : PriceSearch.SearchPosition := ⟨7,10,[(2,1,9)],[0,1,3,4,5,6,7],218284032⟩

private def saved8230_0214 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0137 verified8230_0137 (
    PriceSearch.Saved.insert state8230_0138 verified8230_0138 (
    PriceSearch.Saved.insert state8230_0139 verified8230_0139 (
    PriceSearch.Saved.insert state8230_0140 verified8230_0140 (
    PriceSearch.Saved.insert state8230_0141 verified8230_0141 (
    PriceSearch.Saved.insert state8230_0142 verified8230_0142 (
    PriceSearch.Saved.insert state8230_0143 verified8230_0143 (
    PriceSearch.Saved.insert state8230_0144 verified8230_0144 (
    PriceSearch.Saved.insert state8230_0145 verified8230_0145 (
    PriceSearch.Saved.insert state8230_0146 verified8230_0146 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))))))))

theorem verified8230_0214 : state8230_0214.Tested ledger8230 ranks8230 :=
  saved8230_0214.completes state8230_0214 (by decide +kernel)

def state8230_0215 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,3)],[0,1,3,4,5,6,7],138473472⟩

theorem verified8230_0215 : state8230_0215.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0216 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,3)],[0,1,3,4,5,6,7],142958592⟩

theorem verified8230_0216 : state8230_0216.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0217 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,3)],[0,1,3,4,5,6,7],141361152⟩

theorem verified8230_0217 : state8230_0217.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0218 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,3)],[0,1,3,4,5,6,7],132145152⟩

theorem verified8230_0218 : state8230_0218.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0219 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,2)],[0,1,3,4,5,6,7],138743808⟩

theorem verified8230_0219 : state8230_0219.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0220 : PriceSearch.SearchPosition := ⟨7,9,[(2,5,3)],[0,1,3,4,5,6,7],134479872⟩

theorem verified8230_0220 : state8230_0220.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0221 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,2)],[0,1,3,4,5,6,7],144187392⟩

theorem verified8230_0221 : state8230_0221.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0222 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,2)],[0,1,3,4,5,6,7],137674752⟩

theorem verified8230_0222 : state8230_0222.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0223 : PriceSearch.SearchPosition := ⟨7,9,[(2,7,3)],[0,1,3,4,5,6,7],134479872⟩

theorem verified8230_0223 : state8230_0223.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0224 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,3)],[0,1,3,4,5,6,7],132145152⟩

theorem verified8230_0224 : state8230_0224.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0225 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,2)],[0,1,3,4,5,6,7],131407872⟩

theorem verified8230_0225 : state8230_0225.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0226 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,2)],[0,1,3,4,5,6,7],131407872⟩

theorem verified8230_0226 : state8230_0226.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0227 : PriceSearch.SearchPosition := ⟨7,9,[(2,7,2)],[0,1,3,4,5,6,7],133496832⟩

theorem verified8230_0227 : state8230_0227.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0228 : PriceSearch.SearchPosition := ⟨7,9,[(2,5,2)],[0,1,3,4,5,6,7],133496832⟩

theorem verified8230_0228 : state8230_0228.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0229 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,6)],[0,1,3,4,5,6,7],110358528⟩

theorem verified8230_0229 : state8230_0229.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0230 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,8)],[0,1,3,4,5,6,7],110358528⟩

theorem verified8230_0230 : state8230_0230.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0231 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,5)],[0,1,3,4,5,6,7],105074688⟩

theorem verified8230_0231 : state8230_0231.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0232 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,7)],[0,1,3,4,5,6,7],105074688⟩

theorem verified8230_0232 : state8230_0232.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0233 : PriceSearch.SearchPosition := ⟨7,11,[(2,9,10)],[0,1,3,4,5,6,7],91250688⟩

theorem verified8230_0233 : state8230_0233.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0234 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,9)],[0,1,3,4,5,6,7],113276928⟩

theorem verified8230_0234 : state8230_0234.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0235 : PriceSearch.SearchPosition := ⟨7,9,[(2,0,4)],[0,1,3,4,5,6,7],106758144⟩

theorem verified8230_0235 : state8230_0235.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0236 : PriceSearch.SearchPosition := ⟨7,9,[(2,2,3)],[0,1,3,4,5,6,7],91766784⟩

theorem verified8230_0236 : state8230_0236.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0237 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,9)],[0,1,3,4,5,6,7],93646848⟩

theorem verified8230_0237 : state8230_0237.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0238 : PriceSearch.SearchPosition := ⟨7,10,[(2,5,9)],[0,1,3,4,5,6,7],92110848⟩

theorem verified8230_0238 : state8230_0238.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0239 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,6)],[0,1,3,4,5,6,7],91889664⟩

theorem verified8230_0239 : state8230_0239.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0240 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,9)],[0,1,3,4,5,6,7],92110848⟩

theorem verified8230_0240 : state8230_0240.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0241 : PriceSearch.SearchPosition := ⟨7,9,[(2,5,7)],[0,1,3,4,5,6,7],92479488⟩

theorem verified8230_0241 : state8230_0241.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0242 : PriceSearch.SearchPosition := ⟨7,9,[(2,7,5)],[0,1,3,4,5,6,7],92479488⟩

theorem verified8230_0242 : state8230_0242.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0243 : PriceSearch.SearchPosition := ⟨7,9,[(2,8,6)],[0,1,3,4,5,6,7],92479488⟩

theorem verified8230_0243 : state8230_0243.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0244 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,8)],[0,1,3,4,5,6,7],91889664⟩

theorem verified8230_0244 : state8230_0244.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0245 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,5)],[0,1,3,4,5,6,7],91803648⟩

theorem verified8230_0245 : state8230_0245.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0246 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,7)],[0,1,3,4,5,6,7],91803648⟩

theorem verified8230_0246 : state8230_0246.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0247 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,6)],[0,1,3,4,5,6,7],91619328⟩

theorem verified8230_0247 : state8230_0247.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0248 : PriceSearch.SearchPosition := ⟨7,9,[(2,5,6)],[0,1,3,4,5,6,7],91312128⟩

theorem verified8230_0248 : state8230_0248.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0249 : PriceSearch.SearchPosition := ⟨7,9,[(2,6,8)],[0,1,3,4,5,6,7],92479488⟩

theorem verified8230_0249 : state8230_0249.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0250 : PriceSearch.SearchPosition := ⟨7,9,[(2,4,8)],[0,1,3,4,5,6,7],91619328⟩

theorem verified8230_0250 : state8230_0250.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0251 : PriceSearch.SearchPosition := ⟨7,9,[(2,7,8)],[0,1,3,4,5,6,7],91312128⟩

theorem verified8230_0251 : state8230_0251.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0252 : PriceSearch.SearchPosition := ⟨7,10,[(2,6,9)],[0,1,3,4,5,6,7],90482688⟩

theorem verified8230_0252 : state8230_0252.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0253 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,9)],[0,1,3,4,5,6,7],90482688⟩

theorem verified8230_0253 : state8230_0253.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0254 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,5)],[0,1,3,4,5,6,7],90390528⟩

theorem verified8230_0254 : state8230_0254.Tested ledger8230 ranks8230 :=
  by decide +kernel

def state8230_0255 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,7)],[0,1,3,4,5,6,7],90390528⟩

theorem verified8230_0255 : state8230_0255.Tested ledger8230 ranks8230 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8230_0256 : PriceSearch.SearchPosition := ledger8230.rootPosition

private def saved8230_0256 : PriceSearch.Saved ledger8230 ranks8230 :=
  PriceSearch.Saved.insert state8230_0206 verified8230_0206 (
    PriceSearch.Saved.insert state8230_0207 verified8230_0207 (
    PriceSearch.Saved.insert state8230_0208 verified8230_0208 (
    PriceSearch.Saved.insert state8230_0209 verified8230_0209 (
    PriceSearch.Saved.insert state8230_0210 verified8230_0210 (
    PriceSearch.Saved.insert state8230_0211 verified8230_0211 (
    PriceSearch.Saved.insert state8230_0212 verified8230_0212 (
    PriceSearch.Saved.insert state8230_0213 verified8230_0213 (
    PriceSearch.Saved.insert state8230_0214 verified8230_0214 (
    PriceSearch.Saved.insert state8230_0215 verified8230_0215 (
    PriceSearch.Saved.insert state8230_0216 verified8230_0216 (
    PriceSearch.Saved.insert state8230_0217 verified8230_0217 (
    PriceSearch.Saved.insert state8230_0218 verified8230_0218 (
    PriceSearch.Saved.insert state8230_0219 verified8230_0219 (
    PriceSearch.Saved.insert state8230_0220 verified8230_0220 (
    PriceSearch.Saved.insert state8230_0221 verified8230_0221 (
    PriceSearch.Saved.insert state8230_0222 verified8230_0222 (
    PriceSearch.Saved.insert state8230_0223 verified8230_0223 (
    PriceSearch.Saved.insert state8230_0224 verified8230_0224 (
    PriceSearch.Saved.insert state8230_0225 verified8230_0225 (
    PriceSearch.Saved.insert state8230_0226 verified8230_0226 (
    PriceSearch.Saved.insert state8230_0227 verified8230_0227 (
    PriceSearch.Saved.insert state8230_0228 verified8230_0228 (
    PriceSearch.Saved.insert state8230_0229 verified8230_0229 (
    PriceSearch.Saved.insert state8230_0230 verified8230_0230 (
    PriceSearch.Saved.insert state8230_0231 verified8230_0231 (
    PriceSearch.Saved.insert state8230_0232 verified8230_0232 (
    PriceSearch.Saved.insert state8230_0233 verified8230_0233 (
    PriceSearch.Saved.insert state8230_0234 verified8230_0234 (
    PriceSearch.Saved.insert state8230_0235 verified8230_0235 (
    PriceSearch.Saved.insert state8230_0236 verified8230_0236 (
    PriceSearch.Saved.insert state8230_0237 verified8230_0237 (
    PriceSearch.Saved.insert state8230_0238 verified8230_0238 (
    PriceSearch.Saved.insert state8230_0239 verified8230_0239 (
    PriceSearch.Saved.insert state8230_0240 verified8230_0240 (
    PriceSearch.Saved.insert state8230_0241 verified8230_0241 (
    PriceSearch.Saved.insert state8230_0242 verified8230_0242 (
    PriceSearch.Saved.insert state8230_0243 verified8230_0243 (
    PriceSearch.Saved.insert state8230_0244 verified8230_0244 (
    PriceSearch.Saved.insert state8230_0245 verified8230_0245 (
    PriceSearch.Saved.insert state8230_0246 verified8230_0246 (
    PriceSearch.Saved.insert state8230_0247 verified8230_0247 (
    PriceSearch.Saved.insert state8230_0248 verified8230_0248 (
    PriceSearch.Saved.insert state8230_0249 verified8230_0249 (
    PriceSearch.Saved.insert state8230_0250 verified8230_0250 (
    PriceSearch.Saved.insert state8230_0251 verified8230_0251 (
    PriceSearch.Saved.insert state8230_0252 verified8230_0252 (
    PriceSearch.Saved.insert state8230_0253 verified8230_0253 (
    PriceSearch.Saved.insert state8230_0254 verified8230_0254 (
    PriceSearch.Saved.insert state8230_0255 verified8230_0255 (
    PriceSearch.Saved.empty ledger8230 ranks8230))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8230_0256 : state8230_0256.Tested ledger8230 ranks8230 :=
  saved8230_0256.completes state8230_0256 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8230 : ledger8230.sortedSlot ranks8230 0=true :=
  by decide +kernel

private theorem ordered_1_8230 : ledger8230.sortedSlot ranks8230 1=true :=
  by decide +kernel

private theorem ordered_2_8230 : ledger8230.sortedSlot ranks8230 2=true :=
  by decide +kernel

private theorem ordered_3_8230 : ledger8230.sortedSlot ranks8230 3=true :=
  by decide +kernel

private theorem ordered_4_8230 : ledger8230.sortedSlot ranks8230 4=true :=
  by decide +kernel

private theorem ordered_5_8230 : ledger8230.sortedSlot ranks8230 5=true :=
  by decide +kernel

private theorem ordered_6_8230 : ledger8230.sortedSlot ranks8230 6=true :=
  by decide +kernel

private theorem ordered_7_8230 : ledger8230.sortedSlot ranks8230 7=true :=
  by decide +kernel

private theorem names_0_8230 : ledger8230.coveredSlot ranks8230 0=true :=
  by decide +kernel

private theorem names_1_8230 : ledger8230.coveredSlot ranks8230 1=true :=
  by decide +kernel

private theorem names_2_8230 : ledger8230.coveredSlot ranks8230 2=true :=
  by decide +kernel

private theorem names_3_8230 : ledger8230.coveredSlot ranks8230 3=true :=
  by decide +kernel

private theorem names_4_8230 : ledger8230.coveredSlot ranks8230 4=true :=
  by decide +kernel

private theorem names_5_8230 : ledger8230.coveredSlot ranks8230 5=true :=
  by decide +kernel

private theorem names_6_8230 : ledger8230.coveredSlot ranks8230 6=true :=
  by decide +kernel

private theorem names_7_8230 : ledger8230.coveredSlot ranks8230 7=true :=
  by decide +kernel

private theorem checkedSlots8230 : ledger8230.slotChecks ranks8230=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8230.sortedSlot ranks8230 u && ledger8230.coveredSlot ranks8230 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8230,names_0_8230⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8230,names_1_8230⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8230,names_2_8230⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8230,names_3_8230⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8230,names_4_8230⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8230,names_5_8230⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8230,names_6_8230⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8230,names_7_8230⟩)

private theorem pair0_1_8230 : ledger8230.rawTestPair ranks8230 0 1=true :=
  by decide +kernel

private theorem pair0_2_8230 : ledger8230.rawTestPair ranks8230 0 2=true :=
  by decide +kernel

private theorem pair0_3_8230 : ledger8230.rawTestPair ranks8230 0 3=true :=
  by decide +kernel

private theorem pair0_4_8230 : ledger8230.rawTestPair ranks8230 0 4=true :=
  by decide +kernel

private theorem pair0_5_8230 : ledger8230.rawTestPair ranks8230 0 5=true :=
  by decide +kernel

private theorem pair0_6_8230 : ledger8230.rawTestPair ranks8230 0 6=true :=
  by decide +kernel

private theorem pair0_7_8230 : ledger8230.rawTestPair ranks8230 0 7=true :=
  by decide +kernel

private theorem pairs0_8230 : (List.finRange 8).all (ledger8230.rawTestPair ranks8230 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8230.rawTestPair ranks8230 0)
    (by decide +kernel) pair0_1_8230 pair0_2_8230 pair0_3_8230 pair0_4_8230 pair0_5_8230 pair0_6_8230 pair0_7_8230

private theorem pairs1_8230 : (List.finRange 8).all (ledger8230.rawTestPair ranks8230 1)=true :=
  by decide +kernel

private theorem pairs2_8230 : (List.finRange 8).all (ledger8230.rawTestPair ranks8230 2)=true :=
  by decide +kernel

private theorem pairs3_8230 : (List.finRange 8).all (ledger8230.rawTestPair ranks8230 3)=true :=
  by decide +kernel

private theorem pairs4_8230 : (List.finRange 8).all (ledger8230.rawTestPair ranks8230 4)=true :=
  by decide +kernel

private theorem pairs5_8230 : (List.finRange 8).all (ledger8230.rawTestPair ranks8230 5)=true :=
  by decide +kernel

private theorem pairs6_8230 : (List.finRange 8).all (ledger8230.rawTestPair ranks8230 6)=true :=
  by decide +kernel

private theorem pairs7_8230 : (List.finRange 8).all (ledger8230.rawTestPair ranks8230 7)=true :=
  by decide +kernel

private theorem tail_0_8230 : ledger8230.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8230 : ledger8230.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8230 : ledger8230.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8230 : ledger8230.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8230 : ledger8230.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8230 : ledger8230.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8230 : ledger8230.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8230 : ledger8230.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8230 : ledger8230.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8230 : ledger8230.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8230 : ledger8230.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8230 : ledger8230.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8230 : ledger8230.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8230 : ledger8230.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8230 : ledger8230.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8230 : ledger8230.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8230 : ledger8230.searchHeader ranks8230=true :=
  ledger8230.header_of_parts ranks8230 checkedSlots8230
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8230.rawTestPair ranks8230 u)) pairs0_8230 pairs1_8230 pairs2_8230 pairs3_8230 pairs4_8230 pairs5_8230 pairs6_8230 pairs7_8230)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8230.tailWindow) tail_0_8230 tail_1_8230 tail_2_8230 tail_3_8230 tail_4_8230 tail_5_8230 tail_6_8230 tail_7_8230 tail_8_8230 tail_9_8230 tail_10_8230 tail_11_8230 tail_12_8230 tail_13_8230 tail_14_8230 tail_15_8230)

theorem covered8230 : ledger8230.Certificate :=
  ledger8230.certificate_search ranks8230 checkedHeader8230 Subtrees.verified8230_0256

end Levine.BookPair.PriceChecks
