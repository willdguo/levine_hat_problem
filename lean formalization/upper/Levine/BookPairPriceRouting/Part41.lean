import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part062
import Levine.BookPairPriceArithmetic.Part064
import Levine.BookPairPriceArithmetic.Part066
import Levine.BookPairPriceArithmetic.Part068
import Levine.BookPairPriceArithmetic.Part069
import Levine.BookPairPriceArithmetic.Part070
import Levine.BookPairPriceArithmetic.Part071
import Levine.BookPairPriceChecks.Group032
import Levine.BookPairPriceChecks.Group038
import Levine.BookPairPriceChecks.Group039
import Levine.BookPairPriceChecks.Group040
import Levine.BookPairPriceChecks.Group041
import Levine.BookPairPriceChecks.Group042
import Levine.BookPairPriceChecks.Group043
import Levine.BookPairPriceChecks.Single062_00
import Levine.BookPairPriceChecks.Single066_00
import Levine.BookPairPriceChecks.Single068_00
import Levine.BookPairPriceChecks.Single069_00
import Levine.BookPairPriceChecks.Single070_00
import Levine.BookPairPriceChecks.Single071_00
import Levine.BookPairPriceChecks.Suffix061_00
import Levine.BookPairPriceChecks.Suffix062_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted5836 : (catalogue 5836).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5836 (catalogue 5836) (by decide +kernel)
    PriceChecks.covered5836 PriceArithmetic.numeric5836

private theorem accepted5838 : (catalogue 5838).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5838 (catalogue 5838) (by decide +kernel)
    PriceChecks.covered5838 PriceArithmetic.numeric5838

private theorem accepted5852 : (catalogue 5852).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5852 (catalogue 5852) (by decide +kernel)
    PriceChecks.covered5852 PriceArithmetic.numeric5852

private theorem accepted5904 : (catalogue 5904).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5904 (catalogue 5904) (by decide +kernel)
    PriceChecks.covered5904 PriceArithmetic.numeric5904

private theorem accepted5950 : (catalogue 5950).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5950 (catalogue 5950) (by decide +kernel)
    PriceChecks.covered5950 PriceArithmetic.numeric5950

private theorem accepted5952 : (catalogue 5952).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5952 (catalogue 5952) (by decide +kernel)
    PriceChecks.covered5952 PriceArithmetic.numeric5952

private theorem accepted5975 : (catalogue 5975).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5975 (catalogue 5975) (by decide +kernel)
    PriceChecks.covered5975 PriceArithmetic.numeric5975

private theorem accepted6019 : (catalogue 6019).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6019 (catalogue 6019) (by decide +kernel)
    PriceChecks.covered6019 PriceArithmetic.numeric6019

private theorem accepted6061 : (catalogue 6061).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6061 (catalogue 6061) (by decide +kernel)
    PriceChecks.covered6061 PriceArithmetic.numeric6061

private theorem accepted6084 : (catalogue 6084).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6084 (catalogue 6084) (by decide +kernel)
    PriceChecks.covered6084 PriceArithmetic.numeric6084

private theorem accepted6112 : (catalogue 6112).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6112 (catalogue 6112) (by decide +kernel)
    PriceChecks.covered6112 PriceArithmetic.numeric6112

private theorem accepted6113 : (catalogue 6113).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6113 (catalogue 6113) (by decide +kernel)
    PriceChecks.covered6113 PriceArithmetic.numeric6113

private theorem accepted6127 : (catalogue 6127).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6127 (catalogue 6127) (by decide +kernel)
    PriceChecks.covered6127 PriceArithmetic.numeric6127

private theorem accepted6171 : (catalogue 6171).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6171 (catalogue 6171) (by decide +kernel)
    PriceChecks.covered6171 PriceArithmetic.numeric6171

private theorem accepted6178 : (catalogue 6178).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6178 (catalogue 6178) (by decide +kernel)
    PriceChecks.covered6178 PriceArithmetic.numeric6178

