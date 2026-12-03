import Levine.BookPairPriceData.Part057
import Levine.BookPairPriceData.Part059
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part057
import Levine.BookPairPriceRankData.Part059
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2923_0000 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,2),(4,1,3)],[0,7],1339895808⟩

theorem verified2923_0000 : state2923_0000.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0001 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,2),(4,1,11)],[0,7],1298939904⟩

theorem verified2923_0001 : state2923_0001.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0002 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,2),(4,1,9)],[0,7],1297219584⟩

theorem verified2923_0002 : state2923_0002.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0003 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,2),(4,1,10)],[0,7],1297219584⟩

theorem verified2923_0003 : state2923_0003.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0004 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,2)],[0,4,7],1165406208⟩

private def saved2923_0004 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0000 verified2923_0000 (
    PriceSearch.Saved.insert state2923_0001 verified2923_0001 (
    PriceSearch.Saved.insert state2923_0002 verified2923_0002 (
    PriceSearch.Saved.insert state2923_0003 verified2923_0003 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))

theorem verified2923_0004 : state2923_0004.Tested ledger2923 ranks2923 :=
  saved2923_0004.completes state2923_0004 (by decide +kernel)

def state2923_0005 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,11)],[0,4,7],1092876288⟩

theorem verified2923_0005 : state2923_0005.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0006 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,9)],[0,4,7],1091155968⟩

theorem verified2923_0006 : state2923_0006.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0007 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,10)],[0,4,7],1091155968⟩

theorem verified2923_0007 : state2923_0007.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0008 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,6)],[0,4,7],1089712128⟩

theorem verified2923_0008 : state2923_0008.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0009 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,7)],[0,4,7],1089712128⟩

theorem verified2923_0009 : state2923_0009.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0010 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,8)],[0,4,7],1088729088⟩

theorem verified2923_0010 : state2923_0010.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0011 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,4)],[0,4,7],1103474688⟩

theorem verified2923_0011 : state2923_0011.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0012 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2),(2,1,0)],[0,4,7],1079304192⟩

theorem verified2923_0012 : state2923_0012.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0013 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,2)],[0,2,4,7],925212672⟩

private def saved2923_0013 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0004 verified2923_0004 (
    PriceSearch.Saved.insert state2923_0005 verified2923_0005 (
    PriceSearch.Saved.insert state2923_0006 verified2923_0006 (
    PriceSearch.Saved.insert state2923_0007 verified2923_0007 (
    PriceSearch.Saved.insert state2923_0008 verified2923_0008 (
    PriceSearch.Saved.insert state2923_0009 verified2923_0009 (
    PriceSearch.Saved.insert state2923_0010 verified2923_0010 (
    PriceSearch.Saved.insert state2923_0011 verified2923_0011 (
    PriceSearch.Saved.insert state2923_0012 verified2923_0012 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))

theorem verified2923_0013 : state2923_0013.Tested ledger2923 ranks2923 :=
  saved2923_0013.completes state2923_0013 (by decide +kernel)

def state2923_0014 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,5)],[0,2,4,7],877805568⟩

theorem verified2923_0014 : state2923_0014.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0015 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,5),(6,1,4),(1,0,11)],[0,2,4,7],870494208⟩

theorem verified2923_0015 : state2923_0015.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0016 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,9)],[0,2,4,7],868773888⟩

theorem verified2923_0016 : state2923_0016.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0017 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,10)],[0,2,4,7],868773888⟩

theorem verified2923_0017 : state2923_0017.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0018 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,6)],[0,2,4,7],866992128⟩

theorem verified2923_0018 : state2923_0018.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0019 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,7)],[0,2,4,7],866992128⟩

theorem verified2923_0019 : state2923_0019.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0020 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,8)],[0,2,4,7],866009088⟩

theorem verified2923_0020 : state2923_0020.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0021 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,1)],[0,2,4,7],873381888⟩

theorem verified2923_0021 : state2923_0021.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0022 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,4)],[0,2,4,7],856793088⟩

theorem verified2923_0022 : state2923_0022.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0023 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,4),(1,0,3)],[0,2,4,7],851877888⟩

theorem verified2923_0023 : state2923_0023.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0024 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,2),(4,1,3)],[0,7],1344897024⟩

theorem verified2923_0024 : state2923_0024.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0025 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,2),(4,1,11)],[0,7],1298325504⟩

theorem verified2923_0025 : state2923_0025.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0026 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,2),(4,1,9)],[0,7],1296605184⟩

theorem verified2923_0026 : state2923_0026.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0027 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,2)],[0,4,7],1158610944⟩

private def saved2923_0027 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0024 verified2923_0024 (
    PriceSearch.Saved.insert state2923_0025 verified2923_0025 (
    PriceSearch.Saved.insert state2923_0026 verified2923_0026 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))

theorem verified2923_0027 : state2923_0027.Tested ledger2923 ranks2923 :=
  saved2923_0027.completes state2923_0027 (by decide +kernel)

def state2923_0028 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,11)],[0,4,7],1090781184⟩

theorem verified2923_0028 : state2923_0028.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0029 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,9)],[0,4,7],1089060864⟩

theorem verified2923_0029 : state2923_0029.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0030 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,10)],[0,4,7],1089060864⟩

theorem verified2923_0030 : state2923_0030.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0031 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,6)],[0,4,7],1087217664⟩

theorem verified2923_0031 : state2923_0031.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0032 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,7)],[0,4,7],1087217664⟩

theorem verified2923_0032 : state2923_0032.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0033 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,4)],[0,4,7],1101103104⟩

theorem verified2923_0033 : state2923_0033.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0034 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,8)],[0,4,7],1086234624⟩

theorem verified2923_0034 : state2923_0034.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0035 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2),(2,1,0)],[0,4,7],1069928448⟩

theorem verified2923_0035 : state2923_0035.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0036 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,2)],[0,2,4,7],927596544⟩

private def saved2923_0036 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0027 verified2923_0027 (
    PriceSearch.Saved.insert state2923_0028 verified2923_0028 (
    PriceSearch.Saved.insert state2923_0029 verified2923_0029 (
    PriceSearch.Saved.insert state2923_0030 verified2923_0030 (
    PriceSearch.Saved.insert state2923_0031 verified2923_0031 (
    PriceSearch.Saved.insert state2923_0032 verified2923_0032 (
    PriceSearch.Saved.insert state2923_0033 verified2923_0033 (
    PriceSearch.Saved.insert state2923_0034 verified2923_0034 (
    PriceSearch.Saved.insert state2923_0035 verified2923_0035 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))

theorem verified2923_0036 : state2923_0036.Tested ledger2923 ranks2923 :=
  saved2923_0036.completes state2923_0036 (by decide +kernel)

def state2923_0037 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,5),(6,1,5),(1,0,11)],[0,2,4,7],872669184⟩

theorem verified2923_0037 : state2923_0037.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0038 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,5)],[0,2,4,7],874020864⟩

theorem verified2923_0038 : state2923_0038.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0039 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,9)],[0,2,4,7],870948864⟩

theorem verified2923_0039 : state2923_0039.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0040 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,10)],[0,2,4,7],870948864⟩

theorem verified2923_0040 : state2923_0040.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0041 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,6)],[0,2,4,7],868982784⟩

theorem verified2923_0041 : state2923_0041.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0042 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,7)],[0,2,4,7],868982784⟩

theorem verified2923_0042 : state2923_0042.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0043 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,8)],[0,2,4,7],867999744⟩

theorem verified2923_0043 : state2923_0043.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0044 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,4)],[0,2,4,7],864927744⟩

theorem verified2923_0044 : state2923_0044.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0045 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,1)],[0,2,4,7],865665024⟩

theorem verified2923_0045 : state2923_0045.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0046 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,0,3)],[0,2,4,7],857063424⟩

theorem verified2923_0046 : state2923_0046.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0047 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,5),(6,1,5),(1,11,2)],[0,2,4,7],817004544⟩

theorem verified2923_0047 : state2923_0047.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0048 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,5),(1,3,2)],[0,2,4,7],816758784⟩

theorem verified2923_0048 : state2923_0048.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0049 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,5),(6,1,11),(1,0,2)],[0,2,4,7],882874368⟩

theorem verified2923_0049 : state2923_0049.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0050 : PriceSearch.SearchPosition := ⟨4,13,[(3,0,1),(5,0,5),(6,1,11),(1,0,12)],[0,2,4,7],827209728⟩

theorem verified2923_0050 : state2923_0050.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0051 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,2),(1,0,2)],[0,2,4,7],879525888⟩

theorem verified2923_0051 : state2923_0051.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0052 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,9),(1,0,2)],[0,2,4,7],881154048⟩

theorem verified2923_0052 : state2923_0052.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0053 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,10),(1,0,2)],[0,2,4,7],881154048⟩

theorem verified2923_0053 : state2923_0053.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0054 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,7),(1,0,2)],[0,2,4,7],879372288⟩

theorem verified2923_0054 : state2923_0054.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0055 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,8),(1,0,2)],[0,2,4,7],879372288⟩

theorem verified2923_0055 : state2923_0055.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0056 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,5),(6,1,6),(1,0,2)],[0,2,4,7],878389248⟩

theorem verified2923_0056 : state2923_0056.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0057 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,3)],[0,1,2,4,7],654901248⟩

theorem verified2923_0057 : state2923_0057.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0058 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,4)],[0,1,2,4,7],690143232⟩

private def saved2923_0058 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0013 verified2923_0013 (
    PriceSearch.Saved.insert state2923_0014 verified2923_0014 (
    PriceSearch.Saved.insert state2923_0015 verified2923_0015 (
    PriceSearch.Saved.insert state2923_0016 verified2923_0016 (
    PriceSearch.Saved.insert state2923_0017 verified2923_0017 (
    PriceSearch.Saved.insert state2923_0018 verified2923_0018 (
    PriceSearch.Saved.insert state2923_0019 verified2923_0019 (
    PriceSearch.Saved.insert state2923_0020 verified2923_0020 (
    PriceSearch.Saved.insert state2923_0021 verified2923_0021 (
    PriceSearch.Saved.insert state2923_0022 verified2923_0022 (
    PriceSearch.Saved.insert state2923_0023 verified2923_0023 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))))

theorem verified2923_0058 : state2923_0058.Tested ledger2923 ranks2923 :=
  saved2923_0058.completes state2923_0058 (by decide +kernel)

def state2923_0059 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,5),(6,1,11)],[0,1,2,4,7],655300608⟩

private def saved2923_0059 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0049 verified2923_0049 (
    PriceSearch.Saved.insert state2923_0050 verified2923_0050 (
    PriceSearch.Saved.empty ledger2923 ranks2923))

theorem verified2923_0059 : state2923_0059.Tested ledger2923 ranks2923 :=
  saved2923_0059.completes state2923_0059 (by decide +kernel)

def state2923_0060 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,5)],[0,1,2,4,7],698302464⟩

private def saved2923_0060 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0036 verified2923_0036 (
    PriceSearch.Saved.insert state2923_0037 verified2923_0037 (
    PriceSearch.Saved.insert state2923_0038 verified2923_0038 (
    PriceSearch.Saved.insert state2923_0039 verified2923_0039 (
    PriceSearch.Saved.insert state2923_0040 verified2923_0040 (
    PriceSearch.Saved.insert state2923_0041 verified2923_0041 (
    PriceSearch.Saved.insert state2923_0042 verified2923_0042 (
    PriceSearch.Saved.insert state2923_0043 verified2923_0043 (
    PriceSearch.Saved.insert state2923_0044 verified2923_0044 (
    PriceSearch.Saved.insert state2923_0045 verified2923_0045 (
    PriceSearch.Saved.insert state2923_0046 verified2923_0046 (
    PriceSearch.Saved.insert state2923_0047 verified2923_0047 (
    PriceSearch.Saved.insert state2923_0048 verified2923_0048 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))))))

theorem verified2923_0060 : state2923_0060.Tested ledger2923 ranks2923 :=
  saved2923_0060.completes state2923_0060 (by decide +kernel)

def state2923_0061 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,2)],[0,1,2,4,7],654901248⟩

private def saved2923_0061 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0051 verified2923_0051 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0061 : state2923_0061.Tested ledger2923 ranks2923 :=
  saved2923_0061.completes state2923_0061 (by decide +kernel)

def state2923_0062 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,9)],[0,1,2,4,7],653580288⟩

private def saved2923_0062 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0052 verified2923_0052 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0062 : state2923_0062.Tested ledger2923 ranks2923 :=
  saved2923_0062.completes state2923_0062 (by decide +kernel)

def state2923_0063 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,10)],[0,1,2,4,7],653580288⟩

private def saved2923_0063 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0053 verified2923_0053 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0063 : state2923_0063.Tested ledger2923 ranks2923 :=
  saved2923_0063.completes state2923_0063 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2923_0064 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,8)],[0,1,2,4,7],651460608⟩

