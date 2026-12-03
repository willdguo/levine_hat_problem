import Levine.BookPairPriceData.Part078
import Levine.BookPairPriceData.Part079
import Levine.BookPairPriceData.Part080
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part078
import Levine.BookPairPriceRankData.Part079
import Levine.BookPairPriceRankData.Part080
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8231_0000 : PriceSearch.SearchPosition := ⟨3,9,[(4,1,5),(1,0,4),(3,0,2),(5,0,8),(7,0,6)],[0,2,6],1125998592⟩

theorem verified8231_0000 : state8231_0000.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0001 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,5),(1,0,4),(3,0,2),(5,0,8)],[0,2,6,7],920788992⟩

private def saved8231_0001 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0000 verified8231_0000 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0001 : state8231_0001.Tested ledger8231 ranks8231 :=
  saved8231_0001.completes state8231_0001 (by decide +kernel)

def state8231_0002 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,5),(1,0,4),(3,0,2),(5,0,5)],[0,2,6,7],873480192⟩

theorem verified8231_0002 : state8231_0002.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0003 : PriceSearch.SearchPosition := ⟨4,10,[(4,1,5),(1,0,4),(3,0,2),(5,0,9)],[0,2,6,7],880054272⟩

theorem verified8231_0003 : state8231_0003.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0004 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,5),(1,0,4),(3,0,2),(5,0,2)],[0,2,6,7],877289472⟩

theorem verified8231_0004 : state8231_0004.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0005 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,5),(1,0,4),(3,0,2),(5,0,6)],[0,2,6,7],879403008⟩

theorem verified8231_0005 : state8231_0005.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0006 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,5),(1,0,4),(3,0,2),(5,0,1)],[0,2,6,7],877903872⟩

theorem verified8231_0006 : state8231_0006.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0007 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,5),(1,0,4),(3,0,2),(5,0,3)],[0,2,6,7],875569152⟩

theorem verified8231_0007 : state8231_0007.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0008 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,5),(1,0,4),(3,0,2),(5,0,7)],[0,2,6,7],876797952⟩

theorem verified8231_0008 : state8231_0008.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0009 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,0,2)],[0,2,5,6,7],717545472⟩

private def saved8231_0009 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0001 verified8231_0001 (
    PriceSearch.Saved.insert state8231_0002 verified8231_0002 (
    PriceSearch.Saved.insert state8231_0003 verified8231_0003 (
    PriceSearch.Saved.insert state8231_0004 verified8231_0004 (
    PriceSearch.Saved.insert state8231_0005 verified8231_0005 (
    PriceSearch.Saved.insert state8231_0006 verified8231_0006 (
    PriceSearch.Saved.insert state8231_0007 verified8231_0007 (
    PriceSearch.Saved.insert state8231_0008 verified8231_0008 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))))))

theorem verified8231_0009 : state8231_0009.Tested ledger8231 ranks8231 :=
  saved8231_0009.completes state8231_0009 (by decide +kernel)

def state8231_0010 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,4),(3,0,9)],[0,2,5,6,7],668577792⟩

theorem verified8231_0010 : state8231_0010.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0011 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,0,7)],[0,2,5,6,7],664854528⟩

theorem verified8231_0011 : state8231_0011.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0012 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,0,1)],[0,2,5,6,7],664608768⟩

theorem verified8231_0012 : state8231_0012.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0013 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,0,4)],[0,2,5,6,7],655613952⟩

theorem verified8231_0013 : state8231_0013.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0014 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,0,5)],[0,2,5,6,7],662028288⟩

theorem verified8231_0014 : state8231_0014.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0015 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,0,8)],[0,2,5,6,7],665100288⟩

theorem verified8231_0015 : state8231_0015.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0016 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,0,3)],[0,2,5,6,7],664854528⟩

theorem verified8231_0016 : state8231_0016.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0017 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,0,6)],[0,2,5,6,7],650330112⟩

theorem verified8231_0017 : state8231_0017.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0018 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,4),(3,9,2)],[0,2,5,6,7],618196992⟩

theorem verified8231_0018 : state8231_0018.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0019 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,8,2)],[0,2,5,6,7],604495872⟩

theorem verified8231_0019 : state8231_0019.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0020 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,5,2)],[0,2,5,6,7],613220352⟩

theorem verified8231_0020 : state8231_0020.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0021 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,4),(3,6,2)],[0,2,5,6,7],617521152⟩

theorem verified8231_0021 : state8231_0021.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0022 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,6),(6,1,7)],[0,2,3,5,7],651952128⟩

theorem verified8231_0022 : state8231_0022.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0023 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,6),(6,1,9)],[0,2,3,5,7],586850304⟩

theorem verified8231_0023 : state8231_0023.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0024 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,6),(6,1,5)],[0,2,3,5,7],597946368⟩

theorem verified8231_0024 : state8231_0024.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0025 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,6),(6,1,0)],[0,2,3,5,7],583532544⟩

theorem verified8231_0025 : state8231_0025.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0026 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,1),(5,0,8)],[0,2,3,6,7],653242368⟩

theorem verified8231_0026 : state8231_0026.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0027 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,1),(5,0,5)],[0,2,3,6,7],618676224⟩

theorem verified8231_0027 : state8231_0027.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0028 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,9),(6,1,7)],[0,2,3,5,7],662611968⟩

theorem verified8231_0028 : state8231_0028.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0029 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,9),(6,1,9)],[0,2,3,5,7],596189184⟩

theorem verified8231_0029 : state8231_0029.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0030 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,9),(6,1,2)],[0,2,3,5,7],596066304⟩

theorem verified8231_0030 : state8231_0030.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0031 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,9),(6,1,8)],[0,2,3,5,7],592625664⟩

theorem verified8231_0031 : state8231_0031.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0032 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,9),(6,1,5)],[0,2,3,5,7],609067008⟩

theorem verified8231_0032 : state8231_0032.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0033 : PriceSearch.SearchPosition := ⟨5,11,[(4,1,5),(1,0,9),(6,1,10)],[0,2,3,5,7],599937024⟩

theorem verified8231_0033 : state8231_0033.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0034 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,9),(6,1,6)],[0,2,3,5,7],594960384⟩

theorem verified8231_0034 : state8231_0034.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0035 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,9),(6,1,0)],[0,2,3,5,7],596557824⟩

theorem verified8231_0035 : state8231_0035.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0036 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,9),(6,1,4)],[0,2,3,5,7],598401024⟩

theorem verified8231_0036 : state8231_0036.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0037 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,3),(5,0,8)],[0,2,3,6,7],649187328⟩

theorem verified8231_0037 : state8231_0037.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0038 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,2),(5,0,8)],[0,2,3,6,7],652836864⟩

theorem verified8231_0038 : state8231_0038.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0039 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,2),(5,0,9)],[0,2,3,6,7],600981504⟩

theorem verified8231_0039 : state8231_0039.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0040 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,7),(5,0,8)],[0,2,3,6,7],651214848⟩

theorem verified8231_0040 : state8231_0040.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0041 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,5),(1,0,7),(5,0,9)],[0,2,3,6,7],599138304⟩

theorem verified8231_0041 : state8231_0041.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0042 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,5),(1,0,5),(5,0,8)],[0,2,3,6,7],647184384⟩

theorem verified8231_0042 : state8231_0042.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0043 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,0,9)],[0,2,3,5,6,7],440690688⟩

private def saved8231_0043 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0028 verified8231_0028 (
    PriceSearch.Saved.insert state8231_0029 verified8231_0029 (
    PriceSearch.Saved.insert state8231_0030 verified8231_0030 (
    PriceSearch.Saved.insert state8231_0031 verified8231_0031 (
    PriceSearch.Saved.insert state8231_0032 verified8231_0032 (
    PriceSearch.Saved.insert state8231_0033 verified8231_0033 (
    PriceSearch.Saved.insert state8231_0034 verified8231_0034 (
    PriceSearch.Saved.insert state8231_0035 verified8231_0035 (
    PriceSearch.Saved.insert state8231_0036 verified8231_0036 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))

theorem verified8231_0043 : state8231_0043.Tested ledger8231 ranks8231 :=
  saved8231_0043.completes state8231_0043 (by decide +kernel)

def state8231_0044 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,0,6)],[0,2,3,5,6,7],440254464⟩

private def saved8231_0044 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0022 verified8231_0022 (
    PriceSearch.Saved.insert state8231_0023 verified8231_0023 (
    PriceSearch.Saved.insert state8231_0024 verified8231_0024 (
    PriceSearch.Saved.insert state8231_0025 verified8231_0025 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))

theorem verified8231_0044 : state8231_0044.Tested ledger8231 ranks8231 :=
  saved8231_0044.completes state8231_0044 (by decide +kernel)

def state8231_0045 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,0,4)],[0,2,3,5,6,7],488742912⟩

private def saved8231_0045 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0009 verified8231_0009 (
    PriceSearch.Saved.insert state8231_0010 verified8231_0010 (
    PriceSearch.Saved.insert state8231_0011 verified8231_0011 (
    PriceSearch.Saved.insert state8231_0012 verified8231_0012 (
    PriceSearch.Saved.insert state8231_0013 verified8231_0013 (
    PriceSearch.Saved.insert state8231_0014 verified8231_0014 (
    PriceSearch.Saved.insert state8231_0015 verified8231_0015 (
    PriceSearch.Saved.insert state8231_0016 verified8231_0016 (
    PriceSearch.Saved.insert state8231_0017 verified8231_0017 (
    PriceSearch.Saved.insert state8231_0018 verified8231_0018 (
    PriceSearch.Saved.insert state8231_0019 verified8231_0019 (
    PriceSearch.Saved.insert state8231_0020 verified8231_0020 (
    PriceSearch.Saved.insert state8231_0021 verified8231_0021 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))))))

theorem verified8231_0045 : state8231_0045.Tested ledger8231 ranks8231 :=
  saved8231_0045.completes state8231_0045 (by decide +kernel)

def state8231_0046 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,0,3)],[0,2,3,5,6,7],434577408⟩

private def saved8231_0046 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0037 verified8231_0037 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0046 : state8231_0046.Tested ledger8231 ranks8231 :=
  saved8231_0046.completes state8231_0046 (by decide +kernel)

def state8231_0047 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,0,5)],[0,2,3,5,6,7],434601984⟩

private def saved8231_0047 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0042 verified8231_0042 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0047 : state8231_0047.Tested ledger8231 ranks8231 :=
  saved8231_0047.completes state8231_0047 (by decide +kernel)

def state8231_0048 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,0,2)],[0,2,3,5,6,7],434601984⟩

private def saved8231_0048 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0038 verified8231_0038 (
    PriceSearch.Saved.insert state8231_0039 verified8231_0039 (
    PriceSearch.Saved.empty ledger8231 ranks8231))

theorem verified8231_0048 : state8231_0048.Tested ledger8231 ranks8231 :=
  saved8231_0048.completes state8231_0048 (by decide +kernel)

def state8231_0049 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,0,7)],[0,2,3,5,6,7],437219328⟩

private def saved8231_0049 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0040 verified8231_0040 (
    PriceSearch.Saved.insert state8231_0041 verified8231_0041 (
    PriceSearch.Saved.empty ledger8231 ranks8231))

theorem verified8231_0049 : state8231_0049.Tested ledger8231 ranks8231 :=
  saved8231_0049.completes state8231_0049 (by decide +kernel)

def state8231_0050 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,0,1)],[0,2,3,5,6,7],436076544⟩

private def saved8231_0050 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0026 verified8231_0026 (
    PriceSearch.Saved.insert state8231_0027 verified8231_0027 (
    PriceSearch.Saved.empty ledger8231 ranks8231))

theorem verified8231_0050 : state8231_0050.Tested ledger8231 ranks8231 :=
  saved8231_0050.completes state8231_0050 (by decide +kernel)

def state8231_0051 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,0,8)],[0,2,3,5,6,7],420667392⟩

theorem verified8231_0051 : state8231_0051.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0052 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,9,4)],[0,2,3,5,6,7],387551232⟩

theorem verified8231_0052 : state8231_0052.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0053 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,8,4)],[0,2,3,5,6,7],385032192⟩

theorem verified8231_0053 : state8231_0053.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0054 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,5,4)],[0,2,3,5,6,7],384540672⟩

theorem verified8231_0054 : state8231_0054.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0055 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,6,4)],[0,2,3,5,6,7],372867072⟩

theorem verified8231_0055 : state8231_0055.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0056 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,2,4)],[0,2,3,5,6,7],381468672⟩

theorem verified8231_0056 : state8231_0056.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0057 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,7,4)],[0,2,3,5,6,7],380116992⟩

theorem verified8231_0057 : state8231_0057.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0058 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,1,4)],[0,2,3,5,6,7],373604352⟩

theorem verified8231_0058 : state8231_0058.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0059 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,3,4)],[0,2,3,5,6,7],374587392⟩

theorem verified8231_0059 : state8231_0059.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0060 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,8,9)],[0,2,3,5,6,7],334823424⟩

theorem verified8231_0060 : state8231_0060.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0061 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,8,7)],[0,2,3,5,6,7],331137024⟩

theorem verified8231_0061 : state8231_0061.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0062 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,8,2)],[0,2,3,5,6,7],328679424⟩

theorem verified8231_0062 : state8231_0062.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0063 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,8,3)],[0,2,3,5,6,7],335314944⟩

theorem verified8231_0063 : state8231_0063.Tested ledger8231 ranks8231 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8231_0064 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,8,5)],[0,2,3,5,6,7],330399744⟩

theorem verified8231_0064 : state8231_0064.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0065 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,5,7)],[0,2,3,5,6,7],328187904⟩

theorem verified8231_0065 : state8231_0065.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0066 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,8,1)],[0,2,3,5,6,7],328433664⟩

theorem verified8231_0066 : state8231_0066.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0067 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,6,9)],[0,2,3,5,6,7],316305408⟩

theorem verified8231_0067 : state8231_0067.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0068 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,6,3)],[0,2,3,5,6,7],318148608⟩

theorem verified8231_0068 : state8231_0068.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0069 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,8,6)],[0,2,3,5,6,7],334086144⟩

theorem verified8231_0069 : state8231_0069.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0070 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,5,3)],[0,2,3,5,6,7],319586304⟩

theorem verified8231_0070 : state8231_0070.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0071 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,9,3)],[0,2,3,5,6,7],324132864⟩

theorem verified8231_0071 : state8231_0071.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0072 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,5),(1,9,10)],[0,2,3,5,6,7],322157568⟩

theorem verified8231_0072 : state8231_0072.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0073 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,9,1)],[0,2,3,5,6,7],322756608⟩

theorem verified8231_0073 : state8231_0073.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0074 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,7,9)],[0,2,3,5,6,7],321927168⟩

