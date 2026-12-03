import Levine.BookPairPriceData.Part027
import Levine.BookPairPriceData.Part028
import Levine.BookPairPriceData.Part029
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part027
import Levine.BookPairPriceRankData.Part028
import Levine.BookPairPriceRankData.Part029
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0199_0000 : PriceSearch.SearchPosition := ⟨1,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,9)],[2],1542889472⟩

theorem verified0199_0000 : state0199_0000.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0001 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,4)],[2],1582661632⟩

theorem verified0199_0001 : state0199_0001.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0002 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,8)],[2],1538916352⟩

theorem verified0199_0002 : state0199_0002.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0003 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,6)],[2],1538916352⟩

theorem verified0199_0003 : state0199_0003.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0004 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,5)],[2],1538670592⟩

theorem verified0199_0004 : state0199_0004.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0005 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,7)],[2],1535213568⟩

theorem verified0199_0005 : state0199_0005.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0006 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3)],[2,7],1393508352⟩

private def saved0199_0006 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0000 verified0199_0000 (
    PriceSearch.Saved.insert state0199_0001 verified0199_0001 (
    PriceSearch.Saved.insert state0199_0002 verified0199_0002 (
    PriceSearch.Saved.insert state0199_0003 verified0199_0003 (
    PriceSearch.Saved.insert state0199_0004 verified0199_0004 (
    PriceSearch.Saved.insert state0199_0005 verified0199_0005 (
    PriceSearch.Saved.empty ledger0199 ranks0199))))))

theorem verified0199_0006 : state0199_0006.Tested ledger0199 ranks0199 :=
  saved0199_0006.completes state0199_0006 (by decide +kernel)

def state0199_0007 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,9)],[2,7],1331085312⟩

theorem verified0199_0007 : state0199_0007.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0008 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,7)],[2,7],1328545792⟩

theorem verified0199_0008 : state0199_0008.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0009 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,6)],[2,7],1326006272⟩

theorem verified0199_0009 : state0199_0009.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0010 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,5)],[2,7],1326252032⟩

theorem verified0199_0010 : state0199_0010.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0011 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,8)],[2,7],1324720128⟩

theorem verified0199_0011 : state0199_0011.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0012 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,4)],[2,7],1321009152⟩

theorem verified0199_0012 : state0199_0012.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0013 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,2)],[2,7],1307328512⟩

theorem verified0199_0013 : state0199_0013.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0014 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,9),(6,1,3)],[2,7],1331085312⟩

theorem verified0199_0014 : state0199_0014.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0015 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3)],[2,6,7],1175273472⟩

private def saved0199_0015 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0006 verified0199_0006 (
    PriceSearch.Saved.insert state0199_0007 verified0199_0007 (
    PriceSearch.Saved.insert state0199_0008 verified0199_0008 (
    PriceSearch.Saved.insert state0199_0009 verified0199_0009 (
    PriceSearch.Saved.insert state0199_0010 verified0199_0010 (
    PriceSearch.Saved.insert state0199_0011 verified0199_0011 (
    PriceSearch.Saved.insert state0199_0012 verified0199_0012 (
    PriceSearch.Saved.insert state0199_0013 verified0199_0013 (
    PriceSearch.Saved.empty ledger0199 ranks0199))))))))

theorem verified0199_0015 : state0199_0015.Tested ledger0199 ranks0199 :=
  saved0199_0015.completes state0199_0015 (by decide +kernel)

def state0199_0016 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,7)],[2,6,7],1131429888⟩

theorem verified0199_0016 : state0199_0016.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0017 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,6)],[2,6,7],1130323968⟩

theorem verified0199_0017 : state0199_0017.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0018 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,8)],[2,6,7],1125900288⟩

theorem verified0199_0018 : state0199_0018.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0019 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,5)],[2,6,7],1129095168⟩

theorem verified0199_0019 : state0199_0019.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0020 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,9)],[2,6,7],1136590848⟩

private def saved0199_0020 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0014 verified0199_0014 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0020 : state0199_0020.Tested ledger0199 ranks0199 :=
  saved0199_0020.completes state0199_0020 (by decide +kernel)

def state0199_0021 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,4)],[2,6,7],1123172352⟩

theorem verified0199_0021 : state0199_0021.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0022 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,2)],[2,6,7],1107853312⟩

theorem verified0199_0022 : state0199_0022.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0023 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,1)],[2,6,7],1128726528⟩

theorem verified0199_0023 : state0199_0023.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0024 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,9,3)],[2,6,7],1075290112⟩

theorem verified0199_0024 : state0199_0024.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0025 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,2,3)],[2,6,7],1092354048⟩

theorem verified0199_0025 : state0199_0025.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0026 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,9),(6,1,3),(5,0,3)],[2,7],1362751488⟩

theorem verified0199_0026 : state0199_0026.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0027 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,9),(6,1,3)],[2,5,7],1136345088⟩

private def saved0199_0027 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0026 verified0199_0026 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0027 : state0199_0027.Tested ledger0199 ranks0199 :=
  saved0199_0027.completes state0199_0027 (by decide +kernel)

def state0199_0028 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,8),(5,0,3)],[2,6,7],1131429888⟩

theorem verified0199_0028 : state0199_0028.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0029 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,6),(6,1,3)],[2,5,7],1131798528⟩

theorem verified0199_0029 : state0199_0029.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0030 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,5),(6,1,3)],[2,5,7],1128603648⟩

theorem verified0199_0030 : state0199_0030.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0031 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,0),(5,0,3)],[2,6,7],1128726528⟩

theorem verified0199_0031 : state0199_0031.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0032 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,7),(5,0,3)],[2,6,7],1125900288⟩

theorem verified0199_0032 : state0199_0032.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0033 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,9)],[2,5,6,7],921735168⟩

private def saved0199_0033 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0027 verified0199_0027 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0033 : state0199_0033.Tested ledger0199 ranks0199 :=
  saved0199_0033.completes state0199_0033 (by decide +kernel)

def state0199_0034 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4)],[2,5,6,7],976945152⟩

private def saved0199_0034 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0015 verified0199_0015 (
    PriceSearch.Saved.insert state0199_0016 verified0199_0016 (
    PriceSearch.Saved.insert state0199_0017 verified0199_0017 (
    PriceSearch.Saved.insert state0199_0018 verified0199_0018 (
    PriceSearch.Saved.insert state0199_0019 verified0199_0019 (
    PriceSearch.Saved.insert state0199_0020 verified0199_0020 (
    PriceSearch.Saved.insert state0199_0021 verified0199_0021 (
    PriceSearch.Saved.insert state0199_0022 verified0199_0022 (
    PriceSearch.Saved.insert state0199_0023 verified0199_0023 (
    PriceSearch.Saved.insert state0199_0024 verified0199_0024 (
    PriceSearch.Saved.insert state0199_0025 verified0199_0025 (
    PriceSearch.Saved.empty ledger0199 ranks0199)))))))))))

theorem verified0199_0034 : state0199_0034.Tested ledger0199 ranks0199 :=
  saved0199_0034.completes state0199_0034 (by decide +kernel)

def state0199_0035 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,3)],[2,5,6,7],911900672⟩

theorem verified0199_0035 : state0199_0035.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0036 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,6)],[2,5,6,7],921567232⟩

private def saved0199_0036 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0029 verified0199_0029 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0036 : state0199_0036.Tested ledger0199 ranks0199 :=
  saved0199_0036.completes state0199_0036 (by decide +kernel)

def state0199_0037 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,8)],[2,5,6,7],918601728⟩

private def saved0199_0037 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0028 verified0199_0028 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0037 : state0199_0037.Tested ledger0199 ranks0199 :=
  saved0199_0037.completes state0199_0037 (by decide +kernel)

def state0199_0038 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,0)],[2,5,6,7],911474688⟩

private def saved0199_0038 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0031 verified0199_0031 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0038 : state0199_0038.Tested ledger0199 ranks0199 :=
  saved0199_0038.completes state0199_0038 (by decide +kernel)

def state0199_0039 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,5)],[2,5,6,7],913809408⟩

private def saved0199_0039 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0030 verified0199_0030 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0039 : state0199_0039.Tested ledger0199 ranks0199 :=
  saved0199_0039.completes state0199_0039 (by decide +kernel)

def state0199_0040 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,2)],[2,5,6,7],913809408⟩

theorem verified0199_0040 : state0199_0040.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0041 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,7)],[2,5,6,7],910368768⟩

private def saved0199_0041 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0032 verified0199_0032 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0041 : state0199_0041.Tested ledger0199 ranks0199 :=
  saved0199_0041.completes state0199_0041 (by decide +kernel)

def state0199_0042 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,4)],[2,5,6,7],868687872⟩

theorem verified0199_0042 : state0199_0042.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0043 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,4)],[2,5,6,7],859144192⟩

theorem verified0199_0043 : state0199_0043.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0044 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,6,4)],[2,5,6,7],863649792⟩

theorem verified0199_0044 : state0199_0044.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0045 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,2,4)],[2,5,6,7],861437952⟩

theorem verified0199_0045 : state0199_0045.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0046 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,5,4)],[2,5,6,7],861437952⟩

theorem verified0199_0046 : state0199_0046.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0047 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,7,4)],[2,5,6,7],861683712⟩

theorem verified0199_0047 : state0199_0047.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0048 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,8,4)],[2,5,6,7],858898432⟩

theorem verified0199_0048 : state0199_0048.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0049 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,0,4)],[2,5,6,7],851116032⟩

theorem verified0199_0049 : state0199_0049.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0050 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,8)],[2,5,6,7],808992768⟩

theorem verified0199_0050 : state0199_0050.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0051 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,0)],[2,5,6,7],811266048⟩

theorem verified0199_0051 : state0199_0051.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0052 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,5)],[2,5,6,7],805122048⟩

theorem verified0199_0052 : state0199_0052.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0053 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,2)],[2,5,6,7],806965248⟩

theorem verified0199_0053 : state0199_0053.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0054 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(3,0,2),(0,1,2),(4,9,10)],[2,5,6,7],803586048⟩

theorem verified0199_0054 : state0199_0054.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0055 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,3,9)],[2,5,6,7],809852928⟩

theorem verified0199_0055 : state0199_0055.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0056 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,6,8)],[2,5,6,7],808501248⟩

theorem verified0199_0056 : state0199_0056.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0057 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,6,0)],[2,5,6,7],807763968⟩

theorem verified0199_0057 : state0199_0057.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0058 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,6,7)],[2,5,6,7],806166528⟩

theorem verified0199_0058 : state0199_0058.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0059 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,7,6)],[2,5,6,7],806289408⟩

theorem verified0199_0059 : state0199_0059.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0060 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,7)],[2,5,6,7],803340288⟩

theorem verified0199_0060 : state0199_0060.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0061 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,2)],[2,5,6,7],814891008⟩

theorem verified0199_0061 : state0199_0061.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0062 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,6)],[2,5,6,7],803401728⟩

theorem verified0199_0062 : state0199_0062.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0063 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,0)],[2,5,6,7],814891008⟩

theorem verified0199_0063 : state0199_0063.Tested ledger0199 ranks0199 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0199_0064 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,6,9)],[2,5,6,7],803770368⟩

theorem verified0199_0064 : state0199_0064.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0065 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,7,8)],[2,5,6,7],804323328⟩

theorem verified0199_0065 : state0199_0065.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0066 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,8)],[2,5,6,7],811450368⟩

theorem verified0199_0066 : state0199_0066.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0067 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,7,9)],[2,5,6,7],803831808⟩

theorem verified0199_0067 : state0199_0067.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0068 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,5)],[2,5,6,7],810713088⟩

theorem verified0199_0068 : state0199_0068.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0069 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,6)],[2,5,6,7],808992768⟩

theorem verified0199_0069 : state0199_0069.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0070 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,7)],[2,5,6,7],804569088⟩

theorem verified0199_0070 : state0199_0070.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0071 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,5,8)],[2,5,6,7],803340288⟩

theorem verified0199_0071 : state0199_0071.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0072 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,9),(4,1,4)],[2,5,6,7],893632512⟩

theorem verified0199_0072 : state0199_0072.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0073 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,2)],[2,4,5,6,7],745603072⟩

private def saved0199_0073 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0033 verified0199_0033 (
    PriceSearch.Saved.insert state0199_0034 verified0199_0034 (
    PriceSearch.Saved.insert state0199_0035 verified0199_0035 (
    PriceSearch.Saved.insert state0199_0036 verified0199_0036 (
    PriceSearch.Saved.insert state0199_0037 verified0199_0037 (
    PriceSearch.Saved.insert state0199_0038 verified0199_0038 (
    PriceSearch.Saved.insert state0199_0039 verified0199_0039 (
    PriceSearch.Saved.insert state0199_0040 verified0199_0040 (
    PriceSearch.Saved.insert state0199_0041 verified0199_0041 (
    PriceSearch.Saved.insert state0199_0042 verified0199_0042 (
    PriceSearch.Saved.insert state0199_0043 verified0199_0043 (
    PriceSearch.Saved.insert state0199_0044 verified0199_0044 (
    PriceSearch.Saved.insert state0199_0045 verified0199_0045 (
    PriceSearch.Saved.insert state0199_0046 verified0199_0046 (
    PriceSearch.Saved.insert state0199_0047 verified0199_0047 (
    PriceSearch.Saved.insert state0199_0048 verified0199_0048 (
    PriceSearch.Saved.insert state0199_0049 verified0199_0049 (
    PriceSearch.Saved.insert state0199_0050 verified0199_0050 (
    PriceSearch.Saved.insert state0199_0051 verified0199_0051 (
    PriceSearch.Saved.insert state0199_0052 verified0199_0052 (
    PriceSearch.Saved.insert state0199_0053 verified0199_0053 (
    PriceSearch.Saved.insert state0199_0054 verified0199_0054 (
    PriceSearch.Saved.insert state0199_0055 verified0199_0055 (
    PriceSearch.Saved.insert state0199_0056 verified0199_0056 (
    PriceSearch.Saved.insert state0199_0057 verified0199_0057 (
    PriceSearch.Saved.insert state0199_0058 verified0199_0058 (
    PriceSearch.Saved.insert state0199_0059 verified0199_0059 (
    PriceSearch.Saved.insert state0199_0060 verified0199_0060 (
    PriceSearch.Saved.insert state0199_0061 verified0199_0061 (
    PriceSearch.Saved.insert state0199_0062 verified0199_0062 (
    PriceSearch.Saved.insert state0199_0063 verified0199_0063 (
    PriceSearch.Saved.insert state0199_0064 verified0199_0064 (
    PriceSearch.Saved.insert state0199_0065 verified0199_0065 (
    PriceSearch.Saved.insert state0199_0066 verified0199_0066 (
    PriceSearch.Saved.insert state0199_0067 verified0199_0067 (
    PriceSearch.Saved.insert state0199_0068 verified0199_0068 (
    PriceSearch.Saved.insert state0199_0069 verified0199_0069 (
    PriceSearch.Saved.insert state0199_0070 verified0199_0070 (
    PriceSearch.Saved.insert state0199_0071 verified0199_0071 (
    PriceSearch.Saved.empty ledger0199 ranks0199)))))))))))))))))))))))))))))))))))))))

