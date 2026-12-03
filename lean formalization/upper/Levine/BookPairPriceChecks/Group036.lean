import Levine.BookPairPriceData.Part056
import Levine.BookPairPriceData.Part058
import Levine.BookPairPriceData.Part079
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part056
import Levine.BookPairPriceRankData.Part058
import Levine.BookPairPriceRankData.Part079
import Levine.BookPairPriceSlotChecks

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2922_0000 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,4),(2,1,2),(4,1,3)],[0,7],1349763072⟩

theorem verified2922_0000 : state2922_0000.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0001 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,4),(2,1,2)],[0,4,7],1175764992⟩

private def saved2922_0001 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0000 verified2922_0000 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0001 : state2922_0001.Tested ledger2922 ranks2922 :=
  saved2922_0001.completes state2922_0001 (by decide +kernel)

def state2922_0002 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,5),(3,0,1),(1,0,2),(6,1,4),(2,1,10)],[0,4,7],1108303872⟩

theorem verified2922_0002 : state2922_0002.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0003 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,4),(2,1,4)],[0,4,7],1118748672⟩

theorem verified2922_0003 : state2922_0003.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0004 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,4),(2,1,6)],[0,4,7],1105231872⟩

theorem verified2922_0004 : state2922_0004.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0005 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,4),(2,1,7)],[0,4,7],1105231872⟩

theorem verified2922_0005 : state2922_0005.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0006 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,4),(2,1,8)],[0,4,7],1105231872⟩

theorem verified2922_0006 : state2922_0006.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0007 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,4),(2,1,9)],[0,4,7],1105231872⟩

theorem verified2922_0007 : state2922_0007.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0008 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,2),(4,1,3)],[0,7],1368096768⟩

theorem verified2922_0008 : state2922_0008.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0009 : PriceSearch.SearchPosition := ⟨2,11,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,2),(4,1,10)],[0,7],1327484928⟩

theorem verified2922_0009 : state2922_0009.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0010 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,2),(4,1,6)],[0,7],1324412928⟩

theorem verified2922_0010 : state2922_0010.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0011 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,2),(4,1,7)],[0,7],1324412928⟩

theorem verified2922_0011 : state2922_0011.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0012 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,2),(4,1,8)],[0,7],1324412928⟩

theorem verified2922_0012 : state2922_0012.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0013 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,2)],[0,4,7],1176895488⟩

private def saved2922_0013 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0008 verified2922_0008 (
    PriceSearch.Saved.insert state2922_0009 verified2922_0009 (
    PriceSearch.Saved.insert state2922_0010 verified2922_0010 (
    PriceSearch.Saved.insert state2922_0011 verified2922_0011 (
    PriceSearch.Saved.insert state2922_0012 verified2922_0012 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))

theorem verified2922_0013 : state2922_0013.Tested ledger2922 ranks2922 :=
  saved2922_0013.completes state2922_0013 (by decide +kernel)

def state2922_0014 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,10)],[0,4,7],1107406848⟩

theorem verified2922_0014 : state2922_0014.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0015 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,4)],[0,4,7],1114079232⟩

theorem verified2922_0015 : state2922_0015.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0016 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,6)],[0,4,7],1104150528⟩

theorem verified2922_0016 : state2922_0016.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0017 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,7)],[0,4,7],1104150528⟩

theorem verified2922_0017 : state2922_0017.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0018 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,8)],[0,4,7],1104150528⟩

theorem verified2922_0018 : state2922_0018.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0019 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,9)],[0,4,7],1104150528⟩

theorem verified2922_0019 : state2922_0019.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0020 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,0)],[0,4,7],1080164352⟩

theorem verified2922_0020 : state2922_0020.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0021 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,5)],[0,4,7],1093337088⟩

theorem verified2922_0021 : state2922_0021.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0022 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5),(2,1,3)],[0,4,7],1093582848⟩

theorem verified2922_0022 : state2922_0022.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0023 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,5),(3,0,1),(1,0,2),(6,1,10),(7,0,3)],[0,2,4],1096384512⟩

theorem verified2922_0023 : state2922_0023.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0024 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,5),(3,0,1),(1,0,2),(6,1,10)],[0,2,4,7],898056192⟩

private def saved2922_0024 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0023 verified2922_0023 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0024 : state2922_0024.Tested ledger2922 ranks2922 :=
  saved2922_0024.completes state2922_0024 (by decide +kernel)

def state2922_0025 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,4)],[0,2,4,7],936640512⟩

private def saved2922_0025 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0001 verified2922_0001 (
    PriceSearch.Saved.insert state2922_0002 verified2922_0002 (
    PriceSearch.Saved.insert state2922_0003 verified2922_0003 (
    PriceSearch.Saved.insert state2922_0004 verified2922_0004 (
    PriceSearch.Saved.insert state2922_0005 verified2922_0005 (
    PriceSearch.Saved.insert state2922_0006 verified2922_0006 (
    PriceSearch.Saved.insert state2922_0007 verified2922_0007 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))

theorem verified2922_0025 : state2922_0025.Tested ledger2922 ranks2922 :=
  saved2922_0025.completes state2922_0025 (by decide +kernel)

def state2922_0026 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,5)],[0,2,4,7],941555712⟩

private def saved2922_0026 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0013 verified2922_0013 (
    PriceSearch.Saved.insert state2922_0014 verified2922_0014 (
    PriceSearch.Saved.insert state2922_0015 verified2922_0015 (
    PriceSearch.Saved.insert state2922_0016 verified2922_0016 (
    PriceSearch.Saved.insert state2922_0017 verified2922_0017 (
    PriceSearch.Saved.insert state2922_0018 verified2922_0018 (
    PriceSearch.Saved.insert state2922_0019 verified2922_0019 (
    PriceSearch.Saved.insert state2922_0020 verified2922_0020 (
    PriceSearch.Saved.insert state2922_0021 verified2922_0021 (
    PriceSearch.Saved.insert state2922_0022 verified2922_0022 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))))))

theorem verified2922_0026 : state2922_0026.Tested ledger2922 ranks2922 :=
  saved2922_0026.completes state2922_0026 (by decide +kernel)

def state2922_0027 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,6)],[0,2,4,7],894861312⟩

theorem verified2922_0027 : state2922_0027.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0028 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,7)],[0,2,4,7],894861312⟩

theorem verified2922_0028 : state2922_0028.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0029 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,8)],[0,2,4,7],894861312⟩

theorem verified2922_0029 : state2922_0029.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0030 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,9)],[0,2,4,7],894861312⟩

theorem verified2922_0030 : state2922_0030.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0031 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,3)],[0,2,4,7],896335872⟩

theorem verified2922_0031 : state2922_0031.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0032 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,2)],[0,2,4,7],893140992⟩

theorem verified2922_0032 : state2922_0032.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0033 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,1,0)],[0,2,4,7],855539712⟩

theorem verified2922_0033 : state2922_0033.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0034 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,5),(3,0,1),(1,0,2),(6,10,5)],[0,2,4,7],823652352⟩

theorem verified2922_0034 : state2922_0034.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0035 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,3,5)],[0,2,4,7],821870592⟩

theorem verified2922_0035 : state2922_0035.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0036 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,0,4)],[0,2,4,7],816709632⟩

theorem verified2922_0036 : state2922_0036.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0037 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,2,5)],[0,2,4,7],817815552⟩

theorem verified2922_0037 : state2922_0037.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0038 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,6,5)],[0,2,4,7],819167232⟩

theorem verified2922_0038 : state2922_0038.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0039 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,2),(6,7,5)],[0,2,4,7],819167232⟩

theorem verified2922_0039 : state2922_0039.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0040 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,6),(4,1,3)],[0,2,6,7],875077632⟩

theorem verified2922_0040 : state2922_0040.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0041 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,7),(4,1,3)],[0,2,6,7],875077632⟩

theorem verified2922_0041 : state2922_0041.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0042 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,8),(4,1,3)],[0,2,6,7],875077632⟩

theorem verified2922_0042 : state2922_0042.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0043 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,1),(1,0,9),(4,1,3)],[0,2,6,7],875077632⟩

theorem verified2922_0043 : state2922_0043.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0044 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,1)],[0,2,4,6,7],658931712⟩

theorem verified2922_0044 : state2922_0044.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0045 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,2)],[0,2,4,6,7],720371712⟩

private def saved2922_0045 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0024 verified2922_0024 (
    PriceSearch.Saved.insert state2922_0025 verified2922_0025 (
    PriceSearch.Saved.insert state2922_0026 verified2922_0026 (
    PriceSearch.Saved.insert state2922_0027 verified2922_0027 (
    PriceSearch.Saved.insert state2922_0028 verified2922_0028 (
    PriceSearch.Saved.insert state2922_0029 verified2922_0029 (
    PriceSearch.Saved.insert state2922_0030 verified2922_0030 (
    PriceSearch.Saved.insert state2922_0031 verified2922_0031 (
    PriceSearch.Saved.insert state2922_0032 verified2922_0032 (
    PriceSearch.Saved.insert state2922_0033 verified2922_0033 (
    PriceSearch.Saved.insert state2922_0034 verified2922_0034 (
    PriceSearch.Saved.insert state2922_0035 verified2922_0035 (
    PriceSearch.Saved.insert state2922_0036 verified2922_0036 (
    PriceSearch.Saved.insert state2922_0037 verified2922_0037 (
    PriceSearch.Saved.insert state2922_0038 verified2922_0038 (
    PriceSearch.Saved.insert state2922_0039 verified2922_0039 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))))))))))))

theorem verified2922_0045 : state2922_0045.Tested ledger2922 ranks2922 :=
  saved2922_0045.completes state2922_0045 (by decide +kernel)

def state2922_0046 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,5),(3,0,1),(1,0,10)],[0,2,4,6,7],667656192⟩

theorem verified2922_0046 : state2922_0046.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0047 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,4)],[0,2,4,6,7],662372352⟩

theorem verified2922_0047 : state2922_0047.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0048 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,3)],[0,2,4,6,7],658440192⟩

theorem verified2922_0048 : state2922_0048.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0049 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,6)],[0,2,4,6,7],664338432⟩

private def saved2922_0049 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0040 verified2922_0040 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0049 : state2922_0049.Tested ledger2922 ranks2922 :=
  saved2922_0049.completes state2922_0049 (by decide +kernel)

def state2922_0050 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,7)],[0,2,4,6,7],664338432⟩

private def saved2922_0050 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0041 verified2922_0041 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0050 : state2922_0050.Tested ledger2922 ranks2922 :=
  saved2922_0050.completes state2922_0050 (by decide +kernel)

def state2922_0051 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,8)],[0,2,4,6,7],664338432⟩

private def saved2922_0051 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0042 verified2922_0042 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0051 : state2922_0051.Tested ledger2922 ranks2922 :=
  saved2922_0051.completes state2922_0051 (by decide +kernel)

def state2922_0052 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,9)],[0,2,4,6,7],664338432⟩

private def saved2922_0052 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0043 verified2922_0043 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0052 : state2922_0052.Tested ledger2922 ranks2922 :=
  saved2922_0052.completes state2922_0052 (by decide +kernel)

def state2922_0053 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,0,5)],[0,2,4,6,7],667287552⟩

theorem verified2922_0053 : state2922_0053.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0054 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,1,2)],[0,2,4,6,7],594542592⟩

theorem verified2922_0054 : state2922_0054.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0055 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,5),(3,0,1),(1,10,2)],[0,2,4,6,7],613036032⟩

theorem verified2922_0055 : state2922_0055.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0056 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,4,2)],[0,2,4,6,7],609779712⟩

theorem verified2922_0056 : state2922_0056.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0057 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,5,2)],[0,2,4,6,7],608428032⟩

theorem verified2922_0057 : state2922_0057.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0058 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,1),(1,3,2)],[0,2,4,6,7],604987392⟩

theorem verified2922_0058 : state2922_0058.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0059 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,0,4),(1,0,2),(6,1,5)],[0,2,4,7],860971008⟩

theorem verified2922_0059 : state2922_0059.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0060 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,4),(1,0,2)],[0,2,4,6,7],640008192⟩

private def saved2922_0060 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0059 verified2922_0059 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0060 : state2922_0060.Tested ledger2922 ranks2922 :=
  saved2922_0060.completes state2922_0060 (by decide +kernel)

def state2922_0061 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,4),(1,0,5)],[0,2,4,6,7],609779712⟩

theorem verified2922_0061 : state2922_0061.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0062 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,5),(3,0,4),(1,0,10)],[0,2,4,6,7],603660288⟩

theorem verified2922_0062 : state2922_0062.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0063 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,2),(6,1,4)],[0,1,2,4,7],620593152⟩

theorem verified2922_0063 : state2922_0063.Tested ledger2922 ranks2922 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2922_0064 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,2),(6,1,5)],[0,1,2,4,7],617545728⟩

theorem verified2922_0064 : state2922_0064.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0065 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,3),(6,1,4)],[0,1,2,4,7],620593152⟩

theorem verified2922_0065 : state2922_0065.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0066 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,3),(6,1,5)],[0,1,2,4,7],617545728⟩

theorem verified2922_0066 : state2922_0066.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0067 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,5),(3,0,10),(6,1,4)],[0,1,2,4,7],618627072⟩

theorem verified2922_0067 : state2922_0067.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0068 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,5),(3,0,10),(6,1,5)],[0,1,2,4,7],614227968⟩

theorem verified2922_0068 : state2922_0068.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0069 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,6),(6,1,4)],[0,1,2,4,7],616292352⟩

theorem verified2922_0069 : state2922_0069.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0070 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,6),(6,1,5)],[0,1,2,4,7],612261888⟩

theorem verified2922_0070 : state2922_0070.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0071 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,7),(6,1,4)],[0,1,2,4,7],616292352⟩

theorem verified2922_0071 : state2922_0071.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0072 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,7),(6,1,5)],[0,1,2,4,7],612261888⟩

theorem verified2922_0072 : state2922_0072.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0073 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,8),(6,1,4)],[0,1,2,4,7],616292352⟩

theorem verified2922_0073 : state2922_0073.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0074 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,8),(6,1,5)],[0,1,2,4,7],612261888⟩

theorem verified2922_0074 : state2922_0074.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0075 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,9),(6,1,4)],[0,1,2,4,7],616292352⟩

theorem verified2922_0075 : state2922_0075.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0076 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,0,9),(6,1,5)],[0,1,2,4,7],612261888⟩

theorem verified2922_0076 : state2922_0076.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0077 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,5),(3,5,1),(6,1,4),(1,0,2)],[0,2,4,7],868564992⟩

theorem verified2922_0077 : state2922_0077.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0078 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,5,1),(6,1,4)],[0,1,2,4,7],631160832⟩

private def saved2922_0078 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0077 verified2922_0077 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0078 : state2922_0078.Tested ledger2922 ranks2922 :=
  saved2922_0078.completes state2922_0078 (by decide +kernel)

def state2922_0079 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,5),(3,5,1),(6,1,5)],[0,1,2,4,7],609042432⟩

theorem verified2922_0079 : state2922_0079.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0080 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,5),(3,5,1),(6,1,10)],[0,1,2,4,7],585203712⟩

theorem verified2922_0080 : state2922_0080.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0081 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,0,1)],[0,1,2,4,6,7],484933632⟩

