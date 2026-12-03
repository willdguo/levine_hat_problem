import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part034
import Levine.BookPairPriceArithmetic.Part035
import Levine.BookPairPriceArithmetic.Part040
import Levine.BookPairPriceChecks.Group015
import Levine.BookPairPriceChecks.Group016
import Levine.BookPairPriceChecks.Group017
import Levine.BookPairPriceChecks.Group018
import Levine.BookPairPriceChecks.Group019
import Levine.BookPairPriceChecks.Group020
import Levine.BookPairPriceChecks.Group021
import Levine.BookPairPriceChecks.Group022
import Levine.BookPairPriceChecks.Group023
import Levine.BookPairPriceChecks.Group024
import Levine.BookPairPriceChecks.Single038_00
import Levine.BookPairPriceChecks.Single039_00
import Levine.BookPairPriceChecks.Suffix034_00
import Levine.BookPairPriceChecks.Suffix036_00
import Levine.BookPairPriceChecks.Suffix038_00
import Levine.BookPairPriceChecks.Suffix039_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0241 : (catalogue 241).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0241 (catalogue 241) (by decide +kernel)
    PriceChecks.covered0241 PriceArithmetic.numeric0241

private theorem accepted0243 : (catalogue 243).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0243 (catalogue 243) (by decide +kernel)
    PriceChecks.covered0243 PriceArithmetic.numeric0243

private theorem accepted0254 : (catalogue 254).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0254 (catalogue 254) (by decide +kernel)
    PriceChecks.covered0254 PriceArithmetic.numeric0254

private theorem accepted0256 : (catalogue 256).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0256 (catalogue 256) (by decide +kernel)
    PriceChecks.covered0256 PriceArithmetic.numeric0256

private theorem accepted0262 : (catalogue 262).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0262 (catalogue 262) (by decide +kernel)
    PriceChecks.covered0262 PriceArithmetic.numeric0262

private theorem accepted0263 : (catalogue 263).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0263 (catalogue 263) (by decide +kernel)
    PriceChecks.covered0263 PriceArithmetic.numeric0263

private theorem accepted0265 : (catalogue 265).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0265 (catalogue 265) (by decide +kernel)
    PriceChecks.covered0265 PriceArithmetic.numeric0265

private theorem accepted0266 : (catalogue 266).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0266 (catalogue 266) (by decide +kernel)
    PriceChecks.covered0266 PriceArithmetic.numeric0266

private theorem accepted0272 : (catalogue 272).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0272 (catalogue 272) (by decide +kernel)
    PriceChecks.covered0272 PriceArithmetic.numeric0272

private theorem accepted0273 : (catalogue 273).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0273 (catalogue 273) (by decide +kernel)
    PriceChecks.covered0273 PriceArithmetic.numeric0273

private theorem accepted0274 : (catalogue 274).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0274 (catalogue 274) (by decide +kernel)
    PriceChecks.covered0274 PriceArithmetic.numeric0274

private theorem accepted0275 : (catalogue 275).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0275 (catalogue 275) (by decide +kernel)
    PriceChecks.covered0275 PriceArithmetic.numeric0275

private theorem accepted0276 : (catalogue 276).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0276 (catalogue 276) (by decide +kernel)
    PriceChecks.covered0276 PriceArithmetic.numeric0276

private theorem accepted0277 : (catalogue 277).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0277 (catalogue 277) (by decide +kernel)
    PriceChecks.covered0277 PriceArithmetic.numeric0277

private theorem accepted0279 : (catalogue 279).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0279 (catalogue 279) (by decide +kernel)
    PriceChecks.covered0279 PriceArithmetic.numeric0279

private theorem accepted0280 : (catalogue 280).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0280 (catalogue 280) (by decide +kernel)
    PriceChecks.covered0280 PriceArithmetic.numeric0280

