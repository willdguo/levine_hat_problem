import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part071
import Levine.BookPairPriceArithmetic.Part076
import Levine.BookPairPriceArithmetic.Part081
import Levine.BookPairPriceArithmetic.Part082
import Levine.BookPairPriceArithmetic.Part083
import Levine.BookPairPriceArithmetic.Part084
import Levine.BookPairPriceChecks.Group036
import Levine.BookPairPriceChecks.Group042
import Levine.BookPairPriceChecks.Group043
import Levine.BookPairPriceChecks.Group044
import Levine.BookPairPriceChecks.Group045
import Levine.BookPairPriceChecks.Group046
import Levine.BookPairPriceChecks.Group047
import Levine.BookPairPriceChecks.Group048
import Levine.BookPairPriceChecks.Group049
import Levine.BookPairPriceChecks.Group050
import Levine.BookPairPriceChecks.Group051
import Levine.BookPairPriceChecks.Prefix084_00
import Levine.BookPairPriceChecks.Single071_00
import Levine.BookPairPriceChecks.Suffix081_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8199 : (catalogue 8199).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8199 (catalogue 8199) (by decide +kernel)
    PriceChecks.covered8199 PriceArithmetic.numeric8199

private theorem accepted8203 : (catalogue 8203).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8203 (catalogue 8203) (by decide +kernel)
    PriceChecks.covered8203 PriceArithmetic.numeric8203

private theorem accepted8204 : (catalogue 8204).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8204 (catalogue 8204) (by decide +kernel)
    PriceChecks.covered8204 PriceArithmetic.numeric8204

private theorem accepted8205 : (catalogue 8205).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8205 (catalogue 8205) (by decide +kernel)
    PriceChecks.covered8205 PriceArithmetic.numeric8205

private theorem accepted8206 : (catalogue 8206).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8206 (catalogue 8206) (by decide +kernel)
    PriceChecks.covered8206 PriceArithmetic.numeric8206

private theorem accepted8210 : (catalogue 8210).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8210 (catalogue 8210) (by decide +kernel)
    PriceChecks.covered8210 PriceArithmetic.numeric8210

private theorem accepted8218 : (catalogue 8218).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8218 (catalogue 8218) (by decide +kernel)
    PriceChecks.covered8218 PriceArithmetic.numeric8218

private theorem accepted8220 : (catalogue 8220).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8220 (catalogue 8220) (by decide +kernel)
    PriceChecks.covered8220 PriceArithmetic.numeric8220

private theorem accepted8221 : (catalogue 8221).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8221 (catalogue 8221) (by decide +kernel)
    PriceChecks.covered8221 PriceArithmetic.numeric8221

private theorem accepted8223 : (catalogue 8223).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8223 (catalogue 8223) (by decide +kernel)
    PriceChecks.covered8223 PriceArithmetic.numeric8223

private theorem accepted8225 : (catalogue 8225).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8225 (catalogue 8225) (by decide +kernel)
    PriceChecks.covered8225 PriceArithmetic.numeric8225

private theorem accepted8226 : (catalogue 8226).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8226 (catalogue 8226) (by decide +kernel)
    PriceChecks.covered8226 PriceArithmetic.numeric8226

private theorem accepted8227 : (catalogue 8227).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8227 (catalogue 8227) (by decide +kernel)
    PriceChecks.covered8227 PriceArithmetic.numeric8227

private theorem accepted8228 : (catalogue 8228).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8228 (catalogue 8228) (by decide +kernel)
    PriceChecks.covered8228 PriceArithmetic.numeric8228

private theorem accepted8229 : (catalogue 8229).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8229 (catalogue 8229) (by decide +kernel)
    PriceChecks.covered8229 PriceArithmetic.numeric8229

private theorem accepted8230 : (catalogue 8230).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8230 (catalogue 8230) (by decide +kernel)
    PriceChecks.covered8230 PriceArithmetic.numeric8230

