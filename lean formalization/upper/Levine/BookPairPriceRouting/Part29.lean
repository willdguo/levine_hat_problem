import Levine.BookPairDisposition
import Levine.BookPairPriceArithmetic.Part046
import Levine.BookPairPriceArithmetic.Part047
import Levine.BookPairPriceArithmetic.Part051
import Levine.BookPairPriceArithmetic.Part052
import Levine.BookPairPriceArithmetic.Part057
import Levine.BookPairPriceChecks.Group027
import Levine.BookPairPriceChecks.Group029
import Levine.BookPairPriceChecks.Group030
import Levine.BookPairPriceChecks.Group031
import Levine.BookPairPriceChecks.Group032
import Levine.BookPairPriceChecks.Group033
import Levine.BookPairPriceChecks.Single049_00
import Levine.BookPairPriceChecks.Single050_00
import Levine.BookPairPriceChecks.Single051_00
import Levine.BookPairPriceChecks.Single052_00
import Levine.BookPairPriceChecks.Suffix047_00
import Levine.BookPairPriceChecks.Suffix049_00
import Levine.BookPairPriceChecks.Suffix050_00
import Levine.BookPairPriceChecks.Suffix051_00
import Levine.BookPairPriceChecks.Suffix052_00
import Levine.BookPairPriceProgramSound

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1226 : (catalogue 1226).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1226 (catalogue 1226) (by decide +kernel)
    PriceChecks.covered1226 PriceArithmetic.numeric1226

private theorem accepted1229 : (catalogue 1229).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1229 (catalogue 1229) (by decide +kernel)
    PriceChecks.covered1229 PriceArithmetic.numeric1229

private theorem accepted1233 : (catalogue 1233).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1233 (catalogue 1233) (by decide +kernel)
    PriceChecks.covered1233 PriceArithmetic.numeric1233

private theorem accepted1234 : (catalogue 1234).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1234 (catalogue 1234) (by decide +kernel)
    PriceChecks.covered1234 PriceArithmetic.numeric1234

private theorem accepted1236 : (catalogue 1236).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1236 (catalogue 1236) (by decide +kernel)
    PriceChecks.covered1236 PriceArithmetic.numeric1236

private theorem accepted1238 : (catalogue 1238).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1238 (catalogue 1238) (by decide +kernel)
    PriceChecks.covered1238 PriceArithmetic.numeric1238

private theorem accepted1240 : (catalogue 1240).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1240 (catalogue 1240) (by decide +kernel)
    PriceChecks.covered1240 PriceArithmetic.numeric1240

private theorem accepted1242 : (catalogue 1242).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1242 (catalogue 1242) (by decide +kernel)
    PriceChecks.covered1242 PriceArithmetic.numeric1242

private theorem accepted1244 : (catalogue 1244).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1244 (catalogue 1244) (by decide +kernel)
    PriceChecks.covered1244 PriceArithmetic.numeric1244

private theorem accepted1246 : (catalogue 1246).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1246 (catalogue 1246) (by decide +kernel)
    PriceChecks.covered1246 PriceArithmetic.numeric1246

private theorem accepted1247 : (catalogue 1247).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1247 (catalogue 1247) (by decide +kernel)
    PriceChecks.covered1247 PriceArithmetic.numeric1247

private theorem accepted1252 : (catalogue 1252).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1252 (catalogue 1252) (by decide +kernel)
    PriceChecks.covered1252 PriceArithmetic.numeric1252

private theorem accepted1267 : (catalogue 1267).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1267 (catalogue 1267) (by decide +kernel)
    PriceChecks.covered1267 PriceArithmetic.numeric1267

private theorem accepted1271 : (catalogue 1271).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1271 (catalogue 1271) (by decide +kernel)
    PriceChecks.covered1271 PriceArithmetic.numeric1271

private theorem accepted1314 : (catalogue 1314).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1314 (catalogue 1314) (by decide +kernel)
    PriceChecks.covered1314 PriceArithmetic.numeric1314

private theorem accepted1315 : (catalogue 1315).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1315 (catalogue 1315) (by decide +kernel)
    PriceChecks.covered1315 PriceArithmetic.numeric1315