private def saved2923_0064 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0055 verified2923_0055 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0064 : state2923_0064.Tested ledger2923 ranks2923 :=
  saved2923_0064.completes state2923_0064 (by decide +kernel)

def state2923_0065 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,7)],[0,1,2,4,7],651460608⟩

private def saved2923_0065 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0054 verified2923_0054 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0065 : state2923_0065.Tested ledger2923 ranks2923 :=
  saved2923_0065.completes state2923_0065 (by decide +kernel)

def state2923_0066 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,6)],[0,1,2,4,7],650477568⟩

private def saved2923_0066 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0056 verified2923_0056 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0066 : state2923_0066.Tested ledger2923 ranks2923 :=
  saved2923_0066.completes state2923_0066 (by decide +kernel)

def state2923_0067 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,1,0)],[0,1,2,4,7],615309312⟩

theorem verified2923_0067 : state2923_0067.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0068 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,5),(6,0,5)],[0,1,2,4,7],588693504⟩

theorem verified2923_0068 : state2923_0068.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0069 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,5),(6,11,5)],[0,1,2,4,7],578494464⟩

theorem verified2923_0069 : state2923_0069.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0070 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,2),(4,1,3)],[0,7],1344897024⟩

theorem verified2923_0070 : state2923_0070.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0071 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,2),(4,1,11)],[0,7],1298325504⟩

theorem verified2923_0071 : state2923_0071.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0072 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,2),(4,1,9)],[0,7],1296605184⟩

theorem verified2923_0072 : state2923_0072.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0073 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,2),(4,1,10)],[0,7],1296605184⟩

theorem verified2923_0073 : state2923_0073.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0074 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,2)],[0,4,7],1158610944⟩

private def saved2923_0074 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0070 verified2923_0070 (
    PriceSearch.Saved.insert state2923_0071 verified2923_0071 (
    PriceSearch.Saved.insert state2923_0072 verified2923_0072 (
    PriceSearch.Saved.insert state2923_0073 verified2923_0073 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))

theorem verified2923_0074 : state2923_0074.Tested ledger2923 ranks2923 :=
  saved2923_0074.completes state2923_0074 (by decide +kernel)

def state2923_0075 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,11)],[0,4,7],1090781184⟩

theorem verified2923_0075 : state2923_0075.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0076 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,9)],[0,4,7],1089060864⟩

theorem verified2923_0076 : state2923_0076.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0077 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,10)],[0,4,7],1089060864⟩

theorem verified2923_0077 : state2923_0077.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0078 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,6)],[0,4,7],1087217664⟩

theorem verified2923_0078 : state2923_0078.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0079 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,7)],[0,4,7],1087217664⟩

theorem verified2923_0079 : state2923_0079.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0080 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,8)],[0,4,7],1086234624⟩

theorem verified2923_0080 : state2923_0080.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0081 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,5)],[0,4,7],1081196544⟩

theorem verified2923_0081 : state2923_0081.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0082 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4),(2,1,4)],[0,4,7],1094221824⟩

theorem verified2923_0082 : state2923_0082.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0083 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,2),(4,1,3)],[0,7],1339895808⟩

theorem verified2923_0083 : state2923_0083.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0084 : PriceSearch.SearchPosition := ⟨2,12,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,2),(4,1,11)],[0,7],1298939904⟩

theorem verified2923_0084 : state2923_0084.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0085 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,2),(4,1,9)],[0,7],1297219584⟩

theorem verified2923_0085 : state2923_0085.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0086 : PriceSearch.SearchPosition := ⟨2,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,2),(4,1,10)],[0,7],1297219584⟩

theorem verified2923_0086 : state2923_0086.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0087 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,2)],[0,4,7],1165406208⟩

private def saved2923_0087 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0083 verified2923_0083 (
    PriceSearch.Saved.insert state2923_0084 verified2923_0084 (
    PriceSearch.Saved.insert state2923_0085 verified2923_0085 (
    PriceSearch.Saved.insert state2923_0086 verified2923_0086 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))

theorem verified2923_0087 : state2923_0087.Tested ledger2923 ranks2923 :=
  saved2923_0087.completes state2923_0087 (by decide +kernel)

def state2923_0088 : PriceSearch.SearchPosition := ⟨3,12,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,11)],[0,4,7],1095886848⟩

theorem verified2923_0088 : state2923_0088.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0089 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,9)],[0,4,7],1094166528⟩

theorem verified2923_0089 : state2923_0089.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0090 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,10)],[0,4,7],1094166528⟩

theorem verified2923_0090 : state2923_0090.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0091 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,6)],[0,4,7],1092722688⟩

theorem verified2923_0091 : state2923_0091.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0092 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,7)],[0,4,7],1092722688⟩

theorem verified2923_0092 : state2923_0092.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0093 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,8)],[0,4,7],1091739648⟩

theorem verified2923_0093 : state2923_0093.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0094 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,4)],[0,4,7],1108721664⟩

theorem verified2923_0094 : state2923_0094.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0095 : PriceSearch.SearchPosition := ⟨3,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5),(2,1,0)],[0,4,7],1079549952⟩

theorem verified2923_0095 : state2923_0095.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0096 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,5)],[0,2,4,7],933224448⟩

private def saved2923_0096 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0087 verified2923_0087 (
    PriceSearch.Saved.insert state2923_0088 verified2923_0088 (
    PriceSearch.Saved.insert state2923_0089 verified2923_0089 (
    PriceSearch.Saved.insert state2923_0090 verified2923_0090 (
    PriceSearch.Saved.insert state2923_0091 verified2923_0091 (
    PriceSearch.Saved.insert state2923_0092 verified2923_0092 (
    PriceSearch.Saved.insert state2923_0093 verified2923_0093 (
    PriceSearch.Saved.insert state2923_0094 verified2923_0094 (
    PriceSearch.Saved.insert state2923_0095 verified2923_0095 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))

theorem verified2923_0096 : state2923_0096.Tested ledger2923 ranks2923 :=
  saved2923_0096.completes state2923_0096 (by decide +kernel)

def state2923_0097 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,4)],[0,2,4,7],927596544⟩

private def saved2923_0097 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0074 verified2923_0074 (
    PriceSearch.Saved.insert state2923_0075 verified2923_0075 (
    PriceSearch.Saved.insert state2923_0076 verified2923_0076 (
    PriceSearch.Saved.insert state2923_0077 verified2923_0077 (
    PriceSearch.Saved.insert state2923_0078 verified2923_0078 (
    PriceSearch.Saved.insert state2923_0079 verified2923_0079 (
    PriceSearch.Saved.insert state2923_0080 verified2923_0080 (
    PriceSearch.Saved.insert state2923_0081 verified2923_0081 (
    PriceSearch.Saved.insert state2923_0082 verified2923_0082 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))

theorem verified2923_0097 : state2923_0097.Tested ledger2923 ranks2923 :=
  saved2923_0097.completes state2923_0097 (by decide +kernel)

def state2923_0098 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,4),(1,0,2),(6,1,11)],[0,2,4,7],885884928⟩

theorem verified2923_0098 : state2923_0098.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0099 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,9)],[0,2,4,7],884164608⟩

theorem verified2923_0099 : state2923_0099.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0100 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,10)],[0,2,4,7],884164608⟩

theorem verified2923_0100 : state2923_0100.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0101 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,2)],[0,2,4,7],882622464⟩

theorem verified2923_0101 : state2923_0101.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0102 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,8)],[0,2,4,7],882253824⟩

theorem verified2923_0102 : state2923_0102.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0103 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,7)],[0,2,4,7],882253824⟩

theorem verified2923_0103 : state2923_0103.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0104 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,6)],[0,2,4,7],881270784⟩

theorem verified2923_0104 : state2923_0104.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0105 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,3)],[0,2,4,7],883851264⟩

theorem verified2923_0105 : state2923_0105.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0106 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,1,0)],[0,2,4,7],834945024⟩

theorem verified2923_0106 : state2923_0106.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0107 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,0,5)],[0,2,4,7],837869568⟩

theorem verified2923_0107 : state2923_0107.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0108 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,3,4)],[0,2,4,7],807911424⟩

theorem verified2923_0108 : state2923_0108.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0109 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,0,4)],[0,2,4,7],828801024⟩

theorem verified2923_0109 : state2923_0109.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0110 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,4),(1,0,2),(6,11,4)],[0,2,4,7],807297024⟩

theorem verified2923_0110 : state2923_0110.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0111 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,4),(1,0,2),(6,11,5)],[0,2,4,7],804261888⟩

theorem verified2923_0111 : state2923_0111.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0112 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,9,4)],[0,2,4,7],805330944⟩

theorem verified2923_0112 : state2923_0112.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0113 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,10,4)],[0,2,4,7],805330944⟩

theorem verified2923_0113 : state2923_0113.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0114 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,2),(6,2,4)],[0,2,4,7],799555584⟩

theorem verified2923_0114 : state2923_0114.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0115 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,6),(6,1,5)],[0,2,4,7],874020864⟩

theorem verified2923_0115 : state2923_0115.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0116 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,6),(6,1,4)],[0,2,4,7],868982784⟩

theorem verified2923_0116 : state2923_0116.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0117 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,7),(6,1,5)],[0,2,4,7],874020864⟩

theorem verified2923_0117 : state2923_0117.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0118 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,4),(1,0,8),(6,1,5)],[0,2,4,7],873037824⟩

theorem verified2923_0118 : state2923_0118.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0119 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,7)],[0,2,4,6,7],666329088⟩

private def saved2923_0119 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0117 verified2923_0117 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0119 : state2923_0119.Tested ledger2923 ranks2923 :=
  saved2923_0119.completes state2923_0119 (by decide +kernel)

def state2923_0120 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,2)],[0,2,4,6,7],721600512⟩

private def saved2923_0120 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0096 verified2923_0096 (
    PriceSearch.Saved.insert state2923_0097 verified2923_0097 (
    PriceSearch.Saved.insert state2923_0098 verified2923_0098 (
    PriceSearch.Saved.insert state2923_0099 verified2923_0099 (
    PriceSearch.Saved.insert state2923_0100 verified2923_0100 (
    PriceSearch.Saved.insert state2923_0101 verified2923_0101 (
    PriceSearch.Saved.insert state2923_0102 verified2923_0102 (
    PriceSearch.Saved.insert state2923_0103 verified2923_0103 (
    PriceSearch.Saved.insert state2923_0104 verified2923_0104 (
    PriceSearch.Saved.insert state2923_0105 verified2923_0105 (
    PriceSearch.Saved.insert state2923_0106 verified2923_0106 (
    PriceSearch.Saved.insert state2923_0107 verified2923_0107 (
    PriceSearch.Saved.insert state2923_0108 verified2923_0108 (
    PriceSearch.Saved.insert state2923_0109 verified2923_0109 (
    PriceSearch.Saved.insert state2923_0110 verified2923_0110 (
    PriceSearch.Saved.insert state2923_0111 verified2923_0111 (
    PriceSearch.Saved.insert state2923_0112 verified2923_0112 (
    PriceSearch.Saved.insert state2923_0113 verified2923_0113 (
    PriceSearch.Saved.insert state2923_0114 verified2923_0114 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))))))))))))

theorem verified2923_0120 : state2923_0120.Tested ledger2923 ranks2923 :=
  saved2923_0120.completes state2923_0120 (by decide +kernel)

def state2923_0121 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,8)],[0,2,4,6,7],665346048⟩

private def saved2923_0121 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0118 verified2923_0118 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0121 : state2923_0121.Tested ledger2923 ranks2923 :=
  saved2923_0121.completes state2923_0121 (by decide +kernel)

def state2923_0122 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,4),(1,0,11)],[0,2,4,6,7],670169088⟩

theorem verified2923_0122 : state2923_0122.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0123 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,9)],[0,2,4,6,7],668448768⟩

theorem verified2923_0123 : state2923_0123.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0124 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,10)],[0,2,4,6,7],668448768⟩

theorem verified2923_0124 : state2923_0124.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0125 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,6)],[0,2,4,6,7],666329088⟩

private def saved2923_0125 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0115 verified2923_0115 (
    PriceSearch.Saved.insert state2923_0116 verified2923_0116 (
    PriceSearch.Saved.empty ledger2923 ranks2923))

theorem verified2923_0125 : state2923_0125.Tested ledger2923 ranks2923 :=
  saved2923_0125.completes state2923_0125 (by decide +kernel)

def state2923_0126 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,1)],[0,2,4,6,7],668172288⟩