theorem pricePart42 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (672+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 672)=8199 := by decide +kernel
    exact eq.symm ▸ accepted8199
  · have eq : Disposition.positive (Fin.ofNat 779 673)=8203 := by decide +kernel
    exact eq.symm ▸ accepted8203
  · have eq : Disposition.positive (Fin.ofNat 779 674)=8204 := by decide +kernel
    exact eq.symm ▸ accepted8204
  · have eq : Disposition.positive (Fin.ofNat 779 675)=8205 := by decide +kernel
    exact eq.symm ▸ accepted8205
  · have eq : Disposition.positive (Fin.ofNat 779 676)=8206 := by decide +kernel
    exact eq.symm ▸ accepted8206
  · have eq : Disposition.positive (Fin.ofNat 779 677)=8210 := by decide +kernel
    exact eq.symm ▸ accepted8210
  · have eq : Disposition.positive (Fin.ofNat 779 678)=8218 := by decide +kernel
    exact eq.symm ▸ accepted8218
  · have eq : Disposition.positive (Fin.ofNat 779 679)=8220 := by decide +kernel
    exact eq.symm ▸ accepted8220
  · have eq : Disposition.positive (Fin.ofNat 779 680)=8221 := by decide +kernel
    exact eq.symm ▸ accepted8221
  · have eq : Disposition.positive (Fin.ofNat 779 681)=8223 := by decide +kernel
    exact eq.symm ▸ accepted8223
  · have eq : Disposition.positive (Fin.ofNat 779 682)=8225 := by decide +kernel
    exact eq.symm ▸ accepted8225
  · have eq : Disposition.positive (Fin.ofNat 779 683)=8226 := by decide +kernel
    exact eq.symm ▸ accepted8226
  · have eq : Disposition.positive (Fin.ofNat 779 684)=8227 := by decide +kernel
    exact eq.symm ▸ accepted8227
  · have eq : Disposition.positive (Fin.ofNat 779 685)=8228 := by decide +kernel
    exact eq.symm ▸ accepted8228
  · have eq : Disposition.positive (Fin.ofNat 779 686)=8229 := by decide +kernel
    exact eq.symm ▸ accepted8229
  · have eq : Disposition.positive (Fin.ofNat 779 687)=8230 := by decide +kernel
    exact eq.symm ▸ accepted8230

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8231 : (catalogue 8231).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8231 (catalogue 8231) (by decide +kernel)
    PriceChecks.covered8231 PriceArithmetic.numeric8231

private theorem accepted8232 : (catalogue 8232).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8232 (catalogue 8232) (by decide +kernel)
    PriceChecks.covered8232 PriceArithmetic.numeric8232

private theorem accepted8233 : (catalogue 8233).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8233 (catalogue 8233) (by decide +kernel)
    PriceChecks.covered8233 PriceArithmetic.numeric8233

private theorem accepted8234 : (catalogue 8234).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8234 (catalogue 8234) (by decide +kernel)
    PriceChecks.covered8234 PriceArithmetic.numeric8234

private theorem accepted8235 : (catalogue 8235).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8235 (catalogue 8235) (by decide +kernel)
    PriceChecks.covered8235 PriceArithmetic.numeric8235

private theorem accepted8236 : (catalogue 8236).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8236 (catalogue 8236) (by decide +kernel)
    PriceChecks.covered8236 PriceArithmetic.numeric8236

private theorem accepted8237 : (catalogue 8237).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8237 (catalogue 8237) (by decide +kernel)
    PriceChecks.covered8237 PriceArithmetic.numeric8237

private theorem accepted8238 : (catalogue 8238).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8238 (catalogue 8238) (by decide +kernel)
    PriceChecks.covered8238 PriceArithmetic.numeric8238

private theorem accepted8239 : (catalogue 8239).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8239 (catalogue 8239) (by decide +kernel)
    PriceChecks.covered8239 PriceArithmetic.numeric8239

private theorem accepted8240 : (catalogue 8240).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8240 (catalogue 8240) (by decide +kernel)
    PriceChecks.covered8240 PriceArithmetic.numeric8240

