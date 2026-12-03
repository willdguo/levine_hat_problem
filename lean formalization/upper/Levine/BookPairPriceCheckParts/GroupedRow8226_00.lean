import Levine.BookPairPriceData.Part073
import Levine.BookPairPriceProgramCuts
import Levine.BookPairPriceRankData.Part073

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_0000 : PriceSearch.SearchPosition := ⟨3,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,7),(1,0,4)],[0,3,7],1135890432⟩

theorem verified8226_0000 : state8226_0000.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0001 : PriceSearch.SearchPosition := ⟨3,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,7),(1,0,1)],[0,3,7],1088581632⟩

theorem verified8226_0001 : state8226_0001.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0002 : PriceSearch.SearchPosition := ⟨3,11,[(2,1,3),(4,1,5),(5,0,8),(6,1,7),(1,0,10)],[0,3,7],1089626112⟩

theorem verified8226_0002 : state8226_0002.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0003 : PriceSearch.SearchPosition := ⟨3,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,7),(1,0,3)],[0,3,7],1085693952⟩

theorem verified8226_0003 : state8226_0003.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0004 : PriceSearch.SearchPosition := ⟨3,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,7),(1,0,7)],[0,3,7],1085693952⟩

theorem verified8226_0004 : state8226_0004.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0005 : PriceSearch.SearchPosition := ⟨3,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,7),(1,0,2)],[0,3,7],1081024512⟩

theorem verified8226_0005 : state8226_0005.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0006 : PriceSearch.SearchPosition := ⟨3,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,7),(1,0,6)],[0,3,7],1081024512⟩

theorem verified8226_0006 : state8226_0006.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0007 : PriceSearch.SearchPosition := ⟨3,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,7),(1,0,9)],[0,3,7],1081393152⟩

theorem verified8226_0007 : state8226_0007.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0008 : PriceSearch.SearchPosition := ⟨3,11,[(2,1,3),(4,1,5),(5,0,8),(6,1,10),(1,0,4)],[0,3,7],1089533952⟩

theorem verified8226_0008 : state8226_0008.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0009 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,7)],[0,1,3,7],926441472⟩

private def saved8226_0009 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0000 verified8226_0000 (
    PriceSearch.Saved.insert state8226_0001 verified8226_0001 (
    PriceSearch.Saved.insert state8226_0002 verified8226_0002 (
    PriceSearch.Saved.insert state8226_0003 verified8226_0003 (
    PriceSearch.Saved.insert state8226_0004 verified8226_0004 (
    PriceSearch.Saved.insert state8226_0005 verified8226_0005 (
    PriceSearch.Saved.insert state8226_0006 verified8226_0006 (
    PriceSearch.Saved.insert state8226_0007 verified8226_0007 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))

theorem verified8226_0009 : state8226_0009.Tested ledger8226 ranks8226 :=
  saved8226_0009.completes state8226_0009 (by decide +kernel)

def state8226_0010 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,1,10)],[0,1,3,7],884754432⟩

private def saved8226_0010 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0008 verified8226_0008 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_0010 : state8226_0010.Tested ledger8226 ranks8226 :=
  saved8226_0010.completes state8226_0010 (by decide +kernel)

def state8226_0011 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,9)],[0,1,3,7],885399552⟩

theorem verified8226_0011 : state8226_0011.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0012 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,6)],[0,1,3,7],879931392⟩

theorem verified8226_0012 : state8226_0012.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0013 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,4)],[0,1,3,7],879931392⟩

theorem verified8226_0013 : state8226_0013.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0014 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,8)],[0,1,3,7],878333952⟩

theorem verified8226_0014 : state8226_0014.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0015 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,0)],[0,1,3,7],881590272⟩

theorem verified8226_0015 : state8226_0015.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0016 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,2)],[0,1,3,7],874770432⟩

theorem verified8226_0016 : state8226_0016.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0017 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,5)],[0,1,3,7],854740992⟩

theorem verified8226_0017 : state8226_0017.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0018 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,1,3)],[0,1,3,7],854740992⟩

theorem verified8226_0018 : state8226_0018.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0019 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,10,7)],[0,1,3,7],835602432⟩

theorem verified8226_0019 : state8226_0019.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0020 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,5,7)],[0,1,3,7],844541952⟩

theorem verified8226_0020 : state8226_0020.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0021 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,3,7)],[0,1,3,7],844541952⟩

theorem verified8226_0021 : state8226_0021.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0022 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,8,7)],[0,1,3,7],831393792⟩

theorem verified8226_0022 : state8226_0022.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0023 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,2,7)],[0,1,3,7],828383232⟩

theorem verified8226_0023 : state8226_0023.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0024 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,9,7)],[0,1,3,7],830349312⟩

theorem verified8226_0024 : state8226_0024.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0025 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,4,7)],[0,1,3,7],827092992⟩

theorem verified8226_0025 : state8226_0025.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0026 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,6,7)],[0,1,3,7],827092992⟩

theorem verified8226_0026 : state8226_0026.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0027 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,0,7)],[0,1,3,7],823283712⟩

theorem verified8226_0027 : state8226_0027.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0028 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,10,9)],[0,1,3,7],777265152⟩

theorem verified8226_0028 : state8226_0028.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0029 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,10,6)],[0,1,3,7],778349568⟩

theorem verified8226_0029 : state8226_0029.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0030 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,3,10)],[0,1,3,7],789577728⟩

theorem verified8226_0030 : state8226_0030.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0031 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,5,10)],[0,1,3,7],789577728⟩

theorem verified8226_0031 : state8226_0031.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0032 : PriceSearch.SearchPosition := ⟨4,12,[(2,1,3),(4,1,5),(5,0,8),(6,10,11)],[0,1,3,7],776220672⟩

theorem verified8226_0032 : state8226_0032.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0033 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,10,0)],[0,1,3,7],778524672⟩

theorem verified8226_0033 : state8226_0033.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0034 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,8,9)],[0,1,3,7],777203712⟩

theorem verified8226_0034 : state8226_0034.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0035 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,2,9)],[0,1,3,7],779968512⟩

theorem verified8226_0035 : state8226_0035.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0036 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,3,9)],[0,1,3,7],790106112⟩

theorem verified8226_0036 : state8226_0036.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0037 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,5,9)],[0,1,3,7],790106112⟩

theorem verified8226_0037 : state8226_0037.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0038 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,8,0)],[0,1,3,7],773947392⟩

theorem verified8226_0038 : state8226_0038.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0039 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,3,4)],[0,1,3,7],789301248⟩

theorem verified8226_0039 : state8226_0039.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0040 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,5,6)],[0,1,3,7],789301248⟩

theorem verified8226_0040 : state8226_0040.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0041 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,10,4)],[0,1,3,7],778349568⟩

theorem verified8226_0041 : state8226_0041.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0042 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,2,10)],[0,1,3,7],777725952⟩

theorem verified8226_0042 : state8226_0042.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0043 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,8,6)],[0,1,3,7],781381632⟩

theorem verified8226_0043 : state8226_0043.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0044 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,2,4)],[0,1,3,7],779108352⟩

theorem verified8226_0044 : state8226_0044.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0045 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,8,10)],[0,1,3,7],776282112⟩

theorem verified8226_0045 : state8226_0045.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0046 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,0,10)],[0,1,3,7],773916672⟩

theorem verified8226_0046 : state8226_0046.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0047 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,3,5)],[0,1,3,7],784760832⟩

theorem verified8226_0047 : state8226_0047.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0048 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,4,6)],[0,1,3,7],781498368⟩

theorem verified8226_0048 : state8226_0048.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0049 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,5,3)],[0,1,3,7],784760832⟩

theorem verified8226_0049 : state8226_0049.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0050 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,6,4)],[0,1,3,7],781498368⟩

theorem verified8226_0050 : state8226_0050.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0051 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,8,2)],[0,1,3,7],777510912⟩

theorem verified8226_0051 : state8226_0051.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0052 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,3,6)],[0,1,3,7],787611648⟩

theorem verified8226_0052 : state8226_0052.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0053 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,5,4)],[0,1,3,7],787611648⟩

theorem verified8226_0053 : state8226_0053.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0054 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,10,8)],[0,1,3,7],775707648⟩

theorem verified8226_0054 : state8226_0054.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0055 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,3,8)],[0,1,3,7],786935808⟩

theorem verified8226_0055 : state8226_0055.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0056 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,5,8)],[0,1,3,7],786935808⟩

theorem verified8226_0056 : state8226_0056.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0057 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,10,2)],[0,1,3,7],774494208⟩

theorem verified8226_0057 : state8226_0057.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0058 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,4,10)],[0,1,3,7],773701632⟩

theorem verified8226_0058 : state8226_0058.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0059 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,6,10)],[0,1,3,7],773701632⟩

theorem verified8226_0059 : state8226_0059.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0060 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,8),(6,9,10)],[0,1,3,7],775176192⟩

theorem verified8226_0060 : state8226_0060.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0061 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,3,2)],[0,1,3,7],783433728⟩

theorem verified8226_0061 : state8226_0061.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0062 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,5,2)],[0,1,3,7],783433728⟩

theorem verified8226_0062 : state8226_0062.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0063 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,3,0)],[0,1,3,7],786935808⟩

theorem verified8226_0063 : state8226_0063.Tested ledger8226 ranks8226 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_0064 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,5,0)],[0,1,3,7],786935808⟩

theorem verified8226_0064 : state8226_0064.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0065 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,2,8)],[0,1,3,7],780392448⟩

theorem verified8226_0065 : state8226_0065.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0066 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,0,8)],[0,1,3,7],769216512⟩

theorem verified8226_0066 : state8226_0066.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0067 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,8,4)],[0,1,3,7],781381632⟩

theorem verified8226_0067 : state8226_0067.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0068 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,2,6)],[0,1,3,7],779108352⟩

theorem verified8226_0068 : state8226_0068.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0069 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,9,8)],[0,1,3,7],772466688⟩

theorem verified8226_0069 : state8226_0069.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0070 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,0,4)],[0,1,3,7],770039808⟩

theorem verified8226_0070 : state8226_0070.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0071 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,0,6)],[0,1,3,7],770039808⟩

theorem verified8226_0071 : state8226_0071.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0072 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,2,0)],[0,1,3,7],774438912⟩

theorem verified8226_0072 : state8226_0072.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0073 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,4,9)],[0,1,3,7],775852032⟩

theorem verified8226_0073 : state8226_0073.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0074 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,6,9)],[0,1,3,7],775852032⟩

theorem verified8226_0074 : state8226_0074.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0075 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,9,4)],[0,1,3,7],777934848⟩

theorem verified8226_0075 : state8226_0075.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0076 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,9,6)],[0,1,3,7],777934848⟩

theorem verified8226_0076 : state8226_0076.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0077 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,4,8)],[0,1,3,7],776220672⟩

theorem verified8226_0077 : state8226_0077.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0078 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,6,8)],[0,1,3,7],776220672⟩

theorem verified8226_0078 : state8226_0078.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0079 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,4,0)],[0,1,3,7],769830912⟩

theorem verified8226_0079 : state8226_0079.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0080 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,6,0)],[0,1,3,7],769830912⟩

theorem verified8226_0080 : state8226_0080.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0081 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,8),(6,9,2)],[0,1,3,7],774770688⟩

