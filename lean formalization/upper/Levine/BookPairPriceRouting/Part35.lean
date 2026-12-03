import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part052
import Levine.BookPairPriceArithmetic.Part053
import Levine.BookPairPriceArithmetic.Part054
import Levine.BookPairPriceArithmetic.Part055
import Levine.BookPairPriceArithmetic.Part057
import Levine.BookPairPriceArithmetic.Part058
import Levine.BookPairPriceArithmetic.Part059
import Levine.BookPairPriceArithmetic.Part060
import Levine.BookPairPriceArithmetic.Row3385
import Levine.BookPairPriceChecks.Group033
import Levine.BookPairPriceChecks.Group034
import Levine.BookPairPriceChecks.Group035
import Levine.BookPairPriceChecks.Group036
import Levine.BookPairPriceChecks.Group037
import Levine.BookPairPriceChecks.Group038
import Levine.BookPairPriceChecks.Single053_00
import Levine.BookPairPriceChecks.Single054_00
import Levine.BookPairPriceChecks.Single055_00
import Levine.BookPairPriceChecks.Single058_00
import Levine.BookPairPriceChecks.Single059_00
import Levine.BookPairPriceChecks.Single060_00
import Levine.BookPairPriceChecks.Suffix052_00
import Levine.BookPairPriceChecks.Suffix054_00
import Levine.BookPairPriceChecks.Suffix058_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1780 : (catalogue 1780).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1780 (catalogue 1780) (by decide +kernel)
    PriceChecks.covered1780 PriceArithmetic.numeric1780

private theorem accepted1788 : (catalogue 1788).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1788 (catalogue 1788) (by decide +kernel)
    PriceChecks.covered1788 PriceArithmetic.numeric1788

private theorem accepted1824 : (catalogue 1824).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1824 (catalogue 1824) (by decide +kernel)
    PriceChecks.covered1824 PriceArithmetic.numeric1824

private theorem accepted1865 : (catalogue 1865).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1865 (catalogue 1865) (by decide +kernel)
    PriceChecks.covered1865 PriceArithmetic.numeric1865

private theorem accepted1964 : (catalogue 1964).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1964 (catalogue 1964) (by decide +kernel)
    PriceChecks.covered1964 PriceArithmetic.numeric1964

private theorem accepted1965 : (catalogue 1965).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1965 (catalogue 1965) (by decide +kernel)
    PriceChecks.covered1965 PriceArithmetic.numeric1965

private theorem accepted2010 : (catalogue 2010).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2010 (catalogue 2010) (by decide +kernel)
    PriceChecks.covered2010 PriceArithmetic.numeric2010

private theorem accepted2037 : (catalogue 2037).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2037 (catalogue 2037) (by decide +kernel)
    PriceChecks.covered2037 PriceArithmetic.numeric2037

private theorem accepted2038 : (catalogue 2038).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2038 (catalogue 2038) (by decide +kernel)
    PriceChecks.covered2038 PriceArithmetic.numeric2038

private theorem accepted2043 : (catalogue 2043).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2043 (catalogue 2043) (by decide +kernel)
    PriceChecks.covered2043 PriceArithmetic.numeric2043

private theorem accepted2048 : (catalogue 2048).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2048 (catalogue 2048) (by decide +kernel)
    PriceChecks.covered2048 PriceArithmetic.numeric2048

private theorem accepted2052 : (catalogue 2052).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2052 (catalogue 2052) (by decide +kernel)
    PriceChecks.covered2052 PriceArithmetic.numeric2052

private theorem accepted2058 : (catalogue 2058).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2058 (catalogue 2058) (by decide +kernel)
    PriceChecks.covered2058 PriceArithmetic.numeric2058

private theorem accepted2070 : (catalogue 2070).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2070 (catalogue 2070) (by decide +kernel)
    PriceChecks.covered2070 PriceArithmetic.numeric2070

private theorem accepted2103 : (catalogue 2103).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2103 (catalogue 2103) (by decide +kernel)
    PriceChecks.covered2103 PriceArithmetic.numeric2103