private theorem accepted6183 : (catalogue 6183).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6183 (catalogue 6183) (by decide +kernel)
    PriceChecks.covered6183 PriceArithmetic.numeric6183

theorem pricePart36 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (576+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 576)=5836 := by decide +kernel
    exact eq.symm ▸ accepted5836
  · have eq : Disposition.positive (Fin.ofNat 779 577)=5838 := by decide +kernel
    exact eq.symm ▸ accepted5838
  · have eq : Disposition.positive (Fin.ofNat 779 578)=5852 := by decide +kernel
    exact eq.symm ▸ accepted5852
  · have eq : Disposition.positive (Fin.ofNat 779 579)=5904 := by decide +kernel
    exact eq.symm ▸ accepted5904
  · have eq : Disposition.positive (Fin.ofNat 779 580)=5950 := by decide +kernel
    exact eq.symm ▸ accepted5950
  · have eq : Disposition.positive (Fin.ofNat 779 581)=5952 := by decide +kernel
    exact eq.symm ▸ accepted5952
  · have eq : Disposition.positive (Fin.ofNat 779 582)=5975 := by decide +kernel
    exact eq.symm ▸ accepted5975
  · have eq : Disposition.positive (Fin.ofNat 779 583)=6019 := by decide +kernel
    exact eq.symm ▸ accepted6019
  · have eq : Disposition.positive (Fin.ofNat 779 584)=6061 := by decide +kernel
    exact eq.symm ▸ accepted6061
  · have eq : Disposition.positive (Fin.ofNat 779 585)=6084 := by decide +kernel
    exact eq.symm ▸ accepted6084
  · have eq : Disposition.positive (Fin.ofNat 779 586)=6112 := by decide +kernel
    exact eq.symm ▸ accepted6112
  · have eq : Disposition.positive (Fin.ofNat 779 587)=6113 := by decide +kernel
    exact eq.symm ▸ accepted6113
  · have eq : Disposition.positive (Fin.ofNat 779 588)=6127 := by decide +kernel
    exact eq.symm ▸ accepted6127
  · have eq : Disposition.positive (Fin.ofNat 779 589)=6171 := by decide +kernel
    exact eq.symm ▸ accepted6171
  · have eq : Disposition.positive (Fin.ofNat 779 590)=6178 := by decide +kernel
    exact eq.symm ▸ accepted6178
  · have eq : Disposition.positive (Fin.ofNat 779 591)=6183 := by decide +kernel
    exact eq.symm ▸ accepted6183

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted6185 : (catalogue 6185).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6185 (catalogue 6185) (by decide +kernel)
    PriceChecks.covered6185 PriceArithmetic.numeric6185

private theorem accepted6189 : (catalogue 6189).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6189 (catalogue 6189) (by decide +kernel)
    PriceChecks.covered6189 PriceArithmetic.numeric6189

private theorem accepted6191 : (catalogue 6191).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6191 (catalogue 6191) (by decide +kernel)
    PriceChecks.covered6191 PriceArithmetic.numeric6191

private theorem accepted6193 : (catalogue 6193).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6193 (catalogue 6193) (by decide +kernel)
    PriceChecks.covered6193 PriceArithmetic.numeric6193

private theorem accepted6225 : (catalogue 6225).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6225 (catalogue 6225) (by decide +kernel)
    PriceChecks.covered6225 PriceArithmetic.numeric6225

private theorem accepted6771 : (catalogue 6771).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6771 (catalogue 6771) (by decide +kernel)
    PriceChecks.covered6771 PriceArithmetic.numeric6771

private theorem accepted6934 : (catalogue 6934).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6934 (catalogue 6934) (by decide +kernel)
    PriceChecks.covered6934 PriceArithmetic.numeric6934

private theorem accepted6988 : (catalogue 6988).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6988 (catalogue 6988) (by decide +kernel)
    PriceChecks.covered6988 PriceArithmetic.numeric6988

private theorem accepted7008 : (catalogue 7008).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7008 (catalogue 7008) (by decide +kernel)
    PriceChecks.covered7008 PriceArithmetic.numeric7008