theorem pricePart24 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (384+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 384)=1226 := by decide +kernel
    exact eq.symm ▸ accepted1226
  · have eq : Disposition.positive (Fin.ofNat 779 385)=1229 := by decide +kernel
    exact eq.symm ▸ accepted1229
  · have eq : Disposition.positive (Fin.ofNat 779 386)=1233 := by decide +kernel
    exact eq.symm ▸ accepted1233
  · have eq : Disposition.positive (Fin.ofNat 779 387)=1234 := by decide +kernel
    exact eq.symm ▸ accepted1234
  · have eq : Disposition.positive (Fin.ofNat 779 388)=1236 := by decide +kernel
    exact eq.symm ▸ accepted1236
  · have eq : Disposition.positive (Fin.ofNat 779 389)=1238 := by decide +kernel
    exact eq.symm ▸ accepted1238
  · have eq : Disposition.positive (Fin.ofNat 779 390)=1240 := by decide +kernel
    exact eq.symm ▸ accepted1240
  · have eq : Disposition.positive (Fin.ofNat 779 391)=1242 := by decide +kernel
    exact eq.symm ▸ accepted1242
  · have eq : Disposition.positive (Fin.ofNat 779 392)=1244 := by decide +kernel
    exact eq.symm ▸ accepted1244
  · have eq : Disposition.positive (Fin.ofNat 779 393)=1246 := by decide +kernel
    exact eq.symm ▸ accepted1246
  · have eq : Disposition.positive (Fin.ofNat 779 394)=1247 := by decide +kernel
    exact eq.symm ▸ accepted1247
  · have eq : Disposition.positive (Fin.ofNat 779 395)=1252 := by decide +kernel
    exact eq.symm ▸ accepted1252
  · have eq : Disposition.positive (Fin.ofNat 779 396)=1267 := by decide +kernel
    exact eq.symm ▸ accepted1267
  · have eq : Disposition.positive (Fin.ofNat 779 397)=1271 := by decide +kernel
    exact eq.symm ▸ accepted1271
  · have eq : Disposition.positive (Fin.ofNat 779 398)=1314 := by decide +kernel
    exact eq.symm ▸ accepted1314
  · have eq : Disposition.positive (Fin.ofNat 779 399)=1315 := by decide +kernel
    exact eq.symm ▸ accepted1315

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1317 : (catalogue 1317).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1317 (catalogue 1317) (by decide +kernel)
    PriceChecks.covered1317 PriceArithmetic.numeric1317

private theorem accepted1318 : (catalogue 1318).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1318 (catalogue 1318) (by decide +kernel)
    PriceChecks.covered1318 PriceArithmetic.numeric1318

private theorem accepted1327 : (catalogue 1327).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1327 (catalogue 1327) (by decide +kernel)
    PriceChecks.covered1327 PriceArithmetic.numeric1327

private theorem accepted1330 : (catalogue 1330).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1330 (catalogue 1330) (by decide +kernel)
    PriceChecks.covered1330 PriceArithmetic.numeric1330

private theorem accepted1331 : (catalogue 1331).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1331 (catalogue 1331) (by decide +kernel)
    PriceChecks.covered1331 PriceArithmetic.numeric1331

private theorem accepted1332 : (catalogue 1332).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1332 (catalogue 1332) (by decide +kernel)
    PriceChecks.covered1332 PriceArithmetic.numeric1332

private theorem accepted1335 : (catalogue 1335).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1335 (catalogue 1335) (by decide +kernel)
    PriceChecks.covered1335 PriceArithmetic.numeric1335

private theorem accepted1345 : (catalogue 1345).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1345 (catalogue 1345) (by decide +kernel)
    PriceChecks.covered1345 PriceArithmetic.numeric1345

private theorem accepted1346 : (catalogue 1346).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1346 (catalogue 1346) (by decide +kernel)
    PriceChecks.covered1346 PriceArithmetic.numeric1346

private theorem accepted1349 : (catalogue 1349).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1349 (catalogue 1349) (by decide +kernel)
    PriceChecks.covered1349 PriceArithmetic.numeric1349

