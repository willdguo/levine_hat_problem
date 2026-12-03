import Levine.BookPairProgress.Lists
import Levine.BookPairPriceProgramSound
import Levine.BookPairPriceArithmetic.SelectedPart011
import Levine.BookPairPriceArithmetic.SelectedPart017
import Levine.BookPairPriceArithmetic.SelectedPart022
import Levine.BookPairPriceArithmetic.SelectedPart029
import Levine.BookPairPriceArithmetic.SelectedPart034
import Levine.BookPairPriceArithmetic.SelectedPart045
import Levine.BookPairPriceArithmetic.SelectedPart057
import Levine.BookPairPriceArithmetic.SelectedPart068
import Levine.BookPairPriceArithmetic.SelectedPart069
import Levine.BookPairPriceArithmetic.SelectedPart081
import Levine.BookPairPriceChecks.Group007
import Levine.BookPairPriceChecks.Group008
import Levine.BookPairPriceChecks.Group009
import Levine.BookPairPriceChecks.Group010
import Levine.BookPairPriceChecks.Group011
import Levine.BookPairPriceChecks.Group012
import Levine.BookPairPriceChecks.Group013
import Levine.BookPairPriceChecks.Group014
import Levine.BookPairPriceChecks.Group015
import Levine.BookPairPriceChecks.Group016
import Levine.BookPairPriceChecks.Group017
import Levine.BookPairPriceChecks.Group018
import Levine.BookPairPriceChecks.Group025
import Levine.BookPairPriceChecks.Group026
import Levine.BookPairPriceChecks.Group027
import Levine.BookPairPriceChecks.Group028
import Levine.BookPairPriceChecks.Group029
import Levine.BookPairPriceChecks.Group031
import Levine.BookPairPriceChecks.Group032
import Levine.BookPairPriceChecks.Group033
import Levine.BookPairPriceChecks.Group036
import Levine.BookPairPriceChecks.Group039
import Levine.BookPairPriceChecks.Group040
import Levine.BookPairPriceChecks.Group043
import Levine.BookPairPriceChecks.Group048
import Levine.BookPairPriceChecks.Group049
import Levine.BookPairPriceChecks.Group050
import Levine.BookPairPriceChecks.Group051
import Levine.BookPairPriceChecks.Single017_00
import Levine.BookPairPriceChecks.Single018_00
import Levine.BookPairPriceChecks.Single019_00
import Levine.BookPairPriceChecks.Single021_00
import Levine.BookPairPriceChecks.Single027_00
import Levine.BookPairPriceChecks.Single029_00
import Levine.BookPairPriceChecks.Single049_00
import Levine.BookPairPriceChecks.Single050_00
import Levine.BookPairPriceChecks.Single068_00
import Levine.BookPairPriceChecks.Single069_00
import Levine.BookPairPriceChecks.Suffix011_00
import Levine.BookPairPriceChecks.Suffix024_00
import Levine.BookPairPriceChecks.Suffix027_00
import Levine.BookPairPriceChecks.Suffix029_00
import Levine.BookPairPriceChecks.Suffix034_00
import Levine.BookPairPriceChecks.Suffix041_00
import Levine.BookPairPriceChecks.Suffix043_00
import Levine.BookPairPriceChecks.Suffix049_00
import Levine.BookPairPriceChecks.Suffix050_00
import Levine.BookPairPriceChecks.Suffix061_00
import Levine.BookPairPriceChecks.Suffix081_00

namespace Levine.BookPair.Verified
set_option maxRecDepth 262144
set_option maxHeartbeats 10000000
set_option Elab.async false

private def additionalRows00 : List (Fin 8371) := [30,63,64,65,67,68,69,70,71,72,74,75,76,77,79,81,82,83,84,86,87,88,89,90]

private theorem additionalProof00 : AllPriced additionalRows00 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0030 (catalogue 30) (by decide +kernel) PriceChecks.covered0030 PriceArithmetic.numeric0030,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0063 (catalogue 63) (by decide +kernel) PriceChecks.covered0063 PriceArithmetic.numeric0063,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0064 (catalogue 64) (by decide +kernel) PriceChecks.covered0064 PriceArithmetic.numeric0064,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0065 (catalogue 65) (by decide +kernel) PriceChecks.covered0065 PriceArithmetic.numeric0065,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0067 (catalogue 67) (by decide +kernel) PriceChecks.covered0067 PriceArithmetic.numeric0067,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0068 (catalogue 68) (by decide +kernel) PriceChecks.covered0068 PriceArithmetic.numeric0068,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0069 (catalogue 69) (by decide +kernel) PriceChecks.covered0069 PriceArithmetic.numeric0069,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0070 (catalogue 70) (by decide +kernel) PriceChecks.covered0070 PriceArithmetic.numeric0070,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0071 (catalogue 71) (by decide +kernel) PriceChecks.covered0071 PriceArithmetic.numeric0071,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0072 (catalogue 72) (by decide +kernel) PriceChecks.covered0072 PriceArithmetic.numeric0072,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0074 (catalogue 74) (by decide +kernel) PriceChecks.covered0074 PriceArithmetic.numeric0074,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0075 (catalogue 75) (by decide +kernel) PriceChecks.covered0075 PriceArithmetic.numeric0075,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0076 (catalogue 76) (by decide +kernel) PriceChecks.covered0076 PriceArithmetic.numeric0076,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0077 (catalogue 77) (by decide +kernel) PriceChecks.covered0077 PriceArithmetic.numeric0077,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0079 (catalogue 79) (by decide +kernel) PriceChecks.covered0079 PriceArithmetic.numeric0079,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0081 (catalogue 81) (by decide +kernel) PriceChecks.covered0081 PriceArithmetic.numeric0081,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0082 (catalogue 82) (by decide +kernel) PriceChecks.covered0082 PriceArithmetic.numeric0082,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0083 (catalogue 83) (by decide +kernel) PriceChecks.covered0083 PriceArithmetic.numeric0083,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0084 (catalogue 84) (by decide +kernel) PriceChecks.covered0084 PriceArithmetic.numeric0084,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0086 (catalogue 86) (by decide +kernel) PriceChecks.covered0086 PriceArithmetic.numeric0086,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0087 (catalogue 87) (by decide +kernel) PriceChecks.covered0087 PriceArithmetic.numeric0087,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0088 (catalogue 88) (by decide +kernel) PriceChecks.covered0088 PriceArithmetic.numeric0088,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0089 (catalogue 89) (by decide +kernel) PriceChecks.covered0089 PriceArithmetic.numeric0089,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0090 (catalogue 90) (by decide +kernel) PriceChecks.covered0090 PriceArithmetic.numeric0090,
    True.intro⟩

