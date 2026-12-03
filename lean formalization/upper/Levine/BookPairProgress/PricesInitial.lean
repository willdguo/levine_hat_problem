import Levine.BookPairProgress.Lists
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceArithmetic.Part016
import Levine.BookPairPriceArithmetic.Part023
import Levine.BookPairPriceArithmetic.Part026
import Levine.BookPairPriceArithmetic.Part035
import Levine.BookPairPriceArithmetic.Part040
import Levine.BookPairPriceArithmetic.Part046
import Levine.BookPairPriceArithmetic.Part047
import Levine.BookPairPriceArithmetic.Part051
import Levine.BookPairPriceArithmetic.Part052
import Levine.BookPairPriceArithmetic.Part053
import Levine.BookPairPriceArithmetic.Part054
import Levine.BookPairPriceArithmetic.Part055
import Levine.BookPairPriceArithmetic.Part058
import Levine.BookPairPriceArithmetic.Part059
import Levine.BookPairPriceArithmetic.Part060
import Levine.BookPairPriceArithmetic.Part062
import Levine.BookPairPriceArithmetic.Part064
import Levine.BookPairPriceArithmetic.Part066
import Levine.BookPairPriceArithmetic.Part070
import Levine.BookPairPriceArithmetic.Part071
import Levine.BookPairPriceArithmetic.Part084
import Levine.BookPairPriceArithmetic.Part085
import Levine.BookPairPriceArithmetic.Row3385
import Levine.BookPairPriceArithmetic.Row8325
import Levine.BookPairPriceChecks.Group007
import Levine.BookPairPriceChecks.Group009
import Levine.BookPairPriceChecks.Group010
import Levine.BookPairPriceChecks.Group013
import Levine.BookPairPriceChecks.Group016
import Levine.BookPairPriceChecks.Group018
import Levine.BookPairPriceChecks.Group019
import Levine.BookPairPriceChecks.Group020
import Levine.BookPairPriceChecks.Group021
import Levine.BookPairPriceChecks.Group022
import Levine.BookPairPriceChecks.Group023
import Levine.BookPairPriceChecks.Group024
import Levine.BookPairPriceChecks.Group027
import Levine.BookPairPriceChecks.Group029
import Levine.BookPairPriceChecks.Group030
import Levine.BookPairPriceChecks.Group033
import Levine.BookPairPriceChecks.Group034
import Levine.BookPairPriceChecks.Group035
import Levine.BookPairPriceChecks.Group036
import Levine.BookPairPriceChecks.Group037
import Levine.BookPairPriceChecks.Group038
import Levine.BookPairPriceChecks.Group040
import Levine.BookPairPriceChecks.Group043
import Levine.BookPairPriceChecks.Group050
import Levine.BookPairPriceChecks.Group052
import Levine.BookPairPriceChecks.Prefix084_00
import Levine.BookPairPriceChecks.Single016_00
import Levine.BookPairPriceChecks.Single023_00
import Levine.BookPairPriceChecks.Single026_00
import Levine.BookPairPriceChecks.Single038_00
import Levine.BookPairPriceChecks.Single039_00
import Levine.BookPairPriceChecks.Single051_00
import Levine.BookPairPriceChecks.Single052_00
import Levine.BookPairPriceChecks.Single053_00
import Levine.BookPairPriceChecks.Single054_00
import Levine.BookPairPriceChecks.Single055_00
import Levine.BookPairPriceChecks.Single058_00
import Levine.BookPairPriceChecks.Single059_00
import Levine.BookPairPriceChecks.Single060_00
import Levine.BookPairPriceChecks.Single062_00
import Levine.BookPairPriceChecks.Single066_00
import Levine.BookPairPriceChecks.Single070_00
import Levine.BookPairPriceChecks.Single071_00
import Levine.BookPairPriceChecks.Suffix016_00
import Levine.BookPairPriceChecks.Suffix036_00
import Levine.BookPairPriceChecks.Suffix038_00
import Levine.BookPairPriceChecks.Suffix039_00
import Levine.BookPairPriceChecks.Suffix046_00
import Levine.BookPairPriceChecks.Suffix047_00
import Levine.BookPairPriceChecks.Suffix051_00
import Levine.BookPairPriceChecks.Suffix052_00
import Levine.BookPairPriceChecks.Suffix054_00
import Levine.BookPairPriceChecks.Suffix058_00
import Levine.BookPairPriceChecks.Suffix062_00
import Levine.BookPairPriceChecks.Suffix085_00

namespace Levine.BookPair.Verified
set_option maxRecDepth 262144
set_option maxHeartbeats 10000000
set_option Elab.async false

private def initialRows00 : List (Fin 8371) := [45,46,47,48,49,52,53,54,55,56,57,58,59,60,61,62,136,138,140,141,143,145,146,148]

private theorem initialProof00 : AllPriced initialRows00 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0045 (catalogue 45) (by decide +kernel) PriceChecks.covered0045 PriceArithmetic.numeric0045,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0046 (catalogue 46) (by decide +kernel) PriceChecks.covered0046 PriceArithmetic.numeric0046,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0047 (catalogue 47) (by decide +kernel) PriceChecks.covered0047 PriceArithmetic.numeric0047,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0048 (catalogue 48) (by decide +kernel) PriceChecks.covered0048 PriceArithmetic.numeric0048,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0049 (catalogue 49) (by decide +kernel) PriceChecks.covered0049 PriceArithmetic.numeric0049,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0052 (catalogue 52) (by decide +kernel) PriceChecks.covered0052 PriceArithmetic.numeric0052,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0053 (catalogue 53) (by decide +kernel) PriceChecks.covered0053 PriceArithmetic.numeric0053,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0054 (catalogue 54) (by decide +kernel) PriceChecks.covered0054 PriceArithmetic.numeric0054,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0055 (catalogue 55) (by decide +kernel) PriceChecks.covered0055 PriceArithmetic.numeric0055,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0056 (catalogue 56) (by decide +kernel) PriceChecks.covered0056 PriceArithmetic.numeric0056,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0057 (catalogue 57) (by decide +kernel) PriceChecks.covered0057 PriceArithmetic.numeric0057,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0058 (catalogue 58) (by decide +kernel) PriceChecks.covered0058 PriceArithmetic.numeric0058,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0059 (catalogue 59) (by decide +kernel) PriceChecks.covered0059 PriceArithmetic.numeric0059,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0060 (catalogue 60) (by decide +kernel) PriceChecks.covered0060 PriceArithmetic.numeric0060,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0061 (catalogue 61) (by decide +kernel) PriceChecks.covered0061 PriceArithmetic.numeric0061,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0062 (catalogue 62) (by decide +kernel) PriceChecks.covered0062 PriceArithmetic.numeric0062,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0136 (catalogue 136) (by decide +kernel) PriceChecks.covered0136 PriceArithmetic.numeric0136,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0138 (catalogue 138) (by decide +kernel) PriceChecks.covered0138 PriceArithmetic.numeric0138,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0140 (catalogue 140) (by decide +kernel) PriceChecks.covered0140 PriceArithmetic.numeric0140,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0141 (catalogue 141) (by decide +kernel) PriceChecks.covered0141 PriceArithmetic.numeric0141,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0143 (catalogue 143) (by decide +kernel) PriceChecks.covered0143 PriceArithmetic.numeric0143,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0145 (catalogue 145) (by decide +kernel) PriceChecks.covered0145 PriceArithmetic.numeric0145,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0146 (catalogue 146) (by decide +kernel) PriceChecks.covered0146 PriceArithmetic.numeric0146,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0148 (catalogue 148) (by decide +kernel) PriceChecks.covered0148 PriceArithmetic.numeric0148,
    True.intro⟩

