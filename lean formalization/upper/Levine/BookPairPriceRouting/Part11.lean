import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part022
import Levine.BookPairPriceArithmetic.Part023
import Levine.BookPairPriceArithmetic.Part026
import Levine.BookPairPriceArithmetic.Part029
import Levine.BookPairPriceArithmetic.Part034
import Levine.BookPairPriceChecks.Group005
import Levine.BookPairPriceChecks.Group006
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
import Levine.BookPairPriceChecks.Single021_00
import Levine.BookPairPriceChecks.Single023_00
import Levine.BookPairPriceChecks.Single026_00
import Levine.BookPairPriceChecks.Single027_00
import Levine.BookPairPriceChecks.Single029_00
import Levine.BookPairPriceChecks.Suffix024_00
import Levine.BookPairPriceChecks.Suffix027_00
import Levine.BookPairPriceChecks.Suffix029_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0106 : (catalogue 106).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0106 (catalogue 106) (by decide +kernel)
    PriceChecks.covered0106 PriceArithmetic.numeric0106

private theorem accepted0108 : (catalogue 108).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0108 (catalogue 108) (by decide +kernel)
    PriceChecks.covered0108 PriceArithmetic.numeric0108

private theorem accepted0110 : (catalogue 110).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0110 (catalogue 110) (by decide +kernel)
    PriceChecks.covered0110 PriceArithmetic.numeric0110

private theorem accepted0111 : (catalogue 111).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0111 (catalogue 111) (by decide +kernel)
    PriceChecks.covered0111 PriceArithmetic.numeric0111

private theorem accepted0112 : (catalogue 112).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0112 (catalogue 112) (by decide +kernel)
    PriceChecks.covered0112 PriceArithmetic.numeric0112

private theorem accepted0113 : (catalogue 113).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0113 (catalogue 113) (by decide +kernel)
    PriceChecks.covered0113 PriceArithmetic.numeric0113

private theorem accepted0114 : (catalogue 114).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0114 (catalogue 114) (by decide +kernel)
    PriceChecks.covered0114 PriceArithmetic.numeric0114

private theorem accepted0115 : (catalogue 115).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0115 (catalogue 115) (by decide +kernel)
    PriceChecks.covered0115 PriceArithmetic.numeric0115

private theorem accepted0116 : (catalogue 116).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0116 (catalogue 116) (by decide +kernel)
    PriceChecks.covered0116 PriceArithmetic.numeric0116

private theorem accepted0118 : (catalogue 118).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0118 (catalogue 118) (by decide +kernel)
    PriceChecks.covered0118 PriceArithmetic.numeric0118

private theorem accepted0120 : (catalogue 120).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0120 (catalogue 120) (by decide +kernel)
    PriceChecks.covered0120 PriceArithmetic.numeric0120

private theorem accepted0121 : (catalogue 121).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0121 (catalogue 121) (by decide +kernel)
    PriceChecks.covered0121 PriceArithmetic.numeric0121

private theorem accepted0123 : (catalogue 123).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0123 (catalogue 123) (by decide +kernel)
    PriceChecks.covered0123 PriceArithmetic.numeric0123

private theorem accepted0124 : (catalogue 124).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0124 (catalogue 124) (by decide +kernel)
    PriceChecks.covered0124 PriceArithmetic.numeric0124

private theorem accepted0130 : (catalogue 130).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0130 (catalogue 130) (by decide +kernel)
    PriceChecks.covered0130 PriceArithmetic.numeric0130

private theorem accepted0131 : (catalogue 131).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0131 (catalogue 131) (by decide +kernel)
    PriceChecks.covered0131 PriceArithmetic.numeric0131