private def additionalRows01 : List (Fin 8371) := [92,93,94,95,99,100,101,102,103,104,106,108,110,111,112,113,114,115,116,118,120,121,123,124]

private theorem additionalProof01 : AllPriced additionalRows01 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0092 (catalogue 92) (by decide +kernel) PriceChecks.covered0092 PriceArithmetic.numeric0092,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0093 (catalogue 93) (by decide +kernel) PriceChecks.covered0093 PriceArithmetic.numeric0093,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0094 (catalogue 94) (by decide +kernel) PriceChecks.covered0094 PriceArithmetic.numeric0094,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0095 (catalogue 95) (by decide +kernel) PriceChecks.covered0095 PriceArithmetic.numeric0095,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0099 (catalogue 99) (by decide +kernel) PriceChecks.covered0099 PriceArithmetic.numeric0099,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0100 (catalogue 100) (by decide +kernel) PriceChecks.covered0100 PriceArithmetic.numeric0100,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0101 (catalogue 101) (by decide +kernel) PriceChecks.covered0101 PriceArithmetic.numeric0101,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0102 (catalogue 102) (by decide +kernel) PriceChecks.covered0102 PriceArithmetic.numeric0102,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0103 (catalogue 103) (by decide +kernel) PriceChecks.covered0103 PriceArithmetic.numeric0103,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0104 (catalogue 104) (by decide +kernel) PriceChecks.covered0104 PriceArithmetic.numeric0104,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0106 (catalogue 106) (by decide +kernel) PriceChecks.covered0106 PriceArithmetic.numeric0106,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0108 (catalogue 108) (by decide +kernel) PriceChecks.covered0108 PriceArithmetic.numeric0108,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0110 (catalogue 110) (by decide +kernel) PriceChecks.covered0110 PriceArithmetic.numeric0110,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0111 (catalogue 111) (by decide +kernel) PriceChecks.covered0111 PriceArithmetic.numeric0111,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0112 (catalogue 112) (by decide +kernel) PriceChecks.covered0112 PriceArithmetic.numeric0112,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0113 (catalogue 113) (by decide +kernel) PriceChecks.covered0113 PriceArithmetic.numeric0113,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0114 (catalogue 114) (by decide +kernel) PriceChecks.covered0114 PriceArithmetic.numeric0114,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0115 (catalogue 115) (by decide +kernel) PriceChecks.covered0115 PriceArithmetic.numeric0115,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0116 (catalogue 116) (by decide +kernel) PriceChecks.covered0116 PriceArithmetic.numeric0116,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0118 (catalogue 118) (by decide +kernel) PriceChecks.covered0118 PriceArithmetic.numeric0118,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0120 (catalogue 120) (by decide +kernel) PriceChecks.covered0120 PriceArithmetic.numeric0120,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0121 (catalogue 121) (by decide +kernel) PriceChecks.covered0121 PriceArithmetic.numeric0121,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0123 (catalogue 123) (by decide +kernel) PriceChecks.covered0123 PriceArithmetic.numeric0123,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0124 (catalogue 124) (by decide +kernel) PriceChecks.covered0124 PriceArithmetic.numeric0124,
    True.intro⟩

private def additionalRows02 : List (Fin 8371) := [131,132,135,151,152,153,154,155,156,157,158,159,160,161,162,163,165,166,167,168,169,170,200,201]