theorem verified0199_0073 : state0199_0073.Tested ledger0199 ranks0199 :=
  saved0199_0073.completes state0199_0073 (by decide +kernel)

def state0199_0074 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,8)],[2,4,5,6,7],664666112⟩

theorem verified0199_0074 : state0199_0074.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0075 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,7)],[2,4,5,6,7],664666112⟩

theorem verified0199_0075 : state0199_0075.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0076 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,6)],[2,4,5,6,7],666796032⟩

theorem verified0199_0076 : state0199_0076.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0077 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(0,9,2)],[2,4,5,6,7],644186112⟩

theorem verified0199_0077 : state0199_0077.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0078 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,4)],[2,4,5,6,7],671956992⟩

theorem verified0199_0078 : state0199_0078.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0079 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,5)],[2,4,5,6,7],662208512⟩

theorem verified0199_0079 : state0199_0079.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0080 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(0,1,9)],[2,4,5,6,7],670728192⟩

private def saved0199_0080 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0072 verified0199_0072 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0080 : state0199_0080.Tested ledger0199 ranks0199 :=
  saved0199_0080.completes state0199_0080 (by decide +kernel)

def state0199_0081 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,3)],[2,4,5,6,7],671956992⟩

theorem verified0199_0081 : state0199_0081.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0082 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,6,2)],[2,4,5,6,7],640417792⟩

theorem verified0199_0082 : state0199_0082.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0083 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,3,2)],[2,4,5,6,7],639516672⟩

theorem verified0199_0083 : state0199_0083.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0084 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,4,2)],[2,4,5,6,7],639516672⟩

theorem verified0199_0084 : state0199_0084.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0085 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,0)],[2,4,5,6,7],636321792⟩

theorem verified0199_0085 : state0199_0085.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0086 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,7,2)],[2,4,5,6,7],635092992⟩

theorem verified0199_0086 : state0199_0086.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0087 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,8,2)],[2,4,5,6,7],635092992⟩

theorem verified0199_0087 : state0199_0087.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0088 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,0,2)],[2,4,5,6,7],631078912⟩

theorem verified0199_0088 : state0199_0088.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0089 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,1),(5,0,3)],[0,2,4,6,7],677363712⟩

theorem verified0199_0089 : state0199_0089.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0090 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,6),(5,0,3)],[0,2,4,6,7],673759232⟩

theorem verified0199_0090 : state0199_0090.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0091 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,3),(4,1,4)],[0,2,5,6,7],667942912⟩

theorem verified0199_0091 : state0199_0091.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0092 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,4),(4,1,4)],[0,2,5,6,7],672530432⟩

theorem verified0199_0092 : state0199_0092.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0093 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,4),(4,1,9)],[0,2,5,6,7],631246848⟩

theorem verified0199_0093 : state0199_0093.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0094 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,9),(5,0,3),(4,1,4)],[0,2,6,7],893411328⟩

theorem verified0199_0094 : state0199_0094.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0095 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,9),(5,0,3)],[0,2,4,6,7],679616512⟩

private def saved0199_0095 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0094 verified0199_0094 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0095 : state0199_0095.Tested ledger0199 ranks0199 :=
  saved0199_0095.completes state0199_0095 (by decide +kernel)

def state0199_0096 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(3,0,9),(5,0,10)],[0,2,4,6,7],626393088⟩

theorem verified0199_0096 : state0199_0096.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0097 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,9),(5,0,1)],[0,2,4,6,7],619634688⟩

theorem verified0199_0097 : state0199_0097.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0098 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,9),(5,0,2)],[0,2,4,6,7],628051968⟩

theorem verified0199_0098 : state0199_0098.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0099 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,7),(5,0,3)],[0,2,4,6,7],672776192⟩

theorem verified0199_0099 : state0199_0099.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0100 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,8),(5,0,3)],[0,2,4,6,7],673759232⟩

theorem verified0199_0100 : state0199_0100.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0101 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,5),(5,0,3)],[0,2,4,6,7],663748608⟩

theorem verified0199_0101 : state0199_0101.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0102 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,4)],[0,2,4,5,6,7],455442432⟩

private def saved0199_0102 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0092 verified0199_0092 (
    PriceSearch.Saved.insert state0199_0093 verified0199_0093 (
    PriceSearch.Saved.empty ledger0199 ranks0199))

theorem verified0199_0102 : state0199_0102.Tested ledger0199 ranks0199 :=
  saved0199_0102.completes state0199_0102 (by decide +kernel)

def state0199_0103 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,9)],[0,2,4,5,6,7],455196672⟩

private def saved0199_0103 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0095 verified0199_0095 (
    PriceSearch.Saved.insert state0199_0096 verified0199_0096 (
    PriceSearch.Saved.insert state0199_0097 verified0199_0097 (
    PriceSearch.Saved.insert state0199_0098 verified0199_0098 (
    PriceSearch.Saved.empty ledger0199 ranks0199))))

theorem verified0199_0103 : state0199_0103.Tested ledger0199 ranks0199 :=
  saved0199_0103.completes state0199_0103 (by decide +kernel)

def state0199_0104 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,6)],[0,2,4,5,6,7],447741952⟩

private def saved0199_0104 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0090 verified0199_0090 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0104 : state0199_0104.Tested ledger0199 ranks0199 :=
  saved0199_0104.completes state0199_0104 (by decide +kernel)

def state0199_0105 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],509837312⟩

private def saved0199_0105 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0073 verified0199_0073 (
    PriceSearch.Saved.insert state0199_0074 verified0199_0074 (
    PriceSearch.Saved.insert state0199_0075 verified0199_0075 (
    PriceSearch.Saved.insert state0199_0076 verified0199_0076 (
    PriceSearch.Saved.insert state0199_0077 verified0199_0077 (
    PriceSearch.Saved.insert state0199_0078 verified0199_0078 (
    PriceSearch.Saved.insert state0199_0079 verified0199_0079 (
    PriceSearch.Saved.insert state0199_0080 verified0199_0080 (
    PriceSearch.Saved.insert state0199_0081 verified0199_0081 (
    PriceSearch.Saved.insert state0199_0082 verified0199_0082 (
    PriceSearch.Saved.insert state0199_0083 verified0199_0083 (
    PriceSearch.Saved.insert state0199_0084 verified0199_0084 (
    PriceSearch.Saved.insert state0199_0085 verified0199_0085 (
    PriceSearch.Saved.insert state0199_0086 verified0199_0086 (
    PriceSearch.Saved.insert state0199_0087 verified0199_0087 (
    PriceSearch.Saved.insert state0199_0088 verified0199_0088 (
    PriceSearch.Saved.empty ledger0199 ranks0199))))))))))))))))

theorem verified0199_0105 : state0199_0105.Tested ledger0199 ranks0199 :=
  saved0199_0105.completes state0199_0105 (by decide +kernel)

def state0199_0106 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,7)],[0,2,4,5,6,7],448151552⟩

private def saved0199_0106 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0099 verified0199_0099 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0106 : state0199_0106.Tested ledger0199 ranks0199 :=
  saved0199_0106.completes state0199_0106 (by decide +kernel)

def state0199_0107 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,8)],[0,2,4,5,6,7],448151552⟩

private def saved0199_0107 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0100 verified0199_0100 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0107 : state0199_0107.Tested ledger0199 ranks0199 :=
  saved0199_0107.completes state0199_0107 (by decide +kernel)

def state0199_0108 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,1)],[0,2,4,5,6,7],445612032⟩

private def saved0199_0108 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0089 verified0199_0089 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0108 : state0199_0108.Tested ledger0199 ranks0199 :=
  saved0199_0108.completes state0199_0108 (by decide +kernel)

def state0199_0109 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,3)],[0,2,4,5,6,7],455442432⟩

private def saved0199_0109 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0091 verified0199_0091 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0109 : state0199_0109.Tested ledger0199 ranks0199 :=
  saved0199_0109.completes state0199_0109 (by decide +kernel)

def state0199_0110 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,2)],[0,2,4,5,6,7],403423232⟩

theorem verified0199_0110 : state0199_0110.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0111 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,5)],[0,2,4,5,6,7],440844288⟩

private def saved0199_0111 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0101 verified0199_0101 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0111 : state0199_0111.Tested ledger0199 ranks0199 :=
  saved0199_0111.completes state0199_0111 (by decide +kernel)

def state0199_0112 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,6,2)],[0,2,4,5,6,7],396623872⟩

theorem verified0199_0112 : state0199_0112.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0113 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,4,2)],[0,2,4,5,6,7],399736832⟩

theorem verified0199_0113 : state0199_0113.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0114 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,7,2)],[0,2,4,5,6,7],395313152⟩

theorem verified0199_0114 : state0199_0114.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0115 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,8,2)],[0,2,4,5,6,7],395313152⟩

theorem verified0199_0115 : state0199_0115.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0116 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,3,2)],[0,2,4,5,6,7],399736832⟩

theorem verified0199_0116 : state0199_0116.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0117 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,5,2)],[0,2,4,5,6,7],389742592⟩

theorem verified0199_0117 : state0199_0117.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0118 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,1,2)],[0,2,4,5,6,7],379420672⟩

theorem verified0199_0118 : state0199_0118.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0119 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,1)],[0,2,4,5,6,7],358760448⟩

theorem verified0199_0119 : state0199_0119.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0120 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,7)],[0,2,4,5,6,7],342556672⟩

theorem verified0199_0120 : state0199_0120.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0121 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,8)],[0,2,4,5,6,7],342556672⟩

theorem verified0199_0121 : state0199_0121.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0122 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,3)],[0,2,4,5,6,7],341327872⟩

theorem verified0199_0122 : state0199_0122.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0123 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,4)],[0,2,4,5,6,7],341327872⟩

theorem verified0199_0123 : state0199_0123.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0124 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,3,1)],[0,2,4,5,6,7],355090432⟩

theorem verified0199_0124 : state0199_0124.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0125 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,4,1)],[0,2,4,5,6,7],355090432⟩

theorem verified0199_0125 : state0199_0125.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0126 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,3,4)],[0,2,4,5,6,7],343212032⟩

theorem verified0199_0126 : state0199_0126.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0127 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,4,3)],[0,2,4,5,6,7],343212032⟩

theorem verified0199_0127 : state0199_0127.Tested ledger0199 ranks0199 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0199_0128 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(3,9,10)],[0,2,4,5,6,7],339034112⟩

theorem verified0199_0128 : state0199_0128.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0129 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,5,1)],[0,2,4,5,6,7],346980352⟩

theorem verified0199_0129 : state0199_0129.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0130 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,6)],[0,2,4,5,6,7],339279872⟩

theorem verified0199_0130 : state0199_0130.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0131 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,7,1)],[0,2,4,5,6,7],345341952⟩

theorem verified0199_0131 : state0199_0131.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0132 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,8,1)],[0,2,4,5,6,7],345341952⟩

theorem verified0199_0132 : state0199_0132.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0133 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,6,1)],[0,2,4,5,6,7],355319808⟩

theorem verified0199_0133 : state0199_0133.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0134 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,5)],[0,2,4,5,6,7],338976768⟩

theorem verified0199_0134 : state0199_0134.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0135 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,3,9)],[0,2,4,5,6,7],336740352⟩

theorem verified0199_0135 : state0199_0135.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0136 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,4,9)],[0,2,4,5,6,7],336740352⟩

theorem verified0199_0136 : state0199_0136.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0137 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,5,9)],[0,2,4,5,6,7],336494592⟩

theorem verified0199_0137 : state0199_0137.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0138 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,7,9)],[0,2,4,5,6,7],335511552⟩

theorem verified0199_0138 : state0199_0138.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0139 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,8,9)],[0,2,4,5,6,7],335511552⟩

theorem verified0199_0139 : state0199_0139.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0140 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,6,9)],[0,2,4,5,6,7],338788352⟩

theorem verified0199_0140 : state0199_0140.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0141 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(3,0,2)],[0,2,4,5,6,7],419561472⟩

theorem verified0199_0141 : state0199_0141.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0142 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],275382272⟩