private theorem accepted1352 : (catalogue 1352).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1352 (catalogue 1352) (by decide +kernel)
    PriceChecks.covered1352 PriceArithmetic.numeric1352

private theorem accepted1353 : (catalogue 1353).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1353 (catalogue 1353) (by decide +kernel)
    PriceChecks.covered1353 PriceArithmetic.numeric1353

private theorem accepted1354 : (catalogue 1354).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1354 (catalogue 1354) (by decide +kernel)
    PriceChecks.covered1354 PriceArithmetic.numeric1354

private theorem accepted1356 : (catalogue 1356).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1356 (catalogue 1356) (by decide +kernel)
    PriceChecks.covered1356 PriceArithmetic.numeric1356

private theorem accepted1360 : (catalogue 1360).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1360 (catalogue 1360) (by decide +kernel)
    PriceChecks.covered1360 PriceArithmetic.numeric1360

private theorem accepted1367 : (catalogue 1367).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1367 (catalogue 1367) (by decide +kernel)
    PriceChecks.covered1367 PriceArithmetic.numeric1367

theorem pricePart25 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (400+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 400)=1317 := by decide +kernel
    exact eq.symm ▸ accepted1317
  · have eq : Disposition.positive (Fin.ofNat 779 401)=1318 := by decide +kernel
    exact eq.symm ▸ accepted1318
  · have eq : Disposition.positive (Fin.ofNat 779 402)=1327 := by decide +kernel
    exact eq.symm ▸ accepted1327
  · have eq : Disposition.positive (Fin.ofNat 779 403)=1330 := by decide +kernel
    exact eq.symm ▸ accepted1330
  · have eq : Disposition.positive (Fin.ofNat 779 404)=1331 := by decide +kernel
    exact eq.symm ▸ accepted1331
  · have eq : Disposition.positive (Fin.ofNat 779 405)=1332 := by decide +kernel
    exact eq.symm ▸ accepted1332
  · have eq : Disposition.positive (Fin.ofNat 779 406)=1335 := by decide +kernel
    exact eq.symm ▸ accepted1335
  · have eq : Disposition.positive (Fin.ofNat 779 407)=1345 := by decide +kernel
    exact eq.symm ▸ accepted1345
  · have eq : Disposition.positive (Fin.ofNat 779 408)=1346 := by decide +kernel
    exact eq.symm ▸ accepted1346
  · have eq : Disposition.positive (Fin.ofNat 779 409)=1349 := by decide +kernel
    exact eq.symm ▸ accepted1349
  · have eq : Disposition.positive (Fin.ofNat 779 410)=1352 := by decide +kernel
    exact eq.symm ▸ accepted1352
  · have eq : Disposition.positive (Fin.ofNat 779 411)=1353 := by decide +kernel
    exact eq.symm ▸ accepted1353
  · have eq : Disposition.positive (Fin.ofNat 779 412)=1354 := by decide +kernel
    exact eq.symm ▸ accepted1354
  · have eq : Disposition.positive (Fin.ofNat 779 413)=1356 := by decide +kernel
    exact eq.symm ▸ accepted1356
  · have eq : Disposition.positive (Fin.ofNat 779 414)=1360 := by decide +kernel
    exact eq.symm ▸ accepted1360
  · have eq : Disposition.positive (Fin.ofNat 779 415)=1367 := by decide +kernel
    exact eq.symm ▸ accepted1367

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1376 : (catalogue 1376).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1376 (catalogue 1376) (by decide +kernel)
    PriceChecks.covered1376 PriceArithmetic.numeric1376

private theorem accepted1377 : (catalogue 1377).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1377 (catalogue 1377) (by decide +kernel)
    PriceChecks.covered1377 PriceArithmetic.numeric1377

private theorem accepted1378 : (catalogue 1378).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1378 (catalogue 1378) (by decide +kernel)
    PriceChecks.covered1378 PriceArithmetic.numeric1378

private theorem accepted1379 : (catalogue 1379).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1379 (catalogue 1379) (by decide +kernel)
    PriceChecks.covered1379 PriceArithmetic.numeric1379