private def initialRows01 : List (Fin 8371) := [171,173,177,179,180,181,182,183,184,187,194,195,196,197,198,321,323,324,325,326,327,329,333,334]

private theorem initialProof01 : AllPriced initialRows01 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0171 (catalogue 171) (by decide +kernel) PriceChecks.covered0171 PriceArithmetic.numeric0171,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0173 (catalogue 173) (by decide +kernel) PriceChecks.covered0173 PriceArithmetic.numeric0173,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0177 (catalogue 177) (by decide +kernel) PriceChecks.covered0177 PriceArithmetic.numeric0177,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0179 (catalogue 179) (by decide +kernel) PriceChecks.covered0179 PriceArithmetic.numeric0179,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0180 (catalogue 180) (by decide +kernel) PriceChecks.covered0180 PriceArithmetic.numeric0180,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0181 (catalogue 181) (by decide +kernel) PriceChecks.covered0181 PriceArithmetic.numeric0181,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0182 (catalogue 182) (by decide +kernel) PriceChecks.covered0182 PriceArithmetic.numeric0182,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0183 (catalogue 183) (by decide +kernel) PriceChecks.covered0183 PriceArithmetic.numeric0183,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0184 (catalogue 184) (by decide +kernel) PriceChecks.covered0184 PriceArithmetic.numeric0184,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0187 (catalogue 187) (by decide +kernel) PriceChecks.covered0187 PriceArithmetic.numeric0187,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0194 (catalogue 194) (by decide +kernel) PriceChecks.covered0194 PriceArithmetic.numeric0194,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0195 (catalogue 195) (by decide +kernel) PriceChecks.covered0195 PriceArithmetic.numeric0195,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0196 (catalogue 196) (by decide +kernel) PriceChecks.covered0196 PriceArithmetic.numeric0196,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0197 (catalogue 197) (by decide +kernel) PriceChecks.covered0197 PriceArithmetic.numeric0197,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0198 (catalogue 198) (by decide +kernel) PriceChecks.covered0198 PriceArithmetic.numeric0198,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0321 (catalogue 321) (by decide +kernel) PriceChecks.covered0321 PriceArithmetic.numeric0321,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0323 (catalogue 323) (by decide +kernel) PriceChecks.covered0323 PriceArithmetic.numeric0323,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0324 (catalogue 324) (by decide +kernel) PriceChecks.covered0324 PriceArithmetic.numeric0324,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0325 (catalogue 325) (by decide +kernel) PriceChecks.covered0325 PriceArithmetic.numeric0325,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0326 (catalogue 326) (by decide +kernel) PriceChecks.covered0326 PriceArithmetic.numeric0326,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0327 (catalogue 327) (by decide +kernel) PriceChecks.covered0327 PriceArithmetic.numeric0327,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0329 (catalogue 329) (by decide +kernel) PriceChecks.covered0329 PriceArithmetic.numeric0329,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0333 (catalogue 333) (by decide +kernel) PriceChecks.covered0333 PriceArithmetic.numeric0333,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0334 (catalogue 334) (by decide +kernel) PriceChecks.covered0334 PriceArithmetic.numeric0334,
    True.intro⟩

private def initialRows02 : List (Fin 8371) := [336,343,345,352,353,355,356,360,380,382,386,389,398,399,413,426,435,457,494,496,506,521,529,538]

private theorem initialProof02 : AllPriced initialRows02 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0336 (catalogue 336) (by decide +kernel) PriceChecks.covered0336 PriceArithmetic.numeric0336,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0343 (catalogue 343) (by decide +kernel) PriceChecks.covered0343 PriceArithmetic.numeric0343,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0345 (catalogue 345) (by decide +kernel) PriceChecks.covered0345 PriceArithmetic.numeric0345,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0352 (catalogue 352) (by decide +kernel) PriceChecks.covered0352 PriceArithmetic.numeric0352,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0353 (catalogue 353) (by decide +kernel) PriceChecks.covered0353 PriceArithmetic.numeric0353,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0355 (catalogue 355) (by decide +kernel) PriceChecks.covered0355 PriceArithmetic.numeric0355,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0356 (catalogue 356) (by decide +kernel) PriceChecks.covered0356 PriceArithmetic.numeric0356,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0360 (catalogue 360) (by decide +kernel) PriceChecks.covered0360 PriceArithmetic.numeric0360,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0380 (catalogue 380) (by decide +kernel) PriceChecks.covered0380 PriceArithmetic.numeric0380,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0382 (catalogue 382) (by decide +kernel) PriceChecks.covered0382 PriceArithmetic.numeric0382,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0386 (catalogue 386) (by decide +kernel) PriceChecks.covered0386 PriceArithmetic.numeric0386,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0389 (catalogue 389) (by decide +kernel) PriceChecks.covered0389 PriceArithmetic.numeric0389,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0398 (catalogue 398) (by decide +kernel) PriceChecks.covered0398 PriceArithmetic.numeric0398,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0399 (catalogue 399) (by decide +kernel) PriceChecks.covered0399 PriceArithmetic.numeric0399,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0413 (catalogue 413) (by decide +kernel) PriceChecks.covered0413 PriceArithmetic.numeric0413,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0426 (catalogue 426) (by decide +kernel) PriceChecks.covered0426 PriceArithmetic.numeric0426,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0435 (catalogue 435) (by decide +kernel) PriceChecks.covered0435 PriceArithmetic.numeric0435,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0457 (catalogue 457) (by decide +kernel) PriceChecks.covered0457 PriceArithmetic.numeric0457,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0494 (catalogue 494) (by decide +kernel) PriceChecks.covered0494 PriceArithmetic.numeric0494,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0496 (catalogue 496) (by decide +kernel) PriceChecks.covered0496 PriceArithmetic.numeric0496,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0506 (catalogue 506) (by decide +kernel) PriceChecks.covered0506 PriceArithmetic.numeric0506,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0521 (catalogue 521) (by decide +kernel) PriceChecks.covered0521 PriceArithmetic.numeric0521,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0529 (catalogue 529) (by decide +kernel) PriceChecks.covered0529 PriceArithmetic.numeric0529,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0538 (catalogue 538) (by decide +kernel) PriceChecks.covered0538 PriceArithmetic.numeric0538,
    True.intro⟩