theorem pricePart06 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (96+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 96)=106 := by decide +kernel
    exact eq.symm ▸ accepted0106
  · have eq : Disposition.positive (Fin.ofNat 779 97)=108 := by decide +kernel
    exact eq.symm ▸ accepted0108
  · have eq : Disposition.positive (Fin.ofNat 779 98)=110 := by decide +kernel
    exact eq.symm ▸ accepted0110
  · have eq : Disposition.positive (Fin.ofNat 779 99)=111 := by decide +kernel
    exact eq.symm ▸ accepted0111
  · have eq : Disposition.positive (Fin.ofNat 779 100)=112 := by decide +kernel
    exact eq.symm ▸ accepted0112
  · have eq : Disposition.positive (Fin.ofNat 779 101)=113 := by decide +kernel
    exact eq.symm ▸ accepted0113
  · have eq : Disposition.positive (Fin.ofNat 779 102)=114 := by decide +kernel
    exact eq.symm ▸ accepted0114
  · have eq : Disposition.positive (Fin.ofNat 779 103)=115 := by decide +kernel
    exact eq.symm ▸ accepted0115
  · have eq : Disposition.positive (Fin.ofNat 779 104)=116 := by decide +kernel
    exact eq.symm ▸ accepted0116
  · have eq : Disposition.positive (Fin.ofNat 779 105)=118 := by decide +kernel
    exact eq.symm ▸ accepted0118
  · have eq : Disposition.positive (Fin.ofNat 779 106)=120 := by decide +kernel
    exact eq.symm ▸ accepted0120
  · have eq : Disposition.positive (Fin.ofNat 779 107)=121 := by decide +kernel
    exact eq.symm ▸ accepted0121
  · have eq : Disposition.positive (Fin.ofNat 779 108)=123 := by decide +kernel
    exact eq.symm ▸ accepted0123
  · have eq : Disposition.positive (Fin.ofNat 779 109)=124 := by decide +kernel
    exact eq.symm ▸ accepted0124
  · have eq : Disposition.positive (Fin.ofNat 779 110)=130 := by decide +kernel
    exact eq.symm ▸ accepted0130
  · have eq : Disposition.positive (Fin.ofNat 779 111)=131 := by decide +kernel
    exact eq.symm ▸ accepted0131

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0132 : (catalogue 132).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0132 (catalogue 132) (by decide +kernel)
    PriceChecks.covered0132 PriceArithmetic.numeric0132

private theorem accepted0133 : (catalogue 133).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0133 (catalogue 133) (by decide +kernel)
    PriceChecks.covered0133 PriceArithmetic.numeric0133

private theorem accepted0134 : (catalogue 134).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0134 (catalogue 134) (by decide +kernel)
    PriceChecks.covered0134 PriceArithmetic.numeric0134

private theorem accepted0135 : (catalogue 135).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0135 (catalogue 135) (by decide +kernel)
    PriceChecks.covered0135 PriceArithmetic.numeric0135

private theorem accepted0136 : (catalogue 136).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0136 (catalogue 136) (by decide +kernel)
    PriceChecks.covered0136 PriceArithmetic.numeric0136

private theorem accepted0138 : (catalogue 138).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0138 (catalogue 138) (by decide +kernel)
    PriceChecks.covered0138 PriceArithmetic.numeric0138

private theorem accepted0140 : (catalogue 140).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0140 (catalogue 140) (by decide +kernel)
    PriceChecks.covered0140 PriceArithmetic.numeric0140

private theorem accepted0141 : (catalogue 141).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0141 (catalogue 141) (by decide +kernel)
    PriceChecks.covered0141 PriceArithmetic.numeric0141

private theorem accepted0143 : (catalogue 143).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0143 (catalogue 143) (by decide +kernel)
    PriceChecks.covered0143 PriceArithmetic.numeric0143

private theorem accepted0145 : (catalogue 145).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0145 (catalogue 145) (by decide +kernel)
    PriceChecks.covered0145 PriceArithmetic.numeric0145

private theorem accepted0146 : (catalogue 146).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0146 (catalogue 146) (by decide +kernel)
    PriceChecks.covered0146 PriceArithmetic.numeric0146