private theorem accepted1380 : (catalogue 1380).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1380 (catalogue 1380) (by decide +kernel)
    PriceChecks.covered1380 PriceArithmetic.numeric1380

private theorem accepted1381 : (catalogue 1381).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1381 (catalogue 1381) (by decide +kernel)
    PriceChecks.covered1381 PriceArithmetic.numeric1381

private theorem accepted1383 : (catalogue 1383).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1383 (catalogue 1383) (by decide +kernel)
    PriceChecks.covered1383 PriceArithmetic.numeric1383

private theorem accepted1385 : (catalogue 1385).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1385 (catalogue 1385) (by decide +kernel)
    PriceChecks.covered1385 PriceArithmetic.numeric1385

private theorem accepted1386 : (catalogue 1386).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1386 (catalogue 1386) (by decide +kernel)
    PriceChecks.covered1386 PriceArithmetic.numeric1386

private theorem accepted1387 : (catalogue 1387).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1387 (catalogue 1387) (by decide +kernel)
    PriceChecks.covered1387 PriceArithmetic.numeric1387

private theorem accepted1388 : (catalogue 1388).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1388 (catalogue 1388) (by decide +kernel)
    PriceChecks.covered1388 PriceArithmetic.numeric1388

private theorem accepted1389 : (catalogue 1389).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1389 (catalogue 1389) (by decide +kernel)
    PriceChecks.covered1389 PriceArithmetic.numeric1389

private theorem accepted1390 : (catalogue 1390).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1390 (catalogue 1390) (by decide +kernel)
    PriceChecks.covered1390 PriceArithmetic.numeric1390

private theorem accepted1391 : (catalogue 1391).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1391 (catalogue 1391) (by decide +kernel)
    PriceChecks.covered1391 PriceArithmetic.numeric1391

private theorem accepted1392 : (catalogue 1392).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1392 (catalogue 1392) (by decide +kernel)
    PriceChecks.covered1392 PriceArithmetic.numeric1392

private theorem accepted1394 : (catalogue 1394).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1394 (catalogue 1394) (by decide +kernel)
    PriceChecks.covered1394 PriceArithmetic.numeric1394

theorem pricePart26 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (416+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 416)=1376 := by decide +kernel
    exact eq.symm ▸ accepted1376
  · have eq : Disposition.positive (Fin.ofNat 779 417)=1377 := by decide +kernel
    exact eq.symm ▸ accepted1377
  · have eq : Disposition.positive (Fin.ofNat 779 418)=1378 := by decide +kernel
    exact eq.symm ▸ accepted1378
  · have eq : Disposition.positive (Fin.ofNat 779 419)=1379 := by decide +kernel
    exact eq.symm ▸ accepted1379
  · have eq : Disposition.positive (Fin.ofNat 779 420)=1380 := by decide +kernel
    exact eq.symm ▸ accepted1380
  · have eq : Disposition.positive (Fin.ofNat 779 421)=1381 := by decide +kernel
    exact eq.symm ▸ accepted1381
  · have eq : Disposition.positive (Fin.ofNat 779 422)=1383 := by decide +kernel
    exact eq.symm ▸ accepted1383
  · have eq : Disposition.positive (Fin.ofNat 779 423)=1385 := by decide +kernel
    exact eq.symm ▸ accepted1385
  · have eq : Disposition.positive (Fin.ofNat 779 424)=1386 := by decide +kernel
    exact eq.symm ▸ accepted1386
  · have eq : Disposition.positive (Fin.ofNat 779 425)=1387 := by decide +kernel
    exact eq.symm ▸ accepted1387
  · have eq : Disposition.positive (Fin.ofNat 779 426)=1388 := by decide +kernel
    exact eq.symm ▸ accepted1388
  · have eq : Disposition.positive (Fin.ofNat 779 427)=1389 := by decide +kernel
    exact eq.symm ▸ accepted1389
  · have eq : Disposition.positive (Fin.ofNat 779 428)=1390 := by decide +kernel
    exact eq.symm ▸ accepted1390
  · have eq : Disposition.positive (Fin.ofNat 779 429)=1391 := by decide +kernel
    exact eq.symm ▸ accepted1391
  · have eq : Disposition.positive (Fin.ofNat 779 430)=1392 := by decide +kernel
    exact eq.symm ▸ accepted1392
  · have eq : Disposition.positive (Fin.ofNat 779 431)=1394 := by decide +kernel
    exact eq.symm ▸ accepted1394

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1395 : (catalogue 1395).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1395 (catalogue 1395) (by decide +kernel)
    PriceChecks.covered1395 PriceArithmetic.numeric1395