private def initialRows03 : List (Fin 8371) := [540,558,567,608,610,621,626,647,682,683,687,692,694,699,719,723,725,727,728,753,761,780,833,834]

private theorem initialProof03 : AllPriced initialRows03 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0540 (catalogue 540) (by decide +kernel) PriceChecks.covered0540 PriceArithmetic.numeric0540,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0558 (catalogue 558) (by decide +kernel) PriceChecks.covered0558 PriceArithmetic.numeric0558,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0567 (catalogue 567) (by decide +kernel) PriceChecks.covered0567 PriceArithmetic.numeric0567,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0608 (catalogue 608) (by decide +kernel) PriceChecks.covered0608 PriceArithmetic.numeric0608,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0610 (catalogue 610) (by decide +kernel) PriceChecks.covered0610 PriceArithmetic.numeric0610,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0621 (catalogue 621) (by decide +kernel) PriceChecks.covered0621 PriceArithmetic.numeric0621,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0626 (catalogue 626) (by decide +kernel) PriceChecks.covered0626 PriceArithmetic.numeric0626,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0647 (catalogue 647) (by decide +kernel) PriceChecks.covered0647 PriceArithmetic.numeric0647,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0682 (catalogue 682) (by decide +kernel) PriceChecks.covered0682 PriceArithmetic.numeric0682,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0683 (catalogue 683) (by decide +kernel) PriceChecks.covered0683 PriceArithmetic.numeric0683,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0687 (catalogue 687) (by decide +kernel) PriceChecks.covered0687 PriceArithmetic.numeric0687,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0692 (catalogue 692) (by decide +kernel) PriceChecks.covered0692 PriceArithmetic.numeric0692,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0694 (catalogue 694) (by decide +kernel) PriceChecks.covered0694 PriceArithmetic.numeric0694,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0699 (catalogue 699) (by decide +kernel) PriceChecks.covered0699 PriceArithmetic.numeric0699,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0719 (catalogue 719) (by decide +kernel) PriceChecks.covered0719 PriceArithmetic.numeric0719,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0723 (catalogue 723) (by decide +kernel) PriceChecks.covered0723 PriceArithmetic.numeric0723,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0725 (catalogue 725) (by decide +kernel) PriceChecks.covered0725 PriceArithmetic.numeric0725,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0727 (catalogue 727) (by decide +kernel) PriceChecks.covered0727 PriceArithmetic.numeric0727,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0728 (catalogue 728) (by decide +kernel) PriceChecks.covered0728 PriceArithmetic.numeric0728,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0753 (catalogue 753) (by decide +kernel) PriceChecks.covered0753 PriceArithmetic.numeric0753,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0761 (catalogue 761) (by decide +kernel) PriceChecks.covered0761 PriceArithmetic.numeric0761,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0780 (catalogue 780) (by decide +kernel) PriceChecks.covered0780 PriceArithmetic.numeric0780,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0833 (catalogue 833) (by decide +kernel) PriceChecks.covered0833 PriceArithmetic.numeric0833,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0834 (catalogue 834) (by decide +kernel) PriceChecks.covered0834 PriceArithmetic.numeric0834,
    True.intro⟩

private def initialRows04 : List (Fin 8371) := [837,839,848,860,861,862,865,872,887,888,891,899,900,906,914,924,927,929,941,942,944,945,953,956]

private theorem initialProof04 : AllPriced initialRows04 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0837 (catalogue 837) (by decide +kernel) PriceChecks.covered0837 PriceArithmetic.numeric0837,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0839 (catalogue 839) (by decide +kernel) PriceChecks.covered0839 PriceArithmetic.numeric0839,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0848 (catalogue 848) (by decide +kernel) PriceChecks.covered0848 PriceArithmetic.numeric0848,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0860 (catalogue 860) (by decide +kernel) PriceChecks.covered0860 PriceArithmetic.numeric0860,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0861 (catalogue 861) (by decide +kernel) PriceChecks.covered0861 PriceArithmetic.numeric0861,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0862 (catalogue 862) (by decide +kernel) PriceChecks.covered0862 PriceArithmetic.numeric0862,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0865 (catalogue 865) (by decide +kernel) PriceChecks.covered0865 PriceArithmetic.numeric0865,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0872 (catalogue 872) (by decide +kernel) PriceChecks.covered0872 PriceArithmetic.numeric0872,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0887 (catalogue 887) (by decide +kernel) PriceChecks.covered0887 PriceArithmetic.numeric0887,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0888 (catalogue 888) (by decide +kernel) PriceChecks.covered0888 PriceArithmetic.numeric0888,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0891 (catalogue 891) (by decide +kernel) PriceChecks.covered0891 PriceArithmetic.numeric0891,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0899 (catalogue 899) (by decide +kernel) PriceChecks.covered0899 PriceArithmetic.numeric0899,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0900 (catalogue 900) (by decide +kernel) PriceChecks.covered0900 PriceArithmetic.numeric0900,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0906 (catalogue 906) (by decide +kernel) PriceChecks.covered0906 PriceArithmetic.numeric0906,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0914 (catalogue 914) (by decide +kernel) PriceChecks.covered0914 PriceArithmetic.numeric0914,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0924 (catalogue 924) (by decide +kernel) PriceChecks.covered0924 PriceArithmetic.numeric0924,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0927 (catalogue 927) (by decide +kernel) PriceChecks.covered0927 PriceArithmetic.numeric0927,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0929 (catalogue 929) (by decide +kernel) PriceChecks.covered0929 PriceArithmetic.numeric0929,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0941 (catalogue 941) (by decide +kernel) PriceChecks.covered0941 PriceArithmetic.numeric0941,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0942 (catalogue 942) (by decide +kernel) PriceChecks.covered0942 PriceArithmetic.numeric0942,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0944 (catalogue 944) (by decide +kernel) PriceChecks.covered0944 PriceArithmetic.numeric0944,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0945 (catalogue 945) (by decide +kernel) PriceChecks.covered0945 PriceArithmetic.numeric0945,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0953 (catalogue 953) (by decide +kernel) PriceChecks.covered0953 PriceArithmetic.numeric0953,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0956 (catalogue 956) (by decide +kernel) PriceChecks.covered0956 PriceArithmetic.numeric0956,
    True.intro⟩