private def saved2922_0081 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0044 verified2922_0044 (
    PriceSearch.Saved.insert state2922_0045 verified2922_0045 (
    PriceSearch.Saved.insert state2922_0046 verified2922_0046 (
    PriceSearch.Saved.insert state2922_0047 verified2922_0047 (
    PriceSearch.Saved.insert state2922_0048 verified2922_0048 (
    PriceSearch.Saved.insert state2922_0049 verified2922_0049 (
    PriceSearch.Saved.insert state2922_0050 verified2922_0050 (
    PriceSearch.Saved.insert state2922_0051 verified2922_0051 (
    PriceSearch.Saved.insert state2922_0052 verified2922_0052 (
    PriceSearch.Saved.insert state2922_0053 verified2922_0053 (
    PriceSearch.Saved.insert state2922_0054 verified2922_0054 (
    PriceSearch.Saved.insert state2922_0055 verified2922_0055 (
    PriceSearch.Saved.insert state2922_0056 verified2922_0056 (
    PriceSearch.Saved.insert state2922_0057 verified2922_0057 (
    PriceSearch.Saved.insert state2922_0058 verified2922_0058 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))))))))

theorem verified2922_0081 : state2922_0081.Tested ledger2922 ranks2922 :=
  saved2922_0081.completes state2922_0081 (by decide +kernel)

def state2922_0082 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,0,4)],[0,1,2,4,6,7],408256512⟩

private def saved2922_0082 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0060 verified2922_0060 (
    PriceSearch.Saved.insert state2922_0061 verified2922_0061 (
    PriceSearch.Saved.insert state2922_0062 verified2922_0062 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0082 : state2922_0082.Tested ledger2922 ranks2922 :=
  saved2922_0082.completes state2922_0082 (by decide +kernel)

def state2922_0083 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,5),(3,0,10)],[0,1,2,4,6,7],396337152⟩

private def saved2922_0083 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0067 verified2922_0067 (
    PriceSearch.Saved.insert state2922_0068 verified2922_0068 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0083 : state2922_0083.Tested ledger2922 ranks2922 :=
  saved2922_0083.completes state2922_0083 (by decide +kernel)

def state2922_0084 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,0,3)],[0,1,2,4,6,7],398180352⟩

private def saved2922_0084 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0065 verified2922_0065 (
    PriceSearch.Saved.insert state2922_0066 verified2922_0066 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0084 : state2922_0084.Tested ledger2922 ranks2922 :=
  saved2922_0084.completes state2922_0084 (by decide +kernel)

def state2922_0085 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,5,1)],[0,1,2,4,6,7],389332992⟩

private def saved2922_0085 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0078 verified2922_0078 (
    PriceSearch.Saved.insert state2922_0079 verified2922_0079 (
    PriceSearch.Saved.insert state2922_0080 verified2922_0080 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0085 : state2922_0085.Tested ledger2922 ranks2922 :=
  saved2922_0085.completes state2922_0085 (by decide +kernel)

def state2922_0086 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,0,2)],[0,1,2,4,6,7],398180352⟩

private def saved2922_0086 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0063 verified2922_0063 (
    PriceSearch.Saved.insert state2922_0064 verified2922_0064 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0086 : state2922_0086.Tested ledger2922 ranks2922 :=
  saved2922_0086.completes state2922_0086 (by decide +kernel)

def state2922_0087 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,0,6)],[0,1,2,4,6,7],393879552⟩

private def saved2922_0087 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0069 verified2922_0069 (
    PriceSearch.Saved.insert state2922_0070 verified2922_0070 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0087 : state2922_0087.Tested ledger2922 ranks2922 :=
  saved2922_0087.completes state2922_0087 (by decide +kernel)

def state2922_0088 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,0,7)],[0,1,2,4,6,7],393879552⟩

private def saved2922_0088 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0071 verified2922_0071 (
    PriceSearch.Saved.insert state2922_0072 verified2922_0072 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0088 : state2922_0088.Tested ledger2922 ranks2922 :=
  saved2922_0088.completes state2922_0088 (by decide +kernel)

def state2922_0089 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,0,8)],[0,1,2,4,6,7],393879552⟩

private def saved2922_0089 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0073 verified2922_0073 (
    PriceSearch.Saved.insert state2922_0074 verified2922_0074 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0089 : state2922_0089.Tested ledger2922 ranks2922 :=
  saved2922_0089.completes state2922_0089 (by decide +kernel)

def state2922_0090 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,0,9)],[0,1,2,4,6,7],393879552⟩

private def saved2922_0090 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0075 verified2922_0075 (
    PriceSearch.Saved.insert state2922_0076 verified2922_0076 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0090 : state2922_0090.Tested ledger2922 ranks2922 :=
  saved2922_0090.completes state2922_0090 (by decide +kernel)

def state2922_0091 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,2,1)],[0,1,2,4,6,7],379379712⟩

theorem verified2922_0091 : state2922_0091.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0092 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,5),(3,10,1)],[0,1,2,4,6,7],380116992⟩

theorem verified2922_0092 : state2922_0092.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0093 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,3,1)],[0,1,2,4,6,7],379379712⟩

theorem verified2922_0093 : state2922_0093.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0094 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,6,1)],[0,1,2,4,6,7],374464512⟩

theorem verified2922_0094 : state2922_0094.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0095 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,7,1)],[0,1,2,4,6,7],374464512⟩

theorem verified2922_0095 : state2922_0095.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0096 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,5),(3,8,1)],[0,1,2,4,6,7],374464512⟩

theorem verified2922_0096 : state2922_0096.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0097 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,2),(4,1,3)],[0,7],1368096768⟩

theorem verified2922_0097 : state2922_0097.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0098 : PriceSearch.SearchPosition := ⟨2,11,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,2),(4,1,10)],[0,7],1327484928⟩

theorem verified2922_0098 : state2922_0098.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0099 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,2),(4,1,5)],[0,7],1324965888⟩

theorem verified2922_0099 : state2922_0099.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0100 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,2),(4,1,6)],[0,7],1324412928⟩

theorem verified2922_0100 : state2922_0100.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0101 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,2),(4,1,7)],[0,7],1324412928⟩

theorem verified2922_0101 : state2922_0101.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0102 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,2)],[0,4,7],1176895488⟩

private def saved2922_0102 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0097 verified2922_0097 (
    PriceSearch.Saved.insert state2922_0098 verified2922_0098 (
    PriceSearch.Saved.insert state2922_0099 verified2922_0099 (
    PriceSearch.Saved.insert state2922_0100 verified2922_0100 (
    PriceSearch.Saved.insert state2922_0101 verified2922_0101 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))

theorem verified2922_0102 : state2922_0102.Tested ledger2922 ranks2922 :=
  saved2922_0102.completes state2922_0102 (by decide +kernel)

def state2922_0103 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,10)],[0,4,7],1107406848⟩

theorem verified2922_0103 : state2922_0103.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0104 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,6)],[0,4,7],1104150528⟩

theorem verified2922_0104 : state2922_0104.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0105 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,7)],[0,4,7],1104150528⟩

theorem verified2922_0105 : state2922_0105.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0106 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,8)],[0,4,7],1104150528⟩

theorem verified2922_0106 : state2922_0106.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0107 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,9)],[0,4,7],1104150528⟩

theorem verified2922_0107 : state2922_0107.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0108 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,5)],[0,4,7],1096900608⟩

theorem verified2922_0108 : state2922_0108.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0109 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,4)],[0,4,7],1110147072⟩

theorem verified2922_0109 : state2922_0109.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0110 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,1,0)],[0,4,7],1080164352⟩

theorem verified2922_0110 : state2922_0110.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0111 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,4),(3,0,1),(1,0,2),(6,1,4),(2,10,2)],[0,4,7],1068945408⟩

theorem verified2922_0111 : state2922_0111.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0112 : PriceSearch.SearchPosition := ⟨2,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,2),(4,1,3)],[0,7],1349763072⟩

theorem verified2922_0112 : state2922_0112.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0113 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,2)],[0,4,7],1175764992⟩

private def saved2922_0113 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0112 verified2922_0112 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0113 : state2922_0113.Tested ledger2922 ranks2922 :=
  saved2922_0113.completes state2922_0113 (by decide +kernel)

def state2922_0114 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,10)],[0,4,7],1111990272⟩

theorem verified2922_0114 : state2922_0114.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0115 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,4)],[0,4,7],1125629952⟩

theorem verified2922_0115 : state2922_0115.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0116 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,6)],[0,4,7],1108918272⟩

theorem verified2922_0116 : state2922_0116.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0117 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,7)],[0,4,7],1108918272⟩

theorem verified2922_0117 : state2922_0117.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0118 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,8)],[0,4,7],1108918272⟩

theorem verified2922_0118 : state2922_0118.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0119 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,9)],[0,4,7],1108918272⟩

theorem verified2922_0119 : state2922_0119.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0120 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,5)],[0,4,7],1091715072⟩

theorem verified2922_0120 : state2922_0120.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0121 : PriceSearch.SearchPosition := ⟨3,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5),(2,1,0)],[0,4,7],1091469312⟩

theorem verified2922_0121 : state2922_0121.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0122 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,4),(3,0,1),(1,0,2),(6,1,10),(7,0,3)],[0,2,4],1096507392⟩

theorem verified2922_0122 : state2922_0122.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0123 : PriceSearch.SearchPosition := ⟨3,12,[(5,0,4),(3,0,1),(1,0,2),(6,1,10),(7,0,11)],[0,2,4],1055520768⟩

theorem verified2922_0123 : state2922_0123.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0124 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,4),(3,0,1),(1,0,2),(6,1,10),(7,0,5)],[0,2,4],1060380672⟩

theorem verified2922_0124 : state2922_0124.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0125 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,2)],[0,2,4,7],901742592⟩

theorem verified2922_0125 : state2922_0125.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0126 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,4)],[0,2,4,7],941555712⟩

private def saved2922_0126 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0102 verified2922_0102 (
    PriceSearch.Saved.insert state2922_0103 verified2922_0103 (
    PriceSearch.Saved.insert state2922_0104 verified2922_0104 (
    PriceSearch.Saved.insert state2922_0105 verified2922_0105 (
    PriceSearch.Saved.insert state2922_0106 verified2922_0106 (
    PriceSearch.Saved.insert state2922_0107 verified2922_0107 (
    PriceSearch.Saved.insert state2922_0108 verified2922_0108 (
    PriceSearch.Saved.insert state2922_0109 verified2922_0109 (
    PriceSearch.Saved.insert state2922_0110 verified2922_0110 (
    PriceSearch.Saved.insert state2922_0111 verified2922_0111 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))))))

theorem verified2922_0126 : state2922_0126.Tested ledger2922 ranks2922 :=
  saved2922_0126.completes state2922_0126 (by decide +kernel)

def state2922_0127 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,6)],[0,2,4,7],898301952⟩

theorem verified2922_0127 : state2922_0127.Tested ledger2922 ranks2922 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2922_0128 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,7)],[0,2,4,7],898301952⟩

theorem verified2922_0128 : state2922_0128.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0129 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,8)],[0,2,4,7],898301952⟩

theorem verified2922_0129 : state2922_0129.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0130 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,9)],[0,2,4,7],898301952⟩

theorem verified2922_0130 : state2922_0130.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0131 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,4),(3,0,1),(1,0,2),(6,1,10)],[0,2,4,7],901496832⟩

private def saved2922_0131 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0122 verified2922_0122 (
    PriceSearch.Saved.insert state2922_0123 verified2922_0123 (
    PriceSearch.Saved.insert state2922_0124 verified2922_0124 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0131 : state2922_0131.Tested ledger2922 ranks2922 :=
  saved2922_0131.completes state2922_0131 (by decide +kernel)

def state2922_0132 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,5)],[0,2,4,7],943521792⟩

private def saved2922_0132 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0113 verified2922_0113 (
    PriceSearch.Saved.insert state2922_0114 verified2922_0114 (
    PriceSearch.Saved.insert state2922_0115 verified2922_0115 (
    PriceSearch.Saved.insert state2922_0116 verified2922_0116 (
    PriceSearch.Saved.insert state2922_0117 verified2922_0117 (
    PriceSearch.Saved.insert state2922_0118 verified2922_0118 (
    PriceSearch.Saved.insert state2922_0119 verified2922_0119 (
    PriceSearch.Saved.insert state2922_0120 verified2922_0120 (
    PriceSearch.Saved.insert state2922_0121 verified2922_0121 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))

theorem verified2922_0132 : state2922_0132.Tested ledger2922 ranks2922 :=
  saved2922_0132.completes state2922_0132 (by decide +kernel)

def state2922_0133 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,3)],[0,2,4,7],899776512⟩

theorem verified2922_0133 : state2922_0133.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0134 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,1,0)],[0,2,4,7],853327872⟩

theorem verified2922_0134 : state2922_0134.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0135 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,4),(3,0,1),(1,0,2),(6,10,4)],[0,2,4,7],824229888⟩

theorem verified2922_0135 : state2922_0135.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0136 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,4),(3,0,1),(1,0,2),(6,10,5)],[0,2,4,7],819412992⟩

theorem verified2922_0136 : state2922_0136.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0137 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,3,4)],[0,2,4,7],823615488⟩

theorem verified2922_0137 : state2922_0137.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0138 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,0,4)],[0,2,4,7],840597504⟩

theorem verified2922_0138 : state2922_0138.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0139 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,2,4)],[0,2,4,7],817348608⟩

theorem verified2922_0139 : state2922_0139.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0140 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,3,5)],[0,2,4,7],813146112⟩

theorem verified2922_0140 : state2922_0140.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0141 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,6,4)],[0,2,4,7],820297728⟩

theorem verified2922_0141 : state2922_0141.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0142 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,7,4)],[0,2,4,7],820297728⟩

theorem verified2922_0142 : state2922_0142.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0143 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,8,4)],[0,2,4,7],820297728⟩

theorem verified2922_0143 : state2922_0143.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0144 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,9,4)],[0,2,4,7],820297728⟩

theorem verified2922_0144 : state2922_0144.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0145 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,6,5)],[0,2,4,7],814743552⟩

theorem verified2922_0145 : state2922_0145.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0146 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,7,5)],[0,2,4,7],814743552⟩

theorem verified2922_0146 : state2922_0146.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0147 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,8,5)],[0,2,4,7],814743552⟩

theorem verified2922_0147 : state2922_0147.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0148 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,2),(6,9,5)],[0,2,4,7],814743552⟩

theorem verified2922_0148 : state2922_0148.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0149 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,4),(3,0,1),(1,0,5),(7,0,3)],[0,2,4,6],894615552⟩

theorem verified2922_0149 : state2922_0149.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0150 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,4),(3,0,1),(1,0,10)],[0,2,4,6,7],683139072⟩

theorem verified2922_0150 : state2922_0150.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0151 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,2)],[0,2,4,6,7],729464832⟩