private theorem accepted1397 : (catalogue 1397).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1397 (catalogue 1397) (by decide +kernel)
    PriceChecks.covered1397 PriceArithmetic.numeric1397

private theorem accepted1402 : (catalogue 1402).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1402 (catalogue 1402) (by decide +kernel)
    PriceChecks.covered1402 PriceArithmetic.numeric1402

private theorem accepted1404 : (catalogue 1404).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1404 (catalogue 1404) (by decide +kernel)
    PriceChecks.covered1404 PriceArithmetic.numeric1404

private theorem accepted1408 : (catalogue 1408).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1408 (catalogue 1408) (by decide +kernel)
    PriceChecks.covered1408 PriceArithmetic.numeric1408

private theorem accepted1410 : (catalogue 1410).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1410 (catalogue 1410) (by decide +kernel)
    PriceChecks.covered1410 PriceArithmetic.numeric1410

private theorem accepted1411 : (catalogue 1411).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1411 (catalogue 1411) (by decide +kernel)
    PriceChecks.covered1411 PriceArithmetic.numeric1411

private theorem accepted1413 : (catalogue 1413).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1413 (catalogue 1413) (by decide +kernel)
    PriceChecks.covered1413 PriceArithmetic.numeric1413

private theorem accepted1418 : (catalogue 1418).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1418 (catalogue 1418) (by decide +kernel)
    PriceChecks.covered1418 PriceArithmetic.numeric1418

private theorem accepted1419 : (catalogue 1419).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1419 (catalogue 1419) (by decide +kernel)
    PriceChecks.covered1419 PriceArithmetic.numeric1419

private theorem accepted1420 : (catalogue 1420).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1420 (catalogue 1420) (by decide +kernel)
    PriceChecks.covered1420 PriceArithmetic.numeric1420

private theorem accepted1425 : (catalogue 1425).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1425 (catalogue 1425) (by decide +kernel)
    PriceChecks.covered1425 PriceArithmetic.numeric1425

private theorem accepted1427 : (catalogue 1427).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1427 (catalogue 1427) (by decide +kernel)
    PriceChecks.covered1427 PriceArithmetic.numeric1427

private theorem accepted1428 : (catalogue 1428).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1428 (catalogue 1428) (by decide +kernel)
    PriceChecks.covered1428 PriceArithmetic.numeric1428

private theorem accepted1430 : (catalogue 1430).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1430 (catalogue 1430) (by decide +kernel)
    PriceChecks.covered1430 PriceArithmetic.numeric1430

private theorem accepted1431 : (catalogue 1431).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1431 (catalogue 1431) (by decide +kernel)
    PriceChecks.covered1431 PriceArithmetic.numeric1431

