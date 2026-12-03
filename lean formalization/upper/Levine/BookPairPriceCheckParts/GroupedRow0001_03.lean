import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0001_02

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1344 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,6)],[0,5,6,7],814743552⟩

theorem verified0001_1344 : state0001_1344.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1344 (by kernel_check_true)

def state0001_1345 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,9,2),(2,1,2),(4,1,5)],[0,5,6,7],809828352⟩

theorem verified0001_1345 : state0001_1345.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1345 (by kernel_check_true)

def state0001_1346 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,2)],[0,4,5,6,7],648609792⟩

private def saved0001_1346 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1338 verified0001_1338 (
    PriceSearch.Saved.insert state0001_1339 verified0001_1339 (
    PriceSearch.Saved.insert state0001_1340 verified0001_1340 (
    PriceSearch.Saved.insert state0001_1341 verified0001_1341 (
    PriceSearch.Saved.insert state0001_1342 verified0001_1342 (
    PriceSearch.Saved.insert state0001_1343 verified0001_1343 (
    PriceSearch.Saved.insert state0001_1344 verified0001_1344 (
    PriceSearch.Saved.insert state0001_1345 verified0001_1345 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))

theorem verified0001_1346 : state0001_1346.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1346 state0001_1346 (by kernel_check_true)

def state0001_1347 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,9,2),(2,1,10)],[0,4,5,6,7],563085312⟩

theorem verified0001_1347 : state0001_1347.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1347 (by kernel_check_true)

def state0001_1348 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,9,2),(2,10,2)],[0,4,5,6,7],547848192⟩

theorem verified0001_1348 : state0001_1348.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1348 (by kernel_check_true)

def state0001_1349 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,3)],[0,4,5,6,7],564068352⟩

theorem verified0001_1349 : state0001_1349.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1349 (by kernel_check_true)

def state0001_1350 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,4)],[0,4,5,6,7],564068352⟩

theorem verified0001_1350 : state0001_1350.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1350 (by kernel_check_true)

def state0001_1351 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,0)],[0,4,5,6,7],562102272⟩

theorem verified0001_1351 : state0001_1351.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1351 (by kernel_check_true)

def state0001_1352 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,8)],[0,4,5,6,7],558170112⟩

theorem verified0001_1352 : state0001_1352.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1352 (by kernel_check_true)

def state0001_1353 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,5)],[0,4,5,6,7],561119232⟩

theorem verified0001_1353 : state0001_1353.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1353 (by kernel_check_true)

def state0001_1354 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,6)],[0,4,5,6,7],561119232⟩

theorem verified0001_1354 : state0001_1354.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1354 (by kernel_check_true)

def state0001_1355 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,1,7)],[0,4,5,6,7],568983552⟩

theorem verified0001_1355 : state0001_1355.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1355 (by kernel_check_true)

def state0001_1356 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,4,2)],[0,4,5,6,7],543424512⟩

theorem verified0001_1356 : state0001_1356.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1356 (by kernel_check_true)

def state0001_1357 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,9,2),(2,9,2)],[0,4,5,6,7],557187072⟩

theorem verified0001_1357 : state0001_1357.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1357 (by kernel_check_true)

def state0001_1358 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,5,2),(2,1,2),(4,1,3)],[0,5,6,7],875692032⟩

theorem verified0001_1358 : state0001_1358.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1358 (by kernel_check_true)

def state0001_1359 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,5,2),(2,1,2),(4,1,10)],[0,5,6,7],813760512⟩

theorem verified0001_1359 : state0001_1359.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1359 (by kernel_check_true)

def state0001_1360 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,5,2),(2,1,2),(4,1,7)],[0,5,6,7],814743552⟩

theorem verified0001_1360 : state0001_1360.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1360 (by kernel_check_true)

def state0001_1361 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,5,2),(2,1,2),(4,1,0)],[0,5,6,7],809828352⟩

theorem verified0001_1361 : state0001_1361.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1361 (by kernel_check_true)

def state0001_1362 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,5,2),(2,1,2),(4,1,8)],[0,5,6,7],808845312⟩

theorem verified0001_1362 : state0001_1362.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1362 (by kernel_check_true)

def state0001_1363 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,5,2),(2,1,2),(4,1,9)],[0,5,6,7],808845312⟩

theorem verified0001_1363 : state0001_1363.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1363 (by kernel_check_true)

def state0001_1364 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,5,2),(2,1,2),(4,1,6)],[0,5,6,7],808845312⟩

theorem verified0001_1364 : state0001_1364.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1364 (by kernel_check_true)

def state0001_1365 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,2)],[0,4,5,6,7],644677632⟩

private def saved0001_1365 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1358 verified0001_1358 (
    PriceSearch.Saved.insert state0001_1359 verified0001_1359 (
    PriceSearch.Saved.insert state0001_1360 verified0001_1360 (
    PriceSearch.Saved.insert state0001_1361 verified0001_1361 (
    PriceSearch.Saved.insert state0001_1362 verified0001_1362 (
    PriceSearch.Saved.insert state0001_1363 verified0001_1363 (
    PriceSearch.Saved.insert state0001_1364 verified0001_1364 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1365 : state0001_1365.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1365 state0001_1365 (by kernel_check_true)

def state0001_1366 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,5,2),(2,1,10)],[0,4,5,6,7],562593792⟩

theorem verified0001_1366 : state0001_1366.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1366 (by kernel_check_true)

def state0001_1367 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,5,2),(2,10,2)],[0,4,5,6,7],542441472⟩

theorem verified0001_1367 : state0001_1367.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1367 (by kernel_check_true)

def state0001_1368 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,3)],[0,4,5,6,7],565051392⟩

theorem verified0001_1368 : state0001_1368.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1368 (by kernel_check_true)

def state0001_1369 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,4)],[0,4,5,6,7],563085312⟩

theorem verified0001_1369 : state0001_1369.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1369 (by kernel_check_true)

def state0001_1370 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,0)],[0,4,5,6,7],559153152⟩

theorem verified0001_1370 : state0001_1370.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1370 (by kernel_check_true)

def state0001_1371 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,8)],[0,4,5,6,7],561119232⟩

theorem verified0001_1371 : state0001_1371.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1371 (by kernel_check_true)

def state0001_1372 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,9)],[0,4,5,6,7],561119232⟩

theorem verified0001_1372 : state0001_1372.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1372 (by kernel_check_true)

def state0001_1373 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,6)],[0,4,5,6,7],568000512⟩

theorem verified0001_1373 : state0001_1373.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1373 (by kernel_check_true)

def state0001_1374 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,1,7)],[0,4,5,6,7],558170112⟩

theorem verified0001_1374 : state0001_1374.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1374 (by kernel_check_true)

def state0001_1375 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,5,2),(2,5,2)],[0,4,5,6,7],546373632⟩

theorem verified0001_1375 : state0001_1375.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1375 (by kernel_check_true)

def state0001_1376 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,6,2),(2,1,2),(4,1,3)],[0,5,6,7],875692032⟩

theorem verified0001_1376 : state0001_1376.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1376 (by kernel_check_true)

def state0001_1377 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,6,2),(2,1,2),(4,1,10)],[0,5,6,7],816709632⟩

theorem verified0001_1377 : state0001_1377.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1377 (by kernel_check_true)

def state0001_1378 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,6,2),(2,1,2),(4,1,8)],[0,5,6,7],815726592⟩

theorem verified0001_1378 : state0001_1378.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1378 (by kernel_check_true)

def state0001_1379 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,6,2),(2,1,2),(4,1,9)],[0,5,6,7],815726592⟩

theorem verified0001_1379 : state0001_1379.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1379 (by kernel_check_true)

def state0001_1380 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,6,2),(2,1,2),(4,1,0)],[0,5,6,7],809828352⟩

theorem verified0001_1380 : state0001_1380.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1380 (by kernel_check_true)

def state0001_1381 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,6,2),(2,1,2),(4,1,5)],[0,5,6,7],810811392⟩

theorem verified0001_1381 : state0001_1381.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1381 (by kernel_check_true)

def state0001_1382 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,6,2),(2,1,2),(4,1,7)],[0,5,6,7],806879232⟩

theorem verified0001_1382 : state0001_1382.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1382 (by kernel_check_true)

def state0001_1383 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,2)],[0,4,5,6,7],644677632⟩

private def saved0001_1383 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1376 verified0001_1376 (
    PriceSearch.Saved.insert state0001_1377 verified0001_1377 (
    PriceSearch.Saved.insert state0001_1378 verified0001_1378 (
    PriceSearch.Saved.insert state0001_1379 verified0001_1379 (
    PriceSearch.Saved.insert state0001_1380 verified0001_1380 (
    PriceSearch.Saved.insert state0001_1381 verified0001_1381 (
    PriceSearch.Saved.insert state0001_1382 verified0001_1382 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1383 : state0001_1383.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1383 state0001_1383 (by kernel_check_true)

def state0001_1384 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,6,2),(2,1,10)],[0,4,5,6,7],562593792⟩

theorem verified0001_1384 : state0001_1384.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1384 (by kernel_check_true)

def state0001_1385 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,6,2),(2,10,2)],[0,4,5,6,7],542441472⟩

theorem verified0001_1385 : state0001_1385.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1385 (by kernel_check_true)

def state0001_1386 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,3)],[0,4,5,6,7],563085312⟩

theorem verified0001_1386 : state0001_1386.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1386 (by kernel_check_true)

def state0001_1387 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,4)],[0,4,5,6,7],565051392⟩

theorem verified0001_1387 : state0001_1387.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1387 (by kernel_check_true)

def state0001_1388 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,0)],[0,4,5,6,7],559153152⟩

theorem verified0001_1388 : state0001_1388.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1388 (by kernel_check_true)

def state0001_1389 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,8)],[0,4,5,6,7],561119232⟩

theorem verified0001_1389 : state0001_1389.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1389 (by kernel_check_true)

def state0001_1390 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,9)],[0,4,5,6,7],561119232⟩

theorem verified0001_1390 : state0001_1390.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1390 (by kernel_check_true)

def state0001_1391 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,5)],[0,4,5,6,7],568000512⟩

theorem verified0001_1391 : state0001_1391.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1391 (by kernel_check_true)

def state0001_1392 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,1,7)],[0,4,5,6,7],558170112⟩

theorem verified0001_1392 : state0001_1392.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1392 (by kernel_check_true)

def state0001_1393 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,6,2),(2,4,2)],[0,4,5,6,7],539492352⟩

theorem verified0001_1393 : state0001_1393.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1393 (by kernel_check_true)

def state0001_1394 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,7,2),(2,1,2),(4,1,3)],[0,5,6,7],871759872⟩

theorem verified0001_1394 : state0001_1394.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1394 (by kernel_check_true)

def state0001_1395 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,7,2),(2,1,2),(4,1,10)],[0,5,6,7],812777472⟩

theorem verified0001_1395 : state0001_1395.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1395 (by kernel_check_true)

def state0001_1396 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,7,2),(2,1,2),(4,1,8)],[0,5,6,7],811794432⟩

theorem verified0001_1396 : state0001_1396.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1396 (by kernel_check_true)

def state0001_1397 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,7,2),(2,1,2),(4,1,9)],[0,5,6,7],811794432⟩

theorem verified0001_1397 : state0001_1397.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1397 (by kernel_check_true)

def state0001_1398 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,7,2),(2,1,2),(4,1,0)],[0,5,6,7],805896192⟩

theorem verified0001_1398 : state0001_1398.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1398 (by kernel_check_true)

def state0001_1399 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,7,2),(2,1,2),(4,1,5)],[0,5,6,7],810811392⟩

theorem verified0001_1399 : state0001_1399.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1399 (by kernel_check_true)

def state0001_1400 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,2)],[0,4,5,6,7],640745472⟩

private def saved0001_1400 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1394 verified0001_1394 (
    PriceSearch.Saved.insert state0001_1395 verified0001_1395 (
    PriceSearch.Saved.insert state0001_1396 verified0001_1396 (
    PriceSearch.Saved.insert state0001_1397 verified0001_1397 (
    PriceSearch.Saved.insert state0001_1398 verified0001_1398 (
    PriceSearch.Saved.insert state0001_1399 verified0001_1399 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))

theorem verified0001_1400 : state0001_1400.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1400 state0001_1400 (by kernel_check_true)

def state0001_1401 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,7,2),(2,1,10)],[0,4,5,6,7],561610752⟩

theorem verified0001_1401 : state0001_1401.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1401 (by kernel_check_true)

def state0001_1402 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,7,2),(2,10,2)],[0,4,5,6,7],542441472⟩

theorem verified0001_1402 : state0001_1402.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1402 (by kernel_check_true)

def state0001_1403 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,3)],[0,4,5,6,7],561119232⟩

theorem verified0001_1403 : state0001_1403.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1403 (by kernel_check_true)

def state0001_1404 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,4)],[0,4,5,6,7],561119232⟩

theorem verified0001_1404 : state0001_1404.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1404 (by kernel_check_true)

def state0001_1405 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,0)],[0,4,5,6,7],555220992⟩

theorem verified0001_1405 : state0001_1405.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1405 (by kernel_check_true)

def state0001_1406 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,8)],[0,4,5,6,7],567017472⟩

theorem verified0001_1406 : state0001_1406.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1406 (by kernel_check_true)

def state0001_1407 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,9)],[0,4,5,6,7],567017472⟩

theorem verified0001_1407 : state0001_1407.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1407 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1408 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,5)],[0,4,5,6,7],556204032⟩

theorem verified0001_1408 : state0001_1408.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1408 (by kernel_check_true)

def state0001_1409 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,1,6)],[0,4,5,6,7],556204032⟩

theorem verified0001_1409 : state0001_1409.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1409 (by kernel_check_true)