private def saved2922_0151 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0125 verified2922_0125 (
    PriceSearch.Saved.insert state2922_0126 verified2922_0126 (
    PriceSearch.Saved.insert state2922_0127 verified2922_0127 (
    PriceSearch.Saved.insert state2922_0128 verified2922_0128 (
    PriceSearch.Saved.insert state2922_0129 verified2922_0129 (
    PriceSearch.Saved.insert state2922_0130 verified2922_0130 (
    PriceSearch.Saved.insert state2922_0131 verified2922_0131 (
    PriceSearch.Saved.insert state2922_0132 verified2922_0132 (
    PriceSearch.Saved.insert state2922_0133 verified2922_0133 (
    PriceSearch.Saved.insert state2922_0134 verified2922_0134 (
    PriceSearch.Saved.insert state2922_0135 verified2922_0135 (
    PriceSearch.Saved.insert state2922_0136 verified2922_0136 (
    PriceSearch.Saved.insert state2922_0137 verified2922_0137 (
    PriceSearch.Saved.insert state2922_0138 verified2922_0138 (
    PriceSearch.Saved.insert state2922_0139 verified2922_0139 (
    PriceSearch.Saved.insert state2922_0140 verified2922_0140 (
    PriceSearch.Saved.insert state2922_0141 verified2922_0141 (
    PriceSearch.Saved.insert state2922_0142 verified2922_0142 (
    PriceSearch.Saved.insert state2922_0143 verified2922_0143 (
    PriceSearch.Saved.insert state2922_0144 verified2922_0144 (
    PriceSearch.Saved.insert state2922_0145 verified2922_0145 (
    PriceSearch.Saved.insert state2922_0146 verified2922_0146 (
    PriceSearch.Saved.insert state2922_0147 verified2922_0147 (
    PriceSearch.Saved.insert state2922_0148 verified2922_0148 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))))))))))))))))))))

theorem verified2922_0151 : state2922_0151.Tested ledger2922 ranks2922 :=
  saved2922_0151.completes state2922_0151 (by decide +kernel)

def state2922_0152 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,6)],[0,2,4,6,7],679821312⟩

theorem verified2922_0152 : state2922_0152.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0153 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,7)],[0,2,4,6,7],679821312⟩

theorem verified2922_0153 : state2922_0153.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0154 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,8)],[0,2,4,6,7],679821312⟩

theorem verified2922_0154 : state2922_0154.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0155 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,9)],[0,2,4,6,7],679821312⟩

theorem verified2922_0155 : state2922_0155.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0156 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,1)],[0,2,4,6,7],682524672⟩

theorem verified2922_0156 : state2922_0156.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0157 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,5)],[0,2,4,6,7],691372032⟩

private def saved2922_0157 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0149 verified2922_0149 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0157 : state2922_0157.Tested ledger2922 ranks2922 :=
  saved2922_0157.completes state2922_0157 (by decide +kernel)

def state2922_0158 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,4)],[0,2,4,6,7],669253632⟩

theorem verified2922_0158 : state2922_0158.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0159 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,0,3)],[0,2,4,6,7],674660352⟩

theorem verified2922_0159 : state2922_0159.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0160 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,5,2)],[0,2,4,6,7],618872832⟩

theorem verified2922_0160 : state2922_0160.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0161 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,1,2)],[0,2,4,6,7],605601792⟩

theorem verified2922_0161 : state2922_0161.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0162 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,3,2)],[0,2,4,6,7],614326272⟩

theorem verified2922_0162 : state2922_0162.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0163 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,4),(3,0,1),(1,10,2)],[0,2,4,6,7],623112192⟩

theorem verified2922_0163 : state2922_0163.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0164 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,4,2)],[0,2,4,6,7],619487232⟩

theorem verified2922_0164 : state2922_0164.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0165 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,6,2)],[0,2,4,6,7],615555072⟩

theorem verified2922_0165 : state2922_0165.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0166 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,7,2)],[0,2,4,6,7],615555072⟩

theorem verified2922_0166 : state2922_0166.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0167 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,1),(1,8,2)],[0,2,4,6,7],615555072⟩

theorem verified2922_0167 : state2922_0167.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0168 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,2),(6,1,4)],[0,1,2,4,7],617545728⟩

theorem verified2922_0168 : state2922_0168.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0169 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,4),(3,0,3),(6,1,4)],[0,1,2,4,7],617545728⟩

theorem verified2922_0169 : state2922_0169.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0170 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,4),(3,0,10),(6,1,4)],[0,1,2,4,7],614227968⟩

theorem verified2922_0170 : state2922_0170.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0171 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,1)],[0,1,2,4,6,7],492306432⟩

private def saved2922_0171 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0150 verified2922_0150 (
    PriceSearch.Saved.insert state2922_0151 verified2922_0151 (
    PriceSearch.Saved.insert state2922_0152 verified2922_0152 (
    PriceSearch.Saved.insert state2922_0153 verified2922_0153 (
    PriceSearch.Saved.insert state2922_0154 verified2922_0154 (
    PriceSearch.Saved.insert state2922_0155 verified2922_0155 (
    PriceSearch.Saved.insert state2922_0156 verified2922_0156 (
    PriceSearch.Saved.insert state2922_0157 verified2922_0157 (
    PriceSearch.Saved.insert state2922_0158 verified2922_0158 (
    PriceSearch.Saved.insert state2922_0159 verified2922_0159 (
    PriceSearch.Saved.insert state2922_0160 verified2922_0160 (
    PriceSearch.Saved.insert state2922_0161 verified2922_0161 (
    PriceSearch.Saved.insert state2922_0162 verified2922_0162 (
    PriceSearch.Saved.insert state2922_0163 verified2922_0163 (
    PriceSearch.Saved.insert state2922_0164 verified2922_0164 (
    PriceSearch.Saved.insert state2922_0165 verified2922_0165 (
    PriceSearch.Saved.insert state2922_0166 verified2922_0166 (
    PriceSearch.Saved.insert state2922_0167 verified2922_0167 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))))))))))))))

theorem verified2922_0171 : state2922_0171.Tested ledger2922 ranks2922 :=
  saved2922_0171.completes state2922_0171 (by decide +kernel)

def state2922_0172 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,6)],[0,1,2,4,6,7],384540672⟩

theorem verified2922_0172 : state2922_0172.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0173 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,7)],[0,1,2,4,6,7],384540672⟩

theorem verified2922_0173 : state2922_0173.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0174 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,8)],[0,1,2,4,6,7],384540672⟩

theorem verified2922_0174 : state2922_0174.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0175 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,9)],[0,1,2,4,6,7],384540672⟩

theorem verified2922_0175 : state2922_0175.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0176 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,4),(3,0,10)],[0,1,2,4,6,7],386629632⟩

private def saved2922_0176 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0170 verified2922_0170 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0176 : state2922_0176.Tested ledger2922 ranks2922 :=
  saved2922_0176.completes state2922_0176 (by decide +kernel)

def state2922_0177 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,3)],[0,1,2,4,6,7],390561792⟩

private def saved2922_0177 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0169 verified2922_0169 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0177 : state2922_0177.Tested ledger2922 ranks2922 :=
  saved2922_0177.completes state2922_0177 (by decide +kernel)

def state2922_0178 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,2)],[0,1,2,4,6,7],390561792⟩

private def saved2922_0178 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0168 verified2922_0168 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0178 : state2922_0178.Tested ledger2922 ranks2922 :=
  saved2922_0178.completes state2922_0178 (by decide +kernel)

def state2922_0179 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,5)],[0,1,2,4,6,7],387121152⟩

theorem verified2922_0179 : state2922_0179.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0180 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,0,4)],[0,1,2,4,6,7],369917952⟩

theorem verified2922_0180 : state2922_0180.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0181 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,4),(3,10,1)],[0,1,2,4,6,7],372375552⟩

theorem verified2922_0181 : state2922_0181.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0182 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,2,1)],[0,1,2,4,6,7],372375552⟩

theorem verified2922_0182 : state2922_0182.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0183 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,3,1)],[0,1,2,4,6,7],372375552⟩

theorem verified2922_0183 : state2922_0183.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0184 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,4,1)],[0,1,2,4,6,7],366477312⟩

theorem verified2922_0184 : state2922_0184.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0185 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,4),(3,5,1)],[0,1,2,4,6,7],372375552⟩

theorem verified2922_0185 : state2922_0185.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0186 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,10),(3,0,1),(6,1,4),(1,0,2),(7,0,3)],[0,2,4],1094909952⟩

theorem verified2922_0186 : state2922_0186.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0187 : PriceSearch.SearchPosition := ⟨3,12,[(5,0,10),(3,0,1),(6,1,4),(1,0,2),(7,0,11)],[0,2,4],1053868032⟩

theorem verified2922_0187 : state2922_0187.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0188 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,10),(3,0,1),(6,1,4),(1,0,2)],[0,2,4,7],898056192⟩

private def saved2922_0188 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0186 verified2922_0186 (
    PriceSearch.Saved.insert state2922_0187 verified2922_0187 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0188 : state2922_0188.Tested ledger2922 ranks2922 :=
  saved2922_0188.completes state2922_0188 (by decide +kernel)

def state2922_0189 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,10),(3,0,1),(6,1,4),(1,0,4)],[0,2,4,7],838828032⟩

theorem verified2922_0189 : state2922_0189.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0190 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,10),(3,0,1),(6,1,4),(1,0,5)],[0,2,4,7],854310912⟩

theorem verified2922_0190 : state2922_0190.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0191 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,10),(3,0,1),(6,1,5),(1,0,2),(7,0,3)],[0,2,4],1098227712⟩

theorem verified2922_0191 : state2922_0191.Tested ledger2922 ranks2922 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2922_0192 : PriceSearch.SearchPosition := ⟨3,12,[(5,0,10),(3,0,1),(6,1,5),(1,0,2),(7,0,11)],[0,2,4],1055090688⟩

theorem verified2922_0192 : state2922_0192.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0193 : PriceSearch.SearchPosition := ⟨3,11,[(5,0,10),(3,0,1),(6,1,5),(1,0,2),(7,0,1)],[0,2,4],1056043008⟩

theorem verified2922_0193 : state2922_0193.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0194 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,10),(3,0,1),(6,1,5),(1,0,2)],[0,2,4,7],901496832⟩

private def saved2922_0194 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0191 verified2922_0191 (
    PriceSearch.Saved.insert state2922_0192 verified2922_0192 (
    PriceSearch.Saved.insert state2922_0193 verified2922_0193 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0194 : state2922_0194.Tested ledger2922 ranks2922 :=
  saved2922_0194.completes state2922_0194 (by decide +kernel)

def state2922_0195 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,10),(3,0,1),(6,1,5),(1,0,5)],[0,2,4,7],859226112⟩

theorem verified2922_0195 : state2922_0195.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0196 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,10),(3,0,1),(6,1,5),(1,0,10)],[0,2,4,7],838766592⟩

theorem verified2922_0196 : state2922_0196.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0197 : PriceSearch.SearchPosition := ⟨4,12,[(5,0,10),(3,0,1),(6,1,5),(1,0,11)],[0,2,4,7],850348032⟩

theorem verified2922_0197 : state2922_0197.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0198 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,10),(3,0,1),(6,1,5),(1,0,3)],[0,2,4,7],830164992⟩

theorem verified2922_0198 : state2922_0198.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0199 : PriceSearch.SearchPosition := ⟨4,11,[(5,0,10),(3,0,1),(6,1,5),(1,0,1)],[0,2,4,7],846323712⟩

theorem verified2922_0199 : state2922_0199.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0200 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,4)],[0,1,2,4,7],664215552⟩

private def saved2922_0200 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0188 verified2922_0188 (
    PriceSearch.Saved.insert state2922_0189 verified2922_0189 (
    PriceSearch.Saved.insert state2922_0190 verified2922_0190 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0200 : state2922_0200.Tested ledger2922 ranks2922 :=
  saved2922_0200.completes state2922_0200 (by decide +kernel)

def state2922_0201 : PriceSearch.SearchPosition := ⟨5,12,[(5,0,10),(3,0,1),(6,1,11)],[0,1,2,4,7],633372672⟩

theorem verified2922_0201 : state2922_0201.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0202 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,5)],[0,1,2,4,7],671096832⟩

private def saved2922_0202 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0194 verified2922_0194 (
    PriceSearch.Saved.insert state2922_0195 verified2922_0195 (
    PriceSearch.Saved.insert state2922_0196 verified2922_0196 (
    PriceSearch.Saved.insert state2922_0197 verified2922_0197 (
    PriceSearch.Saved.insert state2922_0198 verified2922_0198 (
    PriceSearch.Saved.insert state2922_0199 verified2922_0199 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))

theorem verified2922_0202 : state2922_0202.Tested ledger2922 ranks2922 :=
  saved2922_0202.completes state2922_0202 (by decide +kernel)

def state2922_0203 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,2)],[0,1,2,4,7],632782848⟩

theorem verified2922_0203 : state2922_0203.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0204 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,10)],[0,1,2,4,7],633274368⟩

theorem verified2922_0204 : state2922_0204.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0205 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,6)],[0,1,2,4,7],630300672⟩

theorem verified2922_0205 : state2922_0205.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0206 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,7)],[0,1,2,4,7],630300672⟩

theorem verified2922_0206 : state2922_0206.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0207 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,8)],[0,1,2,4,7],630300672⟩

theorem verified2922_0207 : state2922_0207.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0208 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,9)],[0,1,2,4,7],630300672⟩

theorem verified2922_0208 : state2922_0208.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0209 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,10),(3,0,1),(6,1,3)],[0,1,2,4,7],632782848⟩

theorem verified2922_0209 : state2922_0209.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0210 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(3,0,1)],[0,1,2,4,6,7],451756032⟩

private def saved2922_0210 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0200 verified2922_0200 (
    PriceSearch.Saved.insert state2922_0201 verified2922_0201 (
    PriceSearch.Saved.insert state2922_0202 verified2922_0202 (
    PriceSearch.Saved.insert state2922_0203 verified2922_0203 (
    PriceSearch.Saved.insert state2922_0204 verified2922_0204 (
    PriceSearch.Saved.insert state2922_0205 verified2922_0205 (
    PriceSearch.Saved.insert state2922_0206 verified2922_0206 (
    PriceSearch.Saved.insert state2922_0207 verified2922_0207 (
    PriceSearch.Saved.insert state2922_0208 verified2922_0208 (
    PriceSearch.Saved.insert state2922_0209 verified2922_0209 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))))))

theorem verified2922_0210 : state2922_0210.Tested ledger2922 ranks2922 :=
  saved2922_0210.completes state2922_0210 (by decide +kernel)

def state2922_0211 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(3,0,4)],[0,1,2,4,6,7],372129792⟩

theorem verified2922_0211 : state2922_0211.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0212 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(3,0,3)],[0,1,2,4,6,7],368345088⟩

theorem verified2922_0212 : state2922_0212.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0213 : PriceSearch.SearchPosition := ⟨6,12,[(5,0,10),(3,0,11)],[0,1,2,4,6,7],364781568⟩

theorem verified2922_0213 : state2922_0213.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0214 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(3,0,6)],[0,1,2,4,6,7],362569728⟩

theorem verified2922_0214 : state2922_0214.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0215 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(3,0,7)],[0,1,2,4,6,7],362569728⟩

theorem verified2922_0215 : state2922_0215.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0216 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,10),(3,0,8)],[0,1,2,4,6,7],362569728⟩

theorem verified2922_0216 : state2922_0216.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0217 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,2),(3,0,1),(6,1,4),(1,0,2)],[0,2,4,7],894615552⟩

theorem verified2922_0217 : state2922_0217.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0218 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,2),(3,0,1),(6,1,5),(1,0,2)],[0,2,4,7],892895232⟩

theorem verified2922_0218 : state2922_0218.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0219 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,2),(3,0,1),(6,1,5),(1,0,5)],[0,2,4,7],860602368⟩

theorem verified2922_0219 : state2922_0219.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0220 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,2),(3,0,1),(6,1,5)],[0,1,2,4,7],669253632⟩

private def saved2922_0220 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0218 verified2922_0218 (
    PriceSearch.Saved.insert state2922_0219 verified2922_0219 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0220 : state2922_0220.Tested ledger2922 ranks2922 :=
  saved2922_0220.completes state2922_0220 (by decide +kernel)

def state2922_0221 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,2),(3,0,1),(6,1,4)],[0,1,2,4,7],662372352⟩

private def saved2922_0221 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0217 verified2922_0217 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0221 : state2922_0221.Tested ledger2922 ranks2922 :=
  saved2922_0221.completes state2922_0221 (by decide +kernel)

