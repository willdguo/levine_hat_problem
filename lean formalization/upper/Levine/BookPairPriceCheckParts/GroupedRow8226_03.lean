import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8226_02

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8226_1344 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,2)],[0,1,3,4,5,6,7],110333952⟩

theorem verified8226_1344 : state8226_1344.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1344 (by kernel_check_true)

def state8226_1345 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,5)],[0,1,3,4,5,6,7],104312832⟩

theorem verified8226_1345 : state8226_1345.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1345 (by kernel_check_true)

def state8226_1346 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,0)],[0,1,3,4,5,6,7],112515072⟩

theorem verified8226_1346 : state8226_1346.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1346 (by kernel_check_true)

def state8226_1347 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,5)],[0,1,3,4,5,6,7],112668672⟩

theorem verified8226_1347 : state8226_1347.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1347 (by kernel_check_true)

def state8226_1348 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,2)],[0,1,3,4,5,6,7],112177152⟩

theorem verified8226_1348 : state8226_1348.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1348 (by kernel_check_true)

def state8226_1349 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,6)],[0,1,3,4,5,6,7],106156032⟩

theorem verified8226_1349 : state8226_1349.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1349 (by kernel_check_true)

def state8226_1350 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,6)],[0,1,3,4,5,6,7],101363712⟩

theorem verified8226_1350 : state8226_1350.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1350 (by kernel_check_true)

def state8226_1351 : PriceSearch.SearchPosition := ⟨7,10,[(2,9,0)],[0,1,3,4,5,6,7],100196352⟩

theorem verified8226_1351 : state8226_1351.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1351 (by kernel_check_true)

def state8226_1352 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,7)],[0,1,3,4,5,6,7],108675072⟩

theorem verified8226_1352 : state8226_1352.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1352 (by kernel_check_true)

def state8226_1353 : PriceSearch.SearchPosition := ⟨7,10,[(2,2,7)],[0,1,3,4,5,6,7],103698432⟩

theorem verified8226_1353 : state8226_1353.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1353 (by kernel_check_true)

def state8226_1354 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,7)],[0,1,3,4,5,6,7],104312832⟩

theorem verified8226_1354 : state8226_1354.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1354 (by kernel_check_true)

def state8226_1355 : PriceSearch.SearchPosition := ⟨7,10,[(2,8,7)],[0,1,3,4,5,6,7],112668672⟩

theorem verified8226_1355 : state8226_1355.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1355 (by kernel_check_true)

def state8226_1356 : PriceSearch.SearchPosition := ⟨7,10,[(2,5,4)],[0,1,3,4,5,6,7],112177152⟩

theorem verified8226_1356 : state8226_1356.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1356 (by kernel_check_true)

def state8226_1357 : PriceSearch.SearchPosition := ⟨7,10,[(2,2,0)],[0,1,3,4,5,6,7],106278912⟩

theorem verified8226_1357 : state8226_1357.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1357 (by kernel_check_true)

def state8226_1358 : PriceSearch.SearchPosition := ⟨7,10,[(2,4,0)],[0,1,3,4,5,6,7],106278912⟩

theorem verified8226_1358 : state8226_1358.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1358 (by kernel_check_true)

def state8226_1359 : PriceSearch.SearchPosition := ⟨7,10,[(2,0,9)],[0,1,3,4,5,6,7],105566208⟩

theorem verified8226_1359 : state8226_1359.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1359 (by kernel_check_true)

def state8226_1360 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,0)],[0,1,3,4,5,6,7],103821312⟩

theorem verified8226_1360 : state8226_1360.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1360 (by kernel_check_true)

def state8226_1361 : PriceSearch.SearchPosition := ⟨7,10,[(2,2,6)],[0,1,3,4,5,6,7],101363712⟩

theorem verified8226_1361 : state8226_1361.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1361 (by kernel_check_true)