def state0001_1410 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,7,2),(2,7,2)],[0,4,5,6,7],546373632⟩

theorem verified0001_1410 : state0001_1410.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1410 (by kernel_check_true)

def state0001_1411 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,1,2),(2,1,2),(4,1,3)],[0,5,6,7],872742912⟩

theorem verified0001_1411 : state0001_1411.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1411 (by kernel_check_true)

def state0001_1412 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,1),(1,1,2),(2,1,2),(4,1,10)],[0,5,6,7],815235072⟩

theorem verified0001_1412 : state0001_1412.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1412 (by kernel_check_true)

def state0001_1413 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,1,2),(2,1,2),(4,1,8)],[0,5,6,7],812777472⟩

theorem verified0001_1413 : state0001_1413.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1413 (by kernel_check_true)

def state0001_1414 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,1,2),(2,1,2),(4,1,9)],[0,5,6,7],812777472⟩

theorem verified0001_1414 : state0001_1414.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1414 (by kernel_check_true)

def state0001_1415 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,1,2),(2,1,2),(4,1,0)],[0,5,6,7],806879232⟩

theorem verified0001_1415 : state0001_1415.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1415 (by kernel_check_true)

def state0001_1416 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,1,2),(2,1,2),(4,1,5)],[0,5,6,7],809828352⟩

theorem verified0001_1416 : state0001_1416.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1416 (by kernel_check_true)

def state0001_1417 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,1),(1,1,2),(2,1,2),(4,1,7)],[0,5,6,7],809828352⟩

theorem verified0001_1417 : state0001_1417.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1417 (by kernel_check_true)

def state0001_1418 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,2)],[0,4,5,6,7],641728512⟩

private def saved0001_1418 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1411 verified0001_1411 (
    PriceSearch.Saved.insert state0001_1412 verified0001_1412 (
    PriceSearch.Saved.insert state0001_1413 verified0001_1413 (
    PriceSearch.Saved.insert state0001_1414 verified0001_1414 (
    PriceSearch.Saved.insert state0001_1415 verified0001_1415 (
    PriceSearch.Saved.insert state0001_1416 verified0001_1416 (
    PriceSearch.Saved.insert state0001_1417 verified0001_1417 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1418 : state0001_1418.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1418 state0001_1418 (by kernel_check_true)

def state0001_1419 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,1,2),(2,1,10)],[0,4,5,6,7],581763072⟩

theorem verified0001_1419 : state0001_1419.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1419 (by kernel_check_true)

def state0001_1420 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,3)],[0,4,5,6,7],582746112⟩

theorem verified0001_1420 : state0001_1420.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1420 (by kernel_check_true)

def state0001_1421 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,4)],[0,4,5,6,7],582746112⟩

theorem verified0001_1421 : state0001_1421.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1421 (by kernel_check_true)

def state0001_1422 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,8)],[0,4,5,6,7],578813952⟩

theorem verified0001_1422 : state0001_1422.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1422 (by kernel_check_true)

def state0001_1423 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,9)],[0,4,5,6,7],578813952⟩

theorem verified0001_1423 : state0001_1423.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1423 (by kernel_check_true)

def state0001_1424 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,1),(1,1,2),(2,1,5)],[0,4,5,6,7],575864832⟩

theorem verified0001_1424 : state0001_1424.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1424 (by kernel_check_true)

def state0001_1425 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,1),(1,1,10),(2,1,2)],[0,4,5,6,7],581763072⟩

theorem verified0001_1425 : state0001_1425.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1425 (by kernel_check_true)

def state0001_1426 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,4)],[0,2,4,5,6,7],469696512⟩