private theorem additionalProof02 : AllPriced additionalRows02 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0131 (catalogue 131) (by decide +kernel) PriceChecks.covered0131 PriceArithmetic.numeric0131,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0132 (catalogue 132) (by decide +kernel) PriceChecks.covered0132 PriceArithmetic.numeric0132,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0135 (catalogue 135) (by decide +kernel) PriceChecks.covered0135 PriceArithmetic.numeric0135,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0151 (catalogue 151) (by decide +kernel) PriceChecks.covered0151 PriceArithmetic.numeric0151,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0152 (catalogue 152) (by decide +kernel) PriceChecks.covered0152 PriceArithmetic.numeric0152,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0153 (catalogue 153) (by decide +kernel) PriceChecks.covered0153 PriceArithmetic.numeric0153,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0154 (catalogue 154) (by decide +kernel) PriceChecks.covered0154 PriceArithmetic.numeric0154,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0155 (catalogue 155) (by decide +kernel) PriceChecks.covered0155 PriceArithmetic.numeric0155,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0156 (catalogue 156) (by decide +kernel) PriceChecks.covered0156 PriceArithmetic.numeric0156,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0157 (catalogue 157) (by decide +kernel) PriceChecks.covered0157 PriceArithmetic.numeric0157,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0158 (catalogue 158) (by decide +kernel) PriceChecks.covered0158 PriceArithmetic.numeric0158,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0159 (catalogue 159) (by decide +kernel) PriceChecks.covered0159 PriceArithmetic.numeric0159,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0160 (catalogue 160) (by decide +kernel) PriceChecks.covered0160 PriceArithmetic.numeric0160,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0161 (catalogue 161) (by decide +kernel) PriceChecks.covered0161 PriceArithmetic.numeric0161,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0162 (catalogue 162) (by decide +kernel) PriceChecks.covered0162 PriceArithmetic.numeric0162,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0163 (catalogue 163) (by decide +kernel) PriceChecks.covered0163 PriceArithmetic.numeric0163,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0165 (catalogue 165) (by decide +kernel) PriceChecks.covered0165 PriceArithmetic.numeric0165,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0166 (catalogue 166) (by decide +kernel) PriceChecks.covered0166 PriceArithmetic.numeric0166,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0167 (catalogue 167) (by decide +kernel) PriceChecks.covered0167 PriceArithmetic.numeric0167,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0168 (catalogue 168) (by decide +kernel) PriceChecks.covered0168 PriceArithmetic.numeric0168,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0169 (catalogue 169) (by decide +kernel) PriceChecks.covered0169 PriceArithmetic.numeric0169,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0170 (catalogue 170) (by decide +kernel) PriceChecks.covered0170 PriceArithmetic.numeric0170,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0200 (catalogue 200) (by decide +kernel) PriceChecks.covered0200 PriceArithmetic.numeric0200,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0201 (catalogue 201) (by decide +kernel) PriceChecks.covered0201 PriceArithmetic.numeric0201,
    True.intro⟩

private def additionalRows03 : List (Fin 8371) := [202,203,204,205,206,207,208,209,210,212,213,214,215,216,217,221,222,224,228,231,234,235,239,240]

private theorem additionalProof03 : AllPriced additionalRows03 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0202 (catalogue 202) (by decide +kernel) PriceChecks.covered0202 PriceArithmetic.numeric0202,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0203 (catalogue 203) (by decide +kernel) PriceChecks.covered0203 PriceArithmetic.numeric0203,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0204 (catalogue 204) (by decide +kernel) PriceChecks.covered0204 PriceArithmetic.numeric0204,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0205 (catalogue 205) (by decide +kernel) PriceChecks.covered0205 PriceArithmetic.numeric0205,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0206 (catalogue 206) (by decide +kernel) PriceChecks.covered0206 PriceArithmetic.numeric0206,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0207 (catalogue 207) (by decide +kernel) PriceChecks.covered0207 PriceArithmetic.numeric0207,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0208 (catalogue 208) (by decide +kernel) PriceChecks.covered0208 PriceArithmetic.numeric0208,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0209 (catalogue 209) (by decide +kernel) PriceChecks.covered0209 PriceArithmetic.numeric0209,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0210 (catalogue 210) (by decide +kernel) PriceChecks.covered0210 PriceArithmetic.numeric0210,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0212 (catalogue 212) (by decide +kernel) PriceChecks.covered0212 PriceArithmetic.numeric0212,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0213 (catalogue 213) (by decide +kernel) PriceChecks.covered0213 PriceArithmetic.numeric0213,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0214 (catalogue 214) (by decide +kernel) PriceChecks.covered0214 PriceArithmetic.numeric0214,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0215 (catalogue 215) (by decide +kernel) PriceChecks.covered0215 PriceArithmetic.numeric0215,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0216 (catalogue 216) (by decide +kernel) PriceChecks.covered0216 PriceArithmetic.numeric0216,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0217 (catalogue 217) (by decide +kernel) PriceChecks.covered0217 PriceArithmetic.numeric0217,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0221 (catalogue 221) (by decide +kernel) PriceChecks.covered0221 PriceArithmetic.numeric0221,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0222 (catalogue 222) (by decide +kernel) PriceChecks.covered0222 PriceArithmetic.numeric0222,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0224 (catalogue 224) (by decide +kernel) PriceChecks.covered0224 PriceArithmetic.numeric0224,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0228 (catalogue 228) (by decide +kernel) PriceChecks.covered0228 PriceArithmetic.numeric0228,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0231 (catalogue 231) (by decide +kernel) PriceChecks.covered0231 PriceArithmetic.numeric0231,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0234 (catalogue 234) (by decide +kernel) PriceChecks.covered0234 PriceArithmetic.numeric0234,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0235 (catalogue 235) (by decide +kernel) PriceChecks.covered0235 PriceArithmetic.numeric0235,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0239 (catalogue 239) (by decide +kernel) PriceChecks.covered0239 PriceArithmetic.numeric0239,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0240 (catalogue 240) (by decide +kernel) PriceChecks.covered0240 PriceArithmetic.numeric0240,
    True.intro⟩

private def additionalRows04 : List (Fin 8371) := [241,243,254,256,262,263,265,266,272,273,274,275,276,277,279,280,282,283,285,286,287,292,293,294]