private theorem accepted7054 : (catalogue 7054).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7054 (catalogue 7054) (by decide +kernel)
    PriceChecks.covered7054 PriceArithmetic.numeric7054

private theorem accepted7055 : (catalogue 7055).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7055 (catalogue 7055) (by decide +kernel)
    PriceChecks.covered7055 PriceArithmetic.numeric7055

private theorem accepted7057 : (catalogue 7057).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7057 (catalogue 7057) (by decide +kernel)
    PriceChecks.covered7057 PriceArithmetic.numeric7057

private theorem accepted7059 : (catalogue 7059).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7059 (catalogue 7059) (by decide +kernel)
    PriceChecks.covered7059 PriceArithmetic.numeric7059

private theorem accepted7061 : (catalogue 7061).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7061 (catalogue 7061) (by decide +kernel)
    PriceChecks.covered7061 PriceArithmetic.numeric7061

private theorem accepted7063 : (catalogue 7063).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7063 (catalogue 7063) (by decide +kernel)
    PriceChecks.covered7063 PriceArithmetic.numeric7063

private theorem accepted7065 : (catalogue 7065).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7065 (catalogue 7065) (by decide +kernel)
    PriceChecks.covered7065 PriceArithmetic.numeric7065

theorem pricePart37 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (592+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 592)=6185 := by decide +kernel
    exact eq.symm ▸ accepted6185
  · have eq : Disposition.positive (Fin.ofNat 779 593)=6189 := by decide +kernel
    exact eq.symm ▸ accepted6189
  · have eq : Disposition.positive (Fin.ofNat 779 594)=6191 := by decide +kernel
    exact eq.symm ▸ accepted6191
  · have eq : Disposition.positive (Fin.ofNat 779 595)=6193 := by decide +kernel
    exact eq.symm ▸ accepted6193
  · have eq : Disposition.positive (Fin.ofNat 779 596)=6225 := by decide +kernel
    exact eq.symm ▸ accepted6225
  · have eq : Disposition.positive (Fin.ofNat 779 597)=6771 := by decide +kernel
    exact eq.symm ▸ accepted6771
  · have eq : Disposition.positive (Fin.ofNat 779 598)=6934 := by decide +kernel
    exact eq.symm ▸ accepted6934
  · have eq : Disposition.positive (Fin.ofNat 779 599)=6988 := by decide +kernel
    exact eq.symm ▸ accepted6988
  · have eq : Disposition.positive (Fin.ofNat 779 600)=7008 := by decide +kernel
    exact eq.symm ▸ accepted7008
  · have eq : Disposition.positive (Fin.ofNat 779 601)=7054 := by decide +kernel
    exact eq.symm ▸ accepted7054
  · have eq : Disposition.positive (Fin.ofNat 779 602)=7055 := by decide +kernel
    exact eq.symm ▸ accepted7055
  · have eq : Disposition.positive (Fin.ofNat 779 603)=7057 := by decide +kernel
    exact eq.symm ▸ accepted7057
  · have eq : Disposition.positive (Fin.ofNat 779 604)=7059 := by decide +kernel
    exact eq.symm ▸ accepted7059
  · have eq : Disposition.positive (Fin.ofNat 779 605)=7061 := by decide +kernel
    exact eq.symm ▸ accepted7061
  · have eq : Disposition.positive (Fin.ofNat 779 606)=7063 := by decide +kernel
    exact eq.symm ▸ accepted7063
  · have eq : Disposition.positive (Fin.ofNat 779 607)=7065 := by decide +kernel
    exact eq.symm ▸ accepted7065

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted7067 : (catalogue 7067).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7067 (catalogue 7067) (by decide +kernel)
    PriceChecks.covered7067 PriceArithmetic.numeric7067

private theorem accepted7069 : (catalogue 7069).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7069 (catalogue 7069) (by decide +kernel)
    PriceChecks.covered7069 PriceArithmetic.numeric7069

private theorem accepted7260 : (catalogue 7260).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7260 (catalogue 7260) (by decide +kernel)
    PriceChecks.covered7260 PriceArithmetic.numeric7260