theorem verified8226_0081 : state8226_0081.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0082 : PriceSearch.SearchPosition := ⟨3,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,4),(6,1,7)],[0,3,7],1106644992⟩

theorem verified8226_0082 : state8226_0082.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0083 : PriceSearch.SearchPosition := ⟨3,11,[(2,1,3),(4,1,5),(5,0,9),(1,0,4),(6,1,10)],[0,3,7],1063145472⟩

theorem verified8226_0083 : state8226_0083.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0084 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,4)],[0,3,6,7],902172672⟩

private def saved8226_0084 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0082 verified8226_0082 (
    PriceSearch.Saved.insert state8226_0083 verified8226_0083 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_0084 : state8226_0084.Tested ledger8226 ranks8226 :=
  saved8226_0084.completes state8226_0084 (by decide +kernel)

def state8226_0085 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,6)],[0,3,6,7],860393472⟩

theorem verified8226_0085 : state8226_0085.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0086 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,9),(1,0,10)],[0,3,6,7],858642432⟩

theorem verified8226_0086 : state8226_0086.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0087 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,1)],[0,3,6,7],853389312⟩

theorem verified8226_0087 : state8226_0087.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0088 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,3)],[0,3,6,7],855048192⟩

theorem verified8226_0088 : state8226_0088.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0089 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,7)],[0,3,6,7],852774912⟩

theorem verified8226_0089 : state8226_0089.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0090 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,5)],[0,3,6,7],850747392⟩

theorem verified8226_0090 : state8226_0090.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0091 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,8)],[0,3,6,7],842145792⟩

theorem verified8226_0091 : state8226_0091.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0092 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,9)],[0,3,6,7],845402112⟩

theorem verified8226_0092 : state8226_0092.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0093 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,0,2)],[0,3,6,7],847306752⟩

theorem verified8226_0093 : state8226_0093.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0094 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,9),(1,8,4)],[0,3,6,7],814989312⟩

theorem verified8226_0094 : state8226_0094.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0095 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,7)],[0,1,3,7],878856192⟩

theorem verified8226_0095 : state8226_0095.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0096 : PriceSearch.SearchPosition := ⟨4,12,[(2,1,3),(4,1,5),(5,0,10),(6,1,11)],[0,1,3,7],840118272⟩

theorem verified8226_0096 : state8226_0096.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0097 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,9)],[0,1,3,7],840671232⟩

theorem verified8226_0097 : state8226_0097.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0098 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,10)],[0,1,3,7],839165952⟩

theorem verified8226_0098 : state8226_0098.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0099 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,4)],[0,1,3,7],835172352⟩

theorem verified8226_0099 : state8226_0099.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0100 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,6)],[0,1,3,7],835172352⟩

theorem verified8226_0100 : state8226_0100.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0101 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,0)],[0,1,3,7],839688192⟩

theorem verified8226_0101 : state8226_0101.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0102 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,8)],[0,1,3,7],834650112⟩

theorem verified8226_0102 : state8226_0102.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0103 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,2)],[0,1,3,7],829621248⟩

theorem verified8226_0103 : state8226_0103.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0104 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,10),(6,1,3)],[0,1,3,7],812593152⟩

theorem verified8226_0104 : state8226_0104.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0105 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,2),(6,1,7)],[0,1,3,7],864264192⟩

theorem verified8226_0105 : state8226_0105.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0106 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,2),(6,1,10)],[0,1,3,7],822730752⟩

theorem verified8226_0106 : state8226_0106.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0107 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,2),(6,1,9)],[0,1,3,7],825126912⟩

theorem verified8226_0107 : state8226_0107.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0108 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,2),(6,1,0)],[0,1,3,7],820826112⟩

theorem verified8226_0108 : state8226_0108.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0109 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,2),(6,1,6)],[0,1,3,7],816709632⟩

theorem verified8226_0109 : state8226_0109.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0110 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,2),(6,1,8)],[0,1,3,7],817569792⟩

theorem verified8226_0110 : state8226_0110.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0111 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,4),(6,1,7)],[0,1,3,7],864264192⟩

theorem verified8226_0111 : state8226_0111.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0112 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,4),(6,1,10)],[0,1,3,7],825434112⟩

theorem verified8226_0112 : state8226_0112.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0113 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,4),(6,1,9)],[0,1,3,7],825434112⟩

theorem verified8226_0113 : state8226_0113.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0114 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,4),(6,1,0)],[0,1,3,7],822669312⟩

theorem verified8226_0114 : state8226_0114.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0115 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,4),(6,1,8)],[0,1,3,7],820088832⟩

theorem verified8226_0115 : state8226_0115.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0116 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,6),(6,1,7)],[0,1,3,7],864264192⟩

theorem verified8226_0116 : state8226_0116.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0117 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,6),(6,1,10)],[0,1,3,7],825434112⟩

theorem verified8226_0117 : state8226_0117.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0118 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,6),(6,1,9)],[0,1,3,7],825434112⟩

theorem verified8226_0118 : state8226_0118.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0119 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,6),(6,1,4)],[0,1,3,7],820211712⟩

theorem verified8226_0119 : state8226_0119.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0120 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,6),(6,1,8)],[0,1,3,7],820088832⟩

theorem verified8226_0120 : state8226_0120.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0121 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,6),(6,1,0)],[0,1,3,7],822669312⟩

theorem verified8226_0121 : state8226_0121.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0122 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,3),(6,1,7)],[0,1,3,7],873111552⟩

theorem verified8226_0122 : state8226_0122.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0123 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,3),(6,1,10)],[0,1,3,7],834250752⟩

theorem verified8226_0123 : state8226_0123.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0124 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,3),(6,1,9)],[0,1,3,7],832991232⟩

theorem verified8226_0124 : state8226_0124.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0125 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,3),(6,1,4)],[0,1,3,7],828837888⟩

theorem verified8226_0125 : state8226_0125.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0126 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,3),(6,1,6)],[0,1,3,7],826779648⟩

theorem verified8226_0126 : state8226_0126.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0127 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,3),(6,1,8)],[0,1,3,7],825550848⟩

theorem verified8226_0127 : state8226_0127.Tested ledger8226 ranks8226 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_0128 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,3),(6,1,0)],[0,1,3,7],830588928⟩

theorem verified8226_0128 : state8226_0128.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0129 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,5),(6,1,7)],[0,1,3,7],873111552⟩

theorem verified8226_0129 : state8226_0129.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0130 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,5),(6,1,10)],[0,1,3,7],834250752⟩

theorem verified8226_0130 : state8226_0130.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0131 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,5),(6,1,9)],[0,1,3,7],832991232⟩

theorem verified8226_0131 : state8226_0131.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0132 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,5),(6,1,6)],[0,1,3,7],828837888⟩

theorem verified8226_0132 : state8226_0132.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0133 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,5),(6,1,0)],[0,1,3,7],830588928⟩

theorem verified8226_0133 : state8226_0133.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0134 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,5),(6,1,4)],[0,1,3,7],826779648⟩

theorem verified8226_0134 : state8226_0134.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0135 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,5),(6,1,8)],[0,1,3,7],825550848⟩

theorem verified8226_0135 : state8226_0135.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0136 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,7),(6,1,7)],[0,1,3,7],873111552⟩

theorem verified8226_0136 : state8226_0136.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0137 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,7),(6,1,10)],[0,1,3,7],835325952⟩

theorem verified8226_0137 : state8226_0137.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0138 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,7),(6,1,9)],[0,1,3,7],832868352⟩

theorem verified8226_0138 : state8226_0138.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0139 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,7),(6,1,6)],[0,1,3,7],829267968⟩

theorem verified8226_0139 : state8226_0139.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0140 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,7),(6,1,8)],[0,1,3,7],830527488⟩

theorem verified8226_0140 : state8226_0140.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0141 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,7),(6,1,4)],[0,1,3,7],829267968⟩

theorem verified8226_0141 : state8226_0141.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0142 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,7),(6,1,0)],[0,1,3,7],832124928⟩

theorem verified8226_0142 : state8226_0142.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0143 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,1),(6,1,7)],[0,1,3,7],860270592⟩

theorem verified8226_0143 : state8226_0143.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0144 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,5),(5,0,1),(6,1,10)],[0,1,3,7],818946048⟩

theorem verified8226_0144 : state8226_0144.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0145 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,1),(6,1,9)],[0,1,3,7],819068928⟩

theorem verified8226_0145 : state8226_0145.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0146 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,5),(5,0,1),(6,1,2)],[0,1,3,7],815529984⟩

theorem verified8226_0146 : state8226_0146.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0147 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,4)],[0,1,3,6,7],663908352⟩