private def initialRows05 : List (Fin 8371) := [957,958,959,960,961,965,968,1133,1134,1137,1141,1145,1146,1147,1158,1164,1188,1194,1203,1214,1215,1216,1226,1229]

private theorem initialProof05 : AllPriced initialRows05 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0957 (catalogue 957) (by decide +kernel) PriceChecks.covered0957 PriceArithmetic.numeric0957,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0958 (catalogue 958) (by decide +kernel) PriceChecks.covered0958 PriceArithmetic.numeric0958,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0959 (catalogue 959) (by decide +kernel) PriceChecks.covered0959 PriceArithmetic.numeric0959,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0960 (catalogue 960) (by decide +kernel) PriceChecks.covered0960 PriceArithmetic.numeric0960,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0961 (catalogue 961) (by decide +kernel) PriceChecks.covered0961 PriceArithmetic.numeric0961,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0965 (catalogue 965) (by decide +kernel) PriceChecks.covered0965 PriceArithmetic.numeric0965,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0968 (catalogue 968) (by decide +kernel) PriceChecks.covered0968 PriceArithmetic.numeric0968,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1133 (catalogue 1133) (by decide +kernel) PriceChecks.covered1133 PriceArithmetic.numeric1133,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1134 (catalogue 1134) (by decide +kernel) PriceChecks.covered1134 PriceArithmetic.numeric1134,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1137 (catalogue 1137) (by decide +kernel) PriceChecks.covered1137 PriceArithmetic.numeric1137,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1141 (catalogue 1141) (by decide +kernel) PriceChecks.covered1141 PriceArithmetic.numeric1141,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1145 (catalogue 1145) (by decide +kernel) PriceChecks.covered1145 PriceArithmetic.numeric1145,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1146 (catalogue 1146) (by decide +kernel) PriceChecks.covered1146 PriceArithmetic.numeric1146,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1147 (catalogue 1147) (by decide +kernel) PriceChecks.covered1147 PriceArithmetic.numeric1147,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1158 (catalogue 1158) (by decide +kernel) PriceChecks.covered1158 PriceArithmetic.numeric1158,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1164 (catalogue 1164) (by decide +kernel) PriceChecks.covered1164 PriceArithmetic.numeric1164,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1188 (catalogue 1188) (by decide +kernel) PriceChecks.covered1188 PriceArithmetic.numeric1188,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1194 (catalogue 1194) (by decide +kernel) PriceChecks.covered1194 PriceArithmetic.numeric1194,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1203 (catalogue 1203) (by decide +kernel) PriceChecks.covered1203 PriceArithmetic.numeric1203,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1214 (catalogue 1214) (by decide +kernel) PriceChecks.covered1214 PriceArithmetic.numeric1214,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1215 (catalogue 1215) (by decide +kernel) PriceChecks.covered1215 PriceArithmetic.numeric1215,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1216 (catalogue 1216) (by decide +kernel) PriceChecks.covered1216 PriceArithmetic.numeric1216,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1226 (catalogue 1226) (by decide +kernel) PriceChecks.covered1226 PriceArithmetic.numeric1226,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1229 (catalogue 1229) (by decide +kernel) PriceChecks.covered1229 PriceArithmetic.numeric1229,
    True.intro⟩

private def initialRows06 : List (Fin 8371) := [1233,1234,1236,1238,1240,1242,1244,1246,1247,1252,1267,1271,1314,1315,1317,1433,1434,1435,1437,1438,1441,1442,1444,1448]

private theorem initialProof06 : AllPriced initialRows06 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1233 (catalogue 1233) (by decide +kernel) PriceChecks.covered1233 PriceArithmetic.numeric1233,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1234 (catalogue 1234) (by decide +kernel) PriceChecks.covered1234 PriceArithmetic.numeric1234,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1236 (catalogue 1236) (by decide +kernel) PriceChecks.covered1236 PriceArithmetic.numeric1236,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1238 (catalogue 1238) (by decide +kernel) PriceChecks.covered1238 PriceArithmetic.numeric1238,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1240 (catalogue 1240) (by decide +kernel) PriceChecks.covered1240 PriceArithmetic.numeric1240,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1242 (catalogue 1242) (by decide +kernel) PriceChecks.covered1242 PriceArithmetic.numeric1242,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1244 (catalogue 1244) (by decide +kernel) PriceChecks.covered1244 PriceArithmetic.numeric1244,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1246 (catalogue 1246) (by decide +kernel) PriceChecks.covered1246 PriceArithmetic.numeric1246,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1247 (catalogue 1247) (by decide +kernel) PriceChecks.covered1247 PriceArithmetic.numeric1247,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1252 (catalogue 1252) (by decide +kernel) PriceChecks.covered1252 PriceArithmetic.numeric1252,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1267 (catalogue 1267) (by decide +kernel) PriceChecks.covered1267 PriceArithmetic.numeric1267,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1271 (catalogue 1271) (by decide +kernel) PriceChecks.covered1271 PriceArithmetic.numeric1271,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1314 (catalogue 1314) (by decide +kernel) PriceChecks.covered1314 PriceArithmetic.numeric1314,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1315 (catalogue 1315) (by decide +kernel) PriceChecks.covered1315 PriceArithmetic.numeric1315,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1317 (catalogue 1317) (by decide +kernel) PriceChecks.covered1317 PriceArithmetic.numeric1317,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1433 (catalogue 1433) (by decide +kernel) PriceChecks.covered1433 PriceArithmetic.numeric1433,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1434 (catalogue 1434) (by decide +kernel) PriceChecks.covered1434 PriceArithmetic.numeric1434,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1435 (catalogue 1435) (by decide +kernel) PriceChecks.covered1435 PriceArithmetic.numeric1435,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1437 (catalogue 1437) (by decide +kernel) PriceChecks.covered1437 PriceArithmetic.numeric1437,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1438 (catalogue 1438) (by decide +kernel) PriceChecks.covered1438 PriceArithmetic.numeric1438,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1441 (catalogue 1441) (by decide +kernel) PriceChecks.covered1441 PriceArithmetic.numeric1441,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1442 (catalogue 1442) (by decide +kernel) PriceChecks.covered1442 PriceArithmetic.numeric1442,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1444 (catalogue 1444) (by decide +kernel) PriceChecks.covered1444 PriceArithmetic.numeric1444,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1448 (catalogue 1448) (by decide +kernel) PriceChecks.covered1448 PriceArithmetic.numeric1448,
    True.intro⟩