def state2922_0222 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,2),(3,0,1),(6,1,10)],[0,1,2,4,7],632782848⟩

theorem verified2922_0222 : state2922_0222.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0223 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,2),(3,0,1),(6,1,3)],[0,1,2,4,7],633028608⟩

theorem verified2922_0223 : state2922_0223.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0224 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,2),(3,0,1),(6,1,2)],[0,1,2,4,7],631062528⟩

theorem verified2922_0224 : state2922_0224.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0225 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,2),(3,0,1),(6,1,6)],[0,1,2,4,7],629342208⟩

theorem verified2922_0225 : state2922_0225.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0226 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,2),(3,0,1),(6,1,7)],[0,1,2,4,7],629342208⟩

theorem verified2922_0226 : state2922_0226.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0227 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,2),(3,0,1),(6,1,8)],[0,1,2,4,7],629342208⟩

theorem verified2922_0227 : state2922_0227.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0228 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,2),(3,0,1),(6,1,9)],[0,1,2,4,7],629342208⟩

theorem verified2922_0228 : state2922_0228.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0229 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,2),(3,0,1)],[0,1,2,4,6,7],449789952⟩

private def saved2922_0229 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0220 verified2922_0220 (
    PriceSearch.Saved.insert state2922_0221 verified2922_0221 (
    PriceSearch.Saved.insert state2922_0222 verified2922_0222 (
    PriceSearch.Saved.insert state2922_0223 verified2922_0223 (
    PriceSearch.Saved.insert state2922_0224 verified2922_0224 (
    PriceSearch.Saved.insert state2922_0225 verified2922_0225 (
    PriceSearch.Saved.insert state2922_0226 verified2922_0226 (
    PriceSearch.Saved.insert state2922_0227 verified2922_0227 (
    PriceSearch.Saved.insert state2922_0228 verified2922_0228 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))

theorem verified2922_0229 : state2922_0229.Tested ledger2922 ranks2922 :=
  saved2922_0229.completes state2922_0229 (by decide +kernel)

def state2922_0230 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,2),(3,0,3)],[0,1,2,4,6,7],379404288⟩

theorem verified2922_0230 : state2922_0230.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0231 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,2),(3,0,4)],[0,1,2,4,6,7],372031488⟩

theorem verified2922_0231 : state2922_0231.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0232 : PriceSearch.SearchPosition := ⟨6,11,[(5,0,2),(3,0,10)],[0,1,2,4,6,7],364412928⟩

theorem verified2922_0232 : state2922_0232.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0233 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,2),(3,0,6)],[0,1,2,4,6,7],361955328⟩

theorem verified2922_0233 : state2922_0233.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0234 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,3),(3,0,1),(6,1,4),(1,0,2)],[0,2,4,7],896335872⟩

theorem verified2922_0234 : state2922_0234.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0235 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,3),(3,0,1),(6,1,5),(1,0,2)],[0,2,4,7],899776512⟩

theorem verified2922_0235 : state2922_0235.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0236 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,3),(3,0,1),(6,1,5),(1,0,5)],[0,2,4,7],861954048⟩

theorem verified2922_0236 : state2922_0236.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0237 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,3),(3,0,1),(6,1,5)],[0,1,2,4,7],669253632⟩

private def saved2922_0237 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0235 verified2922_0235 (
    PriceSearch.Saved.insert state2922_0236 verified2922_0236 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0237 : state2922_0237.Tested ledger2922 ranks2922 :=
  saved2922_0237.completes state2922_0237 (by decide +kernel)

def state2922_0238 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,3),(3,0,1),(6,1,4)],[0,1,2,4,7],662372352⟩

private def saved2922_0238 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0234 verified2922_0234 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0238 : state2922_0238.Tested ledger2922 ranks2922 :=
  saved2922_0238.completes state2922_0238 (by decide +kernel)

def state2922_0239 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,3),(3,0,1),(6,1,10)],[0,1,2,4,7],632782848⟩

theorem verified2922_0239 : state2922_0239.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0240 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,3),(3,0,1),(6,1,2)],[0,1,2,4,7],633028608⟩

theorem verified2922_0240 : state2922_0240.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0241 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,3),(3,0,1),(6,1,3)],[0,1,2,4,7],631062528⟩

theorem verified2922_0241 : state2922_0241.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0242 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,3),(3,0,1),(6,1,6)],[0,1,2,4,7],629342208⟩

theorem verified2922_0242 : state2922_0242.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0243 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,3),(3,0,1),(6,1,7)],[0,1,2,4,7],629342208⟩

theorem verified2922_0243 : state2922_0243.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0244 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,3),(3,0,1),(6,1,8)],[0,1,2,4,7],629342208⟩

theorem verified2922_0244 : state2922_0244.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0245 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,3),(3,0,1),(6,1,9)],[0,1,2,4,7],629342208⟩

theorem verified2922_0245 : state2922_0245.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0246 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,3),(3,0,1)],[0,1,2,4,6,7],449789952⟩

private def saved2922_0246 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0237 verified2922_0237 (
    PriceSearch.Saved.insert state2922_0238 verified2922_0238 (
    PriceSearch.Saved.insert state2922_0239 verified2922_0239 (
    PriceSearch.Saved.insert state2922_0240 verified2922_0240 (
    PriceSearch.Saved.insert state2922_0241 verified2922_0241 (
    PriceSearch.Saved.insert state2922_0242 verified2922_0242 (
    PriceSearch.Saved.insert state2922_0243 verified2922_0243 (
    PriceSearch.Saved.insert state2922_0244 verified2922_0244 (
    PriceSearch.Saved.insert state2922_0245 verified2922_0245 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))

theorem verified2922_0246 : state2922_0246.Tested ledger2922 ranks2922 :=
  saved2922_0246.completes state2922_0246 (by decide +kernel)

def state2922_0247 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,3),(3,0,2)],[0,1,2,4,6,7],379404288⟩

theorem verified2922_0247 : state2922_0247.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0248 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,3),(3,0,4)],[0,1,2,4,6,7],372031488⟩

theorem verified2922_0248 : state2922_0248.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0249 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,6),(3,0,1),(6,1,4),(1,0,2)],[0,2,4,7],894861312⟩

theorem verified2922_0249 : state2922_0249.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0250 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,6),(3,0,1),(6,1,5),(1,0,2)],[0,2,4,7],898301952⟩

theorem verified2922_0250 : state2922_0250.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0251 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,6),(3,0,1),(6,1,5),(1,0,4)],[0,2,4,7],837844992⟩

theorem verified2922_0251 : state2922_0251.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0252 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,6),(3,0,1),(6,1,5)],[0,1,2,4,7],667779072⟩

private def saved2922_0252 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0250 verified2922_0250 (
    PriceSearch.Saved.insert state2922_0251 verified2922_0251 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0252 : state2922_0252.Tested ledger2922 ranks2922 :=
  saved2922_0252.completes state2922_0252 (by decide +kernel)

def state2922_0253 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,6),(3,0,1),(6,1,4)],[0,1,2,4,7],660897792⟩

private def saved2922_0253 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0249 verified2922_0249 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0253 : state2922_0253.Tested ledger2922 ranks2922 :=
  saved2922_0253.completes state2922_0253 (by decide +kernel)

def state2922_0254 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,6),(3,0,1),(6,1,10)],[0,1,2,4,7],630300672⟩

theorem verified2922_0254 : state2922_0254.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0255 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,6),(3,0,1),(6,1,2)],[0,1,2,4,7],629342208⟩

theorem verified2922_0255 : state2922_0255.Tested ledger2922 ranks2922 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2922_0256 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,6),(3,0,1),(6,1,7)],[0,1,2,4,7],626737152⟩

theorem verified2922_0256 : state2922_0256.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0257 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,6),(3,0,1),(6,1,6)],[0,1,2,4,7],626393088⟩

theorem verified2922_0257 : state2922_0257.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0258 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,6),(3,0,1),(6,1,3)],[0,1,2,4,7],629342208⟩

theorem verified2922_0258 : state2922_0258.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0259 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,6),(3,0,1),(6,1,9)],[0,1,2,4,7],627007488⟩

theorem verified2922_0259 : state2922_0259.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0260 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,6),(3,0,1),(6,1,8)],[0,1,2,4,7],626737152⟩

theorem verified2922_0260 : state2922_0260.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0261 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,6),(3,0,1)],[0,1,2,4,6,7],448315392⟩

private def saved2922_0261 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0252 verified2922_0252 (
    PriceSearch.Saved.insert state2922_0253 verified2922_0253 (
    PriceSearch.Saved.insert state2922_0254 verified2922_0254 (
    PriceSearch.Saved.insert state2922_0255 verified2922_0255 (
    PriceSearch.Saved.insert state2922_0256 verified2922_0256 (
    PriceSearch.Saved.insert state2922_0257 verified2922_0257 (
    PriceSearch.Saved.insert state2922_0258 verified2922_0258 (
    PriceSearch.Saved.insert state2922_0259 verified2922_0259 (
    PriceSearch.Saved.insert state2922_0260 verified2922_0260 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))

theorem verified2922_0261 : state2922_0261.Tested ledger2922 ranks2922 :=
  saved2922_0261.completes state2922_0261 (by decide +kernel)

def state2922_0262 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,6),(3,0,4)],[0,1,2,4,6,7],369180672⟩

theorem verified2922_0262 : state2922_0262.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0263 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,6),(3,0,3)],[0,1,2,4,6,7],364904448⟩

theorem verified2922_0263 : state2922_0263.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0264 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,7),(3,0,1),(6,1,4),(1,0,2)],[0,2,4,7],894861312⟩

theorem verified2922_0264 : state2922_0264.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0265 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,7),(3,0,1),(6,1,5),(1,0,2)],[0,2,4,7],898301952⟩

theorem verified2922_0265 : state2922_0265.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0266 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,7),(3,0,1),(6,1,5),(1,0,4)],[0,2,4,7],837844992⟩

theorem verified2922_0266 : state2922_0266.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0267 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,7),(3,0,1),(6,1,5)],[0,1,2,4,7],667779072⟩

private def saved2922_0267 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0265 verified2922_0265 (
    PriceSearch.Saved.insert state2922_0266 verified2922_0266 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0267 : state2922_0267.Tested ledger2922 ranks2922 :=
  saved2922_0267.completes state2922_0267 (by decide +kernel)

def state2922_0268 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,7),(3,0,1),(6,1,4)],[0,1,2,4,7],660897792⟩

private def saved2922_0268 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0264 verified2922_0264 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0268 : state2922_0268.Tested ledger2922 ranks2922 :=
  saved2922_0268.completes state2922_0268 (by decide +kernel)

def state2922_0269 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,7),(3,0,1),(6,1,10)],[0,1,2,4,7],630300672⟩

theorem verified2922_0269 : state2922_0269.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0270 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,7),(3,0,1),(6,1,2)],[0,1,2,4,7],629342208⟩

theorem verified2922_0270 : state2922_0270.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0271 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,7),(3,0,1),(6,1,6)],[0,1,2,4,7],626737152⟩

theorem verified2922_0271 : state2922_0271.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0272 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,7),(3,0,1),(6,1,7)],[0,1,2,4,7],626393088⟩

theorem verified2922_0272 : state2922_0272.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0273 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,7),(3,0,1),(6,1,3)],[0,1,2,4,7],629342208⟩

theorem verified2922_0273 : state2922_0273.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0274 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,7),(3,0,1),(6,1,8)],[0,1,2,4,7],627007488⟩

theorem verified2922_0274 : state2922_0274.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0275 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,7),(3,0,1),(6,1,9)],[0,1,2,4,7],626737152⟩

theorem verified2922_0275 : state2922_0275.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0276 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,7),(3,0,1)],[0,1,2,4,6,7],448315392⟩

private def saved2922_0276 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0267 verified2922_0267 (
    PriceSearch.Saved.insert state2922_0268 verified2922_0268 (
    PriceSearch.Saved.insert state2922_0269 verified2922_0269 (
    PriceSearch.Saved.insert state2922_0270 verified2922_0270 (
    PriceSearch.Saved.insert state2922_0271 verified2922_0271 (
    PriceSearch.Saved.insert state2922_0272 verified2922_0272 (
    PriceSearch.Saved.insert state2922_0273 verified2922_0273 (
    PriceSearch.Saved.insert state2922_0274 verified2922_0274 (
    PriceSearch.Saved.insert state2922_0275 verified2922_0275 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))

theorem verified2922_0276 : state2922_0276.Tested ledger2922 ranks2922 :=
  saved2922_0276.completes state2922_0276 (by decide +kernel)

def state2922_0277 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,7),(3,0,4)],[0,1,2,4,6,7],369180672⟩

theorem verified2922_0277 : state2922_0277.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0278 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,7),(3,0,3)],[0,1,2,4,6,7],364904448⟩

theorem verified2922_0278 : state2922_0278.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0279 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,8),(3,0,1),(6,1,4),(1,0,2)],[0,2,4,7],894861312⟩

theorem verified2922_0279 : state2922_0279.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0280 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,8),(3,0,1),(6,1,5),(1,0,2)],[0,2,4,7],898301952⟩

theorem verified2922_0280 : state2922_0280.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0281 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,8),(3,0,1),(6,1,5),(1,0,4)],[0,2,4,7],837844992⟩

theorem verified2922_0281 : state2922_0281.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0282 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(3,0,1),(6,1,5)],[0,1,2,4,7],667779072⟩

private def saved2922_0282 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0280 verified2922_0280 (
    PriceSearch.Saved.insert state2922_0281 verified2922_0281 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0282 : state2922_0282.Tested ledger2922 ranks2922 :=
  saved2922_0282.completes state2922_0282 (by decide +kernel)

def state2922_0283 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(3,0,1),(6,1,4)],[0,1,2,4,7],660897792⟩

private def saved2922_0283 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0279 verified2922_0279 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0283 : state2922_0283.Tested ledger2922 ranks2922 :=
  saved2922_0283.completes state2922_0283 (by decide +kernel)

def state2922_0284 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,8),(3,0,1),(6,1,10)],[0,1,2,4,7],630300672⟩

theorem verified2922_0284 : state2922_0284.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0285 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(3,0,1),(6,1,2)],[0,1,2,4,7],629342208⟩

theorem verified2922_0285 : state2922_0285.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0286 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(3,0,1),(6,1,9)],[0,1,2,4,7],626737152⟩

theorem verified2922_0286 : state2922_0286.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0287 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(3,0,1),(6,1,8)],[0,1,2,4,7],626393088⟩

theorem verified2922_0287 : state2922_0287.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0288 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(3,0,1),(6,1,3)],[0,1,2,4,7],629342208⟩

theorem verified2922_0288 : state2922_0288.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0289 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(3,0,1),(6,1,7)],[0,1,2,4,7],627007488⟩

theorem verified2922_0289 : state2922_0289.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0290 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,8),(3,0,1),(6,1,6)],[0,1,2,4,7],626737152⟩

theorem verified2922_0290 : state2922_0290.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0291 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(3,0,1)],[0,1,2,4,6,7],448315392⟩