private def saved0199_0142 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0102 verified0199_0102 (
    PriceSearch.Saved.insert state0199_0103 verified0199_0103 (
    PriceSearch.Saved.insert state0199_0104 verified0199_0104 (
    PriceSearch.Saved.insert state0199_0105 verified0199_0105 (
    PriceSearch.Saved.insert state0199_0106 verified0199_0106 (
    PriceSearch.Saved.insert state0199_0107 verified0199_0107 (
    PriceSearch.Saved.insert state0199_0108 verified0199_0108 (
    PriceSearch.Saved.insert state0199_0109 verified0199_0109 (
    PriceSearch.Saved.insert state0199_0110 verified0199_0110 (
    PriceSearch.Saved.insert state0199_0111 verified0199_0111 (
    PriceSearch.Saved.insert state0199_0112 verified0199_0112 (
    PriceSearch.Saved.insert state0199_0113 verified0199_0113 (
    PriceSearch.Saved.insert state0199_0114 verified0199_0114 (
    PriceSearch.Saved.insert state0199_0115 verified0199_0115 (
    PriceSearch.Saved.insert state0199_0116 verified0199_0116 (
    PriceSearch.Saved.insert state0199_0117 verified0199_0117 (
    PriceSearch.Saved.insert state0199_0118 verified0199_0118 (
    PriceSearch.Saved.insert state0199_0119 verified0199_0119 (
    PriceSearch.Saved.insert state0199_0120 verified0199_0120 (
    PriceSearch.Saved.insert state0199_0121 verified0199_0121 (
    PriceSearch.Saved.insert state0199_0122 verified0199_0122 (
    PriceSearch.Saved.insert state0199_0123 verified0199_0123 (
    PriceSearch.Saved.insert state0199_0124 verified0199_0124 (
    PriceSearch.Saved.insert state0199_0125 verified0199_0125 (
    PriceSearch.Saved.insert state0199_0126 verified0199_0126 (
    PriceSearch.Saved.insert state0199_0127 verified0199_0127 (
    PriceSearch.Saved.insert state0199_0128 verified0199_0128 (
    PriceSearch.Saved.insert state0199_0129 verified0199_0129 (
    PriceSearch.Saved.insert state0199_0130 verified0199_0130 (
    PriceSearch.Saved.insert state0199_0131 verified0199_0131 (
    PriceSearch.Saved.insert state0199_0132 verified0199_0132 (
    PriceSearch.Saved.insert state0199_0133 verified0199_0133 (
    PriceSearch.Saved.insert state0199_0134 verified0199_0134 (
    PriceSearch.Saved.insert state0199_0135 verified0199_0135 (
    PriceSearch.Saved.insert state0199_0136 verified0199_0136 (
    PriceSearch.Saved.insert state0199_0137 verified0199_0137 (
    PriceSearch.Saved.insert state0199_0138 verified0199_0138 (
    PriceSearch.Saved.insert state0199_0139 verified0199_0139 (
    PriceSearch.Saved.insert state0199_0140 verified0199_0140 (
    PriceSearch.Saved.empty ledger0199 ranks0199)))))))))))))))))))))))))))))))))))))))

theorem verified0199_0142 : state0199_0142.Tested ledger0199 ranks0199 :=
  saved0199_0142.completes state0199_0142 (by decide +kernel)

def state0199_0143 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],200589312⟩

theorem verified0199_0143 : state0199_0143.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0144 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],205504512⟩

theorem verified0199_0144 : state0199_0144.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0145 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],196247552⟩

theorem verified0199_0145 : state0199_0145.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0146 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],194199552⟩

theorem verified0199_0146 : state0199_0146.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0147 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],194199552⟩

theorem verified0199_0147 : state0199_0147.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0148 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],165773312⟩

theorem verified0199_0148 : state0199_0148.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0149 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],209027072⟩

theorem verified0199_0149 : state0199_0149.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0150 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],205504512⟩

private def saved0199_0150 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0141 verified0199_0141 (
    PriceSearch.Saved.empty ledger0199 ranks0199)

theorem verified0199_0150 : state0199_0150.Tested ledger0199 ranks0199 :=
  saved0199_0150.completes state0199_0150 (by decide +kernel)

def state0199_0151 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],195428352⟩

theorem verified0199_0151 : state0199_0151.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0152 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,1)],[0,2,3,4,5,6,7],162660352⟩

theorem verified0199_0152 : state0199_0152.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0153 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,1)],[0,2,3,4,5,6,7],165527552⟩

theorem verified0199_0153 : state0199_0153.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0154 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,1)],[0,2,3,4,5,6,7],165527552⟩

theorem verified0199_0154 : state0199_0154.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0155 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,1)],[0,2,3,4,5,6,7],162332672⟩

theorem verified0199_0155 : state0199_0155.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0156 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,1)],[0,2,3,4,5,6,7],152338432⟩

theorem verified0199_0156 : state0199_0156.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0157 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,1)],[0,2,3,4,5,6,7],152338432⟩

theorem verified0199_0157 : state0199_0157.Tested ledger0199 ranks0199 :=
  by decide +kernel

def state0199_0158 : PriceSearch.SearchPosition := ledger0199.rootPosition

private def saved0199_0158 : PriceSearch.Saved ledger0199 ranks0199 :=
  PriceSearch.Saved.insert state0199_0142 verified0199_0142 (
    PriceSearch.Saved.insert state0199_0143 verified0199_0143 (
    PriceSearch.Saved.insert state0199_0144 verified0199_0144 (
    PriceSearch.Saved.insert state0199_0145 verified0199_0145 (
    PriceSearch.Saved.insert state0199_0146 verified0199_0146 (
    PriceSearch.Saved.insert state0199_0147 verified0199_0147 (
    PriceSearch.Saved.insert state0199_0148 verified0199_0148 (
    PriceSearch.Saved.insert state0199_0149 verified0199_0149 (
    PriceSearch.Saved.insert state0199_0150 verified0199_0150 (
    PriceSearch.Saved.insert state0199_0151 verified0199_0151 (
    PriceSearch.Saved.insert state0199_0152 verified0199_0152 (
    PriceSearch.Saved.insert state0199_0153 verified0199_0153 (
    PriceSearch.Saved.insert state0199_0154 verified0199_0154 (
    PriceSearch.Saved.insert state0199_0155 verified0199_0155 (
    PriceSearch.Saved.insert state0199_0156 verified0199_0156 (
    PriceSearch.Saved.insert state0199_0157 verified0199_0157 (
    PriceSearch.Saved.empty ledger0199 ranks0199))))))))))))))))

theorem verified0199_0158 : state0199_0158.Tested ledger0199 ranks0199 :=
  saved0199_0158.completes state0199_0158 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0199 : ledger0199.sortedSlot ranks0199 0=true :=
  by decide +kernel

private theorem ordered_1_0199 : ledger0199.sortedSlot ranks0199 1=true :=
  by decide +kernel

private theorem ordered_2_0199 : ledger0199.sortedSlot ranks0199 2=true :=
  by decide +kernel

private theorem ordered_3_0199 : ledger0199.sortedSlot ranks0199 3=true :=
  by decide +kernel

private theorem ordered_4_0199 : ledger0199.sortedSlot ranks0199 4=true :=
  by decide +kernel

private theorem ordered_5_0199 : ledger0199.sortedSlot ranks0199 5=true :=
  by decide +kernel

private theorem ordered_6_0199 : ledger0199.sortedSlot ranks0199 6=true :=
  by decide +kernel

private theorem ordered_7_0199 : ledger0199.sortedSlot ranks0199 7=true :=
  by decide +kernel

private theorem names_0_0199 : ledger0199.coveredSlot ranks0199 0=true :=
  by decide +kernel

private theorem names_1_0199 : ledger0199.coveredSlot ranks0199 1=true :=
  by decide +kernel

private theorem names_2_0199 : ledger0199.coveredSlot ranks0199 2=true :=
  by decide +kernel

private theorem names_3_0199 : ledger0199.coveredSlot ranks0199 3=true :=
  by decide +kernel

private theorem names_4_0199 : ledger0199.coveredSlot ranks0199 4=true :=
  by decide +kernel

private theorem names_5_0199 : ledger0199.coveredSlot ranks0199 5=true :=
  by decide +kernel

private theorem names_6_0199 : ledger0199.coveredSlot ranks0199 6=true :=
  by decide +kernel

private theorem names_7_0199 : ledger0199.coveredSlot ranks0199 7=true :=
  by decide +kernel

private theorem checkedSlots0199 : ledger0199.slotChecks ranks0199=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0199.sortedSlot ranks0199 u && ledger0199.coveredSlot ranks0199 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0199,names_0_0199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0199,names_1_0199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0199,names_2_0199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0199,names_3_0199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0199,names_4_0199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0199,names_5_0199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0199,names_6_0199⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0199,names_7_0199⟩)

private theorem pair0_2_0199 : ledger0199.rawTestPair ranks0199 0 2=true :=
  by decide +kernel

private theorem pairs0_0199 : (List.finRange 8).all (ledger0199.rawTestPair ranks0199 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0199.rawTestPair ranks0199 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0199 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair1_2_0199 : ledger0199.rawTestPair ranks0199 1 2=true :=
  by decide +kernel

private theorem pairs1_0199 : (List.finRange 8).all (ledger0199.rawTestPair ranks0199 1)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0199.rawTestPair ranks0199 1)
    (by decide +kernel) (by decide +kernel) pair1_2_0199 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair2_3_0199 : ledger0199.rawTestPair ranks0199 2 3=true :=
  by decide +kernel

private theorem pair2_4_0199 : ledger0199.rawTestPair ranks0199 2 4=true :=
  by decide +kernel

private theorem pair2_5_0199 : ledger0199.rawTestPair ranks0199 2 5=true :=
  by decide +kernel

private theorem pair2_6_0199 : ledger0199.rawTestPair ranks0199 2 6=true :=
  by decide +kernel

private theorem pair2_7_0199 : ledger0199.rawTestPair ranks0199 2 7=true :=
  by decide +kernel

private theorem pairs2_0199 : (List.finRange 8).all (ledger0199.rawTestPair ranks0199 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0199.rawTestPair ranks0199 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0199 pair2_4_0199 pair2_5_0199 pair2_6_0199 pair2_7_0199

private theorem pairs3_0199 : (List.finRange 8).all (ledger0199.rawTestPair ranks0199 3)=true :=
  by decide +kernel

private theorem pairs4_0199 : (List.finRange 8).all (ledger0199.rawTestPair ranks0199 4)=true :=
  by decide +kernel

private theorem pairs5_0199 : (List.finRange 8).all (ledger0199.rawTestPair ranks0199 5)=true :=
  by decide +kernel

private theorem pairs6_0199 : (List.finRange 8).all (ledger0199.rawTestPair ranks0199 6)=true :=
  by decide +kernel

private theorem pairs7_0199 : (List.finRange 8).all (ledger0199.rawTestPair ranks0199 7)=true :=
  by decide +kernel

private theorem tail_0_0199 : ledger0199.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0199 : ledger0199.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0199 : ledger0199.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0199 : ledger0199.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0199 : ledger0199.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0199 : ledger0199.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0199 : ledger0199.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0199 : ledger0199.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0199 : ledger0199.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0199 : ledger0199.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0199 : ledger0199.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0199 : ledger0199.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0199 : ledger0199.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0199 : ledger0199.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0199 : ledger0199.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0199 : ledger0199.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0199 : ledger0199.searchHeader ranks0199=true :=
  ledger0199.header_of_parts ranks0199 checkedSlots0199
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0199.rawTestPair ranks0199 u)) pairs0_0199 pairs1_0199 pairs2_0199 pairs3_0199 pairs4_0199 pairs5_0199 pairs6_0199 pairs7_0199)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0199.tailWindow) tail_0_0199 tail_1_0199 tail_2_0199 tail_3_0199 tail_4_0199 tail_5_0199 tail_6_0199 tail_7_0199 tail_8_0199 tail_9_0199 tail_10_0199 tail_11_0199 tail_12_0199 tail_13_0199 tail_14_0199 tail_15_0199)

theorem covered0199 : ledger0199.Certificate :=
  ledger0199.certificate_search ranks0199 checkedHeader0199 Subtrees.verified0199_0158

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0211_0000 : PriceSearch.SearchPosition := ⟨1,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,9)],[2],1542889472⟩

theorem verified0211_0000 : state0211_0000.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0001 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,4)],[2],1582661632⟩

theorem verified0211_0001 : state0211_0001.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0002 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,8)],[2],1538916352⟩

theorem verified0211_0002 : state0211_0002.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0003 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,6)],[2],1538916352⟩

theorem verified0211_0003 : state0211_0003.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0004 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,5)],[2],1538670592⟩

theorem verified0211_0004 : state0211_0004.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0005 : PriceSearch.SearchPosition := ⟨1,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3),(7,0,7)],[2],1535213568⟩

theorem verified0211_0005 : state0211_0005.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0006 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,3)],[2,7],1393508352⟩

private def saved0211_0006 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0000 verified0211_0000 (
    PriceSearch.Saved.insert state0211_0001 verified0211_0001 (
    PriceSearch.Saved.insert state0211_0002 verified0211_0002 (
    PriceSearch.Saved.insert state0211_0003 verified0211_0003 (
    PriceSearch.Saved.insert state0211_0004 verified0211_0004 (
    PriceSearch.Saved.insert state0211_0005 verified0211_0005 (
    PriceSearch.Saved.empty ledger0211 ranks0211))))))

theorem verified0211_0006 : state0211_0006.Tested ledger0211 ranks0211 :=
  saved0211_0006.completes state0211_0006 (by decide +kernel)

def state0211_0007 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,9)],[2,7],1331085312⟩

theorem verified0211_0007 : state0211_0007.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0008 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,7)],[2,7],1328545792⟩

theorem verified0211_0008 : state0211_0008.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0009 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,6)],[2,7],1326006272⟩

theorem verified0211_0009 : state0211_0009.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0010 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,5)],[2,7],1326252032⟩

theorem verified0211_0010 : state0211_0010.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0011 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,8)],[2,7],1324720128⟩

theorem verified0211_0011 : state0211_0011.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0012 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,4)],[2,7],1321009152⟩

theorem verified0211_0012 : state0211_0012.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0013 : PriceSearch.SearchPosition := ⟨2,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3),(6,1,2)],[2,7],1307328512⟩

theorem verified0211_0013 : state0211_0013.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0014 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,9),(6,1,3)],[2,7],1331085312⟩

theorem verified0211_0014 : state0211_0014.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0015 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,3)],[2,6,7],1175273472⟩

private def saved0211_0015 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0006 verified0211_0006 (
    PriceSearch.Saved.insert state0211_0007 verified0211_0007 (
    PriceSearch.Saved.insert state0211_0008 verified0211_0008 (
    PriceSearch.Saved.insert state0211_0009 verified0211_0009 (
    PriceSearch.Saved.insert state0211_0010 verified0211_0010 (
    PriceSearch.Saved.insert state0211_0011 verified0211_0011 (
    PriceSearch.Saved.insert state0211_0012 verified0211_0012 (
    PriceSearch.Saved.insert state0211_0013 verified0211_0013 (
    PriceSearch.Saved.empty ledger0211 ranks0211))))))))

theorem verified0211_0015 : state0211_0015.Tested ledger0211 ranks0211 :=
  saved0211_0015.completes state0211_0015 (by decide +kernel)

def state0211_0016 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,7)],[2,6,7],1131429888⟩

theorem verified0211_0016 : state0211_0016.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0017 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,6)],[2,6,7],1130323968⟩

theorem verified0211_0017 : state0211_0017.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0018 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,5)],[2,6,7],1129095168⟩

theorem verified0211_0018 : state0211_0018.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0019 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,8)],[2,6,7],1125900288⟩