private def initialRows07 : List (Fin 8371) := [1449,1454,1459,1462,1465,1468,1469,1473,1475,1476,1519,1546,1563,1567,1585,1592,1601,1612,1613,1627,1694,1695,1780,1788]

private theorem initialProof07 : AllPriced initialRows07 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1449 (catalogue 1449) (by decide +kernel) PriceChecks.covered1449 PriceArithmetic.numeric1449,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1454 (catalogue 1454) (by decide +kernel) PriceChecks.covered1454 PriceArithmetic.numeric1454,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1459 (catalogue 1459) (by decide +kernel) PriceChecks.covered1459 PriceArithmetic.numeric1459,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1462 (catalogue 1462) (by decide +kernel) PriceChecks.covered1462 PriceArithmetic.numeric1462,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1465 (catalogue 1465) (by decide +kernel) PriceChecks.covered1465 PriceArithmetic.numeric1465,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1468 (catalogue 1468) (by decide +kernel) PriceChecks.covered1468 PriceArithmetic.numeric1468,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1469 (catalogue 1469) (by decide +kernel) PriceChecks.covered1469 PriceArithmetic.numeric1469,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1473 (catalogue 1473) (by decide +kernel) PriceChecks.covered1473 PriceArithmetic.numeric1473,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1475 (catalogue 1475) (by decide +kernel) PriceChecks.covered1475 PriceArithmetic.numeric1475,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1476 (catalogue 1476) (by decide +kernel) PriceChecks.covered1476 PriceArithmetic.numeric1476,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1519 (catalogue 1519) (by decide +kernel) PriceChecks.covered1519 PriceArithmetic.numeric1519,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1546 (catalogue 1546) (by decide +kernel) PriceChecks.covered1546 PriceArithmetic.numeric1546,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1563 (catalogue 1563) (by decide +kernel) PriceChecks.covered1563 PriceArithmetic.numeric1563,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1567 (catalogue 1567) (by decide +kernel) PriceChecks.covered1567 PriceArithmetic.numeric1567,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1585 (catalogue 1585) (by decide +kernel) PriceChecks.covered1585 PriceArithmetic.numeric1585,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1592 (catalogue 1592) (by decide +kernel) PriceChecks.covered1592 PriceArithmetic.numeric1592,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1601 (catalogue 1601) (by decide +kernel) PriceChecks.covered1601 PriceArithmetic.numeric1601,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1612 (catalogue 1612) (by decide +kernel) PriceChecks.covered1612 PriceArithmetic.numeric1612,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1613 (catalogue 1613) (by decide +kernel) PriceChecks.covered1613 PriceArithmetic.numeric1613,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1627 (catalogue 1627) (by decide +kernel) PriceChecks.covered1627 PriceArithmetic.numeric1627,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1694 (catalogue 1694) (by decide +kernel) PriceChecks.covered1694 PriceArithmetic.numeric1694,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1695 (catalogue 1695) (by decide +kernel) PriceChecks.covered1695 PriceArithmetic.numeric1695,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1780 (catalogue 1780) (by decide +kernel) PriceChecks.covered1780 PriceArithmetic.numeric1780,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1788 (catalogue 1788) (by decide +kernel) PriceChecks.covered1788 PriceArithmetic.numeric1788,
    True.intro⟩

private def initialRows08 : List (Fin 8371) := [1824,1865,1964,1965,2010,2037,2038,2043,2048,2052,2058,2070,2103,2106,2135,2234,2235,2307,2308,2348,2349,2361,2362,2363]

private theorem initialProof08 : AllPriced initialRows08 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1824 (catalogue 1824) (by decide +kernel) PriceChecks.covered1824 PriceArithmetic.numeric1824,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1865 (catalogue 1865) (by decide +kernel) PriceChecks.covered1865 PriceArithmetic.numeric1865,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1964 (catalogue 1964) (by decide +kernel) PriceChecks.covered1964 PriceArithmetic.numeric1964,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1965 (catalogue 1965) (by decide +kernel) PriceChecks.covered1965 PriceArithmetic.numeric1965,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2010 (catalogue 2010) (by decide +kernel) PriceChecks.covered2010 PriceArithmetic.numeric2010,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2037 (catalogue 2037) (by decide +kernel) PriceChecks.covered2037 PriceArithmetic.numeric2037,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2038 (catalogue 2038) (by decide +kernel) PriceChecks.covered2038 PriceArithmetic.numeric2038,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2043 (catalogue 2043) (by decide +kernel) PriceChecks.covered2043 PriceArithmetic.numeric2043,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2048 (catalogue 2048) (by decide +kernel) PriceChecks.covered2048 PriceArithmetic.numeric2048,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2052 (catalogue 2052) (by decide +kernel) PriceChecks.covered2052 PriceArithmetic.numeric2052,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2058 (catalogue 2058) (by decide +kernel) PriceChecks.covered2058 PriceArithmetic.numeric2058,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2070 (catalogue 2070) (by decide +kernel) PriceChecks.covered2070 PriceArithmetic.numeric2070,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2103 (catalogue 2103) (by decide +kernel) PriceChecks.covered2103 PriceArithmetic.numeric2103,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2106 (catalogue 2106) (by decide +kernel) PriceChecks.covered2106 PriceArithmetic.numeric2106,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2135 (catalogue 2135) (by decide +kernel) PriceChecks.covered2135 PriceArithmetic.numeric2135,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2234 (catalogue 2234) (by decide +kernel) PriceChecks.covered2234 PriceArithmetic.numeric2234,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2235 (catalogue 2235) (by decide +kernel) PriceChecks.covered2235 PriceArithmetic.numeric2235,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2307 (catalogue 2307) (by decide +kernel) PriceChecks.covered2307 PriceArithmetic.numeric2307,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2308 (catalogue 2308) (by decide +kernel) PriceChecks.covered2308 PriceArithmetic.numeric2308,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2348 (catalogue 2348) (by decide +kernel) PriceChecks.covered2348 PriceArithmetic.numeric2348,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2349 (catalogue 2349) (by decide +kernel) PriceChecks.covered2349 PriceArithmetic.numeric2349,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2361 (catalogue 2361) (by decide +kernel) PriceChecks.covered2361 PriceArithmetic.numeric2361,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2362 (catalogue 2362) (by decide +kernel) PriceChecks.covered2362 PriceArithmetic.numeric2362,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2363 (catalogue 2363) (by decide +kernel) PriceChecks.covered2363 PriceArithmetic.numeric2363,
    True.intro⟩

private def initialRows09 : List (Fin 8371) := [2364,2367,2368,2385,2408,2434,2454,2456,2487,2680,2783,2787,2799,2807,2819,2857,2861,2873,2881,2883,2941,2953,2965,3013]