private theorem accepted2106 : (catalogue 2106).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2106 (catalogue 2106) (by decide +kernel)
    PriceChecks.covered2106 PriceArithmetic.numeric2106

theorem pricePart30 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (480+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 480)=1780 := by decide +kernel
    exact eq.symm ▸ accepted1780
  · have eq : Disposition.positive (Fin.ofNat 779 481)=1788 := by decide +kernel
    exact eq.symm ▸ accepted1788
  · have eq : Disposition.positive (Fin.ofNat 779 482)=1824 := by decide +kernel
    exact eq.symm ▸ accepted1824
  · have eq : Disposition.positive (Fin.ofNat 779 483)=1865 := by decide +kernel
    exact eq.symm ▸ accepted1865
  · have eq : Disposition.positive (Fin.ofNat 779 484)=1964 := by decide +kernel
    exact eq.symm ▸ accepted1964
  · have eq : Disposition.positive (Fin.ofNat 779 485)=1965 := by decide +kernel
    exact eq.symm ▸ accepted1965
  · have eq : Disposition.positive (Fin.ofNat 779 486)=2010 := by decide +kernel
    exact eq.symm ▸ accepted2010
  · have eq : Disposition.positive (Fin.ofNat 779 487)=2037 := by decide +kernel
    exact eq.symm ▸ accepted2037
  · have eq : Disposition.positive (Fin.ofNat 779 488)=2038 := by decide +kernel
    exact eq.symm ▸ accepted2038
  · have eq : Disposition.positive (Fin.ofNat 779 489)=2043 := by decide +kernel
    exact eq.symm ▸ accepted2043
  · have eq : Disposition.positive (Fin.ofNat 779 490)=2048 := by decide +kernel
    exact eq.symm ▸ accepted2048
  · have eq : Disposition.positive (Fin.ofNat 779 491)=2052 := by decide +kernel
    exact eq.symm ▸ accepted2052
  · have eq : Disposition.positive (Fin.ofNat 779 492)=2058 := by decide +kernel
    exact eq.symm ▸ accepted2058
  · have eq : Disposition.positive (Fin.ofNat 779 493)=2070 := by decide +kernel
    exact eq.symm ▸ accepted2070
  · have eq : Disposition.positive (Fin.ofNat 779 494)=2103 := by decide +kernel
    exact eq.symm ▸ accepted2103
  · have eq : Disposition.positive (Fin.ofNat 779 495)=2106 := by decide +kernel
    exact eq.symm ▸ accepted2106

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted2135 : (catalogue 2135).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2135 (catalogue 2135) (by decide +kernel)
    PriceChecks.covered2135 PriceArithmetic.numeric2135

private theorem accepted2234 : (catalogue 2234).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2234 (catalogue 2234) (by decide +kernel)
    PriceChecks.covered2234 PriceArithmetic.numeric2234

private theorem accepted2235 : (catalogue 2235).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2235 (catalogue 2235) (by decide +kernel)
    PriceChecks.covered2235 PriceArithmetic.numeric2235

private theorem accepted2307 : (catalogue 2307).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2307 (catalogue 2307) (by decide +kernel)
    PriceChecks.covered2307 PriceArithmetic.numeric2307

private theorem accepted2308 : (catalogue 2308).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2308 (catalogue 2308) (by decide +kernel)
    PriceChecks.covered2308 PriceArithmetic.numeric2308

private theorem accepted2348 : (catalogue 2348).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2348 (catalogue 2348) (by decide +kernel)
    PriceChecks.covered2348 PriceArithmetic.numeric2348

private theorem accepted2349 : (catalogue 2349).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2349 (catalogue 2349) (by decide +kernel)
    PriceChecks.covered2349 PriceArithmetic.numeric2349

private theorem accepted2361 : (catalogue 2361).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2361 (catalogue 2361) (by decide +kernel)
    PriceChecks.covered2361 PriceArithmetic.numeric2361

private theorem accepted2362 : (catalogue 2362).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2362 (catalogue 2362) (by decide +kernel)
    PriceChecks.covered2362 PriceArithmetic.numeric2362