private def saved8226_0147 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0111 verified8226_0111 (
    PriceSearch.Saved.insert state8226_0112 verified8226_0112 (
    PriceSearch.Saved.insert state8226_0113 verified8226_0113 (
    PriceSearch.Saved.insert state8226_0114 verified8226_0114 (
    PriceSearch.Saved.insert state8226_0115 verified8226_0115 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_0147 : state8226_0147.Tested ledger8226 ranks8226 :=
  saved8226_0147.completes state8226_0147 (by decide +kernel)

def state8226_0148 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,0,10)],[0,1,3,6,7],676780032⟩

private def saved8226_0148 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0095 verified8226_0095 (
    PriceSearch.Saved.insert state8226_0096 verified8226_0096 (
    PriceSearch.Saved.insert state8226_0097 verified8226_0097 (
    PriceSearch.Saved.insert state8226_0098 verified8226_0098 (
    PriceSearch.Saved.insert state8226_0099 verified8226_0099 (
    PriceSearch.Saved.insert state8226_0100 verified8226_0100 (
    PriceSearch.Saved.insert state8226_0101 verified8226_0101 (
    PriceSearch.Saved.insert state8226_0102 verified8226_0102 (
    PriceSearch.Saved.insert state8226_0103 verified8226_0103 (
    PriceSearch.Saved.insert state8226_0104 verified8226_0104 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))

theorem verified8226_0148 : state8226_0148.Tested ledger8226 ranks8226 :=
  saved8226_0148.completes state8226_0148 (by decide +kernel)

def state8226_0149 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,8)],[0,1,3,6,7],723136512⟩

private def saved8226_0149 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0009 verified8226_0009 (
    PriceSearch.Saved.insert state8226_0010 verified8226_0010 (
    PriceSearch.Saved.insert state8226_0011 verified8226_0011 (
    PriceSearch.Saved.insert state8226_0012 verified8226_0012 (
    PriceSearch.Saved.insert state8226_0013 verified8226_0013 (
    PriceSearch.Saved.insert state8226_0014 verified8226_0014 (
    PriceSearch.Saved.insert state8226_0015 verified8226_0015 (
    PriceSearch.Saved.insert state8226_0016 verified8226_0016 (
    PriceSearch.Saved.insert state8226_0017 verified8226_0017 (
    PriceSearch.Saved.insert state8226_0018 verified8226_0018 (
    PriceSearch.Saved.insert state8226_0019 verified8226_0019 (
    PriceSearch.Saved.insert state8226_0020 verified8226_0020 (
    PriceSearch.Saved.insert state8226_0021 verified8226_0021 (
    PriceSearch.Saved.insert state8226_0022 verified8226_0022 (
    PriceSearch.Saved.insert state8226_0023 verified8226_0023 (
    PriceSearch.Saved.insert state8226_0024 verified8226_0024 (
    PriceSearch.Saved.insert state8226_0025 verified8226_0025 (
    PriceSearch.Saved.insert state8226_0026 verified8226_0026 (
    PriceSearch.Saved.insert state8226_0027 verified8226_0027 (
    PriceSearch.Saved.insert state8226_0028 verified8226_0028 (
    PriceSearch.Saved.insert state8226_0029 verified8226_0029 (
    PriceSearch.Saved.insert state8226_0030 verified8226_0030 (
    PriceSearch.Saved.insert state8226_0031 verified8226_0031 (
    PriceSearch.Saved.insert state8226_0032 verified8226_0032 (
    PriceSearch.Saved.insert state8226_0033 verified8226_0033 (
    PriceSearch.Saved.insert state8226_0034 verified8226_0034 (
    PriceSearch.Saved.insert state8226_0035 verified8226_0035 (
    PriceSearch.Saved.insert state8226_0036 verified8226_0036 (
    PriceSearch.Saved.insert state8226_0037 verified8226_0037 (
    PriceSearch.Saved.insert state8226_0038 verified8226_0038 (
    PriceSearch.Saved.insert state8226_0039 verified8226_0039 (
    PriceSearch.Saved.insert state8226_0040 verified8226_0040 (
    PriceSearch.Saved.insert state8226_0041 verified8226_0041 (
    PriceSearch.Saved.insert state8226_0042 verified8226_0042 (
    PriceSearch.Saved.insert state8226_0043 verified8226_0043 (
    PriceSearch.Saved.insert state8226_0044 verified8226_0044 (
    PriceSearch.Saved.insert state8226_0045 verified8226_0045 (
    PriceSearch.Saved.insert state8226_0046 verified8226_0046 (
    PriceSearch.Saved.insert state8226_0047 verified8226_0047 (
    PriceSearch.Saved.insert state8226_0048 verified8226_0048 (
    PriceSearch.Saved.insert state8226_0049 verified8226_0049 (
    PriceSearch.Saved.insert state8226_0050 verified8226_0050 (
    PriceSearch.Saved.insert state8226_0051 verified8226_0051 (
    PriceSearch.Saved.insert state8226_0052 verified8226_0052 (
    PriceSearch.Saved.insert state8226_0053 verified8226_0053 (
    PriceSearch.Saved.insert state8226_0054 verified8226_0054 (
    PriceSearch.Saved.insert state8226_0055 verified8226_0055 (
    PriceSearch.Saved.insert state8226_0056 verified8226_0056 (
    PriceSearch.Saved.insert state8226_0057 verified8226_0057 (
    PriceSearch.Saved.insert state8226_0058 verified8226_0058 (
    PriceSearch.Saved.insert state8226_0059 verified8226_0059 (
    PriceSearch.Saved.insert state8226_0060 verified8226_0060 (
    PriceSearch.Saved.insert state8226_0061 verified8226_0061 (
    PriceSearch.Saved.insert state8226_0062 verified8226_0062 (
    PriceSearch.Saved.insert state8226_0063 verified8226_0063 (
    PriceSearch.Saved.insert state8226_0064 verified8226_0064 (
    PriceSearch.Saved.insert state8226_0065 verified8226_0065 (
    PriceSearch.Saved.insert state8226_0066 verified8226_0066 (
    PriceSearch.Saved.insert state8226_0067 verified8226_0067 (
    PriceSearch.Saved.insert state8226_0068 verified8226_0068 (
    PriceSearch.Saved.insert state8226_0069 verified8226_0069 (
    PriceSearch.Saved.insert state8226_0070 verified8226_0070 (
    PriceSearch.Saved.insert state8226_0071 verified8226_0071 (
    PriceSearch.Saved.insert state8226_0072 verified8226_0072 (
    PriceSearch.Saved.insert state8226_0073 verified8226_0073 (
    PriceSearch.Saved.insert state8226_0074 verified8226_0074 (
    PriceSearch.Saved.insert state8226_0075 verified8226_0075 (
    PriceSearch.Saved.insert state8226_0076 verified8226_0076 (
    PriceSearch.Saved.insert state8226_0077 verified8226_0077 (
    PriceSearch.Saved.insert state8226_0078 verified8226_0078 (
    PriceSearch.Saved.insert state8226_0079 verified8226_0079 (
    PriceSearch.Saved.insert state8226_0080 verified8226_0080 (
    PriceSearch.Saved.insert state8226_0081 verified8226_0081 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_0149 : state8226_0149.Tested ledger8226 ranks8226 :=
  saved8226_0149.completes state8226_0149 (by decide +kernel)

def state8226_0150 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,9)],[0,1,3,6,7],692969472⟩

private def saved8226_0150 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0084 verified8226_0084 (
    PriceSearch.Saved.insert state8226_0085 verified8226_0085 (
    PriceSearch.Saved.insert state8226_0086 verified8226_0086 (
    PriceSearch.Saved.insert state8226_0087 verified8226_0087 (
    PriceSearch.Saved.insert state8226_0088 verified8226_0088 (
    PriceSearch.Saved.insert state8226_0089 verified8226_0089 (
    PriceSearch.Saved.insert state8226_0090 verified8226_0090 (
    PriceSearch.Saved.insert state8226_0091 verified8226_0091 (
    PriceSearch.Saved.insert state8226_0092 verified8226_0092 (
    PriceSearch.Saved.insert state8226_0093 verified8226_0093 (
    PriceSearch.Saved.insert state8226_0094 verified8226_0094 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))

theorem verified8226_0150 : state8226_0150.Tested ledger8226 ranks8226 :=
  saved8226_0150.completes state8226_0150 (by decide +kernel)

def state8226_0151 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,1)],[0,1,3,6,7],659054592⟩

private def saved8226_0151 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0143 verified8226_0143 (
    PriceSearch.Saved.insert state8226_0144 verified8226_0144 (
    PriceSearch.Saved.insert state8226_0145 verified8226_0145 (
    PriceSearch.Saved.insert state8226_0146 verified8226_0146 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))

theorem verified8226_0151 : state8226_0151.Tested ledger8226 ranks8226 :=
  saved8226_0151.completes state8226_0151 (by decide +kernel)

def state8226_0152 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,2)],[0,1,3,6,7],673923072⟩

private def saved8226_0152 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0105 verified8226_0105 (
    PriceSearch.Saved.insert state8226_0106 verified8226_0106 (
    PriceSearch.Saved.insert state8226_0107 verified8226_0107 (
    PriceSearch.Saved.insert state8226_0108 verified8226_0108 (
    PriceSearch.Saved.insert state8226_0109 verified8226_0109 (
    PriceSearch.Saved.insert state8226_0110 verified8226_0110 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))

theorem verified8226_0152 : state8226_0152.Tested ledger8226 ranks8226 :=
  saved8226_0152.completes state8226_0152 (by decide +kernel)

def state8226_0153 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,7)],[0,1,3,6,7],670175232⟩

private def saved8226_0153 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0136 verified8226_0136 (
    PriceSearch.Saved.insert state8226_0137 verified8226_0137 (
    PriceSearch.Saved.insert state8226_0138 verified8226_0138 (
    PriceSearch.Saved.insert state8226_0139 verified8226_0139 (
    PriceSearch.Saved.insert state8226_0140 verified8226_0140 (
    PriceSearch.Saved.insert state8226_0141 verified8226_0141 (
    PriceSearch.Saved.insert state8226_0142 verified8226_0142 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))

theorem verified8226_0153 : state8226_0153.Tested ledger8226 ranks8226 :=
  saved8226_0153.completes state8226_0153 (by decide +kernel)

def state8226_0154 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,6)],[0,1,3,6,7],663908352⟩

private def saved8226_0154 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0116 verified8226_0116 (
    PriceSearch.Saved.insert state8226_0117 verified8226_0117 (
    PriceSearch.Saved.insert state8226_0118 verified8226_0118 (
    PriceSearch.Saved.insert state8226_0119 verified8226_0119 (
    PriceSearch.Saved.insert state8226_0120 verified8226_0120 (
    PriceSearch.Saved.insert state8226_0121 verified8226_0121 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))

theorem verified8226_0154 : state8226_0154.Tested ledger8226 ranks8226 :=
  saved8226_0154.completes state8226_0154 (by decide +kernel)

def state8226_0155 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,5)],[0,1,3,6,7],670236672⟩

private def saved8226_0155 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0129 verified8226_0129 (
    PriceSearch.Saved.insert state8226_0130 verified8226_0130 (
    PriceSearch.Saved.insert state8226_0131 verified8226_0131 (
    PriceSearch.Saved.insert state8226_0132 verified8226_0132 (
    PriceSearch.Saved.insert state8226_0133 verified8226_0133 (
    PriceSearch.Saved.insert state8226_0134 verified8226_0134 (
    PriceSearch.Saved.insert state8226_0135 verified8226_0135 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))

theorem verified8226_0155 : state8226_0155.Tested ledger8226 ranks8226 :=
  saved8226_0155.completes state8226_0155 (by decide +kernel)

def state8226_0156 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,0,3)],[0,1,3,6,7],670236672⟩

private def saved8226_0156 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0122 verified8226_0122 (
    PriceSearch.Saved.insert state8226_0123 verified8226_0123 (
    PriceSearch.Saved.insert state8226_0124 verified8226_0124 (
    PriceSearch.Saved.insert state8226_0125 verified8226_0125 (
    PriceSearch.Saved.insert state8226_0126 verified8226_0126 (
    PriceSearch.Saved.insert state8226_0127 verified8226_0127 (
    PriceSearch.Saved.insert state8226_0128 verified8226_0128 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))

theorem verified8226_0156 : state8226_0156.Tested ledger8226 ranks8226 :=
  saved8226_0156.completes state8226_0156 (by decide +kernel)

def state8226_0157 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,10,8)],[0,1,3,6,7],605755392⟩

theorem verified8226_0157 : state8226_0157.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0158 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,4,8)],[0,1,3,6,7],607690752⟩

theorem verified8226_0158 : state8226_0158.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0159 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,1,8)],[0,1,3,6,7],611254272⟩

theorem verified8226_0159 : state8226_0159.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0160 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,6,8)],[0,1,3,6,7],607690752⟩

theorem verified8226_0160 : state8226_0160.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0161 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,3,8)],[0,1,3,6,7],603082752⟩

theorem verified8226_0161 : state8226_0161.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0162 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,7,8)],[0,1,3,6,7],603881472⟩

theorem verified8226_0162 : state8226_0162.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0163 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,5,8)],[0,1,3,6,7],603082752⟩

theorem verified8226_0163 : state8226_0163.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0164 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,2,8)],[0,1,3,6,7],602406912⟩

theorem verified8226_0164 : state8226_0164.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0165 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,2,9)],[0,1,3,6,7],577339392⟩

theorem verified8226_0165 : state8226_0165.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0166 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,10,9)],[0,1,3,6,7],581394432⟩

theorem verified8226_0166 : state8226_0166.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0167 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,1,9)],[0,1,3,6,7],582316032⟩

theorem verified8226_0167 : state8226_0167.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0168 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,4,9)],[0,1,3,6,7],588275712⟩

theorem verified8226_0168 : state8226_0168.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0169 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,6,9)],[0,1,3,6,7],588275712⟩

theorem verified8226_0169 : state8226_0169.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0170 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,3,9)],[0,1,3,6,7],579428352⟩

theorem verified8226_0170 : state8226_0170.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0171 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,5,9)],[0,1,3,6,7],579428352⟩

theorem verified8226_0171 : state8226_0171.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0172 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,7,9)],[0,1,3,6,7],577769472⟩

theorem verified8226_0172 : state8226_0172.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0173 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,1,10)],[0,1,3,6,7],564221952⟩

theorem verified8226_0173 : state8226_0173.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0174 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,9,8)],[0,1,3,6,7],566820864⟩

theorem verified8226_0174 : state8226_0174.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0175 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,2,10)],[0,1,3,6,7],550244352⟩

theorem verified8226_0175 : state8226_0175.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0176 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,4,10)],[0,1,3,6,7],559577088⟩

theorem verified8226_0176 : state8226_0176.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0177 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,6,10)],[0,1,3,6,7],559577088⟩

theorem verified8226_0177 : state8226_0177.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0178 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,4,3)],[0,1,3,6,7],553125888⟩

theorem verified8226_0178 : state8226_0178.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0179 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,4,7)],[0,1,3,6,7],554539008⟩

theorem verified8226_0179 : state8226_0179.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0180 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,6,5)],[0,1,3,6,7],553125888⟩

theorem verified8226_0180 : state8226_0180.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0181 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,6,7)],[0,1,3,6,7],554539008⟩

theorem verified8226_0181 : state8226_0181.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0182 : PriceSearch.SearchPosition := ⟨5,12,[(2,1,3),(4,1,5),(5,10,11)],[0,1,3,6,7],550167552⟩

theorem verified8226_0182 : state8226_0182.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0183 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,4,5)],[0,1,3,6,7],552787968⟩

theorem verified8226_0183 : state8226_0183.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0184 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,6,3)],[0,1,3,6,7],552787968⟩

theorem verified8226_0184 : state8226_0184.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0185 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,4,6)],[0,1,3,6,7],548585472⟩

theorem verified8226_0185 : state8226_0185.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0186 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,3,2)],[0,1,3,6,7],548155392⟩

theorem verified8226_0186 : state8226_0186.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0187 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,1,3)],[0,1,3,6,7],552148992⟩

theorem verified8226_0187 : state8226_0187.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0188 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,1,5)],[0,1,3,6,7],552148992⟩

theorem verified8226_0188 : state8226_0188.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0189 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,1,7)],[0,1,3,6,7],557924352⟩

theorem verified8226_0189 : state8226_0189.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0190 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,3,10)],[0,1,3,6,7],552118272⟩

theorem verified8226_0190 : state8226_0190.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0191 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,5,10)],[0,1,3,6,7],552118272⟩

theorem verified8226_0191 : state8226_0191.Tested ledger8226 ranks8226 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_0192 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,7,10)],[0,1,3,6,7],551165952⟩

theorem verified8226_0192 : state8226_0192.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0193 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,5,2)],[0,1,3,6,7],548155392⟩

theorem verified8226_0193 : state8226_0193.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0194 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,1,2)],[0,1,3,6,7],559644672⟩

theorem verified8226_0194 : state8226_0194.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0195 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,1,4)],[0,1,3,6,7],549568512⟩

theorem verified8226_0195 : state8226_0195.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0196 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,1,6)],[0,1,3,6,7],549568512⟩

theorem verified8226_0196 : state8226_0196.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0197 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,3,7)],[0,1,3,6,7],549568512⟩

theorem verified8226_0197 : state8226_0197.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0198 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,4,2)],[0,1,3,6,7],556750848⟩

theorem verified8226_0198 : state8226_0198.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0199 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,5,7)],[0,1,3,6,7],549568512⟩

theorem verified8226_0199 : state8226_0199.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0200 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,6,2)],[0,1,3,6,7],556750848⟩

theorem verified8226_0200 : state8226_0200.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0201 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,10,2)],[0,1,3,6,7],550090752⟩

theorem verified8226_0201 : state8226_0201.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0202 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,10,3)],[0,1,3,6,7],548133888⟩

theorem verified8226_0202 : state8226_0202.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0203 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,10,5)],[0,1,3,6,7],548133888⟩