theorem verified2923_0126 : state2923_0126.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0127 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,3)],[0,2,4,6,7],660799488⟩

theorem verified2923_0127 : state2923_0127.Tested ledger2923 ranks2923 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2923_0128 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,5)],[0,2,4,6,7],682364928⟩

theorem verified2923_0128 : state2923_0128.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0129 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,0,4)],[0,2,4,6,7],652259328⟩

theorem verified2923_0129 : state2923_0129.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0130 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,4),(1,11,2)],[0,2,4,6,7],611463168⟩

theorem verified2923_0130 : state2923_0130.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0131 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,4,2)],[0,2,4,6,7],608944128⟩

theorem verified2923_0131 : state2923_0131.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0132 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,3,2)],[0,2,4,6,7],606609408⟩

theorem verified2923_0132 : state2923_0132.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0133 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,5,2)],[0,2,4,6,7],608083968⟩

theorem verified2923_0133 : state2923_0133.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0134 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,4),(1,9,2)],[0,2,4,6,7],607776768⟩

theorem verified2923_0134 : state2923_0134.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0135 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,11),(1,0,2)],[0,2,4,6,7],670015488⟩

theorem verified2923_0135 : state2923_0135.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0136 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,11),(1,0,5)],[0,2,4,6,7],628727808⟩

theorem verified2923_0136 : state2923_0136.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0137 : PriceSearch.SearchPosition := ⟨5,13,[(3,0,1),(5,0,11),(1,0,12)],[0,2,4,6,7],619296768⟩

theorem verified2923_0137 : state2923_0137.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0138 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,11),(1,0,9)],[0,2,4,6,7],617699328⟩

theorem verified2923_0138 : state2923_0138.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0139 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,11),(1,0,10)],[0,2,4,6,7],617699328⟩

theorem verified2923_0139 : state2923_0139.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0140 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,11),(1,0,4)],[0,2,4,6,7],611739648⟩

theorem verified2923_0140 : state2923_0140.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0141 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,2),(1,0,2),(6,1,4)],[0,2,4,7],878235648⟩

theorem verified2923_0141 : state2923_0141.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0142 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,2),(1,0,2),(6,1,5)],[0,2,4,7],879525888⟩

theorem verified2923_0142 : state2923_0142.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0143 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,2),(1,0,2)],[0,2,4,6,7],663379968⟩

private def saved2923_0143 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0141 verified2923_0141 (
    PriceSearch.Saved.insert state2923_0142 verified2923_0142 (
    PriceSearch.Saved.empty ledger2923 ranks2923))

theorem verified2923_0143 : state2923_0143.Tested ledger2923 ranks2923 :=
  saved2923_0143.completes state2923_0143 (by decide +kernel)

def state2923_0144 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,2),(1,0,11)],[0,2,4,6,7],623013888⟩

theorem verified2923_0144 : state2923_0144.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0145 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,2),(1,0,9)],[0,2,4,6,7],621293568⟩

theorem verified2923_0145 : state2923_0145.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0146 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,2),(1,0,10)],[0,2,4,6,7],621293568⟩

theorem verified2923_0146 : state2923_0146.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0147 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,2),(1,0,3)],[0,2,4,6,7],615579648⟩

theorem verified2923_0147 : state2923_0147.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0148 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,3),(1,0,2)],[0,2,4,6,7],667987968⟩

theorem verified2923_0148 : state2923_0148.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0149 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(1,0,2)],[0,2,4,6,7],668295168⟩

theorem verified2923_0149 : state2923_0149.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0150 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(1,0,5)],[0,2,4,6,7],627007488⟩

theorem verified2923_0150 : state2923_0150.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0151 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,9),(1,0,11)],[0,2,4,6,7],617699328⟩

theorem verified2923_0151 : state2923_0151.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0152 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,9),(1,0,10)],[0,2,4,6,7],619388928⟩

theorem verified2923_0152 : state2923_0152.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0153 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,10),(1,0,2)],[0,2,4,6,7],668295168⟩

theorem verified2923_0153 : state2923_0153.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0154 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,10),(1,0,5)],[0,2,4,6,7],627007488⟩

theorem verified2923_0154 : state2923_0154.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0155 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,10),(1,0,11)],[0,2,4,6,7],617699328⟩

theorem verified2923_0155 : state2923_0155.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0156 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,10),(1,0,9)],[0,2,4,6,7],619388928⟩

theorem verified2923_0156 : state2923_0156.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0157 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,7),(1,0,2),(6,1,4)],[0,2,4,7],879372288⟩

theorem verified2923_0157 : state2923_0157.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0158 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,7),(1,0,2),(6,1,5)],[0,2,4,7],882253824⟩

theorem verified2923_0158 : state2923_0158.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0159 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,7),(1,0,2),(6,1,11)],[0,2,4,7],840843264⟩

theorem verified2923_0159 : state2923_0159.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0160 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,7),(1,0,2)],[0,2,4,6,7],666175488⟩

private def saved2923_0160 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0157 verified2923_0157 (
    PriceSearch.Saved.insert state2923_0158 verified2923_0158 (
    PriceSearch.Saved.insert state2923_0159 verified2923_0159 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))

theorem verified2923_0160 : state2923_0160.Tested ledger2923 ranks2923 :=
  saved2923_0160.completes state2923_0160 (by decide +kernel)

def state2923_0161 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,7),(1,0,5)],[0,2,4,6,7],624887808⟩

theorem verified2923_0161 : state2923_0161.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0162 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,7),(1,0,11)],[0,2,4,6,7],615825408⟩

theorem verified2923_0162 : state2923_0162.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0163 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,7),(1,0,9)],[0,2,4,6,7],614934528⟩

theorem verified2923_0163 : state2923_0163.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0164 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,8),(1,0,2),(6,1,5)],[0,2,4,7],882253824⟩

theorem verified2923_0164 : state2923_0164.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0165 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,8),(1,0,2),(6,1,4)],[0,2,4,7],879372288⟩

theorem verified2923_0165 : state2923_0165.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0166 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,8),(1,0,2),(6,1,11)],[0,2,4,7],840843264⟩

theorem verified2923_0166 : state2923_0166.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0167 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,8),(1,0,2)],[0,2,4,6,7],666175488⟩

private def saved2923_0167 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0164 verified2923_0164 (
    PriceSearch.Saved.insert state2923_0165 verified2923_0165 (
    PriceSearch.Saved.insert state2923_0166 verified2923_0166 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))

theorem verified2923_0167 : state2923_0167.Tested ledger2923 ranks2923 :=
  saved2923_0167.completes state2923_0167 (by decide +kernel)

def state2923_0168 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,8),(1,0,5)],[0,2,4,6,7],624887808⟩

theorem verified2923_0168 : state2923_0168.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0169 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,8),(1,0,11)],[0,2,4,6,7],616163328⟩

theorem verified2923_0169 : state2923_0169.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0170 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,8),(1,0,9)],[0,2,4,6,7],614105088⟩

theorem verified2923_0170 : state2923_0170.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0171 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,6),(1,0,2),(6,1,5)],[0,2,4,7],881270784⟩

theorem verified2923_0171 : state2923_0171.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0172 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(5,0,6),(1,0,2),(6,1,4)],[0,2,4,7],878389248⟩

theorem verified2923_0172 : state2923_0172.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0173 : PriceSearch.SearchPosition := ⟨4,12,[(3,0,1),(5,0,6),(1,0,2),(6,1,11)],[0,2,4,7],840105984⟩

theorem verified2923_0173 : state2923_0173.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0174 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,6),(1,0,2)],[0,2,4,6,7],665192448⟩

private def saved2923_0174 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0171 verified2923_0171 (
    PriceSearch.Saved.insert state2923_0172 verified2923_0172 (
    PriceSearch.Saved.insert state2923_0173 verified2923_0173 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))

theorem verified2923_0174 : state2923_0174.Tested ledger2923 ranks2923 :=
  saved2923_0174.completes state2923_0174 (by decide +kernel)

def state2923_0175 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,6),(1,0,5)],[0,2,4,6,7],623904768⟩

theorem verified2923_0175 : state2923_0175.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0176 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,1),(5,0,6),(1,0,11)],[0,2,4,6,7],615180288⟩

theorem verified2923_0176 : state2923_0176.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0177 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(5,0,6),(1,0,7)],[0,2,4,6,7],614627328⟩

theorem verified2923_0177 : state2923_0177.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0178 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,3)],[0,1,2,4,6,7],441704448⟩

private def saved2923_0178 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0148 verified2923_0148 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0178 : state2923_0178.Tested ledger2923 ranks2923 :=
  saved2923_0178.completes state2923_0178 (by decide +kernel)

def state2923_0179 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,9)],[0,1,2,4,6,7],440721408⟩

private def saved2923_0179 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0149 verified2923_0149 (
    PriceSearch.Saved.insert state2923_0150 verified2923_0150 (
    PriceSearch.Saved.insert state2923_0151 verified2923_0151 (
    PriceSearch.Saved.insert state2923_0152 verified2923_0152 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))

theorem verified2923_0179 : state2923_0179.Tested ledger2923 ranks2923 :=
  saved2923_0179.completes state2923_0179 (by decide +kernel)

def state2923_0180 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,10)],[0,1,2,4,6,7],440721408⟩

private def saved2923_0180 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0153 verified2923_0153 (
    PriceSearch.Saved.insert state2923_0154 verified2923_0154 (
    PriceSearch.Saved.insert state2923_0155 verified2923_0155 (
    PriceSearch.Saved.insert state2923_0156 verified2923_0156 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))

theorem verified2923_0180 : state2923_0180.Tested ledger2923 ranks2923 :=
  saved2923_0180.completes state2923_0180 (by decide +kernel)

def state2923_0181 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,4)],[0,1,2,4,6,7],489234432⟩

private def saved2923_0181 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0119 verified2923_0119 (
    PriceSearch.Saved.insert state2923_0120 verified2923_0120 (
    PriceSearch.Saved.insert state2923_0121 verified2923_0121 (
    PriceSearch.Saved.insert state2923_0122 verified2923_0122 (
    PriceSearch.Saved.insert state2923_0123 verified2923_0123 (
    PriceSearch.Saved.insert state2923_0124 verified2923_0124 (
    PriceSearch.Saved.insert state2923_0125 verified2923_0125 (
    PriceSearch.Saved.insert state2923_0126 verified2923_0126 (
    PriceSearch.Saved.insert state2923_0127 verified2923_0127 (
    PriceSearch.Saved.insert state2923_0128 verified2923_0128 (
    PriceSearch.Saved.insert state2923_0129 verified2923_0129 (
    PriceSearch.Saved.insert state2923_0130 verified2923_0130 (
    PriceSearch.Saved.insert state2923_0131 verified2923_0131 (
    PriceSearch.Saved.insert state2923_0132 verified2923_0132 (
    PriceSearch.Saved.insert state2923_0133 verified2923_0133 (
    PriceSearch.Saved.insert state2923_0134 verified2923_0134 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))))))))))))))

theorem verified2923_0181 : state2923_0181.Tested ledger2923 ranks2923 :=
  saved2923_0181.completes state2923_0181 (by decide +kernel)

def state2923_0182 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,5)],[0,1,2,4,6,7],472915968⟩