private theorem accepted2363 : (catalogue 2363).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2363 (catalogue 2363) (by decide +kernel)
    PriceChecks.covered2363 PriceArithmetic.numeric2363

private theorem accepted2364 : (catalogue 2364).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2364 (catalogue 2364) (by decide +kernel)
    PriceChecks.covered2364 PriceArithmetic.numeric2364

private theorem accepted2367 : (catalogue 2367).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2367 (catalogue 2367) (by decide +kernel)
    PriceChecks.covered2367 PriceArithmetic.numeric2367

private theorem accepted2368 : (catalogue 2368).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2368 (catalogue 2368) (by decide +kernel)
    PriceChecks.covered2368 PriceArithmetic.numeric2368

private theorem accepted2385 : (catalogue 2385).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2385 (catalogue 2385) (by decide +kernel)
    PriceChecks.covered2385 PriceArithmetic.numeric2385

private theorem accepted2408 : (catalogue 2408).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2408 (catalogue 2408) (by decide +kernel)
    PriceChecks.covered2408 PriceArithmetic.numeric2408

private theorem accepted2434 : (catalogue 2434).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2434 (catalogue 2434) (by decide +kernel)
    PriceChecks.covered2434 PriceArithmetic.numeric2434

theorem pricePart31 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (496+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 496)=2135 := by decide +kernel
    exact eq.symm ▸ accepted2135
  · have eq : Disposition.positive (Fin.ofNat 779 497)=2234 := by decide +kernel
    exact eq.symm ▸ accepted2234
  · have eq : Disposition.positive (Fin.ofNat 779 498)=2235 := by decide +kernel
    exact eq.symm ▸ accepted2235
  · have eq : Disposition.positive (Fin.ofNat 779 499)=2307 := by decide +kernel
    exact eq.symm ▸ accepted2307
  · have eq : Disposition.positive (Fin.ofNat 779 500)=2308 := by decide +kernel
    exact eq.symm ▸ accepted2308
  · have eq : Disposition.positive (Fin.ofNat 779 501)=2348 := by decide +kernel
    exact eq.symm ▸ accepted2348
  · have eq : Disposition.positive (Fin.ofNat 779 502)=2349 := by decide +kernel
    exact eq.symm ▸ accepted2349
  · have eq : Disposition.positive (Fin.ofNat 779 503)=2361 := by decide +kernel
    exact eq.symm ▸ accepted2361
  · have eq : Disposition.positive (Fin.ofNat 779 504)=2362 := by decide +kernel
    exact eq.symm ▸ accepted2362
  · have eq : Disposition.positive (Fin.ofNat 779 505)=2363 := by decide +kernel
    exact eq.symm ▸ accepted2363
  · have eq : Disposition.positive (Fin.ofNat 779 506)=2364 := by decide +kernel
    exact eq.symm ▸ accepted2364
  · have eq : Disposition.positive (Fin.ofNat 779 507)=2367 := by decide +kernel
    exact eq.symm ▸ accepted2367
  · have eq : Disposition.positive (Fin.ofNat 779 508)=2368 := by decide +kernel
    exact eq.symm ▸ accepted2368
  · have eq : Disposition.positive (Fin.ofNat 779 509)=2385 := by decide +kernel
    exact eq.symm ▸ accepted2385
  · have eq : Disposition.positive (Fin.ofNat 779 510)=2408 := by decide +kernel
    exact eq.symm ▸ accepted2408
  · have eq : Disposition.positive (Fin.ofNat 779 511)=2434 := by decide +kernel
    exact eq.symm ▸ accepted2434

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted2454 : (catalogue 2454).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2454 (catalogue 2454) (by decide +kernel)
    PriceChecks.covered2454 PriceArithmetic.numeric2454

private theorem accepted2456 : (catalogue 2456).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2456 (catalogue 2456) (by decide +kernel)
    PriceChecks.covered2456 PriceArithmetic.numeric2456

private theorem accepted2487 : (catalogue 2487).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2487 (catalogue 2487) (by decide +kernel)
    PriceChecks.covered2487 PriceArithmetic.numeric2487