theorem verified8231_0074 : state8231_0074.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0075 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,9,2)],[0,2,3,5,6,7],318971904⟩

theorem verified8231_0075 : state8231_0075.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0076 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,2,9)],[0,2,3,5,6,7],323493888⟩

theorem verified8231_0076 : state8231_0076.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0077 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,5,9)],[0,2,3,5,6,7],325853184⟩

theorem verified8231_0077 : state8231_0077.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0078 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,9,7)],[0,2,3,5,6,7],322043904⟩

theorem verified8231_0078 : state8231_0078.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0079 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,9,5)],[0,2,3,5,6,7],318332928⟩

theorem verified8231_0079 : state8231_0079.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0080 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,1,9)],[0,2,3,5,6,7],320937984⟩

theorem verified8231_0080 : state8231_0080.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0081 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,7,3)],[0,2,3,5,6,7],317657088⟩

theorem verified8231_0081 : state8231_0081.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0082 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,5,2)],[0,2,3,5,6,7],320815104⟩

theorem verified8231_0082 : state8231_0082.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0083 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,7,5)],[0,2,3,5,6,7],321306624⟩

theorem verified8231_0083 : state8231_0083.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0084 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,7,2)],[0,2,3,5,6,7],318603264⟩

theorem verified8231_0084 : state8231_0084.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0085 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,3,9)],[0,2,3,5,6,7],319623168⟩

theorem verified8231_0085 : state8231_0085.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0086 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,2,3)],[0,2,3,5,6,7],325337088⟩

theorem verified8231_0086 : state8231_0086.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0087 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,5),(1,9,6)],[0,2,3,5,6,7],326590464⟩

theorem verified8231_0087 : state8231_0087.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0088 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,2,7)],[0,2,3,5,6,7],322695168⟩

theorem verified8231_0088 : state8231_0088.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0089 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,5,1)],[0,2,3,5,6,7],322240512⟩

theorem verified8231_0089 : state8231_0089.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0090 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,5),(1,3,2)],[0,2,3,5,6,7],316637184⟩

theorem verified8231_0090 : state8231_0090.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0091 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,3),(1,0,4),(3,0,2),(5,0,8)],[0,2,6,7],897933312⟩

theorem verified8231_0091 : state8231_0091.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0092 : PriceSearch.SearchPosition := ⟨4,9,[(4,1,3),(1,0,4),(3,0,2),(5,0,6)],[0,2,6,7],859926528⟩

theorem verified8231_0092 : state8231_0092.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0093 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,4),(3,0,2)],[0,2,5,6,7],689160192⟩

private def saved8231_0093 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0091 verified8231_0091 (
    PriceSearch.Saved.insert state8231_0092 verified8231_0092 (
    PriceSearch.Saved.empty ledger8231 ranks8231))

theorem verified8231_0093 : state8231_0093.Tested ledger8231 ranks8231 :=
  saved8231_0093.completes state8231_0093 (by decide +kernel)

def state8231_0094 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,3),(1,0,4),(3,0,9)],[0,2,5,6,7],653217792⟩

theorem verified8231_0094 : state8231_0094.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0095 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,4),(3,0,8)],[0,2,5,6,7],657727488⟩

theorem verified8231_0095 : state8231_0095.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0096 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,4),(3,0,4)],[0,2,5,6,7],639356928⟩

theorem verified8231_0096 : state8231_0096.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0097 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,4),(3,0,3)],[0,2,5,6,7],652419072⟩

theorem verified8231_0097 : state8231_0097.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0098 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,4),(3,0,7)],[0,2,5,6,7],645746688⟩

theorem verified8231_0098 : state8231_0098.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0099 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,4),(3,0,1)],[0,2,5,6,7],649592832⟩

theorem verified8231_0099 : state8231_0099.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0100 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,4),(3,0,5)],[0,2,5,6,7],643596288⟩

theorem verified8231_0100 : state8231_0100.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0101 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,4),(3,0,6)],[0,2,5,6,7],629686272⟩

theorem verified8231_0101 : state8231_0101.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0102 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,6),(6,1,7)],[0,2,3,5,7],620470272⟩

theorem verified8231_0102 : state8231_0102.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0103 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,1),(5,0,8)],[0,2,3,6,7],643350528⟩

theorem verified8231_0103 : state8231_0103.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0104 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,3),(1,0,9),(5,0,8)],[0,2,3,6,7],648486912⟩

theorem verified8231_0104 : state8231_0104.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0105 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,3),(1,0,9),(5,0,2)],[0,2,3,6,7],617816064⟩

theorem verified8231_0105 : state8231_0105.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0106 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,3),(5,0,8)],[0,2,3,6,7],639025152⟩

theorem verified8231_0106 : state8231_0106.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0107 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,2),(5,0,8)],[0,2,3,6,7],650575872⟩

theorem verified8231_0107 : state8231_0107.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0108 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,7),(5,0,8)],[0,2,3,6,7],642711552⟩

theorem verified8231_0108 : state8231_0108.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0109 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,3),(1,0,5),(5,0,8)],[0,2,3,6,7],645292032⟩

theorem verified8231_0109 : state8231_0109.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0110 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,0,9)],[0,2,3,5,6,7],436604928⟩

private def saved8231_0110 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0104 verified8231_0104 (
    PriceSearch.Saved.insert state8231_0105 verified8231_0105 (
    PriceSearch.Saved.empty ledger8231 ranks8231))

theorem verified8231_0110 : state8231_0110.Tested ledger8231 ranks8231 :=
  saved8231_0110.completes state8231_0110 (by decide +kernel)

def state8231_0111 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,0,4)],[0,2,3,5,6,7],469082112⟩

private def saved8231_0111 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0093 verified8231_0093 (
    PriceSearch.Saved.insert state8231_0094 verified8231_0094 (
    PriceSearch.Saved.insert state8231_0095 verified8231_0095 (
    PriceSearch.Saved.insert state8231_0096 verified8231_0096 (
    PriceSearch.Saved.insert state8231_0097 verified8231_0097 (
    PriceSearch.Saved.insert state8231_0098 verified8231_0098 (
    PriceSearch.Saved.insert state8231_0099 verified8231_0099 (
    PriceSearch.Saved.insert state8231_0100 verified8231_0100 (
    PriceSearch.Saved.insert state8231_0101 verified8231_0101 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))

theorem verified8231_0111 : state8231_0111.Tested ledger8231 ranks8231 :=
  saved8231_0111.completes state8231_0111 (by decide +kernel)

def state8231_0112 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,0,2)],[0,2,3,5,6,7],436568064⟩

private def saved8231_0112 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0107 verified8231_0107 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0112 : state8231_0112.Tested ledger8231 ranks8231 :=
  saved8231_0112.completes state8231_0112 (by decide +kernel)

def state8231_0113 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,0,1)],[0,2,3,5,6,7],436322304⟩

private def saved8231_0113 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0103 verified8231_0103 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0113 : state8231_0113.Tested ledger8231 ranks8231 :=
  saved8231_0113.completes state8231_0113 (by decide +kernel)

def state8231_0114 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,0,6)],[0,2,3,5,6,7],446644224⟩

private def saved8231_0114 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0102 verified8231_0102 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0114 : state8231_0114.Tested ledger8231 ranks8231 :=
  saved8231_0114.completes state8231_0114 (by decide +kernel)

def state8231_0115 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,0,5)],[0,2,3,5,6,7],425852928⟩

private def saved8231_0115 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0109 verified8231_0109 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0115 : state8231_0115.Tested ledger8231 ranks8231 :=
  saved8231_0115.completes state8231_0115 (by decide +kernel)

def state8231_0116 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,0,3)],[0,2,3,5,6,7],435621888⟩

private def saved8231_0116 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0106 verified8231_0106 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0116 : state8231_0116.Tested ledger8231 ranks8231 :=
  saved8231_0116.completes state8231_0116 (by decide +kernel)

def state8231_0117 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,0,7)],[0,2,3,5,6,7],428371968⟩

private def saved8231_0117 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0108 verified8231_0108 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0117 : state8231_0117.Tested ledger8231 ranks8231 :=
  saved8231_0117.completes state8231_0117 (by decide +kernel)

def state8231_0118 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,0,8)],[0,2,3,5,6,7],413786112⟩

theorem verified8231_0118 : state8231_0118.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0119 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,9,4)],[0,2,3,5,6,7],367644672⟩

theorem verified8231_0119 : state8231_0119.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0120 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,7,4)],[0,2,3,5,6,7],359841792⟩

theorem verified8231_0120 : state8231_0120.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0121 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,2,4)],[0,2,3,5,6,7],358735872⟩

theorem verified8231_0121 : state8231_0121.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0122 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,8,4)],[0,2,3,5,6,7],369917952⟩

theorem verified8231_0122 : state8231_0122.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0123 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,5,4)],[0,2,3,5,6,7],364019712⟩

theorem verified8231_0123 : state8231_0123.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0124 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,6,4)],[0,2,3,5,6,7],340426752⟩

theorem verified8231_0124 : state8231_0124.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0125 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,3,4)],[0,2,3,5,6,7],355295232⟩

theorem verified8231_0125 : state8231_0125.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0126 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,1,4)],[0,2,3,5,6,7],350748672⟩

theorem verified8231_0126 : state8231_0126.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0127 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,8,9)],[0,2,3,5,6,7],331014144⟩

theorem verified8231_0127 : state8231_0127.Tested ledger8231 ranks8231 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8231_0128 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,9,6)],[0,2,3,5,6,7],332488704⟩

theorem verified8231_0128 : state8231_0128.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0129 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,3),(1,9,10)],[0,2,3,5,6,7],317288448⟩

theorem verified8231_0129 : state8231_0129.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0130 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,8,3)],[0,2,3,5,6,7],329170944⟩

theorem verified8231_0130 : state8231_0130.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0131 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,8,6)],[0,2,3,5,6,7],342933504⟩

theorem verified8231_0131 : state8231_0131.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0132 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,5,6)],[0,2,3,5,6,7],331628544⟩

theorem verified8231_0132 : state8231_0132.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0133 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,7,6)],[0,2,3,5,6,7],332857344⟩

theorem verified8231_0133 : state8231_0133.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0134 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,8,5)],[0,2,3,5,6,7],328925184⟩

theorem verified8231_0134 : state8231_0134.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0135 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,9,3)],[0,2,3,5,6,7],318234624⟩

theorem verified8231_0135 : state8231_0135.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0136 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,5,9)],[0,2,3,5,6,7],319592448⟩

theorem verified8231_0136 : state8231_0136.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0137 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,9,7)],[0,2,3,5,6,7],317128704⟩

theorem verified8231_0137 : state8231_0137.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0138 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,9,1)],[0,2,3,5,6,7],319684608⟩

theorem verified8231_0138 : state8231_0138.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0139 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,8,2)],[0,2,3,5,6,7],331628544⟩

theorem verified8231_0139 : state8231_0139.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0140 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,7,9)],[0,2,3,5,6,7],317349888⟩

theorem verified8231_0140 : state8231_0140.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0141 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,9,2)],[0,2,3,5,6,7],319463424⟩

theorem verified8231_0141 : state8231_0141.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0142 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,3),(1,3,9)],[0,2,3,5,6,7],316274688⟩

theorem verified8231_0142 : state8231_0142.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0143 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,5,3)],[0,2,3,5,6,7],324722688⟩

theorem verified8231_0143 : state8231_0143.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0144 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,3),(1,8,7)],[0,2,3,5,6,7],327204864⟩

theorem verified8231_0144 : state8231_0144.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0145 : PriceSearch.SearchPosition := ⟨4,10,[(4,1,9),(6,1,7),(1,0,4),(2,1,3)],[0,3,5,7],865241088⟩

theorem verified8231_0145 : state8231_0145.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0146 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,9),(6,1,7),(1,0,4)],[0,2,3,5,7],665812992⟩

private def saved8231_0146 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0145 verified8231_0145 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0146 : state8231_0146.Tested ledger8231 ranks8231 :=
  saved8231_0146.completes state8231_0146 (by decide +kernel)

def state8231_0147 : PriceSearch.SearchPosition := ⟨5,11,[(4,1,9),(6,1,7),(1,0,10)],[0,2,3,5,7],615948288⟩

theorem verified8231_0147 : state8231_0147.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0148 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,9),(6,1,7),(1,0,9)],[0,2,3,5,7],613761024⟩

theorem verified8231_0148 : state8231_0148.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0149 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,9),(6,1,7),(1,0,1)],[0,2,3,5,7],612384768⟩

theorem verified8231_0149 : state8231_0149.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0150 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,9),(6,1,7),(1,0,2)],[0,2,3,5,7],613761024⟩

theorem verified8231_0150 : state8231_0150.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0151 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,9),(6,1,7),(1,0,7)],[0,2,3,5,7],613552128⟩

theorem verified8231_0151 : state8231_0151.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0152 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,9),(6,1,7),(1,0,6)],[0,2,3,5,7],606547968⟩

theorem verified8231_0152 : state8231_0152.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0153 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,9),(6,1,7),(1,0,3)],[0,2,3,5,7],610449408⟩

theorem verified8231_0153 : state8231_0153.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0154 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,9),(6,1,7),(1,0,5)],[0,2,3,5,7],610695168⟩

theorem verified8231_0154 : state8231_0154.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0155 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,7)],[0,1,2,3,5,7],441556992⟩

private def saved8231_0155 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0146 verified8231_0146 (
    PriceSearch.Saved.insert state8231_0147 verified8231_0147 (
    PriceSearch.Saved.insert state8231_0148 verified8231_0148 (
    PriceSearch.Saved.insert state8231_0149 verified8231_0149 (
    PriceSearch.Saved.insert state8231_0150 verified8231_0150 (
    PriceSearch.Saved.insert state8231_0151 verified8231_0151 (
    PriceSearch.Saved.insert state8231_0152 verified8231_0152 (
    PriceSearch.Saved.insert state8231_0153 verified8231_0153 (
    PriceSearch.Saved.insert state8231_0154 verified8231_0154 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))

theorem verified8231_0155 : state8231_0155.Tested ledger8231 ranks8231 :=
  saved8231_0155.completes state8231_0155 (by decide +kernel)

def state8231_0156 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,5)],[0,1,2,3,5,7],398475264⟩

theorem verified8231_0156 : state8231_0156.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0157 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,9),(6,1,10)],[0,1,2,3,5,7],387170304⟩

theorem verified8231_0157 : state8231_0157.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0158 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,9)],[0,1,2,3,5,7],384780288⟩

theorem verified8231_0158 : state8231_0158.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0159 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,6)],[0,1,2,3,5,7],381585408⟩