private def saved0001_1426 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0803 verified0001_0803 (
    PriceSearch.Saved.insert state0001_0804 verified0001_0804 (
    PriceSearch.Saved.insert state0001_0805 verified0001_0805 (
    PriceSearch.Saved.insert state0001_0806 verified0001_0806 (
    PriceSearch.Saved.insert state0001_0807 verified0001_0807 (
    PriceSearch.Saved.insert state0001_0808 verified0001_0808 (
    PriceSearch.Saved.insert state0001_0809 verified0001_0809 (
    PriceSearch.Saved.insert state0001_0810 verified0001_0810 (
    PriceSearch.Saved.insert state0001_0811 verified0001_0811 (
    PriceSearch.Saved.insert state0001_0812 verified0001_0812 (
    PriceSearch.Saved.insert state0001_0813 verified0001_0813 (
    PriceSearch.Saved.insert state0001_0814 verified0001_0814 (
    PriceSearch.Saved.insert state0001_0815 verified0001_0815 (
    PriceSearch.Saved.insert state0001_0816 verified0001_0816 (
    PriceSearch.Saved.insert state0001_0817 verified0001_0817 (
    PriceSearch.Saved.insert state0001_0818 verified0001_0818 (
    PriceSearch.Saved.insert state0001_0819 verified0001_0819 (
    PriceSearch.Saved.insert state0001_0820 verified0001_0820 (
    PriceSearch.Saved.insert state0001_0821 verified0001_0821 (
    PriceSearch.Saved.insert state0001_0822 verified0001_0822 (
    PriceSearch.Saved.insert state0001_0823 verified0001_0823 (
    PriceSearch.Saved.insert state0001_0824 verified0001_0824 (
    PriceSearch.Saved.insert state0001_0825 verified0001_0825 (
    PriceSearch.Saved.insert state0001_0826 verified0001_0826 (
    PriceSearch.Saved.insert state0001_0827 verified0001_0827 (
    PriceSearch.Saved.insert state0001_0828 verified0001_0828 (
    PriceSearch.Saved.insert state0001_0829 verified0001_0829 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))

theorem verified0001_1426 : state0001_1426.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1426 state0001_1426 (by kernel_check_true)

def state0001_1427 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,5)],[0,2,4,5,6,7],462815232⟩

private def saved0001_1427 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1109 verified0001_1109 (
    PriceSearch.Saved.insert state0001_1110 verified0001_1110 (
    PriceSearch.Saved.insert state0001_1111 verified0001_1111 (
    PriceSearch.Saved.insert state0001_1112 verified0001_1112 (
    PriceSearch.Saved.insert state0001_1113 verified0001_1113 (
    PriceSearch.Saved.insert state0001_1114 verified0001_1114 (
    PriceSearch.Saved.insert state0001_1115 verified0001_1115 (
    PriceSearch.Saved.insert state0001_1116 verified0001_1116 (
    PriceSearch.Saved.insert state0001_1117 verified0001_1117 (
    PriceSearch.Saved.insert state0001_1118 verified0001_1118 (
    PriceSearch.Saved.insert state0001_1119 verified0001_1119 (
    PriceSearch.Saved.insert state0001_1120 verified0001_1120 (
    PriceSearch.Saved.insert state0001_1121 verified0001_1121 (
    PriceSearch.Saved.insert state0001_1122 verified0001_1122 (
    PriceSearch.Saved.insert state0001_1123 verified0001_1123 (
    PriceSearch.Saved.insert state0001_1124 verified0001_1124 (
    PriceSearch.Saved.insert state0001_1125 verified0001_1125 (
    PriceSearch.Saved.insert state0001_1126 verified0001_1126 (
    PriceSearch.Saved.insert state0001_1127 verified0001_1127 (
    PriceSearch.Saved.insert state0001_1128 verified0001_1128 (
    PriceSearch.Saved.insert state0001_1129 verified0001_1129 (
    PriceSearch.Saved.insert state0001_1130 verified0001_1130 (
    PriceSearch.Saved.insert state0001_1131 verified0001_1131 (
    PriceSearch.Saved.insert state0001_1132 verified0001_1132 (
    PriceSearch.Saved.insert state0001_1133 verified0001_1133 (
    PriceSearch.Saved.insert state0001_1134 verified0001_1134 (
    PriceSearch.Saved.insert state0001_1135 verified0001_1135 (
    PriceSearch.Saved.insert state0001_1136 verified0001_1136 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))

theorem verified0001_1427 : state0001_1427.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1427 state0001_1427 (by kernel_check_true)

def state0001_1428 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,7)],[0,2,4,5,6,7],460849152⟩

private def saved0001_1428 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1222 verified0001_1222 (
    PriceSearch.Saved.insert state0001_1223 verified0001_1223 (
    PriceSearch.Saved.insert state0001_1224 verified0001_1224 (
    PriceSearch.Saved.insert state0001_1225 verified0001_1225 (
    PriceSearch.Saved.insert state0001_1226 verified0001_1226 (
    PriceSearch.Saved.insert state0001_1227 verified0001_1227 (
    PriceSearch.Saved.insert state0001_1228 verified0001_1228 (
    PriceSearch.Saved.insert state0001_1229 verified0001_1229 (
    PriceSearch.Saved.insert state0001_1230 verified0001_1230 (
    PriceSearch.Saved.insert state0001_1231 verified0001_1231 (
    PriceSearch.Saved.insert state0001_1232 verified0001_1232 (
    PriceSearch.Saved.insert state0001_1233 verified0001_1233 (
    PriceSearch.Saved.insert state0001_1234 verified0001_1234 (
    PriceSearch.Saved.insert state0001_1235 verified0001_1235 (
    PriceSearch.Saved.insert state0001_1236 verified0001_1236 (
    PriceSearch.Saved.insert state0001_1237 verified0001_1237 (
    PriceSearch.Saved.insert state0001_1238 verified0001_1238 (
    PriceSearch.Saved.insert state0001_1239 verified0001_1239 (
    PriceSearch.Saved.insert state0001_1240 verified0001_1240 (
    PriceSearch.Saved.insert state0001_1241 verified0001_1241 (
    PriceSearch.Saved.insert state0001_1242 verified0001_1242 (
    PriceSearch.Saved.insert state0001_1243 verified0001_1243 (
    PriceSearch.Saved.insert state0001_1244 verified0001_1244 (
    PriceSearch.Saved.insert state0001_1245 verified0001_1245 (
    PriceSearch.Saved.insert state0001_1246 verified0001_1246 (
    PriceSearch.Saved.insert state0001_1247 verified0001_1247 (
    PriceSearch.Saved.insert state0001_1248 verified0001_1248 (
    PriceSearch.Saved.insert state0001_1249 verified0001_1249 (
    PriceSearch.Saved.insert state0001_1250 verified0001_1250 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))

theorem verified0001_1428 : state0001_1428.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1428 state0001_1428 (by kernel_check_true)

def state0001_1429 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,1)],[0,2,4,5,6,7],452984832⟩

private def saved0001_1429 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0935 verified0001_0935 (
    PriceSearch.Saved.insert state0001_0936 verified0001_0936 (
    PriceSearch.Saved.insert state0001_0937 verified0001_0937 (
    PriceSearch.Saved.insert state0001_0938 verified0001_0938 (
    PriceSearch.Saved.insert state0001_0939 verified0001_0939 (
    PriceSearch.Saved.insert state0001_0940 verified0001_0940 (
    PriceSearch.Saved.insert state0001_0941 verified0001_0941 (
    PriceSearch.Saved.insert state0001_0942 verified0001_0942 (
    PriceSearch.Saved.insert state0001_0943 verified0001_0943 (
    PriceSearch.Saved.insert state0001_0944 verified0001_0944 (
    PriceSearch.Saved.insert state0001_0945 verified0001_0945 (
    PriceSearch.Saved.insert state0001_0946 verified0001_0946 (
    PriceSearch.Saved.insert state0001_0947 verified0001_0947 (
    PriceSearch.Saved.insert state0001_0948 verified0001_0948 (
    PriceSearch.Saved.insert state0001_0949 verified0001_0949 (
    PriceSearch.Saved.insert state0001_0950 verified0001_0950 (
    PriceSearch.Saved.insert state0001_0951 verified0001_0951 (
    PriceSearch.Saved.insert state0001_0952 verified0001_0952 (
    PriceSearch.Saved.insert state0001_0953 verified0001_0953 (
    PriceSearch.Saved.insert state0001_0954 verified0001_0954 (
    PriceSearch.Saved.insert state0001_0955 verified0001_0955 (
    PriceSearch.Saved.insert state0001_0956 verified0001_0956 (
    PriceSearch.Saved.insert state0001_0957 verified0001_0957 (
    PriceSearch.Saved.insert state0001_0958 verified0001_0958 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))

theorem verified0001_1429 : state0001_1429.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1429 state0001_1429 (by kernel_check_true)

def state0001_1430 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,2)],[0,2,4,5,6,7],396951552⟩

private def saved0001_1430 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1418 verified0001_1418 (
    PriceSearch.Saved.insert state0001_1419 verified0001_1419 (
    PriceSearch.Saved.insert state0001_1420 verified0001_1420 (
    PriceSearch.Saved.insert state0001_1421 verified0001_1421 (
    PriceSearch.Saved.insert state0001_1422 verified0001_1422 (
    PriceSearch.Saved.insert state0001_1423 verified0001_1423 (
    PriceSearch.Saved.insert state0001_1424 verified0001_1424 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1430 : state0001_1430.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1430 state0001_1430 (by kernel_check_true)

def state0001_1431 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,2)],[0,2,4,5,6,7],407764992⟩

private def saved0001_1431 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1383 verified0001_1383 (
    PriceSearch.Saved.insert state0001_1384 verified0001_1384 (
    PriceSearch.Saved.insert state0001_1385 verified0001_1385 (
    PriceSearch.Saved.insert state0001_1386 verified0001_1386 (
    PriceSearch.Saved.insert state0001_1387 verified0001_1387 (
    PriceSearch.Saved.insert state0001_1388 verified0001_1388 (
    PriceSearch.Saved.insert state0001_1389 verified0001_1389 (
    PriceSearch.Saved.insert state0001_1390 verified0001_1390 (
    PriceSearch.Saved.insert state0001_1391 verified0001_1391 (
    PriceSearch.Saved.insert state0001_1392 verified0001_1392 (
    PriceSearch.Saved.insert state0001_1393 verified0001_1393 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_1431 : state0001_1431.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1431 state0001_1431 (by kernel_check_true)

def state0001_1432 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,3)],[0,2,4,5,6,7],469696512⟩

private def saved0001_1432 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0749 verified0001_0749 (
    PriceSearch.Saved.insert state0001_0750 verified0001_0750 (
    PriceSearch.Saved.insert state0001_0751 verified0001_0751 (
    PriceSearch.Saved.insert state0001_0752 verified0001_0752 (
    PriceSearch.Saved.insert state0001_0753 verified0001_0753 (
    PriceSearch.Saved.insert state0001_0754 verified0001_0754 (
    PriceSearch.Saved.insert state0001_0755 verified0001_0755 (
    PriceSearch.Saved.insert state0001_0756 verified0001_0756 (
    PriceSearch.Saved.insert state0001_0757 verified0001_0757 (
    PriceSearch.Saved.insert state0001_0758 verified0001_0758 (
    PriceSearch.Saved.insert state0001_0759 verified0001_0759 (
    PriceSearch.Saved.insert state0001_0760 verified0001_0760 (
    PriceSearch.Saved.insert state0001_0761 verified0001_0761 (
    PriceSearch.Saved.insert state0001_0762 verified0001_0762 (
    PriceSearch.Saved.insert state0001_0763 verified0001_0763 (
    PriceSearch.Saved.insert state0001_0764 verified0001_0764 (
    PriceSearch.Saved.insert state0001_0765 verified0001_0765 (
    PriceSearch.Saved.insert state0001_0766 verified0001_0766 (
    PriceSearch.Saved.insert state0001_0767 verified0001_0767 (
    PriceSearch.Saved.insert state0001_0768 verified0001_0768 (
    PriceSearch.Saved.insert state0001_0769 verified0001_0769 (
    PriceSearch.Saved.insert state0001_0770 verified0001_0770 (
    PriceSearch.Saved.insert state0001_0771 verified0001_0771 (
    PriceSearch.Saved.insert state0001_0772 verified0001_0772 (
    PriceSearch.Saved.insert state0001_0773 verified0001_0773 (
    PriceSearch.Saved.insert state0001_0774 verified0001_0774 (
    PriceSearch.Saved.insert state0001_0775 verified0001_0775 (
    PriceSearch.Saved.insert state0001_0776 verified0001_0776 (
    PriceSearch.Saved.insert state0001_0777 verified0001_0777 (
    PriceSearch.Saved.insert state0001_0778 verified0001_0778 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))

theorem verified0001_1432 : state0001_1432.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1432 state0001_1432 (by kernel_check_true)

def state0001_1433 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,2)],[0,2,4,5,6,7],407764992⟩

private def saved0001_1433 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1365 verified0001_1365 (
    PriceSearch.Saved.insert state0001_1366 verified0001_1366 (
    PriceSearch.Saved.insert state0001_1367 verified0001_1367 (
    PriceSearch.Saved.insert state0001_1368 verified0001_1368 (
    PriceSearch.Saved.insert state0001_1369 verified0001_1369 (
    PriceSearch.Saved.insert state0001_1370 verified0001_1370 (
    PriceSearch.Saved.insert state0001_1371 verified0001_1371 (
    PriceSearch.Saved.insert state0001_1372 verified0001_1372 (
    PriceSearch.Saved.insert state0001_1373 verified0001_1373 (
    PriceSearch.Saved.insert state0001_1374 verified0001_1374 (
    PriceSearch.Saved.insert state0001_1375 verified0001_1375 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_1433 : state0001_1433.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1433 state0001_1433 (by kernel_check_true)

def state0001_1434 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,8)],[0,2,4,5,6,7],466747392⟩

private def saved0001_1434 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0992 verified0001_0992 (
    PriceSearch.Saved.insert state0001_0993 verified0001_0993 (
    PriceSearch.Saved.insert state0001_0994 verified0001_0994 (
    PriceSearch.Saved.insert state0001_0995 verified0001_0995 (
    PriceSearch.Saved.insert state0001_0996 verified0001_0996 (
    PriceSearch.Saved.insert state0001_0997 verified0001_0997 (
    PriceSearch.Saved.insert state0001_0998 verified0001_0998 (
    PriceSearch.Saved.insert state0001_0999 verified0001_0999 (
    PriceSearch.Saved.insert state0001_1000 verified0001_1000 (
    PriceSearch.Saved.insert state0001_1001 verified0001_1001 (
    PriceSearch.Saved.insert state0001_1002 verified0001_1002 (
    PriceSearch.Saved.insert state0001_1003 verified0001_1003 (
    PriceSearch.Saved.insert state0001_1004 verified0001_1004 (
    PriceSearch.Saved.insert state0001_1005 verified0001_1005 (
    PriceSearch.Saved.insert state0001_1006 verified0001_1006 (
    PriceSearch.Saved.insert state0001_1007 verified0001_1007 (
    PriceSearch.Saved.insert state0001_1008 verified0001_1008 (
    PriceSearch.Saved.insert state0001_1009 verified0001_1009 (
    PriceSearch.Saved.insert state0001_1010 verified0001_1010 (
    PriceSearch.Saved.insert state0001_1011 verified0001_1011 (
    PriceSearch.Saved.insert state0001_1012 verified0001_1012 (
    PriceSearch.Saved.insert state0001_1013 verified0001_1013 (
    PriceSearch.Saved.insert state0001_1014 verified0001_1014 (
    PriceSearch.Saved.insert state0001_1015 verified0001_1015 (
    PriceSearch.Saved.insert state0001_1016 verified0001_1016 (
    PriceSearch.Saved.insert state0001_1017 verified0001_1017 (
    PriceSearch.Saved.insert state0001_1018 verified0001_1018 (
    PriceSearch.Saved.insert state0001_1019 verified0001_1019 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))

theorem verified0001_1434 : state0001_1434.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1434 state0001_1434 (by kernel_check_true)

def state0001_1435 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,9)],[0,2,4,5,6,7],466747392⟩

private def saved0001_1435 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1053 verified0001_1053 (
    PriceSearch.Saved.insert state0001_1054 verified0001_1054 (
    PriceSearch.Saved.insert state0001_1055 verified0001_1055 (
    PriceSearch.Saved.insert state0001_1056 verified0001_1056 (
    PriceSearch.Saved.insert state0001_1057 verified0001_1057 (
    PriceSearch.Saved.insert state0001_1058 verified0001_1058 (
    PriceSearch.Saved.insert state0001_1059 verified0001_1059 (
    PriceSearch.Saved.insert state0001_1060 verified0001_1060 (
    PriceSearch.Saved.insert state0001_1061 verified0001_1061 (
    PriceSearch.Saved.insert state0001_1062 verified0001_1062 (
    PriceSearch.Saved.insert state0001_1063 verified0001_1063 (
    PriceSearch.Saved.insert state0001_1064 verified0001_1064 (
    PriceSearch.Saved.insert state0001_1065 verified0001_1065 (
    PriceSearch.Saved.insert state0001_1066 verified0001_1066 (
    PriceSearch.Saved.insert state0001_1067 verified0001_1067 (
    PriceSearch.Saved.insert state0001_1068 verified0001_1068 (
    PriceSearch.Saved.insert state0001_1069 verified0001_1069 (
    PriceSearch.Saved.insert state0001_1070 verified0001_1070 (
    PriceSearch.Saved.insert state0001_1071 verified0001_1071 (
    PriceSearch.Saved.insert state0001_1072 verified0001_1072 (
    PriceSearch.Saved.insert state0001_1073 verified0001_1073 (
    PriceSearch.Saved.insert state0001_1074 verified0001_1074 (
    PriceSearch.Saved.insert state0001_1075 verified0001_1075 (
    PriceSearch.Saved.insert state0001_1076 verified0001_1076 (
    PriceSearch.Saved.insert state0001_1077 verified0001_1077 (
    PriceSearch.Saved.insert state0001_1078 verified0001_1078 (
    PriceSearch.Saved.insert state0001_1079 verified0001_1079 (
    PriceSearch.Saved.insert state0001_1080 verified0001_1080 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))

theorem verified0001_1435 : state0001_1435.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1435 state0001_1435 (by kernel_check_true)

def state0001_1436 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,2)],[0,2,4,5,6,7],410714112⟩

private def saved0001_1436 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1326 verified0001_1326 (
    PriceSearch.Saved.insert state0001_1327 verified0001_1327 (
    PriceSearch.Saved.insert state0001_1328 verified0001_1328 (
    PriceSearch.Saved.insert state0001_1329 verified0001_1329 (
    PriceSearch.Saved.insert state0001_1330 verified0001_1330 (
    PriceSearch.Saved.insert state0001_1331 verified0001_1331 (
    PriceSearch.Saved.insert state0001_1332 verified0001_1332 (
    PriceSearch.Saved.insert state0001_1333 verified0001_1333 (
    PriceSearch.Saved.insert state0001_1334 verified0001_1334 (
    PriceSearch.Saved.insert state0001_1335 verified0001_1335 (
    PriceSearch.Saved.insert state0001_1336 verified0001_1336 (
    PriceSearch.Saved.insert state0001_1337 verified0001_1337 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_1436 : state0001_1436.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1436 state0001_1436 (by kernel_check_true)

def state0001_1437 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,2)],[0,2,4,5,6,7],410714112⟩

private def saved0001_1437 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1346 verified0001_1346 (
    PriceSearch.Saved.insert state0001_1347 verified0001_1347 (
    PriceSearch.Saved.insert state0001_1348 verified0001_1348 (
    PriceSearch.Saved.insert state0001_1349 verified0001_1349 (
    PriceSearch.Saved.insert state0001_1350 verified0001_1350 (
    PriceSearch.Saved.insert state0001_1351 verified0001_1351 (
    PriceSearch.Saved.insert state0001_1352 verified0001_1352 (
    PriceSearch.Saved.insert state0001_1353 verified0001_1353 (
    PriceSearch.Saved.insert state0001_1354 verified0001_1354 (
    PriceSearch.Saved.insert state0001_1355 verified0001_1355 (
    PriceSearch.Saved.insert state0001_1356 verified0001_1356 (
    PriceSearch.Saved.insert state0001_1357 verified0001_1357 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_1437 : state0001_1437.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1437 state0001_1437 (by kernel_check_true)

def state0001_1438 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,2)],[0,2,4,5,6,7],410714112⟩

private def saved0001_1438 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1306 verified0001_1306 (
    PriceSearch.Saved.insert state0001_1307 verified0001_1307 (
    PriceSearch.Saved.insert state0001_1308 verified0001_1308 (
    PriceSearch.Saved.insert state0001_1309 verified0001_1309 (
    PriceSearch.Saved.insert state0001_1310 verified0001_1310 (
    PriceSearch.Saved.insert state0001_1311 verified0001_1311 (
    PriceSearch.Saved.insert state0001_1312 verified0001_1312 (
    PriceSearch.Saved.insert state0001_1313 verified0001_1313 (
    PriceSearch.Saved.insert state0001_1314 verified0001_1314 (
    PriceSearch.Saved.insert state0001_1315 verified0001_1315 (
    PriceSearch.Saved.insert state0001_1316 verified0001_1316 (
    PriceSearch.Saved.insert state0001_1317 verified0001_1317 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_1438 : state0001_1438.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1438 state0001_1438 (by kernel_check_true)

def state0001_1439 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,6)],[0,2,4,5,6,7],462815232⟩

private def saved0001_1439 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1166 verified0001_1166 (
    PriceSearch.Saved.insert state0001_1167 verified0001_1167 (
    PriceSearch.Saved.insert state0001_1168 verified0001_1168 (
    PriceSearch.Saved.insert state0001_1169 verified0001_1169 (
    PriceSearch.Saved.insert state0001_1170 verified0001_1170 (
    PriceSearch.Saved.insert state0001_1171 verified0001_1171 (
    PriceSearch.Saved.insert state0001_1172 verified0001_1172 (
    PriceSearch.Saved.insert state0001_1173 verified0001_1173 (
    PriceSearch.Saved.insert state0001_1174 verified0001_1174 (
    PriceSearch.Saved.insert state0001_1175 verified0001_1175 (
    PriceSearch.Saved.insert state0001_1176 verified0001_1176 (
    PriceSearch.Saved.insert state0001_1177 verified0001_1177 (
    PriceSearch.Saved.insert state0001_1178 verified0001_1178 (
    PriceSearch.Saved.insert state0001_1179 verified0001_1179 (
    PriceSearch.Saved.insert state0001_1180 verified0001_1180 (
    PriceSearch.Saved.insert state0001_1181 verified0001_1181 (
    PriceSearch.Saved.insert state0001_1182 verified0001_1182 (
    PriceSearch.Saved.insert state0001_1183 verified0001_1183 (
    PriceSearch.Saved.insert state0001_1184 verified0001_1184 (
    PriceSearch.Saved.insert state0001_1185 verified0001_1185 (
    PriceSearch.Saved.insert state0001_1186 verified0001_1186 (
    PriceSearch.Saved.insert state0001_1187 verified0001_1187 (
    PriceSearch.Saved.insert state0001_1188 verified0001_1188 (
    PriceSearch.Saved.insert state0001_1189 verified0001_1189 (
    PriceSearch.Saved.insert state0001_1190 verified0001_1190 (
    PriceSearch.Saved.insert state0001_1191 verified0001_1191 (
    PriceSearch.Saved.insert state0001_1192 verified0001_1192 (
    PriceSearch.Saved.insert state0001_1193 verified0001_1193 (
    PriceSearch.Saved.insert state0001_1194 verified0001_1194 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))))))))))))))))))))

theorem verified0001_1439 : state0001_1439.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1439 state0001_1439 (by kernel_check_true)

def state0001_1440 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,2)],[0,2,4,5,6,7],415137792⟩

private def saved0001_1440 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1262 verified0001_1262 (
    PriceSearch.Saved.insert state0001_1263 verified0001_1263 (
    PriceSearch.Saved.insert state0001_1264 verified0001_1264 (
    PriceSearch.Saved.insert state0001_1265 verified0001_1265 (
    PriceSearch.Saved.insert state0001_1266 verified0001_1266 (
    PriceSearch.Saved.insert state0001_1267 verified0001_1267 (
    PriceSearch.Saved.insert state0001_1268 verified0001_1268 (
    PriceSearch.Saved.insert state0001_1269 verified0001_1269 (
    PriceSearch.Saved.insert state0001_1270 verified0001_1270 (
    PriceSearch.Saved.insert state0001_1271 verified0001_1271 (
    PriceSearch.Saved.insert state0001_1272 verified0001_1272 (
    PriceSearch.Saved.insert state0001_1273 verified0001_1273 (
    PriceSearch.Saved.insert state0001_1274 verified0001_1274 (
    PriceSearch.Saved.insert state0001_1275 verified0001_1275 (
    PriceSearch.Saved.insert state0001_1276 verified0001_1276 (
    PriceSearch.Saved.insert state0001_1277 verified0001_1277 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))

theorem verified0001_1440 : state0001_1440.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1440 state0001_1440 (by kernel_check_true)

def state0001_1441 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,1)],[0,2,4,5,6,7],364511232⟩

theorem verified0001_1441 : state0001_1441.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1441 (by kernel_check_true)

def state0001_1442 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,0,10)],[0,2,4,5,6,7],469696512⟩

private def saved0001_1442 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0888 verified0001_0888 (
    PriceSearch.Saved.insert state0001_0889 verified0001_0889 (
    PriceSearch.Saved.insert state0001_0890 verified0001_0890 (
    PriceSearch.Saved.insert state0001_0891 verified0001_0891 (
    PriceSearch.Saved.insert state0001_0892 verified0001_0892 (
    PriceSearch.Saved.insert state0001_0893 verified0001_0893 (
    PriceSearch.Saved.insert state0001_0894 verified0001_0894 (
    PriceSearch.Saved.insert state0001_0895 verified0001_0895 (
    PriceSearch.Saved.insert state0001_0896 verified0001_0896 (
    PriceSearch.Saved.insert state0001_0897 verified0001_0897 (
    PriceSearch.Saved.insert state0001_0898 verified0001_0898 (
    PriceSearch.Saved.insert state0001_0899 verified0001_0899 (
    PriceSearch.Saved.insert state0001_0900 verified0001_0900 (
    PriceSearch.Saved.insert state0001_0901 verified0001_0901 (
    PriceSearch.Saved.insert state0001_0902 verified0001_0902 (
    PriceSearch.Saved.insert state0001_0903 verified0001_0903 (
    PriceSearch.Saved.insert state0001_0904 verified0001_0904 (
    PriceSearch.Saved.insert state0001_0905 verified0001_0905 (
    PriceSearch.Saved.insert state0001_0906 verified0001_0906 (
    PriceSearch.Saved.insert state0001_0907 verified0001_0907 (
    PriceSearch.Saved.insert state0001_0908 verified0001_0908 (
    PriceSearch.Saved.insert state0001_0909 verified0001_0909 (
    PriceSearch.Saved.insert state0001_0910 verified0001_0910 (
    PriceSearch.Saved.insert state0001_0911 verified0001_0911 (
    PriceSearch.Saved.insert state0001_0912 verified0001_0912 (
    PriceSearch.Saved.insert state0001_0913 verified0001_0913 (
    PriceSearch.Saved.insert state0001_0914 verified0001_0914 (
    PriceSearch.Saved.insert state0001_0915 verified0001_0915 (
    PriceSearch.Saved.insert state0001_0916 verified0001_0916 (
    PriceSearch.Saved.insert state0001_0917 verified0001_0917 (
    PriceSearch.Saved.insert state0001_0918 verified0001_0918 (
    PriceSearch.Saved.insert state0001_0919 verified0001_0919 (
    PriceSearch.Saved.insert state0001_0920 verified0001_0920 (
    PriceSearch.Saved.insert state0001_0921 verified0001_0921 (
    PriceSearch.Saved.insert state0001_0922 verified0001_0922 (
    PriceSearch.Saved.insert state0001_0923 verified0001_0923 (
    PriceSearch.Saved.insert state0001_0924 verified0001_0924 (
    PriceSearch.Saved.insert state0001_0925 verified0001_0925 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))))))

theorem verified0001_1442 : state0001_1442.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1442 state0001_1442 (by kernel_check_true)

def state0001_1443 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,2)],[0,2,4,5,6,7],403832832⟩

private def saved0001_1443 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1400 verified0001_1400 (
    PriceSearch.Saved.insert state0001_1401 verified0001_1401 (
    PriceSearch.Saved.insert state0001_1402 verified0001_1402 (
    PriceSearch.Saved.insert state0001_1403 verified0001_1403 (
    PriceSearch.Saved.insert state0001_1404 verified0001_1404 (
    PriceSearch.Saved.insert state0001_1405 verified0001_1405 (
    PriceSearch.Saved.insert state0001_1406 verified0001_1406 (
    PriceSearch.Saved.insert state0001_1407 verified0001_1407 (
    PriceSearch.Saved.insert state0001_1408 verified0001_1408 (
    PriceSearch.Saved.insert state0001_1409 verified0001_1409 (
    PriceSearch.Saved.insert state0001_1410 verified0001_1410 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_1443 : state0001_1443.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1443 state0001_1443 (by kernel_check_true)

def state0001_1444 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,2)],[0,2,4,5,6,7],410714112⟩

private def saved0001_1444 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1286 verified0001_1286 (
    PriceSearch.Saved.insert state0001_1287 verified0001_1287 (
    PriceSearch.Saved.insert state0001_1288 verified0001_1288 (
    PriceSearch.Saved.insert state0001_1289 verified0001_1289 (
    PriceSearch.Saved.insert state0001_1290 verified0001_1290 (
    PriceSearch.Saved.insert state0001_1291 verified0001_1291 (
    PriceSearch.Saved.insert state0001_1292 verified0001_1292 (
    PriceSearch.Saved.insert state0001_1293 verified0001_1293 (
    PriceSearch.Saved.insert state0001_1294 verified0001_1294 (
    PriceSearch.Saved.insert state0001_1295 verified0001_1295 (
    PriceSearch.Saved.insert state0001_1296 verified0001_1296 (
    PriceSearch.Saved.insert state0001_1297 verified0001_1297 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_1444 : state0001_1444.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1444 state0001_1444 (by kernel_check_true)

def state0001_1445 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,0,2)],[0,2,4,5,6,7],522780672⟩

private def saved0001_1445 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_0627 verified0001_0627 (
    PriceSearch.Saved.insert state0001_0628 verified0001_0628 (
    PriceSearch.Saved.insert state0001_0629 verified0001_0629 (
    PriceSearch.Saved.insert state0001_0630 verified0001_0630 (
    PriceSearch.Saved.insert state0001_0631 verified0001_0631 (
    PriceSearch.Saved.insert state0001_0632 verified0001_0632 (
    PriceSearch.Saved.insert state0001_0633 verified0001_0633 (
    PriceSearch.Saved.insert state0001_0634 verified0001_0634 (
    PriceSearch.Saved.insert state0001_0635 verified0001_0635 (
    PriceSearch.Saved.insert state0001_0636 verified0001_0636 (
    PriceSearch.Saved.insert state0001_0637 verified0001_0637 (
    PriceSearch.Saved.insert state0001_0638 verified0001_0638 (
    PriceSearch.Saved.insert state0001_0639 verified0001_0639 (
    PriceSearch.Saved.insert state0001_0640 verified0001_0640 (
    PriceSearch.Saved.insert state0001_0641 verified0001_0641 (
    PriceSearch.Saved.insert state0001_0642 verified0001_0642 (
    PriceSearch.Saved.insert state0001_0643 verified0001_0643 (
    PriceSearch.Saved.insert state0001_0644 verified0001_0644 (
    PriceSearch.Saved.insert state0001_0645 verified0001_0645 (
    PriceSearch.Saved.insert state0001_0646 verified0001_0646 (
    PriceSearch.Saved.insert state0001_0647 verified0001_0647 (
    PriceSearch.Saved.insert state0001_0648 verified0001_0648 (
    PriceSearch.Saved.insert state0001_0649 verified0001_0649 (
    PriceSearch.Saved.insert state0001_0650 verified0001_0650 (
    PriceSearch.Saved.insert state0001_0651 verified0001_0651 (
    PriceSearch.Saved.insert state0001_0652 verified0001_0652 (
    PriceSearch.Saved.insert state0001_0653 verified0001_0653 (
    PriceSearch.Saved.insert state0001_0654 verified0001_0654 (
    PriceSearch.Saved.insert state0001_0655 verified0001_0655 (
    PriceSearch.Saved.insert state0001_0656 verified0001_0656 (
    PriceSearch.Saved.insert state0001_0657 verified0001_0657 (
    PriceSearch.Saved.insert state0001_0658 verified0001_0658 (
    PriceSearch.Saved.insert state0001_0659 verified0001_0659 (
    PriceSearch.Saved.insert state0001_0660 verified0001_0660 (
    PriceSearch.Saved.insert state0001_0661 verified0001_0661 (
    PriceSearch.Saved.insert state0001_0662 verified0001_0662 (
    PriceSearch.Saved.insert state0001_0663 verified0001_0663 (
    PriceSearch.Saved.insert state0001_0664 verified0001_0664 (
    PriceSearch.Saved.insert state0001_0665 verified0001_0665 (
    PriceSearch.Saved.insert state0001_0666 verified0001_0666 (
    PriceSearch.Saved.insert state0001_0667 verified0001_0667 (
    PriceSearch.Saved.insert state0001_0668 verified0001_0668 (
    PriceSearch.Saved.insert state0001_0669 verified0001_0669 (
    PriceSearch.Saved.insert state0001_0670 verified0001_0670 (
    PriceSearch.Saved.insert state0001_0671 verified0001_0671 (
    PriceSearch.Saved.insert state0001_0672 verified0001_0672 (
    PriceSearch.Saved.insert state0001_0673 verified0001_0673 (
    PriceSearch.Saved.insert state0001_0674 verified0001_0674 (
    PriceSearch.Saved.insert state0001_0675 verified0001_0675 (
    PriceSearch.Saved.insert state0001_0676 verified0001_0676 (
    PriceSearch.Saved.insert state0001_0677 verified0001_0677 (
    PriceSearch.Saved.insert state0001_0678 verified0001_0678 (
    PriceSearch.Saved.insert state0001_0679 verified0001_0679 (
    PriceSearch.Saved.insert state0001_0680 verified0001_0680 (
    PriceSearch.Saved.insert state0001_0681 verified0001_0681 (
    PriceSearch.Saved.insert state0001_0682 verified0001_0682 (
    PriceSearch.Saved.insert state0001_0683 verified0001_0683 (
    PriceSearch.Saved.insert state0001_0684 verified0001_0684 (
    PriceSearch.Saved.insert state0001_0685 verified0001_0685 (
    PriceSearch.Saved.insert state0001_0686 verified0001_0686 (
    PriceSearch.Saved.insert state0001_0687 verified0001_0687 (
    PriceSearch.Saved.insert state0001_0688 verified0001_0688 (
    PriceSearch.Saved.insert state0001_0689 verified0001_0689 (
    PriceSearch.Saved.insert state0001_0690 verified0001_0690 (
    PriceSearch.Saved.insert state0001_0691 verified0001_0691 (
    PriceSearch.Saved.insert state0001_0692 verified0001_0692 (
    PriceSearch.Saved.insert state0001_0693 verified0001_0693 (
    PriceSearch.Saved.insert state0001_0694 verified0001_0694 (
    PriceSearch.Saved.insert state0001_0695 verified0001_0695 (
    PriceSearch.Saved.insert state0001_0696 verified0001_0696 (
    PriceSearch.Saved.insert state0001_0697 verified0001_0697 (
    PriceSearch.Saved.insert state0001_0698 verified0001_0698 (
    PriceSearch.Saved.insert state0001_0699 verified0001_0699 (
    PriceSearch.Saved.insert state0001_0700 verified0001_0700 (
    PriceSearch.Saved.insert state0001_0701 verified0001_0701 (
    PriceSearch.Saved.insert state0001_0702 verified0001_0702 (
    PriceSearch.Saved.insert state0001_0703 verified0001_0703 (
    PriceSearch.Saved.insert state0001_0704 verified0001_0704 (
    PriceSearch.Saved.insert state0001_0705 verified0001_0705 (
    PriceSearch.Saved.insert state0001_0706 verified0001_0706 (
    PriceSearch.Saved.insert state0001_0707 verified0001_0707 (
    PriceSearch.Saved.insert state0001_0708 verified0001_0708 (
    PriceSearch.Saved.insert state0001_0709 verified0001_0709 (
    PriceSearch.Saved.insert state0001_0710 verified0001_0710 (
    PriceSearch.Saved.insert state0001_0711 verified0001_0711 (
    PriceSearch.Saved.insert state0001_0712 verified0001_0712 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified0001_1445 : state0001_1445.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1445 state0001_1445 (by kernel_check_true)

def state0001_1446 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,1,10)],[0,2,4,5,6,7],343867392⟩

private def saved0001_1446 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1425 verified0001_1425 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1446 : state0001_1446.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1446 state0001_1446 (by kernel_check_true)

def state0001_1447 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,3)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_1447 : state0001_1447.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1447 (by kernel_check_true)

def state0001_1448 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,8)],[0,2,4,5,6,7],340918272⟩

theorem verified0001_1448 : state0001_1448.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1448 (by kernel_check_true)

def state0001_1449 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,9)],[0,2,4,5,6,7],340918272⟩

theorem verified0001_1449 : state0001_1449.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1449 (by kernel_check_true)

def state0001_1450 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,6)],[0,2,4,5,6,7],336986112⟩

theorem verified0001_1450 : state0001_1450.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1450 (by kernel_check_true)

def state0001_1451 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,5)],[0,2,4,5,6,7],336986112⟩

theorem verified0001_1451 : state0001_1451.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1451 (by kernel_check_true)

def state0001_1452 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,1),(1,10,11)],[0,2,4,5,6,7],354189312⟩

theorem verified0001_1452 : state0001_1452.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1452 (by kernel_check_true)

def state0001_1453 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,4)],[0,2,4,5,6,7],356155392⟩

theorem verified0001_1453 : state0001_1453.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1453 (by kernel_check_true)

def state0001_1454 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,3)],[0,2,4,5,6,7],356155392⟩

theorem verified0001_1454 : state0001_1454.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1454 (by kernel_check_true)

def state0001_1455 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,7)],[0,2,4,5,6,7],335020032⟩

theorem verified0001_1455 : state0001_1455.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1455 (by kernel_check_true)

def state0001_1456 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,8)],[0,2,4,5,6,7],355663872⟩

theorem verified0001_1456 : state0001_1456.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1456 (by kernel_check_true)

def state0001_1457 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,9)],[0,2,4,5,6,7],355663872⟩

theorem verified0001_1457 : state0001_1457.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1457 (by kernel_check_true)

def state0001_1458 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,1,4)],[0,2,4,5,6,7],343867392⟩

theorem verified0001_1458 : state0001_1458.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1458 (by kernel_check_true)

def state0001_1459 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,7)],[0,2,4,5,6,7],356646912⟩

theorem verified0001_1459 : state0001_1459.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1459 (by kernel_check_true)

def state0001_1460 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,7)],[0,2,4,5,6,7],356646912⟩

theorem verified0001_1460 : state0001_1460.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1460 (by kernel_check_true)

def state0001_1461 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,4)],[0,2,4,5,6,7],353697792⟩

theorem verified0001_1461 : state0001_1461.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1461 (by kernel_check_true)

def state0001_1462 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,4)],[0,2,4,5,6,7],353697792⟩

theorem verified0001_1462 : state0001_1462.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1462 (by kernel_check_true)

def state0001_1463 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,5)],[0,2,4,5,6,7],354680832⟩

theorem verified0001_1463 : state0001_1463.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1463 (by kernel_check_true)

def state0001_1464 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,3)],[0,2,4,5,6,7],353697792⟩

theorem verified0001_1464 : state0001_1464.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1464 (by kernel_check_true)

def state0001_1465 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,3)],[0,2,4,5,6,7],353697792⟩

theorem verified0001_1465 : state0001_1465.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1465 (by kernel_check_true)

def state0001_1466 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,7)],[0,2,4,5,6,7],358612992⟩

theorem verified0001_1466 : state0001_1466.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1466 (by kernel_check_true)

def state0001_1467 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,5)],[0,2,4,5,6,7],357629952⟩

theorem verified0001_1467 : state0001_1467.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1467 (by kernel_check_true)

def state0001_1468 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,10,6)],[0,2,4,5,6,7],357629952⟩

theorem verified0001_1468 : state0001_1468.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1468 (by kernel_check_true)

def state0001_1469 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,6)],[0,2,4,5,6,7],354680832⟩

theorem verified0001_1469 : state0001_1469.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1469 (by kernel_check_true)

def state0001_1470 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,3)],[0,2,4,5,6,7],357629952⟩

theorem verified0001_1470 : state0001_1470.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1470 (by kernel_check_true)

def state0001_1471 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,1)],[0,2,4,5,6,7],360579072⟩

theorem verified0001_1471 : state0001_1471.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1471 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1472 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,1)],[0,2,4,5,6,7],360579072⟩

theorem verified0001_1472 : state0001_1472.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1472 (by kernel_check_true)

def state0001_1473 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,3)],[0,2,4,5,6,7],351731712⟩

theorem verified0001_1473 : state0001_1473.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1473 (by kernel_check_true)

def state0001_1474 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,9)],[0,2,4,5,6,7],342884352⟩

theorem verified0001_1474 : state0001_1474.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1474 (by kernel_check_true)

def state0001_1475 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,8)],[0,2,4,5,6,7],342884352⟩

theorem verified0001_1475 : state0001_1475.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1475 (by kernel_check_true)

def state0001_1476 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,5,10)],[0,2,4,5,6,7],350748672⟩

theorem verified0001_1476 : state0001_1476.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1476 (by kernel_check_true)

def state0001_1477 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,6,10)],[0,2,4,5,6,7],350748672⟩

theorem verified0001_1477 : state0001_1477.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1477 (by kernel_check_true)

def state0001_1478 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,8,10)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1478 : state0001_1478.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1478 (by kernel_check_true)

def state0001_1479 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,9,10)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1479 : state0001_1479.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1479 (by kernel_check_true)

def state0001_1480 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,3,10)],[0,2,4,5,6,7],352223232⟩

theorem verified0001_1480 : state0001_1480.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1480 (by kernel_check_true)

def state0001_1481 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,4,10)],[0,2,4,5,6,7],352223232⟩

theorem verified0001_1481 : state0001_1481.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1481 (by kernel_check_true)

def state0001_1482 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,4)],[0,2,4,5,6,7],357629952⟩

theorem verified0001_1482 : state0001_1482.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1482 (by kernel_check_true)

def state0001_1483 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,4)],[0,2,4,5,6,7],351731712⟩

theorem verified0001_1483 : state0001_1483.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1483 (by kernel_check_true)

def state0001_1484 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,1),(1,7,10)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_1484 : state0001_1484.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1484 (by kernel_check_true)

def state0001_1485 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,3)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_1485 : state0001_1485.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1485 (by kernel_check_true)

def state0001_1486 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,3)],[0,2,4,5,6,7],347799552⟩

theorem verified0001_1486 : state0001_1486.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1486 (by kernel_check_true)

def state0001_1487 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,7)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1487 : state0001_1487.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1487 (by kernel_check_true)

def state0001_1488 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,7)],[0,2,4,5,6,7],344850432⟩

theorem verified0001_1488 : state0001_1488.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1488 (by kernel_check_true)

def state0001_1489 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,7)],[0,2,4,5,6,7],344850432⟩

theorem verified0001_1489 : state0001_1489.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1489 (by kernel_check_true)

def state0001_1490 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,7)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1490 : state0001_1490.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1490 (by kernel_check_true)

def state0001_1491 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,5)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1491 : state0001_1491.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1491 (by kernel_check_true)

def state0001_1492 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,8)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1492 : state0001_1492.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1492 (by kernel_check_true)

def state0001_1493 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,4,9)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1493 : state0001_1493.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1493 (by kernel_check_true)

def state0001_1494 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,5)],[0,2,4,5,6,7],342884352⟩

theorem verified0001_1494 : state0001_1494.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1494 (by kernel_check_true)

def state0001_1495 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,6)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1495 : state0001_1495.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1495 (by kernel_check_true)

def state0001_1496 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,8)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1496 : state0001_1496.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1496 (by kernel_check_true)

def state0001_1497 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,3,9)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1497 : state0001_1497.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1497 (by kernel_check_true)

def state0001_1498 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,5)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1498 : state0001_1498.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1498 (by kernel_check_true)

def state0001_1499 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,6)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1499 : state0001_1499.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1499 (by kernel_check_true)

def state0001_1500 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,5)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1500 : state0001_1500.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1500 (by kernel_check_true)

def state0001_1501 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,6)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_1501 : state0001_1501.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1501 (by kernel_check_true)

def state0001_1502 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,8)],[0,2,4,5,6,7],350748672⟩

theorem verified0001_1502 : state0001_1502.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1502 (by kernel_check_true)

def state0001_1503 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,9)],[0,2,4,5,6,7],350748672⟩

theorem verified0001_1503 : state0001_1503.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1503 (by kernel_check_true)

def state0001_1504 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,6)],[0,2,4,5,6,7],342884352⟩

theorem verified0001_1504 : state0001_1504.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1504 (by kernel_check_true)

def state0001_1505 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,8,1)],[0,2,4,5,6,7],358612992⟩

theorem verified0001_1505 : state0001_1505.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1505 (by kernel_check_true)

def state0001_1506 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,9,1)],[0,2,4,5,6,7],358612992⟩

theorem verified0001_1506 : state0001_1506.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1506 (by kernel_check_true)

def state0001_1507 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,8)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_1507 : state0001_1507.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1507 (by kernel_check_true)

def state0001_1508 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,9)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_1508 : state0001_1508.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1508 (by kernel_check_true)

def state0001_1509 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,8)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_1509 : state0001_1509.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1509 (by kernel_check_true)

def state0001_1510 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,9)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_1510 : state0001_1510.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1510 (by kernel_check_true)

def state0001_1511 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,6)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_1511 : state0001_1511.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1511 (by kernel_check_true)

def state0001_1512 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,5)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_1512 : state0001_1512.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1512 (by kernel_check_true)

def state0001_1513 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,4)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_1513 : state0001_1513.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1513 (by kernel_check_true)

def state0001_1514 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,7,4)],[0,2,4,5,6,7],347799552⟩

theorem verified0001_1514 : state0001_1514.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1514 (by kernel_check_true)

def state0001_1515 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,5,1)],[0,2,4,5,6,7],350748672⟩

theorem verified0001_1515 : state0001_1515.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1515 (by kernel_check_true)

def state0001_1516 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,1),(1,6,1)],[0,2,4,5,6,7],350748672⟩

theorem verified0001_1516 : state0001_1516.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1516 (by kernel_check_true)

def state0001_1517 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,2),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],864878592⟩

theorem verified0001_1517 : state0001_1517.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1517 (by kernel_check_true)

def state0001_1518 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,2),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],813268992⟩

theorem verified0001_1518 : state0001_1518.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1518 (by kernel_check_true)

def state0001_1519 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,2),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],810811392⟩

theorem verified0001_1519 : state0001_1519.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1519 (by kernel_check_true)

def state0001_1520 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,2)],[0,4,5,6,7],645660672⟩

private def saved0001_1520 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1517 verified0001_1517 (
    PriceSearch.Saved.insert state0001_1518 verified0001_1518 (
    PriceSearch.Saved.insert state0001_1519 verified0001_1519 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_1520 : state0001_1520.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1520 state0001_1520 (by kernel_check_true)

def state0001_1521 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,3)],[0,4,5,6,7],576847872⟩

theorem verified0001_1521 : state0001_1521.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1521 (by kernel_check_true)

def state0001_1522 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,2),(1,0,2),(2,1,10)],[0,4,5,6,7],574881792⟩

theorem verified0001_1522 : state0001_1522.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1522 (by kernel_check_true)

def state0001_1523 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,2),(1,0,2),(2,10,2)],[0,4,5,6,7],538017792⟩

theorem verified0001_1523 : state0001_1523.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1523 (by kernel_check_true)

def state0001_1524 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,4)],[0,4,5,6,7],576847872⟩

theorem verified0001_1524 : state0001_1524.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1524 (by kernel_check_true)

def state0001_1525 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,8)],[0,4,5,6,7],571932672⟩

theorem verified0001_1525 : state0001_1525.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1525 (by kernel_check_true)

def state0001_1526 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,9)],[0,4,5,6,7],571932672⟩

theorem verified0001_1526 : state0001_1526.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1526 (by kernel_check_true)

def state0001_1527 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,5)],[0,4,5,6,7],568983552⟩

theorem verified0001_1527 : state0001_1527.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1527 (by kernel_check_true)

def state0001_1528 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,2),(2,1,6)],[0,4,5,6,7],568983552⟩

theorem verified0001_1528 : state0001_1528.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1528 (by kernel_check_true)

def state0001_1529 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,2),(1,0,3),(2,1,3)],[0,4,5,6,7],595525632⟩

theorem verified0001_1529 : state0001_1529.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1529 (by kernel_check_true)

def state0001_1530 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,2),(1,0,10),(2,1,10)],[0,4,5,6,7],584220672⟩

theorem verified0001_1530 : state0001_1530.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1530 (by kernel_check_true)

def state0001_1531 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,2)],[0,2,4,5,6,7],406781952⟩

private def saved0001_1531 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1520 verified0001_1520 (
    PriceSearch.Saved.insert state0001_1521 verified0001_1521 (
    PriceSearch.Saved.insert state0001_1522 verified0001_1522 (
    PriceSearch.Saved.insert state0001_1523 verified0001_1523 (
    PriceSearch.Saved.insert state0001_1524 verified0001_1524 (
    PriceSearch.Saved.insert state0001_1525 verified0001_1525 (
    PriceSearch.Saved.insert state0001_1526 verified0001_1526 (
    PriceSearch.Saved.insert state0001_1527 verified0001_1527 (
    PriceSearch.Saved.insert state0001_1528 verified0001_1528 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))

theorem verified0001_1531 : state0001_1531.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1531 state0001_1531 (by kernel_check_true)

def state0001_1532 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,3)],[0,2,4,5,6,7],394002432⟩

private def saved0001_1532 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1529 verified0001_1529 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1532 : state0001_1532.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1532 state0001_1532 (by kernel_check_true)

def state0001_1533 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,0,10)],[0,2,4,5,6,7],387612672⟩

private def saved0001_1533 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1530 verified0001_1530 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1533 : state0001_1533.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1533 state0001_1533 (by kernel_check_true)

def state0001_1534 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,8)],[0,2,4,5,6,7],385155072⟩

theorem verified0001_1534 : state0001_1534.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1534 (by kernel_check_true)

def state0001_1535 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,9)],[0,2,4,5,6,7],385155072⟩

theorem verified0001_1535 : state0001_1535.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1535 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1536 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,4)],[0,2,4,5,6,7],394002432⟩

theorem verified0001_1536 : state0001_1536.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1536 (by kernel_check_true)

def state0001_1537 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,7)],[0,2,4,5,6,7],380239872⟩

theorem verified0001_1537 : state0001_1537.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1537 (by kernel_check_true)

def state0001_1538 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,5)],[0,2,4,5,6,7],382205952⟩

theorem verified0001_1538 : state0001_1538.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1538 (by kernel_check_true)

def state0001_1539 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,6)],[0,2,4,5,6,7],382205952⟩

theorem verified0001_1539 : state0001_1539.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1539 (by kernel_check_true)

def state0001_1540 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,0,1)],[0,2,4,5,6,7],404815872⟩

theorem verified0001_1540 : state0001_1540.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1540 (by kernel_check_true)

def state0001_1541 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,2)],[0,2,4,5,6,7],323223552⟩

theorem verified0001_1541 : state0001_1541.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1541 (by kernel_check_true)

def state0001_1542 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,2)],[0,2,4,5,6,7],318308352⟩

theorem verified0001_1542 : state0001_1542.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1542 (by kernel_check_true)

def state0001_1543 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,2)],[0,2,4,5,6,7],318308352⟩

theorem verified0001_1543 : state0001_1543.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1543 (by kernel_check_true)

def state0001_1544 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,5,2)],[0,2,4,5,6,7],314376192⟩

theorem verified0001_1544 : state0001_1544.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1544 (by kernel_check_true)

def state0001_1545 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,6,2)],[0,2,4,5,6,7],314376192⟩

theorem verified0001_1545 : state0001_1545.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1545 (by kernel_check_true)

def state0001_1546 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,1,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1546 : state0001_1546.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1546 (by kernel_check_true)

def state0001_1547 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_1547 : state0001_1547.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1547 (by kernel_check_true)

def state0001_1548 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_1548 : state0001_1548.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1548 (by kernel_check_true)

def state0001_1549 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,7,2)],[0,2,4,5,6,7],310444032⟩

theorem verified0001_1549 : state0001_1549.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1549 (by kernel_check_true)

def state0001_1550 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,1)],[0,2,4,5,6,7],318308352⟩

theorem verified0001_1550 : state0001_1550.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1550 (by kernel_check_true)

def state0001_1551 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,3)],[0,2,4,5,6,7],291274752⟩

theorem verified0001_1551 : state0001_1551.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1551 (by kernel_check_true)

def state0001_1552 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,4)],[0,2,4,5,6,7],291274752⟩

theorem verified0001_1552 : state0001_1552.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1552 (by kernel_check_true)

def state0001_1553 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,2),(1,10,11)],[0,2,4,5,6,7],285130752⟩

theorem verified0001_1553 : state0001_1553.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1553 (by kernel_check_true)

def state0001_1554 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,1)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_1554 : state0001_1554.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1554 (by kernel_check_true)

def state0001_1555 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,1)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_1555 : state0001_1555.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1555 (by kernel_check_true)

def state0001_1556 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,7)],[0,2,4,5,6,7],287834112⟩

theorem verified0001_1556 : state0001_1556.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1556 (by kernel_check_true)

def state0001_1557 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,5)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_1557 : state0001_1557.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1557 (by kernel_check_true)

def state0001_1558 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,6)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_1558 : state0001_1558.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1558 (by kernel_check_true)

def state0001_1559 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,1)],[0,2,4,5,6,7],313393152⟩

theorem verified0001_1559 : state0001_1559.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1559 (by kernel_check_true)

def state0001_1560 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,1)],[0,2,4,5,6,7],313393152⟩

theorem verified0001_1560 : state0001_1560.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1560 (by kernel_check_true)

def state0001_1561 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,4)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_1561 : state0001_1561.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1561 (by kernel_check_true)

def state0001_1562 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,3)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_1562 : state0001_1562.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1562 (by kernel_check_true)

def state0001_1563 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,8)],[0,2,4,5,6,7],286359552⟩

theorem verified0001_1563 : state0001_1563.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1563 (by kernel_check_true)

def state0001_1564 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,10,9)],[0,2,4,5,6,7],286359552⟩

theorem verified0001_1564 : state0001_1564.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1564 (by kernel_check_true)

def state0001_1565 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,3)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1565 : state0001_1565.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1565 (by kernel_check_true)

def state0001_1566 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,4)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1566 : state0001_1566.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1566 (by kernel_check_true)

def state0001_1567 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,3)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1567 : state0001_1567.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1567 (by kernel_check_true)

def state0001_1568 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,4)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1568 : state0001_1568.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1568 (by kernel_check_true)

def state0001_1569 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,9)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_1569 : state0001_1569.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1569 (by kernel_check_true)

def state0001_1570 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,8,10)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1570 : state0001_1570.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1570 (by kernel_check_true)

def state0001_1571 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,8)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_1571 : state0001_1571.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1571 (by kernel_check_true)

def state0001_1572 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,9,10)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1572 : state0001_1572.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1572 (by kernel_check_true)

def state0001_1573 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,3,10)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1573 : state0001_1573.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1573 (by kernel_check_true)

def state0001_1574 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,4,10)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1574 : state0001_1574.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1574 (by kernel_check_true)

def state0001_1575 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,5,3)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1575 : state0001_1575.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1575 (by kernel_check_true)

def state0001_1576 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,6,4)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1576 : state0001_1576.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1576 (by kernel_check_true)

def state0001_1577 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,5,10)],[0,2,4,5,6,7],283410432⟩

theorem verified0001_1577 : state0001_1577.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1577 (by kernel_check_true)

def state0001_1578 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,6,10)],[0,2,4,5,6,7],283410432⟩

theorem verified0001_1578 : state0001_1578.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1578 (by kernel_check_true)

def state0001_1579 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,5,4)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_1579 : state0001_1579.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1579 (by kernel_check_true)

def state0001_1580 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,6,3)],[0,2,4,5,6,7],286851072⟩

theorem verified0001_1580 : state0001_1580.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1580 (by kernel_check_true)

def state0001_1581 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,2),(1,7,10)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1581 : state0001_1581.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1581 (by kernel_check_true)

def state0001_1582 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,5,1)],[0,2,4,5,6,7],309460992⟩

theorem verified0001_1582 : state0001_1582.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1582 (by kernel_check_true)

def state0001_1583 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,6,1)],[0,2,4,5,6,7],309460992⟩

theorem verified0001_1583 : state0001_1583.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1583 (by kernel_check_true)

def state0001_1584 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,7,3)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1584 : state0001_1584.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1584 (by kernel_check_true)

def state0001_1585 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,7,4)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1585 : state0001_1585.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1585 (by kernel_check_true)

def state0001_1586 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,1,3)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_1586 : state0001_1586.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1586 (by kernel_check_true)

def state0001_1587 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,1,4)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_1587 : state0001_1587.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1587 (by kernel_check_true)

def state0001_1588 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,7)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1588 : state0001_1588.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1588 (by kernel_check_true)

def state0001_1589 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,7)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1589 : state0001_1589.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1589 (by kernel_check_true)

def state0001_1590 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,5)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_1590 : state0001_1590.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1590 (by kernel_check_true)

def state0001_1591 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,6)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_1591 : state0001_1591.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1591 (by kernel_check_true)

def state0001_1592 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,6)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_1592 : state0001_1592.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1592 (by kernel_check_true)

def state0001_1593 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,7)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_1593 : state0001_1593.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1593 (by kernel_check_true)

def state0001_1594 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,8)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1594 : state0001_1594.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1594 (by kernel_check_true)

def state0001_1595 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,3,9)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1595 : state0001_1595.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1595 (by kernel_check_true)

def state0001_1596 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,5)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_1596 : state0001_1596.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1596 (by kernel_check_true)

def state0001_1597 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,7)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_1597 : state0001_1597.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1597 (by kernel_check_true)

def state0001_1598 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,8)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1598 : state0001_1598.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1598 (by kernel_check_true)

def state0001_1599 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,4,9)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1599 : state0001_1599.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1599 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1600 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,5)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_1600 : state0001_1600.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1600 (by kernel_check_true)

def state0001_1601 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,8,6)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_1601 : state0001_1601.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1601 (by kernel_check_true)

def state0001_1602 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,5)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_1602 : state0001_1602.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1602 (by kernel_check_true)

def state0001_1603 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,9,6)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_1603 : state0001_1603.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1603 (by kernel_check_true)

def state0001_1604 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,7,8)],[0,2,4,5,6,7],285868032⟩

theorem verified0001_1604 : state0001_1604.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1604 (by kernel_check_true)

def state0001_1605 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,7,9)],[0,2,4,5,6,7],285868032⟩

theorem verified0001_1605 : state0001_1605.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1605 (by kernel_check_true)

def state0001_1606 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,5,8)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_1606 : state0001_1606.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1606 (by kernel_check_true)

def state0001_1607 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,2),(1,5,9)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_1607 : state0001_1607.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1607 (by kernel_check_true)

def state0001_1608 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,3),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],864878592⟩

theorem verified0001_1608 : state0001_1608.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1608 (by kernel_check_true)

def state0001_1609 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,3),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],826540032⟩

theorem verified0001_1609 : state0001_1609.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1609 (by kernel_check_true)

def state0001_1610 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,3),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],837353472⟩

theorem verified0001_1610 : state0001_1610.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1610 (by kernel_check_true)

def state0001_1611 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,3),(1,0,2),(2,1,2),(4,1,2)],[0,5,6,7],827523072⟩

theorem verified0001_1611 : state0001_1611.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1611 (by kernel_check_true)

def state0001_1612 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,3),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],824573952⟩

theorem verified0001_1612 : state0001_1612.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1612 (by kernel_check_true)

def state0001_1613 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,3),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],824573952⟩

theorem verified0001_1613 : state0001_1613.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1613 (by kernel_check_true)

def state0001_1614 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,3),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],822607872⟩

theorem verified0001_1614 : state0001_1614.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1614 (by kernel_check_true)

def state0001_1615 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,2)],[0,4,5,6,7],672202752⟩

private def saved0001_1615 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1608 verified0001_1608 (
    PriceSearch.Saved.insert state0001_1609 verified0001_1609 (
    PriceSearch.Saved.insert state0001_1610 verified0001_1610 (
    PriceSearch.Saved.insert state0001_1611 verified0001_1611 (
    PriceSearch.Saved.insert state0001_1612 verified0001_1612 (
    PriceSearch.Saved.insert state0001_1613 verified0001_1613 (
    PriceSearch.Saved.insert state0001_1614 verified0001_1614 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1615 : state0001_1615.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1615 state0001_1615 (by kernel_check_true)

def state0001_1616 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,3),(1,0,2),(2,1,10)],[0,4,5,6,7],610271232⟩

theorem verified0001_1616 : state0001_1616.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1616 (by kernel_check_true)

def state0001_1617 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,3)],[0,4,5,6,7],621084672⟩

theorem verified0001_1617 : state0001_1617.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1617 (by kernel_check_true)

def state0001_1618 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,6)],[0,4,5,6,7],605356032⟩

theorem verified0001_1618 : state0001_1618.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1618 (by kernel_check_true)

def state0001_1619 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,5)],[0,4,5,6,7],605356032⟩

theorem verified0001_1619 : state0001_1619.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1619 (by kernel_check_true)

def state0001_1620 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,8)],[0,4,5,6,7],607322112⟩

theorem verified0001_1620 : state0001_1620.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1620 (by kernel_check_true)

def state0001_1621 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,9)],[0,4,5,6,7],607322112⟩

theorem verified0001_1621 : state0001_1621.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1621 (by kernel_check_true)

def state0001_1622 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,7)],[0,4,5,6,7],603389952⟩

theorem verified0001_1622 : state0001_1622.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1622 (by kernel_check_true)

def state0001_1623 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,4)],[0,4,5,6,7],615186432⟩

theorem verified0001_1623 : state0001_1623.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1623 (by kernel_check_true)

def state0001_1624 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,3),(1,0,2),(2,10,2)],[0,4,5,6,7],558170112⟩

theorem verified0001_1624 : state0001_1624.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1624 (by kernel_check_true)

def state0001_1625 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,1,0)],[0,4,5,6,7],567017472⟩

theorem verified0001_1625 : state0001_1625.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1625 (by kernel_check_true)

def state0001_1626 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,8,2)],[0,4,5,6,7],554237952⟩

theorem verified0001_1626 : state0001_1626.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1626 (by kernel_check_true)

def state0001_1627 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,9,2)],[0,4,5,6,7],554237952⟩

theorem verified0001_1627 : state0001_1627.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1627 (by kernel_check_true)

def state0001_1628 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,2),(2,3,2)],[0,4,5,6,7],545390592⟩

theorem verified0001_1628 : state0001_1628.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1628 (by kernel_check_true)

def state0001_1629 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,3),(2,1,3)],[0,4,5,6,7],618135552⟩

theorem verified0001_1629 : state0001_1629.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1629 (by kernel_check_true)

def state0001_1630 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,3),(2,1,2)],[0,4,5,6,7],621084672⟩

theorem verified0001_1630 : state0001_1630.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1630 (by kernel_check_true)

def state0001_1631 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,4),(2,1,4)],[0,4,5,6,7],640745472⟩

theorem verified0001_1631 : state0001_1631.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1631 (by kernel_check_true)

def state0001_1632 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,4),(2,1,2)],[0,4,5,6,7],615186432⟩

theorem verified0001_1632 : state0001_1632.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1632 (by kernel_check_true)

def state0001_1633 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,4),(2,1,3)],[0,4,5,6,7],595525632⟩

theorem verified0001_1633 : state0001_1633.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1633 (by kernel_check_true)

def state0001_1634 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,3),(1,0,4),(2,1,10)],[0,4,5,6,7],594542592⟩

theorem verified0001_1634 : state0001_1634.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1634 (by kernel_check_true)

def state0001_1635 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,4),(2,1,8)],[0,4,5,6,7],591593472⟩

theorem verified0001_1635 : state0001_1635.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1635 (by kernel_check_true)

def state0001_1636 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,4),(2,1,9)],[0,4,5,6,7],591593472⟩

theorem verified0001_1636 : state0001_1636.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1636 (by kernel_check_true)

def state0001_1637 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,4),(2,1,5)],[0,4,5,6,7],589627392⟩

theorem verified0001_1637 : state0001_1637.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1637 (by kernel_check_true)

def state0001_1638 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,3),(1,0,10),(2,1,2)],[0,4,5,6,7],610271232⟩

theorem verified0001_1638 : state0001_1638.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1638 (by kernel_check_true)

def state0001_1639 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,3),(1,0,10),(2,1,10)],[0,4,5,6,7],608796672⟩

theorem verified0001_1639 : state0001_1639.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1639 (by kernel_check_true)

def state0001_1640 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,3),(1,0,10),(2,1,4)],[0,4,5,6,7],594542592⟩

theorem verified0001_1640 : state0001_1640.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1640 (by kernel_check_true)

def state0001_1641 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,3),(1,0,10),(2,1,3)],[0,4,5,6,7],583237632⟩

theorem verified0001_1641 : state0001_1641.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1641 (by kernel_check_true)

def state0001_1642 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,3),(1,0,10),(2,1,11)],[0,4,5,6,7],578568192⟩

theorem verified0001_1642 : state0001_1642.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1642 (by kernel_check_true)

def state0001_1643 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,8),(2,1,2)],[0,4,5,6,7],607322112⟩

theorem verified0001_1643 : state0001_1643.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1643 (by kernel_check_true)

def state0001_1644 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,8),(2,1,8)],[0,4,5,6,7],603389952⟩

theorem verified0001_1644 : state0001_1644.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1644 (by kernel_check_true)

def state0001_1645 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,9),(2,1,2)],[0,4,5,6,7],607322112⟩

theorem verified0001_1645 : state0001_1645.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1645 (by kernel_check_true)

def state0001_1646 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,9),(2,1,9)],[0,4,5,6,7],603389952⟩

theorem verified0001_1646 : state0001_1646.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1646 (by kernel_check_true)

def state0001_1647 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,5),(2,1,2)],[0,4,5,6,7],605356032⟩

theorem verified0001_1647 : state0001_1647.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1647 (by kernel_check_true)

def state0001_1648 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,6),(2,1,2)],[0,4,5,6,7],605356032⟩

theorem verified0001_1648 : state0001_1648.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1648 (by kernel_check_true)

def state0001_1649 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,3),(1,0,7),(2,1,2)],[0,4,5,6,7],603389952⟩

theorem verified0001_1649 : state0001_1649.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1649 (by kernel_check_true)

def state0001_1650 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,5)],[0,2,4,5,6,7],396951552⟩

private def saved0001_1650 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1647 verified0001_1647 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1650 : state0001_1650.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1650 state0001_1650 (by kernel_check_true)

def state0001_1651 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,6)],[0,2,4,5,6,7],396951552⟩

private def saved0001_1651 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1648 verified0001_1648 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1651 : state0001_1651.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1651 state0001_1651 (by kernel_check_true)

def state0001_1652 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,4)],[0,2,4,5,6,7],423493632⟩

private def saved0001_1652 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1631 verified0001_1631 (
    PriceSearch.Saved.insert state0001_1632 verified0001_1632 (
    PriceSearch.Saved.insert state0001_1633 verified0001_1633 (
    PriceSearch.Saved.insert state0001_1634 verified0001_1634 (
    PriceSearch.Saved.insert state0001_1635 verified0001_1635 (
    PriceSearch.Saved.insert state0001_1636 verified0001_1636 (
    PriceSearch.Saved.insert state0001_1637 verified0001_1637 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1652 : state0001_1652.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1652 state0001_1652 (by kernel_check_true)

def state0001_1653 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,3)],[0,2,4,5,6,7],397934592⟩

private def saved0001_1653 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1629 verified0001_1629 (
    PriceSearch.Saved.insert state0001_1630 verified0001_1630 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_1653 : state0001_1653.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1653 state0001_1653 (by kernel_check_true)

def state0001_1654 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,2)],[0,2,4,5,6,7],433324032⟩

private def saved0001_1654 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1615 verified0001_1615 (
    PriceSearch.Saved.insert state0001_1616 verified0001_1616 (
    PriceSearch.Saved.insert state0001_1617 verified0001_1617 (
    PriceSearch.Saved.insert state0001_1618 verified0001_1618 (
    PriceSearch.Saved.insert state0001_1619 verified0001_1619 (
    PriceSearch.Saved.insert state0001_1620 verified0001_1620 (
    PriceSearch.Saved.insert state0001_1621 verified0001_1621 (
    PriceSearch.Saved.insert state0001_1622 verified0001_1622 (
    PriceSearch.Saved.insert state0001_1623 verified0001_1623 (
    PriceSearch.Saved.insert state0001_1624 verified0001_1624 (
    PriceSearch.Saved.insert state0001_1625 verified0001_1625 (
    PriceSearch.Saved.insert state0001_1626 verified0001_1626 (
    PriceSearch.Saved.insert state0001_1627 verified0001_1627 (
    PriceSearch.Saved.insert state0001_1628 verified0001_1628 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))))

theorem verified0001_1654 : state0001_1654.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1654 state0001_1654 (by kernel_check_true)

def state0001_1655 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,7)],[0,2,4,5,6,7],394985472⟩

private def saved0001_1655 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1649 verified0001_1649 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_1655 : state0001_1655.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1655 state0001_1655 (by kernel_check_true)

def state0001_1656 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,0,10)],[0,2,4,5,6,7],402849792⟩

private def saved0001_1656 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1638 verified0001_1638 (
    PriceSearch.Saved.insert state0001_1639 verified0001_1639 (
    PriceSearch.Saved.insert state0001_1640 verified0001_1640 (
    PriceSearch.Saved.insert state0001_1641 verified0001_1641 (
    PriceSearch.Saved.insert state0001_1642 verified0001_1642 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_1656 : state0001_1656.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1656 state0001_1656 (by kernel_check_true)

def state0001_1657 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,8)],[0,2,4,5,6,7],399900672⟩

private def saved0001_1657 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1643 verified0001_1643 (
    PriceSearch.Saved.insert state0001_1644 verified0001_1644 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_1657 : state0001_1657.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1657 state0001_1657 (by kernel_check_true)

def state0001_1658 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,9)],[0,2,4,5,6,7],399900672⟩

private def saved0001_1658 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1645 verified0001_1645 (
    PriceSearch.Saved.insert state0001_1646 verified0001_1646 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_1658 : state0001_1658.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1658 state0001_1658 (by kernel_check_true)

def state0001_1659 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,0,1)],[0,2,4,5,6,7],391053312⟩

theorem verified0001_1659 : state0001_1659.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1659 (by kernel_check_true)

def state0001_1660 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0001_1660 : state0001_1660.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1660 (by kernel_check_true)

def state0001_1661 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,2)],[0,2,4,5,6,7],326172672⟩

theorem verified0001_1661 : state0001_1661.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1661 (by kernel_check_true)

def state0001_1662 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,8,2)],[0,2,4,5,6,7],322240512⟩

theorem verified0001_1662 : state0001_1662.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1662 (by kernel_check_true)

def state0001_1663 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,2)],[0,2,4,5,6,7],322240512⟩

theorem verified0001_1663 : state0001_1663.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1663 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1664 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,5,2)],[0,2,4,5,6,7],320274432⟩

theorem verified0001_1664 : state0001_1664.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1664 (by kernel_check_true)

def state0001_1665 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,6,2)],[0,2,4,5,6,7],320274432⟩

theorem verified0001_1665 : state0001_1665.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1665 (by kernel_check_true)

def state0001_1666 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,4)],[0,2,4,5,6,7],301596672⟩

theorem verified0001_1666 : state0001_1666.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1666 (by kernel_check_true)

def state0001_1667 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,3)],[0,2,4,5,6,7],289800192⟩

theorem verified0001_1667 : state0001_1667.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1667 (by kernel_check_true)

def state0001_1668 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,3,2)],[0,2,4,5,6,7],318308352⟩

theorem verified0001_1668 : state0001_1668.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1668 (by kernel_check_true)

def state0001_1669 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,7,2)],[0,2,4,5,6,7],316342272⟩

theorem verified0001_1669 : state0001_1669.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1669 (by kernel_check_true)

def state0001_1670 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,4)],[0,2,4,5,6,7],310444032⟩

theorem verified0001_1670 : state0001_1670.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1670 (by kernel_check_true)

def state0001_1671 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,4,2)],[0,2,4,5,6,7],296681472⟩

theorem verified0001_1671 : state0001_1671.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1671 (by kernel_check_true)

def state0001_1672 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,8,4)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_1672 : state0001_1672.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1672 (by kernel_check_true)

def state0001_1673 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,4)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_1673 : state0001_1673.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1673 (by kernel_check_true)

def state0001_1674 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,1,10)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1674 : state0001_1674.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1674 (by kernel_check_true)

def state0001_1675 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,6,4)],[0,2,4,5,6,7],307494912⟩

theorem verified0001_1675 : state0001_1675.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1675 (by kernel_check_true)

def state0001_1676 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,5,4)],[0,2,4,5,6,7],305528832⟩

theorem verified0001_1676 : state0001_1676.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1676 (by kernel_check_true)

def state0001_1677 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,7,4)],[0,2,4,5,6,7],303562752⟩

theorem verified0001_1677 : state0001_1677.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1677 (by kernel_check_true)

def state0001_1678 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,3,4)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_1678 : state0001_1678.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1678 (by kernel_check_true)