private def saved2922_0291 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0282 verified2922_0282 (
    PriceSearch.Saved.insert state2922_0283 verified2922_0283 (
    PriceSearch.Saved.insert state2922_0284 verified2922_0284 (
    PriceSearch.Saved.insert state2922_0285 verified2922_0285 (
    PriceSearch.Saved.insert state2922_0286 verified2922_0286 (
    PriceSearch.Saved.insert state2922_0287 verified2922_0287 (
    PriceSearch.Saved.insert state2922_0288 verified2922_0288 (
    PriceSearch.Saved.insert state2922_0289 verified2922_0289 (
    PriceSearch.Saved.insert state2922_0290 verified2922_0290 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))

theorem verified2922_0291 : state2922_0291.Tested ledger2922 ranks2922 :=
  saved2922_0291.completes state2922_0291 (by decide +kernel)

def state2922_0292 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(3,0,4)],[0,1,2,4,6,7],369180672⟩

theorem verified2922_0292 : state2922_0292.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0293 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,8),(3,0,3)],[0,1,2,4,6,7],364904448⟩

theorem verified2922_0293 : state2922_0293.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0294 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,9),(3,0,1),(6,1,4),(1,0,2)],[0,2,4,7],894861312⟩

theorem verified2922_0294 : state2922_0294.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0295 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,9),(3,0,1),(6,1,5),(1,0,2)],[0,2,4,7],898301952⟩

theorem verified2922_0295 : state2922_0295.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0296 : PriceSearch.SearchPosition := ⟨4,10,[(5,0,9),(3,0,1),(6,1,5),(1,0,4)],[0,2,4,7],837844992⟩

theorem verified2922_0296 : state2922_0296.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0297 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(3,0,1),(6,1,5)],[0,1,2,4,7],667779072⟩

private def saved2922_0297 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0295 verified2922_0295 (
    PriceSearch.Saved.insert state2922_0296 verified2922_0296 (
    PriceSearch.Saved.empty ledger2922 ranks2922))

theorem verified2922_0297 : state2922_0297.Tested ledger2922 ranks2922 :=
  saved2922_0297.completes state2922_0297 (by decide +kernel)

def state2922_0298 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(3,0,1),(6,1,4)],[0,1,2,4,7],660897792⟩

private def saved2922_0298 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0294 verified2922_0294 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0298 : state2922_0298.Tested ledger2922 ranks2922 :=
  saved2922_0298.completes state2922_0298 (by decide +kernel)

def state2922_0299 : PriceSearch.SearchPosition := ⟨5,11,[(5,0,9),(3,0,1),(6,1,10)],[0,1,2,4,7],630300672⟩

theorem verified2922_0299 : state2922_0299.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0300 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(3,0,1),(6,1,2)],[0,1,2,4,7],629342208⟩

theorem verified2922_0300 : state2922_0300.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0301 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(3,0,1),(6,1,8)],[0,1,2,4,7],626737152⟩

theorem verified2922_0301 : state2922_0301.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0302 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(3,0,1),(6,1,9)],[0,1,2,4,7],626393088⟩

theorem verified2922_0302 : state2922_0302.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0303 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(3,0,1),(6,1,3)],[0,1,2,4,7],629342208⟩

theorem verified2922_0303 : state2922_0303.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0304 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(3,0,1),(6,1,6)],[0,1,2,4,7],627007488⟩

theorem verified2922_0304 : state2922_0304.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0305 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,9),(3,0,1),(6,1,7)],[0,1,2,4,7],626737152⟩

theorem verified2922_0305 : state2922_0305.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0306 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(3,0,1)],[0,1,2,4,6,7],448315392⟩

private def saved2922_0306 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0297 verified2922_0297 (
    PriceSearch.Saved.insert state2922_0298 verified2922_0298 (
    PriceSearch.Saved.insert state2922_0299 verified2922_0299 (
    PriceSearch.Saved.insert state2922_0300 verified2922_0300 (
    PriceSearch.Saved.insert state2922_0301 verified2922_0301 (
    PriceSearch.Saved.insert state2922_0302 verified2922_0302 (
    PriceSearch.Saved.insert state2922_0303 verified2922_0303 (
    PriceSearch.Saved.insert state2922_0304 verified2922_0304 (
    PriceSearch.Saved.insert state2922_0305 verified2922_0305 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))

theorem verified2922_0306 : state2922_0306.Tested ledger2922 ranks2922 :=
  saved2922_0306.completes state2922_0306 (by decide +kernel)

def state2922_0307 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(3,0,4)],[0,1,2,4,6,7],369180672⟩

theorem verified2922_0307 : state2922_0307.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0308 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,9),(3,0,3)],[0,1,2,4,6,7],364904448⟩

theorem verified2922_0308 : state2922_0308.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0309 : PriceSearch.SearchPosition := ⟨5,10,[(5,0,1),(3,0,1),(1,0,2)],[0,2,4,6,7],641753088⟩

theorem verified2922_0309 : state2922_0309.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0310 : PriceSearch.SearchPosition := ⟨6,10,[(5,0,1),(3,0,1)],[0,1,2,4,6,7],407420928⟩

private def saved2922_0310 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0309 verified2922_0309 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0310 : state2922_0310.Tested ledger2922 ranks2922 :=
  saved2922_0310.completes state2922_0310 (by decide +kernel)

def state2922_0311 : PriceSearch.SearchPosition := ⟨5,10,[(5,1,4),(3,0,1),(6,1,5)],[0,1,2,4,7],611745792⟩

theorem verified2922_0311 : state2922_0311.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0312 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,3)],[0,1,2,3,4,6,7],220495872⟩

private def saved2922_0312 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0246 verified2922_0246 (
    PriceSearch.Saved.insert state2922_0247 verified2922_0247 (
    PriceSearch.Saved.insert state2922_0248 verified2922_0248 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0312 : state2922_0312.Tested ledger2922 ranks2922 :=
  saved2922_0312.completes state2922_0312 (by decide +kernel)

def state2922_0313 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,6)],[0,1,2,3,4,6,7],219021312⟩

private def saved2922_0313 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0261 verified2922_0261 (
    PriceSearch.Saved.insert state2922_0262 verified2922_0262 (
    PriceSearch.Saved.insert state2922_0263 verified2922_0263 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0313 : state2922_0313.Tested ledger2922 ranks2922 :=
  saved2922_0313.completes state2922_0313 (by decide +kernel)

def state2922_0314 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,7)],[0,1,2,3,4,6,7],219021312⟩

private def saved2922_0314 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0276 verified2922_0276 (
    PriceSearch.Saved.insert state2922_0277 verified2922_0277 (
    PriceSearch.Saved.insert state2922_0278 verified2922_0278 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0314 : state2922_0314.Tested ledger2922 ranks2922 :=
  saved2922_0314.completes state2922_0314 (by decide +kernel)

def state2922_0315 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,8)],[0,1,2,3,4,6,7],219021312⟩

private def saved2922_0315 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0291 verified2922_0291 (
    PriceSearch.Saved.insert state2922_0292 verified2922_0292 (
    PriceSearch.Saved.insert state2922_0293 verified2922_0293 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0315 : state2922_0315.Tested ledger2922 ranks2922 :=
  saved2922_0315.completes state2922_0315 (by decide +kernel)

def state2922_0316 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,9)],[0,1,2,3,4,6,7],219021312⟩

private def saved2922_0316 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0306 verified2922_0306 (
    PriceSearch.Saved.insert state2922_0307 verified2922_0307 (
    PriceSearch.Saved.insert state2922_0308 verified2922_0308 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))

theorem verified2922_0316 : state2922_0316.Tested ledger2922 ranks2922 :=
  saved2922_0316.completes state2922_0316 (by decide +kernel)

def state2922_0317 : PriceSearch.SearchPosition := ⟨7,11,[(5,0,10)],[0,1,2,3,4,6,7],222461952⟩

private def saved2922_0317 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0210 verified2922_0210 (
    PriceSearch.Saved.insert state2922_0211 verified2922_0211 (
    PriceSearch.Saved.insert state2922_0212 verified2922_0212 (
    PriceSearch.Saved.insert state2922_0213 verified2922_0213 (
    PriceSearch.Saved.insert state2922_0214 verified2922_0214 (
    PriceSearch.Saved.insert state2922_0215 verified2922_0215 (
    PriceSearch.Saved.insert state2922_0216 verified2922_0216 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))

theorem verified2922_0317 : state2922_0317.Tested ledger2922 ranks2922 :=
  saved2922_0317.completes state2922_0317 (by decide +kernel)

def state2922_0318 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,5)],[0,1,2,3,4,6,7],261783552⟩

private def saved2922_0318 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0081 verified2922_0081 (
    PriceSearch.Saved.insert state2922_0082 verified2922_0082 (
    PriceSearch.Saved.insert state2922_0083 verified2922_0083 (
    PriceSearch.Saved.insert state2922_0084 verified2922_0084 (
    PriceSearch.Saved.insert state2922_0085 verified2922_0085 (
    PriceSearch.Saved.insert state2922_0086 verified2922_0086 (
    PriceSearch.Saved.insert state2922_0087 verified2922_0087 (
    PriceSearch.Saved.insert state2922_0088 verified2922_0088 (
    PriceSearch.Saved.insert state2922_0089 verified2922_0089 (
    PriceSearch.Saved.insert state2922_0090 verified2922_0090 (
    PriceSearch.Saved.insert state2922_0091 verified2922_0091 (
    PriceSearch.Saved.insert state2922_0092 verified2922_0092 (
    PriceSearch.Saved.insert state2922_0093 verified2922_0093 (
    PriceSearch.Saved.insert state2922_0094 verified2922_0094 (
    PriceSearch.Saved.insert state2922_0095 verified2922_0095 (
    PriceSearch.Saved.insert state2922_0096 verified2922_0096 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))))))))))))

theorem verified2922_0318 : state2922_0318.Tested ledger2922 ranks2922 :=
  saved2922_0318.completes state2922_0318 (by decide +kernel)

def state2922_0319 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,2)],[0,1,2,3,4,6,7],220495872⟩

private def saved2922_0319 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0229 verified2922_0229 (
    PriceSearch.Saved.insert state2922_0230 verified2922_0230 (
    PriceSearch.Saved.insert state2922_0231 verified2922_0231 (
    PriceSearch.Saved.insert state2922_0232 verified2922_0232 (
    PriceSearch.Saved.insert state2922_0233 verified2922_0233 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))

theorem verified2922_0319 : state2922_0319.Tested ledger2922 ranks2922 :=
  saved2922_0319.completes state2922_0319 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state2922_0320 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,4)],[0,1,2,3,4,6,7],240648192⟩

private def saved2922_0320 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0171 verified2922_0171 (
    PriceSearch.Saved.insert state2922_0172 verified2922_0172 (
    PriceSearch.Saved.insert state2922_0173 verified2922_0173 (
    PriceSearch.Saved.insert state2922_0174 verified2922_0174 (
    PriceSearch.Saved.insert state2922_0175 verified2922_0175 (
    PriceSearch.Saved.insert state2922_0176 verified2922_0176 (
    PriceSearch.Saved.insert state2922_0177 verified2922_0177 (
    PriceSearch.Saved.insert state2922_0178 verified2922_0178 (
    PriceSearch.Saved.insert state2922_0179 verified2922_0179 (
    PriceSearch.Saved.insert state2922_0180 verified2922_0180 (
    PriceSearch.Saved.insert state2922_0181 verified2922_0181 (
    PriceSearch.Saved.insert state2922_0182 verified2922_0182 (
    PriceSearch.Saved.insert state2922_0183 verified2922_0183 (
    PriceSearch.Saved.insert state2922_0184 verified2922_0184 (
    PriceSearch.Saved.insert state2922_0185 verified2922_0185 (
    PriceSearch.Saved.empty ledger2922 ranks2922)))))))))))))))

theorem verified2922_0320 : state2922_0320.Tested ledger2922 ranks2922 :=
  saved2922_0320.completes state2922_0320 (by decide +kernel)

def state2922_0321 : PriceSearch.SearchPosition := ⟨7,10,[(5,1,4)],[0,1,2,3,4,6,7],142835712⟩

private def saved2922_0321 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0311 verified2922_0311 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0321 : state2922_0321.Tested ledger2922 ranks2922 :=
  saved2922_0321.completes state2922_0321 (by decide +kernel)

def state2922_0322 : PriceSearch.SearchPosition := ⟨7,10,[(5,0,1)],[0,1,2,3,4,6,7],200835072⟩

private def saved2922_0322 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0310 verified2922_0310 (
    PriceSearch.Saved.empty ledger2922 ranks2922)

theorem verified2922_0322 : state2922_0322.Tested ledger2922 ranks2922 :=
  saved2922_0322.completes state2922_0322 (by decide +kernel)

def state2922_0323 : PriceSearch.SearchPosition := ⟨7,11,[(5,10,4)],[0,1,2,3,4,6,7],128827392⟩

theorem verified2922_0323 : state2922_0323.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0324 : PriceSearch.SearchPosition := ⟨7,10,[(5,3,4)],[0,1,2,3,4,6,7],127352832⟩

theorem verified2922_0324 : state2922_0324.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0325 : PriceSearch.SearchPosition := ⟨7,10,[(5,6,4)],[0,1,2,3,4,6,7],122683392⟩

theorem verified2922_0325 : state2922_0325.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0326 : PriceSearch.SearchPosition := ⟨7,10,[(5,7,4)],[0,1,2,3,4,6,7],122683392⟩

theorem verified2922_0326 : state2922_0326.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0327 : PriceSearch.SearchPosition := ⟨7,10,[(5,8,4)],[0,1,2,3,4,6,7],122683392⟩

theorem verified2922_0327 : state2922_0327.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0328 : PriceSearch.SearchPosition := ⟨7,10,[(5,9,4)],[0,1,2,3,4,6,7],122683392⟩

theorem verified2922_0328 : state2922_0328.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0329 : PriceSearch.SearchPosition := ⟨7,10,[(5,2,4)],[0,1,2,3,4,6,7],127352832⟩

theorem verified2922_0329 : state2922_0329.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0330 : PriceSearch.SearchPosition := ⟨7,10,[(5,1,5)],[0,1,2,3,4,6,7],128581632⟩

theorem verified2922_0330 : state2922_0330.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0331 : PriceSearch.SearchPosition := ⟨7,11,[(5,10,5)],[0,1,2,3,4,6,7],132268032⟩

theorem verified2922_0331 : state2922_0331.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0332 : PriceSearch.SearchPosition := ⟨7,10,[(5,3,5)],[0,1,2,3,4,6,7],130793472⟩

theorem verified2922_0332 : state2922_0332.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0333 : PriceSearch.SearchPosition := ⟨7,10,[(5,2,5)],[0,1,2,3,4,6,7],130793472⟩

theorem verified2922_0333 : state2922_0333.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0334 : PriceSearch.SearchPosition := ⟨7,10,[(5,6,5)],[0,1,2,3,4,6,7],126124032⟩

theorem verified2922_0334 : state2922_0334.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0335 : PriceSearch.SearchPosition := ⟨7,10,[(5,7,5)],[0,1,2,3,4,6,7],126124032⟩

theorem verified2922_0335 : state2922_0335.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0336 : PriceSearch.SearchPosition := ⟨7,10,[(5,8,5)],[0,1,2,3,4,6,7],126124032⟩

theorem verified2922_0336 : state2922_0336.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0337 : PriceSearch.SearchPosition := ⟨7,10,[(5,9,5)],[0,1,2,3,4,6,7],126124032⟩

theorem verified2922_0337 : state2922_0337.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0338 : PriceSearch.SearchPosition := ⟨7,11,[(5,1,10)],[0,1,2,3,4,6,7],103514112⟩

theorem verified2922_0338 : state2922_0338.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0339 : PriceSearch.SearchPosition := ⟨7,10,[(5,1,2)],[0,1,2,3,4,6,7],101548032⟩

theorem verified2922_0339 : state2922_0339.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0340 : PriceSearch.SearchPosition := ⟨7,10,[(5,5,4)],[0,1,2,3,4,6,7],91717632⟩

theorem verified2922_0340 : state2922_0340.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0341 : PriceSearch.SearchPosition := ⟨7,10,[(5,1,3)],[0,1,2,3,4,6,7],101548032⟩

theorem verified2922_0341 : state2922_0341.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0342 : PriceSearch.SearchPosition := ⟨7,10,[(5,1,6)],[0,1,2,3,4,6,7],100073472⟩

theorem verified2922_0342 : state2922_0342.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0343 : PriceSearch.SearchPosition := ⟨7,10,[(5,1,7)],[0,1,2,3,4,6,7],100073472⟩

theorem verified2922_0343 : state2922_0343.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0344 : PriceSearch.SearchPosition := ⟨7,10,[(5,1,8)],[0,1,2,3,4,6,7],100073472⟩

theorem verified2922_0344 : state2922_0344.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0345 : PriceSearch.SearchPosition := ⟨7,10,[(5,1,9)],[0,1,2,3,4,6,7],100073472⟩

theorem verified2922_0345 : state2922_0345.Tested ledger2922 ranks2922 :=
  by decide +kernel

def state2922_0346 : PriceSearch.SearchPosition := ledger2922.rootPosition

private def saved2922_0346 : PriceSearch.Saved ledger2922 ranks2922 :=
  PriceSearch.Saved.insert state2922_0312 verified2922_0312 (
    PriceSearch.Saved.insert state2922_0313 verified2922_0313 (
    PriceSearch.Saved.insert state2922_0314 verified2922_0314 (
    PriceSearch.Saved.insert state2922_0315 verified2922_0315 (
    PriceSearch.Saved.insert state2922_0316 verified2922_0316 (
    PriceSearch.Saved.insert state2922_0317 verified2922_0317 (
    PriceSearch.Saved.insert state2922_0318 verified2922_0318 (
    PriceSearch.Saved.insert state2922_0319 verified2922_0319 (
    PriceSearch.Saved.insert state2922_0320 verified2922_0320 (
    PriceSearch.Saved.insert state2922_0321 verified2922_0321 (
    PriceSearch.Saved.insert state2922_0322 verified2922_0322 (
    PriceSearch.Saved.insert state2922_0323 verified2922_0323 (
    PriceSearch.Saved.insert state2922_0324 verified2922_0324 (
    PriceSearch.Saved.insert state2922_0325 verified2922_0325 (
    PriceSearch.Saved.insert state2922_0326 verified2922_0326 (
    PriceSearch.Saved.insert state2922_0327 verified2922_0327 (
    PriceSearch.Saved.insert state2922_0328 verified2922_0328 (
    PriceSearch.Saved.insert state2922_0329 verified2922_0329 (
    PriceSearch.Saved.insert state2922_0330 verified2922_0330 (
    PriceSearch.Saved.insert state2922_0331 verified2922_0331 (
    PriceSearch.Saved.insert state2922_0332 verified2922_0332 (
    PriceSearch.Saved.insert state2922_0333 verified2922_0333 (
    PriceSearch.Saved.insert state2922_0334 verified2922_0334 (
    PriceSearch.Saved.insert state2922_0335 verified2922_0335 (
    PriceSearch.Saved.insert state2922_0336 verified2922_0336 (
    PriceSearch.Saved.insert state2922_0337 verified2922_0337 (
    PriceSearch.Saved.insert state2922_0338 verified2922_0338 (
    PriceSearch.Saved.insert state2922_0339 verified2922_0339 (
    PriceSearch.Saved.insert state2922_0340 verified2922_0340 (
    PriceSearch.Saved.insert state2922_0341 verified2922_0341 (
    PriceSearch.Saved.insert state2922_0342 verified2922_0342 (
    PriceSearch.Saved.insert state2922_0343 verified2922_0343 (
    PriceSearch.Saved.insert state2922_0344 verified2922_0344 (
    PriceSearch.Saved.insert state2922_0345 verified2922_0345 (
    PriceSearch.Saved.empty ledger2922 ranks2922))))))))))))))))))))))))))))))))))

theorem verified2922_0346 : state2922_0346.Tested ledger2922 ranks2922 :=
  saved2922_0346.completes state2922_0346 (by decide +kernel)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_2922 : ledger2922.sortedSlot ranks2922 0=true :=
  by decide +kernel

private theorem ordered_1_2922 : ledger2922.sortedSlot ranks2922 1=true :=
  by decide +kernel

private theorem ordered_2_2922 : ledger2922.sortedSlot ranks2922 2=true :=
  by decide +kernel

private theorem ordered_3_2922 : ledger2922.sortedSlot ranks2922 3=true :=
  by decide +kernel

private theorem ordered_4_2922 : ledger2922.sortedSlot ranks2922 4=true :=
  by decide +kernel

private theorem ordered_5_2922 : ledger2922.sortedSlot ranks2922 5=true :=
  by decide +kernel

private theorem ordered_6_2922 : ledger2922.sortedSlot ranks2922 6=true :=
  by decide +kernel

private theorem ordered_7_2922 : ledger2922.sortedSlot ranks2922 7=true :=
  by decide +kernel

private theorem names_0_2922 : ledger2922.coveredSlot ranks2922 0=true :=
  by decide +kernel

private theorem names_1_2922 : ledger2922.coveredSlot ranks2922 1=true :=
  by decide +kernel

private theorem names_2_2922 : ledger2922.coveredSlot ranks2922 2=true :=
  by decide +kernel

private theorem names_3_2922 : ledger2922.coveredSlot ranks2922 3=true :=
  by decide +kernel

private theorem names_4_2922 : ledger2922.coveredSlot ranks2922 4=true :=
  by decide +kernel

private theorem names_5_2922 : ledger2922.coveredSlot ranks2922 5=true :=
  by decide +kernel

private theorem names_6_2922 : ledger2922.coveredSlot ranks2922 6=true :=
  by decide +kernel

private theorem names_7_2922 : ledger2922.coveredSlot ranks2922 7=true :=
  by decide +kernel

private theorem checkedSlots2922 : ledger2922.slotChecks ranks2922=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger2922.sortedSlot ranks2922 u && ledger2922.coveredSlot ranks2922 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_2922,names_0_2922⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_2922,names_1_2922⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_2922,names_2_2922⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_2922,names_3_2922⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_2922,names_4_2922⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_2922,names_5_2922⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_2922,names_6_2922⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_2922,names_7_2922⟩)

private theorem pair0_1_2922 : ledger2922.rawTestPair ranks2922 0 1=true :=
  by decide +kernel

private theorem pair0_2_2922 : ledger2922.rawTestPair ranks2922 0 2=true :=
  by decide +kernel

private theorem pair0_3_2922 : ledger2922.rawTestPair ranks2922 0 3=true :=
  by decide +kernel

private theorem pair0_4_2922 : ledger2922.rawTestPair ranks2922 0 4=true :=
  by decide +kernel

private theorem pair0_5_2922 : ledger2922.rawTestPair ranks2922 0 5=true :=
  by decide +kernel

private theorem pair0_6_2922 : ledger2922.rawTestPair ranks2922 0 6=true :=
  by decide +kernel

private theorem pair0_7_2922 : ledger2922.rawTestPair ranks2922 0 7=true :=
  by decide +kernel

private theorem pairs0_2922 : (List.finRange 8).all (ledger2922.rawTestPair ranks2922 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger2922.rawTestPair ranks2922 0)
    (by decide +kernel) pair0_1_2922 pair0_2_2922 pair0_3_2922 pair0_4_2922 pair0_5_2922 pair0_6_2922 pair0_7_2922

private theorem pairs1_2922 : (List.finRange 8).all (ledger2922.rawTestPair ranks2922 1)=true :=
  by decide +kernel

private theorem pairs2_2922 : (List.finRange 8).all (ledger2922.rawTestPair ranks2922 2)=true :=
  by decide +kernel

private theorem pairs3_2922 : (List.finRange 8).all (ledger2922.rawTestPair ranks2922 3)=true :=
  by decide +kernel

private theorem pairs4_2922 : (List.finRange 8).all (ledger2922.rawTestPair ranks2922 4)=true :=
  by decide +kernel

private theorem pairs5_2922 : (List.finRange 8).all (ledger2922.rawTestPair ranks2922 5)=true :=
  by decide +kernel

private theorem pairs6_2922 : (List.finRange 8).all (ledger2922.rawTestPair ranks2922 6)=true :=
  by decide +kernel

private theorem pairs7_2922 : (List.finRange 8).all (ledger2922.rawTestPair ranks2922 7)=true :=
  by decide +kernel

private theorem tail_0_2922 : ledger2922.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_2922 : ledger2922.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_2922 : ledger2922.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_2922 : ledger2922.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_2922 : ledger2922.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_2922 : ledger2922.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_2922 : ledger2922.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_2922 : ledger2922.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_2922 : ledger2922.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_2922 : ledger2922.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_2922 : ledger2922.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_2922 : ledger2922.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_2922 : ledger2922.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_2922 : ledger2922.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_2922 : ledger2922.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_2922 : ledger2922.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader2922 : ledger2922.searchHeader ranks2922=true :=
  ledger2922.header_of_parts ranks2922 checkedSlots2922
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger2922.rawTestPair ranks2922 u)) pairs0_2922 pairs1_2922 pairs2_2922 pairs3_2922 pairs4_2922 pairs5_2922 pairs6_2922 pairs7_2922)
    (PriceSearch.PriceLedger.sixteen (p:=ledger2922.tailWindow) tail_0_2922 tail_1_2922 tail_2_2922 tail_3_2922 tail_4_2922 tail_5_2922 tail_6_2922 tail_7_2922 tail_8_2922 tail_9_2922 tail_10_2922 tail_11_2922 tail_12_2922 tail_13_2922 tail_14_2922 tail_15_2922)