private theorem accepted0147 : (catalogue 147).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0147 (catalogue 147) (by decide +kernel)
    PriceChecks.covered0147 PriceArithmetic.numeric0147

private theorem accepted0148 : (catalogue 148).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0148 (catalogue 148) (by decide +kernel)
    PriceChecks.covered0148 PriceArithmetic.numeric0148

private theorem accepted0150 : (catalogue 150).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0150 (catalogue 150) (by decide +kernel)
    PriceChecks.covered0150 PriceArithmetic.numeric0150

private theorem accepted0151 : (catalogue 151).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0151 (catalogue 151) (by decide +kernel)
    PriceChecks.covered0151 PriceArithmetic.numeric0151

private theorem accepted0152 : (catalogue 152).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0152 (catalogue 152) (by decide +kernel)
    PriceChecks.covered0152 PriceArithmetic.numeric0152

theorem pricePart07 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (112+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 112)=132 := by decide +kernel
    exact eq.symm ▸ accepted0132
  · have eq : Disposition.positive (Fin.ofNat 779 113)=133 := by decide +kernel
    exact eq.symm ▸ accepted0133
  · have eq : Disposition.positive (Fin.ofNat 779 114)=134 := by decide +kernel
    exact eq.symm ▸ accepted0134
  · have eq : Disposition.positive (Fin.ofNat 779 115)=135 := by decide +kernel
    exact eq.symm ▸ accepted0135
  · have eq : Disposition.positive (Fin.ofNat 779 116)=136 := by decide +kernel
    exact eq.symm ▸ accepted0136
  · have eq : Disposition.positive (Fin.ofNat 779 117)=138 := by decide +kernel
    exact eq.symm ▸ accepted0138
  · have eq : Disposition.positive (Fin.ofNat 779 118)=140 := by decide +kernel
    exact eq.symm ▸ accepted0140
  · have eq : Disposition.positive (Fin.ofNat 779 119)=141 := by decide +kernel
    exact eq.symm ▸ accepted0141
  · have eq : Disposition.positive (Fin.ofNat 779 120)=143 := by decide +kernel
    exact eq.symm ▸ accepted0143
  · have eq : Disposition.positive (Fin.ofNat 779 121)=145 := by decide +kernel
    exact eq.symm ▸ accepted0145
  · have eq : Disposition.positive (Fin.ofNat 779 122)=146 := by decide +kernel
    exact eq.symm ▸ accepted0146
  · have eq : Disposition.positive (Fin.ofNat 779 123)=147 := by decide +kernel
    exact eq.symm ▸ accepted0147
  · have eq : Disposition.positive (Fin.ofNat 779 124)=148 := by decide +kernel
    exact eq.symm ▸ accepted0148
  · have eq : Disposition.positive (Fin.ofNat 779 125)=150 := by decide +kernel
    exact eq.symm ▸ accepted0150
  · have eq : Disposition.positive (Fin.ofNat 779 126)=151 := by decide +kernel
    exact eq.symm ▸ accepted0151
  · have eq : Disposition.positive (Fin.ofNat 779 127)=152 := by decide +kernel
    exact eq.symm ▸ accepted0152

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0153 : (catalogue 153).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0153 (catalogue 153) (by decide +kernel)
    PriceChecks.covered0153 PriceArithmetic.numeric0153

private theorem accepted0154 : (catalogue 154).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0154 (catalogue 154) (by decide +kernel)
    PriceChecks.covered0154 PriceArithmetic.numeric0154

private theorem accepted0155 : (catalogue 155).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0155 (catalogue 155) (by decide +kernel)
    PriceChecks.covered0155 PriceArithmetic.numeric0155

private theorem accepted0156 : (catalogue 156).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0156 (catalogue 156) (by decide +kernel)
    PriceChecks.covered0156 PriceArithmetic.numeric0156