theorem pricePart12 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (192+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 192)=241 := by decide +kernel
    exact eq.symm ▸ accepted0241
  · have eq : Disposition.positive (Fin.ofNat 779 193)=243 := by decide +kernel
    exact eq.symm ▸ accepted0243
  · have eq : Disposition.positive (Fin.ofNat 779 194)=254 := by decide +kernel
    exact eq.symm ▸ accepted0254
  · have eq : Disposition.positive (Fin.ofNat 779 195)=256 := by decide +kernel
    exact eq.symm ▸ accepted0256
  · have eq : Disposition.positive (Fin.ofNat 779 196)=262 := by decide +kernel
    exact eq.symm ▸ accepted0262
  · have eq : Disposition.positive (Fin.ofNat 779 197)=263 := by decide +kernel
    exact eq.symm ▸ accepted0263
  · have eq : Disposition.positive (Fin.ofNat 779 198)=265 := by decide +kernel
    exact eq.symm ▸ accepted0265
  · have eq : Disposition.positive (Fin.ofNat 779 199)=266 := by decide +kernel
    exact eq.symm ▸ accepted0266
  · have eq : Disposition.positive (Fin.ofNat 779 200)=272 := by decide +kernel
    exact eq.symm ▸ accepted0272
  · have eq : Disposition.positive (Fin.ofNat 779 201)=273 := by decide +kernel
    exact eq.symm ▸ accepted0273
  · have eq : Disposition.positive (Fin.ofNat 779 202)=274 := by decide +kernel
    exact eq.symm ▸ accepted0274
  · have eq : Disposition.positive (Fin.ofNat 779 203)=275 := by decide +kernel
    exact eq.symm ▸ accepted0275
  · have eq : Disposition.positive (Fin.ofNat 779 204)=276 := by decide +kernel
    exact eq.symm ▸ accepted0276
  · have eq : Disposition.positive (Fin.ofNat 779 205)=277 := by decide +kernel
    exact eq.symm ▸ accepted0277
  · have eq : Disposition.positive (Fin.ofNat 779 206)=279 := by decide +kernel
    exact eq.symm ▸ accepted0279
  · have eq : Disposition.positive (Fin.ofNat 779 207)=280 := by decide +kernel
    exact eq.symm ▸ accepted0280

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0282 : (catalogue 282).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0282 (catalogue 282) (by decide +kernel)
    PriceChecks.covered0282 PriceArithmetic.numeric0282

private theorem accepted0283 : (catalogue 283).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0283 (catalogue 283) (by decide +kernel)
    PriceChecks.covered0283 PriceArithmetic.numeric0283

private theorem accepted0285 : (catalogue 285).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0285 (catalogue 285) (by decide +kernel)
    PriceChecks.covered0285 PriceArithmetic.numeric0285

private theorem accepted0286 : (catalogue 286).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0286 (catalogue 286) (by decide +kernel)
    PriceChecks.covered0286 PriceArithmetic.numeric0286

private theorem accepted0287 : (catalogue 287).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0287 (catalogue 287) (by decide +kernel)
    PriceChecks.covered0287 PriceArithmetic.numeric0287

private theorem accepted0292 : (catalogue 292).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0292 (catalogue 292) (by decide +kernel)
    PriceChecks.covered0292 PriceArithmetic.numeric0292

private theorem accepted0293 : (catalogue 293).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0293 (catalogue 293) (by decide +kernel)
    PriceChecks.covered0293 PriceArithmetic.numeric0293

private theorem accepted0294 : (catalogue 294).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0294 (catalogue 294) (by decide +kernel)
    PriceChecks.covered0294 PriceArithmetic.numeric0294

private theorem accepted0303 : (catalogue 303).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0303 (catalogue 303) (by decide +kernel)
    PriceChecks.covered0303 PriceArithmetic.numeric0303

private theorem accepted0304 : (catalogue 304).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0304 (catalogue 304) (by decide +kernel)
    PriceChecks.covered0304 PriceArithmetic.numeric0304