private theorem accepted8241 : (catalogue 8241).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8241 (catalogue 8241) (by decide +kernel)
    PriceChecks.covered8241 PriceArithmetic.numeric8241

private theorem accepted8242 : (catalogue 8242).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8242 (catalogue 8242) (by decide +kernel)
    PriceChecks.covered8242 PriceArithmetic.numeric8242

private theorem accepted8243 : (catalogue 8243).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8243 (catalogue 8243) (by decide +kernel)
    PriceChecks.covered8243 PriceArithmetic.numeric8243

private theorem accepted8244 : (catalogue 8244).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8244 (catalogue 8244) (by decide +kernel)
    PriceChecks.covered8244 PriceArithmetic.numeric8244

private theorem accepted8245 : (catalogue 8245).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8245 (catalogue 8245) (by decide +kernel)
    PriceChecks.covered8245 PriceArithmetic.numeric8245

private theorem accepted8246 : (catalogue 8246).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8246 (catalogue 8246) (by decide +kernel)
    PriceChecks.covered8246 PriceArithmetic.numeric8246

theorem pricePart43 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (688+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 688)=8231 := by decide +kernel
    exact eq.symm ▸ accepted8231
  · have eq : Disposition.positive (Fin.ofNat 779 689)=8232 := by decide +kernel
    exact eq.symm ▸ accepted8232
  · have eq : Disposition.positive (Fin.ofNat 779 690)=8233 := by decide +kernel
    exact eq.symm ▸ accepted8233
  · have eq : Disposition.positive (Fin.ofNat 779 691)=8234 := by decide +kernel
    exact eq.symm ▸ accepted8234
  · have eq : Disposition.positive (Fin.ofNat 779 692)=8235 := by decide +kernel
    exact eq.symm ▸ accepted8235
  · have eq : Disposition.positive (Fin.ofNat 779 693)=8236 := by decide +kernel
    exact eq.symm ▸ accepted8236
  · have eq : Disposition.positive (Fin.ofNat 779 694)=8237 := by decide +kernel
    exact eq.symm ▸ accepted8237
  · have eq : Disposition.positive (Fin.ofNat 779 695)=8238 := by decide +kernel
    exact eq.symm ▸ accepted8238
  · have eq : Disposition.positive (Fin.ofNat 779 696)=8239 := by decide +kernel
    exact eq.symm ▸ accepted8239
  · have eq : Disposition.positive (Fin.ofNat 779 697)=8240 := by decide +kernel
    exact eq.symm ▸ accepted8240
  · have eq : Disposition.positive (Fin.ofNat 779 698)=8241 := by decide +kernel
    exact eq.symm ▸ accepted8241
  · have eq : Disposition.positive (Fin.ofNat 779 699)=8242 := by decide +kernel
    exact eq.symm ▸ accepted8242
  · have eq : Disposition.positive (Fin.ofNat 779 700)=8243 := by decide +kernel
    exact eq.symm ▸ accepted8243
  · have eq : Disposition.positive (Fin.ofNat 779 701)=8244 := by decide +kernel
    exact eq.symm ▸ accepted8244
  · have eq : Disposition.positive (Fin.ofNat 779 702)=8245 := by decide +kernel
    exact eq.symm ▸ accepted8245
  · have eq : Disposition.positive (Fin.ofNat 779 703)=8246 := by decide +kernel
    exact eq.symm ▸ accepted8246

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8247 : (catalogue 8247).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8247 (catalogue 8247) (by decide +kernel)
    PriceChecks.covered8247 PriceArithmetic.numeric8247

private theorem accepted8248 : (catalogue 8248).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8248 (catalogue 8248) (by decide +kernel)
    PriceChecks.covered8248 PriceArithmetic.numeric8248

private theorem accepted8249 : (catalogue 8249).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8249 (catalogue 8249) (by decide +kernel)
    PriceChecks.covered8249 PriceArithmetic.numeric8249

private theorem accepted8250 : (catalogue 8250).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8250 (catalogue 8250) (by decide +kernel)
    PriceChecks.covered8250 PriceArithmetic.numeric8250