private theorem accepted7366 : (catalogue 7366).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7366 (catalogue 7366) (by decide +kernel)
    PriceChecks.covered7366 PriceArithmetic.numeric7366

private theorem accepted7641 : (catalogue 7641).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7641 (catalogue 7641) (by decide +kernel)
    PriceChecks.covered7641 PriceArithmetic.numeric7641

private theorem accepted7655 : (catalogue 7655).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7655 (catalogue 7655) (by decide +kernel)
    PriceChecks.covered7655 PriceArithmetic.numeric7655

private theorem accepted7707 : (catalogue 7707).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7707 (catalogue 7707) (by decide +kernel)
    PriceChecks.covered7707 PriceArithmetic.numeric7707

private theorem accepted7755 : (catalogue 7755).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7755 (catalogue 7755) (by decide +kernel)
    PriceChecks.covered7755 PriceArithmetic.numeric7755

private theorem accepted7778 : (catalogue 7778).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7778 (catalogue 7778) (by decide +kernel)
    PriceChecks.covered7778 PriceArithmetic.numeric7778

private theorem accepted7822 : (catalogue 7822).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7822 (catalogue 7822) (by decide +kernel)
    PriceChecks.covered7822 PriceArithmetic.numeric7822

private theorem accepted7864 : (catalogue 7864).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7864 (catalogue 7864) (by decide +kernel)
    PriceChecks.covered7864 PriceArithmetic.numeric7864

private theorem accepted7887 : (catalogue 7887).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7887 (catalogue 7887) (by decide +kernel)
    PriceChecks.covered7887 PriceArithmetic.numeric7887

private theorem accepted7892 : (catalogue 7892).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7892 (catalogue 7892) (by decide +kernel)
    PriceChecks.covered7892 PriceArithmetic.numeric7892

private theorem accepted7893 : (catalogue 7893).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7893 (catalogue 7893) (by decide +kernel)
    PriceChecks.covered7893 PriceArithmetic.numeric7893

private theorem accepted7919 : (catalogue 7919).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7919 (catalogue 7919) (by decide +kernel)
    PriceChecks.covered7919 PriceArithmetic.numeric7919

private theorem accepted7946 : (catalogue 7946).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7946 (catalogue 7946) (by decide +kernel)
    PriceChecks.covered7946 PriceArithmetic.numeric7946

theorem pricePart38 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (608+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 608)=7067 := by decide +kernel
    exact eq.symm ▸ accepted7067
  · have eq : Disposition.positive (Fin.ofNat 779 609)=7069 := by decide +kernel
    exact eq.symm ▸ accepted7069
  · have eq : Disposition.positive (Fin.ofNat 779 610)=7260 := by decide +kernel
    exact eq.symm ▸ accepted7260
  · have eq : Disposition.positive (Fin.ofNat 779 611)=7366 := by decide +kernel
    exact eq.symm ▸ accepted7366
  · have eq : Disposition.positive (Fin.ofNat 779 612)=7641 := by decide +kernel
    exact eq.symm ▸ accepted7641
  · have eq : Disposition.positive (Fin.ofNat 779 613)=7655 := by decide +kernel
    exact eq.symm ▸ accepted7655
  · have eq : Disposition.positive (Fin.ofNat 779 614)=7707 := by decide +kernel
    exact eq.symm ▸ accepted7707
  · have eq : Disposition.positive (Fin.ofNat 779 615)=7755 := by decide +kernel
    exact eq.symm ▸ accepted7755
  · have eq : Disposition.positive (Fin.ofNat 779 616)=7778 := by decide +kernel
    exact eq.symm ▸ accepted7778
  · have eq : Disposition.positive (Fin.ofNat 779 617)=7822 := by decide +kernel
    exact eq.symm ▸ accepted7822
  · have eq : Disposition.positive (Fin.ofNat 779 618)=7864 := by decide +kernel
    exact eq.symm ▸ accepted7864
  · have eq : Disposition.positive (Fin.ofNat 779 619)=7887 := by decide +kernel
    exact eq.symm ▸ accepted7887
  · have eq : Disposition.positive (Fin.ofNat 779 620)=7892 := by decide +kernel
    exact eq.symm ▸ accepted7892
  · have eq : Disposition.positive (Fin.ofNat 779 621)=7893 := by decide +kernel
    exact eq.symm ▸ accepted7893
  · have eq : Disposition.positive (Fin.ofNat 779 622)=7919 := by decide +kernel
    exact eq.symm ▸ accepted7919
  · have eq : Disposition.positive (Fin.ofNat 779 623)=7946 := by decide +kernel
    exact eq.symm ▸ accepted7946

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted7947 : (catalogue 7947).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7947 (catalogue 7947) (by decide +kernel)
    PriceChecks.covered7947 PriceArithmetic.numeric7947