private theorem accepted0318 : (catalogue 318).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0318 (catalogue 318) (by decide +kernel)
    PriceChecks.covered0318 PriceArithmetic.numeric0318

private theorem accepted0319 : (catalogue 319).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0319 (catalogue 319) (by decide +kernel)
    PriceChecks.covered0319 PriceArithmetic.numeric0319

private theorem accepted0321 : (catalogue 321).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0321 (catalogue 321) (by decide +kernel)
    PriceChecks.covered0321 PriceArithmetic.numeric0321

private theorem accepted0323 : (catalogue 323).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0323 (catalogue 323) (by decide +kernel)
    PriceChecks.covered0323 PriceArithmetic.numeric0323

private theorem accepted0324 : (catalogue 324).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0324 (catalogue 324) (by decide +kernel)
    PriceChecks.covered0324 PriceArithmetic.numeric0324

private theorem accepted0325 : (catalogue 325).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0325 (catalogue 325) (by decide +kernel)
    PriceChecks.covered0325 PriceArithmetic.numeric0325

theorem pricePart13 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (208+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 208)=282 := by decide +kernel
    exact eq.symm ▸ accepted0282
  · have eq : Disposition.positive (Fin.ofNat 779 209)=283 := by decide +kernel
    exact eq.symm ▸ accepted0283
  · have eq : Disposition.positive (Fin.ofNat 779 210)=285 := by decide +kernel
    exact eq.symm ▸ accepted0285
  · have eq : Disposition.positive (Fin.ofNat 779 211)=286 := by decide +kernel
    exact eq.symm ▸ accepted0286
  · have eq : Disposition.positive (Fin.ofNat 779 212)=287 := by decide +kernel
    exact eq.symm ▸ accepted0287
  · have eq : Disposition.positive (Fin.ofNat 779 213)=292 := by decide +kernel
    exact eq.symm ▸ accepted0292
  · have eq : Disposition.positive (Fin.ofNat 779 214)=293 := by decide +kernel
    exact eq.symm ▸ accepted0293
  · have eq : Disposition.positive (Fin.ofNat 779 215)=294 := by decide +kernel
    exact eq.symm ▸ accepted0294
  · have eq : Disposition.positive (Fin.ofNat 779 216)=303 := by decide +kernel
    exact eq.symm ▸ accepted0303
  · have eq : Disposition.positive (Fin.ofNat 779 217)=304 := by decide +kernel
    exact eq.symm ▸ accepted0304
  · have eq : Disposition.positive (Fin.ofNat 779 218)=318 := by decide +kernel
    exact eq.symm ▸ accepted0318
  · have eq : Disposition.positive (Fin.ofNat 779 219)=319 := by decide +kernel
    exact eq.symm ▸ accepted0319
  · have eq : Disposition.positive (Fin.ofNat 779 220)=321 := by decide +kernel
    exact eq.symm ▸ accepted0321
  · have eq : Disposition.positive (Fin.ofNat 779 221)=323 := by decide +kernel
    exact eq.symm ▸ accepted0323
  · have eq : Disposition.positive (Fin.ofNat 779 222)=324 := by decide +kernel
    exact eq.symm ▸ accepted0324
  · have eq : Disposition.positive (Fin.ofNat 779 223)=325 := by decide +kernel
    exact eq.symm ▸ accepted0325

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0326 : (catalogue 326).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0326 (catalogue 326) (by decide +kernel)
    PriceChecks.covered0326 PriceArithmetic.numeric0326

private theorem accepted0327 : (catalogue 327).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0327 (catalogue 327) (by decide +kernel)
    PriceChecks.covered0327 PriceArithmetic.numeric0327

private theorem accepted0329 : (catalogue 329).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0329 (catalogue 329) (by decide +kernel)
    PriceChecks.covered0329 PriceArithmetic.numeric0329

private theorem accepted0333 : (catalogue 333).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0333 (catalogue 333) (by decide +kernel)
    PriceChecks.covered0333 PriceArithmetic.numeric0333