def state0001_1679 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,8)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_1679 : state0001_1679.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1679 (by kernel_check_true)

def state0001_1680 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,9)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_1680 : state0001_1680.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1680 (by kernel_check_true)

def state0001_1681 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,5)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_1681 : state0001_1681.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1681 (by kernel_check_true)

def state0001_1682 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,6)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_1682 : state0001_1682.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1682 (by kernel_check_true)

def state0001_1683 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,1,7)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_1683 : state0001_1683.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1683 (by kernel_check_true)

def state0001_1684 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,3)],[0,2,4,5,6,7],291274752⟩

theorem verified0001_1684 : state0001_1684.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1684 (by kernel_check_true)

def state0001_1685 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,3),(1,10,11)],[0,2,4,5,6,7],286605312⟩

theorem verified0001_1685 : state0001_1685.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1685 (by kernel_check_true)

def state0001_1686 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,7)],[0,2,4,5,6,7],289308672⟩

theorem verified0001_1686 : state0001_1686.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1686 (by kernel_check_true)

def state0001_1687 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,5)],[0,2,4,5,6,7],288325632⟩

theorem verified0001_1687 : state0001_1687.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1687 (by kernel_check_true)

def state0001_1688 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,6)],[0,2,4,5,6,7],288325632⟩

theorem verified0001_1688 : state0001_1688.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1688 (by kernel_check_true)