private theorem accepted2680 : (catalogue 2680).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2680 (catalogue 2680) (by decide +kernel)
    PriceChecks.covered2680 PriceArithmetic.numeric2680

private theorem accepted2783 : (catalogue 2783).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2783 (catalogue 2783) (by decide +kernel)
    PriceChecks.covered2783 PriceArithmetic.numeric2783

private theorem accepted2787 : (catalogue 2787).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2787 (catalogue 2787) (by decide +kernel)
    PriceChecks.covered2787 PriceArithmetic.numeric2787

private theorem accepted2799 : (catalogue 2799).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2799 (catalogue 2799) (by decide +kernel)
    PriceChecks.covered2799 PriceArithmetic.numeric2799

private theorem accepted2807 : (catalogue 2807).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2807 (catalogue 2807) (by decide +kernel)
    PriceChecks.covered2807 PriceArithmetic.numeric2807

private theorem accepted2819 : (catalogue 2819).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2819 (catalogue 2819) (by decide +kernel)
    PriceChecks.covered2819 PriceArithmetic.numeric2819

private theorem accepted2857 : (catalogue 2857).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2857 (catalogue 2857) (by decide +kernel)
    PriceChecks.covered2857 PriceArithmetic.numeric2857

private theorem accepted2861 : (catalogue 2861).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2861 (catalogue 2861) (by decide +kernel)
    PriceChecks.covered2861 PriceArithmetic.numeric2861

private theorem accepted2873 : (catalogue 2873).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2873 (catalogue 2873) (by decide +kernel)
    PriceChecks.covered2873 PriceArithmetic.numeric2873

private theorem accepted2881 : (catalogue 2881).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2881 (catalogue 2881) (by decide +kernel)
    PriceChecks.covered2881 PriceArithmetic.numeric2881

private theorem accepted2883 : (catalogue 2883).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2883 (catalogue 2883) (by decide +kernel)
    PriceChecks.covered2883 PriceArithmetic.numeric2883

private theorem accepted2922 : (catalogue 2922).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2922 (catalogue 2922) (by decide +kernel)
    PriceChecks.covered2922 PriceArithmetic.numeric2922

private theorem accepted2923 : (catalogue 2923).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2923 (catalogue 2923) (by decide +kernel)
    PriceChecks.covered2923 PriceArithmetic.numeric2923

theorem pricePart32 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (512+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 512)=2454 := by decide +kernel
    exact eq.symm ▸ accepted2454
  · have eq : Disposition.positive (Fin.ofNat 779 513)=2456 := by decide +kernel
    exact eq.symm ▸ accepted2456
  · have eq : Disposition.positive (Fin.ofNat 779 514)=2487 := by decide +kernel
    exact eq.symm ▸ accepted2487
  · have eq : Disposition.positive (Fin.ofNat 779 515)=2680 := by decide +kernel
    exact eq.symm ▸ accepted2680
  · have eq : Disposition.positive (Fin.ofNat 779 516)=2783 := by decide +kernel
    exact eq.symm ▸ accepted2783
  · have eq : Disposition.positive (Fin.ofNat 779 517)=2787 := by decide +kernel
    exact eq.symm ▸ accepted2787
  · have eq : Disposition.positive (Fin.ofNat 779 518)=2799 := by decide +kernel
    exact eq.symm ▸ accepted2799
  · have eq : Disposition.positive (Fin.ofNat 779 519)=2807 := by decide +kernel
    exact eq.symm ▸ accepted2807
  · have eq : Disposition.positive (Fin.ofNat 779 520)=2819 := by decide +kernel
    exact eq.symm ▸ accepted2819
  · have eq : Disposition.positive (Fin.ofNat 779 521)=2857 := by decide +kernel
    exact eq.symm ▸ accepted2857
  · have eq : Disposition.positive (Fin.ofNat 779 522)=2861 := by decide +kernel
    exact eq.symm ▸ accepted2861
  · have eq : Disposition.positive (Fin.ofNat 779 523)=2873 := by decide +kernel
    exact eq.symm ▸ accepted2873
  · have eq : Disposition.positive (Fin.ofNat 779 524)=2881 := by decide +kernel
    exact eq.symm ▸ accepted2881
  · have eq : Disposition.positive (Fin.ofNat 779 525)=2883 := by decide +kernel
    exact eq.symm ▸ accepted2883
  · have eq : Disposition.positive (Fin.ofNat 779 526)=2922 := by decide +kernel
    exact eq.symm ▸ accepted2922
  · have eq : Disposition.positive (Fin.ofNat 779 527)=2923 := by decide +kernel
    exact eq.symm ▸ accepted2923

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted2941 : (catalogue 2941).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2941 (catalogue 2941) (by decide +kernel)
    PriceChecks.covered2941 PriceArithmetic.numeric2941