private theorem accepted0334 : (catalogue 334).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0334 (catalogue 334) (by decide +kernel)
    PriceChecks.covered0334 PriceArithmetic.numeric0334

private theorem accepted0336 : (catalogue 336).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0336 (catalogue 336) (by decide +kernel)
    PriceChecks.covered0336 PriceArithmetic.numeric0336

private theorem accepted0343 : (catalogue 343).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0343 (catalogue 343) (by decide +kernel)
    PriceChecks.covered0343 PriceArithmetic.numeric0343

private theorem accepted0345 : (catalogue 345).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0345 (catalogue 345) (by decide +kernel)
    PriceChecks.covered0345 PriceArithmetic.numeric0345

private theorem accepted0352 : (catalogue 352).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0352 (catalogue 352) (by decide +kernel)
    PriceChecks.covered0352 PriceArithmetic.numeric0352

private theorem accepted0353 : (catalogue 353).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0353 (catalogue 353) (by decide +kernel)
    PriceChecks.covered0353 PriceArithmetic.numeric0353

private theorem accepted0355 : (catalogue 355).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0355 (catalogue 355) (by decide +kernel)
    PriceChecks.covered0355 PriceArithmetic.numeric0355

private theorem accepted0356 : (catalogue 356).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0356 (catalogue 356) (by decide +kernel)
    PriceChecks.covered0356 PriceArithmetic.numeric0356

private theorem accepted0360 : (catalogue 360).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0360 (catalogue 360) (by decide +kernel)
    PriceChecks.covered0360 PriceArithmetic.numeric0360

private theorem accepted0380 : (catalogue 380).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0380 (catalogue 380) (by decide +kernel)
    PriceChecks.covered0380 PriceArithmetic.numeric0380

private theorem accepted0382 : (catalogue 382).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0382 (catalogue 382) (by decide +kernel)
    PriceChecks.covered0382 PriceArithmetic.numeric0382

private theorem accepted0386 : (catalogue 386).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0386 (catalogue 386) (by decide +kernel)
    PriceChecks.covered0386 PriceArithmetic.numeric0386

theorem pricePart14 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (224+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 224)=326 := by decide +kernel
    exact eq.symm ▸ accepted0326
  · have eq : Disposition.positive (Fin.ofNat 779 225)=327 := by decide +kernel
    exact eq.symm ▸ accepted0327
  · have eq : Disposition.positive (Fin.ofNat 779 226)=329 := by decide +kernel
    exact eq.symm ▸ accepted0329
  · have eq : Disposition.positive (Fin.ofNat 779 227)=333 := by decide +kernel
    exact eq.symm ▸ accepted0333
  · have eq : Disposition.positive (Fin.ofNat 779 228)=334 := by decide +kernel
    exact eq.symm ▸ accepted0334
  · have eq : Disposition.positive (Fin.ofNat 779 229)=336 := by decide +kernel
    exact eq.symm ▸ accepted0336
  · have eq : Disposition.positive (Fin.ofNat 779 230)=343 := by decide +kernel
    exact eq.symm ▸ accepted0343
  · have eq : Disposition.positive (Fin.ofNat 779 231)=345 := by decide +kernel
    exact eq.symm ▸ accepted0345
  · have eq : Disposition.positive (Fin.ofNat 779 232)=352 := by decide +kernel
    exact eq.symm ▸ accepted0352
  · have eq : Disposition.positive (Fin.ofNat 779 233)=353 := by decide +kernel
    exact eq.symm ▸ accepted0353
  · have eq : Disposition.positive (Fin.ofNat 779 234)=355 := by decide +kernel
    exact eq.symm ▸ accepted0355
  · have eq : Disposition.positive (Fin.ofNat 779 235)=356 := by decide +kernel
    exact eq.symm ▸ accepted0356
  · have eq : Disposition.positive (Fin.ofNat 779 236)=360 := by decide +kernel
    exact eq.symm ▸ accepted0360
  · have eq : Disposition.positive (Fin.ofNat 779 237)=380 := by decide +kernel
    exact eq.symm ▸ accepted0380
  · have eq : Disposition.positive (Fin.ofNat 779 238)=382 := by decide +kernel
    exact eq.symm ▸ accepted0382
  · have eq : Disposition.positive (Fin.ofNat 779 239)=386 := by decide +kernel
    exact eq.symm ▸ accepted0386

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0389 : (catalogue 389).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0389 (catalogue 389) (by decide +kernel)
    PriceChecks.covered0389 PriceArithmetic.numeric0389