private theorem additionalProof04 : AllPriced additionalRows04 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0241 (catalogue 241) (by decide +kernel) PriceChecks.covered0241 PriceArithmetic.numeric0241,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0243 (catalogue 243) (by decide +kernel) PriceChecks.covered0243 PriceArithmetic.numeric0243,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0254 (catalogue 254) (by decide +kernel) PriceChecks.covered0254 PriceArithmetic.numeric0254,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0256 (catalogue 256) (by decide +kernel) PriceChecks.covered0256 PriceArithmetic.numeric0256,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0262 (catalogue 262) (by decide +kernel) PriceChecks.covered0262 PriceArithmetic.numeric0262,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0263 (catalogue 263) (by decide +kernel) PriceChecks.covered0263 PriceArithmetic.numeric0263,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0265 (catalogue 265) (by decide +kernel) PriceChecks.covered0265 PriceArithmetic.numeric0265,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0266 (catalogue 266) (by decide +kernel) PriceChecks.covered0266 PriceArithmetic.numeric0266,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0272 (catalogue 272) (by decide +kernel) PriceChecks.covered0272 PriceArithmetic.numeric0272,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0273 (catalogue 273) (by decide +kernel) PriceChecks.covered0273 PriceArithmetic.numeric0273,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0274 (catalogue 274) (by decide +kernel) PriceChecks.covered0274 PriceArithmetic.numeric0274,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0275 (catalogue 275) (by decide +kernel) PriceChecks.covered0275 PriceArithmetic.numeric0275,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0276 (catalogue 276) (by decide +kernel) PriceChecks.covered0276 PriceArithmetic.numeric0276,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0277 (catalogue 277) (by decide +kernel) PriceChecks.covered0277 PriceArithmetic.numeric0277,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0279 (catalogue 279) (by decide +kernel) PriceChecks.covered0279 PriceArithmetic.numeric0279,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0280 (catalogue 280) (by decide +kernel) PriceChecks.covered0280 PriceArithmetic.numeric0280,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0282 (catalogue 282) (by decide +kernel) PriceChecks.covered0282 PriceArithmetic.numeric0282,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0283 (catalogue 283) (by decide +kernel) PriceChecks.covered0283 PriceArithmetic.numeric0283,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0285 (catalogue 285) (by decide +kernel) PriceChecks.covered0285 PriceArithmetic.numeric0285,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0286 (catalogue 286) (by decide +kernel) PriceChecks.covered0286 PriceArithmetic.numeric0286,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0287 (catalogue 287) (by decide +kernel) PriceChecks.covered0287 PriceArithmetic.numeric0287,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0292 (catalogue 292) (by decide +kernel) PriceChecks.covered0292 PriceArithmetic.numeric0292,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0293 (catalogue 293) (by decide +kernel) PriceChecks.covered0293 PriceArithmetic.numeric0293,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0294 (catalogue 294) (by decide +kernel) PriceChecks.covered0294 PriceArithmetic.numeric0294,
    True.intro⟩

private def additionalRows05 : List (Fin 8371) := [303,304,318,319,969,970,972,973,974,975,976,982,987,989,991,992,993,994,995,996,997,998,1000,1001]

private theorem additionalProof05 : AllPriced additionalRows05 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0303 (catalogue 303) (by decide +kernel) PriceChecks.covered0303 PriceArithmetic.numeric0303,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0304 (catalogue 304) (by decide +kernel) PriceChecks.covered0304 PriceArithmetic.numeric0304,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0318 (catalogue 318) (by decide +kernel) PriceChecks.covered0318 PriceArithmetic.numeric0318,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0319 (catalogue 319) (by decide +kernel) PriceChecks.covered0319 PriceArithmetic.numeric0319,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0969 (catalogue 969) (by decide +kernel) PriceChecks.covered0969 PriceArithmetic.numeric0969,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0970 (catalogue 970) (by decide +kernel) PriceChecks.covered0970 PriceArithmetic.numeric0970,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0972 (catalogue 972) (by decide +kernel) PriceChecks.covered0972 PriceArithmetic.numeric0972,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0973 (catalogue 973) (by decide +kernel) PriceChecks.covered0973 PriceArithmetic.numeric0973,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0974 (catalogue 974) (by decide +kernel) PriceChecks.covered0974 PriceArithmetic.numeric0974,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0975 (catalogue 975) (by decide +kernel) PriceChecks.covered0975 PriceArithmetic.numeric0975,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0976 (catalogue 976) (by decide +kernel) PriceChecks.covered0976 PriceArithmetic.numeric0976,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0982 (catalogue 982) (by decide +kernel) PriceChecks.covered0982 PriceArithmetic.numeric0982,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0987 (catalogue 987) (by decide +kernel) PriceChecks.covered0987 PriceArithmetic.numeric0987,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0989 (catalogue 989) (by decide +kernel) PriceChecks.covered0989 PriceArithmetic.numeric0989,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0991 (catalogue 991) (by decide +kernel) PriceChecks.covered0991 PriceArithmetic.numeric0991,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0992 (catalogue 992) (by decide +kernel) PriceChecks.covered0992 PriceArithmetic.numeric0992,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0993 (catalogue 993) (by decide +kernel) PriceChecks.covered0993 PriceArithmetic.numeric0993,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0994 (catalogue 994) (by decide +kernel) PriceChecks.covered0994 PriceArithmetic.numeric0994,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0995 (catalogue 995) (by decide +kernel) PriceChecks.covered0995 PriceArithmetic.numeric0995,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0996 (catalogue 996) (by decide +kernel) PriceChecks.covered0996 PriceArithmetic.numeric0996,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0997 (catalogue 997) (by decide +kernel) PriceChecks.covered0997 PriceArithmetic.numeric0997,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0998 (catalogue 998) (by decide +kernel) PriceChecks.covered0998 PriceArithmetic.numeric0998,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1000 (catalogue 1000) (by decide +kernel) PriceChecks.covered1000 PriceArithmetic.numeric1000,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1001 (catalogue 1001) (by decide +kernel) PriceChecks.covered1001 PriceArithmetic.numeric1001,
    True.intro⟩

private def additionalRows06 : List (Fin 8371) := [1002,1003,1008,1011,1012,1013,1016,1018,1020,1021,1022,1023,1024,1025,1027,1028,1030,1031,1033,1035,1036,1038,1039,1041]