private theorem accepted2953 : (catalogue 2953).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2953 (catalogue 2953) (by decide +kernel)
    PriceChecks.covered2953 PriceArithmetic.numeric2953

private theorem accepted2965 : (catalogue 2965).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2965 (catalogue 2965) (by decide +kernel)
    PriceChecks.covered2965 PriceArithmetic.numeric2965

private theorem accepted3013 : (catalogue 3013).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3013 (catalogue 3013) (by decide +kernel)
    PriceChecks.covered3013 PriceArithmetic.numeric3013

private theorem accepted3014 : (catalogue 3014).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3014 (catalogue 3014) (by decide +kernel)
    PriceChecks.covered3014 PriceArithmetic.numeric3014

private theorem accepted3028 : (catalogue 3028).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3028 (catalogue 3028) (by decide +kernel)
    PriceChecks.covered3028 PriceArithmetic.numeric3028

private theorem accepted3067 : (catalogue 3067).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3067 (catalogue 3067) (by decide +kernel)
    PriceChecks.covered3067 PriceArithmetic.numeric3067

private theorem accepted3164 : (catalogue 3164).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3164 (catalogue 3164) (by decide +kernel)
    PriceChecks.covered3164 PriceArithmetic.numeric3164

private theorem accepted3210 : (catalogue 3210).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3210 (catalogue 3210) (by decide +kernel)
    PriceChecks.covered3210 PriceArithmetic.numeric3210

private theorem accepted3337 : (catalogue 3337).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3337 (catalogue 3337) (by decide +kernel)
    PriceChecks.covered3337 PriceArithmetic.numeric3337

private theorem accepted3357 : (catalogue 3357).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3357 (catalogue 3357) (by decide +kernel)
    PriceChecks.covered3357 PriceArithmetic.numeric3357

private theorem accepted3364 : (catalogue 3364).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3364 (catalogue 3364) (by decide +kernel)
    PriceChecks.covered3364 PriceArithmetic.numeric3364

private theorem accepted3371 : (catalogue 3371).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3371 (catalogue 3371) (by decide +kernel)
    PriceChecks.covered3371 PriceArithmetic.numeric3371

private theorem accepted3385 : (catalogue 3385).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3385 (catalogue 3385) (by decide +kernel)
    PriceChecks.covered3385 PriceArithmetic.numeric3385

private theorem accepted3661 : (catalogue 3661).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3661 (catalogue 3661) (by decide +kernel)
    PriceChecks.covered3661 PriceArithmetic.numeric3661

private theorem accepted3720 : (catalogue 3720).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3720 (catalogue 3720) (by decide +kernel)
    PriceChecks.covered3720 PriceArithmetic.numeric3720

