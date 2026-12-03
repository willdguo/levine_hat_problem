import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow8227_02

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state8227_1344 : PriceSearch.SearchPosition := ⟨7,10,[(1,8,1)],[0,2,3,4,5,6,7],103821312⟩

theorem verified8227_1344 : state8227_1344.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1344 (by kernel_check_true)

def state8227_1345 : PriceSearch.SearchPosition := ⟨7,10,[(1,3,6)],[0,2,3,4,5,6,7],102653952⟩

theorem verified8227_1345 : state8227_1345.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromRack _ ledger8227 ranks8227 rack8227_ok state8227_1345 (by kernel_check_true)

def state8227_1346 : PriceSearch.SearchPosition := ledger8227.rootPosition

private def saved8227_1346 : PriceSearch.Saved ledger8227 ranks8227 :=
  PriceSearch.Saved.insert state8227_1257 verified8227_1257 (
    PriceSearch.Saved.insert state8227_1258 verified8227_1258 (
    PriceSearch.Saved.insert state8227_1259 verified8227_1259 (
    PriceSearch.Saved.insert state8227_1260 verified8227_1260 (
    PriceSearch.Saved.insert state8227_1261 verified8227_1261 (
    PriceSearch.Saved.insert state8227_1262 verified8227_1262 (
    PriceSearch.Saved.insert state8227_1263 verified8227_1263 (
    PriceSearch.Saved.insert state8227_1264 verified8227_1264 (
    PriceSearch.Saved.insert state8227_1265 verified8227_1265 (
    PriceSearch.Saved.insert state8227_1266 verified8227_1266 (
    PriceSearch.Saved.insert state8227_1267 verified8227_1267 (
    PriceSearch.Saved.insert state8227_1268 verified8227_1268 (
    PriceSearch.Saved.insert state8227_1269 verified8227_1269 (
    PriceSearch.Saved.insert state8227_1270 verified8227_1270 (
    PriceSearch.Saved.insert state8227_1271 verified8227_1271 (
    PriceSearch.Saved.insert state8227_1272 verified8227_1272 (
    PriceSearch.Saved.insert state8227_1273 verified8227_1273 (
    PriceSearch.Saved.insert state8227_1274 verified8227_1274 (
    PriceSearch.Saved.insert state8227_1275 verified8227_1275 (
    PriceSearch.Saved.insert state8227_1276 verified8227_1276 (
    PriceSearch.Saved.insert state8227_1277 verified8227_1277 (
    PriceSearch.Saved.insert state8227_1278 verified8227_1278 (
    PriceSearch.Saved.insert state8227_1279 verified8227_1279 (
    PriceSearch.Saved.insert state8227_1280 verified8227_1280 (
    PriceSearch.Saved.insert state8227_1281 verified8227_1281 (
    PriceSearch.Saved.insert state8227_1282 verified8227_1282 (
    PriceSearch.Saved.insert state8227_1283 verified8227_1283 (
    PriceSearch.Saved.insert state8227_1284 verified8227_1284 (
    PriceSearch.Saved.insert state8227_1285 verified8227_1285 (
    PriceSearch.Saved.insert state8227_1286 verified8227_1286 (
    PriceSearch.Saved.insert state8227_1287 verified8227_1287 (
    PriceSearch.Saved.insert state8227_1288 verified8227_1288 (
    PriceSearch.Saved.insert state8227_1289 verified8227_1289 (
    PriceSearch.Saved.insert state8227_1290 verified8227_1290 (
    PriceSearch.Saved.insert state8227_1291 verified8227_1291 (
    PriceSearch.Saved.insert state8227_1292 verified8227_1292 (
    PriceSearch.Saved.insert state8227_1293 verified8227_1293 (
    PriceSearch.Saved.insert state8227_1294 verified8227_1294 (
    PriceSearch.Saved.insert state8227_1295 verified8227_1295 (
    PriceSearch.Saved.insert state8227_1296 verified8227_1296 (
    PriceSearch.Saved.insert state8227_1297 verified8227_1297 (
    PriceSearch.Saved.insert state8227_1298 verified8227_1298 (
    PriceSearch.Saved.insert state8227_1299 verified8227_1299 (
    PriceSearch.Saved.insert state8227_1300 verified8227_1300 (
    PriceSearch.Saved.insert state8227_1301 verified8227_1301 (
    PriceSearch.Saved.insert state8227_1302 verified8227_1302 (
    PriceSearch.Saved.insert state8227_1303 verified8227_1303 (
    PriceSearch.Saved.insert state8227_1304 verified8227_1304 (
    PriceSearch.Saved.insert state8227_1305 verified8227_1305 (
    PriceSearch.Saved.insert state8227_1306 verified8227_1306 (
    PriceSearch.Saved.insert state8227_1307 verified8227_1307 (
    PriceSearch.Saved.insert state8227_1308 verified8227_1308 (
    PriceSearch.Saved.insert state8227_1309 verified8227_1309 (
    PriceSearch.Saved.insert state8227_1310 verified8227_1310 (
    PriceSearch.Saved.insert state8227_1311 verified8227_1311 (
    PriceSearch.Saved.insert state8227_1312 verified8227_1312 (
    PriceSearch.Saved.insert state8227_1313 verified8227_1313 (
    PriceSearch.Saved.insert state8227_1314 verified8227_1314 (
    PriceSearch.Saved.insert state8227_1315 verified8227_1315 (
    PriceSearch.Saved.insert state8227_1316 verified8227_1316 (
    PriceSearch.Saved.insert state8227_1317 verified8227_1317 (
    PriceSearch.Saved.insert state8227_1318 verified8227_1318 (
    PriceSearch.Saved.insert state8227_1319 verified8227_1319 (
    PriceSearch.Saved.insert state8227_1320 verified8227_1320 (
    PriceSearch.Saved.insert state8227_1321 verified8227_1321 (
    PriceSearch.Saved.insert state8227_1322 verified8227_1322 (
    PriceSearch.Saved.insert state8227_1323 verified8227_1323 (
    PriceSearch.Saved.insert state8227_1324 verified8227_1324 (
    PriceSearch.Saved.insert state8227_1325 verified8227_1325 (
    PriceSearch.Saved.insert state8227_1326 verified8227_1326 (
    PriceSearch.Saved.insert state8227_1327 verified8227_1327 (
    PriceSearch.Saved.insert state8227_1328 verified8227_1328 (
    PriceSearch.Saved.insert state8227_1329 verified8227_1329 (
    PriceSearch.Saved.insert state8227_1330 verified8227_1330 (
    PriceSearch.Saved.insert state8227_1331 verified8227_1331 (
    PriceSearch.Saved.insert state8227_1332 verified8227_1332 (
    PriceSearch.Saved.insert state8227_1333 verified8227_1333 (
    PriceSearch.Saved.insert state8227_1334 verified8227_1334 (
    PriceSearch.Saved.insert state8227_1335 verified8227_1335 (
    PriceSearch.Saved.insert state8227_1336 verified8227_1336 (
    PriceSearch.Saved.insert state8227_1337 verified8227_1337 (
    PriceSearch.Saved.insert state8227_1338 verified8227_1338 (
    PriceSearch.Saved.insert state8227_1339 verified8227_1339 (
    PriceSearch.Saved.insert state8227_1340 verified8227_1340 (
    PriceSearch.Saved.insert state8227_1341 verified8227_1341 (
    PriceSearch.Saved.insert state8227_1342 verified8227_1342 (
    PriceSearch.Saved.insert state8227_1343 verified8227_1343 (
    PriceSearch.Saved.insert state8227_1344 verified8227_1344 (
    PriceSearch.Saved.insert state8227_1345 verified8227_1345 (
    PriceSearch.Saved.empty ledger8227 ranks8227)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem verified8227_1346 : state8227_1346.Tested ledger8227 ranks8227 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack8227_ok saved8227_1346 state8227_1346 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