theorem pricePart27 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (432+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 432)=1395 := by decide +kernel
    exact eq.symm ▸ accepted1395
  · have eq : Disposition.positive (Fin.ofNat 779 433)=1397 := by decide +kernel
    exact eq.symm ▸ accepted1397
  · have eq : Disposition.positive (Fin.ofNat 779 434)=1402 := by decide +kernel
    exact eq.symm ▸ accepted1402
  · have eq : Disposition.positive (Fin.ofNat 779 435)=1404 := by decide +kernel
    exact eq.symm ▸ accepted1404
  · have eq : Disposition.positive (Fin.ofNat 779 436)=1408 := by decide +kernel
    exact eq.symm ▸ accepted1408
  · have eq : Disposition.positive (Fin.ofNat 779 437)=1410 := by decide +kernel
    exact eq.symm ▸ accepted1410
  · have eq : Disposition.positive (Fin.ofNat 779 438)=1411 := by decide +kernel
    exact eq.symm ▸ accepted1411
  · have eq : Disposition.positive (Fin.ofNat 779 439)=1413 := by decide +kernel
    exact eq.symm ▸ accepted1413
  · have eq : Disposition.positive (Fin.ofNat 779 440)=1418 := by decide +kernel
    exact eq.symm ▸ accepted1418
  · have eq : Disposition.positive (Fin.ofNat 779 441)=1419 := by decide +kernel
    exact eq.symm ▸ accepted1419
  · have eq : Disposition.positive (Fin.ofNat 779 442)=1420 := by decide +kernel
    exact eq.symm ▸ accepted1420
  · have eq : Disposition.positive (Fin.ofNat 779 443)=1425 := by decide +kernel
    exact eq.symm ▸ accepted1425
  · have eq : Disposition.positive (Fin.ofNat 779 444)=1427 := by decide +kernel
    exact eq.symm ▸ accepted1427
  · have eq : Disposition.positive (Fin.ofNat 779 445)=1428 := by decide +kernel
    exact eq.symm ▸ accepted1428
  · have eq : Disposition.positive (Fin.ofNat 779 446)=1430 := by decide +kernel
    exact eq.symm ▸ accepted1430
  · have eq : Disposition.positive (Fin.ofNat 779 447)=1431 := by decide +kernel
    exact eq.symm ▸ accepted1431

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1432 : (catalogue 1432).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1432 (catalogue 1432) (by decide +kernel)
    PriceChecks.covered1432 PriceArithmetic.numeric1432

private theorem accepted1433 : (catalogue 1433).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1433 (catalogue 1433) (by decide +kernel)
    PriceChecks.covered1433 PriceArithmetic.numeric1433

private theorem accepted1434 : (catalogue 1434).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1434 (catalogue 1434) (by decide +kernel)
    PriceChecks.covered1434 PriceArithmetic.numeric1434

private theorem accepted1435 : (catalogue 1435).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1435 (catalogue 1435) (by decide +kernel)
    PriceChecks.covered1435 PriceArithmetic.numeric1435

private theorem accepted1437 : (catalogue 1437).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1437 (catalogue 1437) (by decide +kernel)
    PriceChecks.covered1437 PriceArithmetic.numeric1437

private theorem accepted1438 : (catalogue 1438).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1438 (catalogue 1438) (by decide +kernel)
    PriceChecks.covered1438 PriceArithmetic.numeric1438

private theorem accepted1441 : (catalogue 1441).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1441 (catalogue 1441) (by decide +kernel)
    PriceChecks.covered1441 PriceArithmetic.numeric1441

private theorem accepted1442 : (catalogue 1442).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1442 (catalogue 1442) (by decide +kernel)
    PriceChecks.covered1442 PriceArithmetic.numeric1442

private theorem accepted1444 : (catalogue 1444).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1444 (catalogue 1444) (by decide +kernel)
    PriceChecks.covered1444 PriceArithmetic.numeric1444

private theorem accepted1448 : (catalogue 1448).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1448 (catalogue 1448) (by decide +kernel)
    PriceChecks.covered1448 PriceArithmetic.numeric1448

private theorem accepted1449 : (catalogue 1449).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1449 (catalogue 1449) (by decide +kernel)
    PriceChecks.covered1449 PriceArithmetic.numeric1449

private theorem accepted1454 : (catalogue 1454).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1454 (catalogue 1454) (by decide +kernel)
    PriceChecks.covered1454 PriceArithmetic.numeric1454

private theorem accepted1459 : (catalogue 1459).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1459 (catalogue 1459) (by decide +kernel)
    PriceChecks.covered1459 PriceArithmetic.numeric1459

private theorem accepted1462 : (catalogue 1462).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1462 (catalogue 1462) (by decide +kernel)
    PriceChecks.covered1462 PriceArithmetic.numeric1462

