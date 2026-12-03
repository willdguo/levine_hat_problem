import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part084
import Levine.BookPairPriceArithmetic.Part085
import Levine.BookPairPriceChecks.Group050
import Levine.BookPairPriceChecks.Group052
import Levine.BookPairPriceChecks.Suffix085_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8349 : (catalogue 8349).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8349 (catalogue 8349) (by decide +kernel)
    PriceChecks.covered8349 PriceArithmetic.numeric8349

private theorem accepted8351 : (catalogue 8351).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8351 (catalogue 8351) (by decide +kernel)
    PriceChecks.covered8351 PriceArithmetic.numeric8351

private theorem accepted8352 : (catalogue 8352).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8352 (catalogue 8352) (by decide +kernel)
    PriceChecks.covered8352 PriceArithmetic.numeric8352

private theorem accepted8353 : (catalogue 8353).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8353 (catalogue 8353) (by decide +kernel)
    PriceChecks.covered8353 PriceArithmetic.numeric8353

private theorem accepted8357 : (catalogue 8357).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8357 (catalogue 8357) (by decide +kernel)
    PriceChecks.covered8357 PriceArithmetic.numeric8357

private theorem accepted8359 : (catalogue 8359).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8359 (catalogue 8359) (by decide +kernel)
    PriceChecks.covered8359 PriceArithmetic.numeric8359

private theorem accepted8361 : (catalogue 8361).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8361 (catalogue 8361) (by decide +kernel)
    PriceChecks.covered8361 PriceArithmetic.numeric8361

private theorem accepted8363 : (catalogue 8363).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8363 (catalogue 8363) (by decide +kernel)
    PriceChecks.covered8363 PriceArithmetic.numeric8363

private theorem accepted8366 : (catalogue 8366).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8366 (catalogue 8366) (by decide +kernel)
    PriceChecks.covered8366 PriceArithmetic.numeric8366

private theorem accepted8367 : (catalogue 8367).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8367 (catalogue 8367) (by decide +kernel)
    PriceChecks.covered8367 PriceArithmetic.numeric8367

private theorem accepted8369 : (catalogue 8369).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8369 (catalogue 8369) (by decide +kernel)
    PriceChecks.covered8369 PriceArithmetic.numeric8369

theorem pricePart48 (i : Fin 11) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (768+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 768)=8349 := by decide +kernel
    exact eq.symm ▸ accepted8349
  · have eq : Disposition.positive (Fin.ofNat 779 769)=8351 := by decide +kernel
    exact eq.symm ▸ accepted8351
  · have eq : Disposition.positive (Fin.ofNat 779 770)=8352 := by decide +kernel
    exact eq.symm ▸ accepted8352
  · have eq : Disposition.positive (Fin.ofNat 779 771)=8353 := by decide +kernel
    exact eq.symm ▸ accepted8353
  · have eq : Disposition.positive (Fin.ofNat 779 772)=8357 := by decide +kernel
    exact eq.symm ▸ accepted8357
  · have eq : Disposition.positive (Fin.ofNat 779 773)=8359 := by decide +kernel
    exact eq.symm ▸ accepted8359
  · have eq : Disposition.positive (Fin.ofNat 779 774)=8361 := by decide +kernel
    exact eq.symm ▸ accepted8361
  · have eq : Disposition.positive (Fin.ofNat 779 775)=8363 := by decide +kernel
    exact eq.symm ▸ accepted8363
  · have eq : Disposition.positive (Fin.ofNat 779 776)=8366 := by decide +kernel
    exact eq.symm ▸ accepted8366
  · have eq : Disposition.positive (Fin.ofNat 779 777)=8367 := by decide +kernel
    exact eq.symm ▸ accepted8367
  · have eq : Disposition.positive (Fin.ofNat 779 778)=8369 := by decide +kernel
    exact eq.symm ▸ accepted8369

end Levine.BookPair