theorem covered2922 : ledger2922.Certificate :=
  ledger2922.certificate_search ranks2922 checkedHeader2922 Subtrees.verified2922_0346

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_3028 : ledger3028.sortedSlot ranks3028 0=true :=
  by decide +kernel

private theorem ordered_1_3028 : ledger3028.sortedSlot ranks3028 1=true :=
  by decide +kernel

private theorem ordered_2_3028 : ledger3028.sortedSlot ranks3028 2=true :=
  by decide +kernel

private theorem ordered_3_3028 : ledger3028.sortedSlot ranks3028 3=true :=
  by decide +kernel

private theorem ordered_4_3028 : ledger3028.sortedSlot ranks3028 4=true :=
  by decide +kernel

private theorem ordered_5_3028 : ledger3028.sortedSlot ranks3028 5=true :=
  by decide +kernel

private theorem ordered_6_3028 : ledger3028.sortedSlot ranks3028 6=true :=
  by decide +kernel

private theorem ordered_7_3028 : ledger3028.sortedSlot ranks3028 7=true :=
  by decide +kernel

private theorem names_0_3028 : ledger3028.coveredSlot ranks3028 0=true :=
  by decide +kernel

private theorem names_1_3028 : ledger3028.coveredSlot ranks3028 1=true :=
  by decide +kernel

private theorem names_2_3028 : ledger3028.coveredSlot ranks3028 2=true :=
  by decide +kernel

private theorem names_3_3028 : ledger3028.coveredSlot ranks3028 3=true :=
  by decide +kernel

private theorem names_4_3028 : ledger3028.coveredSlot ranks3028 4=true :=
  by decide +kernel

private theorem names_5_3028 : ledger3028.coveredSlot ranks3028 5=true :=
  by decide +kernel

private theorem names_6_3028 : ledger3028.coveredSlot ranks3028 6=true :=
  by decide +kernel

private theorem names_7_3028 : ledger3028.coveredSlot ranks3028 7=true :=
  by decide +kernel

private theorem checkedSlots3028 : ledger3028.slotChecks ranks3028=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3028.sortedSlot ranks3028 u && ledger3028.coveredSlot ranks3028 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3028,names_0_3028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3028,names_1_3028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3028,names_2_3028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3028,names_3_3028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3028,names_4_3028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3028,names_5_3028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3028,names_6_3028⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3028,names_7_3028⟩)

private theorem pair0_1_3028 : ledger3028.rawTestPair ranks3028 0 1=true :=
  by decide +kernel

private theorem pair0_2_3028 : ledger3028.rawTestPair ranks3028 0 2=true :=
  by decide +kernel

private theorem pair0_3_3028 : ledger3028.rawTestPair ranks3028 0 3=true :=
  by decide +kernel

private theorem pair0_4_3028 : ledger3028.rawTestPair ranks3028 0 4=true :=
  by decide +kernel

private theorem pair0_5_3028 : ledger3028.rawTestPair ranks3028 0 5=true :=
  by decide +kernel

private theorem pair0_6_3028 : ledger3028.rawTestPair ranks3028 0 6=true :=
  by decide +kernel

private theorem pair0_7_3028 : ledger3028.rawTestPair ranks3028 0 7=true :=
  by decide +kernel

private theorem pairs0_3028 : (List.finRange 8).all (ledger3028.rawTestPair ranks3028 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger3028.rawTestPair ranks3028 0)
    (by decide +kernel) pair0_1_3028 pair0_2_3028 pair0_3_3028 pair0_4_3028 pair0_5_3028 pair0_6_3028 pair0_7_3028

private theorem pairs1_3028 : (List.finRange 8).all (ledger3028.rawTestPair ranks3028 1)=true :=
  by decide +kernel

private theorem pairs2_3028 : (List.finRange 8).all (ledger3028.rawTestPair ranks3028 2)=true :=
  by decide +kernel

private theorem pairs3_3028 : (List.finRange 8).all (ledger3028.rawTestPair ranks3028 3)=true :=
  by decide +kernel

private theorem pairs4_3028 : (List.finRange 8).all (ledger3028.rawTestPair ranks3028 4)=true :=
  by decide +kernel

private theorem pairs5_3028 : (List.finRange 8).all (ledger3028.rawTestPair ranks3028 5)=true :=
  by decide +kernel

private theorem pairs6_3028 : (List.finRange 8).all (ledger3028.rawTestPair ranks3028 6)=true :=
  by decide +kernel

private theorem pairs7_3028 : (List.finRange 8).all (ledger3028.rawTestPair ranks3028 7)=true :=
  by decide +kernel

private theorem tail_0_3028 : ledger3028.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_3028 : ledger3028.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_3028 : ledger3028.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_3028 : ledger3028.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_3028 : ledger3028.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_3028 : ledger3028.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_3028 : ledger3028.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_3028 : ledger3028.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_3028 : ledger3028.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_3028 : ledger3028.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_3028 : ledger3028.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_3028 : ledger3028.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_3028 : ledger3028.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_3028 : ledger3028.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_3028 : ledger3028.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_3028 : ledger3028.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader3028 : ledger3028.searchHeader ranks3028=true :=
  ledger3028.header_of_parts ranks3028 checkedSlots3028
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger3028.rawTestPair ranks3028 u)) pairs0_3028 pairs1_3028 pairs2_3028 pairs3_3028 pairs4_3028 pairs5_3028 pairs6_3028 pairs7_3028)
    (PriceSearch.PriceLedger.sixteen (p:=ledger3028.tailWindow) tail_0_3028 tail_1_3028 tail_2_3028 tail_3_3028 tail_4_3028 tail_5_3028 tail_6_3028 tail_7_3028 tail_8_3028 tail_9_3028 tail_10_3028 tail_11_3028 tail_12_3028 tail_13_3028 tail_14_3028 tail_15_3028)