theorem verified8226_0203 : state8226_0203.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0204 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,10,7)],[0,1,3,6,7],548748288⟩

theorem verified8226_0204 : state8226_0204.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0205 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,5),(5,2,7)],[0,1,3,6,7],545814528⟩

theorem verified8226_0205 : state8226_0205.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0206 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,5),(5,10,4)],[0,1,3,6,7],540506112⟩

theorem verified8226_0206 : state8226_0206.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0207 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,0),(1,0,4),(5,0,8)],[0,3,6,7],880238592⟩

theorem verified8226_0207 : state8226_0207.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0208 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,0),(1,0,4),(5,0,9)],[0,3,6,7],853389312⟩

theorem verified8226_0208 : state8226_0208.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0209 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,0),(1,0,4),(5,0,10)],[0,3,6,7],836886528⟩

theorem verified8226_0209 : state8226_0209.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0210 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,0),(1,0,4),(5,0,3)],[0,3,6,7],828407808⟩

theorem verified8226_0210 : state8226_0210.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0211 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,0),(1,0,4),(5,0,7)],[0,3,6,7],827148288⟩

theorem verified8226_0211 : state8226_0211.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0212 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,4)],[0,3,5,6,7],665260032⟩

private def saved8226_0212 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0207 verified8226_0207 (
    PriceSearch.Saved.insert state8226_0208 verified8226_0208 (
    PriceSearch.Saved.insert state8226_0209 verified8226_0209 (
    PriceSearch.Saved.insert state8226_0210 verified8226_0210 (
    PriceSearch.Saved.insert state8226_0211 verified8226_0211 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_0212 : state8226_0212.Tested ledger8226 ranks8226 :=
  saved8226_0212.completes state8226_0212 (by decide +kernel)

def state8226_0213 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,0),(1,0,10)],[0,3,5,6,7],617192448⟩

theorem verified8226_0213 : state8226_0213.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0214 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,6)],[0,3,5,6,7],613644288⟩

theorem verified8226_0214 : state8226_0214.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0215 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,7)],[0,3,5,6,7],608329728⟩

theorem verified8226_0215 : state8226_0215.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0216 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,9)],[0,3,5,6,7],608913408⟩

theorem verified8226_0216 : state8226_0216.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0217 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,3)],[0,3,5,6,7],606332928⟩

theorem verified8226_0217 : state8226_0217.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0218 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,2)],[0,3,5,6,7],603451392⟩

theorem verified8226_0218 : state8226_0218.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0219 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,5)],[0,3,5,6,7],601387008⟩

theorem verified8226_0219 : state8226_0219.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0220 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,0),(1,10,4)],[0,3,5,6,7],568369152⟩

theorem verified8226_0220 : state8226_0220.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0221 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,8)],[0,3,5,6,7],593436672⟩

theorem verified8226_0221 : state8226_0221.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0222 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,0,1)],[0,3,5,6,7],595027968⟩

theorem verified8226_0222 : state8226_0222.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0223 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,8,4)],[0,3,5,6,7],577462272⟩

theorem verified8226_0223 : state8226_0223.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0224 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,0),(1,2,4)],[0,3,5,6,7],566710272⟩

theorem verified8226_0224 : state8226_0224.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0225 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,9),(1,0,4),(5,0,8)],[0,3,6,7],880730112⟩

theorem verified8226_0225 : state8226_0225.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0226 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,9),(1,0,4),(5,0,9)],[0,3,6,7],855539712⟩

theorem verified8226_0226 : state8226_0226.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0227 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,9),(1,0,4),(5,0,10)],[0,3,6,7],836923392⟩

theorem verified8226_0227 : state8226_0227.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0228 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,9),(1,0,4),(5,0,7)],[0,3,6,7],830595072⟩

theorem verified8226_0228 : state8226_0228.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0229 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,9),(1,0,4),(5,0,3)],[0,3,6,7],831455232⟩

theorem verified8226_0229 : state8226_0229.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0230 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,4)],[0,3,5,6,7],661512192⟩

private def saved8226_0230 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0225 verified8226_0225 (
    PriceSearch.Saved.insert state8226_0226 verified8226_0226 (
    PriceSearch.Saved.insert state8226_0227 verified8226_0227 (
    PriceSearch.Saved.insert state8226_0228 verified8226_0228 (
    PriceSearch.Saved.insert state8226_0229 verified8226_0229 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_0230 : state8226_0230.Tested ledger8226 ranks8226 :=
  saved8226_0230.completes state8226_0230 (by decide +kernel)

def state8226_0231 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,9),(1,0,10)],[0,3,5,6,7],613036032⟩

theorem verified8226_0231 : state8226_0231.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0232 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,1)],[0,3,5,6,7],611131392⟩

theorem verified8226_0232 : state8226_0232.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0233 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,6)],[0,3,5,6,7],613527552⟩

theorem verified8226_0233 : state8226_0233.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0234 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,3)],[0,3,5,6,7],607690752⟩

theorem verified8226_0234 : state8226_0234.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0235 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,7)],[0,3,5,6,7],608299008⟩

theorem verified8226_0235 : state8226_0235.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0236 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,9)],[0,3,5,6,7],601509888⟩

theorem verified8226_0236 : state8226_0236.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0237 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,8)],[0,3,5,6,7],592146432⟩

theorem verified8226_0237 : state8226_0237.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0238 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,2)],[0,3,5,6,7],600870912⟩

theorem verified8226_0238 : state8226_0238.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0239 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,9),(1,0,5)],[0,3,5,6,7],599451648⟩

theorem verified8226_0239 : state8226_0239.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0240 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,9),(1,10,4)],[0,3,5,6,7],562593792⟩

theorem verified8226_0240 : state8226_0240.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0241 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,10),(1,0,4),(5,0,8)],[0,3,6,7],882020352⟩

theorem verified8226_0241 : state8226_0241.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0242 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,10),(1,0,4),(5,0,9)],[0,3,6,7],858642432⟩

theorem verified8226_0242 : state8226_0242.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0243 : PriceSearch.SearchPosition := ⟨4,12,[(2,1,3),(4,1,10),(1,0,4),(5,0,11)],[0,3,6,7],838013952⟩

theorem verified8226_0243 : state8226_0243.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0244 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,10),(1,0,4),(5,0,10)],[0,3,6,7],835795968⟩

theorem verified8226_0244 : state8226_0244.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0245 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,10),(1,0,4),(5,0,7)],[0,3,6,7],832186368⟩

theorem verified8226_0245 : state8226_0245.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0246 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,10),(1,0,4),(5,0,3)],[0,3,6,7],831925248⟩

theorem verified8226_0246 : state8226_0246.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0247 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,10),(1,0,4),(5,0,5)],[0,3,6,7],833630208⟩

theorem verified8226_0247 : state8226_0247.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0248 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,10),(1,0,4),(5,0,2)],[0,3,6,7],836579328⟩

theorem verified8226_0248 : state8226_0248.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0249 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,10),(1,0,4),(5,0,6)],[0,3,6,7],828321792⟩