private theorem accepted1465 : (catalogue 1465).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1465 (catalogue 1465) (by decide +kernel)
    PriceChecks.covered1465 PriceArithmetic.numeric1465

private theorem accepted1468 : (catalogue 1468).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1468 (catalogue 1468) (by decide +kernel)
    PriceChecks.covered1468 PriceArithmetic.numeric1468

theorem pricePart28 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (448+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 448)=1432 := by decide +kernel
    exact eq.symm ▸ accepted1432
  · have eq : Disposition.positive (Fin.ofNat 779 449)=1433 := by decide +kernel
    exact eq.symm ▸ accepted1433
  · have eq : Disposition.positive (Fin.ofNat 779 450)=1434 := by decide +kernel
    exact eq.symm ▸ accepted1434
  · have eq : Disposition.positive (Fin.ofNat 779 451)=1435 := by decide +kernel
    exact eq.symm ▸ accepted1435
  · have eq : Disposition.positive (Fin.ofNat 779 452)=1437 := by decide +kernel
    exact eq.symm ▸ accepted1437
  · have eq : Disposition.positive (Fin.ofNat 779 453)=1438 := by decide +kernel
    exact eq.symm ▸ accepted1438
  · have eq : Disposition.positive (Fin.ofNat 779 454)=1441 := by decide +kernel
    exact eq.symm ▸ accepted1441
  · have eq : Disposition.positive (Fin.ofNat 779 455)=1442 := by decide +kernel
    exact eq.symm ▸ accepted1442
  · have eq : Disposition.positive (Fin.ofNat 779 456)=1444 := by decide +kernel
    exact eq.symm ▸ accepted1444
  · have eq : Disposition.positive (Fin.ofNat 779 457)=1448 := by decide +kernel
    exact eq.symm ▸ accepted1448
  · have eq : Disposition.positive (Fin.ofNat 779 458)=1449 := by decide +kernel
    exact eq.symm ▸ accepted1449
  · have eq : Disposition.positive (Fin.ofNat 779 459)=1454 := by decide +kernel
    exact eq.symm ▸ accepted1454
  · have eq : Disposition.positive (Fin.ofNat 779 460)=1459 := by decide +kernel
    exact eq.symm ▸ accepted1459
  · have eq : Disposition.positive (Fin.ofNat 779 461)=1462 := by decide +kernel
    exact eq.symm ▸ accepted1462
  · have eq : Disposition.positive (Fin.ofNat 779 462)=1465 := by decide +kernel
    exact eq.symm ▸ accepted1465
  · have eq : Disposition.positive (Fin.ofNat 779 463)=1468 := by decide +kernel
    exact eq.symm ▸ accepted1468

end Levine.BookPair

namespace Levine.BookPair
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

private theorem accepted1469 : (catalogue 1469).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1469 (catalogue 1469) (by decide +kernel)
    PriceChecks.covered1469 PriceArithmetic.numeric1469

private theorem accepted1473 : (catalogue 1473).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1473 (catalogue 1473) (by decide +kernel)
    PriceChecks.covered1473 PriceArithmetic.numeric1473

private theorem accepted1475 : (catalogue 1475).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1475 (catalogue 1475) (by decide +kernel)
    PriceChecks.covered1475 PriceArithmetic.numeric1475

private theorem accepted1476 : (catalogue 1476).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1476 (catalogue 1476) (by decide +kernel)
    PriceChecks.covered1476 PriceArithmetic.numeric1476

private theorem accepted1519 : (catalogue 1519).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1519 (catalogue 1519) (by decide +kernel)
    PriceChecks.covered1519 PriceArithmetic.numeric1519

private theorem accepted1546 : (catalogue 1546).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1546 (catalogue 1546) (by decide +kernel)
    PriceChecks.covered1546 PriceArithmetic.numeric1546

private theorem accepted1563 : (catalogue 1563).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1563 (catalogue 1563) (by decide +kernel)
    PriceChecks.covered1563 PriceArithmetic.numeric1563

private theorem accepted1567 : (catalogue 1567).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1567 (catalogue 1567) (by decide +kernel)
    PriceChecks.covered1567 PriceArithmetic.numeric1567