private theorem additionalProof06 : AllPriced additionalRows06 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1002 (catalogue 1002) (by decide +kernel) PriceChecks.covered1002 PriceArithmetic.numeric1002,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1003 (catalogue 1003) (by decide +kernel) PriceChecks.covered1003 PriceArithmetic.numeric1003,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1008 (catalogue 1008) (by decide +kernel) PriceChecks.covered1008 PriceArithmetic.numeric1008,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1011 (catalogue 1011) (by decide +kernel) PriceChecks.covered1011 PriceArithmetic.numeric1011,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1012 (catalogue 1012) (by decide +kernel) PriceChecks.covered1012 PriceArithmetic.numeric1012,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1013 (catalogue 1013) (by decide +kernel) PriceChecks.covered1013 PriceArithmetic.numeric1013,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1016 (catalogue 1016) (by decide +kernel) PriceChecks.covered1016 PriceArithmetic.numeric1016,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1018 (catalogue 1018) (by decide +kernel) PriceChecks.covered1018 PriceArithmetic.numeric1018,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1020 (catalogue 1020) (by decide +kernel) PriceChecks.covered1020 PriceArithmetic.numeric1020,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1021 (catalogue 1021) (by decide +kernel) PriceChecks.covered1021 PriceArithmetic.numeric1021,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1022 (catalogue 1022) (by decide +kernel) PriceChecks.covered1022 PriceArithmetic.numeric1022,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1023 (catalogue 1023) (by decide +kernel) PriceChecks.covered1023 PriceArithmetic.numeric1023,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1024 (catalogue 1024) (by decide +kernel) PriceChecks.covered1024 PriceArithmetic.numeric1024,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1025 (catalogue 1025) (by decide +kernel) PriceChecks.covered1025 PriceArithmetic.numeric1025,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1027 (catalogue 1027) (by decide +kernel) PriceChecks.covered1027 PriceArithmetic.numeric1027,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1028 (catalogue 1028) (by decide +kernel) PriceChecks.covered1028 PriceArithmetic.numeric1028,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1030 (catalogue 1030) (by decide +kernel) PriceChecks.covered1030 PriceArithmetic.numeric1030,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1031 (catalogue 1031) (by decide +kernel) PriceChecks.covered1031 PriceArithmetic.numeric1031,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1033 (catalogue 1033) (by decide +kernel) PriceChecks.covered1033 PriceArithmetic.numeric1033,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1035 (catalogue 1035) (by decide +kernel) PriceChecks.covered1035 PriceArithmetic.numeric1035,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1036 (catalogue 1036) (by decide +kernel) PriceChecks.covered1036 PriceArithmetic.numeric1036,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1038 (catalogue 1038) (by decide +kernel) PriceChecks.covered1038 PriceArithmetic.numeric1038,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1039 (catalogue 1039) (by decide +kernel) PriceChecks.covered1039 PriceArithmetic.numeric1039,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1041 (catalogue 1041) (by decide +kernel) PriceChecks.covered1041 PriceArithmetic.numeric1041,
    True.intro⟩

private def additionalRows07 : List (Fin 8371) := [1042,1043,1044,1046,1049,1060,1065,1071,1086,1093,1094,1103,1122,1124,1125,1131,1318,1327,1330,1331,1332,1335,1345,1346]

private theorem additionalProof07 : AllPriced additionalRows07 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1042 (catalogue 1042) (by decide +kernel) PriceChecks.covered1042 PriceArithmetic.numeric1042,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1043 (catalogue 1043) (by decide +kernel) PriceChecks.covered1043 PriceArithmetic.numeric1043,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1044 (catalogue 1044) (by decide +kernel) PriceChecks.covered1044 PriceArithmetic.numeric1044,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1046 (catalogue 1046) (by decide +kernel) PriceChecks.covered1046 PriceArithmetic.numeric1046,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1049 (catalogue 1049) (by decide +kernel) PriceChecks.covered1049 PriceArithmetic.numeric1049,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1060 (catalogue 1060) (by decide +kernel) PriceChecks.covered1060 PriceArithmetic.numeric1060,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1065 (catalogue 1065) (by decide +kernel) PriceChecks.covered1065 PriceArithmetic.numeric1065,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1071 (catalogue 1071) (by decide +kernel) PriceChecks.covered1071 PriceArithmetic.numeric1071,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1086 (catalogue 1086) (by decide +kernel) PriceChecks.covered1086 PriceArithmetic.numeric1086,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1093 (catalogue 1093) (by decide +kernel) PriceChecks.covered1093 PriceArithmetic.numeric1093,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1094 (catalogue 1094) (by decide +kernel) PriceChecks.covered1094 PriceArithmetic.numeric1094,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1103 (catalogue 1103) (by decide +kernel) PriceChecks.covered1103 PriceArithmetic.numeric1103,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1122 (catalogue 1122) (by decide +kernel) PriceChecks.covered1122 PriceArithmetic.numeric1122,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1124 (catalogue 1124) (by decide +kernel) PriceChecks.covered1124 PriceArithmetic.numeric1124,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1125 (catalogue 1125) (by decide +kernel) PriceChecks.covered1125 PriceArithmetic.numeric1125,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1131 (catalogue 1131) (by decide +kernel) PriceChecks.covered1131 PriceArithmetic.numeric1131,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1318 (catalogue 1318) (by decide +kernel) PriceChecks.covered1318 PriceArithmetic.numeric1318,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1327 (catalogue 1327) (by decide +kernel) PriceChecks.covered1327 PriceArithmetic.numeric1327,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1330 (catalogue 1330) (by decide +kernel) PriceChecks.covered1330 PriceArithmetic.numeric1330,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1331 (catalogue 1331) (by decide +kernel) PriceChecks.covered1331 PriceArithmetic.numeric1331,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1332 (catalogue 1332) (by decide +kernel) PriceChecks.covered1332 PriceArithmetic.numeric1332,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1335 (catalogue 1335) (by decide +kernel) PriceChecks.covered1335 PriceArithmetic.numeric1335,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1345 (catalogue 1345) (by decide +kernel) PriceChecks.covered1345 PriceArithmetic.numeric1345,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1346 (catalogue 1346) (by decide +kernel) PriceChecks.covered1346 PriceArithmetic.numeric1346,
    True.intro⟩