theorem verified8226_0249 : state8226_0249.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0250 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,4)],[0,3,5,6,7],667564032⟩

private def saved8226_0250 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0241 verified8226_0241 (
    PriceSearch.Saved.insert state8226_0242 verified8226_0242 (
    PriceSearch.Saved.insert state8226_0243 verified8226_0243 (
    PriceSearch.Saved.insert state8226_0244 verified8226_0244 (
    PriceSearch.Saved.insert state8226_0245 verified8226_0245 (
    PriceSearch.Saved.insert state8226_0246 verified8226_0246 (
    PriceSearch.Saved.insert state8226_0247 verified8226_0247 (
    PriceSearch.Saved.insert state8226_0248 verified8226_0248 (
    PriceSearch.Saved.insert state8226_0249 verified8226_0249 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))

theorem verified8226_0250 : state8226_0250.Tested ledger8226 ranks8226 :=
  saved8226_0250.completes state8226_0250 (by decide +kernel)

def state8226_0251 : PriceSearch.SearchPosition := ⟨5,12,[(2,1,3),(4,1,10),(1,0,11)],[0,3,5,6,7],619195392⟩

theorem verified8226_0251 : state8226_0251.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0252 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,10)],[0,3,5,6,7],618657792⟩

theorem verified8226_0252 : state8226_0252.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0253 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,6)],[0,3,5,6,7],619763712⟩

theorem verified8226_0253 : state8226_0253.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0254 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,3)],[0,3,5,6,7],615616512⟩

theorem verified8226_0254 : state8226_0254.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0255 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,1)],[0,3,5,6,7],617192448⟩

theorem verified8226_0255 : state8226_0255.Tested ledger8226 ranks8226 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_0256 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,7)],[0,3,5,6,7],613168128⟩

theorem verified8226_0256 : state8226_0256.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0257 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,2)],[0,3,5,6,7],605601792⟩

theorem verified8226_0257 : state8226_0257.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0258 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,9)],[0,3,5,6,7],607515648⟩

theorem verified8226_0258 : state8226_0258.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0259 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,5)],[0,3,5,6,7],607039488⟩

theorem verified8226_0259 : state8226_0259.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0260 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,0,8)],[0,3,5,6,7],599119872⟩

theorem verified8226_0260 : state8226_0260.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0261 : PriceSearch.SearchPosition := ⟨5,12,[(2,1,3),(4,1,10),(1,11,4)],[0,3,5,6,7],566157312⟩

theorem verified8226_0261 : state8226_0261.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0262 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,8,4)],[0,3,5,6,7],571041792⟩

theorem verified8226_0262 : state8226_0262.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0263 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,2,4)],[0,3,5,6,7],567171072⟩

theorem verified8226_0263 : state8226_0263.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0264 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,6,4)],[0,3,5,6,7],560812032⟩

theorem verified8226_0264 : state8226_0264.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0265 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,5,4)],[0,3,5,6,7],565788672⟩

theorem verified8226_0265 : state8226_0265.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0266 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,10),(1,10,4)],[0,3,5,6,7],561641472⟩

theorem verified8226_0266 : state8226_0266.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0267 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,3),(5,0,8),(6,1,7)],[0,1,3,7],854740992⟩

theorem verified8226_0267 : state8226_0267.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0268 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,3),(5,0,8),(6,1,10)],[0,1,3,7],805558272⟩

theorem verified8226_0268 : state8226_0268.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0269 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,3),(5,0,8),(6,1,9)],[0,1,3,7],805036032⟩

theorem verified8226_0269 : state8226_0269.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0270 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,3),(5,0,8)],[0,1,3,6,7],662249472⟩

private def saved8226_0270 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0267 verified8226_0267 (
    PriceSearch.Saved.insert state8226_0268 verified8226_0268 (
    PriceSearch.Saved.insert state8226_0269 verified8226_0269 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))

theorem verified8226_0270 : state8226_0270.Tested ledger8226 ranks8226 :=
  saved8226_0270.completes state8226_0270 (by decide +kernel)

def state8226_0271 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,3),(5,0,9)],[0,1,3,6,7],643448832⟩

theorem verified8226_0271 : state8226_0271.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0272 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,3),(5,0,10)],[0,1,3,6,7],621616128⟩

theorem verified8226_0272 : state8226_0272.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0273 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,3),(5,0,5)],[0,1,3,6,7],615856128⟩

theorem verified8226_0273 : state8226_0273.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0274 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,3),(5,0,7)],[0,1,3,6,7],614504448⟩

theorem verified8226_0274 : state8226_0274.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0275 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,3),(5,0,3)],[0,1,3,6,7],612384768⟩

theorem verified8226_0275 : state8226_0275.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0276 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,3),(5,0,2)],[0,1,3,6,7],620464128⟩

theorem verified8226_0276 : state8226_0276.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0277 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,3),(5,0,6)],[0,1,3,6,7],607592448⟩

theorem verified8226_0277 : state8226_0277.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0278 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,3),(5,0,4)],[0,1,3,6,7],605724672⟩

theorem verified8226_0278 : state8226_0278.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0279 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,7),(5,0,8),(6,1,7)],[0,1,3,7],854740992⟩

theorem verified8226_0279 : state8226_0279.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0280 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,7),(5,0,8),(6,1,10)],[0,1,3,7],821409792⟩

theorem verified8226_0280 : state8226_0280.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0281 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,7),(5,0,8),(6,1,9)],[0,1,3,7],822054912⟩

theorem verified8226_0281 : state8226_0281.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0282 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,7),(5,0,8),(6,1,0)],[0,1,3,7],817778688⟩

theorem verified8226_0282 : state8226_0282.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0283 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,7),(5,0,8),(6,1,6)],[0,1,3,7],815812608⟩

theorem verified8226_0283 : state8226_0283.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0284 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,7),(5,0,8)],[0,1,3,6,7],659791872⟩

private def saved8226_0284 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0279 verified8226_0279 (
    PriceSearch.Saved.insert state8226_0280 verified8226_0280 (
    PriceSearch.Saved.insert state8226_0281 verified8226_0281 (
    PriceSearch.Saved.insert state8226_0282 verified8226_0282 (
    PriceSearch.Saved.insert state8226_0283 verified8226_0283 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))

theorem verified8226_0284 : state8226_0284.Tested ledger8226 ranks8226 :=
  saved8226_0284.completes state8226_0284 (by decide +kernel)

def state8226_0285 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,7),(5,0,9)],[0,1,3,6,7],638349312⟩

theorem verified8226_0285 : state8226_0285.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0286 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,7),(5,0,10)],[0,1,3,6,7],618442752⟩

theorem verified8226_0286 : state8226_0286.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0287 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,7),(5,0,5)],[0,1,3,6,7],612538368⟩

theorem verified8226_0287 : state8226_0287.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0288 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,7),(5,0,7)],[0,1,3,6,7],610295808⟩

theorem verified8226_0288 : state8226_0288.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0289 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,7),(5,0,3)],[0,1,3,6,7],611463168⟩

theorem verified8226_0289 : state8226_0289.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0290 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,7),(5,0,6)],[0,1,3,6,7],609288192⟩

theorem verified8226_0290 : state8226_0290.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0291 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,7),(5,0,2)],[0,1,3,6,7],616962048⟩

theorem verified8226_0291 : state8226_0291.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0292 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,2),(1,0,4),(5,0,8)],[0,3,6,7],878825472⟩

theorem verified8226_0292 : state8226_0292.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0293 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,2),(1,0,4),(5,0,9)],[0,3,6,7],852774912⟩

theorem verified8226_0293 : state8226_0293.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0294 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,2),(1,0,4),(5,0,10)],[0,3,6,7],833000448⟩

theorem verified8226_0294 : state8226_0294.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0295 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,2),(1,0,4),(5,0,5)],[0,3,6,7],827578368⟩

theorem verified8226_0295 : state8226_0295.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0296 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,4)],[0,3,5,6,7],660897792⟩

private def saved8226_0296 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0292 verified8226_0292 (
    PriceSearch.Saved.insert state8226_0293 verified8226_0293 (
    PriceSearch.Saved.insert state8226_0294 verified8226_0294 (
    PriceSearch.Saved.insert state8226_0295 verified8226_0295 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))

theorem verified8226_0296 : state8226_0296.Tested ledger8226 ranks8226 :=
  saved8226_0296.completes state8226_0296 (by decide +kernel)

def state8226_0297 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,2),(1,0,10)],[0,3,5,6,7],613168128⟩

theorem verified8226_0297 : state8226_0297.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0298 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,1)],[0,3,5,6,7],608329728⟩

theorem verified8226_0298 : state8226_0298.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0299 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,6)],[0,3,5,6,7],612876288⟩

theorem verified8226_0299 : state8226_0299.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0300 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,3)],[0,3,5,6,7],607561728⟩

theorem verified8226_0300 : state8226_0300.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0301 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,7)],[0,3,5,6,7],607008768⟩

theorem verified8226_0301 : state8226_0301.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0302 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,9)],[0,3,5,6,7],602277888⟩

theorem verified8226_0302 : state8226_0302.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0303 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,2)],[0,3,5,6,7],599519232⟩

theorem verified8226_0303 : state8226_0303.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0304 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,8)],[0,3,5,6,7],592760832⟩

theorem verified8226_0304 : state8226_0304.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0305 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,2),(1,0,5)],[0,3,5,6,7],599328768⟩

theorem verified8226_0305 : state8226_0305.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0306 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,6),(5,0,8),(6,1,7)],[0,1,3,7],879931392⟩

theorem verified8226_0306 : state8226_0306.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0307 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,6),(5,0,8),(6,1,10)],[0,1,3,7],830957568⟩

theorem verified8226_0307 : state8226_0307.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0308 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,6),(5,0,8),(6,1,9)],[0,1,3,7],834029568⟩

theorem verified8226_0308 : state8226_0308.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0309 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,6),(5,0,8),(6,1,4)],[0,1,3,7],825704448⟩

theorem verified8226_0309 : state8226_0309.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0310 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,6),(5,0,8),(6,1,8)],[0,1,3,7],826871808⟩

theorem verified8226_0310 : state8226_0310.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0311 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,6),(5,0,8),(6,1,0)],[0,1,3,7],826472448⟩

theorem verified8226_0311 : state8226_0311.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0312 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,6),(5,0,8),(6,1,2)],[0,1,3,7],819499008⟩

theorem verified8226_0312 : state8226_0312.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0313 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,8)],[0,1,3,6,7],665014272⟩

private def saved8226_0313 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0306 verified8226_0306 (
    PriceSearch.Saved.insert state8226_0307 verified8226_0307 (
    PriceSearch.Saved.insert state8226_0308 verified8226_0308 (
    PriceSearch.Saved.insert state8226_0309 verified8226_0309 (
    PriceSearch.Saved.insert state8226_0310 verified8226_0310 (
    PriceSearch.Saved.insert state8226_0311 verified8226_0311 (
    PriceSearch.Saved.insert state8226_0312 verified8226_0312 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))

theorem verified8226_0313 : state8226_0313.Tested ledger8226 ranks8226 :=
  saved8226_0313.completes state8226_0313 (by decide +kernel)

def state8226_0314 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,9)],[0,1,3,6,7],645292032⟩

theorem verified8226_0314 : state8226_0314.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0315 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,6),(5,0,10)],[0,1,3,6,7],623198208⟩