private theorem accepted0398 : (catalogue 398).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0398 (catalogue 398) (by decide +kernel)
    PriceChecks.covered0398 PriceArithmetic.numeric0398

private theorem accepted0399 : (catalogue 399).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0399 (catalogue 399) (by decide +kernel)
    PriceChecks.covered0399 PriceArithmetic.numeric0399

private theorem accepted0413 : (catalogue 413).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0413 (catalogue 413) (by decide +kernel)
    PriceChecks.covered0413 PriceArithmetic.numeric0413

private theorem accepted0426 : (catalogue 426).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0426 (catalogue 426) (by decide +kernel)
    PriceChecks.covered0426 PriceArithmetic.numeric0426

private theorem accepted0435 : (catalogue 435).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0435 (catalogue 435) (by decide +kernel)
    PriceChecks.covered0435 PriceArithmetic.numeric0435

private theorem accepted0457 : (catalogue 457).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0457 (catalogue 457) (by decide +kernel)
    PriceChecks.covered0457 PriceArithmetic.numeric0457

private theorem accepted0494 : (catalogue 494).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0494 (catalogue 494) (by decide +kernel)
    PriceChecks.covered0494 PriceArithmetic.numeric0494

private theorem accepted0496 : (catalogue 496).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0496 (catalogue 496) (by decide +kernel)
    PriceChecks.covered0496 PriceArithmetic.numeric0496

private theorem accepted0506 : (catalogue 506).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0506 (catalogue 506) (by decide +kernel)
    PriceChecks.covered0506 PriceArithmetic.numeric0506

private theorem accepted0521 : (catalogue 521).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0521 (catalogue 521) (by decide +kernel)
    PriceChecks.covered0521 PriceArithmetic.numeric0521

private theorem accepted0529 : (catalogue 529).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0529 (catalogue 529) (by decide +kernel)
    PriceChecks.covered0529 PriceArithmetic.numeric0529

private theorem accepted0538 : (catalogue 538).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0538 (catalogue 538) (by decide +kernel)
    PriceChecks.covered0538 PriceArithmetic.numeric0538

private theorem accepted0540 : (catalogue 540).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0540 (catalogue 540) (by decide +kernel)
    PriceChecks.covered0540 PriceArithmetic.numeric0540

private theorem accepted0558 : (catalogue 558).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0558 (catalogue 558) (by decide +kernel)
    PriceChecks.covered0558 PriceArithmetic.numeric0558

private theorem accepted0567 : (catalogue 567).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0567 (catalogue 567) (by decide +kernel)
    PriceChecks.covered0567 PriceArithmetic.numeric0567