private theorem accepted8251 : (catalogue 8251).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8251 (catalogue 8251) (by decide +kernel)
    PriceChecks.covered8251 PriceArithmetic.numeric8251

private theorem accepted8252 : (catalogue 8252).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8252 (catalogue 8252) (by decide +kernel)
    PriceChecks.covered8252 PriceArithmetic.numeric8252

private theorem accepted8253 : (catalogue 8253).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8253 (catalogue 8253) (by decide +kernel)
    PriceChecks.covered8253 PriceArithmetic.numeric8253

private theorem accepted8254 : (catalogue 8254).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8254 (catalogue 8254) (by decide +kernel)
    PriceChecks.covered8254 PriceArithmetic.numeric8254

private theorem accepted8255 : (catalogue 8255).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8255 (catalogue 8255) (by decide +kernel)
    PriceChecks.covered8255 PriceArithmetic.numeric8255

private theorem accepted8256 : (catalogue 8256).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8256 (catalogue 8256) (by decide +kernel)
    PriceChecks.covered8256 PriceArithmetic.numeric8256

private theorem accepted8257 : (catalogue 8257).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8257 (catalogue 8257) (by decide +kernel)
    PriceChecks.covered8257 PriceArithmetic.numeric8257

private theorem accepted8258 : (catalogue 8258).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8258 (catalogue 8258) (by decide +kernel)
    PriceChecks.covered8258 PriceArithmetic.numeric8258

private theorem accepted8259 : (catalogue 8259).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8259 (catalogue 8259) (by decide +kernel)
    PriceChecks.covered8259 PriceArithmetic.numeric8259

private theorem accepted8260 : (catalogue 8260).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8260 (catalogue 8260) (by decide +kernel)
    PriceChecks.covered8260 PriceArithmetic.numeric8260

private theorem accepted8261 : (catalogue 8261).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8261 (catalogue 8261) (by decide +kernel)
    PriceChecks.covered8261 PriceArithmetic.numeric8261

private theorem accepted8262 : (catalogue 8262).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8262 (catalogue 8262) (by decide +kernel)
    PriceChecks.covered8262 PriceArithmetic.numeric8262

theorem pricePart44 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (704+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 704)=8247 := by decide +kernel
    exact eq.symm ▸ accepted8247
  · have eq : Disposition.positive (Fin.ofNat 779 705)=8248 := by decide +kernel
    exact eq.symm ▸ accepted8248
  · have eq : Disposition.positive (Fin.ofNat 779 706)=8249 := by decide +kernel
    exact eq.symm ▸ accepted8249
  · have eq : Disposition.positive (Fin.ofNat 779 707)=8250 := by decide +kernel
    exact eq.symm ▸ accepted8250
  · have eq : Disposition.positive (Fin.ofNat 779 708)=8251 := by decide +kernel
    exact eq.symm ▸ accepted8251
  · have eq : Disposition.positive (Fin.ofNat 779 709)=8252 := by decide +kernel
    exact eq.symm ▸ accepted8252
  · have eq : Disposition.positive (Fin.ofNat 779 710)=8253 := by decide +kernel
    exact eq.symm ▸ accepted8253
  · have eq : Disposition.positive (Fin.ofNat 779 711)=8254 := by decide +kernel
    exact eq.symm ▸ accepted8254
  · have eq : Disposition.positive (Fin.ofNat 779 712)=8255 := by decide +kernel
    exact eq.symm ▸ accepted8255
  · have eq : Disposition.positive (Fin.ofNat 779 713)=8256 := by decide +kernel
    exact eq.symm ▸ accepted8256
  · have eq : Disposition.positive (Fin.ofNat 779 714)=8257 := by decide +kernel
    exact eq.symm ▸ accepted8257
  · have eq : Disposition.positive (Fin.ofNat 779 715)=8258 := by decide +kernel
    exact eq.symm ▸ accepted8258
  · have eq : Disposition.positive (Fin.ofNat 779 716)=8259 := by decide +kernel
    exact eq.symm ▸ accepted8259
  · have eq : Disposition.positive (Fin.ofNat 779 717)=8260 := by decide +kernel
    exact eq.symm ▸ accepted8260
  · have eq : Disposition.positive (Fin.ofNat 779 718)=8261 := by decide +kernel
    exact eq.symm ▸ accepted8261
  · have eq : Disposition.positive (Fin.ofNat 779 719)=8262 := by decide +kernel
    exact eq.symm ▸ accepted8262

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8263 : (catalogue 8263).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8263 (catalogue 8263) (by decide +kernel)
    PriceChecks.covered8263 PriceArithmetic.numeric8263