private def saved2923_0182 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0057 verified2923_0057 (
    PriceSearch.Saved.insert state2923_0058 verified2923_0058 (
    PriceSearch.Saved.insert state2923_0059 verified2923_0059 (
    PriceSearch.Saved.insert state2923_0060 verified2923_0060 (
    PriceSearch.Saved.insert state2923_0061 verified2923_0061 (
    PriceSearch.Saved.insert state2923_0062 verified2923_0062 (
    PriceSearch.Saved.insert state2923_0063 verified2923_0063 (
    PriceSearch.Saved.insert state2923_0064 verified2923_0064 (
    PriceSearch.Saved.insert state2923_0065 verified2923_0065 (
    PriceSearch.Saved.insert state2923_0066 verified2923_0066 (
    PriceSearch.Saved.insert state2923_0067 verified2923_0067 (
    PriceSearch.Saved.insert state2923_0068 verified2923_0068 (
    PriceSearch.Saved.insert state2923_0069 verified2923_0069 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))))))

theorem verified2923_0182 : state2923_0182.Tested ledger2923 ranks2923 :=
  saved2923_0182.completes state2923_0182 (by decide +kernel)

def state2923_0183 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,7)],[0,1,2,4,6,7],438263808⟩

private def saved2923_0183 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0160 verified2923_0160 (
    PriceSearch.Saved.insert state2923_0161 verified2923_0161 (
    PriceSearch.Saved.insert state2923_0162 verified2923_0162 (
    PriceSearch.Saved.insert state2923_0163 verified2923_0163 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))

theorem verified2923_0183 : state2923_0183.Tested ledger2923 ranks2923 :=
  saved2923_0183.completes state2923_0183 (by decide +kernel)

def state2923_0184 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(5,0,11)],[0,1,2,4,6,7],442441728⟩

private def saved2923_0184 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0135 verified2923_0135 (
    PriceSearch.Saved.insert state2923_0136 verified2923_0136 (
    PriceSearch.Saved.insert state2923_0137 verified2923_0137 (
    PriceSearch.Saved.insert state2923_0138 verified2923_0138 (
    PriceSearch.Saved.insert state2923_0139 verified2923_0139 (
    PriceSearch.Saved.insert state2923_0140 verified2923_0140 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))))

theorem verified2923_0184 : state2923_0184.Tested ledger2923 ranks2923 :=
  saved2923_0184.completes state2923_0184 (by decide +kernel)

def state2923_0185 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,8)],[0,1,2,4,6,7],438263808⟩

private def saved2923_0185 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0167 verified2923_0167 (
    PriceSearch.Saved.insert state2923_0168 verified2923_0168 (
    PriceSearch.Saved.insert state2923_0169 verified2923_0169 (
    PriceSearch.Saved.insert state2923_0170 verified2923_0170 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))

theorem verified2923_0185 : state2923_0185.Tested ledger2923 ranks2923 :=
  saved2923_0185.completes state2923_0185 (by decide +kernel)

def state2923_0186 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,2)],[0,1,2,4,6,7],441704448⟩

private def saved2923_0186 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0143 verified2923_0143 (
    PriceSearch.Saved.insert state2923_0144 verified2923_0144 (
    PriceSearch.Saved.insert state2923_0145 verified2923_0145 (
    PriceSearch.Saved.insert state2923_0146 verified2923_0146 (
    PriceSearch.Saved.insert state2923_0147 verified2923_0147 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))

theorem verified2923_0186 : state2923_0186.Tested ledger2923 ranks2923 :=
  saved2923_0186.completes state2923_0186 (by decide +kernel)

def state2923_0187 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,6)],[0,1,2,4,6,7],437280768⟩

private def saved2923_0187 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0174 verified2923_0174 (
    PriceSearch.Saved.insert state2923_0175 verified2923_0175 (
    PriceSearch.Saved.insert state2923_0176 verified2923_0176 (
    PriceSearch.Saved.insert state2923_0177 verified2923_0177 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))

theorem verified2923_0187 : state2923_0187.Tested ledger2923 ranks2923 :=
  saved2923_0187.completes state2923_0187 (by decide +kernel)

def state2923_0188 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,0,1)],[0,1,2,4,6,7],399704064⟩

theorem verified2923_0188 : state2923_0188.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0189 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,1,4)],[0,1,2,4,6,7],377905152⟩

theorem verified2923_0189 : state2923_0189.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0190 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,3,4)],[0,1,2,4,6,7],370188288⟩

theorem verified2923_0190 : state2923_0190.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0191 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(5,11,4)],[0,1,2,4,6,7],371417088⟩

theorem verified2923_0191 : state2923_0191.Tested ledger2923 ranks2923 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2923_0192 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(5,2,4)],[0,1,2,4,6,7],370188288⟩

theorem verified2923_0192 : state2923_0192.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0193 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,4),(5,0,5)],[0,1,2,4,6,7],406069248⟩

theorem verified2923_0193 : state2923_0193.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0194 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(5,0,4)],[0,1,2,4,6,7],395931648⟩

theorem verified2923_0194 : state2923_0194.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0195 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,1)],[0,1,2,4,5,6,7],261292032⟩

private def saved2923_0195 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0178 verified2923_0178 (
    PriceSearch.Saved.insert state2923_0179 verified2923_0179 (
    PriceSearch.Saved.insert state2923_0180 verified2923_0180 (
    PriceSearch.Saved.insert state2923_0181 verified2923_0181 (
    PriceSearch.Saved.insert state2923_0182 verified2923_0182 (
    PriceSearch.Saved.insert state2923_0183 verified2923_0183 (
    PriceSearch.Saved.insert state2923_0184 verified2923_0184 (
    PriceSearch.Saved.insert state2923_0185 verified2923_0185 (
    PriceSearch.Saved.insert state2923_0186 verified2923_0186 (
    PriceSearch.Saved.insert state2923_0187 verified2923_0187 (
    PriceSearch.Saved.insert state2923_0188 verified2923_0188 (
    PriceSearch.Saved.insert state2923_0189 verified2923_0189 (
    PriceSearch.Saved.insert state2923_0190 verified2923_0190 (
    PriceSearch.Saved.insert state2923_0191 verified2923_0191 (
    PriceSearch.Saved.insert state2923_0192 verified2923_0192 (
    PriceSearch.Saved.empty ledger2923 ranks2923)))))))))))))))

theorem verified2923_0195 : state2923_0195.Tested ledger2923 ranks2923 :=
  saved2923_0195.completes state2923_0195 (by decide +kernel)

def state2923_0196 : PriceSearch.SearchPosition := ⟨7,12,[(3,0,11)],[0,1,2,4,5,6,7],189677568⟩

theorem verified2923_0196 : state2923_0196.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0197 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,9)],[0,1,2,4,5,6,7],188448768⟩

theorem verified2923_0197 : state2923_0197.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0198 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,10)],[0,1,2,4,5,6,7],188448768⟩

theorem verified2923_0198 : state2923_0198.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0199 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,2)],[0,1,2,4,5,6,7],191889408⟩

theorem verified2923_0199 : state2923_0199.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0200 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,6)],[0,1,2,4,5,6,7],185991168⟩

theorem verified2923_0200 : state2923_0200.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0201 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,7)],[0,1,2,4,5,6,7],185991168⟩

theorem verified2923_0201 : state2923_0201.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0202 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,8)],[0,1,2,4,5,6,7],185991168⟩

theorem verified2923_0202 : state2923_0202.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0203 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,3)],[0,1,2,4,5,6,7],191889408⟩

private def saved2923_0203 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0194 verified2923_0194 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0203 : state2923_0203.Tested ledger2923 ranks2923 :=
  saved2923_0203.completes state2923_0203 (by decide +kernel)

def state2923_0204 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,5)],[0,1,2,4,5,6,7],194838528⟩

theorem verified2923_0204 : state2923_0204.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0205 : PriceSearch.SearchPosition := ⟨7,11,[(3,0,4)],[0,1,2,4,5,6,7],194838528⟩

private def saved2923_0205 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0193 verified2923_0193 (
    PriceSearch.Saved.empty ledger2923 ranks2923)

theorem verified2923_0205 : state2923_0205.Tested ledger2923 ranks2923 :=
  saved2923_0205.completes state2923_0205 (by decide +kernel)

def state2923_0206 : PriceSearch.SearchPosition := ⟨7,12,[(3,11,1)],[0,1,2,4,5,6,7],152076288⟩

theorem verified2923_0206 : state2923_0206.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0207 : PriceSearch.SearchPosition := ⟨7,11,[(3,4,1)],[0,1,2,4,5,6,7],152076288⟩

theorem verified2923_0207 : state2923_0207.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0208 : PriceSearch.SearchPosition := ⟨7,11,[(3,2,1)],[0,1,2,4,5,6,7],152076288⟩

theorem verified2923_0208 : state2923_0208.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0209 : PriceSearch.SearchPosition := ⟨7,11,[(3,9,1)],[0,1,2,4,5,6,7],147259392⟩

theorem verified2923_0209 : state2923_0209.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0210 : PriceSearch.SearchPosition := ⟨7,11,[(3,10,1)],[0,1,2,4,5,6,7],147259392⟩

theorem verified2923_0210 : state2923_0210.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0211 : PriceSearch.SearchPosition := ⟨7,11,[(3,5,1)],[0,1,2,4,5,6,7],152076288⟩

theorem verified2923_0211 : state2923_0211.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0212 : PriceSearch.SearchPosition := ⟨7,11,[(3,3,1)],[0,1,2,4,5,6,7],152076288⟩

theorem verified2923_0212 : state2923_0212.Tested ledger2923 ranks2923 :=
  by decide +kernel

def state2923_0213 : PriceSearch.SearchPosition := ledger2923.rootPosition

private def saved2923_0213 : PriceSearch.Saved ledger2923 ranks2923 :=
  PriceSearch.Saved.insert state2923_0195 verified2923_0195 (
    PriceSearch.Saved.insert state2923_0196 verified2923_0196 (
    PriceSearch.Saved.insert state2923_0197 verified2923_0197 (
    PriceSearch.Saved.insert state2923_0198 verified2923_0198 (
    PriceSearch.Saved.insert state2923_0199 verified2923_0199 (
    PriceSearch.Saved.insert state2923_0200 verified2923_0200 (
    PriceSearch.Saved.insert state2923_0201 verified2923_0201 (
    PriceSearch.Saved.insert state2923_0202 verified2923_0202 (
    PriceSearch.Saved.insert state2923_0203 verified2923_0203 (
    PriceSearch.Saved.insert state2923_0204 verified2923_0204 (
    PriceSearch.Saved.insert state2923_0205 verified2923_0205 (
    PriceSearch.Saved.insert state2923_0206 verified2923_0206 (
    PriceSearch.Saved.insert state2923_0207 verified2923_0207 (
    PriceSearch.Saved.insert state2923_0208 verified2923_0208 (
    PriceSearch.Saved.insert state2923_0209 verified2923_0209 (
    PriceSearch.Saved.insert state2923_0210 verified2923_0210 (
    PriceSearch.Saved.insert state2923_0211 verified2923_0211 (
    PriceSearch.Saved.insert state2923_0212 verified2923_0212 (
    PriceSearch.Saved.empty ledger2923 ranks2923))))))))))))))))))

theorem verified2923_0213 : state2923_0213.Tested ledger2923 ranks2923 :=
  saved2923_0213.completes state2923_0213 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_2923 : ledger2923.sortedSlot ranks2923 0=true :=
  by decide +kernel

private theorem ordered_1_2923 : ledger2923.sortedSlot ranks2923 1=true :=
  by decide +kernel

private theorem ordered_2_2923 : ledger2923.sortedSlot ranks2923 2=true :=
  by decide +kernel

private theorem ordered_3_2923 : ledger2923.sortedSlot ranks2923 3=true :=
  by decide +kernel

private theorem ordered_4_2923 : ledger2923.sortedSlot ranks2923 4=true :=
  by decide +kernel

private theorem ordered_5_2923 : ledger2923.sortedSlot ranks2923 5=true :=
  by decide +kernel

private theorem ordered_6_2923 : ledger2923.sortedSlot ranks2923 6=true :=
  by decide +kernel

private theorem ordered_7_2923 : ledger2923.sortedSlot ranks2923 7=true :=
  by decide +kernel

private theorem names_0_2923 : ledger2923.coveredSlot ranks2923 0=true :=
  by decide +kernel

private theorem names_1_2923 : ledger2923.coveredSlot ranks2923 1=true :=
  by decide +kernel

private theorem names_2_2923 : ledger2923.coveredSlot ranks2923 2=true :=
  by decide +kernel

private theorem names_3_2923 : ledger2923.coveredSlot ranks2923 3=true :=
  by decide +kernel

private theorem names_4_2923 : ledger2923.coveredSlot ranks2923 4=true :=
  by decide +kernel

private theorem names_5_2923 : ledger2923.coveredSlot ranks2923 5=true :=
  by decide +kernel

private theorem names_6_2923 : ledger2923.coveredSlot ranks2923 6=true :=
  by decide +kernel

private theorem names_7_2923 : ledger2923.coveredSlot ranks2923 7=true :=
  by decide +kernel

private theorem checkedSlots2923 : ledger2923.slotChecks ranks2923=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2923.sortedSlot ranks2923 u && ledger2923.coveredSlot ranks2923 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2923,names_0_2923⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2923,names_1_2923⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2923,names_2_2923⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2923,names_3_2923⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2923,names_4_2923⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2923,names_5_2923⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2923,names_6_2923⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2923,names_7_2923⟩)

private theorem pair0_1_2923 : ledger2923.rawTestPair ranks2923 0 1=true :=
  by decide +kernel

private theorem pair0_2_2923 : ledger2923.rawTestPair ranks2923 0 2=true :=
  by decide +kernel

private theorem pair0_3_2923 : ledger2923.rawTestPair ranks2923 0 3=true :=
  by decide +kernel

private theorem pair0_4_2923 : ledger2923.rawTestPair ranks2923 0 4=true :=
  by decide +kernel

private theorem pair0_5_2923 : ledger2923.rawTestPair ranks2923 0 5=true :=
  by decide +kernel