theorem pricePart15 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (240+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 240)=389 := by decide +kernel
    exact eq.symm ▸ accepted0389
  · have eq : Disposition.positive (Fin.ofNat 779 241)=398 := by decide +kernel
    exact eq.symm ▸ accepted0398
  · have eq : Disposition.positive (Fin.ofNat 779 242)=399 := by decide +kernel
    exact eq.symm ▸ accepted0399
  · have eq : Disposition.positive (Fin.ofNat 779 243)=413 := by decide +kernel
    exact eq.symm ▸ accepted0413
  · have eq : Disposition.positive (Fin.ofNat 779 244)=426 := by decide +kernel
    exact eq.symm ▸ accepted0426
  · have eq : Disposition.positive (Fin.ofNat 779 245)=435 := by decide +kernel
    exact eq.symm ▸ accepted0435
  · have eq : Disposition.positive (Fin.ofNat 779 246)=457 := by decide +kernel
    exact eq.symm ▸ accepted0457
  · have eq : Disposition.positive (Fin.ofNat 779 247)=494 := by decide +kernel
    exact eq.symm ▸ accepted0494
  · have eq : Disposition.positive (Fin.ofNat 779 248)=496 := by decide +kernel
    exact eq.symm ▸ accepted0496
  · have eq : Disposition.positive (Fin.ofNat 779 249)=506 := by decide +kernel
    exact eq.symm ▸ accepted0506
  · have eq : Disposition.positive (Fin.ofNat 779 250)=521 := by decide +kernel
    exact eq.symm ▸ accepted0521
  · have eq : Disposition.positive (Fin.ofNat 779 251)=529 := by decide +kernel
    exact eq.symm ▸ accepted0529
  · have eq : Disposition.positive (Fin.ofNat 779 252)=538 := by decide +kernel
    exact eq.symm ▸ accepted0538
  · have eq : Disposition.positive (Fin.ofNat 779 253)=540 := by decide +kernel
    exact eq.symm ▸ accepted0540
  · have eq : Disposition.positive (Fin.ofNat 779 254)=558 := by decide +kernel
    exact eq.symm ▸ accepted0558
  · have eq : Disposition.positive (Fin.ofNat 779 255)=567 := by decide +kernel
    exact eq.symm ▸ accepted0567

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0608 : (catalogue 608).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0608 (catalogue 608) (by decide +kernel)
    PriceChecks.covered0608 PriceArithmetic.numeric0608

private theorem accepted0610 : (catalogue 610).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0610 (catalogue 610) (by decide +kernel)
    PriceChecks.covered0610 PriceArithmetic.numeric0610

private theorem accepted0621 : (catalogue 621).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0621 (catalogue 621) (by decide +kernel)
    PriceChecks.covered0621 PriceArithmetic.numeric0621

private theorem accepted0626 : (catalogue 626).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0626 (catalogue 626) (by decide +kernel)
    PriceChecks.covered0626 PriceArithmetic.numeric0626

private theorem accepted0647 : (catalogue 647).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0647 (catalogue 647) (by decide +kernel)
    PriceChecks.covered0647 PriceArithmetic.numeric0647

private theorem accepted0682 : (catalogue 682).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0682 (catalogue 682) (by decide +kernel)
    PriceChecks.covered0682 PriceArithmetic.numeric0682

private theorem accepted0683 : (catalogue 683).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0683 (catalogue 683) (by decide +kernel)
    PriceChecks.covered0683 PriceArithmetic.numeric0683

private theorem accepted0687 : (catalogue 687).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0687 (catalogue 687) (by decide +kernel)
    PriceChecks.covered0687 PriceArithmetic.numeric0687

private theorem accepted0692 : (catalogue 692).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0692 (catalogue 692) (by decide +kernel)
    PriceChecks.covered0692 PriceArithmetic.numeric0692

private theorem accepted0694 : (catalogue 694).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0694 (catalogue 694) (by decide +kernel)
    PriceChecks.covered0694 PriceArithmetic.numeric0694

private theorem accepted0699 : (catalogue 699).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0699 (catalogue 699) (by decide +kernel)
    PriceChecks.covered0699 PriceArithmetic.numeric0699

private theorem accepted0719 : (catalogue 719).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0719 (catalogue 719) (by decide +kernel)
    PriceChecks.covered0719 PriceArithmetic.numeric0719

private theorem accepted0723 : (catalogue 723).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0723 (catalogue 723) (by decide +kernel)
    PriceChecks.covered0723 PriceArithmetic.numeric0723