private theorem accepted7958 : (catalogue 7958).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7958 (catalogue 7958) (by decide +kernel)
    PriceChecks.covered7958 PriceArithmetic.numeric7958

private theorem accepted8000 : (catalogue 8000).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8000 (catalogue 8000) (by decide +kernel)
    PriceChecks.covered8000 PriceArithmetic.numeric8000

private theorem accepted8023 : (catalogue 8023).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8023 (catalogue 8023) (by decide +kernel)
    PriceChecks.covered8023 PriceArithmetic.numeric8023

private theorem accepted8024 : (catalogue 8024).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8024 (catalogue 8024) (by decide +kernel)
    PriceChecks.covered8024 PriceArithmetic.numeric8024

private theorem accepted8050 : (catalogue 8050).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8050 (catalogue 8050) (by decide +kernel)
    PriceChecks.covered8050 PriceArithmetic.numeric8050

private theorem accepted8077 : (catalogue 8077).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8077 (catalogue 8077) (by decide +kernel)
    PriceChecks.covered8077 PriceArithmetic.numeric8077

private theorem accepted8078 : (catalogue 8078).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8078 (catalogue 8078) (by decide +kernel)
    PriceChecks.covered8078 PriceArithmetic.numeric8078

private theorem accepted8089 : (catalogue 8089).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8089 (catalogue 8089) (by decide +kernel)
    PriceChecks.covered8089 PriceArithmetic.numeric8089

private theorem accepted8131 : (catalogue 8131).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8131 (catalogue 8131) (by decide +kernel)
    PriceChecks.covered8131 PriceArithmetic.numeric8131

private theorem accepted8132 : (catalogue 8132).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8132 (catalogue 8132) (by decide +kernel)
    PriceChecks.covered8132 PriceArithmetic.numeric8132

private theorem accepted8133 : (catalogue 8133).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8133 (catalogue 8133) (by decide +kernel)
    PriceChecks.covered8133 PriceArithmetic.numeric8133

private theorem accepted8134 : (catalogue 8134).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8134 (catalogue 8134) (by decide +kernel)
    PriceChecks.covered8134 PriceArithmetic.numeric8134

private theorem accepted8135 : (catalogue 8135).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8135 (catalogue 8135) (by decide +kernel)
    PriceChecks.covered8135 PriceArithmetic.numeric8135

private theorem accepted8136 : (catalogue 8136).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8136 (catalogue 8136) (by decide +kernel)
    PriceChecks.covered8136 PriceArithmetic.numeric8136

private theorem accepted8137 : (catalogue 8137).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8137 (catalogue 8137) (by decide +kernel)
    PriceChecks.covered8137 PriceArithmetic.numeric8137