private theorem initialProof09 : AllPriced initialRows09 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2364 (catalogue 2364) (by decide +kernel) PriceChecks.covered2364 PriceArithmetic.numeric2364,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2367 (catalogue 2367) (by decide +kernel) PriceChecks.covered2367 PriceArithmetic.numeric2367,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2368 (catalogue 2368) (by decide +kernel) PriceChecks.covered2368 PriceArithmetic.numeric2368,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2385 (catalogue 2385) (by decide +kernel) PriceChecks.covered2385 PriceArithmetic.numeric2385,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2408 (catalogue 2408) (by decide +kernel) PriceChecks.covered2408 PriceArithmetic.numeric2408,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2434 (catalogue 2434) (by decide +kernel) PriceChecks.covered2434 PriceArithmetic.numeric2434,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2454 (catalogue 2454) (by decide +kernel) PriceChecks.covered2454 PriceArithmetic.numeric2454,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2456 (catalogue 2456) (by decide +kernel) PriceChecks.covered2456 PriceArithmetic.numeric2456,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2487 (catalogue 2487) (by decide +kernel) PriceChecks.covered2487 PriceArithmetic.numeric2487,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2680 (catalogue 2680) (by decide +kernel) PriceChecks.covered2680 PriceArithmetic.numeric2680,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2783 (catalogue 2783) (by decide +kernel) PriceChecks.covered2783 PriceArithmetic.numeric2783,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2787 (catalogue 2787) (by decide +kernel) PriceChecks.covered2787 PriceArithmetic.numeric2787,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2799 (catalogue 2799) (by decide +kernel) PriceChecks.covered2799 PriceArithmetic.numeric2799,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2807 (catalogue 2807) (by decide +kernel) PriceChecks.covered2807 PriceArithmetic.numeric2807,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2819 (catalogue 2819) (by decide +kernel) PriceChecks.covered2819 PriceArithmetic.numeric2819,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2857 (catalogue 2857) (by decide +kernel) PriceChecks.covered2857 PriceArithmetic.numeric2857,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2861 (catalogue 2861) (by decide +kernel) PriceChecks.covered2861 PriceArithmetic.numeric2861,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2873 (catalogue 2873) (by decide +kernel) PriceChecks.covered2873 PriceArithmetic.numeric2873,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2881 (catalogue 2881) (by decide +kernel) PriceChecks.covered2881 PriceArithmetic.numeric2881,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2883 (catalogue 2883) (by decide +kernel) PriceChecks.covered2883 PriceArithmetic.numeric2883,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2941 (catalogue 2941) (by decide +kernel) PriceChecks.covered2941 PriceArithmetic.numeric2941,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2953 (catalogue 2953) (by decide +kernel) PriceChecks.covered2953 PriceArithmetic.numeric2953,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger2965 (catalogue 2965) (by decide +kernel) PriceChecks.covered2965 PriceArithmetic.numeric2965,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3013 (catalogue 3013) (by decide +kernel) PriceChecks.covered3013 PriceArithmetic.numeric3013,
    True.intro⟩

private def initialRows10 : List (Fin 8371) := [3014,3028,3067,3164,3210,3337,3357,3364,3371,3385,3661,3720,3727,3734,3738,3740,3742,3774,4320,4483,4537,4591,4652,4734]

private theorem initialProof10 : AllPriced initialRows10 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3014 (catalogue 3014) (by decide +kernel) PriceChecks.covered3014 PriceArithmetic.numeric3014,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3028 (catalogue 3028) (by decide +kernel) PriceChecks.covered3028 PriceArithmetic.numeric3028,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3067 (catalogue 3067) (by decide +kernel) PriceChecks.covered3067 PriceArithmetic.numeric3067,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3164 (catalogue 3164) (by decide +kernel) PriceChecks.covered3164 PriceArithmetic.numeric3164,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3210 (catalogue 3210) (by decide +kernel) PriceChecks.covered3210 PriceArithmetic.numeric3210,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3337 (catalogue 3337) (by decide +kernel) PriceChecks.covered3337 PriceArithmetic.numeric3337,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3357 (catalogue 3357) (by decide +kernel) PriceChecks.covered3357 PriceArithmetic.numeric3357,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3364 (catalogue 3364) (by decide +kernel) PriceChecks.covered3364 PriceArithmetic.numeric3364,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3371 (catalogue 3371) (by decide +kernel) PriceChecks.covered3371 PriceArithmetic.numeric3371,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3385 (catalogue 3385) (by decide +kernel) PriceChecks.covered3385 PriceArithmetic.numeric3385,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3661 (catalogue 3661) (by decide +kernel) PriceChecks.covered3661 PriceArithmetic.numeric3661,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3720 (catalogue 3720) (by decide +kernel) PriceChecks.covered3720 PriceArithmetic.numeric3720,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3727 (catalogue 3727) (by decide +kernel) PriceChecks.covered3727 PriceArithmetic.numeric3727,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3734 (catalogue 3734) (by decide +kernel) PriceChecks.covered3734 PriceArithmetic.numeric3734,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3738 (catalogue 3738) (by decide +kernel) PriceChecks.covered3738 PriceArithmetic.numeric3738,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3740 (catalogue 3740) (by decide +kernel) PriceChecks.covered3740 PriceArithmetic.numeric3740,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3742 (catalogue 3742) (by decide +kernel) PriceChecks.covered3742 PriceArithmetic.numeric3742,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger3774 (catalogue 3774) (by decide +kernel) PriceChecks.covered3774 PriceArithmetic.numeric3774,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4320 (catalogue 4320) (by decide +kernel) PriceChecks.covered4320 PriceArithmetic.numeric4320,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4483 (catalogue 4483) (by decide +kernel) PriceChecks.covered4483 PriceArithmetic.numeric4483,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4537 (catalogue 4537) (by decide +kernel) PriceChecks.covered4537 PriceArithmetic.numeric4537,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4591 (catalogue 4591) (by decide +kernel) PriceChecks.covered4591 PriceArithmetic.numeric4591,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4652 (catalogue 4652) (by decide +kernel) PriceChecks.covered4652 PriceArithmetic.numeric4652,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4734 (catalogue 4734) (by decide +kernel) PriceChecks.covered4734 PriceArithmetic.numeric4734,
    True.intro⟩

private def initialRows11 : List (Fin 8371) := [4770,4861,4862,4864,4878,4881,4888,4895,5039,5185,5205,5251,5256,5258,5260,5264,5266,5551,5553,5563,6185,6189,6191,6193]