theorem verified0211_0019 : state0211_0019.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0020 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,9)],[2,6,7],1136590848⟩

private def saved0211_0020 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0014 verified0211_0014 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0020 : state0211_0020.Tested ledger0211 ranks0211 :=
  saved0211_0020.completes state0211_0020 (by decide +kernel)

def state0211_0021 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,4)],[2,6,7],1123172352⟩

theorem verified0211_0021 : state0211_0021.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0022 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,2)],[2,6,7],1107853312⟩

theorem verified0211_0022 : state0211_0022.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0023 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,0,1)],[2,6,7],1128726528⟩

theorem verified0211_0023 : state0211_0023.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0024 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,9,3)],[2,6,7],1075290112⟩

theorem verified0211_0024 : state0211_0024.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0025 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4),(5,2,3)],[2,6,7],1092354048⟩

theorem verified0211_0025 : state0211_0025.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0026 : PriceSearch.SearchPosition := ⟨2,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,9),(6,1,3),(5,0,3)],[2,7],1362751488⟩

theorem verified0211_0026 : state0211_0026.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0027 : PriceSearch.SearchPosition := ⟨3,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,9),(6,1,3)],[2,5,7],1136345088⟩

private def saved0211_0027 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0026 verified0211_0026 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0027 : state0211_0027.Tested ledger0211 ranks0211 :=
  saved0211_0027.completes state0211_0027 (by decide +kernel)

def state0211_0028 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,8),(6,1,3)],[2,5,7],1131921408⟩

theorem verified0211_0028 : state0211_0028.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0029 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,6),(6,1,3)],[2,5,7],1131798528⟩

theorem verified0211_0029 : state0211_0029.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0030 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,5),(6,1,3)],[2,5,7],1128603648⟩

theorem verified0211_0030 : state0211_0030.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0031 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,0),(6,1,3)],[2,5,7],1128235008⟩

theorem verified0211_0031 : state0211_0031.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0032 : PriceSearch.SearchPosition := ⟨3,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,7),(6,1,3)],[2,5,7],1125900288⟩

theorem verified0211_0032 : state0211_0032.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0033 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,1,9)],[2,5,6,7],921735168⟩

private def saved0211_0033 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0027 verified0211_0027 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0033 : state0211_0033.Tested ledger0211 ranks0211 :=
  saved0211_0033.completes state0211_0033 (by decide +kernel)

def state0211_0034 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,4)],[2,5,6,7],976945152⟩

private def saved0211_0034 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0015 verified0211_0015 (
    PriceSearch.Saved.insert state0211_0016 verified0211_0016 (
    PriceSearch.Saved.insert state0211_0017 verified0211_0017 (
    PriceSearch.Saved.insert state0211_0018 verified0211_0018 (
    PriceSearch.Saved.insert state0211_0019 verified0211_0019 (
    PriceSearch.Saved.insert state0211_0020 verified0211_0020 (
    PriceSearch.Saved.insert state0211_0021 verified0211_0021 (
    PriceSearch.Saved.insert state0211_0022 verified0211_0022 (
    PriceSearch.Saved.insert state0211_0023 verified0211_0023 (
    PriceSearch.Saved.insert state0211_0024 verified0211_0024 (
    PriceSearch.Saved.insert state0211_0025 verified0211_0025 (
    PriceSearch.Saved.empty ledger0211 ranks0211)))))))))))

theorem verified0211_0034 : state0211_0034.Tested ledger0211 ranks0211 :=
  saved0211_0034.completes state0211_0034 (by decide +kernel)

def state0211_0035 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,3)],[2,5,6,7],911900672⟩

theorem verified0211_0035 : state0211_0035.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0036 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,6)],[2,5,6,7],921567232⟩

private def saved0211_0036 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0029 verified0211_0029 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0036 : state0211_0036.Tested ledger0211 ranks0211 :=
  saved0211_0036.completes state0211_0036 (by decide +kernel)

def state0211_0037 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,8)],[2,5,6,7],918601728⟩

private def saved0211_0037 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0028 verified0211_0028 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0037 : state0211_0037.Tested ledger0211 ranks0211 :=
  saved0211_0037.completes state0211_0037 (by decide +kernel)

def state0211_0038 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,5)],[2,5,6,7],913809408⟩

private def saved0211_0038 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0030 verified0211_0030 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0038 : state0211_0038.Tested ledger0211 ranks0211 :=
  saved0211_0038.completes state0211_0038 (by decide +kernel)

def state0211_0039 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,0)],[2,5,6,7],911474688⟩

private def saved0211_0039 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0031 verified0211_0031 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0039 : state0211_0039.Tested ledger0211 ranks0211 :=
  saved0211_0039.completes state0211_0039 (by decide +kernel)

def state0211_0040 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,2)],[2,5,6,7],913809408⟩

theorem verified0211_0040 : state0211_0040.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0041 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,1,7)],[2,5,6,7],910368768⟩

private def saved0211_0041 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0032 verified0211_0032 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0041 : state0211_0041.Tested ledger0211 ranks0211 :=
  saved0211_0041.completes state0211_0041 (by decide +kernel)

def state0211_0042 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,4)],[2,5,6,7],868687872⟩

theorem verified0211_0042 : state0211_0042.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0043 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,4)],[2,5,6,7],859144192⟩

theorem verified0211_0043 : state0211_0043.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0044 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,2,4)],[2,5,6,7],861437952⟩

theorem verified0211_0044 : state0211_0044.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0045 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,6,4)],[2,5,6,7],863649792⟩

theorem verified0211_0045 : state0211_0045.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0046 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,7,4)],[2,5,6,7],861683712⟩

theorem verified0211_0046 : state0211_0046.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0047 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,5,4)],[2,5,6,7],861437952⟩

theorem verified0211_0047 : state0211_0047.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0048 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,8,4)],[2,5,6,7],858898432⟩

theorem verified0211_0048 : state0211_0048.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0049 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,0,4)],[2,5,6,7],851116032⟩

theorem verified0211_0049 : state0211_0049.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0050 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,0)],[2,5,6,7],811266048⟩

theorem verified0211_0050 : state0211_0050.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0051 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,8)],[2,5,6,7],808992768⟩

theorem verified0211_0051 : state0211_0051.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0052 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,5)],[2,5,6,7],805122048⟩

theorem verified0211_0052 : state0211_0052.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0053 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,2)],[2,5,6,7],806965248⟩

theorem verified0211_0053 : state0211_0053.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0054 : PriceSearch.SearchPosition := ⟨4,11,[(1,0,1),(3,0,2),(0,1,2),(4,9,10)],[2,5,6,7],803586048⟩

theorem verified0211_0054 : state0211_0054.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0055 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,3,9)],[2,5,6,7],809852928⟩

theorem verified0211_0055 : state0211_0055.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0056 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,6,8)],[2,5,6,7],808501248⟩

theorem verified0211_0056 : state0211_0056.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0057 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,6,0)],[2,5,6,7],807763968⟩

theorem verified0211_0057 : state0211_0057.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0058 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,6,7)],[2,5,6,7],806166528⟩

theorem verified0211_0058 : state0211_0058.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0059 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,7,6)],[2,5,6,7],806289408⟩

theorem verified0211_0059 : state0211_0059.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0060 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,7)],[2,5,6,7],803340288⟩

theorem verified0211_0060 : state0211_0060.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0061 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,9,6)],[2,5,6,7],803401728⟩

theorem verified0211_0061 : state0211_0061.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0062 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,0)],[2,5,6,7],814891008⟩

theorem verified0211_0062 : state0211_0062.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0063 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,6,9)],[2,5,6,7],803770368⟩

theorem verified0211_0063 : state0211_0063.Tested ledger0211 ranks0211 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0211_0064 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,2)],[2,5,6,7],814891008⟩

theorem verified0211_0064 : state0211_0064.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0065 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,2),(4,7,9)],[2,5,6,7],803831808⟩

theorem verified0211_0065 : state0211_0065.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0066 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,7,8)],[2,5,6,7],804323328⟩

theorem verified0211_0066 : state0211_0066.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0067 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,8)],[2,5,6,7],811450368⟩

theorem verified0211_0067 : state0211_0067.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0068 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,5)],[2,5,6,7],810713088⟩

theorem verified0211_0068 : state0211_0068.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0069 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,6)],[2,5,6,7],808992768⟩

theorem verified0211_0069 : state0211_0069.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0070 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,3,7)],[2,5,6,7],804569088⟩

theorem verified0211_0070 : state0211_0070.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0071 : PriceSearch.SearchPosition := ⟨4,9,[(1,0,1),(3,0,2),(0,1,2),(4,5,8)],[2,5,6,7],803340288⟩

theorem verified0211_0071 : state0211_0071.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0072 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,2),(0,1,9),(5,0,3)],[2,4,6,7],894861312⟩

theorem verified0211_0072 : state0211_0072.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0073 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,2)],[2,4,5,6,7],745603072⟩

private def saved0211_0073 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0033 verified0211_0033 (
    PriceSearch.Saved.insert state0211_0034 verified0211_0034 (
    PriceSearch.Saved.insert state0211_0035 verified0211_0035 (
    PriceSearch.Saved.insert state0211_0036 verified0211_0036 (
    PriceSearch.Saved.insert state0211_0037 verified0211_0037 (
    PriceSearch.Saved.insert state0211_0038 verified0211_0038 (
    PriceSearch.Saved.insert state0211_0039 verified0211_0039 (
    PriceSearch.Saved.insert state0211_0040 verified0211_0040 (
    PriceSearch.Saved.insert state0211_0041 verified0211_0041 (
    PriceSearch.Saved.insert state0211_0042 verified0211_0042 (
    PriceSearch.Saved.insert state0211_0043 verified0211_0043 (
    PriceSearch.Saved.insert state0211_0044 verified0211_0044 (
    PriceSearch.Saved.insert state0211_0045 verified0211_0045 (
    PriceSearch.Saved.insert state0211_0046 verified0211_0046 (
    PriceSearch.Saved.insert state0211_0047 verified0211_0047 (
    PriceSearch.Saved.insert state0211_0048 verified0211_0048 (
    PriceSearch.Saved.insert state0211_0049 verified0211_0049 (
    PriceSearch.Saved.insert state0211_0050 verified0211_0050 (
    PriceSearch.Saved.insert state0211_0051 verified0211_0051 (
    PriceSearch.Saved.insert state0211_0052 verified0211_0052 (
    PriceSearch.Saved.insert state0211_0053 verified0211_0053 (
    PriceSearch.Saved.insert state0211_0054 verified0211_0054 (
    PriceSearch.Saved.insert state0211_0055 verified0211_0055 (
    PriceSearch.Saved.insert state0211_0056 verified0211_0056 (
    PriceSearch.Saved.insert state0211_0057 verified0211_0057 (
    PriceSearch.Saved.insert state0211_0058 verified0211_0058 (
    PriceSearch.Saved.insert state0211_0059 verified0211_0059 (
    PriceSearch.Saved.insert state0211_0060 verified0211_0060 (
    PriceSearch.Saved.insert state0211_0061 verified0211_0061 (
    PriceSearch.Saved.insert state0211_0062 verified0211_0062 (
    PriceSearch.Saved.insert state0211_0063 verified0211_0063 (
    PriceSearch.Saved.insert state0211_0064 verified0211_0064 (
    PriceSearch.Saved.insert state0211_0065 verified0211_0065 (
    PriceSearch.Saved.insert state0211_0066 verified0211_0066 (
    PriceSearch.Saved.insert state0211_0067 verified0211_0067 (
    PriceSearch.Saved.insert state0211_0068 verified0211_0068 (
    PriceSearch.Saved.insert state0211_0069 verified0211_0069 (
    PriceSearch.Saved.insert state0211_0070 verified0211_0070 (
    PriceSearch.Saved.insert state0211_0071 verified0211_0071 (
    PriceSearch.Saved.empty ledger0211 ranks0211)))))))))))))))))))))))))))))))))))))))

theorem verified0211_0073 : state0211_0073.Tested ledger0211 ranks0211 :=
  saved0211_0073.completes state0211_0073 (by decide +kernel)

def state0211_0074 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,7)],[2,4,5,6,7],667123712⟩

theorem verified0211_0074 : state0211_0074.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0075 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,8)],[2,4,5,6,7],667123712⟩

theorem verified0211_0075 : state0211_0075.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0076 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,6)],[2,4,5,6,7],669581312⟩

theorem verified0211_0076 : state0211_0076.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0077 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(0,9,2)],[2,4,5,6,7],644186112⟩

theorem verified0211_0077 : state0211_0077.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0078 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,4)],[2,4,5,6,7],674414592⟩

theorem verified0211_0078 : state0211_0078.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0079 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,5)],[2,4,5,6,7],666451968⟩

theorem verified0211_0079 : state0211_0079.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0080 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,2),(0,1,9)],[2,4,5,6,7],673185792⟩

private def saved0211_0080 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0072 verified0211_0072 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0080 : state0211_0080.Tested ledger0211 ranks0211 :=
  saved0211_0080.completes state0211_0080 (by decide +kernel)

def state0211_0081 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,3)],[2,4,5,6,7],674414592⟩

theorem verified0211_0081 : state0211_0081.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0082 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,6,2)],[2,4,5,6,7],640417792⟩

theorem verified0211_0082 : state0211_0082.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0083 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,3,2)],[2,4,5,6,7],639516672⟩

theorem verified0211_0083 : state0211_0083.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0084 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,1,0)],[2,4,5,6,7],641236992⟩

theorem verified0211_0084 : state0211_0084.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0085 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,4,2)],[2,4,5,6,7],639516672⟩

theorem verified0211_0085 : state0211_0085.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0086 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,7,2)],[2,4,5,6,7],635092992⟩

theorem verified0211_0086 : state0211_0086.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0087 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,8,2)],[2,4,5,6,7],635092992⟩

theorem verified0211_0087 : state0211_0087.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0088 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,2),(0,0,2)],[2,4,5,6,7],631078912⟩

theorem verified0211_0088 : state0211_0088.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0089 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,1),(5,0,3)],[0,2,4,6,7],676380672⟩

theorem verified0211_0089 : state0211_0089.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0090 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,6),(5,0,3)],[0,2,4,6,7],673185792⟩

theorem verified0211_0090 : state0211_0090.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0091 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,3),(4,1,4)],[0,2,5,6,7],667369472⟩