theorem verified8226_0315 : state8226_0315.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0316 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,7)],[0,1,3,6,7],617945088⟩

theorem verified8226_0316 : state8226_0316.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0317 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,5)],[0,1,3,6,7],617054208⟩

theorem verified8226_0317 : state8226_0317.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0318 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,3)],[0,1,3,6,7],612937728⟩

theorem verified8226_0318 : state8226_0318.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0319 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,2)],[0,1,3,6,7],621754368⟩

theorem verified8226_0319 : state8226_0319.Tested ledger8226 ranks8226 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_0320 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,6)],[0,1,3,6,7],609779712⟩

theorem verified8226_0320 : state8226_0320.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0321 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,4)],[0,1,3,6,7],605847552⟩

theorem verified8226_0321 : state8226_0321.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0322 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,0,1)],[0,1,3,6,7],600250368⟩

theorem verified8226_0322 : state8226_0322.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0323 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,6),(5,1,8)],[0,1,3,6,7],554852352⟩

theorem verified8226_0323 : state8226_0323.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0324 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,8),(1,0,4),(5,0,8)],[0,3,6,7],877166592⟩

theorem verified8226_0324 : state8226_0324.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0325 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,8),(1,0,4),(5,0,9)],[0,3,6,7],855601152⟩

theorem verified8226_0325 : state8226_0325.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0326 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,8),(1,0,4),(5,0,10)],[0,3,6,7],835027968⟩

theorem verified8226_0326 : state8226_0326.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0327 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,8),(1,0,4),(5,0,7)],[0,3,6,7],828592128⟩

theorem verified8226_0327 : state8226_0327.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0328 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,8),(1,0,4)],[0,3,5,6,7],663232512⟩

private def saved8226_0328 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0324 verified8226_0324 (
    PriceSearch.Saved.insert state8226_0325 verified8226_0325 (
    PriceSearch.Saved.insert state8226_0326 verified8226_0326 (
    PriceSearch.Saved.insert state8226_0327 verified8226_0327 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))

theorem verified8226_0328 : state8226_0328.Tested ledger8226 ranks8226 :=
  saved8226_0328.completes state8226_0328 (by decide +kernel)

def state8226_0329 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,8),(1,0,10)],[0,3,5,6,7],616630272⟩

theorem verified8226_0329 : state8226_0329.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0330 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,8),(1,0,1)],[0,3,5,6,7],634318848⟩

theorem verified8226_0330 : state8226_0330.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0331 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,8),(1,0,3)],[0,3,5,6,7],617146368⟩

theorem verified8226_0331 : state8226_0331.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0332 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,8),(1,0,6)],[0,3,5,6,7],617644032⟩

theorem verified8226_0332 : state8226_0332.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0333 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,8),(1,0,7)],[0,3,5,6,7],608544768⟩

theorem verified8226_0333 : state8226_0333.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0334 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,8),(1,0,5)],[0,3,5,6,7],607868928⟩

theorem verified8226_0334 : state8226_0334.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0335 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,8),(1,0,2)],[0,3,5,6,7],602222592⟩

theorem verified8226_0335 : state8226_0335.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0336 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,8),(1,0,9)],[0,3,5,6,7],602677248⟩

theorem verified8226_0336 : state8226_0336.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0337 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,4),(5,0,8),(6,1,7)],[0,1,3,7],874770432⟩

theorem verified8226_0337 : state8226_0337.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0338 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,3),(4,1,4),(5,0,8),(6,1,10)],[0,1,3,7],824690688⟩

theorem verified8226_0338 : state8226_0338.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0339 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,4),(5,0,8),(6,1,9)],[0,1,3,7],826349568⟩

theorem verified8226_0339 : state8226_0339.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0340 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,4),(5,0,8),(6,1,6)],[0,1,3,7],819499008⟩

theorem verified8226_0340 : state8226_0340.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0341 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,4),(5,0,8),(6,1,0)],[0,1,3,7],819376128⟩

theorem verified8226_0341 : state8226_0341.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0342 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,3),(4,1,4),(5,0,8),(6,1,8)],[0,1,3,7],815966208⟩

theorem verified8226_0342 : state8226_0342.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0343 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,4),(5,0,8)],[0,1,3,6,7],662126592⟩

private def saved8226_0343 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0337 verified8226_0337 (
    PriceSearch.Saved.insert state8226_0338 verified8226_0338 (
    PriceSearch.Saved.insert state8226_0339 verified8226_0339 (
    PriceSearch.Saved.insert state8226_0340 verified8226_0340 (
    PriceSearch.Saved.insert state8226_0341 verified8226_0341 (
    PriceSearch.Saved.insert state8226_0342 verified8226_0342 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))

theorem verified8226_0343 : state8226_0343.Tested ledger8226 ranks8226 :=
  saved8226_0343.completes state8226_0343 (by decide +kernel)

def state8226_0344 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,4),(5,0,9)],[0,1,3,6,7],642035712⟩

theorem verified8226_0344 : state8226_0344.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0345 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,1,4),(5,0,10)],[0,1,3,6,7],618359808⟩

theorem verified8226_0345 : state8226_0345.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0346 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,4),(5,0,5)],[0,1,3,6,7],615272448⟩

theorem verified8226_0346 : state8226_0346.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0347 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,4),(5,0,7)],[0,1,3,6,7],610295808⟩

theorem verified8226_0347 : state8226_0347.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0348 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,4),(5,0,3)],[0,1,3,6,7],610664448⟩

theorem verified8226_0348 : state8226_0348.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0349 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,4),(5,0,6)],[0,1,3,6,7],606523392⟩

theorem verified8226_0349 : state8226_0349.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0350 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,1,4),(5,0,2)],[0,1,3,6,7],616378368⟩

theorem verified8226_0350 : state8226_0350.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0351 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,10,5),(5,0,8)],[0,1,3,6,7],621023232⟩

theorem verified8226_0351 : state8226_0351.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0352 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,10,5),(5,0,9)],[0,1,3,6,7],594020352⟩

theorem verified8226_0352 : state8226_0352.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0353 : PriceSearch.SearchPosition := ⟨5,12,[(2,1,3),(4,10,5),(5,0,11)],[0,1,3,6,7],574405632⟩

theorem verified8226_0353 : state8226_0353.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0354 : PriceSearch.SearchPosition := ⟨5,11,[(2,1,3),(4,10,5),(5,0,10)],[0,1,3,6,7],572639232⟩

theorem verified8226_0354 : state8226_0354.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0355 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,8,5),(5,0,8)],[0,1,3,6,7],618381312⟩

theorem verified8226_0355 : state8226_0355.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0356 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,3,5),(5,0,8)],[0,1,3,6,7],613896192⟩

theorem verified8226_0356 : state8226_0356.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0357 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,7,5),(5,0,8)],[0,1,3,6,7],618688512⟩

theorem verified8226_0357 : state8226_0357.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0358 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,7,5),(5,0,9)],[0,1,3,6,7],592822272⟩

theorem verified8226_0358 : state8226_0358.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0359 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,9,5),(5,0,8)],[0,1,3,6,7],615677952⟩

theorem verified8226_0359 : state8226_0359.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0360 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,4,5),(5,0,8)],[0,1,3,6,7],612790272⟩

theorem verified8226_0360 : state8226_0360.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0361 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,2,5),(5,0,8)],[0,1,3,6,7],612913152⟩

theorem verified8226_0361 : state8226_0361.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0362 : PriceSearch.SearchPosition := ⟨5,10,[(2,1,3),(4,6,5),(5,0,8)],[0,1,3,6,7],614387712⟩

theorem verified8226_0362 : state8226_0362.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0363 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,2)],[0,1,3,5,6,7],445980672⟩