private theorem accepted0725 : (catalogue 725).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0725 (catalogue 725) (by decide +kernel)
    PriceChecks.covered0725 PriceArithmetic.numeric0725

private theorem accepted0727 : (catalogue 727).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0727 (catalogue 727) (by decide +kernel)
    PriceChecks.covered0727 PriceArithmetic.numeric0727

private theorem accepted0728 : (catalogue 728).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0728 (catalogue 728) (by decide +kernel)
    PriceChecks.covered0728 PriceArithmetic.numeric0728

theorem pricePart16 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (256+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 256)=608 := by decide +kernel
    exact eq.symm ▸ accepted0608
  · have eq : Disposition.positive (Fin.ofNat 779 257)=610 := by decide +kernel
    exact eq.symm ▸ accepted0610
  · have eq : Disposition.positive (Fin.ofNat 779 258)=621 := by decide +kernel
    exact eq.symm ▸ accepted0621
  · have eq : Disposition.positive (Fin.ofNat 779 259)=626 := by decide +kernel
    exact eq.symm ▸ accepted0626
  · have eq : Disposition.positive (Fin.ofNat 779 260)=647 := by decide +kernel
    exact eq.symm ▸ accepted0647
  · have eq : Disposition.positive (Fin.ofNat 779 261)=682 := by decide +kernel
    exact eq.symm ▸ accepted0682
  · have eq : Disposition.positive (Fin.ofNat 779 262)=683 := by decide +kernel
    exact eq.symm ▸ accepted0683
  · have eq : Disposition.positive (Fin.ofNat 779 263)=687 := by decide +kernel
    exact eq.symm ▸ accepted0687
  · have eq : Disposition.positive (Fin.ofNat 779 264)=692 := by decide +kernel
    exact eq.symm ▸ accepted0692
  · have eq : Disposition.positive (Fin.ofNat 779 265)=694 := by decide +kernel
    exact eq.symm ▸ accepted0694
  · have eq : Disposition.positive (Fin.ofNat 779 266)=699 := by decide +kernel
    exact eq.symm ▸ accepted0699
  · have eq : Disposition.positive (Fin.ofNat 779 267)=719 := by decide +kernel
    exact eq.symm ▸ accepted0719
  · have eq : Disposition.positive (Fin.ofNat 779 268)=723 := by decide +kernel
    exact eq.symm ▸ accepted0723
  · have eq : Disposition.positive (Fin.ofNat 779 269)=725 := by decide +kernel
    exact eq.symm ▸ accepted0725
  · have eq : Disposition.positive (Fin.ofNat 779 270)=727 := by decide +kernel
    exact eq.symm ▸ accepted0727
  · have eq : Disposition.positive (Fin.ofNat 779 271)=728 := by decide +kernel
    exact eq.symm ▸ accepted0728

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted0753 : (catalogue 753).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0753 (catalogue 753) (by decide +kernel)
    PriceChecks.covered0753 PriceArithmetic.numeric0753

private theorem accepted0761 : (catalogue 761).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0761 (catalogue 761) (by decide +kernel)
    PriceChecks.covered0761 PriceArithmetic.numeric0761

private theorem accepted0780 : (catalogue 780).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0780 (catalogue 780) (by decide +kernel)
    PriceChecks.covered0780 PriceArithmetic.numeric0780

private theorem accepted0833 : (catalogue 833).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0833 (catalogue 833) (by decide +kernel)
    PriceChecks.covered0833 PriceArithmetic.numeric0833

private theorem accepted0834 : (catalogue 834).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0834 (catalogue 834) (by decide +kernel)
    PriceChecks.covered0834 PriceArithmetic.numeric0834

private theorem accepted0837 : (catalogue 837).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0837 (catalogue 837) (by decide +kernel)
    PriceChecks.covered0837 PriceArithmetic.numeric0837

private theorem accepted0839 : (catalogue 839).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0839 (catalogue 839) (by decide +kernel)
    PriceChecks.covered0839 PriceArithmetic.numeric0839