theorem verified0211_0091 : state0211_0091.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0092 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,4),(4,1,4)],[0,2,5,6,7],671547392⟩

theorem verified0211_0092 : state0211_0092.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0093 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,4),(4,1,9)],[0,2,5,6,7],630816768⟩

theorem verified0211_0093 : state0211_0093.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0094 : PriceSearch.SearchPosition := ⟨4,10,[(1,0,1),(3,0,9),(4,1,4),(5,0,3)],[0,2,6,7],893386752⟩

theorem verified0211_0094 : state0211_0094.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0095 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,9),(4,1,4)],[0,2,5,6,7],679124992⟩

private def saved0211_0095 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0094 verified0211_0094 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0095 : state0211_0095.Tested ledger0211 ranks0211 :=
  saved0211_0095.completes state0211_0095 (by decide +kernel)

def state0211_0096 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,9),(4,1,8)],[0,2,5,6,7],621477888⟩

theorem verified0211_0096 : state0211_0096.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0097 : PriceSearch.SearchPosition := ⟨5,11,[(1,0,1),(3,0,9),(4,1,10)],[0,2,5,6,7],625963008⟩

theorem verified0211_0097 : state0211_0097.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0098 : PriceSearch.SearchPosition := ⟨5,10,[(1,0,1),(3,0,9),(4,1,5)],[0,2,5,6,7],619941888⟩

theorem verified0211_0098 : state0211_0098.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0099 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,7),(5,0,3)],[0,2,4,6,7],671793152⟩

theorem verified0211_0099 : state0211_0099.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0100 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,8),(5,0,3)],[0,2,4,6,7],673185792⟩

theorem verified0211_0100 : state0211_0100.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0101 : PriceSearch.SearchPosition := ⟨5,9,[(1,0,1),(3,0,5),(4,1,4)],[0,2,5,6,7],662888448⟩

theorem verified0211_0101 : state0211_0101.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0102 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,0,9)],[0,2,4,5,6,7],454213632⟩

private def saved0211_0102 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0095 verified0211_0095 (
    PriceSearch.Saved.insert state0211_0096 verified0211_0096 (
    PriceSearch.Saved.insert state0211_0097 verified0211_0097 (
    PriceSearch.Saved.insert state0211_0098 verified0211_0098 (
    PriceSearch.Saved.empty ledger0211 ranks0211))))

theorem verified0211_0102 : state0211_0102.Tested ledger0211 ranks0211 :=
  saved0211_0102.completes state0211_0102 (by decide +kernel)

def state0211_0103 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,4)],[0,2,4,5,6,7],454459392⟩

private def saved0211_0103 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0092 verified0211_0092 (
    PriceSearch.Saved.insert state0211_0093 verified0211_0093 (
    PriceSearch.Saved.empty ledger0211 ranks0211))

theorem verified0211_0103 : state0211_0103.Tested ledger0211 ranks0211 :=
  saved0211_0103.completes state0211_0103 (by decide +kernel)

def state0211_0104 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,2)],[0,2,4,5,6,7],509837312⟩

private def saved0211_0104 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0073 verified0211_0073 (
    PriceSearch.Saved.insert state0211_0074 verified0211_0074 (
    PriceSearch.Saved.insert state0211_0075 verified0211_0075 (
    PriceSearch.Saved.insert state0211_0076 verified0211_0076 (
    PriceSearch.Saved.insert state0211_0077 verified0211_0077 (
    PriceSearch.Saved.insert state0211_0078 verified0211_0078 (
    PriceSearch.Saved.insert state0211_0079 verified0211_0079 (
    PriceSearch.Saved.insert state0211_0080 verified0211_0080 (
    PriceSearch.Saved.insert state0211_0081 verified0211_0081 (
    PriceSearch.Saved.insert state0211_0082 verified0211_0082 (
    PriceSearch.Saved.insert state0211_0083 verified0211_0083 (
    PriceSearch.Saved.insert state0211_0084 verified0211_0084 (
    PriceSearch.Saved.insert state0211_0085 verified0211_0085 (
    PriceSearch.Saved.insert state0211_0086 verified0211_0086 (
    PriceSearch.Saved.insert state0211_0087 verified0211_0087 (
    PriceSearch.Saved.insert state0211_0088 verified0211_0088 (
    PriceSearch.Saved.empty ledger0211 ranks0211))))))))))))))))

theorem verified0211_0104 : state0211_0104.Tested ledger0211 ranks0211 :=
  saved0211_0104.completes state0211_0104 (by decide +kernel)

def state0211_0105 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,6)],[0,2,4,5,6,7],446595072⟩

private def saved0211_0105 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0090 verified0211_0090 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0105 : state0211_0105.Tested ledger0211 ranks0211 :=
  saved0211_0105.completes state0211_0105 (by decide +kernel)

def state0211_0106 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,7)],[0,2,4,5,6,7],447168512⟩

private def saved0211_0106 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0099 verified0211_0099 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0106 : state0211_0106.Tested ledger0211 ranks0211 :=
  saved0211_0106.completes state0211_0106 (by decide +kernel)

def state0211_0107 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,8)],[0,2,4,5,6,7],447168512⟩

private def saved0211_0107 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0100 verified0211_0100 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0107 : state0211_0107.Tested ledger0211 ranks0211 :=
  saved0211_0107.completes state0211_0107 (by decide +kernel)

def state0211_0108 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,1)],[0,2,4,5,6,7],443645952⟩

private def saved0211_0108 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0089 verified0211_0089 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0108 : state0211_0108.Tested ledger0211 ranks0211 :=
  saved0211_0108.completes state0211_0108 (by decide +kernel)

def state0211_0109 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,3)],[0,2,4,5,6,7],454459392⟩

private def saved0211_0109 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0091 verified0211_0091 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0109 : state0211_0109.Tested ledger0211 ranks0211 :=
  saved0211_0109.completes state0211_0109 (by decide +kernel)

def state0211_0110 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,2)],[0,2,4,5,6,7],403423232⟩

theorem verified0211_0110 : state0211_0110.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0111 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,0,5)],[0,2,4,5,6,7],439123968⟩

private def saved0211_0111 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0101 verified0211_0101 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0111 : state0211_0111.Tested ledger0211 ranks0211 :=
  saved0211_0111.completes state0211_0111 (by decide +kernel)

def state0211_0112 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,6,2)],[0,2,4,5,6,7],396623872⟩

theorem verified0211_0112 : state0211_0112.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0113 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,4,2)],[0,2,4,5,6,7],399736832⟩

theorem verified0211_0113 : state0211_0113.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0114 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,7,2)],[0,2,4,5,6,7],395313152⟩

theorem verified0211_0114 : state0211_0114.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0115 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,8,2)],[0,2,4,5,6,7],395313152⟩

theorem verified0211_0115 : state0211_0115.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0116 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,3,2)],[0,2,4,5,6,7],399736832⟩

theorem verified0211_0116 : state0211_0116.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0117 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,5,2)],[0,2,4,5,6,7],389742592⟩

theorem verified0211_0117 : state0211_0117.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0118 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,1,2)],[0,2,4,5,6,7],379420672⟩

theorem verified0211_0118 : state0211_0118.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0119 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,1)],[0,2,4,5,6,7],357900288⟩

theorem verified0211_0119 : state0211_0119.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0120 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,7)],[0,2,4,5,6,7],342065152⟩

theorem verified0211_0120 : state0211_0120.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0121 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,8)],[0,2,4,5,6,7],342065152⟩

theorem verified0211_0121 : state0211_0121.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0122 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,3)],[0,2,4,5,6,7],340836352⟩

theorem verified0211_0122 : state0211_0122.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0123 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,4)],[0,2,4,5,6,7],340836352⟩

theorem verified0211_0123 : state0211_0123.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0124 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,3,4)],[0,2,4,5,6,7],342802432⟩

theorem verified0211_0124 : state0211_0124.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0125 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,4,3)],[0,2,4,5,6,7],342802432⟩

theorem verified0211_0125 : state0211_0125.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0126 : PriceSearch.SearchPosition := ⟨6,11,[(1,0,1),(3,9,10)],[0,2,4,5,6,7],338542592⟩

theorem verified0211_0126 : state0211_0126.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0127 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,3,1)],[0,2,4,5,6,7],354107392⟩

theorem verified0211_0127 : state0211_0127.Tested ledger0211 ranks0211 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0211_0128 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,4,1)],[0,2,4,5,6,7],354107392⟩

theorem verified0211_0128 : state0211_0128.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0129 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,6)],[0,2,4,5,6,7],338706432⟩

theorem verified0211_0129 : state0211_0129.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0130 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,5,1)],[0,2,4,5,6,7],346980352⟩

theorem verified0211_0130 : state0211_0130.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0131 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,7,1)],[0,2,4,5,6,7],344358912⟩

theorem verified0211_0131 : state0211_0131.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0132 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,8,1)],[0,2,4,5,6,7],344358912⟩

theorem verified0211_0132 : state0211_0132.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0133 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,1),(3,6,1)],[0,2,4,5,6,7],354516992⟩

theorem verified0211_0133 : state0211_0133.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0134 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,5,9)],[0,2,4,5,6,7],336494592⟩

theorem verified0211_0134 : state0211_0134.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0135 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,9,5)],[0,2,4,5,6,7],338116608⟩

theorem verified0211_0135 : state0211_0135.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0136 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,3,9)],[0,2,4,5,6,7],336248832⟩

theorem verified0211_0136 : state0211_0136.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0137 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,1),(3,4,9)],[0,2,4,5,6,7],336248832⟩

theorem verified0211_0137 : state0211_0137.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0138 : PriceSearch.SearchPosition := ⟨6,9,[(1,0,3),(3,0,2)],[0,2,4,5,6,7],419561472⟩

theorem verified0211_0138 : state0211_0138.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0139 : PriceSearch.SearchPosition := ⟨6,10,[(1,0,9),(3,0,2)],[0,2,4,5,6,7],409198592⟩

theorem verified0211_0139 : state0211_0139.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0140 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,1)],[0,2,3,4,5,6,7],275382272⟩

private def saved0211_0140 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0102 verified0211_0102 (
    PriceSearch.Saved.insert state0211_0103 verified0211_0103 (
    PriceSearch.Saved.insert state0211_0104 verified0211_0104 (
    PriceSearch.Saved.insert state0211_0105 verified0211_0105 (
    PriceSearch.Saved.insert state0211_0106 verified0211_0106 (
    PriceSearch.Saved.insert state0211_0107 verified0211_0107 (
    PriceSearch.Saved.insert state0211_0108 verified0211_0108 (
    PriceSearch.Saved.insert state0211_0109 verified0211_0109 (
    PriceSearch.Saved.insert state0211_0110 verified0211_0110 (
    PriceSearch.Saved.insert state0211_0111 verified0211_0111 (
    PriceSearch.Saved.insert state0211_0112 verified0211_0112 (
    PriceSearch.Saved.insert state0211_0113 verified0211_0113 (
    PriceSearch.Saved.insert state0211_0114 verified0211_0114 (
    PriceSearch.Saved.insert state0211_0115 verified0211_0115 (
    PriceSearch.Saved.insert state0211_0116 verified0211_0116 (
    PriceSearch.Saved.insert state0211_0117 verified0211_0117 (
    PriceSearch.Saved.insert state0211_0118 verified0211_0118 (
    PriceSearch.Saved.insert state0211_0119 verified0211_0119 (
    PriceSearch.Saved.insert state0211_0120 verified0211_0120 (
    PriceSearch.Saved.insert state0211_0121 verified0211_0121 (
    PriceSearch.Saved.insert state0211_0122 verified0211_0122 (
    PriceSearch.Saved.insert state0211_0123 verified0211_0123 (
    PriceSearch.Saved.insert state0211_0124 verified0211_0124 (
    PriceSearch.Saved.insert state0211_0125 verified0211_0125 (
    PriceSearch.Saved.insert state0211_0126 verified0211_0126 (
    PriceSearch.Saved.insert state0211_0127 verified0211_0127 (
    PriceSearch.Saved.insert state0211_0128 verified0211_0128 (
    PriceSearch.Saved.insert state0211_0129 verified0211_0129 (
    PriceSearch.Saved.insert state0211_0130 verified0211_0130 (
    PriceSearch.Saved.insert state0211_0131 verified0211_0131 (
    PriceSearch.Saved.insert state0211_0132 verified0211_0132 (
    PriceSearch.Saved.insert state0211_0133 verified0211_0133 (
    PriceSearch.Saved.insert state0211_0134 verified0211_0134 (
    PriceSearch.Saved.insert state0211_0135 verified0211_0135 (
    PriceSearch.Saved.insert state0211_0136 verified0211_0136 (
    PriceSearch.Saved.insert state0211_0137 verified0211_0137 (
    PriceSearch.Saved.empty ledger0211 ranks0211))))))))))))))))))))))))))))))))))))

theorem verified0211_0140 : state0211_0140.Tested ledger0211 ranks0211 :=
  saved0211_0140.completes state0211_0140 (by decide +kernel)

def state0211_0141 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,4)],[0,2,3,4,5,6,7],205504512⟩

theorem verified0211_0141 : state0211_0141.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0142 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,6)],[0,2,3,4,5,6,7],196247552⟩

theorem verified0211_0142 : state0211_0142.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0143 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,8)],[0,2,3,4,5,6,7],194199552⟩

theorem verified0211_0143 : state0211_0143.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0144 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,7)],[0,2,3,4,5,6,7],194199552⟩

theorem verified0211_0144 : state0211_0144.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0145 : PriceSearch.SearchPosition := ⟨7,10,[(1,9,1)],[0,2,3,4,5,6,7],165773312⟩

theorem verified0211_0145 : state0211_0145.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0146 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,2)],[0,2,3,4,5,6,7],209027072⟩

theorem verified0211_0146 : state0211_0146.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0147 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,3)],[0,2,3,4,5,6,7],205504512⟩

private def saved0211_0147 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0138 verified0211_0138 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0147 : state0211_0147.Tested ledger0211 ranks0211 :=
  saved0211_0147.completes state0211_0147 (by decide +kernel)

def state0211_0148 : PriceSearch.SearchPosition := ⟨7,9,[(1,0,5)],[0,2,3,4,5,6,7],195428352⟩

theorem verified0211_0148 : state0211_0148.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0149 : PriceSearch.SearchPosition := ⟨7,10,[(1,0,9)],[0,2,3,4,5,6,7],200589312⟩