theorem pricePart33 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (528+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 528)=2941 := by decide +kernel
    exact eq.symm ▸ accepted2941
  · have eq : Disposition.positive (Fin.ofNat 779 529)=2953 := by decide +kernel
    exact eq.symm ▸ accepted2953
  · have eq : Disposition.positive (Fin.ofNat 779 530)=2965 := by decide +kernel
    exact eq.symm ▸ accepted2965
  · have eq : Disposition.positive (Fin.ofNat 779 531)=3013 := by decide +kernel
    exact eq.symm ▸ accepted3013
  · have eq : Disposition.positive (Fin.ofNat 779 532)=3014 := by decide +kernel
    exact eq.symm ▸ accepted3014
  · have eq : Disposition.positive (Fin.ofNat 779 533)=3028 := by decide +kernel
    exact eq.symm ▸ accepted3028
  · have eq : Disposition.positive (Fin.ofNat 779 534)=3067 := by decide +kernel
    exact eq.symm ▸ accepted3067
  · have eq : Disposition.positive (Fin.ofNat 779 535)=3164 := by decide +kernel
    exact eq.symm ▸ accepted3164
  · have eq : Disposition.positive (Fin.ofNat 779 536)=3210 := by decide +kernel
    exact eq.symm ▸ accepted3210
  · have eq : Disposition.positive (Fin.ofNat 779 537)=3337 := by decide +kernel
    exact eq.symm ▸ accepted3337
  · have eq : Disposition.positive (Fin.ofNat 779 538)=3357 := by decide +kernel
    exact eq.symm ▸ accepted3357
  · have eq : Disposition.positive (Fin.ofNat 779 539)=3364 := by decide +kernel
    exact eq.symm ▸ accepted3364
  · have eq : Disposition.positive (Fin.ofNat 779 540)=3371 := by decide +kernel
    exact eq.symm ▸ accepted3371
  · have eq : Disposition.positive (Fin.ofNat 779 541)=3385 := by decide +kernel
    exact eq.symm ▸ accepted3385
  · have eq : Disposition.positive (Fin.ofNat 779 542)=3661 := by decide +kernel
    exact eq.symm ▸ accepted3661
  · have eq : Disposition.positive (Fin.ofNat 779 543)=3720 := by decide +kernel
    exact eq.symm ▸ accepted3720

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted3727 : (catalogue 3727).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3727 (catalogue 3727) (by decide +kernel)
    PriceChecks.covered3727 PriceArithmetic.numeric3727

private theorem accepted3734 : (catalogue 3734).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3734 (catalogue 3734) (by decide +kernel)
    PriceChecks.covered3734 PriceArithmetic.numeric3734

private theorem accepted3738 : (catalogue 3738).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3738 (catalogue 3738) (by decide +kernel)
    PriceChecks.covered3738 PriceArithmetic.numeric3738

private theorem accepted3740 : (catalogue 3740).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3740 (catalogue 3740) (by decide +kernel)
    PriceChecks.covered3740 PriceArithmetic.numeric3740

private theorem accepted3742 : (catalogue 3742).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3742 (catalogue 3742) (by decide +kernel)
    PriceChecks.covered3742 PriceArithmetic.numeric3742

private theorem accepted3774 : (catalogue 3774).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3774 (catalogue 3774) (by decide +kernel)
    PriceChecks.covered3774 PriceArithmetic.numeric3774

private theorem accepted4320 : (catalogue 4320).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4320 (catalogue 4320) (by decide +kernel)
    PriceChecks.covered4320 PriceArithmetic.numeric4320

private theorem accepted4483 : (catalogue 4483).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4483 (catalogue 4483) (by decide +kernel)
    PriceChecks.covered4483 PriceArithmetic.numeric4483

private theorem accepted4537 : (catalogue 4537).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4537 (catalogue 4537) (by decide +kernel)
    PriceChecks.covered4537 PriceArithmetic.numeric4537

private theorem accepted4591 : (catalogue 4591).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4591 (catalogue 4591) (by decide +kernel)
    PriceChecks.covered4591 PriceArithmetic.numeric4591

private theorem accepted4652 : (catalogue 4652).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4652 (catalogue 4652) (by decide +kernel)
    PriceChecks.covered4652 PriceArithmetic.numeric4652

private theorem accepted4734 : (catalogue 4734).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4734 (catalogue 4734) (by decide +kernel)
    PriceChecks.covered4734 PriceArithmetic.numeric4734

private theorem accepted4770 : (catalogue 4770).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4770 (catalogue 4770) (by decide +kernel)
    PriceChecks.covered4770 PriceArithmetic.numeric4770

