import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8131_02

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8131_1344 : PriceSearch.SearchPosition := ⟨7,9,[(1,6,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8131_1344 : state8131_1344.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1344 (by kernel_check_true)

def state8131_1345 : PriceSearch.SearchPosition := ⟨7,9,[(1,7,8)],[0,2,3,4,5,6,7],108920832⟩

theorem verified8131_1345 : state8131_1345.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1345 (by kernel_check_true)

def state8131_1346 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,4)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8131_1346 : state8131_1346.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1346 (by kernel_check_true)

def state8131_1347 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,5)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8131_1347 : state8131_1347.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1347 (by kernel_check_true)

def state8131_1348 : PriceSearch.SearchPosition := ⟨7,9,[(1,8,3)],[0,2,3,4,5,6,7],104005632⟩

theorem verified8131_1348 : state8131_1348.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8131 ranks8131 rack8131_ok state8131_1348 (by kernel_check_true)

def state8131_1349 : PriceSearch.SearchPosition := ledger8131.rootPosition

private def saved8131_1349 : PriceSearch.Saved ledger8131 ranks8131 :=
  PriceSearch.Saved.insert state8131_1275 verified8131_1275 (
    PriceSearch.Saved.insert state8131_1276 verified8131_1276 (
    PriceSearch.Saved.insert state8131_1277 verified8131_1277 (
    PriceSearch.Saved.insert state8131_1278 verified8131_1278 (
    PriceSearch.Saved.insert state8131_1279 verified8131_1279 (
    PriceSearch.Saved.insert state8131_1280 verified8131_1280 (
    PriceSearch.Saved.insert state8131_1281 verified8131_1281 (
    PriceSearch.Saved.insert state8131_1282 verified8131_1282 (
    PriceSearch.Saved.insert state8131_1283 verified8131_1283 (
    PriceSearch.Saved.insert state8131_1284 verified8131_1284 (
    PriceSearch.Saved.insert state8131_1285 verified8131_1285 (
    PriceSearch.Saved.insert state8131_1286 verified8131_1286 (
    PriceSearch.Saved.insert state8131_1287 verified8131_1287 (
    PriceSearch.Saved.insert state8131_1288 verified8131_1288 (
    PriceSearch.Saved.insert state8131_1289 verified8131_1289 (
    PriceSearch.Saved.insert state8131_1290 verified8131_1290 (
    PriceSearch.Saved.insert state8131_1291 verified8131_1291 (
    PriceSearch.Saved.insert state8131_1292 verified8131_1292 (
    PriceSearch.Saved.insert state8131_1293 verified8131_1293 (
    PriceSearch.Saved.insert state8131_1294 verified8131_1294 (
    PriceSearch.Saved.insert state8131_1295 verified8131_1295 (
    PriceSearch.Saved.insert state8131_1296 verified8131_1296 (
    PriceSearch.Saved.insert state8131_1297 verified8131_1297 (
    PriceSearch.Saved.insert state8131_1298 verified8131_1298 (
    PriceSearch.Saved.insert state8131_1299 verified8131_1299 (
    PriceSearch.Saved.insert state8131_1300 verified8131_1300 (
    PriceSearch.Saved.insert state8131_1301 verified8131_1301 (
    PriceSearch.Saved.insert state8131_1302 verified8131_1302 (
    PriceSearch.Saved.insert state8131_1303 verified8131_1303 (
    PriceSearch.Saved.insert state8131_1304 verified8131_1304 (
    PriceSearch.Saved.insert state8131_1305 verified8131_1305 (
    PriceSearch.Saved.insert state8131_1306 verified8131_1306 (
    PriceSearch.Saved.insert state8131_1307 verified8131_1307 (
    PriceSearch.Saved.insert state8131_1308 verified8131_1308 (
    PriceSearch.Saved.insert state8131_1309 verified8131_1309 (
    PriceSearch.Saved.insert state8131_1310 verified8131_1310 (
    PriceSearch.Saved.insert state8131_1311 verified8131_1311 (
    PriceSearch.Saved.insert state8131_1312 verified8131_1312 (
    PriceSearch.Saved.insert state8131_1313 verified8131_1313 (
    PriceSearch.Saved.insert state8131_1314 verified8131_1314 (
    PriceSearch.Saved.insert state8131_1315 verified8131_1315 (
    PriceSearch.Saved.insert state8131_1316 verified8131_1316 (
    PriceSearch.Saved.insert state8131_1317 verified8131_1317 (
    PriceSearch.Saved.insert state8131_1318 verified8131_1318 (
    PriceSearch.Saved.insert state8131_1319 verified8131_1319 (
    PriceSearch.Saved.insert state8131_1320 verified8131_1320 (
    PriceSearch.Saved.insert state8131_1321 verified8131_1321 (
    PriceSearch.Saved.insert state8131_1322 verified8131_1322 (
    PriceSearch.Saved.insert state8131_1323 verified8131_1323 (
    PriceSearch.Saved.insert state8131_1324 verified8131_1324 (
    PriceSearch.Saved.insert state8131_1325 verified8131_1325 (
    PriceSearch.Saved.insert state8131_1326 verified8131_1326 (
    PriceSearch.Saved.insert state8131_1327 verified8131_1327 (
    PriceSearch.Saved.insert state8131_1328 verified8131_1328 (
    PriceSearch.Saved.insert state8131_1329 verified8131_1329 (
    PriceSearch.Saved.insert state8131_1330 verified8131_1330 (
    PriceSearch.Saved.insert state8131_1331 verified8131_1331 (
    PriceSearch.Saved.insert state8131_1332 verified8131_1332 (
    PriceSearch.Saved.insert state8131_1333 verified8131_1333 (
    PriceSearch.Saved.insert state8131_1334 verified8131_1334 (
    PriceSearch.Saved.insert state8131_1335 verified8131_1335 (
    PriceSearch.Saved.insert state8131_1336 verified8131_1336 (
    PriceSearch.Saved.insert state8131_1337 verified8131_1337 (
    PriceSearch.Saved.insert state8131_1338 verified8131_1338 (
    PriceSearch.Saved.insert state8131_1339 verified8131_1339 (
    PriceSearch.Saved.insert state8131_1340 verified8131_1340 (
    PriceSearch.Saved.insert state8131_1341 verified8131_1341 (
    PriceSearch.Saved.insert state8131_1342 verified8131_1342 (
    PriceSearch.Saved.insert state8131_1343 verified8131_1343 (
    PriceSearch.Saved.insert state8131_1344 verified8131_1344 (
    PriceSearch.Saved.insert state8131_1345 verified8131_1345 (
    PriceSearch.Saved.insert state8131_1346 verified8131_1346 (
    PriceSearch.Saved.insert state8131_1347 verified8131_1347 (
    PriceSearch.Saved.insert state8131_1348 verified8131_1348 (
    PriceSearch.Saved.empty ledger8131 ranks8131))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8131_1349 : state8131_1349.Tested ledger8131 ranks8131 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8131_ok saved8131_1349 state8131_1349 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