private theorem pair0_6_2923 : ledger2923.rawTestPair ranks2923 0 6=true :=
  by decide +kernel

private theorem pair0_7_2923 : ledger2923.rawTestPair ranks2923 0 7=true :=
  by decide +kernel

private theorem pairs0_2923 : (List.finRange 8).all (ledger2923.rawTestPair ranks2923 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2923.rawTestPair ranks2923 0)
    (by decide +kernel) pair0_1_2923 pair0_2_2923 pair0_3_2923 pair0_4_2923 pair0_5_2923 pair0_6_2923 pair0_7_2923

private theorem pairs1_2923 : (List.finRange 8).all (ledger2923.rawTestPair ranks2923 1)=true :=
  by decide +kernel

private theorem pairs2_2923 : (List.finRange 8).all (ledger2923.rawTestPair ranks2923 2)=true :=
  by decide +kernel

private theorem pairs3_2923 : (List.finRange 8).all (ledger2923.rawTestPair ranks2923 3)=true :=
  by decide +kernel

private theorem pairs4_2923 : (List.finRange 8).all (ledger2923.rawTestPair ranks2923 4)=true :=
  by decide +kernel

private theorem pairs5_2923 : (List.finRange 8).all (ledger2923.rawTestPair ranks2923 5)=true :=
  by decide +kernel

private theorem pairs6_2923 : (List.finRange 8).all (ledger2923.rawTestPair ranks2923 6)=true :=
  by decide +kernel

private theorem pairs7_2923 : (List.finRange 8).all (ledger2923.rawTestPair ranks2923 7)=true :=
  by decide +kernel

private theorem tail_0_2923 : ledger2923.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2923 : ledger2923.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2923 : ledger2923.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2923 : ledger2923.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2923 : ledger2923.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2923 : ledger2923.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2923 : ledger2923.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2923 : ledger2923.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2923 : ledger2923.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2923 : ledger2923.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2923 : ledger2923.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2923 : ledger2923.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2923 : ledger2923.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2923 : ledger2923.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2923 : ledger2923.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2923 : ledger2923.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2923 : ledger2923.searchHeader ranks2923=true :=
  ledger2923.header_of_parts ranks2923 checkedSlots2923
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2923.rawTestPair ranks2923 u)) pairs0_2923 pairs1_2923 pairs2_2923 pairs3_2923 pairs4_2923 pairs5_2923 pairs6_2923 pairs7_2923)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2923.tailWindow) tail_0_2923 tail_1_2923 tail_2_2923 tail_3_2923 tail_4_2923 tail_5_2923 tail_6_2923 tail_7_2923 tail_8_2923 tail_9_2923 tail_10_2923 tail_11_2923 tail_12_2923 tail_13_2923 tail_14_2923 tail_15_2923)

theorem covered2923 : ledger2923.Certificate :=
  ledger2923.certificate_search ranks2923 checkedHeader2923 Subtrees.verified2923_0213

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_3738 : ledger3738.sortedSlot ranks3738 0=true :=
  by decide +kernel

private theorem ordered_1_3738 : ledger3738.sortedSlot ranks3738 1=true :=
  by decide +kernel

private theorem ordered_2_3738 : ledger3738.sortedSlot ranks3738 2=true :=
  by decide +kernel

private theorem ordered_3_3738 : ledger3738.sortedSlot ranks3738 3=true :=
  by decide +kernel

private theorem ordered_4_3738 : ledger3738.sortedSlot ranks3738 4=true :=
  by decide +kernel

private theorem ordered_5_3738 : ledger3738.sortedSlot ranks3738 5=true :=
  by decide +kernel

private theorem ordered_6_3738 : ledger3738.sortedSlot ranks3738 6=true :=
  by decide +kernel

private theorem ordered_7_3738 : ledger3738.sortedSlot ranks3738 7=true :=
  by decide +kernel

private theorem names_0_3738 : ledger3738.coveredSlot ranks3738 0=true :=
  by decide +kernel

private theorem names_1_3738 : ledger3738.coveredSlot ranks3738 1=true :=
  by decide +kernel

private theorem names_2_3738 : ledger3738.coveredSlot ranks3738 2=true :=
  by decide +kernel

private theorem names_3_3738 : ledger3738.coveredSlot ranks3738 3=true :=
  by decide +kernel

private theorem names_4_3738 : ledger3738.coveredSlot ranks3738 4=true :=
  by decide +kernel

private theorem names_5_3738 : ledger3738.coveredSlot ranks3738 5=true :=
  by decide +kernel

private theorem names_6_3738 : ledger3738.coveredSlot ranks3738 6=true :=
  by decide +kernel

private theorem names_7_3738 : ledger3738.coveredSlot ranks3738 7=true :=
  by decide +kernel

private theorem checkedSlots3738 : ledger3738.slotChecks ranks3738=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3738.sortedSlot ranks3738 u && ledger3738.coveredSlot ranks3738 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3738,names_0_3738⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3738,names_1_3738⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3738,names_2_3738⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3738,names_3_3738⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3738,names_4_3738⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3738,names_5_3738⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3738,names_6_3738⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3738,names_7_3738⟩)

private theorem pair0_1_3738 : ledger3738.rawTestPair ranks3738 0 1=true :=
  by decide +kernel

private theorem pair0_2_3738 : ledger3738.rawTestPair ranks3738 0 2=true :=
  by decide +kernel

private theorem pair0_4_3738 : ledger3738.rawTestPair ranks3738 0 4=true :=
  by decide +kernel

private theorem pair0_5_3738 : ledger3738.rawTestPair ranks3738 0 5=true :=
  by decide +kernel

private theorem pair0_7_3738 : ledger3738.rawTestPair ranks3738 0 7=true :=
  by decide +kernel

private theorem pairs0_3738 : (List.finRange 8).all (ledger3738.rawTestPair ranks3738 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger3738.rawTestPair ranks3738 0)
    (by decide +kernel) pair0_1_3738 pair0_2_3738 (by decide +kernel) pair0_4_3738 pair0_5_3738 (by decide +kernel) pair0_7_3738

private theorem pairs1_3738 : (List.finRange 8).all (ledger3738.rawTestPair ranks3738 1)=true :=
  by decide +kernel

private theorem pairs2_3738 : (List.finRange 8).all (ledger3738.rawTestPair ranks3738 2)=true :=
  by decide +kernel

private theorem pairs3_3738 : (List.finRange 8).all (ledger3738.rawTestPair ranks3738 3)=true :=
  by decide +kernel

private theorem pairs4_3738 : (List.finRange 8).all (ledger3738.rawTestPair ranks3738 4)=true :=
  by decide +kernel

private theorem pairs5_3738 : (List.finRange 8).all (ledger3738.rawTestPair ranks3738 5)=true :=
  by decide +kernel

private theorem pairs6_3738 : (List.finRange 8).all (ledger3738.rawTestPair ranks3738 6)=true :=
  by decide +kernel

private theorem pairs7_3738 : (List.finRange 8).all (ledger3738.rawTestPair ranks3738 7)=true :=
  by decide +kernel

private theorem tail_0_3738 : ledger3738.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_3738 : ledger3738.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_3738 : ledger3738.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_3738 : ledger3738.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_3738 : ledger3738.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_3738 : ledger3738.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_3738 : ledger3738.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_3738 : ledger3738.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_3738 : ledger3738.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_3738 : ledger3738.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_3738 : ledger3738.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_3738 : ledger3738.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_3738 : ledger3738.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_3738 : ledger3738.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_3738 : ledger3738.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_3738 : ledger3738.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader3738 : ledger3738.searchHeader ranks3738=true :=
  ledger3738.header_of_parts ranks3738 checkedSlots3738
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger3738.rawTestPair ranks3738 u)) pairs0_3738 pairs1_3738 pairs2_3738 pairs3_3738 pairs4_3738 pairs5_3738 pairs6_3738 pairs7_3738)
    (PriceSearch.PriceLedger.sixteen (p:=ledger3738.tailWindow) tail_0_3738 tail_1_3738 tail_2_3738 tail_3_3738 tail_4_3738 tail_5_3738 tail_6_3738 tail_7_3738 tail_8_3738 tail_9_3738 tail_10_3738 tail_11_3738 tail_12_3738 tail_13_3738 tail_14_3738 tail_15_3738)

theorem covered3738 : ledger3738.Certificate :=
  ledger3738.certificate_search ranks3738 checkedHeader3738 (by decide +kernel)

private theorem ordered_0_4862 : ledger4862.sortedSlot ranks4862 0=true :=
  by decide +kernel

private theorem ordered_1_4862 : ledger4862.sortedSlot ranks4862 1=true :=
  by decide +kernel

private theorem ordered_2_4862 : ledger4862.sortedSlot ranks4862 2=true :=
  by decide +kernel

private theorem ordered_3_4862 : ledger4862.sortedSlot ranks4862 3=true :=
  by decide +kernel

private theorem ordered_4_4862 : ledger4862.sortedSlot ranks4862 4=true :=
  by decide +kernel

private theorem ordered_5_4862 : ledger4862.sortedSlot ranks4862 5=true :=
  by decide +kernel

private theorem ordered_6_4862 : ledger4862.sortedSlot ranks4862 6=true :=
  by decide +kernel

private theorem ordered_7_4862 : ledger4862.sortedSlot ranks4862 7=true :=
  by decide +kernel

private theorem names_0_4862 : ledger4862.coveredSlot ranks4862 0=true :=
  by decide +kernel

private theorem names_1_4862 : ledger4862.coveredSlot ranks4862 1=true :=
  by decide +kernel

private theorem names_2_4862 : ledger4862.coveredSlot ranks4862 2=true :=
  by decide +kernel

private theorem names_3_4862 : ledger4862.coveredSlot ranks4862 3=true :=
  by decide +kernel

private theorem names_4_4862 : ledger4862.coveredSlot ranks4862 4=true :=
  by decide +kernel

private theorem names_5_4862 : ledger4862.coveredSlot ranks4862 5=true :=
  by decide +kernel

private theorem names_6_4862 : ledger4862.coveredSlot ranks4862 6=true :=
  by decide +kernel

private theorem names_7_4862 : ledger4862.coveredSlot ranks4862 7=true :=
  by decide +kernel

private theorem checkedSlots4862 : ledger4862.slotChecks ranks4862=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4862.sortedSlot ranks4862 u && ledger4862.coveredSlot ranks4862 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4862,names_0_4862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4862,names_1_4862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4862,names_2_4862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4862,names_3_4862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4862,names_4_4862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4862,names_5_4862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4862,names_6_4862⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4862,names_7_4862⟩)

private theorem pair0_1_4862 : ledger4862.rawTestPair ranks4862 0 1=true :=
  by decide +kernel

private theorem pair0_2_4862 : ledger4862.rawTestPair ranks4862 0 2=true :=
  by decide +kernel

private theorem pair0_4_4862 : ledger4862.rawTestPair ranks4862 0 4=true :=
  by decide +kernel

private theorem pair0_5_4862 : ledger4862.rawTestPair ranks4862 0 5=true :=
  by decide +kernel

private theorem pair0_6_4862 : ledger4862.rawTestPair ranks4862 0 6=true :=
  by decide +kernel

private theorem pair0_7_4862 : ledger4862.rawTestPair ranks4862 0 7=true :=
  by decide +kernel

private theorem pairs0_4862 : (List.finRange 8).all (ledger4862.rawTestPair ranks4862 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger4862.rawTestPair ranks4862 0)
    (by decide +kernel) pair0_1_4862 pair0_2_4862 (by decide +kernel) pair0_4_4862 pair0_5_4862 pair0_6_4862 pair0_7_4862

private theorem pairs1_4862 : (List.finRange 8).all (ledger4862.rawTestPair ranks4862 1)=true :=
  by decide +kernel

private theorem pairs2_4862 : (List.finRange 8).all (ledger4862.rawTestPair ranks4862 2)=true :=
  by decide +kernel

private theorem pairs3_4862 : (List.finRange 8).all (ledger4862.rawTestPair ranks4862 3)=true :=
  by decide +kernel

private theorem pairs4_4862 : (List.finRange 8).all (ledger4862.rawTestPair ranks4862 4)=true :=
  by decide +kernel

private theorem pairs5_4862 : (List.finRange 8).all (ledger4862.rawTestPair ranks4862 5)=true :=
  by decide +kernel

private theorem pairs6_4862 : (List.finRange 8).all (ledger4862.rawTestPair ranks4862 6)=true :=
  by decide +kernel

private theorem pairs7_4862 : (List.finRange 8).all (ledger4862.rawTestPair ranks4862 7)=true :=
  by decide +kernel