private theorem initialProof11 : AllPriced initialRows11 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4770 (catalogue 4770) (by decide +kernel) PriceChecks.covered4770 PriceArithmetic.numeric4770,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4861 (catalogue 4861) (by decide +kernel) PriceChecks.covered4861 PriceArithmetic.numeric4861,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4862 (catalogue 4862) (by decide +kernel) PriceChecks.covered4862 PriceArithmetic.numeric4862,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4864 (catalogue 4864) (by decide +kernel) PriceChecks.covered4864 PriceArithmetic.numeric4864,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4878 (catalogue 4878) (by decide +kernel) PriceChecks.covered4878 PriceArithmetic.numeric4878,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4881 (catalogue 4881) (by decide +kernel) PriceChecks.covered4881 PriceArithmetic.numeric4881,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4888 (catalogue 4888) (by decide +kernel) PriceChecks.covered4888 PriceArithmetic.numeric4888,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger4895 (catalogue 4895) (by decide +kernel) PriceChecks.covered4895 PriceArithmetic.numeric4895,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5039 (catalogue 5039) (by decide +kernel) PriceChecks.covered5039 PriceArithmetic.numeric5039,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5185 (catalogue 5185) (by decide +kernel) PriceChecks.covered5185 PriceArithmetic.numeric5185,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5205 (catalogue 5205) (by decide +kernel) PriceChecks.covered5205 PriceArithmetic.numeric5205,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5251 (catalogue 5251) (by decide +kernel) PriceChecks.covered5251 PriceArithmetic.numeric5251,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5256 (catalogue 5256) (by decide +kernel) PriceChecks.covered5256 PriceArithmetic.numeric5256,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5258 (catalogue 5258) (by decide +kernel) PriceChecks.covered5258 PriceArithmetic.numeric5258,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5260 (catalogue 5260) (by decide +kernel) PriceChecks.covered5260 PriceArithmetic.numeric5260,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5264 (catalogue 5264) (by decide +kernel) PriceChecks.covered5264 PriceArithmetic.numeric5264,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5266 (catalogue 5266) (by decide +kernel) PriceChecks.covered5266 PriceArithmetic.numeric5266,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5551 (catalogue 5551) (by decide +kernel) PriceChecks.covered5551 PriceArithmetic.numeric5551,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5553 (catalogue 5553) (by decide +kernel) PriceChecks.covered5553 PriceArithmetic.numeric5553,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5563 (catalogue 5563) (by decide +kernel) PriceChecks.covered5563 PriceArithmetic.numeric5563,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6185 (catalogue 6185) (by decide +kernel) PriceChecks.covered6185 PriceArithmetic.numeric6185,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6189 (catalogue 6189) (by decide +kernel) PriceChecks.covered6189 PriceArithmetic.numeric6189,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6191 (catalogue 6191) (by decide +kernel) PriceChecks.covered6191 PriceArithmetic.numeric6191,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6193 (catalogue 6193) (by decide +kernel) PriceChecks.covered6193 PriceArithmetic.numeric6193,
    True.intro⟩

private def initialRows12 : List (Fin 8371) := [6225,6771,6934,6988,7008,7054,7055,7057,7059,7061,7063,7065,7947,7958,8000,8023,8024,8050,8077,8078,8089,8132,8151,8152]

private theorem initialProof12 : AllPriced initialRows12 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6225 (catalogue 6225) (by decide +kernel) PriceChecks.covered6225 PriceArithmetic.numeric6225,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6771 (catalogue 6771) (by decide +kernel) PriceChecks.covered6771 PriceArithmetic.numeric6771,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6934 (catalogue 6934) (by decide +kernel) PriceChecks.covered6934 PriceArithmetic.numeric6934,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6988 (catalogue 6988) (by decide +kernel) PriceChecks.covered6988 PriceArithmetic.numeric6988,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7008 (catalogue 7008) (by decide +kernel) PriceChecks.covered7008 PriceArithmetic.numeric7008,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7054 (catalogue 7054) (by decide +kernel) PriceChecks.covered7054 PriceArithmetic.numeric7054,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7055 (catalogue 7055) (by decide +kernel) PriceChecks.covered7055 PriceArithmetic.numeric7055,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7057 (catalogue 7057) (by decide +kernel) PriceChecks.covered7057 PriceArithmetic.numeric7057,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7059 (catalogue 7059) (by decide +kernel) PriceChecks.covered7059 PriceArithmetic.numeric7059,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7061 (catalogue 7061) (by decide +kernel) PriceChecks.covered7061 PriceArithmetic.numeric7061,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7063 (catalogue 7063) (by decide +kernel) PriceChecks.covered7063 PriceArithmetic.numeric7063,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7065 (catalogue 7065) (by decide +kernel) PriceChecks.covered7065 PriceArithmetic.numeric7065,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7947 (catalogue 7947) (by decide +kernel) PriceChecks.covered7947 PriceArithmetic.numeric7947,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7958 (catalogue 7958) (by decide +kernel) PriceChecks.covered7958 PriceArithmetic.numeric7958,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8000 (catalogue 8000) (by decide +kernel) PriceChecks.covered8000 PriceArithmetic.numeric8000,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8023 (catalogue 8023) (by decide +kernel) PriceChecks.covered8023 PriceArithmetic.numeric8023,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8024 (catalogue 8024) (by decide +kernel) PriceChecks.covered8024 PriceArithmetic.numeric8024,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8050 (catalogue 8050) (by decide +kernel) PriceChecks.covered8050 PriceArithmetic.numeric8050,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8077 (catalogue 8077) (by decide +kernel) PriceChecks.covered8077 PriceArithmetic.numeric8077,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8078 (catalogue 8078) (by decide +kernel) PriceChecks.covered8078 PriceArithmetic.numeric8078,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8089 (catalogue 8089) (by decide +kernel) PriceChecks.covered8089 PriceArithmetic.numeric8089,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8132 (catalogue 8132) (by decide +kernel) PriceChecks.covered8132 PriceArithmetic.numeric8132,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8151 (catalogue 8151) (by decide +kernel) PriceChecks.covered8151 PriceArithmetic.numeric8151,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8152 (catalogue 8152) (by decide +kernel) PriceChecks.covered8152 PriceArithmetic.numeric8152,
    True.intro⟩

private def initialRows13 : List (Fin 8371) := [8154,8155,8156,8157,8158,8163,8166,8167,8170,8180,8193,8195,8196,8197,8199,8204,8205,8206,8210,8218,8220,8223,8319,8321]