def state0001_1689 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,8)],[0,2,4,5,6,7],287342592⟩

theorem verified0001_1689 : state0001_1689.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1689 (by kernel_check_true)

def state0001_1690 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,9)],[0,2,4,5,6,7],287342592⟩

theorem verified0001_1690 : state0001_1690.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1690 (by kernel_check_true)

def state0001_1691 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,8,3)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1691 : state0001_1691.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1691 (by kernel_check_true)

def state0001_1692 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,3)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_1692 : state0001_1692.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1692 (by kernel_check_true)

def state0001_1693 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,8,10)],[0,2,4,5,6,7],285868032⟩

theorem verified0001_1693 : state0001_1693.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1693 (by kernel_check_true)

def state0001_1694 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,9,10)],[0,2,4,5,6,7],285868032⟩

theorem verified0001_1694 : state0001_1694.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1694 (by kernel_check_true)

def state0001_1695 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,5,10)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1695 : state0001_1695.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1695 (by kernel_check_true)

def state0001_1696 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,6,10)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_1696 : state0001_1696.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1696 (by kernel_check_true)

def state0001_1697 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,7,10)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1697 : state0001_1697.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1697 (by kernel_check_true)

def state0001_1698 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,4,3)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_1698 : state0001_1698.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1698 (by kernel_check_true)