theorem verified8231_0159 : state8231_0159.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0160 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,2)],[0,1,2,3,5,7],381585408⟩

theorem verified8231_0160 : state8231_0160.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0161 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,4)],[0,1,2,3,5,7],381585408⟩

theorem verified8231_0161 : state8231_0161.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0162 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,8)],[0,1,2,3,5,7],381585408⟩

theorem verified8231_0162 : state8231_0162.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0163 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,0)],[0,1,2,3,5,7],381640704⟩

theorem verified8231_0163 : state8231_0163.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0164 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,1,3)],[0,1,2,3,5,7],355074048⟩

theorem verified8231_0164 : state8231_0164.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0165 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,9),(6,10,7)],[0,1,2,3,5,7],342709248⟩

theorem verified8231_0165 : state8231_0165.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0166 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,3,7)],[0,1,2,3,5,7],339492864⟩

theorem verified8231_0166 : state8231_0166.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0167 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,9,7)],[0,1,2,3,5,7],342048768⟩

theorem verified8231_0167 : state8231_0167.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0168 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,4,7)],[0,1,2,3,5,7],337563648⟩

theorem verified8231_0168 : state8231_0168.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0169 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,8,7)],[0,1,2,3,5,7],337563648⟩

theorem verified8231_0169 : state8231_0169.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0170 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,5,7)],[0,1,2,3,5,7],335081472⟩

theorem verified8231_0170 : state8231_0170.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0171 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,2,7)],[0,1,2,3,5,7],337563648⟩

theorem verified8231_0171 : state8231_0171.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0172 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,6,7)],[0,1,2,3,5,7],337563648⟩

theorem verified8231_0172 : state8231_0172.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0173 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,0,7)],[0,1,2,3,5,7],331849728⟩

theorem verified8231_0173 : state8231_0173.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0174 : PriceSearch.SearchPosition := ⟨6,11,[(4,1,9),(6,3,10)],[0,1,2,3,5,7],299679744⟩

theorem verified8231_0174 : state8231_0174.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0175 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,3,5)],[0,1,2,3,5,7],306929664⟩

theorem verified8231_0175 : state8231_0175.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0176 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,3,2)],[0,1,2,3,5,7],296116224⟩

theorem verified8231_0176 : state8231_0176.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0177 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,9),(6,3,4)],[0,1,2,3,5,7],296116224⟩

theorem verified8231_0177 : state8231_0177.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0178 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,7),(6,1,7),(1,0,4)],[0,2,3,5,7],657702912⟩

theorem verified8231_0178 : state8231_0178.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0179 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,7),(6,1,7),(1,0,9)],[0,2,3,5,7],612200448⟩

theorem verified8231_0179 : state8231_0179.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0180 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,7),(6,1,7),(1,0,1)],[0,2,3,5,7],608698368⟩

theorem verified8231_0180 : state8231_0180.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0181 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,7),(6,1,7),(1,0,3)],[0,2,3,5,7],608882688⟩

theorem verified8231_0181 : state8231_0181.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0182 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,1,7)],[0,1,2,3,5,7],433324032⟩

private def saved8231_0182 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0178 verified8231_0178 (
    PriceSearch.Saved.insert state8231_0179 verified8231_0179 (
    PriceSearch.Saved.insert state8231_0180 verified8231_0180 (
    PriceSearch.Saved.insert state8231_0181 verified8231_0181 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))

theorem verified8231_0182 : state8231_0182.Tested ledger8231 ranks8231 :=
  saved8231_0182.completes state8231_0182 (by decide +kernel)

def state8231_0183 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,1,5)],[0,1,2,3,5,7],400195584⟩

theorem verified8231_0183 : state8231_0183.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0184 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,7),(6,1,9)],[0,1,2,3,5,7],382746624⟩

theorem verified8231_0184 : state8231_0184.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0185 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,1,6)],[0,1,2,3,5,7],377831424⟩

theorem verified8231_0185 : state8231_0185.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0186 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,1,2)],[0,1,2,3,5,7],377831424⟩

theorem verified8231_0186 : state8231_0186.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0187 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,1,4)],[0,1,2,3,5,7],377831424⟩

theorem verified8231_0187 : state8231_0187.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0188 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,1,0)],[0,1,2,3,5,7],377831424⟩

theorem verified8231_0188 : state8231_0188.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0189 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,1,8)],[0,1,2,3,5,7],377831424⟩

theorem verified8231_0189 : state8231_0189.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0190 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,7),(6,9,7)],[0,1,2,3,5,7],343001088⟩

theorem verified8231_0190 : state8231_0190.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0191 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,3,7)],[0,1,2,3,5,7],337772544⟩

theorem verified8231_0191 : state8231_0191.Tested ledger8231 ranks8231 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8231_0192 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,4,7)],[0,1,2,3,5,7],337625088⟩

theorem verified8231_0192 : state8231_0192.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0193 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,8,7)],[0,1,2,3,5,7],337625088⟩

theorem verified8231_0193 : state8231_0193.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0194 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,2,7)],[0,1,2,3,5,7],337625088⟩

theorem verified8231_0194 : state8231_0194.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0195 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,6,7)],[0,1,2,3,5,7],337625088⟩

theorem verified8231_0195 : state8231_0195.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0196 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,7),(6,0,7)],[0,1,2,3,5,7],332156928⟩

theorem verified8231_0196 : state8231_0196.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0197 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,2),(1,0,4),(6,1,7)],[0,2,3,5,7],661512192⟩

theorem verified8231_0197 : state8231_0197.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0198 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,2),(1,0,4),(6,1,5)],[0,2,3,5,7],618958848⟩

theorem verified8231_0198 : state8231_0198.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0199 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,2),(1,0,4),(6,1,8)],[0,2,3,5,7],596410368⟩

theorem verified8231_0199 : state8231_0199.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0200 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,2),(1,0,4),(6,1,9)],[0,2,3,5,7],607408128⟩

theorem verified8231_0200 : state8231_0200.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0201 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,2),(1,0,4),(6,1,2)],[0,2,3,5,7],597700608⟩

theorem verified8231_0201 : state8231_0201.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0202 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,2),(1,0,4),(6,1,0)],[0,2,3,5,7],603193344⟩

theorem verified8231_0202 : state8231_0202.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0203 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,2),(1,0,4)],[0,2,3,5,6,7],445857792⟩

private def saved8231_0203 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0197 verified8231_0197 (
    PriceSearch.Saved.insert state8231_0198 verified8231_0198 (
    PriceSearch.Saved.insert state8231_0199 verified8231_0199 (
    PriceSearch.Saved.insert state8231_0200 verified8231_0200 (
    PriceSearch.Saved.insert state8231_0201 verified8231_0201 (
    PriceSearch.Saved.insert state8231_0202 verified8231_0202 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))))

theorem verified8231_0203 : state8231_0203.Tested ledger8231 ranks8231 :=
  saved8231_0203.completes state8231_0203 (by decide +kernel)

def state8231_0204 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,2),(1,0,9)],[0,2,3,5,6,7],399403008⟩

theorem verified8231_0204 : state8231_0204.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0205 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,2),(1,0,3)],[0,2,3,5,6,7],399863808⟩

theorem verified8231_0205 : state8231_0205.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0206 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,2),(1,0,6)],[0,2,3,5,6,7],401178624⟩

theorem verified8231_0206 : state8231_0206.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0207 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,2),(1,0,5)],[0,2,3,5,6,7],389136384⟩

theorem verified8231_0207 : state8231_0207.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0208 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,2),(1,0,7)],[0,2,3,5,6,7],397000704⟩

theorem verified8231_0208 : state8231_0208.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0209 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,2),(1,0,1)],[0,2,3,5,6,7],394027008⟩

theorem verified8231_0209 : state8231_0209.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0210 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,2),(1,0,2)],[0,2,3,5,6,7],394788864⟩

theorem verified8231_0210 : state8231_0210.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0211 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(1,0,4),(6,1,7)],[0,2,3,5,7],659668992⟩

theorem verified8231_0211 : state8231_0211.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0212 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(1,0,4),(6,1,2)],[0,2,3,5,7],597049344⟩

theorem verified8231_0212 : state8231_0212.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0213 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(1,0,4),(6,1,5)],[0,2,3,5,7],611549184⟩

theorem verified8231_0213 : state8231_0213.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0214 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,4),(1,0,4),(6,1,9)],[0,2,3,5,7],604667904⟩

theorem verified8231_0214 : state8231_0214.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0215 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(1,0,4),(6,1,8)],[0,2,3,5,7],593399808⟩

theorem verified8231_0215 : state8231_0215.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0216 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(1,0,4),(6,1,0)],[0,2,3,5,7],595574784⟩

theorem verified8231_0216 : state8231_0216.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0217 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(1,0,4)],[0,2,3,5,6,7],446103552⟩

private def saved8231_0217 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0211 verified8231_0211 (
    PriceSearch.Saved.insert state8231_0212 verified8231_0212 (
    PriceSearch.Saved.insert state8231_0213 verified8231_0213 (
    PriceSearch.Saved.insert state8231_0214 verified8231_0214 (
    PriceSearch.Saved.insert state8231_0215 verified8231_0215 (
    PriceSearch.Saved.insert state8231_0216 verified8231_0216 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))))

theorem verified8231_0217 : state8231_0217.Tested ledger8231 ranks8231 :=
  saved8231_0217.completes state8231_0217 (by decide +kernel)

def state8231_0218 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,4),(1,0,9)],[0,2,3,5,6,7],400072704⟩

theorem verified8231_0218 : state8231_0218.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0219 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(1,0,1)],[0,2,3,5,6,7],398475264⟩

theorem verified8231_0219 : state8231_0219.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0220 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(1,0,6)],[0,2,3,5,6,7],402653184⟩

theorem verified8231_0220 : state8231_0220.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0221 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(1,0,5)],[0,2,3,5,6,7],398475264⟩

theorem verified8231_0221 : state8231_0221.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0222 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(1,0,2)],[0,2,3,5,6,7],397492224⟩

theorem verified8231_0222 : state8231_0222.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0223 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(1,0,7)],[0,2,3,5,6,7],389234688⟩

theorem verified8231_0223 : state8231_0223.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0224 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(1,0,3)],[0,2,3,5,6,7],390402048⟩

theorem verified8231_0224 : state8231_0224.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0225 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(1,0,8)],[0,2,3,5,6,7],376516608⟩

theorem verified8231_0225 : state8231_0225.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0226 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,6),(1,0,4),(6,1,7)],[0,2,3,5,7],659054592⟩

theorem verified8231_0226 : state8231_0226.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0227 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,6),(1,0,4),(6,1,2)],[0,2,3,5,7],596779008⟩

theorem verified8231_0227 : state8231_0227.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0228 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,6),(1,0,4),(6,1,5)],[0,2,3,5,7],611770368⟩

theorem verified8231_0228 : state8231_0228.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0229 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,6),(1,0,4),(6,1,9)],[0,2,3,5,7],604489728⟩

theorem verified8231_0229 : state8231_0229.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0230 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,6),(1,0,4),(6,9,7)],[0,2,3,5,7],563632128⟩

theorem verified8231_0230 : state8231_0230.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0231 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,6),(1,0,4),(6,1,0)],[0,2,3,5,7],595574784⟩

theorem verified8231_0231 : state8231_0231.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0232 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,6),(1,0,4)],[0,2,3,5,6,7],445489152⟩

private def saved8231_0232 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0226 verified8231_0226 (
    PriceSearch.Saved.insert state8231_0227 verified8231_0227 (
    PriceSearch.Saved.insert state8231_0228 verified8231_0228 (
    PriceSearch.Saved.insert state8231_0229 verified8231_0229 (
    PriceSearch.Saved.insert state8231_0230 verified8231_0230 (
    PriceSearch.Saved.insert state8231_0231 verified8231_0231 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))))

theorem verified8231_0232 : state8231_0232.Tested ledger8231 ranks8231 :=
  saved8231_0232.completes state8231_0232 (by decide +kernel)

def state8231_0233 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,6),(1,0,9)],[0,2,3,5,6,7],400809984⟩

theorem verified8231_0233 : state8231_0233.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0234 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,6),(1,0,6)],[0,2,3,5,6,7],402653184⟩

theorem verified8231_0234 : state8231_0234.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0235 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,6),(1,0,1)],[0,2,3,5,6,7],398966784⟩

theorem verified8231_0235 : state8231_0235.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0236 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,6),(1,0,2)],[0,2,3,5,6,7],396017664⟩

theorem verified8231_0236 : state8231_0236.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0237 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,6),(1,0,5)],[0,2,3,5,6,7],389627904⟩

theorem verified8231_0237 : state8231_0237.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0238 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,6),(1,0,7)],[0,2,3,5,6,7],394788864⟩

theorem verified8231_0238 : state8231_0238.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0239 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,6),(1,0,3)],[0,2,3,5,6,7],406007808⟩

theorem verified8231_0239 : state8231_0239.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0240 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,6),(1,0,8)],[0,2,3,5,6,7],376455168⟩

theorem verified8231_0240 : state8231_0240.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0241 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,8),(1,0,4),(6,1,7)],[0,2,3,5,7],661880832⟩

theorem verified8231_0241 : state8231_0241.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0242 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,8),(1,0,4),(6,1,8)],[0,2,3,5,7],596779008⟩

theorem verified8231_0242 : state8231_0242.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0243 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,8),(1,0,4),(6,1,5)],[0,2,3,5,7],618676224⟩

theorem verified8231_0243 : state8231_0243.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0244 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,8),(1,0,4),(6,1,9)],[0,2,3,5,7],608759808⟩

theorem verified8231_0244 : state8231_0244.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0245 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,8),(1,0,4),(6,1,6)],[0,2,3,5,7],607592448⟩

theorem verified8231_0245 : state8231_0245.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0246 : PriceSearch.SearchPosition := ⟨5,10,[(4,1,8),(1,0,4),(6,9,7)],[0,2,3,5,7],565198848⟩

theorem verified8231_0246 : state8231_0246.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0247 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,8),(1,0,4),(6,1,0)],[0,2,3,5,7],601718784⟩

theorem verified8231_0247 : state8231_0247.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0248 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,8),(1,0,4)],[0,2,3,5,6,7],447209472⟩

private def saved8231_0248 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0241 verified8231_0241 (
    PriceSearch.Saved.insert state8231_0242 verified8231_0242 (
    PriceSearch.Saved.insert state8231_0243 verified8231_0243 (
    PriceSearch.Saved.insert state8231_0244 verified8231_0244 (
    PriceSearch.Saved.insert state8231_0245 verified8231_0245 (
    PriceSearch.Saved.insert state8231_0246 verified8231_0246 (
    PriceSearch.Saved.insert state8231_0247 verified8231_0247 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))

theorem verified8231_0248 : state8231_0248.Tested ledger8231 ranks8231 :=
  saved8231_0248.completes state8231_0248 (by decide +kernel)

def state8231_0249 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,8),(1,0,9)],[0,2,3,5,6,7],400195584⟩

theorem verified8231_0249 : state8231_0249.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0250 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,8),(1,0,6)],[0,2,3,5,6,7],402161664⟩