private def saved0211_0149 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0139 verified0211_0139 (
    PriceSearch.Saved.empty ledger0211 ranks0211)

theorem verified0211_0149 : state0211_0149.Tested ledger0211 ranks0211 :=
  saved0211_0149.completes state0211_0149 (by decide +kernel)

def state0211_0150 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,1)],[0,2,3,4,5,6,7],162660352⟩

theorem verified0211_0150 : state0211_0150.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0151 : PriceSearch.SearchPosition := ⟨7,9,[(1,4,1)],[0,2,3,4,5,6,7],165527552⟩

theorem verified0211_0151 : state0211_0151.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0152 : PriceSearch.SearchPosition := ⟨7,9,[(1,3,1)],[0,2,3,4,5,6,7],165527552⟩

theorem verified0211_0152 : state0211_0152.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0153 : PriceSearch.SearchPosition := ⟨7,9,[(1,5,1)],[0,2,3,4,5,6,7],150700032⟩

theorem verified0211_0153 : state0211_0153.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0154 : PriceSearch.SearchPosition := ⟨7,9,[(1,2,1)],[0,2,3,4,5,6,7],162332672⟩

theorem verified0211_0154 : state0211_0154.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0155 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,1)],[0,2,3,4,5,6,7],152338432⟩

theorem verified0211_0155 : state0211_0155.Tested ledger0211 ranks0211 :=
  by decide +kernel

def state0211_0156 : PriceSearch.SearchPosition := ledger0211.rootPosition

private def saved0211_0156 : PriceSearch.Saved ledger0211 ranks0211 :=
  PriceSearch.Saved.insert state0211_0140 verified0211_0140 (
    PriceSearch.Saved.insert state0211_0141 verified0211_0141 (
    PriceSearch.Saved.insert state0211_0142 verified0211_0142 (
    PriceSearch.Saved.insert state0211_0143 verified0211_0143 (
    PriceSearch.Saved.insert state0211_0144 verified0211_0144 (
    PriceSearch.Saved.insert state0211_0145 verified0211_0145 (
    PriceSearch.Saved.insert state0211_0146 verified0211_0146 (
    PriceSearch.Saved.insert state0211_0147 verified0211_0147 (
    PriceSearch.Saved.insert state0211_0148 verified0211_0148 (
    PriceSearch.Saved.insert state0211_0149 verified0211_0149 (
    PriceSearch.Saved.insert state0211_0150 verified0211_0150 (
    PriceSearch.Saved.insert state0211_0151 verified0211_0151 (
    PriceSearch.Saved.insert state0211_0152 verified0211_0152 (
    PriceSearch.Saved.insert state0211_0153 verified0211_0153 (
    PriceSearch.Saved.insert state0211_0154 verified0211_0154 (
    PriceSearch.Saved.insert state0211_0155 verified0211_0155 (
    PriceSearch.Saved.empty ledger0211 ranks0211))))))))))))))))

theorem verified0211_0156 : state0211_0156.Tested ledger0211 ranks0211 :=
  saved0211_0156.completes state0211_0156 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0211 : ledger0211.sortedSlot ranks0211 0=true :=
  by decide +kernel

private theorem ordered_1_0211 : ledger0211.sortedSlot ranks0211 1=true :=
  by decide +kernel

private theorem ordered_2_0211 : ledger0211.sortedSlot ranks0211 2=true :=
  by decide +kernel

private theorem ordered_3_0211 : ledger0211.sortedSlot ranks0211 3=true :=
  by decide +kernel

private theorem ordered_4_0211 : ledger0211.sortedSlot ranks0211 4=true :=
  by decide +kernel

private theorem ordered_5_0211 : ledger0211.sortedSlot ranks0211 5=true :=
  by decide +kernel

private theorem ordered_6_0211 : ledger0211.sortedSlot ranks0211 6=true :=
  by decide +kernel

private theorem ordered_7_0211 : ledger0211.sortedSlot ranks0211 7=true :=
  by decide +kernel

private theorem names_0_0211 : ledger0211.coveredSlot ranks0211 0=true :=
  by decide +kernel

private theorem names_1_0211 : ledger0211.coveredSlot ranks0211 1=true :=
  by decide +kernel

private theorem names_2_0211 : ledger0211.coveredSlot ranks0211 2=true :=
  by decide +kernel

private theorem names_3_0211 : ledger0211.coveredSlot ranks0211 3=true :=
  by decide +kernel

private theorem names_4_0211 : ledger0211.coveredSlot ranks0211 4=true :=
  by decide +kernel

private theorem names_5_0211 : ledger0211.coveredSlot ranks0211 5=true :=
  by decide +kernel

private theorem names_6_0211 : ledger0211.coveredSlot ranks0211 6=true :=
  by decide +kernel

private theorem names_7_0211 : ledger0211.coveredSlot ranks0211 7=true :=
  by decide +kernel

private theorem checkedSlots0211 : ledger0211.slotChecks ranks0211=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0211.sortedSlot ranks0211 u && ledger0211.coveredSlot ranks0211 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0211,names_0_0211⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0211,names_1_0211⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0211,names_2_0211⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0211,names_3_0211⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0211,names_4_0211⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0211,names_5_0211⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0211,names_6_0211⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0211,names_7_0211⟩)

private theorem pair0_2_0211 : ledger0211.rawTestPair ranks0211 0 2=true :=
  by decide +kernel

private theorem pairs0_0211 : (List.finRange 8).all (ledger0211.rawTestPair ranks0211 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0211.rawTestPair ranks0211 0)
    (by decide +kernel) (by decide +kernel) pair0_2_0211 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair1_2_0211 : ledger0211.rawTestPair ranks0211 1 2=true :=
  by decide +kernel

private theorem pairs1_0211 : (List.finRange 8).all (ledger0211.rawTestPair ranks0211 1)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0211.rawTestPair ranks0211 1)
    (by decide +kernel) (by decide +kernel) pair1_2_0211 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem pair2_3_0211 : ledger0211.rawTestPair ranks0211 2 3=true :=
  by decide +kernel

private theorem pair2_4_0211 : ledger0211.rawTestPair ranks0211 2 4=true :=
  by decide +kernel

private theorem pair2_5_0211 : ledger0211.rawTestPair ranks0211 2 5=true :=
  by decide +kernel

private theorem pair2_6_0211 : ledger0211.rawTestPair ranks0211 2 6=true :=
  by decide +kernel

private theorem pair2_7_0211 : ledger0211.rawTestPair ranks0211 2 7=true :=
  by decide +kernel

private theorem pairs2_0211 : (List.finRange 8).all (ledger0211.rawTestPair ranks0211 2)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0211.rawTestPair ranks0211 2)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) pair2_3_0211 pair2_4_0211 pair2_5_0211 pair2_6_0211 pair2_7_0211

private theorem pairs3_0211 : (List.finRange 8).all (ledger0211.rawTestPair ranks0211 3)=true :=
  by decide +kernel

private theorem pairs4_0211 : (List.finRange 8).all (ledger0211.rawTestPair ranks0211 4)=true :=
  by decide +kernel

private theorem pairs5_0211 : (List.finRange 8).all (ledger0211.rawTestPair ranks0211 5)=true :=
  by decide +kernel

private theorem pairs6_0211 : (List.finRange 8).all (ledger0211.rawTestPair ranks0211 6)=true :=
  by decide +kernel

private theorem pairs7_0211 : (List.finRange 8).all (ledger0211.rawTestPair ranks0211 7)=true :=
  by decide +kernel

private theorem tail_0_0211 : ledger0211.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0211 : ledger0211.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0211 : ledger0211.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0211 : ledger0211.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0211 : ledger0211.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0211 : ledger0211.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0211 : ledger0211.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0211 : ledger0211.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0211 : ledger0211.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0211 : ledger0211.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0211 : ledger0211.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0211 : ledger0211.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0211 : ledger0211.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0211 : ledger0211.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0211 : ledger0211.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0211 : ledger0211.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0211 : ledger0211.searchHeader ranks0211=true :=
  ledger0211.header_of_parts ranks0211 checkedSlots0211
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0211.rawTestPair ranks0211 u)) pairs0_0211 pairs1_0211 pairs2_0211 pairs3_0211 pairs4_0211 pairs5_0211 pairs6_0211 pairs7_0211)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0211.tailWindow) tail_0_0211 tail_1_0211 tail_2_0211 tail_3_0211 tail_4_0211 tail_5_0211 tail_6_0211 tail_7_0211 tail_8_0211 tail_9_0211 tail_10_0211 tail_11_0211 tail_12_0211 tail_13_0211 tail_14_0211 tail_15_0211)

theorem covered0211 : ledger0211.Certificate :=
  ledger0211.certificate_search ranks0211 checkedHeader0211 Subtrees.verified0211_0156

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0208 : ledger0208.sortedSlot ranks0208 0=true :=
  by decide +kernel

private theorem ordered_1_0208 : ledger0208.sortedSlot ranks0208 1=true :=
  by decide +kernel

private theorem ordered_2_0208 : ledger0208.sortedSlot ranks0208 2=true :=
  by decide +kernel

private theorem ordered_3_0208 : ledger0208.sortedSlot ranks0208 3=true :=
  by decide +kernel

private theorem ordered_4_0208 : ledger0208.sortedSlot ranks0208 4=true :=
  by decide +kernel

private theorem ordered_5_0208 : ledger0208.sortedSlot ranks0208 5=true :=
  by decide +kernel

private theorem ordered_6_0208 : ledger0208.sortedSlot ranks0208 6=true :=
  by decide +kernel

private theorem ordered_7_0208 : ledger0208.sortedSlot ranks0208 7=true :=
  by decide +kernel

private theorem names_0_0208 : ledger0208.coveredSlot ranks0208 0=true :=
  by decide +kernel

private theorem names_1_0208 : ledger0208.coveredSlot ranks0208 1=true :=
  by decide +kernel

private theorem names_2_0208 : ledger0208.coveredSlot ranks0208 2=true :=
  by decide +kernel

private theorem names_3_0208 : ledger0208.coveredSlot ranks0208 3=true :=
  by decide +kernel

private theorem names_4_0208 : ledger0208.coveredSlot ranks0208 4=true :=
  by decide +kernel

private theorem names_5_0208 : ledger0208.coveredSlot ranks0208 5=true :=
  by decide +kernel

private theorem names_6_0208 : ledger0208.coveredSlot ranks0208 6=true :=
  by decide +kernel

private theorem names_7_0208 : ledger0208.coveredSlot ranks0208 7=true :=
  by decide +kernel

private theorem checkedSlots0208 : ledger0208.slotChecks ranks0208=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0208.sortedSlot ranks0208 u && ledger0208.coveredSlot ranks0208 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0208,names_0_0208⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0208,names_1_0208⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0208,names_2_0208⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0208,names_3_0208⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0208,names_4_0208⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0208,names_5_0208⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0208,names_6_0208⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0208,names_7_0208⟩)

theorem covered0208 : ledger0208.Certificate :=
  ledger0208.certificate_fixed ranks0208 checkedSlots0208 (by decide +kernel)

private theorem ordered_0_0207 : ledger0207.sortedSlot ranks0207 0=true :=
  by decide +kernel

private theorem ordered_1_0207 : ledger0207.sortedSlot ranks0207 1=true :=
  by decide +kernel

private theorem ordered_2_0207 : ledger0207.sortedSlot ranks0207 2=true :=
  by decide +kernel

private theorem ordered_3_0207 : ledger0207.sortedSlot ranks0207 3=true :=
  by decide +kernel

private theorem ordered_4_0207 : ledger0207.sortedSlot ranks0207 4=true :=
  by decide +kernel

private theorem ordered_5_0207 : ledger0207.sortedSlot ranks0207 5=true :=
  by decide +kernel

private theorem ordered_6_0207 : ledger0207.sortedSlot ranks0207 6=true :=
  by decide +kernel

private theorem ordered_7_0207 : ledger0207.sortedSlot ranks0207 7=true :=
  by decide +kernel

private theorem names_0_0207 : ledger0207.coveredSlot ranks0207 0=true :=
  by decide +kernel

private theorem names_1_0207 : ledger0207.coveredSlot ranks0207 1=true :=
  by decide +kernel

private theorem names_2_0207 : ledger0207.coveredSlot ranks0207 2=true :=
  by decide +kernel

private theorem names_3_0207 : ledger0207.coveredSlot ranks0207 3=true :=
  by decide +kernel

private theorem names_4_0207 : ledger0207.coveredSlot ranks0207 4=true :=
  by decide +kernel

private theorem names_5_0207 : ledger0207.coveredSlot ranks0207 5=true :=
  by decide +kernel

private theorem names_6_0207 : ledger0207.coveredSlot ranks0207 6=true :=
  by decide +kernel

private theorem names_7_0207 : ledger0207.coveredSlot ranks0207 7=true :=
  by decide +kernel

private theorem checkedSlots0207 : ledger0207.slotChecks ranks0207=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0207.sortedSlot ranks0207 u && ledger0207.coveredSlot ranks0207 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0207,names_0_0207⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0207,names_1_0207⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0207,names_2_0207⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0207,names_3_0207⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0207,names_4_0207⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0207,names_5_0207⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0207,names_6_0207⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0207,names_7_0207⟩)

theorem covered0207 : ledger0207.Certificate :=
  ledger0207.certificate_fixed ranks0207 checkedSlots0207 (by decide +kernel)

private theorem ordered_0_0210 : ledger0210.sortedSlot ranks0210 0=true :=
  by decide +kernel

private theorem ordered_1_0210 : ledger0210.sortedSlot ranks0210 1=true :=
  by decide +kernel

private theorem ordered_2_0210 : ledger0210.sortedSlot ranks0210 2=true :=
  by decide +kernel

private theorem ordered_3_0210 : ledger0210.sortedSlot ranks0210 3=true :=
  by decide +kernel

private theorem ordered_4_0210 : ledger0210.sortedSlot ranks0210 4=true :=
  by decide +kernel

private theorem ordered_5_0210 : ledger0210.sortedSlot ranks0210 5=true :=
  by decide +kernel

private theorem ordered_6_0210 : ledger0210.sortedSlot ranks0210 6=true :=
  by decide +kernel

private theorem ordered_7_0210 : ledger0210.sortedSlot ranks0210 7=true :=
  by decide +kernel