private theorem accepted8264 : (catalogue 8264).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8264 (catalogue 8264) (by decide +kernel)
    PriceChecks.covered8264 PriceArithmetic.numeric8264

private theorem accepted8265 : (catalogue 8265).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8265 (catalogue 8265) (by decide +kernel)
    PriceChecks.covered8265 PriceArithmetic.numeric8265

private theorem accepted8266 : (catalogue 8266).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8266 (catalogue 8266) (by decide +kernel)
    PriceChecks.covered8266 PriceArithmetic.numeric8266

private theorem accepted8268 : (catalogue 8268).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8268 (catalogue 8268) (by decide +kernel)
    PriceChecks.covered8268 PriceArithmetic.numeric8268

private theorem accepted8269 : (catalogue 8269).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8269 (catalogue 8269) (by decide +kernel)
    PriceChecks.covered8269 PriceArithmetic.numeric8269

private theorem accepted8271 : (catalogue 8271).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8271 (catalogue 8271) (by decide +kernel)
    PriceChecks.covered8271 PriceArithmetic.numeric8271

private theorem accepted8272 : (catalogue 8272).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8272 (catalogue 8272) (by decide +kernel)
    PriceChecks.covered8272 PriceArithmetic.numeric8272

private theorem accepted8273 : (catalogue 8273).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8273 (catalogue 8273) (by decide +kernel)
    PriceChecks.covered8273 PriceArithmetic.numeric8273

private theorem accepted8274 : (catalogue 8274).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8274 (catalogue 8274) (by decide +kernel)
    PriceChecks.covered8274 PriceArithmetic.numeric8274

private theorem accepted8277 : (catalogue 8277).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8277 (catalogue 8277) (by decide +kernel)
    PriceChecks.covered8277 PriceArithmetic.numeric8277

private theorem accepted8280 : (catalogue 8280).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8280 (catalogue 8280) (by decide +kernel)
    PriceChecks.covered8280 PriceArithmetic.numeric8280

private theorem accepted8281 : (catalogue 8281).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8281 (catalogue 8281) (by decide +kernel)
    PriceChecks.covered8281 PriceArithmetic.numeric8281

private theorem accepted8283 : (catalogue 8283).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8283 (catalogue 8283) (by decide +kernel)
    PriceChecks.covered8283 PriceArithmetic.numeric8283

private theorem accepted8284 : (catalogue 8284).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8284 (catalogue 8284) (by decide +kernel)
    PriceChecks.covered8284 PriceArithmetic.numeric8284

private theorem accepted8285 : (catalogue 8285).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8285 (catalogue 8285) (by decide +kernel)
    PriceChecks.covered8285 PriceArithmetic.numeric8285