def state0001_1699 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,8,7)],[0,2,4,5,6,7],288325632⟩

theorem verified0001_1699 : state0001_1699.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1699 (by kernel_check_true)

def state0001_1700 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,7)],[0,2,4,5,6,7],288325632⟩

theorem verified0001_1700 : state0001_1700.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1700 (by kernel_check_true)

def state0001_1701 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,8,5)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1701 : state0001_1701.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1701 (by kernel_check_true)

def state0001_1702 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,8,6)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1702 : state0001_1702.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1702 (by kernel_check_true)

def state0001_1703 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,8,9)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_1703 : state0001_1703.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1703 (by kernel_check_true)

def state0001_1704 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,5)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1704 : state0001_1704.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1704 (by kernel_check_true)

def state0001_1705 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,6)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1705 : state0001_1705.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1705 (by kernel_check_true)

def state0001_1706 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,9,8)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_1706 : state0001_1706.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1706 (by kernel_check_true)

def state0001_1707 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,3,10)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_1707 : state0001_1707.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1707 (by kernel_check_true)

def state0001_1708 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,5,3)],[0,2,4,5,6,7],285868032⟩

theorem verified0001_1708 : state0001_1708.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1708 (by kernel_check_true)

def state0001_1709 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,6,3)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1709 : state0001_1709.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1709 (by kernel_check_true)