private theorem accepted0848 : (catalogue 848).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0848 (catalogue 848) (by decide +kernel)
    PriceChecks.covered0848 PriceArithmetic.numeric0848

private theorem accepted0860 : (catalogue 860).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0860 (catalogue 860) (by decide +kernel)
    PriceChecks.covered0860 PriceArithmetic.numeric0860

private theorem accepted0861 : (catalogue 861).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0861 (catalogue 861) (by decide +kernel)
    PriceChecks.covered0861 PriceArithmetic.numeric0861

private theorem accepted0862 : (catalogue 862).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0862 (catalogue 862) (by decide +kernel)
    PriceChecks.covered0862 PriceArithmetic.numeric0862

private theorem accepted0865 : (catalogue 865).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0865 (catalogue 865) (by decide +kernel)
    PriceChecks.covered0865 PriceArithmetic.numeric0865

private theorem accepted0872 : (catalogue 872).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0872 (catalogue 872) (by decide +kernel)
    PriceChecks.covered0872 PriceArithmetic.numeric0872

private theorem accepted0887 : (catalogue 887).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0887 (catalogue 887) (by decide +kernel)
    PriceChecks.covered0887 PriceArithmetic.numeric0887

private theorem accepted0888 : (catalogue 888).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0888 (catalogue 888) (by decide +kernel)
    PriceChecks.covered0888 PriceArithmetic.numeric0888

private theorem accepted0891 : (catalogue 891).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger0891 (catalogue 891) (by decide +kernel)
    PriceChecks.covered0891 PriceArithmetic.numeric0891

theorem pricePart17 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (272+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 272)=753 := by decide +kernel
    exact eq.symm ▸ accepted0753
  · have eq : Disposition.positive (Fin.ofNat 779 273)=761 := by decide +kernel
    exact eq.symm ▸ accepted0761
  · have eq : Disposition.positive (Fin.ofNat 779 274)=780 := by decide +kernel
    exact eq.symm ▸ accepted0780
  · have eq : Disposition.positive (Fin.ofNat 779 275)=833 := by decide +kernel
    exact eq.symm ▸ accepted0833
  · have eq : Disposition.positive (Fin.ofNat 779 276)=834 := by decide +kernel
    exact eq.symm ▸ accepted0834
  · have eq : Disposition.positive (Fin.ofNat 779 277)=837 := by decide +kernel
    exact eq.symm ▸ accepted0837
  · have eq : Disposition.positive (Fin.ofNat 779 278)=839 := by decide +kernel
    exact eq.symm ▸ accepted0839
  · have eq : Disposition.positive (Fin.ofNat 779 279)=848 := by decide +kernel
    exact eq.symm ▸ accepted0848
  · have eq : Disposition.positive (Fin.ofNat 779 280)=860 := by decide +kernel
    exact eq.symm ▸ accepted0860
  · have eq : Disposition.positive (Fin.ofNat 779 281)=861 := by decide +kernel
    exact eq.symm ▸ accepted0861
  · have eq : Disposition.positive (Fin.ofNat 779 282)=862 := by decide +kernel
    exact eq.symm ▸ accepted0862
  · have eq : Disposition.positive (Fin.ofNat 779 283)=865 := by decide +kernel
    exact eq.symm ▸ accepted0865
  · have eq : Disposition.positive (Fin.ofNat 779 284)=872 := by decide +kernel
    exact eq.symm ▸ accepted0872
  · have eq : Disposition.positive (Fin.ofNat 779 285)=887 := by decide +kernel
    exact eq.symm ▸ accepted0887
  · have eq : Disposition.positive (Fin.ofNat 779 286)=888 := by decide +kernel
    exact eq.symm ▸ accepted0888
  · have eq : Disposition.positive (Fin.ofNat 779 287)=891 := by decide +kernel
    exact eq.symm ▸ accepted0891

end Levine.BookPair