private theorem accepted0157 : (catalogue 157).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0157 (catalogue 157) (by decide +kernel)
    PriceChecks.covered0157 PriceArithmetic.numeric0157

private theorem accepted0158 : (catalogue 158).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0158 (catalogue 158) (by decide +kernel)
    PriceChecks.covered0158 PriceArithmetic.numeric0158

private theorem accepted0159 : (catalogue 159).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0159 (catalogue 159) (by decide +kernel)
    PriceChecks.covered0159 PriceArithmetic.numeric0159

private theorem accepted0160 : (catalogue 160).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0160 (catalogue 160) (by decide +kernel)
    PriceChecks.covered0160 PriceArithmetic.numeric0160

private theorem accepted0161 : (catalogue 161).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0161 (catalogue 161) (by decide +kernel)
    PriceChecks.covered0161 PriceArithmetic.numeric0161

private theorem accepted0162 : (catalogue 162).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0162 (catalogue 162) (by decide +kernel)
    PriceChecks.covered0162 PriceArithmetic.numeric0162

private theorem accepted0163 : (catalogue 163).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0163 (catalogue 163) (by decide +kernel)
    PriceChecks.covered0163 PriceArithmetic.numeric0163

private theorem accepted0165 : (catalogue 165).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0165 (catalogue 165) (by decide +kernel)
    PriceChecks.covered0165 PriceArithmetic.numeric0165

private theorem accepted0166 : (catalogue 166).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0166 (catalogue 166) (by decide +kernel)
    PriceChecks.covered0166 PriceArithmetic.numeric0166

private theorem accepted0167 : (catalogue 167).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0167 (catalogue 167) (by decide +kernel)
    PriceChecks.covered0167 PriceArithmetic.numeric0167

private theorem accepted0168 : (catalogue 168).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0168 (catalogue 168) (by decide +kernel)
    PriceChecks.covered0168 PriceArithmetic.numeric0168

private theorem accepted0169 : (catalogue 169).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0169 (catalogue 169) (by decide +kernel)
    PriceChecks.covered0169 PriceArithmetic.numeric0169

theorem pricePart08 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (128+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 128)=153 := by decide +kernel
    exact eq.symm ▸ accepted0153
  · have eq : Disposition.positive (Fin.ofNat 779 129)=154 := by decide +kernel
    exact eq.symm ▸ accepted0154
  · have eq : Disposition.positive (Fin.ofNat 779 130)=155 := by decide +kernel
    exact eq.symm ▸ accepted0155
  · have eq : Disposition.positive (Fin.ofNat 779 131)=156 := by decide +kernel
    exact eq.symm ▸ accepted0156
  · have eq : Disposition.positive (Fin.ofNat 779 132)=157 := by decide +kernel
    exact eq.symm ▸ accepted0157
  · have eq : Disposition.positive (Fin.ofNat 779 133)=158 := by decide +kernel
    exact eq.symm ▸ accepted0158
  · have eq : Disposition.positive (Fin.ofNat 779 134)=159 := by decide +kernel
    exact eq.symm ▸ accepted0159
  · have eq : Disposition.positive (Fin.ofNat 779 135)=160 := by decide +kernel
    exact eq.symm ▸ accepted0160
  · have eq : Disposition.positive (Fin.ofNat 779 136)=161 := by decide +kernel
    exact eq.symm ▸ accepted0161
  · have eq : Disposition.positive (Fin.ofNat 779 137)=162 := by decide +kernel
    exact eq.symm ▸ accepted0162
  · have eq : Disposition.positive (Fin.ofNat 779 138)=163 := by decide +kernel
    exact eq.symm ▸ accepted0163
  · have eq : Disposition.positive (Fin.ofNat 779 139)=165 := by decide +kernel
    exact eq.symm ▸ accepted0165
  · have eq : Disposition.positive (Fin.ofNat 779 140)=166 := by decide +kernel
    exact eq.symm ▸ accepted0166
  · have eq : Disposition.positive (Fin.ofNat 779 141)=167 := by decide +kernel
    exact eq.symm ▸ accepted0167
  · have eq : Disposition.positive (Fin.ofNat 779 142)=168 := by decide +kernel
    exact eq.symm ▸ accepted0168
  · have eq : Disposition.positive (Fin.ofNat 779 143)=169 := by decide +kernel
    exact eq.symm ▸ accepted0169

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0170 : (catalogue 170).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0170 (catalogue 170) (by decide +kernel)
    PriceChecks.covered0170 PriceArithmetic.numeric0170