private def saved8226_0363 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0296 verified8226_0296 (
    PriceSearch.Saved.insert state8226_0297 verified8226_0297 (
    PriceSearch.Saved.insert state8226_0298 verified8226_0298 (
    PriceSearch.Saved.insert state8226_0299 verified8226_0299 (
    PriceSearch.Saved.insert state8226_0300 verified8226_0300 (
    PriceSearch.Saved.insert state8226_0301 verified8226_0301 (
    PriceSearch.Saved.insert state8226_0302 verified8226_0302 (
    PriceSearch.Saved.insert state8226_0303 verified8226_0303 (
    PriceSearch.Saved.insert state8226_0304 verified8226_0304 (
    PriceSearch.Saved.insert state8226_0305 verified8226_0305 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))

theorem verified8226_0363 : state8226_0363.Tested ledger8226 ranks8226 :=
  saved8226_0363.completes state8226_0363 (by decide +kernel)

def state8226_0364 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,5)],[0,1,3,5,6,7],499249152⟩

private def saved8226_0364 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0147 verified8226_0147 (
    PriceSearch.Saved.insert state8226_0148 verified8226_0148 (
    PriceSearch.Saved.insert state8226_0149 verified8226_0149 (
    PriceSearch.Saved.insert state8226_0150 verified8226_0150 (
    PriceSearch.Saved.insert state8226_0151 verified8226_0151 (
    PriceSearch.Saved.insert state8226_0152 verified8226_0152 (
    PriceSearch.Saved.insert state8226_0153 verified8226_0153 (
    PriceSearch.Saved.insert state8226_0154 verified8226_0154 (
    PriceSearch.Saved.insert state8226_0155 verified8226_0155 (
    PriceSearch.Saved.insert state8226_0156 verified8226_0156 (
    PriceSearch.Saved.insert state8226_0157 verified8226_0157 (
    PriceSearch.Saved.insert state8226_0158 verified8226_0158 (
    PriceSearch.Saved.insert state8226_0159 verified8226_0159 (
    PriceSearch.Saved.insert state8226_0160 verified8226_0160 (
    PriceSearch.Saved.insert state8226_0161 verified8226_0161 (
    PriceSearch.Saved.insert state8226_0162 verified8226_0162 (
    PriceSearch.Saved.insert state8226_0163 verified8226_0163 (
    PriceSearch.Saved.insert state8226_0164 verified8226_0164 (
    PriceSearch.Saved.insert state8226_0165 verified8226_0165 (
    PriceSearch.Saved.insert state8226_0166 verified8226_0166 (
    PriceSearch.Saved.insert state8226_0167 verified8226_0167 (
    PriceSearch.Saved.insert state8226_0168 verified8226_0168 (
    PriceSearch.Saved.insert state8226_0169 verified8226_0169 (
    PriceSearch.Saved.insert state8226_0170 verified8226_0170 (
    PriceSearch.Saved.insert state8226_0171 verified8226_0171 (
    PriceSearch.Saved.insert state8226_0172 verified8226_0172 (
    PriceSearch.Saved.insert state8226_0173 verified8226_0173 (
    PriceSearch.Saved.insert state8226_0174 verified8226_0174 (
    PriceSearch.Saved.insert state8226_0175 verified8226_0175 (
    PriceSearch.Saved.insert state8226_0176 verified8226_0176 (
    PriceSearch.Saved.insert state8226_0177 verified8226_0177 (
    PriceSearch.Saved.insert state8226_0178 verified8226_0178 (
    PriceSearch.Saved.insert state8226_0179 verified8226_0179 (
    PriceSearch.Saved.insert state8226_0180 verified8226_0180 (
    PriceSearch.Saved.insert state8226_0181 verified8226_0181 (
    PriceSearch.Saved.insert state8226_0182 verified8226_0182 (
    PriceSearch.Saved.insert state8226_0183 verified8226_0183 (
    PriceSearch.Saved.insert state8226_0184 verified8226_0184 (
    PriceSearch.Saved.insert state8226_0185 verified8226_0185 (
    PriceSearch.Saved.insert state8226_0186 verified8226_0186 (
    PriceSearch.Saved.insert state8226_0187 verified8226_0187 (
    PriceSearch.Saved.insert state8226_0188 verified8226_0188 (
    PriceSearch.Saved.insert state8226_0189 verified8226_0189 (
    PriceSearch.Saved.insert state8226_0190 verified8226_0190 (
    PriceSearch.Saved.insert state8226_0191 verified8226_0191 (
    PriceSearch.Saved.insert state8226_0192 verified8226_0192 (
    PriceSearch.Saved.insert state8226_0193 verified8226_0193 (
    PriceSearch.Saved.insert state8226_0194 verified8226_0194 (
    PriceSearch.Saved.insert state8226_0195 verified8226_0195 (
    PriceSearch.Saved.insert state8226_0196 verified8226_0196 (
    PriceSearch.Saved.insert state8226_0197 verified8226_0197 (
    PriceSearch.Saved.insert state8226_0198 verified8226_0198 (
    PriceSearch.Saved.insert state8226_0199 verified8226_0199 (
    PriceSearch.Saved.insert state8226_0200 verified8226_0200 (
    PriceSearch.Saved.insert state8226_0201 verified8226_0201 (
    PriceSearch.Saved.insert state8226_0202 verified8226_0202 (
    PriceSearch.Saved.insert state8226_0203 verified8226_0203 (
    PriceSearch.Saved.insert state8226_0204 verified8226_0204 (
    PriceSearch.Saved.insert state8226_0205 verified8226_0205 (
    PriceSearch.Saved.insert state8226_0206 verified8226_0206 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_0364 : state8226_0364.Tested ledger8226 ranks8226 :=
  saved8226_0364.completes state8226_0364 (by decide +kernel)

def state8226_0365 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,4)],[0,1,3,5,6,7],439652352⟩

private def saved8226_0365 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0343 verified8226_0343 (
    PriceSearch.Saved.insert state8226_0344 verified8226_0344 (
    PriceSearch.Saved.insert state8226_0345 verified8226_0345 (
    PriceSearch.Saved.insert state8226_0346 verified8226_0346 (
    PriceSearch.Saved.insert state8226_0347 verified8226_0347 (
    PriceSearch.Saved.insert state8226_0348 verified8226_0348 (
    PriceSearch.Saved.insert state8226_0349 verified8226_0349 (
    PriceSearch.Saved.insert state8226_0350 verified8226_0350 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))

theorem verified8226_0365 : state8226_0365.Tested ledger8226 ranks8226 :=
  saved8226_0365.completes state8226_0365 (by decide +kernel)

def state8226_0366 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,7)],[0,1,3,5,6,7],437256192⟩

private def saved8226_0366 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0284 verified8226_0284 (
    PriceSearch.Saved.insert state8226_0285 verified8226_0285 (
    PriceSearch.Saved.insert state8226_0286 verified8226_0286 (
    PriceSearch.Saved.insert state8226_0287 verified8226_0287 (
    PriceSearch.Saved.insert state8226_0288 verified8226_0288 (
    PriceSearch.Saved.insert state8226_0289 verified8226_0289 (
    PriceSearch.Saved.insert state8226_0290 verified8226_0290 (
    PriceSearch.Saved.insert state8226_0291 verified8226_0291 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))

theorem verified8226_0366 : state8226_0366.Tested ledger8226 ranks8226 :=
  saved8226_0366.completes state8226_0366 (by decide +kernel)

def state8226_0367 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,8,5)],[0,1,3,5,6,7],395538432⟩

private def saved8226_0367 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0355 verified8226_0355 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_0367 : state8226_0367.Tested ledger8226 ranks8226 :=
  saved8226_0367.completes state8226_0367 (by decide +kernel)

def state8226_0368 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,6)],[0,1,3,5,6,7],444813312⟩

private def saved8226_0368 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0313 verified8226_0313 (
    PriceSearch.Saved.insert state8226_0314 verified8226_0314 (
    PriceSearch.Saved.insert state8226_0315 verified8226_0315 (
    PriceSearch.Saved.insert state8226_0316 verified8226_0316 (
    PriceSearch.Saved.insert state8226_0317 verified8226_0317 (
    PriceSearch.Saved.insert state8226_0318 verified8226_0318 (
    PriceSearch.Saved.insert state8226_0319 verified8226_0319 (
    PriceSearch.Saved.insert state8226_0320 verified8226_0320 (
    PriceSearch.Saved.insert state8226_0321 verified8226_0321 (
    PriceSearch.Saved.insert state8226_0322 verified8226_0322 (
    PriceSearch.Saved.insert state8226_0323 verified8226_0323 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))

theorem verified8226_0368 : state8226_0368.Tested ledger8226 ranks8226 :=
  saved8226_0368.completes state8226_0368 (by decide +kernel)

def state8226_0369 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,0)],[0,1,3,5,6,7],451510272⟩

private def saved8226_0369 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0212 verified8226_0212 (
    PriceSearch.Saved.insert state8226_0213 verified8226_0213 (
    PriceSearch.Saved.insert state8226_0214 verified8226_0214 (
    PriceSearch.Saved.insert state8226_0215 verified8226_0215 (
    PriceSearch.Saved.insert state8226_0216 verified8226_0216 (
    PriceSearch.Saved.insert state8226_0217 verified8226_0217 (
    PriceSearch.Saved.insert state8226_0218 verified8226_0218 (
    PriceSearch.Saved.insert state8226_0219 verified8226_0219 (
    PriceSearch.Saved.insert state8226_0220 verified8226_0220 (
    PriceSearch.Saved.insert state8226_0221 verified8226_0221 (
    PriceSearch.Saved.insert state8226_0222 verified8226_0222 (
    PriceSearch.Saved.insert state8226_0223 verified8226_0223 (
    PriceSearch.Saved.insert state8226_0224 verified8226_0224 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))

theorem verified8226_0369 : state8226_0369.Tested ledger8226 ranks8226 :=
  saved8226_0369.completes state8226_0369 (by decide +kernel)

def state8226_0370 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,1,10)],[0,1,3,5,6,7],452861952⟩

private def saved8226_0370 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0250 verified8226_0250 (
    PriceSearch.Saved.insert state8226_0251 verified8226_0251 (
    PriceSearch.Saved.insert state8226_0252 verified8226_0252 (
    PriceSearch.Saved.insert state8226_0253 verified8226_0253 (
    PriceSearch.Saved.insert state8226_0254 verified8226_0254 (
    PriceSearch.Saved.insert state8226_0255 verified8226_0255 (
    PriceSearch.Saved.insert state8226_0256 verified8226_0256 (
    PriceSearch.Saved.insert state8226_0257 verified8226_0257 (
    PriceSearch.Saved.insert state8226_0258 verified8226_0258 (
    PriceSearch.Saved.insert state8226_0259 verified8226_0259 (
    PriceSearch.Saved.insert state8226_0260 verified8226_0260 (
    PriceSearch.Saved.insert state8226_0261 verified8226_0261 (
    PriceSearch.Saved.insert state8226_0262 verified8226_0262 (
    PriceSearch.Saved.insert state8226_0263 verified8226_0263 (
    PriceSearch.Saved.insert state8226_0264 verified8226_0264 (
    PriceSearch.Saved.insert state8226_0265 verified8226_0265 (
    PriceSearch.Saved.insert state8226_0266 verified8226_0266 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))))))))

theorem verified8226_0370 : state8226_0370.Tested ledger8226 ranks8226 :=
  saved8226_0370.completes state8226_0370 (by decide +kernel)

def state8226_0371 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,5)],[0,1,3,5,6,7],397658112⟩

private def saved8226_0371 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0351 verified8226_0351 (
    PriceSearch.Saved.insert state8226_0352 verified8226_0352 (
    PriceSearch.Saved.insert state8226_0353 verified8226_0353 (
    PriceSearch.Saved.insert state8226_0354 verified8226_0354 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))

theorem verified8226_0371 : state8226_0371.Tested ledger8226 ranks8226 :=
  saved8226_0371.completes state8226_0371 (by decide +kernel)

def state8226_0372 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,8)],[0,1,3,5,6,7],445427712⟩

private def saved8226_0372 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0328 verified8226_0328 (
    PriceSearch.Saved.insert state8226_0329 verified8226_0329 (
    PriceSearch.Saved.insert state8226_0330 verified8226_0330 (
    PriceSearch.Saved.insert state8226_0331 verified8226_0331 (
    PriceSearch.Saved.insert state8226_0332 verified8226_0332 (
    PriceSearch.Saved.insert state8226_0333 verified8226_0333 (
    PriceSearch.Saved.insert state8226_0334 verified8226_0334 (
    PriceSearch.Saved.insert state8226_0335 verified8226_0335 (
    PriceSearch.Saved.insert state8226_0336 verified8226_0336 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))

theorem verified8226_0372 : state8226_0372.Tested ledger8226 ranks8226 :=
  saved8226_0372.completes state8226_0372 (by decide +kernel)

def state8226_0373 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,9)],[0,1,3,5,6,7],450772992⟩

private def saved8226_0373 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0230 verified8226_0230 (
    PriceSearch.Saved.insert state8226_0231 verified8226_0231 (
    PriceSearch.Saved.insert state8226_0232 verified8226_0232 (
    PriceSearch.Saved.insert state8226_0233 verified8226_0233 (
    PriceSearch.Saved.insert state8226_0234 verified8226_0234 (
    PriceSearch.Saved.insert state8226_0235 verified8226_0235 (
    PriceSearch.Saved.insert state8226_0236 verified8226_0236 (
    PriceSearch.Saved.insert state8226_0237 verified8226_0237 (
    PriceSearch.Saved.insert state8226_0238 verified8226_0238 (
    PriceSearch.Saved.insert state8226_0239 verified8226_0239 (
    PriceSearch.Saved.insert state8226_0240 verified8226_0240 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))))

theorem verified8226_0373 : state8226_0373.Tested ledger8226 ranks8226 :=
  saved8226_0373.completes state8226_0373 (by decide +kernel)

def state8226_0374 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,1,3)],[0,1,3,5,6,7],439099392⟩

private def saved8226_0374 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0270 verified8226_0270 (
    PriceSearch.Saved.insert state8226_0271 verified8226_0271 (
    PriceSearch.Saved.insert state8226_0272 verified8226_0272 (
    PriceSearch.Saved.insert state8226_0273 verified8226_0273 (
    PriceSearch.Saved.insert state8226_0274 verified8226_0274 (
    PriceSearch.Saved.insert state8226_0275 verified8226_0275 (
    PriceSearch.Saved.insert state8226_0276 verified8226_0276 (
    PriceSearch.Saved.insert state8226_0277 verified8226_0277 (
    PriceSearch.Saved.insert state8226_0278 verified8226_0278 (
    PriceSearch.Saved.empty ledger8226 ranks8226)))))))))

theorem verified8226_0374 : state8226_0374.Tested ledger8226 ranks8226 :=
  saved8226_0374.completes state8226_0374 (by decide +kernel)

def state8226_0375 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,9,5)],[0,1,3,5,6,7],391667712⟩

private def saved8226_0375 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0359 verified8226_0359 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_0375 : state8226_0375.Tested ledger8226 ranks8226 :=
  saved8226_0375.completes state8226_0375 (by decide +kernel)

def state8226_0376 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,3,5)],[0,1,3,5,6,7],390008832⟩

private def saved8226_0376 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0356 verified8226_0356 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_0376 : state8226_0376.Tested ledger8226 ranks8226 :=
  saved8226_0376.completes state8226_0376 (by decide +kernel)

def state8226_0377 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,7,5)],[0,1,3,5,6,7],396152832⟩

private def saved8226_0377 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0357 verified8226_0357 (
    PriceSearch.Saved.insert state8226_0358 verified8226_0358 (
    PriceSearch.Saved.empty ledger8226 ranks8226))

theorem verified8226_0377 : state8226_0377.Tested ledger8226 ranks8226 :=
  saved8226_0377.completes state8226_0377 (by decide +kernel)

def state8226_0378 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,2,5)],[0,1,3,5,6,7],392097792⟩

private def saved8226_0378 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0361 verified8226_0361 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_0378 : state8226_0378.Tested ledger8226 ranks8226 :=
  saved8226_0378.completes state8226_0378 (by decide +kernel)

def state8226_0379 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,6,5)],[0,1,3,5,6,7],390746112⟩

private def saved8226_0379 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0362 verified8226_0362 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_0379 : state8226_0379.Tested ledger8226 ranks8226 :=
  saved8226_0379.completes state8226_0379 (by decide +kernel)

def state8226_0380 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,4,5)],[0,1,3,5,6,7],392404992⟩

private def saved8226_0380 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_0360 verified8226_0360 (
    PriceSearch.Saved.empty ledger8226 ranks8226)

theorem verified8226_0380 : state8226_0380.Tested ledger8226 ranks8226 :=
  saved8226_0380.completes state8226_0380 (by decide +kernel)

def state8226_0381 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,0,5)],[0,1,3,5,6,7],383496192⟩

theorem verified8226_0381 : state8226_0381.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0382 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,7,3)],[0,1,3,5,6,7],353943552⟩

theorem verified8226_0382 : state8226_0382.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0383 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,4,8)],[0,1,3,5,6,7],342945792⟩

theorem verified8226_0383 : state8226_0383.Tested ledger8226 ranks8226 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_0384 : PriceSearch.SearchPosition := ⟨6,12,[(2,1,3),(4,10,11)],[0,1,3,5,6,7],338353152⟩

theorem verified8226_0384 : state8226_0384.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0385 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,7,10)],[0,1,3,5,6,7],348874752⟩

theorem verified8226_0385 : state8226_0385.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0386 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,9)],[0,1,3,5,6,7],340826112⟩

theorem verified8226_0386 : state8226_0386.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0387 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,4,10)],[0,1,3,5,6,7],342423552⟩

theorem verified8226_0387 : state8226_0387.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0388 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,8,10)],[0,1,3,5,6,7],340303872⟩

theorem verified8226_0388 : state8226_0388.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0389 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,0)],[0,1,3,5,6,7],340856832⟩

theorem verified8226_0389 : state8226_0389.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0390 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,7,9)],[0,1,3,5,6,7],350871552⟩

theorem verified8226_0390 : state8226_0390.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0391 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,2)],[0,1,3,5,6,7],338737152⟩

theorem verified8226_0391 : state8226_0391.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0392 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,6)],[0,1,3,5,6,7],339689472⟩

theorem verified8226_0392 : state8226_0392.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0393 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,8,0)],[0,1,3,5,6,7],343990272⟩

theorem verified8226_0393 : state8226_0393.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0394 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,7,6)],[0,1,3,5,6,7],348721152⟩

theorem verified8226_0394 : state8226_0394.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0395 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,6,10)],[0,1,3,5,6,7],337016832⟩

theorem verified8226_0395 : state8226_0395.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0396 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,7,0)],[0,1,3,5,6,7],344420352⟩

theorem verified8226_0396 : state8226_0396.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0397 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,8,9)],[0,1,3,5,6,7],344174592⟩

theorem verified8226_0397 : state8226_0397.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0398 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,4,9)],[0,1,3,5,6,7],346324992⟩

theorem verified8226_0398 : state8226_0398.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0399 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,3)],[0,1,3,5,6,7],340211712⟩

theorem verified8226_0399 : state8226_0399.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0400 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,7,2)],[0,1,3,5,6,7],344051712⟩

theorem verified8226_0400 : state8226_0400.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0401 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,8)],[0,1,3,5,6,7],336402432⟩

theorem verified8226_0401 : state8226_0401.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0402 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,7,8)],[0,1,3,5,6,7],345034752⟩

theorem verified8226_0402 : state8226_0402.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0403 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,2,10)],[0,1,3,5,6,7],337969152⟩

theorem verified8226_0403 : state8226_0403.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0404 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,9,10)],[0,1,3,5,6,7],335880192⟩

theorem verified8226_0404 : state8226_0404.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0405 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,6,9)],[0,1,3,5,6,7],341778432⟩

theorem verified8226_0405 : state8226_0405.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0406 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,7,4)],[0,1,3,5,6,7],341901312⟩

theorem verified8226_0406 : state8226_0406.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0407 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,8,2)],[0,1,3,5,6,7],339996672⟩

theorem verified8226_0407 : state8226_0407.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0408 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,8,6)],[0,1,3,5,6,7],340119552⟩

theorem verified8226_0408 : state8226_0408.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0409 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,4,6)],[0,1,3,5,6,7],340611072⟩

theorem verified8226_0409 : state8226_0409.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0410 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,0,10)],[0,1,3,5,6,7],335849472⟩

theorem verified8226_0410 : state8226_0410.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0411 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,2,6)],[0,1,3,5,6,7],341594112⟩

theorem verified8226_0411 : state8226_0411.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0412 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,6,2)],[0,1,3,5,6,7],339689472⟩

theorem verified8226_0412 : state8226_0412.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0413 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,3,10)],[0,1,3,5,6,7],336494592⟩

theorem verified8226_0413 : state8226_0413.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0414 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,3,9)],[0,1,3,5,6,7],341839872⟩

theorem verified8226_0414 : state8226_0414.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0415 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,4,2)],[0,1,3,5,6,7],337784832⟩

theorem verified8226_0415 : state8226_0415.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0416 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,9,6)],[0,1,3,5,6,7],339505152⟩

theorem verified8226_0416 : state8226_0416.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0417 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,8,4)],[0,1,3,5,6,7],338706432⟩

theorem verified8226_0417 : state8226_0417.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0418 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,2,9)],[0,1,3,5,6,7],338890752⟩

theorem verified8226_0418 : state8226_0418.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0419 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,9,3)],[0,1,3,5,6,7],340611072⟩

theorem verified8226_0419 : state8226_0419.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0420 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,4,3)],[0,1,3,5,6,7],339935232⟩

theorem verified8226_0420 : state8226_0420.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0421 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,8,3)],[0,1,3,5,6,7],337600512⟩

theorem verified8226_0421 : state8226_0421.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0422 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,4,0)],[0,1,3,5,6,7],339259392⟩