theorem covered3028 : ledger3028.Certificate :=
  ledger3028.certificate_search ranks3028 checkedHeader3028 (by decide +kernel)

private theorem ordered_0_3014 : ledger3014.sortedSlot ranks3014 0=true :=
  by decide +kernel

private theorem ordered_1_3014 : ledger3014.sortedSlot ranks3014 1=true :=
  by decide +kernel

private theorem ordered_2_3014 : ledger3014.sortedSlot ranks3014 2=true :=
  by decide +kernel

private theorem ordered_3_3014 : ledger3014.sortedSlot ranks3014 3=true :=
  by decide +kernel

private theorem ordered_4_3014 : ledger3014.sortedSlot ranks3014 4=true :=
  by decide +kernel

private theorem ordered_5_3014 : ledger3014.sortedSlot ranks3014 5=true :=
  by decide +kernel

private theorem ordered_6_3014 : ledger3014.sortedSlot ranks3014 6=true :=
  by decide +kernel

private theorem ordered_7_3014 : ledger3014.sortedSlot ranks3014 7=true :=
  by decide +kernel

private theorem names_0_3014 : ledger3014.coveredSlot ranks3014 0=true :=
  by decide +kernel

private theorem names_1_3014 : ledger3014.coveredSlot ranks3014 1=true :=
  by decide +kernel

private theorem names_2_3014 : ledger3014.coveredSlot ranks3014 2=true :=
  by decide +kernel

private theorem names_3_3014 : ledger3014.coveredSlot ranks3014 3=true :=
  by decide +kernel

private theorem names_4_3014 : ledger3014.coveredSlot ranks3014 4=true :=
  by decide +kernel

private theorem names_5_3014 : ledger3014.coveredSlot ranks3014 5=true :=
  by decide +kernel

private theorem names_6_3014 : ledger3014.coveredSlot ranks3014 6=true :=
  by decide +kernel

private theorem names_7_3014 : ledger3014.coveredSlot ranks3014 7=true :=
  by decide +kernel

private theorem checkedSlots3014 : ledger3014.slotChecks ranks3014=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3014.sortedSlot ranks3014 u && ledger3014.coveredSlot ranks3014 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3014,names_0_3014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3014,names_1_3014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3014,names_2_3014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3014,names_3_3014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3014,names_4_3014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3014,names_5_3014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3014,names_6_3014⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3014,names_7_3014⟩)

private theorem pair0_1_3014 : ledger3014.rawTestPair ranks3014 0 1=true :=
  by decide +kernel

private theorem pair0_2_3014 : ledger3014.rawTestPair ranks3014 0 2=true :=
  by decide +kernel

private theorem pair0_3_3014 : ledger3014.rawTestPair ranks3014 0 3=true :=
  by decide +kernel

private theorem pair0_4_3014 : ledger3014.rawTestPair ranks3014 0 4=true :=
  by decide +kernel

private theorem pair0_5_3014 : ledger3014.rawTestPair ranks3014 0 5=true :=
  by decide +kernel

private theorem pair0_6_3014 : ledger3014.rawTestPair ranks3014 0 6=true :=
  by decide +kernel

private theorem pair0_7_3014 : ledger3014.rawTestPair ranks3014 0 7=true :=
  by decide +kernel

private theorem pairs0_3014 : (List.finRange 8).all (ledger3014.rawTestPair ranks3014 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger3014.rawTestPair ranks3014 0)
    (by decide +kernel) pair0_1_3014 pair0_2_3014 pair0_3_3014 pair0_4_3014 pair0_5_3014 pair0_6_3014 pair0_7_3014

private theorem pairs1_3014 : (List.finRange 8).all (ledger3014.rawTestPair ranks3014 1)=true :=
  by decide +kernel

private theorem pairs2_3014 : (List.finRange 8).all (ledger3014.rawTestPair ranks3014 2)=true :=
  by decide +kernel

private theorem pairs3_3014 : (List.finRange 8).all (ledger3014.rawTestPair ranks3014 3)=true :=
  by decide +kernel

private theorem pairs4_3014 : (List.finRange 8).all (ledger3014.rawTestPair ranks3014 4)=true :=
  by decide +kernel

private theorem pairs5_3014 : (List.finRange 8).all (ledger3014.rawTestPair ranks3014 5)=true :=
  by decide +kernel

private theorem pairs6_3014 : (List.finRange 8).all (ledger3014.rawTestPair ranks3014 6)=true :=
  by decide +kernel

private theorem pairs7_3014 : (List.finRange 8).all (ledger3014.rawTestPair ranks3014 7)=true :=
  by decide +kernel

private theorem tail_0_3014 : ledger3014.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_3014 : ledger3014.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_3014 : ledger3014.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_3014 : ledger3014.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_3014 : ledger3014.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_3014 : ledger3014.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_3014 : ledger3014.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_3014 : ledger3014.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_3014 : ledger3014.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_3014 : ledger3014.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_3014 : ledger3014.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_3014 : ledger3014.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_3014 : ledger3014.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_3014 : ledger3014.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_3014 : ledger3014.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_3014 : ledger3014.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader3014 : ledger3014.searchHeader ranks3014=true :=
  ledger3014.header_of_parts ranks3014 checkedSlots3014
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger3014.rawTestPair ranks3014 u)) pairs0_3014 pairs1_3014 pairs2_3014 pairs3_3014 pairs4_3014 pairs5_3014 pairs6_3014 pairs7_3014)
    (PriceSearch.PriceLedger.sixteen (p:=ledger3014.tailWindow) tail_0_3014 tail_1_3014 tail_2_3014 tail_3_3014 tail_4_3014 tail_5_3014 tail_6_3014 tail_7_3014 tail_8_3014 tail_9_3014 tail_10_3014 tail_11_3014 tail_12_3014 tail_13_3014 tail_14_3014 tail_15_3014)

theorem covered3014 : ledger3014.Certificate :=
  ledger3014.certificate_search ranks3014 checkedHeader3014 (by decide +kernel)

private theorem ordered_0_3013 : ledger3013.sortedSlot ranks3013 0=true :=
  by decide +kernel

private theorem ordered_1_3013 : ledger3013.sortedSlot ranks3013 1=true :=
  by decide +kernel

private theorem ordered_2_3013 : ledger3013.sortedSlot ranks3013 2=true :=
  by decide +kernel

private theorem ordered_3_3013 : ledger3013.sortedSlot ranks3013 3=true :=
  by decide +kernel

private theorem ordered_4_3013 : ledger3013.sortedSlot ranks3013 4=true :=
  by decide +kernel

private theorem ordered_5_3013 : ledger3013.sortedSlot ranks3013 5=true :=
  by decide +kernel

private theorem ordered_6_3013 : ledger3013.sortedSlot ranks3013 6=true :=
  by decide +kernel

private theorem ordered_7_3013 : ledger3013.sortedSlot ranks3013 7=true :=
  by decide +kernel

private theorem names_0_3013 : ledger3013.coveredSlot ranks3013 0=true :=
  by decide +kernel

private theorem names_1_3013 : ledger3013.coveredSlot ranks3013 1=true :=
  by decide +kernel

private theorem names_2_3013 : ledger3013.coveredSlot ranks3013 2=true :=
  by decide +kernel

private theorem names_3_3013 : ledger3013.coveredSlot ranks3013 3=true :=
  by decide +kernel

private theorem names_4_3013 : ledger3013.coveredSlot ranks3013 4=true :=
  by decide +kernel

private theorem names_5_3013 : ledger3013.coveredSlot ranks3013 5=true :=
  by decide +kernel

private theorem names_6_3013 : ledger3013.coveredSlot ranks3013 6=true :=
  by decide +kernel

private theorem names_7_3013 : ledger3013.coveredSlot ranks3013 7=true :=
  by decide +kernel

private theorem checkedSlots3013 : ledger3013.slotChecks ranks3013=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3013.sortedSlot ranks3013 u && ledger3013.coveredSlot ranks3013 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3013,names_0_3013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3013,names_1_3013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3013,names_2_3013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3013,names_3_3013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3013,names_4_3013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3013,names_5_3013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3013,names_6_3013⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3013,names_7_3013⟩)

private theorem pair0_1_3013 : ledger3013.rawTestPair ranks3013 0 1=true :=
  by decide +kernel

private theorem pair0_2_3013 : ledger3013.rawTestPair ranks3013 0 2=true :=
  by decide +kernel

private theorem pair0_3_3013 : ledger3013.rawTestPair ranks3013 0 3=true :=
  by decide +kernel

private theorem pair0_4_3013 : ledger3013.rawTestPair ranks3013 0 4=true :=
  by decide +kernel

private theorem pair0_5_3013 : ledger3013.rawTestPair ranks3013 0 5=true :=
  by decide +kernel

private theorem pair0_6_3013 : ledger3013.rawTestPair ranks3013 0 6=true :=
  by decide +kernel

private theorem pair0_7_3013 : ledger3013.rawTestPair ranks3013 0 7=true :=
  by decide +kernel

private theorem pairs0_3013 : (List.finRange 8).all (ledger3013.rawTestPair ranks3013 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger3013.rawTestPair ranks3013 0)
    (by decide +kernel) pair0_1_3013 pair0_2_3013 pair0_3_3013 pair0_4_3013 pair0_5_3013 pair0_6_3013 pair0_7_3013

private theorem pairs1_3013 : (List.finRange 8).all (ledger3013.rawTestPair ranks3013 1)=true :=
  by decide +kernel

private theorem pairs2_3013 : (List.finRange 8).all (ledger3013.rawTestPair ranks3013 2)=true :=
  by decide +kernel

private theorem pairs3_3013 : (List.finRange 8).all (ledger3013.rawTestPair ranks3013 3)=true :=
  by decide +kernel

private theorem pairs4_3013 : (List.finRange 8).all (ledger3013.rawTestPair ranks3013 4)=true :=
  by decide +kernel

private theorem pairs5_3013 : (List.finRange 8).all (ledger3013.rawTestPair ranks3013 5)=true :=
  by decide +kernel

private theorem pairs6_3013 : (List.finRange 8).all (ledger3013.rawTestPair ranks3013 6)=true :=
  by decide +kernel

private theorem pairs7_3013 : (List.finRange 8).all (ledger3013.rawTestPair ranks3013 7)=true :=
  by decide +kernel

private theorem tail_0_3013 : ledger3013.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_3013 : ledger3013.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_3013 : ledger3013.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_3013 : ledger3013.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_3013 : ledger3013.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_3013 : ledger3013.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_3013 : ledger3013.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_3013 : ledger3013.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_3013 : ledger3013.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_3013 : ledger3013.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_3013 : ledger3013.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_3013 : ledger3013.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_3013 : ledger3013.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_3013 : ledger3013.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_3013 : ledger3013.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_3013 : ledger3013.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader3013 : ledger3013.searchHeader ranks3013=true :=
  ledger3013.header_of_parts ranks3013 checkedSlots3013
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger3013.rawTestPair ranks3013 u)) pairs0_3013 pairs1_3013 pairs2_3013 pairs3_3013 pairs4_3013 pairs5_3013 pairs6_3013 pairs7_3013)
    (PriceSearch.PriceLedger.sixteen (p:=ledger3013.tailWindow) tail_0_3013 tail_1_3013 tail_2_3013 tail_3_3013 tail_4_3013 tail_5_3013 tail_6_3013 tail_7_3013 tail_8_3013 tail_9_3013 tail_10_3013 tail_11_3013 tail_12_3013 tail_13_3013 tail_14_3013 tail_15_3013)

private def state3013_0000 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(2,1,2)],[0,1,4,5,6,7],487391232⟩

private theorem verified3013_0000 : state3013_0000.Tested ledger3013 ranks3013 :=
  by decide +kernel

private def state3013_0001 : PriceSearch.SearchPosition := ledger3013.rootPosition

private def saved3013_0001 : PriceSearch.Saved ledger3013 ranks3013 :=
  PriceSearch.Saved.insert state3013_0000 verified3013_0000 (
    PriceSearch.Saved.empty ledger3013 ranks3013)

private theorem verified3013_0001 : state3013_0001.Tested ledger3013 ranks3013 :=
  saved3013_0001.completes state3013_0001 (by decide +kernel)

theorem covered3013 : ledger3013.Certificate :=
  ledger3013.certificate_search ranks3013 checkedHeader3013 verified3013_0001

private theorem ordered_0_3661 : ledger3661.sortedSlot ranks3661 0=true :=
  by decide +kernel

private theorem ordered_1_3661 : ledger3661.sortedSlot ranks3661 1=true :=
  by decide +kernel

private theorem ordered_2_3661 : ledger3661.sortedSlot ranks3661 2=true :=
  by decide +kernel

private theorem ordered_3_3661 : ledger3661.sortedSlot ranks3661 3=true :=
  by decide +kernel

private theorem ordered_4_3661 : ledger3661.sortedSlot ranks3661 4=true :=
  by decide +kernel

private theorem ordered_5_3661 : ledger3661.sortedSlot ranks3661 5=true :=
  by decide +kernel

private theorem ordered_6_3661 : ledger3661.sortedSlot ranks3661 6=true :=
  by decide +kernel

private theorem ordered_7_3661 : ledger3661.sortedSlot ranks3661 7=true :=
  by decide +kernel

private theorem names_0_3661 : ledger3661.coveredSlot ranks3661 0=true :=
  by decide +kernel

private theorem names_1_3661 : ledger3661.coveredSlot ranks3661 1=true :=
  by decide +kernel

private theorem names_2_3661 : ledger3661.coveredSlot ranks3661 2=true :=
  by decide +kernel

private theorem names_3_3661 : ledger3661.coveredSlot ranks3661 3=true :=
  by decide +kernel

private theorem names_4_3661 : ledger3661.coveredSlot ranks3661 4=true :=
  by decide +kernel

private theorem names_5_3661 : ledger3661.coveredSlot ranks3661 5=true :=
  by decide +kernel

private theorem names_6_3661 : ledger3661.coveredSlot ranks3661 6=true :=
  by decide +kernel

private theorem names_7_3661 : ledger3661.coveredSlot ranks3661 7=true :=
  by decide +kernel

private theorem checkedSlots3661 : ledger3661.slotChecks ranks3661=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger3661.sortedSlot ranks3661 u && ledger3661.coveredSlot ranks3661 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_3661,names_0_3661⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_3661,names_1_3661⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_3661,names_2_3661⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_3661,names_3_3661⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_3661,names_4_3661⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_3661,names_5_3661⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_3661,names_6_3661⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_3661,names_7_3661⟩)

private theorem pair0_1_3661 : ledger3661.rawTestPair ranks3661 0 1=true :=
  by decide +kernel

private theorem pair0_2_3661 : ledger3661.rawTestPair ranks3661 0 2=true :=
  by decide +kernel

private theorem pair0_3_3661 : ledger3661.rawTestPair ranks3661 0 3=true :=
  by decide +kernel

private theorem pair0_4_3661 : ledger3661.rawTestPair ranks3661 0 4=true :=
  by decide +kernel

private theorem pair0_5_3661 : ledger3661.rawTestPair ranks3661 0 5=true :=
  by decide +kernel

private theorem pair0_6_3661 : ledger3661.rawTestPair ranks3661 0 6=true :=
  by decide +kernel

private theorem pair0_7_3661 : ledger3661.rawTestPair ranks3661 0 7=true :=
  by decide +kernel

private theorem pairs0_3661 : (List.finRange 8).all (ledger3661.rawTestPair ranks3661 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger3661.rawTestPair ranks3661 0)
    (by decide +kernel) pair0_1_3661 pair0_2_3661 pair0_3_3661 pair0_4_3661 pair0_5_3661 pair0_6_3661 pair0_7_3661