private theorem accepted0171 : (catalogue 171).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0171 (catalogue 171) (by decide +kernel)
    PriceChecks.covered0171 PriceArithmetic.numeric0171

private theorem accepted0173 : (catalogue 173).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0173 (catalogue 173) (by decide +kernel)
    PriceChecks.covered0173 PriceArithmetic.numeric0173

private theorem accepted0177 : (catalogue 177).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0177 (catalogue 177) (by decide +kernel)
    PriceChecks.covered0177 PriceArithmetic.numeric0177

private theorem accepted0179 : (catalogue 179).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0179 (catalogue 179) (by decide +kernel)
    PriceChecks.covered0179 PriceArithmetic.numeric0179

private theorem accepted0180 : (catalogue 180).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0180 (catalogue 180) (by decide +kernel)
    PriceChecks.covered0180 PriceArithmetic.numeric0180

private theorem accepted0181 : (catalogue 181).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0181 (catalogue 181) (by decide +kernel)
    PriceChecks.covered0181 PriceArithmetic.numeric0181

private theorem accepted0182 : (catalogue 182).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0182 (catalogue 182) (by decide +kernel)
    PriceChecks.covered0182 PriceArithmetic.numeric0182

private theorem accepted0183 : (catalogue 183).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0183 (catalogue 183) (by decide +kernel)
    PriceChecks.covered0183 PriceArithmetic.numeric0183

private theorem accepted0184 : (catalogue 184).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0184 (catalogue 184) (by decide +kernel)
    PriceChecks.covered0184 PriceArithmetic.numeric0184

private theorem accepted0187 : (catalogue 187).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0187 (catalogue 187) (by decide +kernel)
    PriceChecks.covered0187 PriceArithmetic.numeric0187

private theorem accepted0194 : (catalogue 194).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0194 (catalogue 194) (by decide +kernel)
    PriceChecks.covered0194 PriceArithmetic.numeric0194

private theorem accepted0195 : (catalogue 195).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0195 (catalogue 195) (by decide +kernel)
    PriceChecks.covered0195 PriceArithmetic.numeric0195

private theorem accepted0196 : (catalogue 196).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0196 (catalogue 196) (by decide +kernel)
    PriceChecks.covered0196 PriceArithmetic.numeric0196

private theorem accepted0197 : (catalogue 197).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0197 (catalogue 197) (by decide +kernel)
    PriceChecks.covered0197 PriceArithmetic.numeric0197

private theorem accepted0198 : (catalogue 198).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0198 (catalogue 198) (by decide +kernel)
    PriceChecks.covered0198 PriceArithmetic.numeric0198