theorem pricePart45 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (720+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 720)=8263 := by decide +kernel
    exact eq.symm ▸ accepted8263
  · have eq : Disposition.positive (Fin.ofNat 779 721)=8264 := by decide +kernel
    exact eq.symm ▸ accepted8264
  · have eq : Disposition.positive (Fin.ofNat 779 722)=8265 := by decide +kernel
    exact eq.symm ▸ accepted8265
  · have eq : Disposition.positive (Fin.ofNat 779 723)=8266 := by decide +kernel
    exact eq.symm ▸ accepted8266
  · have eq : Disposition.positive (Fin.ofNat 779 724)=8268 := by decide +kernel
    exact eq.symm ▸ accepted8268
  · have eq : Disposition.positive (Fin.ofNat 779 725)=8269 := by decide +kernel
    exact eq.symm ▸ accepted8269
  · have eq : Disposition.positive (Fin.ofNat 779 726)=8271 := by decide +kernel
    exact eq.symm ▸ accepted8271
  · have eq : Disposition.positive (Fin.ofNat 779 727)=8272 := by decide +kernel
    exact eq.symm ▸ accepted8272
  · have eq : Disposition.positive (Fin.ofNat 779 728)=8273 := by decide +kernel
    exact eq.symm ▸ accepted8273
  · have eq : Disposition.positive (Fin.ofNat 779 729)=8274 := by decide +kernel
    exact eq.symm ▸ accepted8274
  · have eq : Disposition.positive (Fin.ofNat 779 730)=8277 := by decide +kernel
    exact eq.symm ▸ accepted8277
  · have eq : Disposition.positive (Fin.ofNat 779 731)=8280 := by decide +kernel
    exact eq.symm ▸ accepted8280
  · have eq : Disposition.positive (Fin.ofNat 779 732)=8281 := by decide +kernel
    exact eq.symm ▸ accepted8281
  · have eq : Disposition.positive (Fin.ofNat 779 733)=8283 := by decide +kernel
    exact eq.symm ▸ accepted8283
  · have eq : Disposition.positive (Fin.ofNat 779 734)=8284 := by decide +kernel
    exact eq.symm ▸ accepted8284
  · have eq : Disposition.positive (Fin.ofNat 779 735)=8285 := by decide +kernel
    exact eq.symm ▸ accepted8285

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8287 : (catalogue 8287).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8287 (catalogue 8287) (by decide +kernel)
    PriceChecks.covered8287 PriceArithmetic.numeric8287

private theorem accepted8290 : (catalogue 8290).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8290 (catalogue 8290) (by decide +kernel)
    PriceChecks.covered8290 PriceArithmetic.numeric8290

private theorem accepted8291 : (catalogue 8291).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8291 (catalogue 8291) (by decide +kernel)
    PriceChecks.covered8291 PriceArithmetic.numeric8291

private theorem accepted8292 : (catalogue 8292).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8292 (catalogue 8292) (by decide +kernel)
    PriceChecks.covered8292 PriceArithmetic.numeric8292

private theorem accepted8293 : (catalogue 8293).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8293 (catalogue 8293) (by decide +kernel)
    PriceChecks.covered8293 PriceArithmetic.numeric8293

private theorem accepted8296 : (catalogue 8296).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8296 (catalogue 8296) (by decide +kernel)
    PriceChecks.covered8296 PriceArithmetic.numeric8296

private theorem accepted8297 : (catalogue 8297).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8297 (catalogue 8297) (by decide +kernel)
    PriceChecks.covered8297 PriceArithmetic.numeric8297

private theorem accepted8298 : (catalogue 8298).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8298 (catalogue 8298) (by decide +kernel)
    PriceChecks.covered8298 PriceArithmetic.numeric8298

private theorem accepted8300 : (catalogue 8300).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8300 (catalogue 8300) (by decide +kernel)
    PriceChecks.covered8300 PriceArithmetic.numeric8300

private theorem accepted8304 : (catalogue 8304).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8304 (catalogue 8304) (by decide +kernel)
    PriceChecks.covered8304 PriceArithmetic.numeric8304

private theorem accepted8305 : (catalogue 8305).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8305 (catalogue 8305) (by decide +kernel)
    PriceChecks.covered8305 PriceArithmetic.numeric8305

private theorem accepted8306 : (catalogue 8306).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8306 (catalogue 8306) (by decide +kernel)
    PriceChecks.covered8306 PriceArithmetic.numeric8306

private theorem accepted8308 : (catalogue 8308).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8308 (catalogue 8308) (by decide +kernel)
    PriceChecks.covered8308 PriceArithmetic.numeric8308