private theorem pairs1_3661 : (List.finRange 8).all (ledger3661.rawTestPair ranks3661 1)=true :=
  by decide +kernel

private theorem pairs2_3661 : (List.finRange 8).all (ledger3661.rawTestPair ranks3661 2)=true :=
  by decide +kernel

private theorem pairs3_3661 : (List.finRange 8).all (ledger3661.rawTestPair ranks3661 3)=true :=
  by decide +kernel

private theorem pairs4_3661 : (List.finRange 8).all (ledger3661.rawTestPair ranks3661 4)=true :=
  by decide +kernel

private theorem pairs5_3661 : (List.finRange 8).all (ledger3661.rawTestPair ranks3661 5)=true :=
  by decide +kernel

private theorem pairs6_3661 : (List.finRange 8).all (ledger3661.rawTestPair ranks3661 6)=true :=
  by decide +kernel

private theorem pairs7_3661 : (List.finRange 8).all (ledger3661.rawTestPair ranks3661 7)=true :=
  by decide +kernel

private theorem tail_0_3661 : ledger3661.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_3661 : ledger3661.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_3661 : ledger3661.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_3661 : ledger3661.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_3661 : ledger3661.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_3661 : ledger3661.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_3661 : ledger3661.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_3661 : ledger3661.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_3661 : ledger3661.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_3661 : ledger3661.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_3661 : ledger3661.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_3661 : ledger3661.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_3661 : ledger3661.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_3661 : ledger3661.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_3661 : ledger3661.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_3661 : ledger3661.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader3661 : ledger3661.searchHeader ranks3661=true :=
  ledger3661.header_of_parts ranks3661 checkedSlots3661
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger3661.rawTestPair ranks3661 u)) pairs0_3661 pairs1_3661 pairs2_3661 pairs3_3661 pairs4_3661 pairs5_3661 pairs6_3661 pairs7_3661)
    (PriceSearch.PriceLedger.sixteen (p:=ledger3661.tailWindow) tail_0_3661 tail_1_3661 tail_2_3661 tail_3_3661 tail_4_3661 tail_5_3661 tail_6_3661 tail_7_3661 tail_8_3661 tail_9_3661 tail_10_3661 tail_11_3661 tail_12_3661 tail_13_3661 tail_14_3661 tail_15_3661)

private def state3661_0000 : PriceSearch.SearchPosition := ⟨5,9,[(3,0,1),(1,0,2),(4,1,3)],[0,2,5,6,7],727252992⟩

private theorem verified3661_0000 : state3661_0000.Tested ledger3661 ranks3661 :=
  by decide +kernel

private def state3661_0001 : PriceSearch.SearchPosition := ⟨6,9,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],497713152⟩

private def saved3661_0001 : PriceSearch.Saved ledger3661 ranks3661 :=
  PriceSearch.Saved.insert state3661_0000 verified3661_0000 (
    PriceSearch.Saved.empty ledger3661 ranks3661)

private theorem verified3661_0001 : state3661_0001.Tested ledger3661 ranks3661 :=
  saved3661_0001.completes state3661_0001 (by decide +kernel)

private def state3661_0002 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],451805184⟩

private theorem verified3661_0002 : state3661_0002.Tested ledger3661 ranks3661 :=
  by decide +kernel

private def state3661_0003 : PriceSearch.SearchPosition := ⟨7,9,[(3,0,1)],[0,1,2,4,5,6,7],261292032⟩

private def saved3661_0003 : PriceSearch.Saved ledger3661 ranks3661 :=
  PriceSearch.Saved.insert state3661_0001 verified3661_0001 (
    PriceSearch.Saved.insert state3661_0002 verified3661_0002 (
    PriceSearch.Saved.empty ledger3661 ranks3661))

private theorem verified3661_0003 : state3661_0003.Tested ledger3661 ranks3661 :=
  saved3661_0003.completes state3661_0003 (by decide +kernel)

private def state3661_0004 : PriceSearch.SearchPosition := ledger3661.rootPosition

private def saved3661_0004 : PriceSearch.Saved ledger3661 ranks3661 :=
  PriceSearch.Saved.insert state3661_0003 verified3661_0003 (
    PriceSearch.Saved.empty ledger3661 ranks3661)

private theorem verified3661_0004 : state3661_0004.Tested ledger3661 ranks3661 :=
  saved3661_0004.completes state3661_0004 (by decide +kernel)

theorem covered3661 : ledger3661.Certificate :=
  ledger3661.certificate_search ranks3661 checkedHeader3661 verified3661_0004

end Levine.BookPair.PriceChecks

namespace Levine.BookPair.PriceChecks

open PriceData

set_option maxHeartbeats 1000000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem ordered_0_8238 : ledger8238.sortedSlot ranks8238 0=true :=
  by decide +kernel

private theorem ordered_1_8238 : ledger8238.sortedSlot ranks8238 1=true :=
  by decide +kernel

private theorem ordered_2_8238 : ledger8238.sortedSlot ranks8238 2=true :=
  by decide +kernel

private theorem ordered_3_8238 : ledger8238.sortedSlot ranks8238 3=true :=
  by decide +kernel

private theorem ordered_4_8238 : ledger8238.sortedSlot ranks8238 4=true :=
  by decide +kernel

private theorem ordered_5_8238 : ledger8238.sortedSlot ranks8238 5=true :=
  by decide +kernel

private theorem ordered_6_8238 : ledger8238.sortedSlot ranks8238 6=true :=
  by decide +kernel

private theorem ordered_7_8238 : ledger8238.sortedSlot ranks8238 7=true :=
  by decide +kernel

private theorem names_0_8238 : ledger8238.coveredSlot ranks8238 0=true :=
  by decide +kernel

private theorem names_1_8238 : ledger8238.coveredSlot ranks8238 1=true :=
  by decide +kernel

private theorem names_2_8238 : ledger8238.coveredSlot ranks8238 2=true :=
  by decide +kernel

private theorem names_3_8238 : ledger8238.coveredSlot ranks8238 3=true :=
  by decide +kernel

private theorem names_4_8238 : ledger8238.coveredSlot ranks8238 4=true :=
  by decide +kernel

private theorem names_5_8238 : ledger8238.coveredSlot ranks8238 5=true :=
  by decide +kernel

private theorem names_6_8238 : ledger8238.coveredSlot ranks8238 6=true :=
  by decide +kernel

private theorem names_7_8238 : ledger8238.coveredSlot ranks8238 7=true :=
  by decide +kernel

private theorem checkedSlots8238 : ledger8238.slotChecks ranks8238=true :=
  PriceSearch.PriceLedger.eight (p:=fun u => ledger8238.sortedSlot ranks8238 u && ledger8238.coveredSlot ranks8238 u)
    (Bool.and_eq_true_iff.mpr ⟨ordered_0_8238,names_0_8238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_1_8238,names_1_8238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_2_8238,names_2_8238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_3_8238,names_3_8238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_4_8238,names_4_8238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_5_8238,names_5_8238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_6_8238,names_6_8238⟩)
    (Bool.and_eq_true_iff.mpr ⟨ordered_7_8238,names_7_8238⟩)

private theorem pair0_1_8238 : ledger8238.rawTestPair ranks8238 0 1=true :=
  by decide +kernel

private theorem pair0_3_8238 : ledger8238.rawTestPair ranks8238 0 3=true :=
  by decide +kernel

private theorem pair0_4_8238 : ledger8238.rawTestPair ranks8238 0 4=true :=
  by decide +kernel

private theorem pair0_5_8238 : ledger8238.rawTestPair ranks8238 0 5=true :=
  by decide +kernel

private theorem pair0_6_8238 : ledger8238.rawTestPair ranks8238 0 6=true :=
  by decide +kernel

private theorem pair0_7_8238 : ledger8238.rawTestPair ranks8238 0 7=true :=
  by decide +kernel

private theorem pairs0_8238 : (List.finRange 8).all (ledger8238.rawTestPair ranks8238 0)=true :=
  PriceSearch.PriceLedger.eight (p:=ledger8238.rawTestPair ranks8238 0)
    (by decide +kernel) pair0_1_8238 (by decide +kernel) pair0_3_8238 pair0_4_8238 pair0_5_8238 pair0_6_8238 pair0_7_8238

private theorem pairs1_8238 : (List.finRange 8).all (ledger8238.rawTestPair ranks8238 1)=true :=
  by decide +kernel

private theorem pairs2_8238 : (List.finRange 8).all (ledger8238.rawTestPair ranks8238 2)=true :=
  by decide +kernel

private theorem pairs3_8238 : (List.finRange 8).all (ledger8238.rawTestPair ranks8238 3)=true :=
  by decide +kernel

private theorem pairs4_8238 : (List.finRange 8).all (ledger8238.rawTestPair ranks8238 4)=true :=
  by decide +kernel

private theorem pairs5_8238 : (List.finRange 8).all (ledger8238.rawTestPair ranks8238 5)=true :=
  by decide +kernel

private theorem pairs6_8238 : (List.finRange 8).all (ledger8238.rawTestPair ranks8238 6)=true :=
  by decide +kernel

private theorem pairs7_8238 : (List.finRange 8).all (ledger8238.rawTestPair ranks8238 7)=true :=
  by decide +kernel

private theorem tail_0_8238 : ledger8238.tailWindow 0=true :=
  by decide +kernel

private theorem tail_1_8238 : ledger8238.tailWindow 1=true :=
  by decide +kernel

private theorem tail_2_8238 : ledger8238.tailWindow 2=true :=
  by decide +kernel

private theorem tail_3_8238 : ledger8238.tailWindow 3=true :=
  by decide +kernel

private theorem tail_4_8238 : ledger8238.tailWindow 4=true :=
  by decide +kernel

private theorem tail_5_8238 : ledger8238.tailWindow 5=true :=
  by decide +kernel

private theorem tail_6_8238 : ledger8238.tailWindow 6=true :=
  by decide +kernel

private theorem tail_7_8238 : ledger8238.tailWindow 7=true :=
  by decide +kernel

private theorem tail_8_8238 : ledger8238.tailWindow 8=true :=
  by decide +kernel

private theorem tail_9_8238 : ledger8238.tailWindow 9=true :=
  by decide +kernel

private theorem tail_10_8238 : ledger8238.tailWindow 10=true :=
  by decide +kernel

private theorem tail_11_8238 : ledger8238.tailWindow 11=true :=
  by decide +kernel

private theorem tail_12_8238 : ledger8238.tailWindow 12=true :=
  by decide +kernel

private theorem tail_13_8238 : ledger8238.tailWindow 13=true :=
  by decide +kernel

private theorem tail_14_8238 : ledger8238.tailWindow 14=true :=
  by decide +kernel

private theorem tail_15_8238 : ledger8238.tailWindow 15=true :=
  by decide +kernel

private theorem checkedHeader8238 : ledger8238.searchHeader ranks8238=true :=
  ledger8238.header_of_parts ranks8238 checkedSlots8238
    (PriceSearch.PriceLedger.eight (p:=fun u => (List.finRange 8).all (ledger8238.rawTestPair ranks8238 u)) pairs0_8238 pairs1_8238 pairs2_8238 pairs3_8238 pairs4_8238 pairs5_8238 pairs6_8238 pairs7_8238)
    (PriceSearch.PriceLedger.sixteen (p:=ledger8238.tailWindow) tail_0_8238 tail_1_8238 tail_2_8238 tail_3_8238 tail_4_8238 tail_5_8238 tail_6_8238 tail_7_8238 tail_8_8238 tail_9_8238 tail_10_8238 tail_11_8238 tail_12_8238 tail_13_8238 tail_14_8238 tail_15_8238)

private def state8238_0000 : PriceSearch.SearchPosition := ⟨5,9,[(4,1,4),(5,0,7),(6,1,6)],[0,1,2,3,7],705257472⟩

private theorem verified8238_0000 : state8238_0000.Tested ledger8238 ranks8238 :=
  by decide +kernel

private def state8238_0001 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(5,0,7)],[0,1,2,3,6,7],474120192⟩

private def saved8238_0001 : PriceSearch.Saved ledger8238 ranks8238 :=
  PriceSearch.Saved.insert state8238_0000 verified8238_0000 (
    PriceSearch.Saved.empty ledger8238 ranks8238)

private theorem verified8238_0001 : state8238_0001.Tested ledger8238 ranks8238 :=
  saved8238_0001.completes state8238_0001 (by decide +kernel)

private def state8238_0002 : PriceSearch.SearchPosition := ⟨6,10,[(4,1,4),(5,0,9)],[0,1,2,3,6,7],429355008⟩

private theorem verified8238_0002 : state8238_0002.Tested ledger8238 ranks8238 :=
  by decide +kernel

private def state8238_0003 : PriceSearch.SearchPosition := ⟨6,9,[(4,1,4),(5,0,5)],[0,1,2,3,6,7],425054208⟩

private theorem verified8238_0003 : state8238_0003.Tested ledger8238 ranks8238 :=
  by decide +kernel

private def state8238_0004 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,4)],[0,1,2,3,5,6,7],253919232⟩

private def saved8238_0004 : PriceSearch.Saved ledger8238 ranks8238 :=
  PriceSearch.Saved.insert state8238_0001 verified8238_0001 (
    PriceSearch.Saved.insert state8238_0002 verified8238_0002 (
    PriceSearch.Saved.insert state8238_0003 verified8238_0003 (
    PriceSearch.Saved.empty ledger8238 ranks8238)))

private theorem verified8238_0004 : state8238_0004.Tested ledger8238 ranks8238 :=
  saved8238_0004.completes state8238_0004 (by decide +kernel)

private def state8238_0005 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,6)],[0,1,2,3,5,6,7],214720512⟩

private theorem verified8238_0005 : state8238_0005.Tested ledger8238 ranks8238 :=
  by decide +kernel

private def state8238_0006 : PriceSearch.SearchPosition := ⟨7,10,[(4,1,9)],[0,1,2,3,5,6,7],211894272⟩

private theorem verified8238_0006 : state8238_0006.Tested ledger8238 ranks8238 :=
  by decide +kernel

private def state8238_0007 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,3)],[0,1,2,3,5,6,7],210259968⟩

private theorem verified8238_0007 : state8238_0007.Tested ledger8238 ranks8238 :=
  by decide +kernel

private def state8238_0008 : PriceSearch.SearchPosition := ⟨7,9,[(4,1,5)],[0,1,2,3,5,6,7],204152832⟩

private theorem verified8238_0008 : state8238_0008.Tested ledger8238 ranks8238 :=
  by decide +kernel

private def state8238_0009 : PriceSearch.SearchPosition := ledger8238.rootPosition

private def saved8238_0009 : PriceSearch.Saved ledger8238 ranks8238 :=
  PriceSearch.Saved.insert state8238_0004 verified8238_0004 (
    PriceSearch.Saved.insert state8238_0005 verified8238_0005 (
    PriceSearch.Saved.insert state8238_0006 verified8238_0006 (
    PriceSearch.Saved.insert state8238_0007 verified8238_0007 (
    PriceSearch.Saved.insert state8238_0008 verified8238_0008 (
    PriceSearch.Saved.empty ledger8238 ranks8238)))))

private theorem verified8238_0009 : state8238_0009.Tested ledger8238 ranks8238 :=
  saved8238_0009.completes state8238_0009 (by decide +kernel)

theorem covered8238 : ledger8238.Certificate :=
  ledger8238.certificate_search ranks8238 checkedHeader8238 verified8238_0009

end Levine.BookPair.PriceChecks