theorem pricePart09 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (144+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 144)=170 := by decide +kernel
    exact eq.symm ▸ accepted0170
  · have eq : Disposition.positive (Fin.ofNat 779 145)=171 := by decide +kernel
    exact eq.symm ▸ accepted0171
  · have eq : Disposition.positive (Fin.ofNat 779 146)=173 := by decide +kernel
    exact eq.symm ▸ accepted0173
  · have eq : Disposition.positive (Fin.ofNat 779 147)=177 := by decide +kernel
    exact eq.symm ▸ accepted0177
  · have eq : Disposition.positive (Fin.ofNat 779 148)=179 := by decide +kernel
    exact eq.symm ▸ accepted0179
  · have eq : Disposition.positive (Fin.ofNat 779 149)=180 := by decide +kernel
    exact eq.symm ▸ accepted0180
  · have eq : Disposition.positive (Fin.ofNat 779 150)=181 := by decide +kernel
    exact eq.symm ▸ accepted0181
  · have eq : Disposition.positive (Fin.ofNat 779 151)=182 := by decide +kernel
    exact eq.symm ▸ accepted0182
  · have eq : Disposition.positive (Fin.ofNat 779 152)=183 := by decide +kernel
    exact eq.symm ▸ accepted0183
  · have eq : Disposition.positive (Fin.ofNat 779 153)=184 := by decide +kernel
    exact eq.symm ▸ accepted0184
  · have eq : Disposition.positive (Fin.ofNat 779 154)=187 := by decide +kernel
    exact eq.symm ▸ accepted0187
  · have eq : Disposition.positive (Fin.ofNat 779 155)=194 := by decide +kernel
    exact eq.symm ▸ accepted0194
  · have eq : Disposition.positive (Fin.ofNat 779 156)=195 := by decide +kernel
    exact eq.symm ▸ accepted0195
  · have eq : Disposition.positive (Fin.ofNat 779 157)=196 := by decide +kernel
    exact eq.symm ▸ accepted0196
  · have eq : Disposition.positive (Fin.ofNat 779 158)=197 := by decide +kernel
    exact eq.symm ▸ accepted0197
  · have eq : Disposition.positive (Fin.ofNat 779 159)=198 := by decide +kernel
    exact eq.symm ▸ accepted0198

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0199 : (catalogue 199).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0199 (catalogue 199) (by decide +kernel)
    PriceChecks.covered0199 PriceArithmetic.numeric0199

private theorem accepted0200 : (catalogue 200).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0200 (catalogue 200) (by decide +kernel)
    PriceChecks.covered0200 PriceArithmetic.numeric0200

private theorem accepted0201 : (catalogue 201).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0201 (catalogue 201) (by decide +kernel)
    PriceChecks.covered0201 PriceArithmetic.numeric0201

private theorem accepted0202 : (catalogue 202).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0202 (catalogue 202) (by decide +kernel)
    PriceChecks.covered0202 PriceArithmetic.numeric0202

private theorem accepted0203 : (catalogue 203).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0203 (catalogue 203) (by decide +kernel)
    PriceChecks.covered0203 PriceArithmetic.numeric0203

private theorem accepted0204 : (catalogue 204).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0204 (catalogue 204) (by decide +kernel)
    PriceChecks.covered0204 PriceArithmetic.numeric0204

private theorem accepted0205 : (catalogue 205).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0205 (catalogue 205) (by decide +kernel)
    PriceChecks.covered0205 PriceArithmetic.numeric0205

private theorem accepted0206 : (catalogue 206).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0206 (catalogue 206) (by decide +kernel)
    PriceChecks.covered0206 PriceArithmetic.numeric0206

private theorem accepted0207 : (catalogue 207).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0207 (catalogue 207) (by decide +kernel)
    PriceChecks.covered0207 PriceArithmetic.numeric0207

private theorem accepted0208 : (catalogue 208).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0208 (catalogue 208) (by decide +kernel)
    PriceChecks.covered0208 PriceArithmetic.numeric0208

private theorem accepted0209 : (catalogue 209).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0209 (catalogue 209) (by decide +kernel)
    PriceChecks.covered0209 PriceArithmetic.numeric0209

private theorem accepted0210 : (catalogue 210).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0210 (catalogue 210) (by decide +kernel)
    PriceChecks.covered0210 PriceArithmetic.numeric0210

private theorem accepted0211 : (catalogue 211).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0211 (catalogue 211) (by decide +kernel)
    PriceChecks.covered0211 PriceArithmetic.numeric0211