private theorem tail_0_4862 : ledger4862.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_4862 : ledger4862.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_4862 : ledger4862.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_4862 : ledger4862.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_4862 : ledger4862.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_4862 : ledger4862.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_4862 : ledger4862.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_4862 : ledger4862.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_4862 : ledger4862.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_4862 : ledger4862.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_4862 : ledger4862.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_4862 : ledger4862.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_4862 : ledger4862.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_4862 : ledger4862.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_4862 : ledger4862.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_4862 : ledger4862.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader4862 : ledger4862.searchHeader ranks4862=true :=
  ledger4862.header_of_parts ranks4862 checkedSlots4862
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger4862.rawTestPair ranks4862 u)) pairs0_4862 pairs1_4862 pairs2_4862 pairs3_4862 pairs4_4862 pairs5_4862 pairs6_4862 pairs7_4862)
    (PriceSearch.PriceLedger.sixteen (p:=ledger4862.tailWindow) tail_0_4862 tail_1_4862 tail_2_4862 tail_3_4862 tail_4_4862 tail_5_4862 tail_6_4862 tail_7_4862 tail_8_4862 tail_9_4862 tail_10_4862 tail_11_4862 tail_12_4862 tail_13_4862 tail_14_4862 tail_15_4862)

theorem covered4862 : ledger4862.Certificate :=
  ledger4862.certificate_search ranks4862 checkedHeader4862 (by decide +kernel)

private theorem ordered_0_4483 : ledger4483.sortedSlot ranks4483 0=true :=
  by decide +kernel

private theorem ordered_1_4483 : ledger4483.sortedSlot ranks4483 1=true :=
  by decide +kernel

private theorem ordered_2_4483 : ledger4483.sortedSlot ranks4483 2=true :=
  by decide +kernel

private theorem ordered_3_4483 : ledger4483.sortedSlot ranks4483 3=true :=
  by decide +kernel

private theorem ordered_4_4483 : ledger4483.sortedSlot ranks4483 4=true :=
  by decide +kernel

private theorem ordered_5_4483 : ledger4483.sortedSlot ranks4483 5=true :=
  by decide +kernel

private theorem ordered_6_4483 : ledger4483.sortedSlot ranks4483 6=true :=
  by decide +kernel

private theorem ordered_7_4483 : ledger4483.sortedSlot ranks4483 7=true :=
  by decide +kernel

private theorem names_0_4483 : ledger4483.coveredSlot ranks4483 0=true :=
  by decide +kernel

private theorem names_1_4483 : ledger4483.coveredSlot ranks4483 1=true :=
  by decide +kernel

private theorem names_2_4483 : ledger4483.coveredSlot ranks4483 2=true :=
  by decide +kernel

private theorem names_3_4483 : ledger4483.coveredSlot ranks4483 3=true :=
  by decide +kernel

private theorem names_4_4483 : ledger4483.coveredSlot ranks4483 4=true :=
  by decide +kernel

private theorem names_5_4483 : ledger4483.coveredSlot ranks4483 5=true :=
  by decide +kernel

private theorem names_6_4483 : ledger4483.coveredSlot ranks4483 6=true :=
  by decide +kernel

private theorem names_7_4483 : ledger4483.coveredSlot ranks4483 7=true :=
  by decide +kernel

private theorem checkedSlots4483 : ledger4483.slotChecks ranks4483=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4483.sortedSlot ranks4483 u && ledger4483.coveredSlot ranks4483 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4483,names_0_4483⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4483,names_1_4483⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4483,names_2_4483⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4483,names_3_4483⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4483,names_4_4483⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4483,names_5_4483⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4483,names_6_4483⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4483,names_7_4483⟩)

private theorem pair0_1_4483 : ledger4483.rawTestPair ranks4483 0 1=true :=
  by decide +kernel

private theorem pair0_2_4483 : ledger4483.rawTestPair ranks4483 0 2=true :=
  by decide +kernel

private theorem pair0_3_4483 : ledger4483.rawTestPair ranks4483 0 3=true :=
  by decide +kernel

private theorem pair0_4_4483 : ledger4483.rawTestPair ranks4483 0 4=true :=
  by decide +kernel

private theorem pair0_5_4483 : ledger4483.rawTestPair ranks4483 0 5=true :=
  by decide +kernel

private theorem pair0_6_4483 : ledger4483.rawTestPair ranks4483 0 6=true :=
  by decide +kernel

private theorem pair0_7_4483 : ledger4483.rawTestPair ranks4483 0 7=true :=
  by decide +kernel

private theorem pairs0_4483 : (List.finRange 8).all (ledger4483.rawTestPair ranks4483 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger4483.rawTestPair ranks4483 0)
    (by decide +kernel) pair0_1_4483 pair0_2_4483 pair0_3_4483 pair0_4_4483 pair0_5_4483 pair0_6_4483 pair0_7_4483

private theorem pairs1_4483 : (List.finRange 8).all (ledger4483.rawTestPair ranks4483 1)=true :=
  by decide +kernel

private theorem pairs2_4483 : (List.finRange 8).all (ledger4483.rawTestPair ranks4483 2)=true :=
  by decide +kernel

private theorem pairs3_4483 : (List.finRange 8).all (ledger4483.rawTestPair ranks4483 3)=true :=
  by decide +kernel

private theorem pairs4_4483 : (List.finRange 8).all (ledger4483.rawTestPair ranks4483 4)=true :=
  by decide +kernel

private theorem pairs5_4483 : (List.finRange 8).all (ledger4483.rawTestPair ranks4483 5)=true :=
  by decide +kernel

private theorem pairs6_4483 : (List.finRange 8).all (ledger4483.rawTestPair ranks4483 6)=true :=
  by decide +kernel

private theorem pairs7_4483 : (List.finRange 8).all (ledger4483.rawTestPair ranks4483 7)=true :=
  by decide +kernel

private theorem tail_0_4483 : ledger4483.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_4483 : ledger4483.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_4483 : ledger4483.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_4483 : ledger4483.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_4483 : ledger4483.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_4483 : ledger4483.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_4483 : ledger4483.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_4483 : ledger4483.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_4483 : ledger4483.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_4483 : ledger4483.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_4483 : ledger4483.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_4483 : ledger4483.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_4483 : ledger4483.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_4483 : ledger4483.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_4483 : ledger4483.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_4483 : ledger4483.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader4483 : ledger4483.searchHeader ranks4483=true :=
  ledger4483.header_of_parts ranks4483 checkedSlots4483
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger4483.rawTestPair ranks4483 u)) pairs0_4483 pairs1_4483 pairs2_4483 pairs3_4483 pairs4_4483 pairs5_4483 pairs6_4483 pairs7_4483)
    (PriceSearch.PriceLedger.sixteen (p:=ledger4483.tailWindow) tail_0_4483 tail_1_4483 tail_2_4483 tail_3_4483 tail_4_4483 tail_5_4483 tail_6_4483 tail_7_4483 tail_8_4483 tail_9_4483 tail_10_4483 tail_11_4483 tail_12_4483 tail_13_4483 tail_14_4483 tail_15_4483)

theorem covered4483 : ledger4483.Certificate :=
  ledger4483.certificate_search ranks4483 checkedHeader4483 (by decide +kernel)

private theorem ordered_0_4320 : ledger4320.sortedSlot ranks4320 0=true :=
  by decide +kernel

private theorem ordered_1_4320 : ledger4320.sortedSlot ranks4320 1=true :=
  by decide +kernel

private theorem ordered_2_4320 : ledger4320.sortedSlot ranks4320 2=true :=
  by decide +kernel

private theorem ordered_3_4320 : ledger4320.sortedSlot ranks4320 3=true :=
  by decide +kernel

private theorem ordered_4_4320 : ledger4320.sortedSlot ranks4320 4=true :=
  by decide +kernel

private theorem ordered_5_4320 : ledger4320.sortedSlot ranks4320 5=true :=
  by decide +kernel

private theorem ordered_6_4320 : ledger4320.sortedSlot ranks4320 6=true :=
  by decide +kernel

private theorem ordered_7_4320 : ledger4320.sortedSlot ranks4320 7=true :=
  by decide +kernel

private theorem names_0_4320 : ledger4320.coveredSlot ranks4320 0=true :=
  by decide +kernel

private theorem names_1_4320 : ledger4320.coveredSlot ranks4320 1=true :=
  by decide +kernel

private theorem names_2_4320 : ledger4320.coveredSlot ranks4320 2=true :=
  by decide +kernel

private theorem names_3_4320 : ledger4320.coveredSlot ranks4320 3=true :=
  by decide +kernel

private theorem names_4_4320 : ledger4320.coveredSlot ranks4320 4=true :=
  by decide +kernel

private theorem names_5_4320 : ledger4320.coveredSlot ranks4320 5=true :=
  by decide +kernel

private theorem names_6_4320 : ledger4320.coveredSlot ranks4320 6=true :=
  by decide +kernel

private theorem names_7_4320 : ledger4320.coveredSlot ranks4320 7=true :=
  by decide +kernel

private theorem checkedSlots4320 : ledger4320.slotChecks ranks4320=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4320.sortedSlot ranks4320 u && ledger4320.coveredSlot ranks4320 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4320,names_0_4320⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4320,names_1_4320⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4320,names_2_4320⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4320,names_3_4320⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4320,names_4_4320⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4320,names_5_4320⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4320,names_6_4320⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4320,names_7_4320⟩)

private theorem pair0_1_4320 : ledger4320.rawTestPair ranks4320 0 1=true :=
  by decide +kernel

private theorem pair0_2_4320 : ledger4320.rawTestPair ranks4320 0 2=true :=
  by decide +kernel

private theorem pair0_3_4320 : ledger4320.rawTestPair ranks4320 0 3=true :=
  by decide +kernel

private theorem pair0_4_4320 : ledger4320.rawTestPair ranks4320 0 4=true :=
  by decide +kernel

private theorem pair0_5_4320 : ledger4320.rawTestPair ranks4320 0 5=true :=
  by decide +kernel

private theorem pair0_6_4320 : ledger4320.rawTestPair ranks4320 0 6=true :=
  by decide +kernel

private theorem pair0_7_4320 : ledger4320.rawTestPair ranks4320 0 7=true :=
  by decide +kernel

private theorem pairs0_4320 : (List.finRange 8).all (ledger4320.rawTestPair ranks4320 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger4320.rawTestPair ranks4320 0)
    (by decide +kernel) pair0_1_4320 pair0_2_4320 pair0_3_4320 pair0_4_4320 pair0_5_4320 pair0_6_4320 pair0_7_4320

private theorem pairs1_4320 : (List.finRange 8).all (ledger4320.rawTestPair ranks4320 1)=true :=
  by decide +kernel

private theorem pairs2_4320 : (List.finRange 8).all (ledger4320.rawTestPair ranks4320 2)=true :=
  by decide +kernel

private theorem pairs3_4320 : (List.finRange 8).all (ledger4320.rawTestPair ranks4320 3)=true :=
  by decide +kernel

private theorem pairs4_4320 : (List.finRange 8).all (ledger4320.rawTestPair ranks4320 4)=true :=
  by decide +kernel

private theorem pairs5_4320 : (List.finRange 8).all (ledger4320.rawTestPair ranks4320 5)=true :=
  by decide +kernel

private theorem pairs6_4320 : (List.finRange 8).all (ledger4320.rawTestPair ranks4320 6)=true :=
  by decide +kernel

private theorem pairs7_4320 : (List.finRange 8).all (ledger4320.rawTestPair ranks4320 7)=true :=
  by decide +kernel

private theorem tail_0_4320 : ledger4320.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_4320 : ledger4320.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_4320 : ledger4320.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_4320 : ledger4320.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_4320 : ledger4320.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_4320 : ledger4320.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_4320 : ledger4320.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_4320 : ledger4320.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_4320 : ledger4320.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_4320 : ledger4320.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_4320 : ledger4320.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_4320 : ledger4320.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_4320 : ledger4320.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_4320 : ledger4320.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_4320 : ledger4320.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_4320 : ledger4320.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader4320 : ledger4320.searchHeader ranks4320=true :=
  ledger4320.header_of_parts ranks4320 checkedSlots4320
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger4320.rawTestPair ranks4320 u)) pairs0_4320 pairs1_4320 pairs2_4320 pairs3_4320 pairs4_4320 pairs5_4320 pairs6_4320 pairs7_4320)
    (PriceSearch.PriceLedger.sixteen (p:=ledger4320.tailWindow) tail_0_4320 tail_1_4320 tail_2_4320 tail_3_4320 tail_4_4320 tail_5_4320 tail_6_4320 tail_7_4320 tail_8_4320 tail_9_4320 tail_10_4320 tail_11_4320 tail_12_4320 tail_13_4320 tail_14_4320 tail_15_4320)