private def additionalRows08 : List (Fin 8371) := [1349,1352,1353,1354,1356,1360,1367,1376,1377,1378,1379,1380,1381,1383,1385,1386,1387,1388,1389,1390,1391,1392,1394,1395]

private theorem additionalProof08 : AllPriced additionalRows08 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1349 (catalogue 1349) (by decide +kernel) PriceChecks.covered1349 PriceArithmetic.numeric1349,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1352 (catalogue 1352) (by decide +kernel) PriceChecks.covered1352 PriceArithmetic.numeric1352,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1353 (catalogue 1353) (by decide +kernel) PriceChecks.covered1353 PriceArithmetic.numeric1353,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1354 (catalogue 1354) (by decide +kernel) PriceChecks.covered1354 PriceArithmetic.numeric1354,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1356 (catalogue 1356) (by decide +kernel) PriceChecks.covered1356 PriceArithmetic.numeric1356,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1360 (catalogue 1360) (by decide +kernel) PriceChecks.covered1360 PriceArithmetic.numeric1360,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1367 (catalogue 1367) (by decide +kernel) PriceChecks.covered1367 PriceArithmetic.numeric1367,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1376 (catalogue 1376) (by decide +kernel) PriceChecks.covered1376 PriceArithmetic.numeric1376,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1377 (catalogue 1377) (by decide +kernel) PriceChecks.covered1377 PriceArithmetic.numeric1377,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1378 (catalogue 1378) (by decide +kernel) PriceChecks.covered1378 PriceArithmetic.numeric1378,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1379 (catalogue 1379) (by decide +kernel) PriceChecks.covered1379 PriceArithmetic.numeric1379,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1380 (catalogue 1380) (by decide +kernel) PriceChecks.covered1380 PriceArithmetic.numeric1380,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1381 (catalogue 1381) (by decide +kernel) PriceChecks.covered1381 PriceArithmetic.numeric1381,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1383 (catalogue 1383) (by decide +kernel) PriceChecks.covered1383 PriceArithmetic.numeric1383,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1385 (catalogue 1385) (by decide +kernel) PriceChecks.covered1385 PriceArithmetic.numeric1385,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1386 (catalogue 1386) (by decide +kernel) PriceChecks.covered1386 PriceArithmetic.numeric1386,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1387 (catalogue 1387) (by decide +kernel) PriceChecks.covered1387 PriceArithmetic.numeric1387,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1388 (catalogue 1388) (by decide +kernel) PriceChecks.covered1388 PriceArithmetic.numeric1388,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1389 (catalogue 1389) (by decide +kernel) PriceChecks.covered1389 PriceArithmetic.numeric1389,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1390 (catalogue 1390) (by decide +kernel) PriceChecks.covered1390 PriceArithmetic.numeric1390,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1391 (catalogue 1391) (by decide +kernel) PriceChecks.covered1391 PriceArithmetic.numeric1391,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1392 (catalogue 1392) (by decide +kernel) PriceChecks.covered1392 PriceArithmetic.numeric1392,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1394 (catalogue 1394) (by decide +kernel) PriceChecks.covered1394 PriceArithmetic.numeric1394,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1395 (catalogue 1395) (by decide +kernel) PriceChecks.covered1395 PriceArithmetic.numeric1395,
    True.intro⟩

private def additionalRows09 : List (Fin 8371) := [1397,1402,1404,1408,1410,1411,1413,1418,1419,1420,1425,1427,1428,1430,1431,1432,5836,5838,5852,5904,5950,5952,5975,6019]

private theorem additionalProof09 : AllPriced additionalRows09 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1397 (catalogue 1397) (by decide +kernel) PriceChecks.covered1397 PriceArithmetic.numeric1397,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1402 (catalogue 1402) (by decide +kernel) PriceChecks.covered1402 PriceArithmetic.numeric1402,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1404 (catalogue 1404) (by decide +kernel) PriceChecks.covered1404 PriceArithmetic.numeric1404,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1408 (catalogue 1408) (by decide +kernel) PriceChecks.covered1408 PriceArithmetic.numeric1408,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1410 (catalogue 1410) (by decide +kernel) PriceChecks.covered1410 PriceArithmetic.numeric1410,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1411 (catalogue 1411) (by decide +kernel) PriceChecks.covered1411 PriceArithmetic.numeric1411,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1413 (catalogue 1413) (by decide +kernel) PriceChecks.covered1413 PriceArithmetic.numeric1413,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1418 (catalogue 1418) (by decide +kernel) PriceChecks.covered1418 PriceArithmetic.numeric1418,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1419 (catalogue 1419) (by decide +kernel) PriceChecks.covered1419 PriceArithmetic.numeric1419,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1420 (catalogue 1420) (by decide +kernel) PriceChecks.covered1420 PriceArithmetic.numeric1420,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1425 (catalogue 1425) (by decide +kernel) PriceChecks.covered1425 PriceArithmetic.numeric1425,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1427 (catalogue 1427) (by decide +kernel) PriceChecks.covered1427 PriceArithmetic.numeric1427,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1428 (catalogue 1428) (by decide +kernel) PriceChecks.covered1428 PriceArithmetic.numeric1428,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1430 (catalogue 1430) (by decide +kernel) PriceChecks.covered1430 PriceArithmetic.numeric1430,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1431 (catalogue 1431) (by decide +kernel) PriceChecks.covered1431 PriceArithmetic.numeric1431,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1432 (catalogue 1432) (by decide +kernel) PriceChecks.covered1432 PriceArithmetic.numeric1432,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5836 (catalogue 5836) (by decide +kernel) PriceChecks.covered5836 PriceArithmetic.numeric5836,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5838 (catalogue 5838) (by decide +kernel) PriceChecks.covered5838 PriceArithmetic.numeric5838,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5852 (catalogue 5852) (by decide +kernel) PriceChecks.covered5852 PriceArithmetic.numeric5852,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5904 (catalogue 5904) (by decide +kernel) PriceChecks.covered5904 PriceArithmetic.numeric5904,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5950 (catalogue 5950) (by decide +kernel) PriceChecks.covered5950 PriceArithmetic.numeric5950,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5952 (catalogue 5952) (by decide +kernel) PriceChecks.covered5952 PriceArithmetic.numeric5952,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger5975 (catalogue 5975) (by decide +kernel) PriceChecks.covered5975 PriceArithmetic.numeric5975,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6019 (catalogue 6019) (by decide +kernel) PriceChecks.covered6019 PriceArithmetic.numeric6019,
    True.intro⟩