private theorem accepted0212 : (catalogue 212).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0212 (catalogue 212) (by decide +kernel)
    PriceChecks.covered0212 PriceArithmetic.numeric0212

private theorem accepted0213 : (catalogue 213).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0213 (catalogue 213) (by decide +kernel)
    PriceChecks.covered0213 PriceArithmetic.numeric0213

private theorem accepted0214 : (catalogue 214).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0214 (catalogue 214) (by decide +kernel)
    PriceChecks.covered0214 PriceArithmetic.numeric0214

theorem pricePart10 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (160+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 160)=199 := by decide +kernel
    exact eq.symm ▸ accepted0199
  · have eq : Disposition.positive (Fin.ofNat 779 161)=200 := by decide +kernel
    exact eq.symm ▸ accepted0200
  · have eq : Disposition.positive (Fin.ofNat 779 162)=201 := by decide +kernel
    exact eq.symm ▸ accepted0201
  · have eq : Disposition.positive (Fin.ofNat 779 163)=202 := by decide +kernel
    exact eq.symm ▸ accepted0202
  · have eq : Disposition.positive (Fin.ofNat 779 164)=203 := by decide +kernel
    exact eq.symm ▸ accepted0203
  · have eq : Disposition.positive (Fin.ofNat 779 165)=204 := by decide +kernel
    exact eq.symm ▸ accepted0204
  · have eq : Disposition.positive (Fin.ofNat 779 166)=205 := by decide +kernel
    exact eq.symm ▸ accepted0205
  · have eq : Disposition.positive (Fin.ofNat 779 167)=206 := by decide +kernel
    exact eq.symm ▸ accepted0206
  · have eq : Disposition.positive (Fin.ofNat 779 168)=207 := by decide +kernel
    exact eq.symm ▸ accepted0207
  · have eq : Disposition.positive (Fin.ofNat 779 169)=208 := by decide +kernel
    exact eq.symm ▸ accepted0208
  · have eq : Disposition.positive (Fin.ofNat 779 170)=209 := by decide +kernel
    exact eq.symm ▸ accepted0209
  · have eq : Disposition.positive (Fin.ofNat 779 171)=210 := by decide +kernel
    exact eq.symm ▸ accepted0210
  · have eq : Disposition.positive (Fin.ofNat 779 172)=211 := by decide +kernel
    exact eq.symm ▸ accepted0211
  · have eq : Disposition.positive (Fin.ofNat 779 173)=212 := by decide +kernel
    exact eq.symm ▸ accepted0212
  · have eq : Disposition.positive (Fin.ofNat 779 174)=213 := by decide +kernel
    exact eq.symm ▸ accepted0213
  · have eq : Disposition.positive (Fin.ofNat 779 175)=214 := by decide +kernel
    exact eq.symm ▸ accepted0214

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0215 : (catalogue 215).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0215 (catalogue 215) (by decide +kernel)
    PriceChecks.covered0215 PriceArithmetic.numeric0215

private theorem accepted0216 : (catalogue 216).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0216 (catalogue 216) (by decide +kernel)
    PriceChecks.covered0216 PriceArithmetic.numeric0216

private theorem accepted0217 : (catalogue 217).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0217 (catalogue 217) (by decide +kernel)
    PriceChecks.covered0217 PriceArithmetic.numeric0217

private theorem accepted0218 : (catalogue 218).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0218 (catalogue 218) (by decide +kernel)
    PriceChecks.covered0218 PriceArithmetic.numeric0218

private theorem accepted0219 : (catalogue 219).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0219 (catalogue 219) (by decide +kernel)
    PriceChecks.covered0219 PriceArithmetic.numeric0219

private theorem accepted0221 : (catalogue 221).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0221 (catalogue 221) (by decide +kernel)
    PriceChecks.covered0221 PriceArithmetic.numeric0221

private theorem accepted0222 : (catalogue 222).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0222 (catalogue 222) (by decide +kernel)
    PriceChecks.covered0222 PriceArithmetic.numeric0222