theorem pricePart39 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (624+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 624)=7947 := by decide +kernel
    exact eq.symm ▸ accepted7947
  · have eq : Disposition.positive (Fin.ofNat 779 625)=7958 := by decide +kernel
    exact eq.symm ▸ accepted7958
  · have eq : Disposition.positive (Fin.ofNat 779 626)=8000 := by decide +kernel
    exact eq.symm ▸ accepted8000
  · have eq : Disposition.positive (Fin.ofNat 779 627)=8023 := by decide +kernel
    exact eq.symm ▸ accepted8023
  · have eq : Disposition.positive (Fin.ofNat 779 628)=8024 := by decide +kernel
    exact eq.symm ▸ accepted8024
  · have eq : Disposition.positive (Fin.ofNat 779 629)=8050 := by decide +kernel
    exact eq.symm ▸ accepted8050
  · have eq : Disposition.positive (Fin.ofNat 779 630)=8077 := by decide +kernel
    exact eq.symm ▸ accepted8077
  · have eq : Disposition.positive (Fin.ofNat 779 631)=8078 := by decide +kernel
    exact eq.symm ▸ accepted8078
  · have eq : Disposition.positive (Fin.ofNat 779 632)=8089 := by decide +kernel
    exact eq.symm ▸ accepted8089
  · have eq : Disposition.positive (Fin.ofNat 779 633)=8131 := by decide +kernel
    exact eq.symm ▸ accepted8131
  · have eq : Disposition.positive (Fin.ofNat 779 634)=8132 := by decide +kernel
    exact eq.symm ▸ accepted8132
  · have eq : Disposition.positive (Fin.ofNat 779 635)=8133 := by decide +kernel
    exact eq.symm ▸ accepted8133
  · have eq : Disposition.positive (Fin.ofNat 779 636)=8134 := by decide +kernel
    exact eq.symm ▸ accepted8134
  · have eq : Disposition.positive (Fin.ofNat 779 637)=8135 := by decide +kernel
    exact eq.symm ▸ accepted8135
  · have eq : Disposition.positive (Fin.ofNat 779 638)=8136 := by decide +kernel
    exact eq.symm ▸ accepted8136
  · have eq : Disposition.positive (Fin.ofNat 779 639)=8137 := by decide +kernel
    exact eq.symm ▸ accepted8137

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8138 : (catalogue 8138).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8138 (catalogue 8138) (by decide +kernel)
    PriceChecks.covered8138 PriceArithmetic.numeric8138

private theorem accepted8139 : (catalogue 8139).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8139 (catalogue 8139) (by decide +kernel)
    PriceChecks.covered8139 PriceArithmetic.numeric8139

private theorem accepted8140 : (catalogue 8140).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8140 (catalogue 8140) (by decide +kernel)
    PriceChecks.covered8140 PriceArithmetic.numeric8140

private theorem accepted8141 : (catalogue 8141).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8141 (catalogue 8141) (by decide +kernel)
    PriceChecks.covered8141 PriceArithmetic.numeric8141

private theorem accepted8142 : (catalogue 8142).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8142 (catalogue 8142) (by decide +kernel)
    PriceChecks.covered8142 PriceArithmetic.numeric8142

private theorem accepted8143 : (catalogue 8143).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8143 (catalogue 8143) (by decide +kernel)
    PriceChecks.covered8143 PriceArithmetic.numeric8143

private theorem accepted8144 : (catalogue 8144).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8144 (catalogue 8144) (by decide +kernel)
    PriceChecks.covered8144 PriceArithmetic.numeric8144

private theorem accepted8145 : (catalogue 8145).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8145 (catalogue 8145) (by decide +kernel)
    PriceChecks.covered8145 PriceArithmetic.numeric8145

private theorem accepted8146 : (catalogue 8146).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8146 (catalogue 8146) (by decide +kernel)
    PriceChecks.covered8146 PriceArithmetic.numeric8146

private theorem accepted8147 : (catalogue 8147).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8147 (catalogue 8147) (by decide +kernel)
    PriceChecks.covered8147 PriceArithmetic.numeric8147

private theorem accepted8148 : (catalogue 8148).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8148 (catalogue 8148) (by decide +kernel)
    PriceChecks.covered8148 PriceArithmetic.numeric8148

private theorem accepted8151 : (catalogue 8151).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8151 (catalogue 8151) (by decide +kernel)
    PriceChecks.covered8151 PriceArithmetic.numeric8151

private theorem accepted8152 : (catalogue 8152).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8152 (catalogue 8152) (by decide +kernel)
    PriceChecks.covered8152 PriceArithmetic.numeric8152