theorem covered4320 : ledger4320.Certificate :=
  ledger4320.certificate_search ranks4320 checkedHeader4320 (by decide +kernel)

private theorem ordered_0_4861 : ledger4861.sortedSlot ranks4861 0=true :=
  by decide +kernel

private theorem ordered_1_4861 : ledger4861.sortedSlot ranks4861 1=true :=
  by decide +kernel

private theorem ordered_2_4861 : ledger4861.sortedSlot ranks4861 2=true :=
  by decide +kernel

private theorem ordered_3_4861 : ledger4861.sortedSlot ranks4861 3=true :=
  by decide +kernel

private theorem ordered_4_4861 : ledger4861.sortedSlot ranks4861 4=true :=
  by decide +kernel

private theorem ordered_5_4861 : ledger4861.sortedSlot ranks4861 5=true :=
  by decide +kernel

private theorem ordered_6_4861 : ledger4861.sortedSlot ranks4861 6=true :=
  by decide +kernel

private theorem ordered_7_4861 : ledger4861.sortedSlot ranks4861 7=true :=
  by decide +kernel

private theorem names_0_4861 : ledger4861.coveredSlot ranks4861 0=true :=
  by decide +kernel

private theorem names_1_4861 : ledger4861.coveredSlot ranks4861 1=true :=
  by decide +kernel

private theorem names_2_4861 : ledger4861.coveredSlot ranks4861 2=true :=
  by decide +kernel

private theorem names_3_4861 : ledger4861.coveredSlot ranks4861 3=true :=
  by decide +kernel

private theorem names_4_4861 : ledger4861.coveredSlot ranks4861 4=true :=
  by decide +kernel

private theorem names_5_4861 : ledger4861.coveredSlot ranks4861 5=true :=
  by decide +kernel

private theorem names_6_4861 : ledger4861.coveredSlot ranks4861 6=true :=
  by decide +kernel

private theorem names_7_4861 : ledger4861.coveredSlot ranks4861 7=true :=
  by decide +kernel

private theorem checkedSlots4861 : ledger4861.slotChecks ranks4861=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4861.sortedSlot ranks4861 u && ledger4861.coveredSlot ranks4861 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4861,names_0_4861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4861,names_1_4861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4861,names_2_4861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4861,names_3_4861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4861,names_4_4861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4861,names_5_4861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4861,names_6_4861⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4861,names_7_4861⟩)

private theorem pair0_1_4861 : ledger4861.rawTestPair ranks4861 0 1=true :=
  by decide +kernel

private theorem pair0_2_4861 : ledger4861.rawTestPair ranks4861 0 2=true :=
  by decide +kernel

private theorem pair0_3_4861 : ledger4861.rawTestPair ranks4861 0 3=true :=
  by decide +kernel

private theorem pair0_4_4861 : ledger4861.rawTestPair ranks4861 0 4=true :=
  by decide +kernel

private theorem pair0_5_4861 : ledger4861.rawTestPair ranks4861 0 5=true :=
  by decide +kernel

private theorem pair0_6_4861 : ledger4861.rawTestPair ranks4861 0 6=true :=
  by decide +kernel

private theorem pair0_7_4861 : ledger4861.rawTestPair ranks4861 0 7=true :=
  by decide +kernel

private theorem pairs0_4861 : (List.finRange 8).all (ledger4861.rawTestPair ranks4861 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger4861.rawTestPair ranks4861 0)
    (by decide +kernel) pair0_1_4861 pair0_2_4861 pair0_3_4861 pair0_4_4861 pair0_5_4861 pair0_6_4861 pair0_7_4861

private theorem pairs1_4861 : (List.finRange 8).all (ledger4861.rawTestPair ranks4861 1)=true :=
  by decide +kernel

private theorem pairs2_4861 : (List.finRange 8).all (ledger4861.rawTestPair ranks4861 2)=true :=
  by decide +kernel

private theorem pairs3_4861 : (List.finRange 8).all (ledger4861.rawTestPair ranks4861 3)=true :=
  by decide +kernel

private theorem pairs4_4861 : (List.finRange 8).all (ledger4861.rawTestPair ranks4861 4)=true :=
  by decide +kernel

private theorem pairs5_4861 : (List.finRange 8).all (ledger4861.rawTestPair ranks4861 5)=true :=
  by decide +kernel

private theorem pairs6_4861 : (List.finRange 8).all (ledger4861.rawTestPair ranks4861 6)=true :=
  by decide +kernel

private theorem pairs7_4861 : (List.finRange 8).all (ledger4861.rawTestPair ranks4861 7)=true :=
  by decide +kernel

private theorem tail_0_4861 : ledger4861.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_4861 : ledger4861.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_4861 : ledger4861.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_4861 : ledger4861.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_4861 : ledger4861.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_4861 : ledger4861.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_4861 : ledger4861.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_4861 : ledger4861.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_4861 : ledger4861.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_4861 : ledger4861.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_4861 : ledger4861.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_4861 : ledger4861.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_4861 : ledger4861.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_4861 : ledger4861.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_4861 : ledger4861.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_4861 : ledger4861.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader4861 : ledger4861.searchHeader ranks4861=true :=
  ledger4861.header_of_parts ranks4861 checkedSlots4861
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger4861.rawTestPair ranks4861 u)) pairs0_4861 pairs1_4861 pairs2_4861 pairs3_4861 pairs4_4861 pairs5_4861 pairs6_4861 pairs7_4861)
    (PriceSearch.PriceLedger.sixteen (p:=ledger4861.tailWindow) tail_0_4861 tail_1_4861 tail_2_4861 tail_3_4861 tail_4_4861 tail_5_4861 tail_6_4861 tail_7_4861 tail_8_4861 tail_9_4861 tail_10_4861 tail_11_4861 tail_12_4861 tail_13_4861 tail_14_4861 tail_15_4861)

private def state4861_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],481492992⟩

private theorem verified4861_0000 : state4861_0000.Tested ledger4861 ranks4861 :=
  by decide +kernel

private def state4861_0001 : PriceSearch.SearchPosition := ledger4861.rootPosition

private def saved4861_0001 : PriceSearch.Saved ledger4861 ranks4861 :=
  PriceSearch.Saved.insert state4861_0000 verified4861_0000 (
    PriceSearch.Saved.empty ledger4861 ranks4861)

private theorem verified4861_0001 : state4861_0001.Tested ledger4861 ranks4861 :=
  saved4861_0001.completes state4861_0001 (by decide +kernel)

theorem covered4861 : ledger4861.Certificate :=
  ledger4861.certificate_search ranks4861 checkedHeader4861 verified4861_0001

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_4537 : ledger4537.sortedSlot ranks4537 0=true :=
  by decide +kernel

private theorem ordered_1_4537 : ledger4537.sortedSlot ranks4537 1=true :=
  by decide +kernel

private theorem ordered_2_4537 : ledger4537.sortedSlot ranks4537 2=true :=
  by decide +kernel

private theorem ordered_3_4537 : ledger4537.sortedSlot ranks4537 3=true :=
  by decide +kernel

private theorem ordered_4_4537 : ledger4537.sortedSlot ranks4537 4=true :=
  by decide +kernel

private theorem ordered_5_4537 : ledger4537.sortedSlot ranks4537 5=true :=
  by decide +kernel

private theorem ordered_6_4537 : ledger4537.sortedSlot ranks4537 6=true :=
  by decide +kernel

private theorem ordered_7_4537 : ledger4537.sortedSlot ranks4537 7=true :=
  by decide +kernel

private theorem names_0_4537 : ledger4537.coveredSlot ranks4537 0=true :=
  by decide +kernel

private theorem names_1_4537 : ledger4537.coveredSlot ranks4537 1=true :=
  by decide +kernel

private theorem names_2_4537 : ledger4537.coveredSlot ranks4537 2=true :=
  by decide +kernel

private theorem names_3_4537 : ledger4537.coveredSlot ranks4537 3=true :=
  by decide +kernel

private theorem names_4_4537 : ledger4537.coveredSlot ranks4537 4=true :=
  by decide +kernel

private theorem names_5_4537 : ledger4537.coveredSlot ranks4537 5=true :=
  by decide +kernel

private theorem names_6_4537 : ledger4537.coveredSlot ranks4537 6=true :=
  by decide +kernel

private theorem names_7_4537 : ledger4537.coveredSlot ranks4537 7=true :=
  by decide +kernel

private theorem checkedSlots4537 : ledger4537.slotChecks ranks4537=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4537.sortedSlot ranks4537 u && ledger4537.coveredSlot ranks4537 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4537,names_0_4537⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4537,names_1_4537⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4537,names_2_4537⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4537,names_3_4537⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4537,names_4_4537⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4537,names_5_4537⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4537,names_6_4537⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4537,names_7_4537⟩)

theorem covered4537 : ledger4537.Certificate :=
  ledger4537.certificate_fixed ranks4537 checkedSlots4537 (by decide +kernel)

private theorem ordered_0_3734 : ledger3734.sortedSlot ranks3734 0=true :=
  by decide +kernel

private theorem ordered_1_3734 : ledger3734.sortedSlot ranks3734 1=true :=
  by decide +kernel

private theorem ordered_2_3734 : ledger3734.sortedSlot ranks3734 2=true :=
  by decide +kernel

private theorem ordered_3_3734 : ledger3734.sortedSlot ranks3734 3=true :=
  by decide +kernel

private theorem ordered_4_3734 : ledger3734.sortedSlot ranks3734 4=true :=
  by decide +kernel

private theorem ordered_5_3734 : ledger3734.sortedSlot ranks3734 5=true :=
  by decide +kernel

private theorem ordered_6_3734 : ledger3734.sortedSlot ranks3734 6=true :=
  by decide +kernel

private theorem ordered_7_3734 : ledger3734.sortedSlot ranks3734 7=true :=
  by decide +kernel

private theorem names_0_3734 : ledger3734.coveredSlot ranks3734 0=true :=
  by decide +kernel

private theorem names_1_3734 : ledger3734.coveredSlot ranks3734 1=true :=
  by decide +kernel

private theorem names_2_3734 : ledger3734.coveredSlot ranks3734 2=true :=
  by decide +kernel

private theorem names_3_3734 : ledger3734.coveredSlot ranks3734 3=true :=
  by decide +kernel

private theorem names_4_3734 : ledger3734.coveredSlot ranks3734 4=true :=
  by decide +kernel

private theorem names_5_3734 : ledger3734.coveredSlot ranks3734 5=true :=
  by decide +kernel

private theorem names_6_3734 : ledger3734.coveredSlot ranks3734 6=true :=
  by decide +kernel

private theorem names_7_3734 : ledger3734.coveredSlot ranks3734 7=true :=
  by decide +kernel

private theorem checkedSlots3734 : ledger3734.slotChecks ranks3734=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3734.sortedSlot ranks3734 u && ledger3734.coveredSlot ranks3734 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3734,names_0_3734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3734,names_1_3734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3734,names_2_3734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3734,names_3_3734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3734,names_4_3734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3734,names_5_3734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3734,names_6_3734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3734,names_7_3734⟩)

theorem covered3734 : ledger3734.Certificate :=
  ledger3734.certificate_fixed ranks3734 checkedSlots3734 (by decide +kernel)

private theorem ordered_0_4652 : ledger4652.sortedSlot ranks4652 0=true :=
  by decide +kernel

private theorem ordered_1_4652 : ledger4652.sortedSlot ranks4652 1=true :=
  by decide +kernel

private theorem ordered_2_4652 : ledger4652.sortedSlot ranks4652 2=true :=
  by decide +kernel

private theorem ordered_3_4652 : ledger4652.sortedSlot ranks4652 3=true :=
  by decide +kernel

private theorem ordered_4_4652 : ledger4652.sortedSlot ranks4652 4=true :=
  by decide +kernel

private theorem ordered_5_4652 : ledger4652.sortedSlot ranks4652 5=true :=
  by decide +kernel

private theorem ordered_6_4652 : ledger4652.sortedSlot ranks4652 6=true :=
  by decide +kernel

private theorem ordered_7_4652 : ledger4652.sortedSlot ranks4652 7=true :=
  by decide +kernel

private theorem names_0_4652 : ledger4652.coveredSlot ranks4652 0=true :=
  by decide +kernel

private theorem names_1_4652 : ledger4652.coveredSlot ranks4652 1=true :=
  by decide +kernel

private theorem names_2_4652 : ledger4652.coveredSlot ranks4652 2=true :=
  by decide +kernel

private theorem names_3_4652 : ledger4652.coveredSlot ranks4652 3=true :=
  by decide +kernel

private theorem names_4_4652 : ledger4652.coveredSlot ranks4652 4=true :=
  by decide +kernel