def state0001_1710 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,7,8)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1710 : state0001_1710.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1710 (by kernel_check_true)

def state0001_1711 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,7,9)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_1711 : state0001_1711.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1711 (by kernel_check_true)

def state0001_1712 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,5,8)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1712 : state0001_1712.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1712 (by kernel_check_true)

def state0001_1713 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,5,9)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1713 : state0001_1713.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1713 (by kernel_check_true)

def state0001_1714 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,6,8)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1714 : state0001_1714.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1714 (by kernel_check_true)

def state0001_1715 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,6,9)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_1715 : state0001_1715.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1715 (by kernel_check_true)

def state0001_1716 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,7,3)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_1716 : state0001_1716.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1716 (by kernel_check_true)

def state0001_1717 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,5,7)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_1717 : state0001_1717.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1717 (by kernel_check_true)

def state0001_1718 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,6,7)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_1718 : state0001_1718.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1718 (by kernel_check_true)

def state0001_1719 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,10,1)],[0,2,4,5,6,7],294223872⟩

theorem verified0001_1719 : state0001_1719.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1719 (by kernel_check_true)

def state0001_1720 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,3,5)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_1720 : state0001_1720.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1720 (by kernel_check_true)

def state0001_1721 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,3,6)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_1721 : state0001_1721.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1721 (by kernel_check_true)