private theorem initialProof13 : AllPriced initialRows13 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8154 (catalogue 8154) (by decide +kernel) PriceChecks.covered8154 PriceArithmetic.numeric8154,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8155 (catalogue 8155) (by decide +kernel) PriceChecks.covered8155 PriceArithmetic.numeric8155,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8156 (catalogue 8156) (by decide +kernel) PriceChecks.covered8156 PriceArithmetic.numeric8156,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8157 (catalogue 8157) (by decide +kernel) PriceChecks.covered8157 PriceArithmetic.numeric8157,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8158 (catalogue 8158) (by decide +kernel) PriceChecks.covered8158 PriceArithmetic.numeric8158,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8163 (catalogue 8163) (by decide +kernel) PriceChecks.covered8163 PriceArithmetic.numeric8163,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8166 (catalogue 8166) (by decide +kernel) PriceChecks.covered8166 PriceArithmetic.numeric8166,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8167 (catalogue 8167) (by decide +kernel) PriceChecks.covered8167 PriceArithmetic.numeric8167,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8170 (catalogue 8170) (by decide +kernel) PriceChecks.covered8170 PriceArithmetic.numeric8170,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8180 (catalogue 8180) (by decide +kernel) PriceChecks.covered8180 PriceArithmetic.numeric8180,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8193 (catalogue 8193) (by decide +kernel) PriceChecks.covered8193 PriceArithmetic.numeric8193,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8195 (catalogue 8195) (by decide +kernel) PriceChecks.covered8195 PriceArithmetic.numeric8195,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8196 (catalogue 8196) (by decide +kernel) PriceChecks.covered8196 PriceArithmetic.numeric8196,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8197 (catalogue 8197) (by decide +kernel) PriceChecks.covered8197 PriceArithmetic.numeric8197,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8199 (catalogue 8199) (by decide +kernel) PriceChecks.covered8199 PriceArithmetic.numeric8199,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8204 (catalogue 8204) (by decide +kernel) PriceChecks.covered8204 PriceArithmetic.numeric8204,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8205 (catalogue 8205) (by decide +kernel) PriceChecks.covered8205 PriceArithmetic.numeric8205,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8206 (catalogue 8206) (by decide +kernel) PriceChecks.covered8206 PriceArithmetic.numeric8206,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8210 (catalogue 8210) (by decide +kernel) PriceChecks.covered8210 PriceArithmetic.numeric8210,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8218 (catalogue 8218) (by decide +kernel) PriceChecks.covered8218 PriceArithmetic.numeric8218,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8220 (catalogue 8220) (by decide +kernel) PriceChecks.covered8220 PriceArithmetic.numeric8220,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8223 (catalogue 8223) (by decide +kernel) PriceChecks.covered8223 PriceArithmetic.numeric8223,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8319 (catalogue 8319) (by decide +kernel) PriceChecks.covered8319 PriceArithmetic.numeric8319,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8321 (catalogue 8321) (by decide +kernel) PriceChecks.covered8321 PriceArithmetic.numeric8321,
    True.intro⟩

private def initialRows14 : List (Fin 8371) := [8322,8324,8325,8326,8327,8328,8334,8336,8337,8339,8340,8344,8346,8349,8351,8352,8353,8357,8359,8361,8363,8366,8367,8369]

private theorem initialProof14 : AllPriced initialRows14 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8322 (catalogue 8322) (by decide +kernel) PriceChecks.covered8322 PriceArithmetic.numeric8322,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8324 (catalogue 8324) (by decide +kernel) PriceChecks.covered8324 PriceArithmetic.numeric8324,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8325 (catalogue 8325) (by decide +kernel) PriceChecks.covered8325 PriceArithmetic.numeric8325,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8326 (catalogue 8326) (by decide +kernel) PriceChecks.covered8326 PriceArithmetic.numeric8326,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8327 (catalogue 8327) (by decide +kernel) PriceChecks.covered8327 PriceArithmetic.numeric8327,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8328 (catalogue 8328) (by decide +kernel) PriceChecks.covered8328 PriceArithmetic.numeric8328,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8334 (catalogue 8334) (by decide +kernel) PriceChecks.covered8334 PriceArithmetic.numeric8334,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8336 (catalogue 8336) (by decide +kernel) PriceChecks.covered8336 PriceArithmetic.numeric8336,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8337 (catalogue 8337) (by decide +kernel) PriceChecks.covered8337 PriceArithmetic.numeric8337,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8339 (catalogue 8339) (by decide +kernel) PriceChecks.covered8339 PriceArithmetic.numeric8339,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8340 (catalogue 8340) (by decide +kernel) PriceChecks.covered8340 PriceArithmetic.numeric8340,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8344 (catalogue 8344) (by decide +kernel) PriceChecks.covered8344 PriceArithmetic.numeric8344,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8346 (catalogue 8346) (by decide +kernel) PriceChecks.covered8346 PriceArithmetic.numeric8346,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8349 (catalogue 8349) (by decide +kernel) PriceChecks.covered8349 PriceArithmetic.numeric8349,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8351 (catalogue 8351) (by decide +kernel) PriceChecks.covered8351 PriceArithmetic.numeric8351,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8352 (catalogue 8352) (by decide +kernel) PriceChecks.covered8352 PriceArithmetic.numeric8352,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8353 (catalogue 8353) (by decide +kernel) PriceChecks.covered8353 PriceArithmetic.numeric8353,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8357 (catalogue 8357) (by decide +kernel) PriceChecks.covered8357 PriceArithmetic.numeric8357,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8359 (catalogue 8359) (by decide +kernel) PriceChecks.covered8359 PriceArithmetic.numeric8359,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8361 (catalogue 8361) (by decide +kernel) PriceChecks.covered8361 PriceArithmetic.numeric8361,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8363 (catalogue 8363) (by decide +kernel) PriceChecks.covered8363 PriceArithmetic.numeric8363,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8366 (catalogue 8366) (by decide +kernel) PriceChecks.covered8366 PriceArithmetic.numeric8366,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8367 (catalogue 8367) (by decide +kernel) PriceChecks.covered8367 PriceArithmetic.numeric8367,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8369 (catalogue 8369) (by decide +kernel) PriceChecks.covered8369 PriceArithmetic.numeric8369,
    True.intro⟩

def initialRows : List (Fin 8371) :=
  (((initialRows00++(initialRows01++initialRows02))++((initialRows03++initialRows04)++(initialRows05++initialRows06)))++(((initialRows07++initialRows08)++(initialRows09++initialRows10))++((initialRows11++initialRows12)++(initialRows13++initialRows14))))

theorem initialPaid : AllPriced initialRows :=
  (AllPriced.append (AllPriced.append (AllPriced.append initialProof00 (AllPriced.append initialProof01 initialProof02)) (AllPriced.append (AllPriced.append initialProof03 initialProof04) (AllPriced.append initialProof05 initialProof06))) (AllPriced.append (AllPriced.append (AllPriced.append initialProof07 initialProof08) (AllPriced.append initialProof09 initialProof10)) (AllPriced.append (AllPriced.append initialProof11 initialProof12) (AllPriced.append initialProof13 initialProof14))))

end Levine.BookPair.Verified