private theorem names_0_0210 : ledger0210.coveredSlot ranks0210 0=true :=
  by decide +kernel

private theorem names_1_0210 : ledger0210.coveredSlot ranks0210 1=true :=
  by decide +kernel

private theorem names_2_0210 : ledger0210.coveredSlot ranks0210 2=true :=
  by decide +kernel

private theorem names_3_0210 : ledger0210.coveredSlot ranks0210 3=true :=
  by decide +kernel

private theorem names_4_0210 : ledger0210.coveredSlot ranks0210 4=true :=
  by decide +kernel

private theorem names_5_0210 : ledger0210.coveredSlot ranks0210 5=true :=
  by decide +kernel

private theorem names_6_0210 : ledger0210.coveredSlot ranks0210 6=true :=
  by decide +kernel

private theorem names_7_0210 : ledger0210.coveredSlot ranks0210 7=true :=
  by decide +kernel

private theorem checkedSlots0210 : ledger0210.slotChecks ranks0210=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0210.sortedSlot ranks0210 u && ledger0210.coveredSlot ranks0210 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0210,names_0_0210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0210,names_1_0210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0210,names_2_0210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0210,names_3_0210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0210,names_4_0210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0210,names_5_0210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0210,names_6_0210⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0210,names_7_0210⟩)

theorem covered0210 : ledger0210.Certificate :=
  ledger0210.certificate_fixed ranks0210 checkedSlots0210 (by decide +kernel)

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_0218 : ledger0218.sortedSlot ranks0218 0=true :=
  by decide +kernel

private theorem ordered_1_0218 : ledger0218.sortedSlot ranks0218 1=true :=
  by decide +kernel

private theorem ordered_2_0218 : ledger0218.sortedSlot ranks0218 2=true :=
  by decide +kernel

private theorem ordered_3_0218 : ledger0218.sortedSlot ranks0218 3=true :=
  by decide +kernel

private theorem ordered_4_0218 : ledger0218.sortedSlot ranks0218 4=true :=
  by decide +kernel

private theorem ordered_5_0218 : ledger0218.sortedSlot ranks0218 5=true :=
  by decide +kernel

private theorem ordered_6_0218 : ledger0218.sortedSlot ranks0218 6=true :=
  by decide +kernel

private theorem ordered_7_0218 : ledger0218.sortedSlot ranks0218 7=true :=
  by decide +kernel

private theorem names_0_0218 : ledger0218.coveredSlot ranks0218 0=true :=
  by decide +kernel

private theorem names_1_0218 : ledger0218.coveredSlot ranks0218 1=true :=
  by decide +kernel

private theorem names_2_0218 : ledger0218.coveredSlot ranks0218 2=true :=
  by decide +kernel

private theorem names_3_0218 : ledger0218.coveredSlot ranks0218 3=true :=
  by decide +kernel

private theorem names_4_0218 : ledger0218.coveredSlot ranks0218 4=true :=
  by decide +kernel

private theorem names_5_0218 : ledger0218.coveredSlot ranks0218 5=true :=
  by decide +kernel

private theorem names_6_0218 : ledger0218.coveredSlot ranks0218 6=true :=
  by decide +kernel

private theorem names_7_0218 : ledger0218.coveredSlot ranks0218 7=true :=
  by decide +kernel

private theorem checkedSlots0218 : ledger0218.slotChecks ranks0218=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger0218.sortedSlot ranks0218 u && ledger0218.coveredSlot ranks0218 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_0218,names_0_0218⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_0218,names_1_0218⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_0218,names_2_0218⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_0218,names_3_0218⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_0218,names_4_0218⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_0218,names_5_0218⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_0218,names_6_0218⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_0218,names_7_0218⟩)

private theorem pair0_1_0218 : ledger0218.rawTestPair ranks0218 0 1=true :=
  by decide +kernel

private theorem pair0_2_0218 : ledger0218.rawTestPair ranks0218 0 2=true :=
  by decide +kernel

private theorem pair0_3_0218 : ledger0218.rawTestPair ranks0218 0 3=true :=
  by decide +kernel

private theorem pair0_4_0218 : ledger0218.rawTestPair ranks0218 0 4=true :=
  by decide +kernel

private theorem pair0_5_0218 : ledger0218.rawTestPair ranks0218 0 5=true :=
  by decide +kernel

private theorem pair0_6_0218 : ledger0218.rawTestPair ranks0218 0 6=true :=
  by decide +kernel

private theorem pair0_7_0218 : ledger0218.rawTestPair ranks0218 0 7=true :=
  by decide +kernel

private theorem pairs0_0218 : (List.finRange 8).all (ledger0218.rawTestPair ranks0218 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger0218.rawTestPair ranks0218 0)
    (by decide +kernel) pair0_1_0218 pair0_2_0218 pair0_3_0218 pair0_4_0218 pair0_5_0218 pair0_6_0218 pair0_7_0218

private theorem pairs1_0218 : (List.finRange 8).all (ledger0218.rawTestPair ranks0218 1)=true :=
  by decide +kernel

private theorem pairs2_0218 : (List.finRange 8).all (ledger0218.rawTestPair ranks0218 2)=true :=
  by decide +kernel

private theorem pairs3_0218 : (List.finRange 8).all (ledger0218.rawTestPair ranks0218 3)=true :=
  by decide +kernel

private theorem pairs4_0218 : (List.finRange 8).all (ledger0218.rawTestPair ranks0218 4)=true :=
  by decide +kernel

private theorem pairs5_0218 : (List.finRange 8).all (ledger0218.rawTestPair ranks0218 5)=true :=
  by decide +kernel

private theorem pairs6_0218 : (List.finRange 8).all (ledger0218.rawTestPair ranks0218 6)=true :=
  by decide +kernel

private theorem pairs7_0218 : (List.finRange 8).all (ledger0218.rawTestPair ranks0218 7)=true :=
  by decide +kernel

private theorem tail_0_0218 : ledger0218.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_0218 : ledger0218.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_0218 : ledger0218.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_0218 : ledger0218.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_0218 : ledger0218.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_0218 : ledger0218.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_0218 : ledger0218.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_0218 : ledger0218.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_0218 : ledger0218.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_0218 : ledger0218.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_0218 : ledger0218.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_0218 : ledger0218.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_0218 : ledger0218.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_0218 : ledger0218.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_0218 : ledger0218.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_0218 : ledger0218.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader0218 : ledger0218.searchHeader ranks0218=true :=
  ledger0218.header_of_parts ranks0218 checkedSlots0218
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger0218.rawTestPair ranks0218 u)) pairs0_0218 pairs1_0218 pairs2_0218 pairs3_0218 pairs4_0218 pairs5_0218 pairs6_0218 pairs7_0218)
    (PriceSearch.PriceLedger.sixteen (p:=ledger0218.tailWindow) tail_0_0218 tail_1_0218 tail_2_0218 tail_3_0218 tail_4_0218 tail_5_0218 tail_6_0218 tail_7_0218 tail_8_0218 tail_9_0218 tail_10_0218 tail_11_0218 tail_12_0218 tail_13_0218 tail_14_0218 tail_15_0218)

private def state0218_0000 : PriceSearch.SearchPosition := ⟨2,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(2,1,2)],[0,7],1404567552⟩

private theorem verified0218_0000 : state0218_0000.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0001 : PriceSearch.SearchPosition := ⟨2,9,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4),(2,1,8)],[0,7],1349517312⟩

private theorem verified0218_0001 : state0218_0001.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0002 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,4)],[0,2,7],1188298752⟩

private def saved0218_0002 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0000 verified0218_0000 (
    PriceSearch.Saved.insert state0218_0001 verified0218_0001 (
    PriceSearch.Saved.empty ledger0218 ranks0218))

private theorem verified0218_0002 : state0218_0002.Tested ledger0218 ranks0218 :=
  saved0218_0002.completes state0218_0002 (by decide +kernel)

private def state0218_0003 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,8)],[0,2,7],1121452032⟩

private theorem verified0218_0003 : state0218_0003.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0004 : PriceSearch.SearchPosition := ⟨3,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,2),(6,1,6)],[0,2,7],1121452032⟩

private theorem verified0218_0004 : state0218_0004.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0005 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(1,0,8)],[0,2,6,7],916979712⟩

private theorem verified0218_0005 : state0218_0005.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0006 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,2)],[0,2,6,7],948436992⟩

private def saved0218_0006 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0002 verified0218_0002 (
    PriceSearch.Saved.insert state0218_0003 verified0218_0003 (
    PriceSearch.Saved.insert state0218_0004 verified0218_0004 (
    PriceSearch.Saved.empty ledger0218 ranks0218)))

private theorem verified0218_0006 : state0218_0006.Tested ledger0218 ranks0218 :=
  saved0218_0006.completes state0218_0006 (by decide +kernel)

private def state0218_0007 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,5)],[0,2,6,7],909115392⟩

private theorem verified0218_0007 : state0218_0007.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0008 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,1)],[0,2,6,7],905183232⟩

private theorem verified0218_0008 : state0218_0008.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0009 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,7)],[0,2,6,7],909115392⟩

private theorem verified0218_0009 : state0218_0009.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0010 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,6)],[0,2,6,7],905183232⟩

private theorem verified0218_0010 : state0218_0010.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0011 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,3)],[0,2,6,7],909115392⟩

private theorem verified0218_0011 : state0218_0011.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0012 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,3),(5,0,4),(1,0,4)],[0,2,6,7],881590272⟩

private theorem verified0218_0012 : state0218_0012.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0013 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,4),(1,8,2)],[0,2,6,7],873725952⟩

private theorem verified0218_0013 : state0218_0013.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0014 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,3),(5,0,8),(6,1,4)],[0,1,2,7],916979712⟩

private theorem verified0218_0014 : state0218_0014.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0015 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,4)],[0,1,2,6,7],751828992⟩

private def saved0218_0015 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0005 verified0218_0005 (
    PriceSearch.Saved.insert state0218_0006 verified0218_0006 (
    PriceSearch.Saved.insert state0218_0007 verified0218_0007 (
    PriceSearch.Saved.insert state0218_0008 verified0218_0008 (
    PriceSearch.Saved.insert state0218_0009 verified0218_0009 (
    PriceSearch.Saved.insert state0218_0010 verified0218_0010 (
    PriceSearch.Saved.insert state0218_0011 verified0218_0011 (
    PriceSearch.Saved.insert state0218_0012 verified0218_0012 (
    PriceSearch.Saved.insert state0218_0013 verified0218_0013 (
    PriceSearch.Saved.empty ledger0218 ranks0218)))))))))

private theorem verified0218_0015 : state0218_0015.Tested ledger0218 ranks0218 :=
  saved0218_0015.completes state0218_0015 (by decide +kernel)

private def state0218_0016 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,6)],[0,1,2,6,7],696778752⟩

private theorem verified0218_0016 : state0218_0016.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0017 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,0,8)],[0,1,2,6,7],700710912⟩

private def saved0218_0017 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0014 verified0218_0014 (
    PriceSearch.Saved.empty ledger0218 ranks0218)

private theorem verified0218_0017 : state0218_0017.Tested ledger0218 ranks0218 :=
  saved0218_0017.completes state0218_0017 (by decide +kernel)

private def state0218_0018 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,5)],[0,1,2,6,7],692846592⟩

private theorem verified0218_0018 : state0218_0018.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0019 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,7)],[0,1,2,6,7],692846592⟩

private theorem verified0218_0019 : state0218_0019.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0020 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,3)],[0,1,2,6,7],692846592⟩

private theorem verified0218_0020 : state0218_0020.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0021 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,1)],[0,1,2,6,7],688914432⟩

private theorem verified0218_0021 : state0218_0021.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0022 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,0,2)],[0,1,2,6,7],684982272⟩

private theorem verified0218_0022 : state0218_0022.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0023 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,3),(5,8,4)],[0,1,2,6,7],649592832⟩

private theorem verified0218_0023 : state0218_0023.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0024 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,7,4)],[0,1,2,6,7],645660672⟩

private theorem verified0218_0024 : state0218_0024.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0025 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,3),(5,5,4)],[0,1,2,6,7],645660672⟩

private theorem verified0218_0025 : state0218_0025.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0026 : PriceSearch.SearchPosition := ⟨4,8,[(3,0,1),(4,1,5),(5,0,4),(6,1,4)],[0,1,2,7],944504832⟩

private theorem verified0218_0026 : state0218_0026.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0027 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,5),(5,0,4)],[0,1,2,6,7],704643072⟩

private def saved0218_0027 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0026 verified0218_0026 (
    PriceSearch.Saved.empty ledger0218 ranks0218)

private theorem verified0218_0027 : state0218_0027.Tested ledger0218 ranks0218 :=
  saved0218_0027.completes state0218_0027 (by decide +kernel)

private def state0218_0028 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,5),(5,0,8)],[0,1,2,6,7],651558912⟩

private theorem verified0218_0028 : state0218_0028.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0029 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,7),(5,0,4)],[0,1,2,6,7],696778752⟩

private theorem verified0218_0029 : state0218_0029.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0030 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,7),(5,0,8)],[0,1,2,6,7],647626752⟩

private theorem verified0218_0030 : state0218_0030.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0031 : PriceSearch.SearchPosition := ⟨3,9,[(3,0,1),(4,1,8),(5,0,4),(6,1,4),(7,0,3)],[0,1,2],1154875392⟩

private theorem verified0218_0031 : state0218_0031.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0032 : PriceSearch.SearchPosition := ⟨4,9,[(3,0,1),(4,1,8),(5,0,4),(6,1,4)],[0,1,2,7],938606592⟩

private def saved0218_0032 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0031 verified0218_0031 (
    PriceSearch.Saved.empty ledger0218 ranks0218)

private theorem verified0218_0032 : state0218_0032.Tested ledger0218 ranks0218 :=
  saved0218_0032.completes state0218_0032 (by decide +kernel)

private def state0218_0033 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,8),(5,0,4)],[0,1,2,6,7],700710912⟩

private def saved0218_0033 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0032 verified0218_0032 (
    PriceSearch.Saved.empty ledger0218 ranks0218)

private theorem verified0218_0033 : state0218_0033.Tested ledger0218 ranks0218 :=
  saved0218_0033.completes state0218_0033 (by decide +kernel)

private def state0218_0034 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(4,1,8),(5,0,9)],[0,1,2,6,7],647626752⟩