private theorem accepted8309 : (catalogue 8309).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8309 (catalogue 8309) (by decide +kernel)
    PriceChecks.covered8309 PriceArithmetic.numeric8309

private theorem accepted8311 : (catalogue 8311).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8311 (catalogue 8311) (by decide +kernel)
    PriceChecks.covered8311 PriceArithmetic.numeric8311

private theorem accepted8315 : (catalogue 8315).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8315 (catalogue 8315) (by decide +kernel)
    PriceChecks.covered8315 PriceArithmetic.numeric8315

theorem pricePart46 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (736+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 736)=8287 := by decide +kernel
    exact eq.symm ▸ accepted8287
  · have eq : Disposition.positive (Fin.ofNat 779 737)=8290 := by decide +kernel
    exact eq.symm ▸ accepted8290
  · have eq : Disposition.positive (Fin.ofNat 779 738)=8291 := by decide +kernel
    exact eq.symm ▸ accepted8291
  · have eq : Disposition.positive (Fin.ofNat 779 739)=8292 := by decide +kernel
    exact eq.symm ▸ accepted8292
  · have eq : Disposition.positive (Fin.ofNat 779 740)=8293 := by decide +kernel
    exact eq.symm ▸ accepted8293
  · have eq : Disposition.positive (Fin.ofNat 779 741)=8296 := by decide +kernel
    exact eq.symm ▸ accepted8296
  · have eq : Disposition.positive (Fin.ofNat 779 742)=8297 := by decide +kernel
    exact eq.symm ▸ accepted8297
  · have eq : Disposition.positive (Fin.ofNat 779 743)=8298 := by decide +kernel
    exact eq.symm ▸ accepted8298
  · have eq : Disposition.positive (Fin.ofNat 779 744)=8300 := by decide +kernel
    exact eq.symm ▸ accepted8300
  · have eq : Disposition.positive (Fin.ofNat 779 745)=8304 := by decide +kernel
    exact eq.symm ▸ accepted8304
  · have eq : Disposition.positive (Fin.ofNat 779 746)=8305 := by decide +kernel
    exact eq.symm ▸ accepted8305
  · have eq : Disposition.positive (Fin.ofNat 779 747)=8306 := by decide +kernel
    exact eq.symm ▸ accepted8306
  · have eq : Disposition.positive (Fin.ofNat 779 748)=8308 := by decide +kernel
    exact eq.symm ▸ accepted8308
  · have eq : Disposition.positive (Fin.ofNat 779 749)=8309 := by decide +kernel
    exact eq.symm ▸ accepted8309
  · have eq : Disposition.positive (Fin.ofNat 779 750)=8311 := by decide +kernel
    exact eq.symm ▸ accepted8311
  · have eq : Disposition.positive (Fin.ofNat 779 751)=8315 := by decide +kernel
    exact eq.symm ▸ accepted8315

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted8318 : (catalogue 8318).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8318 (catalogue 8318) (by decide +kernel)
    PriceChecks.covered8318 PriceArithmetic.numeric8318

private theorem accepted8319 : (catalogue 8319).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8319 (catalogue 8319) (by decide +kernel)
    PriceChecks.covered8319 PriceArithmetic.numeric8319

private theorem accepted8321 : (catalogue 8321).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8321 (catalogue 8321) (by decide +kernel)
    PriceChecks.covered8321 PriceArithmetic.numeric8321

private theorem accepted8322 : (catalogue 8322).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8322 (catalogue 8322) (by decide +kernel)
    PriceChecks.covered8322 PriceArithmetic.numeric8322

private theorem accepted8324 : (catalogue 8324).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8324 (catalogue 8324) (by decide +kernel)
    PriceChecks.covered8324 PriceArithmetic.numeric8324

private theorem accepted8325 : (catalogue 8325).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8325 (catalogue 8325) (by decide +kernel)
    PriceChecks.covered8325 PriceArithmetic.numeric8325

private theorem accepted8326 : (catalogue 8326).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8326 (catalogue 8326) (by decide +kernel)
    PriceChecks.covered8326 PriceArithmetic.numeric8326