private theorem accepted8154 : (catalogue 8154).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8154 (catalogue 8154) (by decide +kernel)
    PriceChecks.covered8154 PriceArithmetic.numeric8154

private theorem accepted8155 : (catalogue 8155).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8155 (catalogue 8155) (by decide +kernel)
    PriceChecks.covered8155 PriceArithmetic.numeric8155

private theorem accepted8156 : (catalogue 8156).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8156 (catalogue 8156) (by decide +kernel)
    PriceChecks.covered8156 PriceArithmetic.numeric8156

theorem pricePart40 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (640+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 640)=8138 := by decide +kernel
    exact eq.symm ▸ accepted8138
  · have eq : Disposition.positive (Fin.ofNat 779 641)=8139 := by decide +kernel
    exact eq.symm ▸ accepted8139
  · have eq : Disposition.positive (Fin.ofNat 779 642)=8140 := by decide +kernel
    exact eq.symm ▸ accepted8140
  · have eq : Disposition.positive (Fin.ofNat 779 643)=8141 := by decide +kernel
    exact eq.symm ▸ accepted8141
  · have eq : Disposition.positive (Fin.ofNat 779 644)=8142 := by decide +kernel
    exact eq.symm ▸ accepted8142
  · have eq : Disposition.positive (Fin.ofNat 779 645)=8143 := by decide +kernel
    exact eq.symm ▸ accepted8143
  · have eq : Disposition.positive (Fin.ofNat 779 646)=8144 := by decide +kernel
    exact eq.symm ▸ accepted8144
  · have eq : Disposition.positive (Fin.ofNat 779 647)=8145 := by decide +kernel
    exact eq.symm ▸ accepted8145
  · have eq : Disposition.positive (Fin.ofNat 779 648)=8146 := by decide +kernel
    exact eq.symm ▸ accepted8146
  · have eq : Disposition.positive (Fin.ofNat 779 649)=8147 := by decide +kernel
    exact eq.symm ▸ accepted8147
  · have eq : Disposition.positive (Fin.ofNat 779 650)=8148 := by decide +kernel
    exact eq.symm ▸ accepted8148
  · have eq : Disposition.positive (Fin.ofNat 779 651)=8151 := by decide +kernel
    exact eq.symm ▸ accepted8151
  · have eq : Disposition.positive (Fin.ofNat 779 652)=8152 := by decide +kernel
    exact eq.symm ▸ accepted8152
  · have eq : Disposition.positive (Fin.ofNat 779 653)=8154 := by decide +kernel
    exact eq.symm ▸ accepted8154
  · have eq : Disposition.positive (Fin.ofNat 779 654)=8155 := by decide +kernel
    exact eq.symm ▸ accepted8155
  · have eq : Disposition.positive (Fin.ofNat 779 655)=8156 := by decide +kernel
    exact eq.symm ▸ accepted8156

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8157 : (catalogue 8157).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8157 (catalogue 8157) (by decide +kernel)
    PriceChecks.covered8157 PriceArithmetic.numeric8157

private theorem accepted8158 : (catalogue 8158).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8158 (catalogue 8158) (by decide +kernel)
    PriceChecks.covered8158 PriceArithmetic.numeric8158

private theorem accepted8159 : (catalogue 8159).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8159 (catalogue 8159) (by decide +kernel)
    PriceChecks.covered8159 PriceArithmetic.numeric8159

private theorem accepted8161 : (catalogue 8161).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8161 (catalogue 8161) (by decide +kernel)
    PriceChecks.covered8161 PriceArithmetic.numeric8161

private theorem accepted8162 : (catalogue 8162).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8162 (catalogue 8162) (by decide +kernel)
    PriceChecks.covered8162 PriceArithmetic.numeric8162

private theorem accepted8163 : (catalogue 8163).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8163 (catalogue 8163) (by decide +kernel)
    PriceChecks.covered8163 PriceArithmetic.numeric8163

private theorem accepted8166 : (catalogue 8166).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8166 (catalogue 8166) (by decide +kernel)
    PriceChecks.covered8166 PriceArithmetic.numeric8166