theorem verified8231_0250 : state8231_0250.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0251 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,8),(1,0,1)],[0,2,3,5,6,7],410763264⟩

theorem verified8231_0251 : state8231_0251.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0252 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,8),(1,0,3)],[0,2,3,5,6,7],403488768⟩

theorem verified8231_0252 : state8231_0252.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0253 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,8),(1,0,5)],[0,2,3,5,6,7],397737984⟩

theorem verified8231_0253 : state8231_0253.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0254 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,8),(1,0,2)],[0,2,3,5,6,7],396509184⟩

theorem verified8231_0254 : state8231_0254.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0255 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,8),(1,0,7)],[0,2,3,5,6,7],392822784⟩

theorem verified8231_0255 : state8231_0255.Tested ledger8231 ranks8231 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8231_0256 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,0),(1,0,4),(5,0,8)],[0,2,3,6,7],640548864⟩

theorem verified8231_0256 : state8231_0256.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0257 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,0),(1,0,4)],[0,2,3,5,6,7],427229184⟩

private def saved8231_0257 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0256 verified8231_0256 (
    PriceSearch.Saved.empty ledger8231 ranks8231)

theorem verified8231_0257 : state8231_0257.Tested ledger8231 ranks8231 :=
  saved8231_0257.completes state8231_0257 (by decide +kernel)

def state8231_0258 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,0),(1,0,9)],[0,2,3,5,6,7],376356864⟩

theorem verified8231_0258 : state8231_0258.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0259 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,0),(1,0,6)],[0,2,3,5,6,7],378077184⟩

theorem verified8231_0259 : state8231_0259.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0260 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,0),(1,0,1)],[0,2,3,5,6,7],373899264⟩

theorem verified8231_0260 : state8231_0260.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0261 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,0),(1,0,2)],[0,2,3,5,6,7],372916224⟩

theorem verified8231_0261 : state8231_0261.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0262 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,9)],[0,1,2,3,5,6,7],220741632⟩