private theorem verified0218_0034 : state0218_0034.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0035 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(4,1,8),(5,0,6)],[0,1,2,6,7],647626752⟩

private theorem verified0218_0035 : state0218_0035.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0036 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,4),(6,1,4)],[0,1,2,5,7],688914432⟩

private theorem verified0218_0036 : state0218_0036.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0037 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,6),(6,1,4)],[0,1,2,5,7],696778752⟩

private theorem verified0218_0037 : state0218_0037.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0038 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,0),(6,1,4)],[0,1,2,5,7],688914432⟩

private theorem verified0218_0038 : state0218_0038.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0039 : PriceSearch.SearchPosition := ⟨5,8,[(3,0,1),(4,1,2),(6,1,4)],[0,1,2,5,7],684982272⟩

private theorem verified0218_0039 : state0218_0039.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0040 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,4)],[0,1,2,5,6,7],460849152⟩

private def saved0218_0040 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0036 verified0218_0036 (
    PriceSearch.Saved.empty ledger0218 ranks0218)

private theorem verified0218_0040 : state0218_0040.Tested ledger0218 ranks0218 :=
  saved0218_0040.completes state0218_0040 (by decide +kernel)

private def state0218_0041 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,1,8)],[0,1,2,5,6,7],466747392⟩

private def saved0218_0041 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0033 verified0218_0033 (
    PriceSearch.Saved.insert state0218_0034 verified0218_0034 (
    PriceSearch.Saved.insert state0218_0035 verified0218_0035 (
    PriceSearch.Saved.empty ledger0218 ranks0218)))

private theorem verified0218_0041 : state0218_0041.Tested ledger0218 ranks0218 :=
  saved0218_0041.completes state0218_0041 (by decide +kernel)

private def state0218_0042 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,3)],[0,1,2,5,6,7],511967232⟩

private def saved0218_0042 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0015 verified0218_0015 (
    PriceSearch.Saved.insert state0218_0016 verified0218_0016 (
    PriceSearch.Saved.insert state0218_0017 verified0218_0017 (
    PriceSearch.Saved.insert state0218_0018 verified0218_0018 (
    PriceSearch.Saved.insert state0218_0019 verified0218_0019 (
    PriceSearch.Saved.insert state0218_0020 verified0218_0020 (
    PriceSearch.Saved.insert state0218_0021 verified0218_0021 (
    PriceSearch.Saved.insert state0218_0022 verified0218_0022 (
    PriceSearch.Saved.insert state0218_0023 verified0218_0023 (
    PriceSearch.Saved.insert state0218_0024 verified0218_0024 (
    PriceSearch.Saved.insert state0218_0025 verified0218_0025 (
    PriceSearch.Saved.empty ledger0218 ranks0218)))))))))))

private theorem verified0218_0042 : state0218_0042.Tested ledger0218 ranks0218 :=
  saved0218_0042.completes state0218_0042 (by decide +kernel)

private def state0218_0043 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,5)],[0,1,2,5,6,7],468713472⟩

private def saved0218_0043 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0027 verified0218_0027 (
    PriceSearch.Saved.insert state0218_0028 verified0218_0028 (
    PriceSearch.Saved.empty ledger0218 ranks0218))

private theorem verified0218_0043 : state0218_0043.Tested ledger0218 ranks0218 :=
  saved0218_0043.completes state0218_0043 (by decide +kernel)

private def state0218_0044 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,7)],[0,1,2,5,6,7],468713472⟩

private def saved0218_0044 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0029 verified0218_0029 (
    PriceSearch.Saved.insert state0218_0030 verified0218_0030 (
    PriceSearch.Saved.empty ledger0218 ranks0218))

private theorem verified0218_0044 : state0218_0044.Tested ledger0218 ranks0218 :=
  saved0218_0044.completes state0218_0044 (by decide +kernel)

private def state0218_0045 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,6)],[0,1,2,5,6,7],460849152⟩

private def saved0218_0045 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0037 verified0218_0037 (
    PriceSearch.Saved.empty ledger0218 ranks0218)

private theorem verified0218_0045 : state0218_0045.Tested ledger0218 ranks0218 :=
  saved0218_0045.completes state0218_0045 (by decide +kernel)

private def state0218_0046 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,0)],[0,1,2,5,6,7],452984832⟩

private def saved0218_0046 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0038 verified0218_0038 (
    PriceSearch.Saved.empty ledger0218 ranks0218)

private theorem verified0218_0046 : state0218_0046.Tested ledger0218 ranks0218 :=
  saved0218_0046.completes state0218_0046 (by decide +kernel)

private def state0218_0047 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,1,2)],[0,1,2,5,6,7],456916992⟩

private def saved0218_0047 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0039 verified0218_0039 (
    PriceSearch.Saved.empty ledger0218 ranks0218)

private theorem verified0218_0047 : state0218_0047.Tested ledger0218 ranks0218 :=
  saved0218_0047.completes state0218_0047 (by decide +kernel)

private def state0218_0048 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,8,3)],[0,1,2,5,6,7],409731072⟩

private theorem verified0218_0048 : state0218_0048.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0049 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,5,3)],[0,1,2,5,6,7],405798912⟩

private theorem verified0218_0049 : state0218_0049.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0050 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,6,3)],[0,1,2,5,6,7],405798912⟩

private theorem verified0218_0050 : state0218_0050.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0051 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,4,3)],[0,1,2,5,6,7],405798912⟩

private theorem verified0218_0051 : state0218_0051.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0052 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,2,3)],[0,1,2,5,6,7],394002432⟩

private theorem verified0218_0052 : state0218_0052.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0053 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,0,3)],[0,1,2,5,6,7],386138112⟩

private theorem verified0218_0053 : state0218_0053.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0054 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,7,3)],[0,1,2,5,6,7],382205952⟩

private theorem verified0218_0054 : state0218_0054.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0055 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,8,7)],[0,1,2,5,6,7],362545152⟩

private theorem verified0218_0055 : state0218_0055.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0056 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,5,7)],[0,1,2,5,6,7],362545152⟩

private theorem verified0218_0056 : state0218_0056.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0057 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,4,7)],[0,1,2,5,6,7],362545152⟩

private theorem verified0218_0057 : state0218_0057.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0058 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,8,0)],[0,1,2,5,6,7],354680832⟩

private theorem verified0218_0058 : state0218_0058.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0059 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,6,7)],[0,1,2,5,6,7],354680832⟩

private theorem verified0218_0059 : state0218_0059.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0060 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,4,2)],[0,1,2,5,6,7],354680832⟩

private theorem verified0218_0060 : state0218_0060.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0061 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,4,8)],[0,1,2,5,6,7],350748672⟩

private theorem verified0218_0061 : state0218_0061.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0062 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,5,8)],[0,1,2,5,6,7],348782592⟩

private theorem verified0218_0062 : state0218_0062.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0063 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,4,0)],[0,1,2,5,6,7],354680832⟩

private theorem verified0218_0063 : state0218_0063.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0064 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,8,2)],[0,1,2,5,6,7],350748672⟩

private theorem verified0218_0064 : state0218_0064.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0065 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(4,8,9)],[0,1,2,5,6,7],347799552⟩

private theorem verified0218_0065 : state0218_0065.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0066 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,6,8)],[0,1,2,5,6,7],346816512⟩

private theorem verified0218_0066 : state0218_0066.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0067 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,2,4)],[0,1,2,5,6,7],342884352⟩

private theorem verified0218_0067 : state0218_0067.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0068 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,2,7)],[0,1,2,5,6,7],350748672⟩

private theorem verified0218_0068 : state0218_0068.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0069 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,4,6)],[0,1,2,5,6,7],354680832⟩

private theorem verified0218_0069 : state0218_0069.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0070 : PriceSearch.SearchPosition := ⟨6,8,[(3,0,1),(4,6,2)],[0,1,2,5,6,7],346816512⟩

private theorem verified0218_0070 : state0218_0070.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0071 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(4,8,6)],[0,1,2,5,6,7],348782592⟩

private theorem verified0218_0071 : state0218_0071.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0072 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,1)],[0,1,2,4,5,6,7],272105472⟩

private def saved0218_0072 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0040 verified0218_0040 (
    PriceSearch.Saved.insert state0218_0041 verified0218_0041 (
    PriceSearch.Saved.insert state0218_0042 verified0218_0042 (
    PriceSearch.Saved.insert state0218_0043 verified0218_0043 (
    PriceSearch.Saved.insert state0218_0044 verified0218_0044 (
    PriceSearch.Saved.insert state0218_0045 verified0218_0045 (
    PriceSearch.Saved.insert state0218_0046 verified0218_0046 (
    PriceSearch.Saved.insert state0218_0047 verified0218_0047 (
    PriceSearch.Saved.insert state0218_0048 verified0218_0048 (
    PriceSearch.Saved.insert state0218_0049 verified0218_0049 (
    PriceSearch.Saved.insert state0218_0050 verified0218_0050 (
    PriceSearch.Saved.insert state0218_0051 verified0218_0051 (
    PriceSearch.Saved.insert state0218_0052 verified0218_0052 (
    PriceSearch.Saved.insert state0218_0053 verified0218_0053 (
    PriceSearch.Saved.insert state0218_0054 verified0218_0054 (
    PriceSearch.Saved.insert state0218_0055 verified0218_0055 (
    PriceSearch.Saved.insert state0218_0056 verified0218_0056 (
    PriceSearch.Saved.insert state0218_0057 verified0218_0057 (
    PriceSearch.Saved.insert state0218_0058 verified0218_0058 (
    PriceSearch.Saved.insert state0218_0059 verified0218_0059 (
    PriceSearch.Saved.insert state0218_0060 verified0218_0060 (
    PriceSearch.Saved.insert state0218_0061 verified0218_0061 (
    PriceSearch.Saved.insert state0218_0062 verified0218_0062 (
    PriceSearch.Saved.insert state0218_0063 verified0218_0063 (
    PriceSearch.Saved.insert state0218_0064 verified0218_0064 (
    PriceSearch.Saved.insert state0218_0065 verified0218_0065 (
    PriceSearch.Saved.insert state0218_0066 verified0218_0066 (
    PriceSearch.Saved.insert state0218_0067 verified0218_0067 (
    PriceSearch.Saved.insert state0218_0068 verified0218_0068 (
    PriceSearch.Saved.insert state0218_0069 verified0218_0069 (
    PriceSearch.Saved.insert state0218_0070 verified0218_0070 (
    PriceSearch.Saved.insert state0218_0071 verified0218_0071 (
    PriceSearch.Saved.empty ledger0218 ranks0218))))))))))))))))))))))))))))))))

private theorem verified0218_0072 : state0218_0072.Tested ledger0218 ranks0218 :=
  saved0218_0072.completes state0218_0072 (by decide +kernel)

private def state0218_0073 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,5)],[0,1,2,4,5,6,7],185597952⟩

private theorem verified0218_0073 : state0218_0073.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0074 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,8)],[0,1,2,4,5,6,7],177733632⟩

private theorem verified0218_0074 : state0218_0074.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0075 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,2)],[0,1,2,4,5,6,7],177733632⟩

private theorem verified0218_0075 : state0218_0075.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0076 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,4)],[0,1,2,4,5,6,7],181665792⟩

private theorem verified0218_0076 : state0218_0076.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0077 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,3)],[0,1,2,4,5,6,7],181665792⟩

private theorem verified0218_0077 : state0218_0077.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0078 : PriceSearch.SearchPosition := ⟨7,9,[(3,8,1)],[0,1,2,4,5,6,7],154140672⟩

private theorem verified0218_0078 : state0218_0078.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0079 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,7)],[0,1,2,4,5,6,7],169869312⟩

private theorem verified0218_0079 : state0218_0079.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0080 : PriceSearch.SearchPosition := ⟨7,8,[(3,0,6)],[0,1,2,4,5,6,7],169869312⟩

private theorem verified0218_0080 : state0218_0080.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0081 : PriceSearch.SearchPosition := ⟨7,8,[(3,3,1)],[0,1,2,4,5,6,7],154140672⟩

private theorem verified0218_0081 : state0218_0081.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0082 : PriceSearch.SearchPosition := ⟨7,8,[(3,4,1)],[0,1,2,4,5,6,7],154140672⟩

private theorem verified0218_0082 : state0218_0082.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0083 : PriceSearch.SearchPosition := ⟨7,8,[(3,6,1)],[0,1,2,4,5,6,7],146276352⟩

private theorem verified0218_0083 : state0218_0083.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0084 : PriceSearch.SearchPosition := ⟨7,8,[(3,7,1)],[0,1,2,4,5,6,7],146276352⟩

private theorem verified0218_0084 : state0218_0084.Tested ledger0218 ranks0218 :=
  by decide +kernel

private def state0218_0085 : PriceSearch.SearchPosition := ledger0218.rootPosition

private def saved0218_0085 : PriceSearch.Saved ledger0218 ranks0218 :=
  PriceSearch.Saved.insert state0218_0072 verified0218_0072 (
    PriceSearch.Saved.insert state0218_0073 verified0218_0073 (
    PriceSearch.Saved.insert state0218_0074 verified0218_0074 (
    PriceSearch.Saved.insert state0218_0075 verified0218_0075 (
    PriceSearch.Saved.insert state0218_0076 verified0218_0076 (
    PriceSearch.Saved.insert state0218_0077 verified0218_0077 (
    PriceSearch.Saved.insert state0218_0078 verified0218_0078 (
    PriceSearch.Saved.insert state0218_0079 verified0218_0079 (
    PriceSearch.Saved.insert state0218_0080 verified0218_0080 (
    PriceSearch.Saved.insert state0218_0081 verified0218_0081 (
    PriceSearch.Saved.insert state0218_0082 verified0218_0082 (
    PriceSearch.Saved.insert state0218_0083 verified0218_0083 (
    PriceSearch.Saved.insert state0218_0084 verified0218_0084 (
    PriceSearch.Saved.empty ledger0218 ranks0218)))))))))))))

private theorem verified0218_0085 : state0218_0085.Tested ledger0218 ranks0218 :=
  saved0218_0085.completes state0218_0085 (by decide +kernel)

theorem covered0218 : ledger0218.Certificate :=
  ledger0218.certificate_search ranks0218 checkedHeader0218 verified0218_0085

end Levine.BookPair.PriceChecks