def state8226_1362 : PriceSearch.SearchPosition := ⟨7,10,[(2,7,6)],[0,1,3,4,5,6,7],108060672⟩

theorem verified8226_1362 : state8226_1362.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1362 (by kernel_check_true)

def state8226_1363 : PriceSearch.SearchPosition := ⟨7,11,[(2,10,6)],[0,1,3,4,5,6,7],109780992⟩

theorem verified8226_1363 : state8226_1363.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8226 ranks8226 rack8226_ok state8226_1363 (by kernel_check_true)

def state8226_1364 : PriceSearch.SearchPosition := ledger8226.rootPosition

private def saved8226_1364 : PriceSearch.Saved ledger8226 ranks8226 :=
  PriceSearch.Saved.insert state8226_1276 verified8226_1276 (
    PriceSearch.Saved.insert state8226_1277 verified8226_1277 (
    PriceSearch.Saved.insert state8226_1278 verified8226_1278 (
    PriceSearch.Saved.insert state8226_1279 verified8226_1279 (
    PriceSearch.Saved.insert state8226_1280 verified8226_1280 (
    PriceSearch.Saved.insert state8226_1281 verified8226_1281 (
    PriceSearch.Saved.insert state8226_1282 verified8226_1282 (
    PriceSearch.Saved.insert state8226_1283 verified8226_1283 (
    PriceSearch.Saved.insert state8226_1284 verified8226_1284 (
    PriceSearch.Saved.insert state8226_1285 verified8226_1285 (
    PriceSearch.Saved.insert state8226_1286 verified8226_1286 (
    PriceSearch.Saved.insert state8226_1287 verified8226_1287 (
    PriceSearch.Saved.insert state8226_1288 verified8226_1288 (
    PriceSearch.Saved.insert state8226_1289 verified8226_1289 (
    PriceSearch.Saved.insert state8226_1290 verified8226_1290 (
    PriceSearch.Saved.insert state8226_1291 verified8226_1291 (
    PriceSearch.Saved.insert state8226_1292 verified8226_1292 (
    PriceSearch.Saved.insert state8226_1293 verified8226_1293 (
    PriceSearch.Saved.insert state8226_1294 verified8226_1294 (
    PriceSearch.Saved.insert state8226_1295 verified8226_1295 (
    PriceSearch.Saved.insert state8226_1296 verified8226_1296 (
    PriceSearch.Saved.insert state8226_1297 verified8226_1297 (
    PriceSearch.Saved.insert state8226_1298 verified8226_1298 (
    PriceSearch.Saved.insert state8226_1299 verified8226_1299 (
    PriceSearch.Saved.insert state8226_1300 verified8226_1300 (
    PriceSearch.Saved.insert state8226_1301 verified8226_1301 (
    PriceSearch.Saved.insert state8226_1302 verified8226_1302 (
    PriceSearch.Saved.insert state8226_1303 verified8226_1303 (
    PriceSearch.Saved.insert state8226_1304 verified8226_1304 (
    PriceSearch.Saved.insert state8226_1305 verified8226_1305 (
    PriceSearch.Saved.insert state8226_1306 verified8226_1306 (
    PriceSearch.Saved.insert state8226_1307 verified8226_1307 (
    PriceSearch.Saved.insert state8226_1308 verified8226_1308 (
    PriceSearch.Saved.insert state8226_1309 verified8226_1309 (
    PriceSearch.Saved.insert state8226_1310 verified8226_1310 (
    PriceSearch.Saved.insert state8226_1311 verified8226_1311 (
    PriceSearch.Saved.insert state8226_1312 verified8226_1312 (
    PriceSearch.Saved.insert state8226_1313 verified8226_1313 (
    PriceSearch.Saved.insert state8226_1314 verified8226_1314 (
    PriceSearch.Saved.insert state8226_1315 verified8226_1315 (
    PriceSearch.Saved.insert state8226_1316 verified8226_1316 (
    PriceSearch.Saved.insert state8226_1317 verified8226_1317 (
    PriceSearch.Saved.insert state8226_1318 verified8226_1318 (
    PriceSearch.Saved.insert state8226_1319 verified8226_1319 (
    PriceSearch.Saved.insert state8226_1320 verified8226_1320 (
    PriceSearch.Saved.insert state8226_1321 verified8226_1321 (
    PriceSearch.Saved.insert state8226_1322 verified8226_1322 (
    PriceSearch.Saved.insert state8226_1323 verified8226_1323 (
    PriceSearch.Saved.insert state8226_1324 verified8226_1324 (
    PriceSearch.Saved.insert state8226_1325 verified8226_1325 (
    PriceSearch.Saved.insert state8226_1326 verified8226_1326 (
    PriceSearch.Saved.insert state8226_1327 verified8226_1327 (
    PriceSearch.Saved.insert state8226_1328 verified8226_1328 (
    PriceSearch.Saved.insert state8226_1329 verified8226_1329 (
    PriceSearch.Saved.insert state8226_1330 verified8226_1330 (
    PriceSearch.Saved.insert state8226_1331 verified8226_1331 (
    PriceSearch.Saved.insert state8226_1332 verified8226_1332 (
    PriceSearch.Saved.insert state8226_1333 verified8226_1333 (
    PriceSearch.Saved.insert state8226_1334 verified8226_1334 (
    PriceSearch.Saved.insert state8226_1335 verified8226_1335 (
    PriceSearch.Saved.insert state8226_1336 verified8226_1336 (
    PriceSearch.Saved.insert state8226_1337 verified8226_1337 (
    PriceSearch.Saved.insert state8226_1338 verified8226_1338 (
    PriceSearch.Saved.insert state8226_1339 verified8226_1339 (
    PriceSearch.Saved.insert state8226_1340 verified8226_1340 (
    PriceSearch.Saved.insert state8226_1341 verified8226_1341 (
    PriceSearch.Saved.insert state8226_1342 verified8226_1342 (
    PriceSearch.Saved.insert state8226_1343 verified8226_1343 (
    PriceSearch.Saved.insert state8226_1344 verified8226_1344 (
    PriceSearch.Saved.insert state8226_1345 verified8226_1345 (
    PriceSearch.Saved.insert state8226_1346 verified8226_1346 (
    PriceSearch.Saved.insert state8226_1347 verified8226_1347 (
    PriceSearch.Saved.insert state8226_1348 verified8226_1348 (
    PriceSearch.Saved.insert state8226_1349 verified8226_1349 (
    PriceSearch.Saved.insert state8226_1350 verified8226_1350 (
    PriceSearch.Saved.insert state8226_1351 verified8226_1351 (
    PriceSearch.Saved.insert state8226_1352 verified8226_1352 (
    PriceSearch.Saved.insert state8226_1353 verified8226_1353 (
    PriceSearch.Saved.insert state8226_1354 verified8226_1354 (
    PriceSearch.Saved.insert state8226_1355 verified8226_1355 (
    PriceSearch.Saved.insert state8226_1356 verified8226_1356 (
    PriceSearch.Saved.insert state8226_1357 verified8226_1357 (
    PriceSearch.Saved.insert state8226_1358 verified8226_1358 (
    PriceSearch.Saved.insert state8226_1359 verified8226_1359 (
    PriceSearch.Saved.insert state8226_1360 verified8226_1360 (
    PriceSearch.Saved.insert state8226_1361 verified8226_1361 (
    PriceSearch.Saved.insert state8226_1362 verified8226_1362 (
    PriceSearch.Saved.insert state8226_1363 verified8226_1363 (
    PriceSearch.Saved.empty ledger8226 ranks8226))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8226_1364 : state8226_1364.Tested ledger8226 ranks8226 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8226_ok saved8226_1364 state8226_1364 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