private def saved8231_0262 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0155 verified8231_0155 (
    PriceSearch.Saved.insert state8231_0156 verified8231_0156 (
    PriceSearch.Saved.insert state8231_0157 verified8231_0157 (
    PriceSearch.Saved.insert state8231_0158 verified8231_0158 (
    PriceSearch.Saved.insert state8231_0159 verified8231_0159 (
    PriceSearch.Saved.insert state8231_0160 verified8231_0160 (
    PriceSearch.Saved.insert state8231_0161 verified8231_0161 (
    PriceSearch.Saved.insert state8231_0162 verified8231_0162 (
    PriceSearch.Saved.insert state8231_0163 verified8231_0163 (
    PriceSearch.Saved.insert state8231_0164 verified8231_0164 (
    PriceSearch.Saved.insert state8231_0165 verified8231_0165 (
    PriceSearch.Saved.insert state8231_0166 verified8231_0166 (
    PriceSearch.Saved.insert state8231_0167 verified8231_0167 (
    PriceSearch.Saved.insert state8231_0168 verified8231_0168 (
    PriceSearch.Saved.insert state8231_0169 verified8231_0169 (
    PriceSearch.Saved.insert state8231_0170 verified8231_0170 (
    PriceSearch.Saved.insert state8231_0171 verified8231_0171 (
    PriceSearch.Saved.insert state8231_0172 verified8231_0172 (
    PriceSearch.Saved.insert state8231_0173 verified8231_0173 (
    PriceSearch.Saved.insert state8231_0174 verified8231_0174 (
    PriceSearch.Saved.insert state8231_0175 verified8231_0175 (
    PriceSearch.Saved.insert state8231_0176 verified8231_0176 (
    PriceSearch.Saved.insert state8231_0177 verified8231_0177 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))))))))))))))))

theorem verified8231_0262 : state8231_0262.Tested ledger8231 ranks8231 :=
  saved8231_0262.completes state8231_0262 (by decide +kernel)

def state8231_0263 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,7)],[0,1,2,3,5,6,7],220299264⟩

private def saved8231_0263 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0182 verified8231_0182 (
    PriceSearch.Saved.insert state8231_0183 verified8231_0183 (
    PriceSearch.Saved.insert state8231_0184 verified8231_0184 (
    PriceSearch.Saved.insert state8231_0185 verified8231_0185 (
    PriceSearch.Saved.insert state8231_0186 verified8231_0186 (
    PriceSearch.Saved.insert state8231_0187 verified8231_0187 (
    PriceSearch.Saved.insert state8231_0188 verified8231_0188 (
    PriceSearch.Saved.insert state8231_0189 verified8231_0189 (
    PriceSearch.Saved.insert state8231_0190 verified8231_0190 (
    PriceSearch.Saved.insert state8231_0191 verified8231_0191 (
    PriceSearch.Saved.insert state8231_0192 verified8231_0192 (
    PriceSearch.Saved.insert state8231_0193 verified8231_0193 (
    PriceSearch.Saved.insert state8231_0194 verified8231_0194 (
    PriceSearch.Saved.insert state8231_0195 verified8231_0195 (
    PriceSearch.Saved.insert state8231_0196 verified8231_0196 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))))))))

theorem verified8231_0263 : state8231_0263.Tested ledger8231 ranks8231 :=
  saved8231_0263.completes state8231_0263 (by decide +kernel)

def state8231_0264 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,5)],[0,1,2,3,5,6,7],251707392⟩

private def saved8231_0264 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0043 verified8231_0043 (
    PriceSearch.Saved.insert state8231_0044 verified8231_0044 (
    PriceSearch.Saved.insert state8231_0045 verified8231_0045 (
    PriceSearch.Saved.insert state8231_0046 verified8231_0046 (
    PriceSearch.Saved.insert state8231_0047 verified8231_0047 (
    PriceSearch.Saved.insert state8231_0048 verified8231_0048 (
    PriceSearch.Saved.insert state8231_0049 verified8231_0049 (
    PriceSearch.Saved.insert state8231_0050 verified8231_0050 (
    PriceSearch.Saved.insert state8231_0051 verified8231_0051 (
    PriceSearch.Saved.insert state8231_0052 verified8231_0052 (
    PriceSearch.Saved.insert state8231_0053 verified8231_0053 (
    PriceSearch.Saved.insert state8231_0054 verified8231_0054 (
    PriceSearch.Saved.insert state8231_0055 verified8231_0055 (
    PriceSearch.Saved.insert state8231_0056 verified8231_0056 (
    PriceSearch.Saved.insert state8231_0057 verified8231_0057 (
    PriceSearch.Saved.insert state8231_0058 verified8231_0058 (
    PriceSearch.Saved.insert state8231_0059 verified8231_0059 (
    PriceSearch.Saved.insert state8231_0060 verified8231_0060 (
    PriceSearch.Saved.insert state8231_0061 verified8231_0061 (
    PriceSearch.Saved.insert state8231_0062 verified8231_0062 (
    PriceSearch.Saved.insert state8231_0063 verified8231_0063 (
    PriceSearch.Saved.insert state8231_0064 verified8231_0064 (
    PriceSearch.Saved.insert state8231_0065 verified8231_0065 (
    PriceSearch.Saved.insert state8231_0066 verified8231_0066 (
    PriceSearch.Saved.insert state8231_0067 verified8231_0067 (
    PriceSearch.Saved.insert state8231_0068 verified8231_0068 (
    PriceSearch.Saved.insert state8231_0069 verified8231_0069 (
    PriceSearch.Saved.insert state8231_0070 verified8231_0070 (
    PriceSearch.Saved.insert state8231_0071 verified8231_0071 (
    PriceSearch.Saved.insert state8231_0072 verified8231_0072 (
    PriceSearch.Saved.insert state8231_0073 verified8231_0073 (
    PriceSearch.Saved.insert state8231_0074 verified8231_0074 (
    PriceSearch.Saved.insert state8231_0075 verified8231_0075 (
    PriceSearch.Saved.insert state8231_0076 verified8231_0076 (
    PriceSearch.Saved.insert state8231_0077 verified8231_0077 (
    PriceSearch.Saved.insert state8231_0078 verified8231_0078 (
    PriceSearch.Saved.insert state8231_0079 verified8231_0079 (
    PriceSearch.Saved.insert state8231_0080 verified8231_0080 (
    PriceSearch.Saved.insert state8231_0081 verified8231_0081 (
    PriceSearch.Saved.insert state8231_0082 verified8231_0082 (
    PriceSearch.Saved.insert state8231_0083 verified8231_0083 (
    PriceSearch.Saved.insert state8231_0084 verified8231_0084 (
    PriceSearch.Saved.insert state8231_0085 verified8231_0085 (
    PriceSearch.Saved.insert state8231_0086 verified8231_0086 (
    PriceSearch.Saved.insert state8231_0087 verified8231_0087 (
    PriceSearch.Saved.insert state8231_0088 verified8231_0088 (
    PriceSearch.Saved.insert state8231_0089 verified8231_0089 (
    PriceSearch.Saved.insert state8231_0090 verified8231_0090 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8231_0264 : state8231_0264.Tested ledger8231 ranks8231 :=
  saved8231_0264.completes state8231_0264 (by decide +kernel)

def state8231_0265 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],241876992⟩

private def saved8231_0265 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0110 verified8231_0110 (
    PriceSearch.Saved.insert state8231_0111 verified8231_0111 (
    PriceSearch.Saved.insert state8231_0112 verified8231_0112 (
    PriceSearch.Saved.insert state8231_0113 verified8231_0113 (
    PriceSearch.Saved.insert state8231_0114 verified8231_0114 (
    PriceSearch.Saved.insert state8231_0115 verified8231_0115 (
    PriceSearch.Saved.insert state8231_0116 verified8231_0116 (
    PriceSearch.Saved.insert state8231_0117 verified8231_0117 (
    PriceSearch.Saved.insert state8231_0118 verified8231_0118 (
    PriceSearch.Saved.insert state8231_0119 verified8231_0119 (
    PriceSearch.Saved.insert state8231_0120 verified8231_0120 (
    PriceSearch.Saved.insert state8231_0121 verified8231_0121 (
    PriceSearch.Saved.insert state8231_0122 verified8231_0122 (
    PriceSearch.Saved.insert state8231_0123 verified8231_0123 (
    PriceSearch.Saved.insert state8231_0124 verified8231_0124 (
    PriceSearch.Saved.insert state8231_0125 verified8231_0125 (
    PriceSearch.Saved.insert state8231_0126 verified8231_0126 (
    PriceSearch.Saved.insert state8231_0127 verified8231_0127 (
    PriceSearch.Saved.insert state8231_0128 verified8231_0128 (
    PriceSearch.Saved.insert state8231_0129 verified8231_0129 (
    PriceSearch.Saved.insert state8231_0130 verified8231_0130 (
    PriceSearch.Saved.insert state8231_0131 verified8231_0131 (
    PriceSearch.Saved.insert state8231_0132 verified8231_0132 (
    PriceSearch.Saved.insert state8231_0133 verified8231_0133 (
    PriceSearch.Saved.insert state8231_0134 verified8231_0134 (
    PriceSearch.Saved.insert state8231_0135 verified8231_0135 (
    PriceSearch.Saved.insert state8231_0136 verified8231_0136 (
    PriceSearch.Saved.insert state8231_0137 verified8231_0137 (
    PriceSearch.Saved.insert state8231_0138 verified8231_0138 (
    PriceSearch.Saved.insert state8231_0139 verified8231_0139 (
    PriceSearch.Saved.insert state8231_0140 verified8231_0140 (
    PriceSearch.Saved.insert state8231_0141 verified8231_0141 (
    PriceSearch.Saved.insert state8231_0142 verified8231_0142 (
    PriceSearch.Saved.insert state8231_0143 verified8231_0143 (
    PriceSearch.Saved.insert state8231_0144 verified8231_0144 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))))))))))))))))))))))))))))

theorem verified8231_0265 : state8231_0265.Tested ledger8231 ranks8231 :=
  saved8231_0265.completes state8231_0265 (by decide +kernel)

def state8231_0266 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,2)],[0,1,2,3,5,6,7],214843392⟩

private def saved8231_0266 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0203 verified8231_0203 (
    PriceSearch.Saved.insert state8231_0204 verified8231_0204 (
    PriceSearch.Saved.insert state8231_0205 verified8231_0205 (
    PriceSearch.Saved.insert state8231_0206 verified8231_0206 (
    PriceSearch.Saved.insert state8231_0207 verified8231_0207 (
    PriceSearch.Saved.insert state8231_0208 verified8231_0208 (
    PriceSearch.Saved.insert state8231_0209 verified8231_0209 (
    PriceSearch.Saved.insert state8231_0210 verified8231_0210 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))))))

theorem verified8231_0266 : state8231_0266.Tested ledger8231 ranks8231 :=
  saved8231_0266.completes state8231_0266 (by decide +kernel)

def state8231_0267 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],214843392⟩

private def saved8231_0267 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0217 verified8231_0217 (
    PriceSearch.Saved.insert state8231_0218 verified8231_0218 (
    PriceSearch.Saved.insert state8231_0219 verified8231_0219 (
    PriceSearch.Saved.insert state8231_0220 verified8231_0220 (
    PriceSearch.Saved.insert state8231_0221 verified8231_0221 (
    PriceSearch.Saved.insert state8231_0222 verified8231_0222 (
    PriceSearch.Saved.insert state8231_0223 verified8231_0223 (
    PriceSearch.Saved.insert state8231_0224 verified8231_0224 (
    PriceSearch.Saved.insert state8231_0225 verified8231_0225 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))

theorem verified8231_0267 : state8231_0267.Tested ledger8231 ranks8231 :=
  saved8231_0267.completes state8231_0267 (by decide +kernel)

def state8231_0268 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,8)],[0,1,2,3,5,6,7],214843392⟩

private def saved8231_0268 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0248 verified8231_0248 (
    PriceSearch.Saved.insert state8231_0249 verified8231_0249 (
    PriceSearch.Saved.insert state8231_0250 verified8231_0250 (
    PriceSearch.Saved.insert state8231_0251 verified8231_0251 (
    PriceSearch.Saved.insert state8231_0252 verified8231_0252 (
    PriceSearch.Saved.insert state8231_0253 verified8231_0253 (
    PriceSearch.Saved.insert state8231_0254 verified8231_0254 (
    PriceSearch.Saved.insert state8231_0255 verified8231_0255 (
    PriceSearch.Saved.empty ledger8231 ranks8231))))))))

theorem verified8231_0268 : state8231_0268.Tested ledger8231 ranks8231 :=
  saved8231_0268.completes state8231_0268 (by decide +kernel)

def state8231_0269 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,6)],[0,1,2,3,5,6,7],214843392⟩

private def saved8231_0269 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0232 verified8231_0232 (
    PriceSearch.Saved.insert state8231_0233 verified8231_0233 (
    PriceSearch.Saved.insert state8231_0234 verified8231_0234 (
    PriceSearch.Saved.insert state8231_0235 verified8231_0235 (
    PriceSearch.Saved.insert state8231_0236 verified8231_0236 (
    PriceSearch.Saved.insert state8231_0237 verified8231_0237 (
    PriceSearch.Saved.insert state8231_0238 verified8231_0238 (
    PriceSearch.Saved.insert state8231_0239 verified8231_0239 (
    PriceSearch.Saved.insert state8231_0240 verified8231_0240 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))

theorem verified8231_0269 : state8231_0269.Tested ledger8231 ranks8231 :=
  saved8231_0269.completes state8231_0269 (by decide +kernel)

def state8231_0270 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,0)],[0,1,2,3,5,6,7],192528384⟩

private def saved8231_0270 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0257 verified8231_0257 (
    PriceSearch.Saved.insert state8231_0258 verified8231_0258 (
    PriceSearch.Saved.insert state8231_0259 verified8231_0259 (
    PriceSearch.Saved.insert state8231_0260 verified8231_0260 (
    PriceSearch.Saved.insert state8231_0261 verified8231_0261 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))

theorem verified8231_0270 : state8231_0270.Tested ledger8231 ranks8231 :=
  saved8231_0270.completes state8231_0270 (by decide +kernel)

def state8231_0271 : PriceSearch.SearchPosition := ⟨7,10,[(4,9,5)],[0,1,2,3,5,6,7],140863488⟩

theorem verified8231_0271 : state8231_0271.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0272 : PriceSearch.SearchPosition := ⟨7,9,[(4,7,5)],[0,1,2,3,5,6,7],148488192⟩

theorem verified8231_0272 : state8231_0272.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0273 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,5)],[0,1,2,3,5,6,7],148451328⟩

theorem verified8231_0273 : state8231_0273.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0274 : PriceSearch.SearchPosition := ⟨7,9,[(4,4,5)],[0,1,2,3,5,6,7],133742592⟩

theorem verified8231_0274 : state8231_0274.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0275 : PriceSearch.SearchPosition := ⟨7,10,[(4,9,3)],[0,1,2,3,5,6,7],137883648⟩

theorem verified8231_0275 : state8231_0275.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0276 : PriceSearch.SearchPosition := ⟨7,9,[(4,6,5)],[0,1,2,3,5,6,7],133742592⟩

theorem verified8231_0276 : state8231_0276.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0277 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,3)],[0,1,2,3,5,6,7],137306112⟩

theorem verified8231_0277 : state8231_0277.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0278 : PriceSearch.SearchPosition := ⟨7,9,[(4,2,5)],[0,1,2,3,5,6,7],133742592⟩

theorem verified8231_0278 : state8231_0278.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0279 : PriceSearch.SearchPosition := ⟨7,9,[(4,2,3)],[0,1,2,3,5,6,7],131530752⟩

theorem verified8231_0279 : state8231_0279.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0280 : PriceSearch.SearchPosition := ⟨7,9,[(4,8,5)],[0,1,2,3,5,6,7],133742592⟩

theorem verified8231_0280 : state8231_0280.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0281 : PriceSearch.SearchPosition := ⟨7,9,[(4,7,3)],[0,1,2,3,5,6,7],137674752⟩

theorem verified8231_0281 : state8231_0281.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0282 : PriceSearch.SearchPosition := ⟨7,9,[(4,6,3)],[0,1,2,3,5,6,7],131530752⟩

theorem verified8231_0282 : state8231_0282.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0283 : PriceSearch.SearchPosition := ⟨7,9,[(4,4,3)],[0,1,2,3,5,6,7],131530752⟩

theorem verified8231_0283 : state8231_0283.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0284 : PriceSearch.SearchPosition := ⟨7,9,[(4,8,3)],[0,1,2,3,5,6,7],131530752⟩

theorem verified8231_0284 : state8231_0284.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0285 : PriceSearch.SearchPosition := ⟨7,10,[(4,0,9)],[0,1,2,3,5,6,7],115734528⟩

theorem verified8231_0285 : state8231_0285.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0286 : PriceSearch.SearchPosition := ⟨7,9,[(4,3,5)],[0,1,2,3,5,6,7],94715904⟩

theorem verified8231_0286 : state8231_0286.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0287 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,8)],[0,1,2,3,5,6,7],113885184⟩

theorem verified8231_0287 : state8231_0287.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0288 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,7)],[0,1,2,3,5,6,7],102678528⟩

theorem verified8231_0288 : state8231_0288.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0289 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,2)],[0,1,2,3,5,6,7],113885184⟩

theorem verified8231_0289 : state8231_0289.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0290 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,6)],[0,1,2,3,5,6,7],113885184⟩

theorem verified8231_0290 : state8231_0290.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0291 : PriceSearch.SearchPosition := ⟨7,9,[(4,0,4)],[0,1,2,3,5,6,7],113885184⟩

theorem verified8231_0291 : state8231_0291.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0292 : PriceSearch.SearchPosition := ⟨7,10,[(4,7,9)],[0,1,2,3,5,6,7],98316288⟩

theorem verified8231_0292 : state8231_0292.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0293 : PriceSearch.SearchPosition := ⟨7,11,[(4,9,10)],[0,1,2,3,5,6,7],93155328⟩

theorem verified8231_0293 : state8231_0293.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0294 : PriceSearch.SearchPosition := ⟨7,10,[(4,9,8)],[0,1,2,3,5,6,7],93978624⟩

theorem verified8231_0294 : state8231_0294.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0295 : PriceSearch.SearchPosition := ⟨7,9,[(4,7,8)],[0,1,2,3,5,6,7],99385344⟩

theorem verified8231_0295 : state8231_0295.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0296 : PriceSearch.SearchPosition := ⟨7,9,[(4,4,8)],[0,1,2,3,5,6,7],94015488⟩

theorem verified8231_0296 : state8231_0296.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0297 : PriceSearch.SearchPosition := ⟨7,9,[(4,6,2)],[0,1,2,3,5,6,7],94015488⟩

theorem verified8231_0297 : state8231_0297.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0298 : PriceSearch.SearchPosition := ⟨7,10,[(4,9,2)],[0,1,2,3,5,6,7],93978624⟩

theorem verified8231_0298 : state8231_0298.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0299 : PriceSearch.SearchPosition := ⟨7,9,[(4,7,2)],[0,1,2,3,5,6,7],99385344⟩

theorem verified8231_0299 : state8231_0299.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0300 : PriceSearch.SearchPosition := ⟨7,9,[(4,7,4)],[0,1,2,3,5,6,7],99385344⟩

theorem verified8231_0300 : state8231_0300.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0301 : PriceSearch.SearchPosition := ⟨7,9,[(4,7,6)],[0,1,2,3,5,6,7],99385344⟩

theorem verified8231_0301 : state8231_0301.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0302 : PriceSearch.SearchPosition := ⟨7,9,[(4,2,6)],[0,1,2,3,5,6,7],94015488⟩

theorem verified8231_0302 : state8231_0302.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0303 : PriceSearch.SearchPosition := ⟨7,9,[(4,8,4)],[0,1,2,3,5,6,7],94015488⟩

theorem verified8231_0303 : state8231_0303.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0304 : PriceSearch.SearchPosition := ⟨7,10,[(4,9,4)],[0,1,2,3,5,6,7],93978624⟩

theorem verified8231_0304 : state8231_0304.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0305 : PriceSearch.SearchPosition := ⟨7,10,[(4,9,6)],[0,1,2,3,5,6,7],93978624⟩

theorem verified8231_0305 : state8231_0305.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0306 : PriceSearch.SearchPosition := ⟨7,10,[(4,4,9)],[0,1,2,3,5,6,7],91250688⟩

theorem verified8231_0306 : state8231_0306.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0307 : PriceSearch.SearchPosition := ⟨7,10,[(4,6,9)],[0,1,2,3,5,6,7],91250688⟩

theorem verified8231_0307 : state8231_0307.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0308 : PriceSearch.SearchPosition := ⟨7,10,[(4,2,9)],[0,1,2,3,5,6,7],91250688⟩

theorem verified8231_0308 : state8231_0308.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0309 : PriceSearch.SearchPosition := ⟨7,10,[(4,8,9)],[0,1,2,3,5,6,7],91250688⟩

theorem verified8231_0309 : state8231_0309.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0310 : PriceSearch.SearchPosition := ⟨7,9,[(4,4,2)],[0,1,2,3,5,6,7],89407488⟩

theorem verified8231_0310 : state8231_0310.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0311 : PriceSearch.SearchPosition := ⟨7,9,[(4,6,8)],[0,1,2,3,5,6,7],89407488⟩

theorem verified8231_0311 : state8231_0311.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0312 : PriceSearch.SearchPosition := ⟨7,9,[(4,2,4)],[0,1,2,3,5,6,7],89407488⟩

theorem verified8231_0312 : state8231_0312.Tested ledger8231 ranks8231 :=
  by decide +kernel

def state8231_0313 : PriceSearch.SearchPosition := ledger8231.rootPosition

private def saved8231_0313 : PriceSearch.Saved ledger8231 ranks8231 :=
  PriceSearch.Saved.insert state8231_0262 verified8231_0262 (
    PriceSearch.Saved.insert state8231_0263 verified8231_0263 (
    PriceSearch.Saved.insert state8231_0264 verified8231_0264 (
    PriceSearch.Saved.insert state8231_0265 verified8231_0265 (
    PriceSearch.Saved.insert state8231_0266 verified8231_0266 (
    PriceSearch.Saved.insert state8231_0267 verified8231_0267 (
    PriceSearch.Saved.insert state8231_0268 verified8231_0268 (
    PriceSearch.Saved.insert state8231_0269 verified8231_0269 (
    PriceSearch.Saved.insert state8231_0270 verified8231_0270 (
    PriceSearch.Saved.insert state8231_0271 verified8231_0271 (
    PriceSearch.Saved.insert state8231_0272 verified8231_0272 (
    PriceSearch.Saved.insert state8231_0273 verified8231_0273 (
    PriceSearch.Saved.insert state8231_0274 verified8231_0274 (
    PriceSearch.Saved.insert state8231_0275 verified8231_0275 (
    PriceSearch.Saved.insert state8231_0276 verified8231_0276 (
    PriceSearch.Saved.insert state8231_0277 verified8231_0277 (
    PriceSearch.Saved.insert state8231_0278 verified8231_0278 (
    PriceSearch.Saved.insert state8231_0279 verified8231_0279 (
    PriceSearch.Saved.insert state8231_0280 verified8231_0280 (
    PriceSearch.Saved.insert state8231_0281 verified8231_0281 (
    PriceSearch.Saved.insert state8231_0282 verified8231_0282 (
    PriceSearch.Saved.insert state8231_0283 verified8231_0283 (
    PriceSearch.Saved.insert state8231_0284 verified8231_0284 (
    PriceSearch.Saved.insert state8231_0285 verified8231_0285 (
    PriceSearch.Saved.insert state8231_0286 verified8231_0286 (
    PriceSearch.Saved.insert state8231_0287 verified8231_0287 (
    PriceSearch.Saved.insert state8231_0288 verified8231_0288 (
    PriceSearch.Saved.insert state8231_0289 verified8231_0289 (
    PriceSearch.Saved.insert state8231_0290 verified8231_0290 (
    PriceSearch.Saved.insert state8231_0291 verified8231_0291 (
    PriceSearch.Saved.insert state8231_0292 verified8231_0292 (
    PriceSearch.Saved.insert state8231_0293 verified8231_0293 (
    PriceSearch.Saved.insert state8231_0294 verified8231_0294 (
    PriceSearch.Saved.insert state8231_0295 verified8231_0295 (
    PriceSearch.Saved.insert state8231_0296 verified8231_0296 (
    PriceSearch.Saved.insert state8231_0297 verified8231_0297 (
    PriceSearch.Saved.insert state8231_0298 verified8231_0298 (
    PriceSearch.Saved.insert state8231_0299 verified8231_0299 (
    PriceSearch.Saved.insert state8231_0300 verified8231_0300 (
    PriceSearch.Saved.insert state8231_0301 verified8231_0301 (
    PriceSearch.Saved.insert state8231_0302 verified8231_0302 (
    PriceSearch.Saved.insert state8231_0303 verified8231_0303 (
    PriceSearch.Saved.insert state8231_0304 verified8231_0304 (
    PriceSearch.Saved.insert state8231_0305 verified8231_0305 (
    PriceSearch.Saved.insert state8231_0306 verified8231_0306 (
    PriceSearch.Saved.insert state8231_0307 verified8231_0307 (
    PriceSearch.Saved.insert state8231_0308 verified8231_0308 (
    PriceSearch.Saved.insert state8231_0309 verified8231_0309 (
    PriceSearch.Saved.insert state8231_0310 verified8231_0310 (
    PriceSearch.Saved.insert state8231_0311 verified8231_0311 (
    PriceSearch.Saved.insert state8231_0312 verified8231_0312 (
    PriceSearch.Saved.empty ledger8231 ranks8231)))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8231_0313 : state8231_0313.Tested ledger8231 ranks8231 :=
  saved8231_0313.completes state8231_0313 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8231 : ledger8231.sortedSlot ranks8231 0=true :=
  by decide +kernel

private theorem ordered_1_8231 : ledger8231.sortedSlot ranks8231 1=true :=
  by decide +kernel

private theorem ordered_2_8231 : ledger8231.sortedSlot ranks8231 2=true :=
  by decide +kernel

private theorem ordered_3_8231 : ledger8231.sortedSlot ranks8231 3=true :=
  by decide +kernel

private theorem ordered_4_8231 : ledger8231.sortedSlot ranks8231 4=true :=
  by decide +kernel

private theorem ordered_5_8231 : ledger8231.sortedSlot ranks8231 5=true :=
  by decide +kernel

private theorem ordered_6_8231 : ledger8231.sortedSlot ranks8231 6=true :=
  by decide +kernel

private theorem ordered_7_8231 : ledger8231.sortedSlot ranks8231 7=true :=
  by decide +kernel

private theorem names_0_8231 : ledger8231.coveredSlot ranks8231 0=true :=
  by decide +kernel

private theorem names_1_8231 : ledger8231.coveredSlot ranks8231 1=true :=
  by decide +kernel

private theorem names_2_8231 : ledger8231.coveredSlot ranks8231 2=true :=
  by decide +kernel

private theorem names_3_8231 : ledger8231.coveredSlot ranks8231 3=true :=
  by decide +kernel

private theorem names_4_8231 : ledger8231.coveredSlot ranks8231 4=true :=
  by decide +kernel

private theorem names_5_8231 : ledger8231.coveredSlot ranks8231 5=true :=
  by decide +kernel

private theorem names_6_8231 : ledger8231.coveredSlot ranks8231 6=true :=
  by decide +kernel

private theorem names_7_8231 : ledger8231.coveredSlot ranks8231 7=true :=
  by decide +kernel

private theorem checkedSlots8231 : ledger8231.slotChecks ranks8231=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8231.sortedSlot ranks8231 u && ledger8231.coveredSlot ranks8231 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8231,names_0_8231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8231,names_1_8231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8231,names_2_8231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8231,names_3_8231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8231,names_4_8231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8231,names_5_8231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8231,names_6_8231⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8231,names_7_8231⟩)

private theorem pair0_1_8231 : ledger8231.rawTestPair ranks8231 0 1=true :=
  by decide +kernel

private theorem pair0_2_8231 : ledger8231.rawTestPair ranks8231 0 2=true :=
  by decide +kernel

private theorem pair0_3_8231 : ledger8231.rawTestPair ranks8231 0 3=true :=
  by decide +kernel

private theorem pair0_4_8231 : ledger8231.rawTestPair ranks8231 0 4=true :=
  by decide +kernel

private theorem pair0_5_8231 : ledger8231.rawTestPair ranks8231 0 5=true :=
  by decide +kernel

private theorem pair0_6_8231 : ledger8231.rawTestPair ranks8231 0 6=true :=
  by decide +kernel

private theorem pair0_7_8231 : ledger8231.rawTestPair ranks8231 0 7=true :=
  by decide +kernel

private theorem pairs0_8231 : (List.finRange 8).all (ledger8231.rawTestPair ranks8231 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8231.rawTestPair ranks8231 0)
    (by decide +kernel) pair0_1_8231 pair0_2_8231 pair0_3_8231 pair0_4_8231 pair0_5_8231 pair0_6_8231 pair0_7_8231

private theorem pairs1_8231 : (List.finRange 8).all (ledger8231.rawTestPair ranks8231 1)=true :=
  by decide +kernel

private theorem pairs2_8231 : (List.finRange 8).all (ledger8231.rawTestPair ranks8231 2)=true :=
  by decide +kernel

private theorem pairs3_8231 : (List.finRange 8).all (ledger8231.rawTestPair ranks8231 3)=true :=
  by decide +kernel

private theorem pairs4_8231 : (List.finRange 8).all (ledger8231.rawTestPair ranks8231 4)=true :=
  by decide +kernel

private theorem pairs5_8231 : (List.finRange 8).all (ledger8231.rawTestPair ranks8231 5)=true :=
  by decide +kernel

private theorem pairs6_8231 : (List.finRange 8).all (ledger8231.rawTestPair ranks8231 6)=true :=
  by decide +kernel

private theorem pairs7_8231 : (List.finRange 8).all (ledger8231.rawTestPair ranks8231 7)=true :=
  by decide +kernel

private theorem tail_0_8231 : ledger8231.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8231 : ledger8231.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8231 : ledger8231.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8231 : ledger8231.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8231 : ledger8231.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8231 : ledger8231.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8231 : ledger8231.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8231 : ledger8231.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8231 : ledger8231.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8231 : ledger8231.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8231 : ledger8231.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8231 : ledger8231.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8231 : ledger8231.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8231 : ledger8231.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8231 : ledger8231.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8231 : ledger8231.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8231 : ledger8231.searchHeader ranks8231=true :=
  ledger8231.header_of_parts ranks8231 checkedSlots8231
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8231.rawTestPair ranks8231 u)) pairs0_8231 pairs1_8231 pairs2_8231 pairs3_8231 pairs4_8231 pairs5_8231 pairs6_8231 pairs7_8231)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8231.tailWindow) tail_0_8231 tail_1_8231 tail_2_8231 tail_3_8231 tail_4_8231 tail_5_8231 tail_6_8231 tail_7_8231 tail_8_8231 tail_9_8231 tail_10_8231 tail_11_8231 tail_12_8231 tail_13_8231 tail_14_8231 tail_15_8231)

theorem covered8231 : ledger8231.Certificate :=
  ledger8231.certificate_search ranks8231 checkedHeader8231 Subtrees.verified8231_0313

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8232 : ledger8232.sortedSlot ranks8232 0=true :=
  by decide +kernel

private theorem ordered_1_8232 : ledger8232.sortedSlot ranks8232 1=true :=
  by decide +kernel

private theorem ordered_2_8232 : ledger8232.sortedSlot ranks8232 2=true :=
  by decide +kernel

private theorem ordered_3_8232 : ledger8232.sortedSlot ranks8232 3=true :=
  by decide +kernel

private theorem ordered_4_8232 : ledger8232.sortedSlot ranks8232 4=true :=
  by decide +kernel

private theorem ordered_5_8232 : ledger8232.sortedSlot ranks8232 5=true :=
  by decide +kernel

private theorem ordered_6_8232 : ledger8232.sortedSlot ranks8232 6=true :=
  by decide +kernel

private theorem ordered_7_8232 : ledger8232.sortedSlot ranks8232 7=true :=
  by decide +kernel

private theorem names_0_8232 : ledger8232.coveredSlot ranks8232 0=true :=
  by decide +kernel

private theorem names_1_8232 : ledger8232.coveredSlot ranks8232 1=true :=
  by decide +kernel

private theorem names_2_8232 : ledger8232.coveredSlot ranks8232 2=true :=
  by decide +kernel

private theorem names_3_8232 : ledger8232.coveredSlot ranks8232 3=true :=
  by decide +kernel

private theorem names_4_8232 : ledger8232.coveredSlot ranks8232 4=true :=
  by decide +kernel

private theorem names_5_8232 : ledger8232.coveredSlot ranks8232 5=true :=
  by decide +kernel

private theorem names_6_8232 : ledger8232.coveredSlot ranks8232 6=true :=
  by decide +kernel

private theorem names_7_8232 : ledger8232.coveredSlot ranks8232 7=true :=
  by decide +kernel

private theorem checkedSlots8232 : ledger8232.slotChecks ranks8232=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8232.sortedSlot ranks8232 u && ledger8232.coveredSlot ranks8232 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8232,names_0_8232⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8232,names_1_8232⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8232,names_2_8232⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8232,names_3_8232⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8232,names_4_8232⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8232,names_5_8232⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8232,names_6_8232⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8232,names_7_8232⟩)

private theorem pair0_1_8232 : ledger8232.rawTestPair ranks8232 0 1=true :=
  by decide +kernel

private theorem pair0_2_8232 : ledger8232.rawTestPair ranks8232 0 2=true :=
  by decide +kernel

private theorem pair0_3_8232 : ledger8232.rawTestPair ranks8232 0 3=true :=
  by decide +kernel

private theorem pair0_4_8232 : ledger8232.rawTestPair ranks8232 0 4=true :=
  by decide +kernel

private theorem pair0_5_8232 : ledger8232.rawTestPair ranks8232 0 5=true :=
  by decide +kernel

private theorem pair0_6_8232 : ledger8232.rawTestPair ranks8232 0 6=true :=
  by decide +kernel

private theorem pair0_7_8232 : ledger8232.rawTestPair ranks8232 0 7=true :=
  by decide +kernel

private theorem pairs0_8232 : (List.finRange 8).all (ledger8232.rawTestPair ranks8232 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8232.rawTestPair ranks8232 0)
    (by decide +kernel) pair0_1_8232 pair0_2_8232 pair0_3_8232 pair0_4_8232 pair0_5_8232 pair0_6_8232 pair0_7_8232

private theorem pairs1_8232 : (List.finRange 8).all (ledger8232.rawTestPair ranks8232 1)=true :=
  by decide +kernel

private theorem pairs2_8232 : (List.finRange 8).all (ledger8232.rawTestPair ranks8232 2)=true :=
  by decide +kernel

private theorem pairs3_8232 : (List.finRange 8).all (ledger8232.rawTestPair ranks8232 3)=true :=
  by decide +kernel

private theorem pairs4_8232 : (List.finRange 8).all (ledger8232.rawTestPair ranks8232 4)=true :=
  by decide +kernel

private theorem pairs5_8232 : (List.finRange 8).all (ledger8232.rawTestPair ranks8232 5)=true :=
  by decide +kernel

private theorem pairs6_8232 : (List.finRange 8).all (ledger8232.rawTestPair ranks8232 6)=true :=
  by decide +kernel

private theorem pairs7_8232 : (List.finRange 8).all (ledger8232.rawTestPair ranks8232 7)=true :=
  by decide +kernel

private theorem tail_0_8232 : ledger8232.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8232 : ledger8232.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8232 : ledger8232.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8232 : ledger8232.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8232 : ledger8232.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8232 : ledger8232.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8232 : ledger8232.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8232 : ledger8232.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8232 : ledger8232.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8232 : ledger8232.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8232 : ledger8232.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8232 : ledger8232.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8232 : ledger8232.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8232 : ledger8232.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8232 : ledger8232.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8232 : ledger8232.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8232 : ledger8232.searchHeader ranks8232=true :=
  ledger8232.header_of_parts ranks8232 checkedSlots8232
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8232.rawTestPair ranks8232 u)) pairs0_8232 pairs1_8232 pairs2_8232 pairs3_8232 pairs4_8232 pairs5_8232 pairs6_8232 pairs7_8232)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8232.tailWindow) tail_0_8232 tail_1_8232 tail_2_8232 tail_3_8232 tail_4_8232 tail_5_8232 tail_6_8232 tail_7_8232 tail_8_8232 tail_9_8232 tail_10_8232 tail_11_8232 tail_12_8232 tail_13_8232 tail_14_8232 tail_15_8232)

private def state8232_0000 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,3),(4,1,4),(5,0,7)],[0,2,3,6,7],702676992⟩

private theorem verified8232_0000 : state8232_0000.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0001 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,3),(4,1,4),(5,0,8)],[0,2,3,6,7],670236672⟩

private theorem verified8232_0001 : state8232_0001.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0002 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,3),(4,1,4),(5,0,5)],[0,2,3,6,7],665321472⟩

private theorem verified8232_0002 : state8232_0002.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0003 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,3),(4,1,4),(5,0,4)],[0,2,3,6,7],669253632⟩

private theorem verified8232_0003 : state8232_0003.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0004 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(4,1,4)],[0,2,3,5,6,7],500170752⟩

private def saved8232_0004 : PriceSearch.Saved ledger8232 ranks8232 :=
  PriceSearch.Saved.insert state8232_0000 verified8232_0000 (
    PriceSearch.Saved.insert state8232_0001 verified8232_0001 (
    PriceSearch.Saved.insert state8232_0002 verified8232_0002 (
    PriceSearch.Saved.insert state8232_0003 verified8232_0003 (
    PriceSearch.Saved.empty ledger8232 ranks8232))))

private theorem verified8232_0004 : state8232_0004.Tested ledger8232 ranks8232 :=
  saved8232_0004.completes state8232_0004 (by decide +kernel)

private def state8232_0005 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(4,1,8)],[0,2,3,5,6,7],452001792⟩

private theorem verified8232_0005 : state8232_0005.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0006 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(4,1,3)],[0,2,3,5,6,7],451018752⟩

private theorem verified8232_0006 : state8232_0006.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0007 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(4,1,6)],[0,2,3,5,6,7],445120512⟩

private theorem verified8232_0007 : state8232_0007.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0008 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(4,1,7)],[0,2,3,5,6,7],449052672⟩

private theorem verified8232_0008 : state8232_0008.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0009 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(4,1,0)],[0,2,3,5,6,7],445120512⟩

private theorem verified8232_0009 : state8232_0009.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0010 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(4,1,5)],[0,2,3,5,6,7],445120512⟩

private theorem verified8232_0010 : state8232_0010.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0011 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,3),(4,1,2)],[0,2,3,5,6,7],441188352⟩

private theorem verified8232_0011 : state8232_0011.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0012 : PriceSearch.SearchPosition := ⟨5,8,[(1,0,1),(4,1,4),(6,1,6)],[0,2,3,5,7],700710912⟩

private theorem verified8232_0012 : state8232_0012.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0013 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(4,1,4)],[0,2,3,5,6,7],472645632⟩

private def saved8232_0013 : PriceSearch.Saved ledger8232 ranks8232 :=
  PriceSearch.Saved.insert state8232_0012 verified8232_0012 (
    PriceSearch.Saved.empty ledger8232 ranks8232)

private theorem verified8232_0013 : state8232_0013.Tested ledger8232 ranks8232 :=
  saved8232_0013.completes state8232_0013 (by decide +kernel)

private def state8232_0014 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(4,1,7)],[0,2,3,5,6,7],445120512⟩

private theorem verified8232_0014 : state8232_0014.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0015 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(4,1,8)],[0,2,3,5,6,7],429391872⟩

private theorem verified8232_0015 : state8232_0015.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0016 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,1),(4,1,3)],[0,2,3,5,6,7],425459712⟩

private theorem verified8232_0016 : state8232_0016.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0017 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,8),(4,1,4)],[0,2,3,5,6,7],450035712⟩

private theorem verified8232_0017 : state8232_0017.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0018 : PriceSearch.SearchPosition := ⟨6,8,[(1,0,4),(4,1,4)],[0,2,3,5,6,7],447086592⟩

private theorem verified8232_0018 : state8232_0018.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0019 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,3)],[0,2,3,4,5,6,7],260308992⟩

private def saved8232_0019 : PriceSearch.Saved ledger8232 ranks8232 :=
  PriceSearch.Saved.insert state8232_0004 verified8232_0004 (
    PriceSearch.Saved.insert state8232_0005 verified8232_0005 (
    PriceSearch.Saved.insert state8232_0006 verified8232_0006 (
    PriceSearch.Saved.insert state8232_0007 verified8232_0007 (
    PriceSearch.Saved.insert state8232_0008 verified8232_0008 (
    PriceSearch.Saved.insert state8232_0009 verified8232_0009 (
    PriceSearch.Saved.insert state8232_0010 verified8232_0010 (
    PriceSearch.Saved.insert state8232_0011 verified8232_0011 (
    PriceSearch.Saved.empty ledger8232 ranks8232))))))))

private theorem verified8232_0019 : state8232_0019.Tested ledger8232 ranks8232 :=
  saved8232_0019.completes state8232_0019 (by decide +kernel)

private def state8232_0020 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,1)],[0,2,3,4,5,6,7],240648192⟩

private def saved8232_0020 : PriceSearch.Saved ledger8232 ranks8232 :=
  PriceSearch.Saved.insert state8232_0013 verified8232_0013 (
    PriceSearch.Saved.insert state8232_0014 verified8232_0014 (
    PriceSearch.Saved.insert state8232_0015 verified8232_0015 (
    PriceSearch.Saved.insert state8232_0016 verified8232_0016 (
    PriceSearch.Saved.empty ledger8232 ranks8232))))

private theorem verified8232_0020 : state8232_0020.Tested ledger8232 ranks8232 :=
  saved8232_0020.completes state8232_0020 (by decide +kernel)

private def state8232_0021 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],213123072⟩

private def saved8232_0021 : PriceSearch.Saved ledger8232 ranks8232 :=
  PriceSearch.Saved.insert state8232_0017 verified8232_0017 (
    PriceSearch.Saved.empty ledger8232 ranks8232)

private theorem verified8232_0021 : state8232_0021.Tested ledger8232 ranks8232 :=
  saved8232_0021.completes state8232_0021 (by decide +kernel)

private def state8232_0022 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,5)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified8232_0022 : state8232_0022.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0023 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,6)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified8232_0023 : state8232_0023.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0024 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,2)],[0,2,3,4,5,6,7],201326592⟩

private theorem verified8232_0024 : state8232_0024.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0025 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,4)],[0,2,3,4,5,6,7],205258752⟩

private def saved8232_0025 : PriceSearch.Saved ledger8232 ranks8232 :=
  PriceSearch.Saved.insert state8232_0018 verified8232_0018 (
    PriceSearch.Saved.empty ledger8232 ranks8232)

private theorem verified8232_0025 : state8232_0025.Tested ledger8232 ranks8232 :=
  saved8232_0025.completes state8232_0025 (by decide +kernel)

private def state8232_0026 : PriceSearch.SearchPosition := ⟨7,8,[(1,0,7)],[0,2,3,4,5,6,7],205258752⟩

private theorem verified8232_0026 : state8232_0026.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0027 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,3)],[0,2,3,4,5,6,7],158072832⟩

private theorem verified8232_0027 : state8232_0027.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0028 : PriceSearch.SearchPosition := ⟨7,8,[(1,7,3)],[0,2,3,4,5,6,7],154140672⟩

private theorem verified8232_0028 : state8232_0028.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0029 : PriceSearch.SearchPosition := ⟨7,8,[(1,4,3)],[0,2,3,4,5,6,7],154140672⟩

private theorem verified8232_0029 : state8232_0029.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0030 : PriceSearch.SearchPosition := ⟨7,8,[(1,6,3)],[0,2,3,4,5,6,7],154140672⟩

private theorem verified8232_0030 : state8232_0030.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0031 : PriceSearch.SearchPosition := ⟨7,8,[(1,5,3)],[0,2,3,4,5,6,7],154140672⟩

private theorem verified8232_0031 : state8232_0031.Tested ledger8232 ranks8232 :=
  by decide +kernel

private def state8232_0032 : PriceSearch.SearchPosition := ledger8232.rootPosition

private def saved8232_0032 : PriceSearch.Saved ledger8232 ranks8232 :=
  PriceSearch.Saved.insert state8232_0019 verified8232_0019 (
    PriceSearch.Saved.insert state8232_0020 verified8232_0020 (
    PriceSearch.Saved.insert state8232_0021 verified8232_0021 (
    PriceSearch.Saved.insert state8232_0022 verified8232_0022 (
    PriceSearch.Saved.insert state8232_0023 verified8232_0023 (
    PriceSearch.Saved.insert state8232_0024 verified8232_0024 (
    PriceSearch.Saved.insert state8232_0025 verified8232_0025 (
    PriceSearch.Saved.insert state8232_0026 verified8232_0026 (
    PriceSearch.Saved.insert state8232_0027 verified8232_0027 (
    PriceSearch.Saved.insert state8232_0028 verified8232_0028 (
    PriceSearch.Saved.insert state8232_0029 verified8232_0029 (
    PriceSearch.Saved.insert state8232_0030 verified8232_0030 (
    PriceSearch.Saved.insert state8232_0031 verified8232_0031 (
    PriceSearch.Saved.empty ledger8232 ranks8232)))))))))))))

private theorem verified8232_0032 : state8232_0032.Tested ledger8232 ranks8232 :=
  saved8232_0032.completes state8232_0032 (by decide +kernel)

theorem covered8232 : ledger8232.Certificate :=
  ledger8232.certificate_search ranks8232 checkedHeader8232 verified8232_0032

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8247 : ledger8247.sortedSlot ranks8247 0=true :=
  by decide +kernel

private theorem ordered_1_8247 : ledger8247.sortedSlot ranks8247 1=true :=
  by decide +kernel

private theorem ordered_2_8247 : ledger8247.sortedSlot ranks8247 2=true :=
  by decide +kernel

private theorem ordered_3_8247 : ledger8247.sortedSlot ranks8247 3=true :=
  by decide +kernel

private theorem ordered_4_8247 : ledger8247.sortedSlot ranks8247 4=true :=
  by decide +kernel

private theorem ordered_5_8247 : ledger8247.sortedSlot ranks8247 5=true :=
  by decide +kernel

private theorem ordered_6_8247 : ledger8247.sortedSlot ranks8247 6=true :=
  by decide +kernel

private theorem ordered_7_8247 : ledger8247.sortedSlot ranks8247 7=true :=
  by decide +kernel

private theorem names_0_8247 : ledger8247.coveredSlot ranks8247 0=true :=
  by decide +kernel

private theorem names_1_8247 : ledger8247.coveredSlot ranks8247 1=true :=
  by decide +kernel

private theorem names_2_8247 : ledger8247.coveredSlot ranks8247 2=true :=
  by decide +kernel

private theorem names_3_8247 : ledger8247.coveredSlot ranks8247 3=true :=
  by decide +kernel

private theorem names_4_8247 : ledger8247.coveredSlot ranks8247 4=true :=
  by decide +kernel

private theorem names_5_8247 : ledger8247.coveredSlot ranks8247 5=true :=
  by decide +kernel

private theorem names_6_8247 : ledger8247.coveredSlot ranks8247 6=true :=
  by decide +kernel

private theorem names_7_8247 : ledger8247.coveredSlot ranks8247 7=true :=
  by decide +kernel

private theorem checkedSlots8247 : ledger8247.slotChecks ranks8247=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8247.sortedSlot ranks8247 u && ledger8247.coveredSlot ranks8247 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8247,names_0_8247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8247,names_1_8247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8247,names_2_8247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8247,names_3_8247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8247,names_4_8247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8247,names_5_8247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8247,names_6_8247⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8247,names_7_8247⟩)

private theorem pairs0_8247 : (List.finRange 8).all (ledger8247.rawTestPair ranks8247 0)=true :=
  by decide +kernel

private theorem pairs1_8247 : (List.finRange 8).all (ledger8247.rawTestPair ranks8247 1)=true :=
  by decide +kernel

private theorem pairs2_8247 : (List.finRange 8).all (ledger8247.rawTestPair ranks8247 2)=true :=
  by decide +kernel

private theorem pairs3_8247 : (List.finRange 8).all (ledger8247.rawTestPair ranks8247 3)=true :=
  by decide +kernel

private theorem pairs4_8247 : (List.finRange 8).all (ledger8247.rawTestPair ranks8247 4)=true :=
  by decide +kernel

private theorem pairs5_8247 : (List.finRange 8).all (ledger8247.rawTestPair ranks8247 5)=true :=
  by decide +kernel

private theorem pairs6_8247 : (List.finRange 8).all (ledger8247.rawTestPair ranks8247 6)=true :=
  by decide +kernel

private theorem pairs7_8247 : (List.finRange 8).all (ledger8247.rawTestPair ranks8247 7)=true :=
  by decide +kernel

private theorem tail_0_8247 : ledger8247.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8247 : ledger8247.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8247 : ledger8247.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8247 : ledger8247.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8247 : ledger8247.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8247 : ledger8247.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8247 : ledger8247.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8247 : ledger8247.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8247 : ledger8247.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8247 : ledger8247.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8247 : ledger8247.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8247 : ledger8247.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8247 : ledger8247.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8247 : ledger8247.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8247 : ledger8247.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8247 : ledger8247.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8247 : ledger8247.searchHeader ranks8247=true :=
  ledger8247.header_of_parts ranks8247 checkedSlots8247
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8247.rawTestPair ranks8247 u)) pairs0_8247 pairs1_8247 pairs2_8247 pairs3_8247 pairs4_8247 pairs5_8247 pairs6_8247 pairs7_8247)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8247.tailWindow) tail_0_8247 tail_1_8247 tail_2_8247 tail_3_8247 tail_4_8247 tail_5_8247 tail_6_8247 tail_7_8247 tail_8_8247 tail_9_8247 tail_10_8247 tail_11_8247 tail_12_8247 tail_13_8247 tail_14_8247 tail_15_8247)

theorem covered8247 : ledger8247.Certificate :=
  ledger8247.certificate_search ranks8247 checkedHeader8247 (by decide +kernel)

private theorem ordered_0_8245 : ledger8245.sortedSlot ranks8245 0=true :=
  by decide +kernel

private theorem ordered_1_8245 : ledger8245.sortedSlot ranks8245 1=true :=
  by decide +kernel

private theorem ordered_2_8245 : ledger8245.sortedSlot ranks8245 2=true :=
  by decide +kernel

private theorem ordered_3_8245 : ledger8245.sortedSlot ranks8245 3=true :=
  by decide +kernel

private theorem ordered_4_8245 : ledger8245.sortedSlot ranks8245 4=true :=
  by decide +kernel

private theorem ordered_5_8245 : ledger8245.sortedSlot ranks8245 5=true :=
  by decide +kernel

private theorem ordered_6_8245 : ledger8245.sortedSlot ranks8245 6=true :=
  by decide +kernel

private theorem ordered_7_8245 : ledger8245.sortedSlot ranks8245 7=true :=
  by decide +kernel

private theorem names_0_8245 : ledger8245.coveredSlot ranks8245 0=true :=
  by decide +kernel

private theorem names_1_8245 : ledger8245.coveredSlot ranks8245 1=true :=
  by decide +kernel

private theorem names_2_8245 : ledger8245.coveredSlot ranks8245 2=true :=
  by decide +kernel

private theorem names_3_8245 : ledger8245.coveredSlot ranks8245 3=true :=
  by decide +kernel

private theorem names_4_8245 : ledger8245.coveredSlot ranks8245 4=true :=
  by decide +kernel

private theorem names_5_8245 : ledger8245.coveredSlot ranks8245 5=true :=
  by decide +kernel

private theorem names_6_8245 : ledger8245.coveredSlot ranks8245 6=true :=
  by decide +kernel

private theorem names_7_8245 : ledger8245.coveredSlot ranks8245 7=true :=
  by decide +kernel

private theorem checkedSlots8245 : ledger8245.slotChecks ranks8245=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8245.sortedSlot ranks8245 u && ledger8245.coveredSlot ranks8245 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8245,names_0_8245⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8245,names_1_8245⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8245,names_2_8245⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8245,names_3_8245⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8245,names_4_8245⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8245,names_5_8245⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8245,names_6_8245⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8245,names_7_8245⟩)

private theorem pair0_1_8245 : ledger8245.rawTestPair ranks8245 0 1=true :=
  by decide +kernel

private theorem pair0_2_8245 : ledger8245.rawTestPair ranks8245 0 2=true :=
  by decide +kernel

private theorem pair0_4_8245 : ledger8245.rawTestPair ranks8245 0 4=true :=
  by decide +kernel

private theorem pair0_5_8245 : ledger8245.rawTestPair ranks8245 0 5=true :=
  by decide +kernel

private theorem pair0_6_8245 : ledger8245.rawTestPair ranks8245 0 6=true :=
  by decide +kernel

private theorem pair0_7_8245 : ledger8245.rawTestPair ranks8245 0 7=true :=
  by decide +kernel

private theorem pairs0_8245 : (List.finRange 8).all (ledger8245.rawTestPair ranks8245 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8245.rawTestPair ranks8245 0)
    (by decide +kernel) pair0_1_8245 pair0_2_8245 (by decide +kernel) pair0_4_8245 pair0_5_8245 pair0_6_8245 pair0_7_8245

private theorem pairs1_8245 : (List.finRange 8).all (ledger8245.rawTestPair ranks8245 1)=true :=
  by decide +kernel

private theorem pairs2_8245 : (List.finRange 8).all (ledger8245.rawTestPair ranks8245 2)=true :=
  by decide +kernel

private theorem pairs3_8245 : (List.finRange 8).all (ledger8245.rawTestPair ranks8245 3)=true :=
  by decide +kernel

private theorem pairs4_8245 : (List.finRange 8).all (ledger8245.rawTestPair ranks8245 4)=true :=
  by decide +kernel

private theorem pairs5_8245 : (List.finRange 8).all (ledger8245.rawTestPair ranks8245 5)=true :=
  by decide +kernel

private theorem pairs6_8245 : (List.finRange 8).all (ledger8245.rawTestPair ranks8245 6)=true :=
  by decide +kernel

private theorem pairs7_8245 : (List.finRange 8).all (ledger8245.rawTestPair ranks8245 7)=true :=
  by decide +kernel

private theorem tail_0_8245 : ledger8245.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8245 : ledger8245.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8245 : ledger8245.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8245 : ledger8245.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8245 : ledger8245.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8245 : ledger8245.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8245 : ledger8245.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8245 : ledger8245.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8245 : ledger8245.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8245 : ledger8245.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8245 : ledger8245.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8245 : ledger8245.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8245 : ledger8245.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8245 : ledger8245.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8245 : ledger8245.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8245 : ledger8245.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8245 : ledger8245.searchHeader ranks8245=true :=
  ledger8245.header_of_parts ranks8245 checkedSlots8245
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8245.rawTestPair ranks8245 u)) pairs0_8245 pairs1_8245 pairs2_8245 pairs3_8245 pairs4_8245 pairs5_8245 pairs6_8245 pairs7_8245)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8245.tailWindow) tail_0_8245 tail_1_8245 tail_2_8245 tail_3_8245 tail_4_8245 tail_5_8245 tail_6_8245 tail_7_8245 tail_8_8245 tail_9_8245 tail_10_8245 tail_11_8245 tail_12_8245 tail_13_8245 tail_14_8245 tail_15_8245)

private def state8245_0000 : PriceSearch.SearchPosition := ledger8245.rootPosition

private theorem verified8245_0000 : state8245_0000.Tested ledger8245 ranks8245 :=
  by decide +kernel

theorem covered8245 : ledger8245.Certificate :=
  ledger8245.certificate_search ranks8245 checkedHeader8245 verified8245_0000

private theorem ordered_0_8242 : ledger8242.sortedSlot ranks8242 0=true :=
  by decide +kernel

private theorem ordered_1_8242 : ledger8242.sortedSlot ranks8242 1=true :=
  by decide +kernel

private theorem ordered_2_8242 : ledger8242.sortedSlot ranks8242 2=true :=
  by decide +kernel

private theorem ordered_3_8242 : ledger8242.sortedSlot ranks8242 3=true :=
  by decide +kernel

private theorem ordered_4_8242 : ledger8242.sortedSlot ranks8242 4=true :=
  by decide +kernel

private theorem ordered_5_8242 : ledger8242.sortedSlot ranks8242 5=true :=
  by decide +kernel

private theorem ordered_6_8242 : ledger8242.sortedSlot ranks8242 6=true :=
  by decide +kernel

private theorem ordered_7_8242 : ledger8242.sortedSlot ranks8242 7=true :=
  by decide +kernel

private theorem names_0_8242 : ledger8242.coveredSlot ranks8242 0=true :=
  by decide +kernel

private theorem names_1_8242 : ledger8242.coveredSlot ranks8242 1=true :=
  by decide +kernel

private theorem names_2_8242 : ledger8242.coveredSlot ranks8242 2=true :=
  by decide +kernel

private theorem names_3_8242 : ledger8242.coveredSlot ranks8242 3=true :=
  by decide +kernel

private theorem names_4_8242 : ledger8242.coveredSlot ranks8242 4=true :=
  by decide +kernel

private theorem names_5_8242 : ledger8242.coveredSlot ranks8242 5=true :=
  by decide +kernel

private theorem names_6_8242 : ledger8242.coveredSlot ranks8242 6=true :=
  by decide +kernel

private theorem names_7_8242 : ledger8242.coveredSlot ranks8242 7=true :=
  by decide +kernel

private theorem checkedSlots8242 : ledger8242.slotChecks ranks8242=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8242.sortedSlot ranks8242 u && ledger8242.coveredSlot ranks8242 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8242,names_0_8242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8242,names_1_8242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8242,names_2_8242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8242,names_3_8242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8242,names_4_8242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8242,names_5_8242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8242,names_6_8242⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8242,names_7_8242⟩)

private theorem pair0_2_8242 : ledger8242.rawTestPair ranks8242 0 2=true :=
  by decide +kernel

private theorem pair0_4_8242 : ledger8242.rawTestPair ranks8242 0 4=true :=
  by decide +kernel

private theorem pair0_6_8242 : ledger8242.rawTestPair ranks8242 0 6=true :=
  by decide +kernel

private theorem pairs0_8242 : (List.finRange 8).all (ledger8242.rawTestPair ranks8242 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8242.rawTestPair ranks8242 0)
    (by decide +kernel) (by decide +kernel) pair0_2_8242 (by decide +kernel) pair0_4_8242 (by decide +kernel) pair0_6_8242 (by decide +kernel)

private theorem pairs1_8242 : (List.finRange 8).all (ledger8242.rawTestPair ranks8242 1)=true :=
  by decide +kernel

private theorem pairs2_8242 : (List.finRange 8).all (ledger8242.rawTestPair ranks8242 2)=true :=
  by decide +kernel

private theorem pairs3_8242 : (List.finRange 8).all (ledger8242.rawTestPair ranks8242 3)=true :=
  by decide +kernel

private theorem pairs4_8242 : (List.finRange 8).all (ledger8242.rawTestPair ranks8242 4)=true :=
  by decide +kernel

private theorem pairs5_8242 : (List.finRange 8).all (ledger8242.rawTestPair ranks8242 5)=true :=
  by decide +kernel

private theorem pairs6_8242 : (List.finRange 8).all (ledger8242.rawTestPair ranks8242 6)=true :=
  by decide +kernel

private theorem pairs7_8242 : (List.finRange 8).all (ledger8242.rawTestPair ranks8242 7)=true :=
  by decide +kernel

private theorem tail_0_8242 : ledger8242.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8242 : ledger8242.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8242 : ledger8242.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8242 : ledger8242.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8242 : ledger8242.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8242 : ledger8242.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8242 : ledger8242.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8242 : ledger8242.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8242 : ledger8242.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8242 : ledger8242.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8242 : ledger8242.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8242 : ledger8242.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8242 : ledger8242.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8242 : ledger8242.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8242 : ledger8242.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8242 : ledger8242.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8242 : ledger8242.searchHeader ranks8242=true :=
  ledger8242.header_of_parts ranks8242 checkedSlots8242
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8242.rawTestPair ranks8242 u)) pairs0_8242 pairs1_8242 pairs2_8242 pairs3_8242 pairs4_8242 pairs5_8242 pairs6_8242 pairs7_8242)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8242.tailWindow) tail_0_8242 tail_1_8242 tail_2_8242 tail_3_8242 tail_4_8242 tail_5_8242 tail_6_8242 tail_7_8242 tail_8_8242 tail_9_8242 tail_10_8242 tail_11_8242 tail_12_8242 tail_13_8242 tail_14_8242 tail_15_8242)

private def state8242_0000 : PriceSearch.SearchPosition := ⟨6,8,[(2,1,3),(6,1,6)],[0,1,3,4,5,7],477233152⟩

private theorem verified8242_0000 : state8242_0000.Tested ledger8242 ranks8242 :=
  by decide +kernel

private def state8242_0001 : PriceSearch.SearchPosition := ⟨7,8,[(2,1,3)],[0,1,3,4,5,6,7],250806272⟩

private def saved8242_0001 : PriceSearch.Saved ledger8242 ranks8242 :=
  PriceSearch.Saved.insert state8242_0000 verified8242_0000 (
    PriceSearch.Saved.empty ledger8242 ranks8242)

private theorem verified8242_0001 : state8242_0001.Tested ledger8242 ranks8242 :=
  saved8242_0001.completes state8242_0001 (by decide +kernel)

private def state8242_0002 : PriceSearch.SearchPosition := ledger8242.rootPosition

private def saved8242_0002 : PriceSearch.Saved ledger8242 ranks8242 :=
  PriceSearch.Saved.insert state8242_0001 verified8242_0001 (
    PriceSearch.Saved.empty ledger8242 ranks8242)

private theorem verified8242_0002 : state8242_0002.Tested ledger8242 ranks8242 :=
  saved8242_0002.completes state8242_0002 (by decide +kernel)

theorem covered8242 : ledger8242.Certificate :=
  ledger8242.certificate_search ranks8242 checkedHeader8242 verified8242_0002

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8248 : ledger8248.sortedSlot ranks8248 0=true :=
  by decide +kernel

private theorem ordered_1_8248 : ledger8248.sortedSlot ranks8248 1=true :=
  by decide +kernel

private theorem ordered_2_8248 : ledger8248.sortedSlot ranks8248 2=true :=
  by decide +kernel

private theorem ordered_3_8248 : ledger8248.sortedSlot ranks8248 3=true :=
  by decide +kernel

private theorem ordered_4_8248 : ledger8248.sortedSlot ranks8248 4=true :=
  by decide +kernel

private theorem ordered_5_8248 : ledger8248.sortedSlot ranks8248 5=true :=
  by decide +kernel

private theorem ordered_6_8248 : ledger8248.sortedSlot ranks8248 6=true :=
  by decide +kernel

private theorem ordered_7_8248 : ledger8248.sortedSlot ranks8248 7=true :=
  by decide +kernel

private theorem names_0_8248 : ledger8248.coveredSlot ranks8248 0=true :=
  by decide +kernel

private theorem names_1_8248 : ledger8248.coveredSlot ranks8248 1=true :=
  by decide +kernel

private theorem names_2_8248 : ledger8248.coveredSlot ranks8248 2=true :=
  by decide +kernel

private theorem names_3_8248 : ledger8248.coveredSlot ranks8248 3=true :=
  by decide +kernel

private theorem names_4_8248 : ledger8248.coveredSlot ranks8248 4=true :=
  by decide +kernel

private theorem names_5_8248 : ledger8248.coveredSlot ranks8248 5=true :=
  by decide +kernel

private theorem names_6_8248 : ledger8248.coveredSlot ranks8248 6=true :=
  by decide +kernel

private theorem names_7_8248 : ledger8248.coveredSlot ranks8248 7=true :=
  by decide +kernel

private theorem checkedSlots8248 : ledger8248.slotChecks ranks8248=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8248.sortedSlot ranks8248 u && ledger8248.coveredSlot ranks8248 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8248,names_0_8248⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8248,names_1_8248⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8248,names_2_8248⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8248,names_3_8248⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8248,names_4_8248⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8248,names_5_8248⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8248,names_6_8248⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8248,names_7_8248⟩)

private theorem pair0_1_8248 : ledger8248.rawTestPair ranks8248 0 1=true :=
  by decide +kernel

private theorem pair0_2_8248 : ledger8248.rawTestPair ranks8248 0 2=true :=
  by decide +kernel

private theorem pair0_3_8248 : ledger8248.rawTestPair ranks8248 0 3=true :=
  by decide +kernel

private theorem pair0_4_8248 : ledger8248.rawTestPair ranks8248 0 4=true :=
  by decide +kernel

private theorem pair0_5_8248 : ledger8248.rawTestPair ranks8248 0 5=true :=
  by decide +kernel

private theorem pair0_6_8248 : ledger8248.rawTestPair ranks8248 0 6=true :=
  by decide +kernel

private theorem pair0_7_8248 : ledger8248.rawTestPair ranks8248 0 7=true :=
  by decide +kernel

private theorem pairs0_8248 : (List.finRange 8).all (ledger8248.rawTestPair ranks8248 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8248.rawTestPair ranks8248 0)
    (by decide +kernel) pair0_1_8248 pair0_2_8248 pair0_3_8248 pair0_4_8248 pair0_5_8248 pair0_6_8248 pair0_7_8248

private theorem pairs1_8248 : (List.finRange 8).all (ledger8248.rawTestPair ranks8248 1)=true :=
  by decide +kernel

private theorem pairs2_8248 : (List.finRange 8).all (ledger8248.rawTestPair ranks8248 2)=true :=
  by decide +kernel

private theorem pairs3_8248 : (List.finRange 8).all (ledger8248.rawTestPair ranks8248 3)=true :=
  by decide +kernel

private theorem pairs4_8248 : (List.finRange 8).all (ledger8248.rawTestPair ranks8248 4)=true :=
  by decide +kernel

private theorem pairs5_8248 : (List.finRange 8).all (ledger8248.rawTestPair ranks8248 5)=true :=
  by decide +kernel

private theorem pairs6_8248 : (List.finRange 8).all (ledger8248.rawTestPair ranks8248 6)=true :=
  by decide +kernel

private theorem pairs7_8248 : (List.finRange 8).all (ledger8248.rawTestPair ranks8248 7)=true :=
  by decide +kernel

private theorem tail_0_8248 : ledger8248.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8248 : ledger8248.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8248 : ledger8248.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8248 : ledger8248.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8248 : ledger8248.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8248 : ledger8248.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8248 : ledger8248.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8248 : ledger8248.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8248 : ledger8248.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8248 : ledger8248.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8248 : ledger8248.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8248 : ledger8248.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8248 : ledger8248.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8248 : ledger8248.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8248 : ledger8248.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8248 : ledger8248.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8248 : ledger8248.searchHeader ranks8248=true :=
  ledger8248.header_of_parts ranks8248 checkedSlots8248
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8248.rawTestPair ranks8248 u)) pairs0_8248 pairs1_8248 pairs2_8248 pairs3_8248 pairs4_8248 pairs5_8248 pairs6_8248 pairs7_8248)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8248.tailWindow) tail_0_8248 tail_1_8248 tail_2_8248 tail_3_8248 tail_4_8248 tail_5_8248 tail_6_8248 tail_7_8248 tail_8_8248 tail_9_8248 tail_10_8248 tail_11_8248 tail_12_8248 tail_13_8248 tail_14_8248 tail_15_8248)

private def state8248_0000 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,8),(2,1,3)],[0,1,3,4,6,7],443756544⟩

private theorem verified8248_0000 : state8248_0000.Tested ledger8248 ranks8248 :=
  by decide +kernel

private def state8248_0001 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,8)],[0,1,2,3,4,6,7],242393088⟩

private def saved8248_0001 : PriceSearch.Saved ledger8248 ranks8248 :=
  PriceSearch.Saved.insert state8248_0000 verified8248_0000 (
    PriceSearch.Saved.empty ledger8248 ranks8248)

private theorem verified8248_0001 : state8248_0001.Tested ledger8248 ranks8248 :=
  saved8248_0001.completes state8248_0001 (by decide +kernel)

private def state8248_0002 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,9)],[0,1,2,3,4,6,7],224538624⟩

private theorem verified8248_0002 : state8248_0002.Tested ledger8248 ranks8248 :=
  by decide +kernel

private def state8248_0003 : PriceSearch.SearchPosition := ⟨7,12,[(5,0,11)],[0,1,2,3,4,6,7],203126784⟩

private theorem verified8248_0003 : state8248_0003.Tested ledger8248 ranks8248 :=
  by decide +kernel

private def state8248_0004 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,2)],[0,1,2,3,4,6,7],199163904⟩

private theorem verified8248_0004 : state8248_0004.Tested ledger8248 ranks8248 :=
  by decide +kernel

private def state8248_0005 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,5)],[0,1,2,3,4,6,7],198242304⟩

private theorem verified8248_0005 : state8248_0005.Tested ledger8248 ranks8248 :=
  by decide +kernel

private def state8248_0006 : PriceSearch.SearchPosition := ledger8248.rootPosition

private def saved8248_0006 : PriceSearch.Saved ledger8248 ranks8248 :=
  PriceSearch.Saved.insert state8248_0001 verified8248_0001 (
    PriceSearch.Saved.insert state8248_0002 verified8248_0002 (
    PriceSearch.Saved.insert state8248_0003 verified8248_0003 (
    PriceSearch.Saved.insert state8248_0004 verified8248_0004 (
    PriceSearch.Saved.insert state8248_0005 verified8248_0005 (
    PriceSearch.Saved.empty ledger8248 ranks8248)))))

private theorem verified8248_0006 : state8248_0006.Tested ledger8248 ranks8248 :=
  saved8248_0006.completes state8248_0006 (by decide +kernel)

theorem covered8248 : ledger8248.Certificate :=
  ledger8248.certificate_search ranks8248 checkedHeader8248 verified8248_0006

end Levine.BookPair.PriceChecks