private theorem names_5_4652 : ledger4652.coveredSlot ranks4652 5=true :=
  by decide +kernel

private theorem names_6_4652 : ledger4652.coveredSlot ranks4652 6=true :=
  by decide +kernel

private theorem names_7_4652 : ledger4652.coveredSlot ranks4652 7=true :=
  by decide +kernel

private theorem checkedSlots4652 : ledger4652.slotChecks ranks4652=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4652.sortedSlot ranks4652 u && ledger4652.coveredSlot ranks4652 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4652,names_0_4652⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4652,names_1_4652⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4652,names_2_4652⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4652,names_3_4652⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4652,names_4_4652⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4652,names_5_4652⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4652,names_6_4652⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4652,names_7_4652⟩)

theorem covered4652 : ledger4652.Certificate :=
  ledger4652.certificate_fixed ranks4652 checkedSlots4652 (by decide +kernel)

private theorem ordered_0_3740 : ledger3740.sortedSlot ranks3740 0=true :=
  by decide +kernel

private theorem ordered_1_3740 : ledger3740.sortedSlot ranks3740 1=true :=
  by decide +kernel

private theorem ordered_2_3740 : ledger3740.sortedSlot ranks3740 2=true :=
  by decide +kernel

private theorem ordered_3_3740 : ledger3740.sortedSlot ranks3740 3=true :=
  by decide +kernel

private theorem ordered_4_3740 : ledger3740.sortedSlot ranks3740 4=true :=
  by decide +kernel

private theorem ordered_5_3740 : ledger3740.sortedSlot ranks3740 5=true :=
  by decide +kernel

private theorem ordered_6_3740 : ledger3740.sortedSlot ranks3740 6=true :=
  by decide +kernel

private theorem ordered_7_3740 : ledger3740.sortedSlot ranks3740 7=true :=
  by decide +kernel

private theorem names_0_3740 : ledger3740.coveredSlot ranks3740 0=true :=
  by decide +kernel

private theorem names_1_3740 : ledger3740.coveredSlot ranks3740 1=true :=
  by decide +kernel

private theorem names_2_3740 : ledger3740.coveredSlot ranks3740 2=true :=
  by decide +kernel

private theorem names_3_3740 : ledger3740.coveredSlot ranks3740 3=true :=
  by decide +kernel

private theorem names_4_3740 : ledger3740.coveredSlot ranks3740 4=true :=
  by decide +kernel

private theorem names_5_3740 : ledger3740.coveredSlot ranks3740 5=true :=
  by decide +kernel

private theorem names_6_3740 : ledger3740.coveredSlot ranks3740 6=true :=
  by decide +kernel

private theorem names_7_3740 : ledger3740.coveredSlot ranks3740 7=true :=
  by decide +kernel

private theorem checkedSlots3740 : ledger3740.slotChecks ranks3740=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3740.sortedSlot ranks3740 u && ledger3740.coveredSlot ranks3740 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3740,names_0_3740⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3740,names_1_3740⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3740,names_2_3740⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3740,names_3_3740⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3740,names_4_3740⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3740,names_5_3740⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3740,names_6_3740⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3740,names_7_3740⟩)

theorem covered3740 : ledger3740.Certificate :=
  ledger3740.certificate_fixed ranks3740 checkedSlots3740 (by decide +kernel)

private theorem ordered_0_4734 : ledger4734.sortedSlot ranks4734 0=true :=
  by decide +kernel

private theorem ordered_1_4734 : ledger4734.sortedSlot ranks4734 1=true :=
  by decide +kernel

private theorem ordered_2_4734 : ledger4734.sortedSlot ranks4734 2=true :=
  by decide +kernel

private theorem ordered_3_4734 : ledger4734.sortedSlot ranks4734 3=true :=
  by decide +kernel

private theorem ordered_4_4734 : ledger4734.sortedSlot ranks4734 4=true :=
  by decide +kernel

private theorem ordered_5_4734 : ledger4734.sortedSlot ranks4734 5=true :=
  by decide +kernel

private theorem ordered_6_4734 : ledger4734.sortedSlot ranks4734 6=true :=
  by decide +kernel

private theorem ordered_7_4734 : ledger4734.sortedSlot ranks4734 7=true :=
  by decide +kernel

private theorem names_0_4734 : ledger4734.coveredSlot ranks4734 0=true :=
  by decide +kernel

private theorem names_1_4734 : ledger4734.coveredSlot ranks4734 1=true :=
  by decide +kernel

private theorem names_2_4734 : ledger4734.coveredSlot ranks4734 2=true :=
  by decide +kernel

private theorem names_3_4734 : ledger4734.coveredSlot ranks4734 3=true :=
  by decide +kernel

private theorem names_4_4734 : ledger4734.coveredSlot ranks4734 4=true :=
  by decide +kernel

private theorem names_5_4734 : ledger4734.coveredSlot ranks4734 5=true :=
  by decide +kernel

private theorem names_6_4734 : ledger4734.coveredSlot ranks4734 6=true :=
  by decide +kernel

private theorem names_7_4734 : ledger4734.coveredSlot ranks4734 7=true :=
  by decide +kernel

private theorem checkedSlots4734 : ledger4734.slotChecks ranks4734=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4734.sortedSlot ranks4734 u && ledger4734.coveredSlot ranks4734 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4734,names_0_4734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4734,names_1_4734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4734,names_2_4734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4734,names_3_4734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4734,names_4_4734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4734,names_5_4734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4734,names_6_4734⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4734,names_7_4734⟩)

theorem covered4734 : ledger4734.Certificate :=
  ledger4734.certificate_fixed ranks4734 checkedSlots4734 (by decide +kernel)

private theorem ordered_0_3742 : ledger3742.sortedSlot ranks3742 0=true :=
  by decide +kernel

private theorem ordered_1_3742 : ledger3742.sortedSlot ranks3742 1=true :=
  by decide +kernel

private theorem ordered_2_3742 : ledger3742.sortedSlot ranks3742 2=true :=
  by decide +kernel

private theorem ordered_3_3742 : ledger3742.sortedSlot ranks3742 3=true :=
  by decide +kernel

private theorem ordered_4_3742 : ledger3742.sortedSlot ranks3742 4=true :=
  by decide +kernel

private theorem ordered_5_3742 : ledger3742.sortedSlot ranks3742 5=true :=
  by decide +kernel

private theorem ordered_6_3742 : ledger3742.sortedSlot ranks3742 6=true :=
  by decide +kernel

private theorem ordered_7_3742 : ledger3742.sortedSlot ranks3742 7=true :=
  by decide +kernel

private theorem names_0_3742 : ledger3742.coveredSlot ranks3742 0=true :=
  by decide +kernel

private theorem names_1_3742 : ledger3742.coveredSlot ranks3742 1=true :=
  by decide +kernel

private theorem names_2_3742 : ledger3742.coveredSlot ranks3742 2=true :=
  by decide +kernel

private theorem names_3_3742 : ledger3742.coveredSlot ranks3742 3=true :=
  by decide +kernel

private theorem names_4_3742 : ledger3742.coveredSlot ranks3742 4=true :=
  by decide +kernel

private theorem names_5_3742 : ledger3742.coveredSlot ranks3742 5=true :=
  by decide +kernel

private theorem names_6_3742 : ledger3742.coveredSlot ranks3742 6=true :=
  by decide +kernel

private theorem names_7_3742 : ledger3742.coveredSlot ranks3742 7=true :=
  by decide +kernel

private theorem checkedSlots3742 : ledger3742.slotChecks ranks3742=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3742.sortedSlot ranks3742 u && ledger3742.coveredSlot ranks3742 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3742,names_0_3742⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3742,names_1_3742⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3742,names_2_3742⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3742,names_3_3742⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3742,names_4_3742⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3742,names_5_3742⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3742,names_6_3742⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3742,names_7_3742⟩)

theorem covered3742 : ledger3742.Certificate :=
  ledger3742.certificate_fixed ranks3742 checkedSlots3742 (by decide +kernel)

private theorem ordered_0_4591 : ledger4591.sortedSlot ranks4591 0=true :=
  by decide +kernel

private theorem ordered_1_4591 : ledger4591.sortedSlot ranks4591 1=true :=
  by decide +kernel

private theorem ordered_2_4591 : ledger4591.sortedSlot ranks4591 2=true :=
  by decide +kernel

private theorem ordered_3_4591 : ledger4591.sortedSlot ranks4591 3=true :=
  by decide +kernel

private theorem ordered_4_4591 : ledger4591.sortedSlot ranks4591 4=true :=
  by decide +kernel

private theorem ordered_5_4591 : ledger4591.sortedSlot ranks4591 5=true :=
  by decide +kernel

private theorem ordered_6_4591 : ledger4591.sortedSlot ranks4591 6=true :=
  by decide +kernel

private theorem ordered_7_4591 : ledger4591.sortedSlot ranks4591 7=true :=
  by decide +kernel

private theorem names_0_4591 : ledger4591.coveredSlot ranks4591 0=true :=
  by decide +kernel

private theorem names_1_4591 : ledger4591.coveredSlot ranks4591 1=true :=
  by decide +kernel

private theorem names_2_4591 : ledger4591.coveredSlot ranks4591 2=true :=
  by decide +kernel

private theorem names_3_4591 : ledger4591.coveredSlot ranks4591 3=true :=
  by decide +kernel

private theorem names_4_4591 : ledger4591.coveredSlot ranks4591 4=true :=
  by decide +kernel

private theorem names_5_4591 : ledger4591.coveredSlot ranks4591 5=true :=
  by decide +kernel

private theorem names_6_4591 : ledger4591.coveredSlot ranks4591 6=true :=
  by decide +kernel

private theorem names_7_4591 : ledger4591.coveredSlot ranks4591 7=true :=
  by decide +kernel

private theorem checkedSlots4591 : ledger4591.slotChecks ranks4591=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger4591.sortedSlot ranks4591 u && ledger4591.coveredSlot ranks4591 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_4591,names_0_4591⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_4591,names_1_4591⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_4591,names_2_4591⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_4591,names_3_4591⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_4591,names_4_4591⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_4591,names_5_4591⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_4591,names_6_4591⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_4591,names_7_4591⟩)

theorem covered4591 : ledger4591.Certificate :=
  ledger4591.certificate_fixed ranks4591 checkedSlots4591 (by decide +kernel)

private theorem ordered_0_3727 : ledger3727.sortedSlot ranks3727 0=true :=
  by decide +kernel

private theorem ordered_1_3727 : ledger3727.sortedSlot ranks3727 1=true :=
  by decide +kernel

private theorem ordered_2_3727 : ledger3727.sortedSlot ranks3727 2=true :=
  by decide +kernel

private theorem ordered_3_3727 : ledger3727.sortedSlot ranks3727 3=true :=
  by decide +kernel

private theorem ordered_4_3727 : ledger3727.sortedSlot ranks3727 4=true :=
  by decide +kernel

private theorem ordered_5_3727 : ledger3727.sortedSlot ranks3727 5=true :=
  by decide +kernel

private theorem ordered_6_3727 : ledger3727.sortedSlot ranks3727 6=true :=
  by decide +kernel

private theorem ordered_7_3727 : ledger3727.sortedSlot ranks3727 7=true :=
  by decide +kernel

private theorem names_0_3727 : ledger3727.coveredSlot ranks3727 0=true :=
  by decide +kernel

private theorem names_1_3727 : ledger3727.coveredSlot ranks3727 1=true :=
  by decide +kernel

private theorem names_2_3727 : ledger3727.coveredSlot ranks3727 2=true :=
  by decide +kernel

private theorem names_3_3727 : ledger3727.coveredSlot ranks3727 3=true :=
  by decide +kernel

private theorem names_4_3727 : ledger3727.coveredSlot ranks3727 4=true :=
  by decide +kernel

private theorem names_5_3727 : ledger3727.coveredSlot ranks3727 5=true :=
  by decide +kernel

private theorem names_6_3727 : ledger3727.coveredSlot ranks3727 6=true :=
  by decide +kernel

private theorem names_7_3727 : ledger3727.coveredSlot ranks3727 7=true :=
  by decide +kernel

private theorem checkedSlots3727 : ledger3727.slotChecks ranks3727=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3727.sortedSlot ranks3727 u && ledger3727.coveredSlot ranks3727 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3727,names_0_3727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3727,names_1_3727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3727,names_2_3727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3727,names_3_3727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3727,names_4_3727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3727,names_5_3727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3727,names_6_3727⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3727,names_7_3727⟩)

theorem covered3727 : ledger3727.Certificate :=
  ledger3727.certificate_fixed ranks3727 checkedSlots3727 (by decide +kernel)

end Levine.BookPair.PriceChecks