private theorem accepted4861 : (catalogue 4861).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4861 (catalogue 4861) (by decide +kernel)
    PriceChecks.covered4861 PriceArithmetic.numeric4861

private theorem accepted4862 : (catalogue 4862).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4862 (catalogue 4862) (by decide +kernel)
    PriceChecks.covered4862 PriceArithmetic.numeric4862

private theorem accepted4864 : (catalogue 4864).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4864 (catalogue 4864) (by decide +kernel)
    PriceChecks.covered4864 PriceArithmetic.numeric4864

theorem pricePart34 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (544+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 544)=3727 := by decide +kernel
    exact eq.symm ▸ accepted3727
  · have eq : Disposition.positive (Fin.ofNat 779 545)=3734 := by decide +kernel
    exact eq.symm ▸ accepted3734
  · have eq : Disposition.positive (Fin.ofNat 779 546)=3738 := by decide +kernel
    exact eq.symm ▸ accepted3738
  · have eq : Disposition.positive (Fin.ofNat 779 547)=3740 := by decide +kernel
    exact eq.symm ▸ accepted3740
  · have eq : Disposition.positive (Fin.ofNat 779 548)=3742 := by decide +kernel
    exact eq.symm ▸ accepted3742
  · have eq : Disposition.positive (Fin.ofNat 779 549)=3774 := by decide +kernel
    exact eq.symm ▸ accepted3774
  · have eq : Disposition.positive (Fin.ofNat 779 550)=4320 := by decide +kernel
    exact eq.symm ▸ accepted4320
  · have eq : Disposition.positive (Fin.ofNat 779 551)=4483 := by decide +kernel
    exact eq.symm ▸ accepted4483
  · have eq : Disposition.positive (Fin.ofNat 779 552)=4537 := by decide +kernel
    exact eq.symm ▸ accepted4537
  · have eq : Disposition.positive (Fin.ofNat 779 553)=4591 := by decide +kernel
    exact eq.symm ▸ accepted4591
  · have eq : Disposition.positive (Fin.ofNat 779 554)=4652 := by decide +kernel
    exact eq.symm ▸ accepted4652
  · have eq : Disposition.positive (Fin.ofNat 779 555)=4734 := by decide +kernel
    exact eq.symm ▸ accepted4734
  · have eq : Disposition.positive (Fin.ofNat 779 556)=4770 := by decide +kernel
    exact eq.symm ▸ accepted4770
  · have eq : Disposition.positive (Fin.ofNat 779 557)=4861 := by decide +kernel
    exact eq.symm ▸ accepted4861
  · have eq : Disposition.positive (Fin.ofNat 779 558)=4862 := by decide +kernel
    exact eq.symm ▸ accepted4862
  · have eq : Disposition.positive (Fin.ofNat 779 559)=4864 := by decide +kernel
    exact eq.symm ▸ accepted4864

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted4878 : (catalogue 4878).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4878 (catalogue 4878) (by decide +kernel)
    PriceChecks.covered4878 PriceArithmetic.numeric4878

private theorem accepted4881 : (catalogue 4881).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4881 (catalogue 4881) (by decide +kernel)
    PriceChecks.covered4881 PriceArithmetic.numeric4881

private theorem accepted4888 : (catalogue 4888).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4888 (catalogue 4888) (by decide +kernel)
    PriceChecks.covered4888 PriceArithmetic.numeric4888

private theorem accepted4895 : (catalogue 4895).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4895 (catalogue 4895) (by decide +kernel)
    PriceChecks.covered4895 PriceArithmetic.numeric4895

private theorem accepted5039 : (catalogue 5039).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5039 (catalogue 5039) (by decide +kernel)
    PriceChecks.covered5039 PriceArithmetic.numeric5039

private theorem accepted5185 : (catalogue 5185).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5185 (catalogue 5185) (by decide +kernel)
    PriceChecks.covered5185 PriceArithmetic.numeric5185