private theorem accepted8167 : (catalogue 8167).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8167 (catalogue 8167) (by decide +kernel)
    PriceChecks.covered8167 PriceArithmetic.numeric8167

private theorem accepted8170 : (catalogue 8170).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8170 (catalogue 8170) (by decide +kernel)
    PriceChecks.covered8170 PriceArithmetic.numeric8170

private theorem accepted8171 : (catalogue 8171).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8171 (catalogue 8171) (by decide +kernel)
    PriceChecks.covered8171 PriceArithmetic.numeric8171

private theorem accepted8180 : (catalogue 8180).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8180 (catalogue 8180) (by decide +kernel)
    PriceChecks.covered8180 PriceArithmetic.numeric8180

private theorem accepted8191 : (catalogue 8191).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8191 (catalogue 8191) (by decide +kernel)
    PriceChecks.covered8191 PriceArithmetic.numeric8191

private theorem accepted8193 : (catalogue 8193).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8193 (catalogue 8193) (by decide +kernel)
    PriceChecks.covered8193 PriceArithmetic.numeric8193

private theorem accepted8195 : (catalogue 8195).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8195 (catalogue 8195) (by decide +kernel)
    PriceChecks.covered8195 PriceArithmetic.numeric8195

private theorem accepted8196 : (catalogue 8196).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8196 (catalogue 8196) (by decide +kernel)
    PriceChecks.covered8196 PriceArithmetic.numeric8196

private theorem accepted8197 : (catalogue 8197).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8197 (catalogue 8197) (by decide +kernel)
    PriceChecks.covered8197 PriceArithmetic.numeric8197

theorem pricePart41 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (656+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 656)=8157 := by decide +kernel
    exact eq.symm ▸ accepted8157
  · have eq : Disposition.positive (Fin.ofNat 779 657)=8158 := by decide +kernel
    exact eq.symm ▸ accepted8158
  · have eq : Disposition.positive (Fin.ofNat 779 658)=8159 := by decide +kernel
    exact eq.symm ▸ accepted8159
  · have eq : Disposition.positive (Fin.ofNat 779 659)=8161 := by decide +kernel
    exact eq.symm ▸ accepted8161
  · have eq : Disposition.positive (Fin.ofNat 779 660)=8162 := by decide +kernel
    exact eq.symm ▸ accepted8162
  · have eq : Disposition.positive (Fin.ofNat 779 661)=8163 := by decide +kernel
    exact eq.symm ▸ accepted8163
  · have eq : Disposition.positive (Fin.ofNat 779 662)=8166 := by decide +kernel
    exact eq.symm ▸ accepted8166
  · have eq : Disposition.positive (Fin.ofNat 779 663)=8167 := by decide +kernel
    exact eq.symm ▸ accepted8167
  · have eq : Disposition.positive (Fin.ofNat 779 664)=8170 := by decide +kernel
    exact eq.symm ▸ accepted8170
  · have eq : Disposition.positive (Fin.ofNat 779 665)=8171 := by decide +kernel
    exact eq.symm ▸ accepted8171
  · have eq : Disposition.positive (Fin.ofNat 779 666)=8180 := by decide +kernel
    exact eq.symm ▸ accepted8180
  · have eq : Disposition.positive (Fin.ofNat 779 667)=8191 := by decide +kernel
    exact eq.symm ▸ accepted8191
  · have eq : Disposition.positive (Fin.ofNat 779 668)=8193 := by decide +kernel
    exact eq.symm ▸ accepted8193
  · have eq : Disposition.positive (Fin.ofNat 779 669)=8195 := by decide +kernel
    exact eq.symm ▸ accepted8195
  · have eq : Disposition.positive (Fin.ofNat 779 670)=8196 := by decide +kernel
    exact eq.symm ▸ accepted8196
  · have eq : Disposition.positive (Fin.ofNat 779 671)=8197 := by decide +kernel
    exact eq.symm ▸ accepted8197

end Levine.BookPair