private def additionalRows10 : List (Fin 8371) := [6061,6084,6112,6113,6127,6171,6178,6183,7067,7069,7260,7366,7641,7655,7707,7755,7778,7822,7864,7887,7892,7893,7919,7946]

private theorem additionalProof10 : AllPriced additionalRows10 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6061 (catalogue 6061) (by decide +kernel) PriceChecks.covered6061 PriceArithmetic.numeric6061,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6084 (catalogue 6084) (by decide +kernel) PriceChecks.covered6084 PriceArithmetic.numeric6084,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6112 (catalogue 6112) (by decide +kernel) PriceChecks.covered6112 PriceArithmetic.numeric6112,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6113 (catalogue 6113) (by decide +kernel) PriceChecks.covered6113 PriceArithmetic.numeric6113,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6127 (catalogue 6127) (by decide +kernel) PriceChecks.covered6127 PriceArithmetic.numeric6127,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6171 (catalogue 6171) (by decide +kernel) PriceChecks.covered6171 PriceArithmetic.numeric6171,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6178 (catalogue 6178) (by decide +kernel) PriceChecks.covered6178 PriceArithmetic.numeric6178,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger6183 (catalogue 6183) (by decide +kernel) PriceChecks.covered6183 PriceArithmetic.numeric6183,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7067 (catalogue 7067) (by decide +kernel) PriceChecks.covered7067 PriceArithmetic.numeric7067,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7069 (catalogue 7069) (by decide +kernel) PriceChecks.covered7069 PriceArithmetic.numeric7069,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7260 (catalogue 7260) (by decide +kernel) PriceChecks.covered7260 PriceArithmetic.numeric7260,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7366 (catalogue 7366) (by decide +kernel) PriceChecks.covered7366 PriceArithmetic.numeric7366,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7641 (catalogue 7641) (by decide +kernel) PriceChecks.covered7641 PriceArithmetic.numeric7641,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7655 (catalogue 7655) (by decide +kernel) PriceChecks.covered7655 PriceArithmetic.numeric7655,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7707 (catalogue 7707) (by decide +kernel) PriceChecks.covered7707 PriceArithmetic.numeric7707,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7755 (catalogue 7755) (by decide +kernel) PriceChecks.covered7755 PriceArithmetic.numeric7755,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7778 (catalogue 7778) (by decide +kernel) PriceChecks.covered7778 PriceArithmetic.numeric7778,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7822 (catalogue 7822) (by decide +kernel) PriceChecks.covered7822 PriceArithmetic.numeric7822,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7864 (catalogue 7864) (by decide +kernel) PriceChecks.covered7864 PriceArithmetic.numeric7864,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7887 (catalogue 7887) (by decide +kernel) PriceChecks.covered7887 PriceArithmetic.numeric7887,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7892 (catalogue 7892) (by decide +kernel) PriceChecks.covered7892 PriceArithmetic.numeric7892,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7893 (catalogue 7893) (by decide +kernel) PriceChecks.covered7893 PriceArithmetic.numeric7893,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7919 (catalogue 7919) (by decide +kernel) PriceChecks.covered7919 PriceArithmetic.numeric7919,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger7946 (catalogue 7946) (by decide +kernel) PriceChecks.covered7946 PriceArithmetic.numeric7946,
    True.intro⟩

private def additionalRows11 : List (Fin 8371) := [8134,8135,8137,8138,8139,8140,8141,8142,8143,8144,8146,8147,8232,8233,8234,8235,8236,8237,8238,8239,8240,8241,8242,8244]