private theorem accepted0224 : (catalogue 224).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0224 (catalogue 224) (by decide +kernel)
    PriceChecks.covered0224 PriceArithmetic.numeric0224

private theorem accepted0228 : (catalogue 228).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0228 (catalogue 228) (by decide +kernel)
    PriceChecks.covered0228 PriceArithmetic.numeric0228

private theorem accepted0231 : (catalogue 231).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0231 (catalogue 231) (by decide +kernel)
    PriceChecks.covered0231 PriceArithmetic.numeric0231

private theorem accepted0233 : (catalogue 233).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0233 (catalogue 233) (by decide +kernel)
    PriceChecks.covered0233 PriceArithmetic.numeric0233

private theorem accepted0234 : (catalogue 234).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0234 (catalogue 234) (by decide +kernel)
    PriceChecks.covered0234 PriceArithmetic.numeric0234

private theorem accepted0235 : (catalogue 235).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0235 (catalogue 235) (by decide +kernel)
    PriceChecks.covered0235 PriceArithmetic.numeric0235

private theorem accepted0238 : (catalogue 238).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0238 (catalogue 238) (by decide +kernel)
    PriceChecks.covered0238 PriceArithmetic.numeric0238

private theorem accepted0239 : (catalogue 239).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0239 (catalogue 239) (by decide +kernel)
    PriceChecks.covered0239 PriceArithmetic.numeric0239

private theorem accepted0240 : (catalogue 240).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0240 (catalogue 240) (by decide +kernel)
    PriceChecks.covered0240 PriceArithmetic.numeric0240

theorem pricePart11 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (176+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 176)=215 := by decide +kernel
    exact eq.symm ▸ accepted0215
  · have eq : Disposition.positive (Fin.ofNat 779 177)=216 := by decide +kernel
    exact eq.symm ▸ accepted0216
  · have eq : Disposition.positive (Fin.ofNat 779 178)=217 := by decide +kernel
    exact eq.symm ▸ accepted0217
  · have eq : Disposition.positive (Fin.ofNat 779 179)=218 := by decide +kernel
    exact eq.symm ▸ accepted0218
  · have eq : Disposition.positive (Fin.ofNat 779 180)=219 := by decide +kernel
    exact eq.symm ▸ accepted0219
  · have eq : Disposition.positive (Fin.ofNat 779 181)=221 := by decide +kernel
    exact eq.symm ▸ accepted0221
  · have eq : Disposition.positive (Fin.ofNat 779 182)=222 := by decide +kernel
    exact eq.symm ▸ accepted0222
  · have eq : Disposition.positive (Fin.ofNat 779 183)=224 := by decide +kernel
    exact eq.symm ▸ accepted0224
  · have eq : Disposition.positive (Fin.ofNat 779 184)=228 := by decide +kernel
    exact eq.symm ▸ accepted0228
  · have eq : Disposition.positive (Fin.ofNat 779 185)=231 := by decide +kernel
    exact eq.symm ▸ accepted0231
  · have eq : Disposition.positive (Fin.ofNat 779 186)=233 := by decide +kernel
    exact eq.symm ▸ accepted0233
  · have eq : Disposition.positive (Fin.ofNat 779 187)=234 := by decide +kernel
    exact eq.symm ▸ accepted0234
  · have eq : Disposition.positive (Fin.ofNat 779 188)=235 := by decide +kernel
    exact eq.symm ▸ accepted0235
  · have eq : Disposition.positive (Fin.ofNat 779 189)=238 := by decide +kernel
    exact eq.symm ▸ accepted0238
  · have eq : Disposition.positive (Fin.ofNat 779 190)=239 := by decide +kernel
    exact eq.symm ▸ accepted0239
  · have eq : Disposition.positive (Fin.ofNat 779 191)=240 := by decide +kernel
    exact eq.symm ▸ accepted0240

end Levine.BookPair