private theorem accepted5205 : (catalogue 5205).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5205 (catalogue 5205) (by decide +kernel)
    PriceChecks.covered5205 PriceArithmetic.numeric5205

private theorem accepted5251 : (catalogue 5251).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5251 (catalogue 5251) (by decide +kernel)
    PriceChecks.covered5251 PriceArithmetic.numeric5251

private theorem accepted5256 : (catalogue 5256).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5256 (catalogue 5256) (by decide +kernel)
    PriceChecks.covered5256 PriceArithmetic.numeric5256

private theorem accepted5258 : (catalogue 5258).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5258 (catalogue 5258) (by decide +kernel)
    PriceChecks.covered5258 PriceArithmetic.numeric5258

private theorem accepted5260 : (catalogue 5260).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5260 (catalogue 5260) (by decide +kernel)
    PriceChecks.covered5260 PriceArithmetic.numeric5260

private theorem accepted5264 : (catalogue 5264).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5264 (catalogue 5264) (by decide +kernel)
    PriceChecks.covered5264 PriceArithmetic.numeric5264

private theorem accepted5266 : (catalogue 5266).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5266 (catalogue 5266) (by decide +kernel)
    PriceChecks.covered5266 PriceArithmetic.numeric5266

private theorem accepted5551 : (catalogue 5551).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5551 (catalogue 5551) (by decide +kernel)
    PriceChecks.covered5551 PriceArithmetic.numeric5551

private theorem accepted5553 : (catalogue 5553).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5553 (catalogue 5553) (by decide +kernel)
    PriceChecks.covered5553 PriceArithmetic.numeric5553

private theorem accepted5563 : (catalogue 5563).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5563 (catalogue 5563) (by decide +kernel)
    PriceChecks.covered5563 PriceArithmetic.numeric5563

theorem pricePart35 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (560+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 560)=4878 := by decide +kernel
    exact eq.symm ▸ accepted4878
  · have eq : Disposition.positive (Fin.ofNat 779 561)=4881 := by decide +kernel
    exact eq.symm ▸ accepted4881
  · have eq : Disposition.positive (Fin.ofNat 779 562)=4888 := by decide +kernel
    exact eq.symm ▸ accepted4888
  · have eq : Disposition.positive (Fin.ofNat 779 563)=4895 := by decide +kernel
    exact eq.symm ▸ accepted4895
  · have eq : Disposition.positive (Fin.ofNat 779 564)=5039 := by decide +kernel
    exact eq.symm ▸ accepted5039
  · have eq : Disposition.positive (Fin.ofNat 779 565)=5185 := by decide +kernel
    exact eq.symm ▸ accepted5185
  · have eq : Disposition.positive (Fin.ofNat 779 566)=5205 := by decide +kernel
    exact eq.symm ▸ accepted5205
  · have eq : Disposition.positive (Fin.ofNat 779 567)=5251 := by decide +kernel
    exact eq.symm ▸ accepted5251
  · have eq : Disposition.positive (Fin.ofNat 779 568)=5256 := by decide +kernel
    exact eq.symm ▸ accepted5256
  · have eq : Disposition.positive (Fin.ofNat 779 569)=5258 := by decide +kernel
    exact eq.symm ▸ accepted5258
  · have eq : Disposition.positive (Fin.ofNat 779 570)=5260 := by decide +kernel
    exact eq.symm ▸ accepted5260
  · have eq : Disposition.positive (Fin.ofNat 779 571)=5264 := by decide +kernel
    exact eq.symm ▸ accepted5264
  · have eq : Disposition.positive (Fin.ofNat 779 572)=5266 := by decide +kernel
    exact eq.symm ▸ accepted5266
  · have eq : Disposition.positive (Fin.ofNat 779 573)=5551 := by decide +kernel
    exact eq.symm ▸ accepted5551
  · have eq : Disposition.positive (Fin.ofNat 779 574)=5553 := by decide +kernel
    exact eq.symm ▸ accepted5553
  · have eq : Disposition.positive (Fin.ofNat 779 575)=5563 := by decide +kernel
    exact eq.symm ▸ accepted5563

end Levine.BookPair