def state0001_1722 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,3,7)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_1722 : state0001_1722.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1722 (by kernel_check_true)

def state0001_1723 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,3,8)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_1723 : state0001_1723.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1723 (by kernel_check_true)

def state0001_1724 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,3,9)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_1724 : state0001_1724.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1724 (by kernel_check_true)

def state0001_1725 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,3),(1,4,10)],[0,2,4,5,6,7],262766592⟩

theorem verified0001_1725 : state0001_1725.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1725 (by kernel_check_true)

def state0001_1726 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,5,6)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1726 : state0001_1726.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1726 (by kernel_check_true)

def state0001_1727 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,6,5)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_1727 : state0001_1727.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1727 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_1728 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,7,5)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_1728 : state0001_1728.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1728 (by kernel_check_true)

def state0001_1729 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,3),(1,7,6)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_1729 : state0001_1729.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1729 (by kernel_check_true)

def state0001_1730 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,4),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],873725952⟩

theorem verified0001_1730 : state0001_1730.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1730 (by kernel_check_true)

def state0001_1731 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,4),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],833912832⟩

theorem verified0001_1731 : state0001_1731.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1731 (by kernel_check_true)

def state0001_1732 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,4),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],837353472⟩

theorem verified0001_1732 : state0001_1732.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1732 (by kernel_check_true)

def state0001_1733 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,4),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],831455232⟩

theorem verified0001_1733 : state0001_1733.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1733 (by kernel_check_true)

def state0001_1734 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,4),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],831455232⟩

theorem verified0001_1734 : state0001_1734.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1734 (by kernel_check_true)

def state0001_1735 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,4),(1,0,2),(2,1,2),(4,1,5)],[0,5,6,7],829489152⟩

theorem verified0001_1735 : state0001_1735.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1735 (by kernel_check_true)

def state0001_1736 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,4),(1,0,2),(2,1,2),(4,1,7)],[0,5,6,7],829489152⟩

theorem verified0001_1736 : state0001_1736.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1736 (by kernel_check_true)

def state0001_1737 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,2)],[0,4,5,6,7],672202752⟩

private def saved0001_1737 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_1730 verified0001_1730 (
    PriceSearch.Saved.insert state0001_1731 verified0001_1731 (
    PriceSearch.Saved.insert state0001_1732 verified0001_1732 (
    PriceSearch.Saved.insert state0001_1733 verified0001_1733 (
    PriceSearch.Saved.insert state0001_1734 verified0001_1734 (
    PriceSearch.Saved.insert state0001_1735 verified0001_1735 (
    PriceSearch.Saved.insert state0001_1736 verified0001_1736 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))

theorem verified0001_1737 : state0001_1737.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_1737 state0001_1737 (by kernel_check_true)

def state0001_1738 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(2,1,10)],[0,4,5,6,7],610271232⟩

theorem verified0001_1738 : state0001_1738.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1738 (by kernel_check_true)

def state0001_1739 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,3)],[0,4,5,6,7],615186432⟩

theorem verified0001_1739 : state0001_1739.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1739 (by kernel_check_true)

def state0001_1740 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,4)],[0,4,5,6,7],621084672⟩

theorem verified0001_1740 : state0001_1740.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1740 (by kernel_check_true)

def state0001_1741 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,8)],[0,4,5,6,7],607322112⟩

theorem verified0001_1741 : state0001_1741.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1741 (by kernel_check_true)

def state0001_1742 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,9)],[0,4,5,6,7],607322112⟩

theorem verified0001_1742 : state0001_1742.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1742 (by kernel_check_true)

def state0001_1743 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,5)],[0,4,5,6,7],605356032⟩

theorem verified0001_1743 : state0001_1743.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1743 (by kernel_check_true)

def state0001_1744 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,6)],[0,4,5,6,7],605356032⟩

theorem verified0001_1744 : state0001_1744.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1744 (by kernel_check_true)

def state0001_1745 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,7)],[0,4,5,6,7],603389952⟩

theorem verified0001_1745 : state0001_1745.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1745 (by kernel_check_true)

def state0001_1746 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,2),(2,10,2)],[0,4,5,6,7],558170112⟩

theorem verified0001_1746 : state0001_1746.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1746 (by kernel_check_true)

def state0001_1747 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,1,0)],[0,4,5,6,7],567017472⟩

theorem verified0001_1747 : state0001_1747.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1747 (by kernel_check_true)

def state0001_1748 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,3,2)],[0,4,5,6,7],537526272⟩

theorem verified0001_1748 : state0001_1748.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1748 (by kernel_check_true)

def state0001_1749 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,4,2)],[0,4,5,6,7],545390592⟩

theorem verified0001_1749 : state0001_1749.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1749 (by kernel_check_true)

def state0001_1750 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,8,2)],[0,4,5,6,7],554237952⟩

theorem verified0001_1750 : state0001_1750.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1750 (by kernel_check_true)

def state0001_1751 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,2),(2,9,2)],[0,4,5,6,7],554237952⟩

theorem verified0001_1751 : state0001_1751.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1751 (by kernel_check_true)

def state0001_1752 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,3)],[0,4,5,6,7],640745472⟩

theorem verified0001_1752 : state0001_1752.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1752 (by kernel_check_true)

def state0001_1753 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,2)],[0,4,5,6,7],615186432⟩

theorem verified0001_1753 : state0001_1753.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1753 (by kernel_check_true)

def state0001_1754 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,3),(2,1,10)],[0,4,5,6,7],594542592⟩

theorem verified0001_1754 : state0001_1754.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1754 (by kernel_check_true)

def state0001_1755 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,8)],[0,4,5,6,7],591593472⟩

theorem verified0001_1755 : state0001_1755.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1755 (by kernel_check_true)

def state0001_1756 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,9)],[0,4,5,6,7],591593472⟩

theorem verified0001_1756 : state0001_1756.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1756 (by kernel_check_true)

def state0001_1757 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,6)],[0,4,5,6,7],589627392⟩

theorem verified0001_1757 : state0001_1757.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1757 (by kernel_check_true)

def state0001_1758 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,5)],[0,4,5,6,7],589627392⟩

theorem verified0001_1758 : state0001_1758.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1758 (by kernel_check_true)

def state0001_1759 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,3),(2,1,7)],[0,4,5,6,7],587661312⟩

theorem verified0001_1759 : state0001_1759.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1759 (by kernel_check_true)

def state0001_1760 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,4),(2,1,2)],[0,4,5,6,7],621084672⟩

theorem verified0001_1760 : state0001_1760.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1760 (by kernel_check_true)

def state0001_1761 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,4),(2,1,3)],[0,4,5,6,7],595525632⟩

theorem verified0001_1761 : state0001_1761.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1761 (by kernel_check_true)

def state0001_1762 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,4),(2,1,4)],[0,4,5,6,7],618135552⟩

theorem verified0001_1762 : state0001_1762.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1762 (by kernel_check_true)

def state0001_1763 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,10)],[0,4,5,6,7],608796672⟩

theorem verified0001_1763 : state0001_1763.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1763 (by kernel_check_true)

def state0001_1764 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,2)],[0,4,5,6,7],610271232⟩

theorem verified0001_1764 : state0001_1764.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1764 (by kernel_check_true)

def state0001_1765 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,3)],[0,4,5,6,7],594542592⟩

theorem verified0001_1765 : state0001_1765.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1765 (by kernel_check_true)

def state0001_1766 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,4),(1,0,10),(2,1,11)],[0,4,5,6,7],578568192⟩

theorem verified0001_1766 : state0001_1766.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1766 (by kernel_check_true)

def state0001_1767 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,8)],[0,4,5,6,7],575864832⟩

theorem verified0001_1767 : state0001_1767.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1767 (by kernel_check_true)

def state0001_1768 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,9)],[0,4,5,6,7],575864832⟩

theorem verified0001_1768 : state0001_1768.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1768 (by kernel_check_true)

def state0001_1769 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,10),(2,1,5)],[0,4,5,6,7],573407232⟩

theorem verified0001_1769 : state0001_1769.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1769 (by kernel_check_true)

def state0001_1770 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,8),(2,1,2)],[0,4,5,6,7],607322112⟩

theorem verified0001_1770 : state0001_1770.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1770 (by kernel_check_true)

def state0001_1771 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,8),(2,1,8)],[0,4,5,6,7],603389952⟩

theorem verified0001_1771 : state0001_1771.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1771 (by kernel_check_true)

def state0001_1772 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,8),(2,1,3)],[0,4,5,6,7],591593472⟩

theorem verified0001_1772 : state0001_1772.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1772 (by kernel_check_true)

def state0001_1773 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,8),(2,1,10)],[0,4,5,6,7],575864832⟩

theorem verified0001_1773 : state0001_1773.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1773 (by kernel_check_true)

def state0001_1774 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,8),(2,1,9)],[0,4,5,6,7],574881792⟩

theorem verified0001_1774 : state0001_1774.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1774 (by kernel_check_true)

def state0001_1775 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,9),(2,1,2)],[0,4,5,6,7],607322112⟩

theorem verified0001_1775 : state0001_1775.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1775 (by kernel_check_true)

def state0001_1776 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,9),(2,1,9)],[0,4,5,6,7],603389952⟩

theorem verified0001_1776 : state0001_1776.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1776 (by kernel_check_true)

def state0001_1777 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,9),(2,1,3)],[0,4,5,6,7],591593472⟩

theorem verified0001_1777 : state0001_1777.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1777 (by kernel_check_true)

def state0001_1778 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,9),(2,1,10)],[0,4,5,6,7],575864832⟩

theorem verified0001_1778 : state0001_1778.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1778 (by kernel_check_true)

def state0001_1779 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,9),(2,1,8)],[0,4,5,6,7],574881792⟩

theorem verified0001_1779 : state0001_1779.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1779 (by kernel_check_true)

def state0001_1780 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,5),(2,1,2)],[0,4,5,6,7],605356032⟩

theorem verified0001_1780 : state0001_1780.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1780 (by kernel_check_true)

def state0001_1781 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,5),(2,1,5)],[0,4,5,6,7],598474752⟩

theorem verified0001_1781 : state0001_1781.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1781 (by kernel_check_true)

def state0001_1782 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,5),(2,1,3)],[0,4,5,6,7],589627392⟩

theorem verified0001_1782 : state0001_1782.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1782 (by kernel_check_true)

def state0001_1783 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,5),(2,1,10)],[0,4,5,6,7],573407232⟩

theorem verified0001_1783 : state0001_1783.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1783 (by kernel_check_true)

def state0001_1784 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,6),(2,1,2)],[0,4,5,6,7],605356032⟩

theorem verified0001_1784 : state0001_1784.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1784 (by kernel_check_true)

def state0001_1785 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,6),(2,1,6)],[0,4,5,6,7],598474752⟩

theorem verified0001_1785 : state0001_1785.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1785 (by kernel_check_true)

def state0001_1786 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,6),(2,1,3)],[0,4,5,6,7],589627392⟩

theorem verified0001_1786 : state0001_1786.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1786 (by kernel_check_true)

def state0001_1787 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,6),(2,1,10)],[0,4,5,6,7],573407232⟩

theorem verified0001_1787 : state0001_1787.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1787 (by kernel_check_true)

def state0001_1788 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,7),(2,1,2)],[0,4,5,6,7],603389952⟩

theorem verified0001_1788 : state0001_1788.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1788 (by kernel_check_true)

def state0001_1789 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,7),(2,1,7)],[0,4,5,6,7],598474752⟩

theorem verified0001_1789 : state0001_1789.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1789 (by kernel_check_true)

def state0001_1790 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,4),(1,0,7),(2,1,3)],[0,4,5,6,7],587661312⟩

theorem verified0001_1790 : state0001_1790.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1790 (by kernel_check_true)

def state0001_1791 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,4),(1,0,7),(2,1,10)],[0,4,5,6,7],573407232⟩

theorem verified0001_1791 : state0001_1791.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_1791 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