private theorem accepted8327 : (catalogue 8327).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8327 (catalogue 8327) (by decide +kernel)
    PriceChecks.covered8327 PriceArithmetic.numeric8327

private theorem accepted8328 : (catalogue 8328).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8328 (catalogue 8328) (by decide +kernel)
    PriceChecks.covered8328 PriceArithmetic.numeric8328

private theorem accepted8334 : (catalogue 8334).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8334 (catalogue 8334) (by decide +kernel)
    PriceChecks.covered8334 PriceArithmetic.numeric8334

private theorem accepted8336 : (catalogue 8336).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8336 (catalogue 8336) (by decide +kernel)
    PriceChecks.covered8336 PriceArithmetic.numeric8336

private theorem accepted8337 : (catalogue 8337).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8337 (catalogue 8337) (by decide +kernel)
    PriceChecks.covered8337 PriceArithmetic.numeric8337

private theorem accepted8339 : (catalogue 8339).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8339 (catalogue 8339) (by decide +kernel)
    PriceChecks.covered8339 PriceArithmetic.numeric8339

private theorem accepted8340 : (catalogue 8340).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8340 (catalogue 8340) (by decide +kernel)
    PriceChecks.covered8340 PriceArithmetic.numeric8340

private theorem accepted8344 : (catalogue 8344).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8344 (catalogue 8344) (by decide +kernel)
    PriceChecks.covered8344 PriceArithmetic.numeric8344

private theorem accepted8346 : (catalogue 8346).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger8346 (catalogue 8346) (by decide +kernel)
    PriceChecks.covered8346 PriceArithmetic.numeric8346

theorem pricePart47 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (752+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 752)=8318 := by decide +kernel
    exact eq.symm ▸ accepted8318
  · have eq : Disposition.positive (Fin.ofNat 779 753)=8319 := by decide +kernel
    exact eq.symm ▸ accepted8319
  · have eq : Disposition.positive (Fin.ofNat 779 754)=8321 := by decide +kernel
    exact eq.symm ▸ accepted8321
  · have eq : Disposition.positive (Fin.ofNat 779 755)=8322 := by decide +kernel
    exact eq.symm ▸ accepted8322
  · have eq : Disposition.positive (Fin.ofNat 779 756)=8324 := by decide +kernel
    exact eq.symm ▸ accepted8324
  · have eq : Disposition.positive (Fin.ofNat 779 757)=8325 := by decide +kernel
    exact eq.symm ▸ accepted8325
  · have eq : Disposition.positive (Fin.ofNat 779 758)=8326 := by decide +kernel
    exact eq.symm ▸ accepted8326
  · have eq : Disposition.positive (Fin.ofNat 779 759)=8327 := by decide +kernel
    exact eq.symm ▸ accepted8327
  · have eq : Disposition.positive (Fin.ofNat 779 760)=8328 := by decide +kernel
    exact eq.symm ▸ accepted8328
  · have eq : Disposition.positive (Fin.ofNat 779 761)=8334 := by decide +kernel
    exact eq.symm ▸ accepted8334
  · have eq : Disposition.positive (Fin.ofNat 779 762)=8336 := by decide +kernel
    exact eq.symm ▸ accepted8336
  · have eq : Disposition.positive (Fin.ofNat 779 763)=8337 := by decide +kernel
    exact eq.symm ▸ accepted8337
  · have eq : Disposition.positive (Fin.ofNat 779 764)=8339 := by decide +kernel
    exact eq.symm ▸ accepted8339
  · have eq : Disposition.positive (Fin.ofNat 779 765)=8340 := by decide +kernel
    exact eq.symm ▸ accepted8340
  · have eq : Disposition.positive (Fin.ofNat 779 766)=8344 := by decide +kernel
    exact eq.symm ▸ accepted8344
  · have eq : Disposition.positive (Fin.ofNat 779 767)=8346 := by decide +kernel
    exact eq.symm ▸ accepted8346

end Levine.BookPair