private theorem additionalProof11 : AllPriced additionalRows11 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8134 (catalogue 8134) (by decide +kernel) PriceChecks.covered8134 PriceArithmetic.numeric8134,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8135 (catalogue 8135) (by decide +kernel) PriceChecks.covered8135 PriceArithmetic.numeric8135,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8137 (catalogue 8137) (by decide +kernel) PriceChecks.covered8137 PriceArithmetic.numeric8137,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8138 (catalogue 8138) (by decide +kernel) PriceChecks.covered8138 PriceArithmetic.numeric8138,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8139 (catalogue 8139) (by decide +kernel) PriceChecks.covered8139 PriceArithmetic.numeric8139,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8140 (catalogue 8140) (by decide +kernel) PriceChecks.covered8140 PriceArithmetic.numeric8140,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8141 (catalogue 8141) (by decide +kernel) PriceChecks.covered8141 PriceArithmetic.numeric8141,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8142 (catalogue 8142) (by decide +kernel) PriceChecks.covered8142 PriceArithmetic.numeric8142,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8143 (catalogue 8143) (by decide +kernel) PriceChecks.covered8143 PriceArithmetic.numeric8143,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8144 (catalogue 8144) (by decide +kernel) PriceChecks.covered8144 PriceArithmetic.numeric8144,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8146 (catalogue 8146) (by decide +kernel) PriceChecks.covered8146 PriceArithmetic.numeric8146,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8147 (catalogue 8147) (by decide +kernel) PriceChecks.covered8147 PriceArithmetic.numeric8147,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8232 (catalogue 8232) (by decide +kernel) PriceChecks.covered8232 PriceArithmetic.numeric8232,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8233 (catalogue 8233) (by decide +kernel) PriceChecks.covered8233 PriceArithmetic.numeric8233,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8234 (catalogue 8234) (by decide +kernel) PriceChecks.covered8234 PriceArithmetic.numeric8234,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8235 (catalogue 8235) (by decide +kernel) PriceChecks.covered8235 PriceArithmetic.numeric8235,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8236 (catalogue 8236) (by decide +kernel) PriceChecks.covered8236 PriceArithmetic.numeric8236,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8237 (catalogue 8237) (by decide +kernel) PriceChecks.covered8237 PriceArithmetic.numeric8237,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8238 (catalogue 8238) (by decide +kernel) PriceChecks.covered8238 PriceArithmetic.numeric8238,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8239 (catalogue 8239) (by decide +kernel) PriceChecks.covered8239 PriceArithmetic.numeric8239,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8240 (catalogue 8240) (by decide +kernel) PriceChecks.covered8240 PriceArithmetic.numeric8240,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8241 (catalogue 8241) (by decide +kernel) PriceChecks.covered8241 PriceArithmetic.numeric8241,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8242 (catalogue 8242) (by decide +kernel) PriceChecks.covered8242 PriceArithmetic.numeric8242,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8244 (catalogue 8244) (by decide +kernel) PriceChecks.covered8244 PriceArithmetic.numeric8244,
    True.intro⟩

private def additionalRows12 : List (Fin 8371) := [8245,8246,8247,8248,8249,8250,8251,8252,8253,8254,8255,8256,8257,8258,8259,8260,8261,8262,8263]

private theorem additionalProof12 : AllPriced additionalRows12 :=
  ⟨
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8245 (catalogue 8245) (by decide +kernel) PriceChecks.covered8245 PriceArithmetic.numeric8245,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8246 (catalogue 8246) (by decide +kernel) PriceChecks.covered8246 PriceArithmetic.numeric8246,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8247 (catalogue 8247) (by decide +kernel) PriceChecks.covered8247 PriceArithmetic.numeric8247,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8248 (catalogue 8248) (by decide +kernel) PriceChecks.covered8248 PriceArithmetic.numeric8248,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8249 (catalogue 8249) (by decide +kernel) PriceChecks.covered8249 PriceArithmetic.numeric8249,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8250 (catalogue 8250) (by decide +kernel) PriceChecks.covered8250 PriceArithmetic.numeric8250,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8251 (catalogue 8251) (by decide +kernel) PriceChecks.covered8251 PriceArithmetic.numeric8251,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8252 (catalogue 8252) (by decide +kernel) PriceChecks.covered8252 PriceArithmetic.numeric8252,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8253 (catalogue 8253) (by decide +kernel) PriceChecks.covered8253 PriceArithmetic.numeric8253,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8254 (catalogue 8254) (by decide +kernel) PriceChecks.covered8254 PriceArithmetic.numeric8254,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8255 (catalogue 8255) (by decide +kernel) PriceChecks.covered8255 PriceArithmetic.numeric8255,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8256 (catalogue 8256) (by decide +kernel) PriceChecks.covered8256 PriceArithmetic.numeric8256,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8257 (catalogue 8257) (by decide +kernel) PriceChecks.covered8257 PriceArithmetic.numeric8257,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8258 (catalogue 8258) (by decide +kernel) PriceChecks.covered8258 PriceArithmetic.numeric8258,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8259 (catalogue 8259) (by decide +kernel) PriceChecks.covered8259 PriceArithmetic.numeric8259,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8260 (catalogue 8260) (by decide +kernel) PriceChecks.covered8260 PriceArithmetic.numeric8260,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8261 (catalogue 8261) (by decide +kernel) PriceChecks.covered8261 PriceArithmetic.numeric8261,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8262 (catalogue 8262) (by decide +kernel) PriceChecks.covered8262 PriceArithmetic.numeric8262,
    PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8263 (catalogue 8263) (by decide +kernel) PriceChecks.covered8263 PriceArithmetic.numeric8263,
    True.intro⟩

def additionalRows : List (Fin 8371) :=
  (((additionalRows00++(additionalRows01++additionalRows02))++(additionalRows03++(additionalRows04++additionalRows05)))++((additionalRows06++(additionalRows07++additionalRows08))++((additionalRows09++additionalRows10)++(additionalRows11++additionalRows12))))

theorem additionalPaid : AllPriced additionalRows :=
  (AllPriced.append (AllPriced.append (AllPriced.append additionalProof00 (AllPriced.append additionalProof01 additionalProof02)) (AllPriced.append additionalProof03 (AllPriced.append additionalProof04 additionalProof05))) (AllPriced.append (AllPriced.append additionalProof06 (AllPriced.append additionalProof07 additionalProof08)) (AllPriced.append (AllPriced.append additionalProof09 additionalProof10) (AllPriced.append additionalProof11 additionalProof12))))

end Levine.BookPair.Verified