private theorem accepted1585 : (catalogue 1585).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1585 (catalogue 1585) (by decide +kernel)
    PriceChecks.covered1585 PriceArithmetic.numeric1585

private theorem accepted1592 : (catalogue 1592).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1592 (catalogue 1592) (by decide +kernel)
    PriceChecks.covered1592 PriceArithmetic.numeric1592

private theorem accepted1601 : (catalogue 1601).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1601 (catalogue 1601) (by decide +kernel)
    PriceChecks.covered1601 PriceArithmetic.numeric1601

private theorem accepted1612 : (catalogue 1612).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1612 (catalogue 1612) (by decide +kernel)
    PriceChecks.covered1612 PriceArithmetic.numeric1612

private theorem accepted1613 : (catalogue 1613).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1613 (catalogue 1613) (by decide +kernel)
    PriceChecks.covered1613 PriceArithmetic.numeric1613

private theorem accepted1627 : (catalogue 1627).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1627 (catalogue 1627) (by decide +kernel)
    PriceChecks.covered1627 PriceArithmetic.numeric1627

private theorem accepted1694 : (catalogue 1694).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1694 (catalogue 1694) (by decide +kernel)
    PriceChecks.covered1694 PriceArithmetic.numeric1694

private theorem accepted1695 : (catalogue 1695).Priced :=
  PriceSearch.PriceLedger.priced_of_certificate PriceData.ledger1695 (catalogue 1695) (by decide +kernel)
    PriceChecks.covered1695 PriceArithmetic.numeric1695

theorem pricePart29 (i : Fin 16) :
    (catalogue (Disposition.positive (Fin.ofNat 779 (464+i.val)))).Priced := by
  fin_cases i
  · have eq : Disposition.positive (Fin.ofNat 779 464)=1469 := by decide +kernel
    exact eq.symm ▸ accepted1469
  · have eq : Disposition.positive (Fin.ofNat 779 465)=1473 := by decide +kernel
    exact eq.symm ▸ accepted1473
  · have eq : Disposition.positive (Fin.ofNat 779 466)=1475 := by decide +kernel
    exact eq.symm ▸ accepted1475
  · have eq : Disposition.positive (Fin.ofNat 779 467)=1476 := by decide +kernel
    exact eq.symm ▸ accepted1476
  · have eq : Disposition.positive (Fin.ofNat 779 468)=1519 := by decide +kernel
    exact eq.symm ▸ accepted1519
  · have eq : Disposition.positive (Fin.ofNat 779 469)=1546 := by decide +kernel
    exact eq.symm ▸ accepted1546
  · have eq : Disposition.positive (Fin.ofNat 779 470)=1563 := by decide +kernel
    exact eq.symm ▸ accepted1563
  · have eq : Disposition.positive (Fin.ofNat 779 471)=1567 := by decide +kernel
    exact eq.symm ▸ accepted1567
  · have eq : Disposition.positive (Fin.ofNat 779 472)=1585 := by decide +kernel
    exact eq.symm ▸ accepted1585
  · have eq : Disposition.positive (Fin.ofNat 779 473)=1592 := by decide +kernel
    exact eq.symm ▸ accepted1592
  · have eq : Disposition.positive (Fin.ofNat 779 474)=1601 := by decide +kernel
    exact eq.symm ▸ accepted1601
  · have eq : Disposition.positive (Fin.ofNat 779 475)=1612 := by decide +kernel
    exact eq.symm ▸ accepted1612
  · have eq : Disposition.positive (Fin.ofNat 779 476)=1613 := by decide +kernel
    exact eq.symm ▸ accepted1613
  · have eq : Disposition.positive (Fin.ofNat 779 477)=1627 := by decide +kernel
    exact eq.symm ▸ accepted1627
  · have eq : Disposition.positive (Fin.ofNat 779 478)=1694 := by decide +kernel
    exact eq.symm ▸ accepted1694
  · have eq : Disposition.positive (Fin.ofNat 779 479)=1695 := by decide +kernel
    exact eq.symm ▸ accepted1695

end Levine.BookPair