theorem verified8226_0422 : state8226_0422.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0423 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,2,0)],[0,1,3,5,6,7],336187392⟩

theorem verified8226_0423 : state8226_0423.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0424 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,6,0)],[0,1,3,5,6,7],335757312⟩

theorem verified8226_0424 : state8226_0424.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0425 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,3,0)],[0,1,3,5,6,7],337354752⟩

theorem verified8226_0425 : state8226_0425.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0426 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,2,3)],[0,1,3,5,6,7],337354752⟩

theorem verified8226_0426 : state8226_0426.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0427 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,0,3)],[0,1,3,5,6,7],336064512⟩

theorem verified8226_0427 : state8226_0427.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0428 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,9,8)],[0,1,3,5,6,7],335327232⟩

theorem verified8226_0428 : state8226_0428.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0429 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,9,2)],[0,1,3,5,6,7],334712832⟩

theorem verified8226_0429 : state8226_0429.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0430 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,2,8)],[0,1,3,5,6,7],335327232⟩

theorem verified8226_0430 : state8226_0430.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0431 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,0,8)],[0,1,3,5,6,7],335081472⟩

theorem verified8226_0431 : state8226_0431.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0432 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,6,8)],[0,1,3,5,6,7],333545472⟩

theorem verified8226_0432 : state8226_0432.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0433 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,2,7)],[0,1,3,5,6,7],322240512⟩

theorem verified8226_0433 : state8226_0433.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0434 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,0,6)],[0,1,3,5,6,7],333422592⟩

theorem verified8226_0434 : state8226_0434.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0435 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,3,8)],[0,1,3,5,6,7],329981952⟩

theorem verified8226_0435 : state8226_0435.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0436 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,6,3)],[0,1,3,5,6,7],333545472⟩

theorem verified8226_0436 : state8226_0436.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0437 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,9,4)],[0,1,3,5,6,7],333238272⟩

theorem verified8226_0437 : state8226_0437.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0438 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,0,7)],[0,1,3,5,6,7],318369792⟩

theorem verified8226_0438 : state8226_0438.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0439 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,3,2)],[0,1,3,5,6,7],334405632⟩

theorem verified8226_0439 : state8226_0439.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0440 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,4)],[0,1,3,5,6,7],334282752⟩

theorem verified8226_0440 : state8226_0440.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0441 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,0,2)],[0,1,3,5,6,7],331948032⟩

theorem verified8226_0441 : state8226_0441.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0442 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,4,7)],[0,1,3,5,6,7],328998912⟩

theorem verified8226_0442 : state8226_0442.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0443 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,3,7)],[0,1,3,5,6,7],329183232⟩

theorem verified8226_0443 : state8226_0443.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0444 : PriceSearch.SearchPosition := ⟨6,11,[(2,1,3),(4,10,7)],[0,1,3,5,6,7],327831552⟩

theorem verified8226_0444 : state8226_0444.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0445 : PriceSearch.SearchPosition := ⟨6,10,[(2,1,3),(4,3,6)],[0,1,3,5,6,7],332500992⟩

theorem verified8226_0445 : state8226_0445.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0446 : PriceSearch.SearchPosition := ⟨4,10,[(2,1,0),(7,0,6),(5,0,8),(4,1,5)],[0,1,3,6],880238592⟩

theorem verified8226_0446 : state8226_0446.Tested ledger8226 ranks8226 :=
  by decide +kernel

def state8226_0447 : PriceSearch.SearchPosition := ⟨4,11,[(2,1,0),(7,0,6),(5,0,8),(4,1,10)],[0,1,3,6],829283328⟩

theorem verified8226_0447 : state8226_0447.Tested ledger8226 ranks8226 :=
  by decide +kernel

end Levine.BookPair.PriceChecks.Subtrees
