import Levine.BookPairRankedSearch
import Levine.Quotient.CensusBoolean
import Levine.BookPairPriceCheckParts.GroupedRow0001_04

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2240 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,9)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2240 : state0001_2240.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2240 (by kernel_check_true)

def state0001_2241 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,5)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2241 : state0001_2241.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2241 (by kernel_check_true)

def state0001_2242 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,6)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2242 : state0001_2242.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2242 (by kernel_check_true)

def state0001_2243 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,8)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2243 : state0001_2243.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2243 (by kernel_check_true)

def state0001_2244 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,4)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2244 : state0001_2244.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2244 (by kernel_check_true)

def state0001_2245 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,3)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2245 : state0001_2245.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2245 (by kernel_check_true)

def state0001_2246 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,8)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2246 : state0001_2246.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2246 (by kernel_check_true)

def state0001_2247 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,9)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2247 : state0001_2247.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2247 (by kernel_check_true)

def state0001_2248 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,8)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2248 : state0001_2248.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2248 (by kernel_check_true)

def state0001_2249 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,9)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2249 : state0001_2249.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2249 (by kernel_check_true)

def state0001_2250 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,7,3)],[0,2,4,5,6,7],277512192⟩

theorem verified0001_2250 : state0001_2250.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2250 (by kernel_check_true)

def state0001_2251 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,7,4)],[0,2,4,5,6,7],277512192⟩

theorem verified0001_2251 : state0001_2251.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2251 (by kernel_check_true)

def state0001_2252 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,5,7)],[0,2,4,5,6,7],273580032⟩

theorem verified0001_2252 : state0001_2252.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2252 (by kernel_check_true)

def state0001_2253 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,6,7)],[0,2,4,5,6,7],273580032⟩

theorem verified0001_2253 : state0001_2253.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2253 (by kernel_check_true)

def state0001_2254 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,1)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2254 : state0001_2254.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2254 (by kernel_check_true)

def state0001_2255 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,1)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2255 : state0001_2255.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2255 (by kernel_check_true)

def state0001_2256 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,8,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2256 : state0001_2256.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2256 (by kernel_check_true)

def state0001_2257 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,9,1)],[0,2,4,5,6,7],299630592⟩

theorem verified0001_2257 : state0001_2257.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2257 (by kernel_check_true)

def state0001_2258 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,3,5)],[0,2,4,5,6,7],273580032⟩

theorem verified0001_2258 : state0001_2258.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2258 (by kernel_check_true)

def state0001_2259 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,9),(1,4,6)],[0,2,4,5,6,7],273580032⟩

theorem verified0001_2259 : state0001_2259.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2259 (by kernel_check_true)

def state0001_2260 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,5),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],867827712⟩

theorem verified0001_2260 : state0001_2260.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2260 (by kernel_check_true)

def state0001_2261 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,5),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],821133312⟩

theorem verified0001_2261 : state0001_2261.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2261 (by kernel_check_true)

def state0001_2262 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,5),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],819658752⟩

theorem verified0001_2262 : state0001_2262.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2262 (by kernel_check_true)

def state0001_2263 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,5),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],818675712⟩

theorem verified0001_2263 : state0001_2263.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2263 (by kernel_check_true)

def state0001_2264 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,5),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],818675712⟩

theorem verified0001_2264 : state0001_2264.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2264 (by kernel_check_true)

def state0001_2265 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,2)],[0,4,5,6,7],654508032⟩

private def saved0001_2265 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2260 verified0001_2260 (
    PriceSearch.Saved.insert state0001_2261 verified0001_2261 (
    PriceSearch.Saved.insert state0001_2262 verified0001_2262 (
    PriceSearch.Saved.insert state0001_2263 verified0001_2263 (
    PriceSearch.Saved.insert state0001_2264 verified0001_2264 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_2265 : state0001_2265.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2265 state0001_2265 (by kernel_check_true)

def state0001_2266 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,3)],[0,4,5,6,7],595525632⟩

theorem verified0001_2266 : state0001_2266.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2266 (by kernel_check_true)

def state0001_2267 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,5),(1,0,2),(2,1,10)],[0,4,5,6,7],591101952⟩

theorem verified0001_2267 : state0001_2267.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2267 (by kernel_check_true)

def state0001_2268 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,5)],[0,4,5,6,7],592576512⟩

theorem verified0001_2268 : state0001_2268.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2268 (by kernel_check_true)

def state0001_2269 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,8)],[0,4,5,6,7],587661312⟩

theorem verified0001_2269 : state0001_2269.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2269 (by kernel_check_true)

def state0001_2270 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,9)],[0,4,5,6,7],587661312⟩

theorem verified0001_2270 : state0001_2270.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2270 (by kernel_check_true)

def state0001_2271 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,6)],[0,4,5,6,7],590610432⟩

theorem verified0001_2271 : state0001_2271.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2271 (by kernel_check_true)

def state0001_2272 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,4)],[0,4,5,6,7],595525632⟩

theorem verified0001_2272 : state0001_2272.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2272 (by kernel_check_true)

def state0001_2273 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,7)],[0,4,5,6,7],581763072⟩

theorem verified0001_2273 : state0001_2273.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2273 (by kernel_check_true)

def state0001_2274 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,5),(1,0,2),(2,10,2)],[0,4,5,6,7],546865152⟩

theorem verified0001_2274 : state0001_2274.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2274 (by kernel_check_true)

def state0001_2275 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,1,0)],[0,4,5,6,7],550305792⟩

theorem verified0001_2275 : state0001_2275.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2275 (by kernel_check_true)

def state0001_2276 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,2),(2,4,2)],[0,4,5,6,7],536543232⟩

theorem verified0001_2276 : state0001_2276.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2276 (by kernel_check_true)

def state0001_2277 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,3),(2,1,3)],[0,4,5,6,7],602406912⟩

theorem verified0001_2277 : state0001_2277.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2277 (by kernel_check_true)

def state0001_2278 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,3),(2,1,2)],[0,4,5,6,7],595525632⟩

theorem verified0001_2278 : state0001_2278.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2278 (by kernel_check_true)

def state0001_2279 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,4),(2,1,2)],[0,4,5,6,7],595525632⟩

theorem verified0001_2279 : state0001_2279.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2279 (by kernel_check_true)

def state0001_2280 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,5),(1,0,10),(2,1,10)],[0,4,5,6,7],593559552⟩

theorem verified0001_2280 : state0001_2280.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2280 (by kernel_check_true)

def state0001_2281 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,5),(1,0,10),(2,1,2)],[0,4,5,6,7],591101952⟩

theorem verified0001_2281 : state0001_2281.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2281 (by kernel_check_true)

def state0001_2282 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,5),(1,0,10),(2,1,11)],[0,4,5,6,7],560627712⟩

theorem verified0001_2282 : state0001_2282.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2282 (by kernel_check_true)

def state0001_2283 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,5),(1,0,10),(2,1,3)],[0,4,5,6,7],565051392⟩

theorem verified0001_2283 : state0001_2283.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2283 (by kernel_check_true)

def state0001_2284 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,8),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2284 : state0001_2284.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2284 (by kernel_check_true)

def state0001_2285 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,8),(2,1,8)],[0,4,5,6,7],586678272⟩

theorem verified0001_2285 : state0001_2285.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2285 (by kernel_check_true)

def state0001_2286 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,9),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2286 : state0001_2286.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2286 (by kernel_check_true)

def state0001_2287 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,9),(2,1,9)],[0,4,5,6,7],586678272⟩

theorem verified0001_2287 : state0001_2287.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2287 (by kernel_check_true)

def state0001_2288 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,5),(2,1,2)],[0,4,5,6,7],592576512⟩

theorem verified0001_2288 : state0001_2288.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2288 (by kernel_check_true)

def state0001_2289 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,5),(1,0,6),(2,1,2)],[0,4,5,6,7],590610432⟩

theorem verified0001_2289 : state0001_2289.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2289 (by kernel_check_true)

def state0001_2290 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,7)],[0,2,4,5,6,7],377290752⟩

theorem verified0001_2290 : state0001_2290.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2290 (by kernel_check_true)

def state0001_2291 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,2)],[0,2,4,5,6,7],416612352⟩

private def saved0001_2291 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2265 verified0001_2265 (
    PriceSearch.Saved.insert state0001_2266 verified0001_2266 (
    PriceSearch.Saved.insert state0001_2267 verified0001_2267 (
    PriceSearch.Saved.insert state0001_2268 verified0001_2268 (
    PriceSearch.Saved.insert state0001_2269 verified0001_2269 (
    PriceSearch.Saved.insert state0001_2270 verified0001_2270 (
    PriceSearch.Saved.insert state0001_2271 verified0001_2271 (
    PriceSearch.Saved.insert state0001_2272 verified0001_2272 (
    PriceSearch.Saved.insert state0001_2273 verified0001_2273 (
    PriceSearch.Saved.insert state0001_2274 verified0001_2274 (
    PriceSearch.Saved.insert state0001_2275 verified0001_2275 (
    PriceSearch.Saved.insert state0001_2276 verified0001_2276 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_2291 : state0001_2291.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2291 state0001_2291 (by kernel_check_true)

def state0001_2292 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,3)],[0,2,4,5,6,7],392036352⟩

private def saved0001_2292 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2277 verified0001_2277 (
    PriceSearch.Saved.insert state0001_2278 verified0001_2278 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2292 : state0001_2292.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2292 state0001_2292 (by kernel_check_true)

def state0001_2293 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,0,10)],[0,2,4,5,6,7],386629632⟩

private def saved0001_2293 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2280 verified0001_2280 (
    PriceSearch.Saved.insert state0001_2281 verified0001_2281 (
    PriceSearch.Saved.insert state0001_2282 verified0001_2282 (
    PriceSearch.Saved.insert state0001_2283 verified0001_2283 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_2293 : state0001_2293.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2293 state0001_2293 (by kernel_check_true)

def state0001_2294 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,6)],[0,2,4,5,6,7],380239872⟩

private def saved0001_2294 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2289 verified0001_2289 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2294 : state0001_2294.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2294 state0001_2294 (by kernel_check_true)

def state0001_2295 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,4)],[0,2,4,5,6,7],392036352⟩

private def saved0001_2295 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2279 verified0001_2279 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2295 : state0001_2295.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2295 state0001_2295 (by kernel_check_true)

def state0001_2296 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,5)],[0,2,4,5,6,7],370409472⟩

private def saved0001_2296 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2288 verified0001_2288 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2296 : state0001_2296.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2296 state0001_2296 (by kernel_check_true)

def state0001_2297 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,8)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2297 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2284 verified0001_2284 (
    PriceSearch.Saved.insert state0001_2285 verified0001_2285 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2297 : state0001_2297.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2297 state0001_2297 (by kernel_check_true)

def state0001_2298 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,9)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2298 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2286 verified0001_2286 (
    PriceSearch.Saved.insert state0001_2287 verified0001_2287 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2298 : state0001_2298.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2298 state0001_2298 (by kernel_check_true)

def state0001_2299 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,0,1)],[0,2,4,5,6,7],379256832⟩

theorem verified0001_2299 : state0001_2299.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2299 (by kernel_check_true)

def state0001_2300 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,2)],[0,2,4,5,6,7],317816832⟩

theorem verified0001_2300 : state0001_2300.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2300 (by kernel_check_true)

def state0001_2301 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,1,2)],[0,2,4,5,6,7],294715392⟩

theorem verified0001_2301 : state0001_2301.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2301 (by kernel_check_true)

def state0001_2302 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,5,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0001_2302 : state0001_2302.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2302 (by kernel_check_true)

def state0001_2303 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_2303 : state0001_2303.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2303 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2304 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_2304 : state0001_2304.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2304 (by kernel_check_true)

def state0001_2305 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,4,2)],[0,2,4,5,6,7],306511872⟩

theorem verified0001_2305 : state0001_2305.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2305 (by kernel_check_true)

def state0001_2306 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,2)],[0,2,4,5,6,7],306511872⟩

theorem verified0001_2306 : state0001_2306.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2306 (by kernel_check_true)

def state0001_2307 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,6,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0001_2307 : state0001_2307.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2307 (by kernel_check_true)

def state0001_2308 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,7,2)],[0,2,4,5,6,7],304545792⟩

theorem verified0001_2308 : state0001_2308.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2308 (by kernel_check_true)

def state0001_2309 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,5),(1,10,11)],[0,2,4,5,6,7],277266432⟩

theorem verified0001_2309 : state0001_2309.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2309 (by kernel_check_true)

def state0001_2310 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,1,3)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2310 : state0001_2310.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2310 (by kernel_check_true)

def state0001_2311 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,1,4)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2311 : state0001_2311.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2311 (by kernel_check_true)

def state0001_2312 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,1,10)],[0,2,4,5,6,7],262766592⟩

theorem verified0001_2312 : state0001_2312.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2312 (by kernel_check_true)

def state0001_2313 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,7)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_2313 : state0001_2313.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2313 (by kernel_check_true)

def state0001_2314 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,5)],[0,2,4,5,6,7],276529152⟩

theorem verified0001_2314 : state0001_2314.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2314 (by kernel_check_true)

def state0001_2315 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,6)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2315 : state0001_2315.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2315 (by kernel_check_true)

def state0001_2316 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,3)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2316 : state0001_2316.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2316 (by kernel_check_true)

def state0001_2317 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,4)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2317 : state0001_2317.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2317 (by kernel_check_true)

def state0001_2318 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,8)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2318 : state0001_2318.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2318 (by kernel_check_true)

def state0001_2319 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,9)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2319 : state0001_2319.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2319 (by kernel_check_true)

def state0001_2320 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,8,10)],[0,2,4,5,6,7],275054592⟩

theorem verified0001_2320 : state0001_2320.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2320 (by kernel_check_true)

def state0001_2321 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,9,10)],[0,2,4,5,6,7],275054592⟩

theorem verified0001_2321 : state0001_2321.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2321 (by kernel_check_true)

def state0001_2322 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,3,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_2322 : state0001_2322.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2322 (by kernel_check_true)

def state0001_2323 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,4,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_2323 : state0001_2323.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2323 (by kernel_check_true)

def state0001_2324 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,5,10)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_2324 : state0001_2324.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2324 (by kernel_check_true)

def state0001_2325 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,7,10)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2325 : state0001_2325.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2325 (by kernel_check_true)

def state0001_2326 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,1,8)],[0,2,4,5,6,7],260308992⟩

theorem verified0001_2326 : state0001_2326.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2326 (by kernel_check_true)

def state0001_2327 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,1,9)],[0,2,4,5,6,7],260308992⟩

theorem verified0001_2327 : state0001_2327.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2327 (by kernel_check_true)

def state0001_2328 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,1,5)],[0,2,4,5,6,7],262275072⟩

theorem verified0001_2328 : state0001_2328.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2328 (by kernel_check_true)

def state0001_2329 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,1,6)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2329 : state0001_2329.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2329 (by kernel_check_true)

def state0001_2330 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,10,1)],[0,2,4,5,6,7],291766272⟩

theorem verified0001_2330 : state0001_2330.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2330 (by kernel_check_true)

def state0001_2331 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,4)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2331 : state0001_2331.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2331 (by kernel_check_true)

def state0001_2332 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,4,3)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2332 : state0001_2332.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2332 (by kernel_check_true)

def state0001_2333 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,7)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2333 : state0001_2333.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2333 (by kernel_check_true)

def state0001_2334 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,7)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2334 : state0001_2334.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2334 (by kernel_check_true)

def state0001_2335 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,5)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2335 : state0001_2335.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2335 (by kernel_check_true)

def state0001_2336 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,4,6)],[0,2,4,5,6,7],274071552⟩

theorem verified0001_2336 : state0001_2336.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2336 (by kernel_check_true)

def state0001_2337 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,3)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2337 : state0001_2337.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2337 (by kernel_check_true)

def state0001_2338 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,4)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2338 : state0001_2338.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2338 (by kernel_check_true)

def state0001_2339 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,3)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2339 : state0001_2339.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2339 (by kernel_check_true)

def state0001_2340 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,4)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2340 : state0001_2340.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2340 (by kernel_check_true)

def state0001_2341 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,4,5)],[0,2,4,5,6,7],266207232⟩

theorem verified0001_2341 : state0001_2341.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2341 (by kernel_check_true)

def state0001_2342 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,5)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2342 : state0001_2342.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2342 (by kernel_check_true)

def state0001_2343 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,6)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_2343 : state0001_2343.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2343 (by kernel_check_true)

def state0001_2344 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,9)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2344 : state0001_2344.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2344 (by kernel_check_true)

def state0001_2345 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,5)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2345 : state0001_2345.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2345 (by kernel_check_true)

def state0001_2346 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,6)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_2346 : state0001_2346.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2346 (by kernel_check_true)

def state0001_2347 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,8)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2347 : state0001_2347.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2347 (by kernel_check_true)

def state0001_2348 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,5,3)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2348 : state0001_2348.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2348 (by kernel_check_true)

def state0001_2349 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,6,4)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2349 : state0001_2349.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2349 (by kernel_check_true)

def state0001_2350 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,5),(1,6,10)],[0,2,4,5,6,7],269647872⟩

theorem verified0001_2350 : state0001_2350.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2350 (by kernel_check_true)

def state0001_2351 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,5,4)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_2351 : state0001_2351.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2351 (by kernel_check_true)

def state0001_2352 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,6,3)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2352 : state0001_2352.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2352 (by kernel_check_true)

def state0001_2353 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,5,8)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2353 : state0001_2353.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2353 (by kernel_check_true)

def state0001_2354 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,5,9)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2354 : state0001_2354.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2354 (by kernel_check_true)

def state0001_2355 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,7,3)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2355 : state0001_2355.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2355 (by kernel_check_true)

def state0001_2356 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,7,4)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2356 : state0001_2356.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2356 (by kernel_check_true)

def state0001_2357 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2357 : state0001_2357.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2357 (by kernel_check_true)

def state0001_2358 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,4,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2358 : state0001_2358.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2358 (by kernel_check_true)

def state0001_2359 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,8,1)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2359 : state0001_2359.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2359 (by kernel_check_true)

def state0001_2360 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,9,1)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2360 : state0001_2360.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2360 (by kernel_check_true)

def state0001_2361 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,6)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2361 : state0001_2361.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2361 (by kernel_check_true)

def state0001_2362 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,7)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2362 : state0001_2362.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2362 (by kernel_check_true)

def state0001_2363 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,8)],[0,2,4,5,6,7],270630912⟩

theorem verified0001_2363 : state0001_2363.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2363 (by kernel_check_true)

def state0001_2364 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,3,9)],[0,2,4,5,6,7],270630912⟩

theorem verified0001_2364 : state0001_2364.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2364 (by kernel_check_true)

def state0001_2365 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,4,7)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2365 : state0001_2365.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2365 (by kernel_check_true)

def state0001_2366 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,5),(1,4,8)],[0,2,4,5,6,7],270630912⟩

theorem verified0001_2366 : state0001_2366.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2366 (by kernel_check_true)

def state0001_2367 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,6),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],867827712⟩

theorem verified0001_2367 : state0001_2367.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2367 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2368 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,6),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],822116352⟩

theorem verified0001_2368 : state0001_2368.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2368 (by kernel_check_true)

def state0001_2369 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,6),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],819658752⟩

theorem verified0001_2369 : state0001_2369.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2369 (by kernel_check_true)

def state0001_2370 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,6),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],818675712⟩

theorem verified0001_2370 : state0001_2370.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2370 (by kernel_check_true)

def state0001_2371 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,6),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],818675712⟩

theorem verified0001_2371 : state0001_2371.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2371 (by kernel_check_true)

def state0001_2372 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,2)],[0,4,5,6,7],654508032⟩

private def saved0001_2372 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2367 verified0001_2367 (
    PriceSearch.Saved.insert state0001_2368 verified0001_2368 (
    PriceSearch.Saved.insert state0001_2369 verified0001_2369 (
    PriceSearch.Saved.insert state0001_2370 verified0001_2370 (
    PriceSearch.Saved.insert state0001_2371 verified0001_2371 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_2372 : state0001_2372.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2372 state0001_2372 (by kernel_check_true)

def state0001_2373 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,3)],[0,4,5,6,7],595525632⟩

theorem verified0001_2373 : state0001_2373.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2373 (by kernel_check_true)

def state0001_2374 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,6),(1,0,2),(2,1,10)],[0,4,5,6,7],591101952⟩

theorem verified0001_2374 : state0001_2374.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2374 (by kernel_check_true)

def state0001_2375 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,6)],[0,4,5,6,7],592576512⟩

theorem verified0001_2375 : state0001_2375.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2375 (by kernel_check_true)

def state0001_2376 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,8)],[0,4,5,6,7],587661312⟩

theorem verified0001_2376 : state0001_2376.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2376 (by kernel_check_true)

def state0001_2377 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,9)],[0,4,5,6,7],587661312⟩

theorem verified0001_2377 : state0001_2377.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2377 (by kernel_check_true)

def state0001_2378 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,5)],[0,4,5,6,7],590610432⟩

theorem verified0001_2378 : state0001_2378.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2378 (by kernel_check_true)

def state0001_2379 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,4)],[0,4,5,6,7],595525632⟩

theorem verified0001_2379 : state0001_2379.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2379 (by kernel_check_true)

def state0001_2380 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,7)],[0,4,5,6,7],581763072⟩

theorem verified0001_2380 : state0001_2380.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2380 (by kernel_check_true)

def state0001_2381 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,6),(1,0,2),(2,10,2)],[0,4,5,6,7],546865152⟩

theorem verified0001_2381 : state0001_2381.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2381 (by kernel_check_true)

def state0001_2382 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,1,0)],[0,4,5,6,7],550305792⟩

theorem verified0001_2382 : state0001_2382.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2382 (by kernel_check_true)

def state0001_2383 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,2),(2,4,2)],[0,4,5,6,7],536543232⟩

theorem verified0001_2383 : state0001_2383.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2383 (by kernel_check_true)

def state0001_2384 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,3),(2,1,3)],[0,4,5,6,7],602406912⟩

theorem verified0001_2384 : state0001_2384.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2384 (by kernel_check_true)

def state0001_2385 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,3),(2,1,2)],[0,4,5,6,7],595525632⟩

theorem verified0001_2385 : state0001_2385.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2385 (by kernel_check_true)

def state0001_2386 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,4),(2,1,2)],[0,4,5,6,7],595525632⟩

theorem verified0001_2386 : state0001_2386.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2386 (by kernel_check_true)

def state0001_2387 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,6),(1,0,10),(2,1,10)],[0,4,5,6,7],593559552⟩

theorem verified0001_2387 : state0001_2387.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2387 (by kernel_check_true)

def state0001_2388 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,6),(1,0,10),(2,1,2)],[0,4,5,6,7],591101952⟩

theorem verified0001_2388 : state0001_2388.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2388 (by kernel_check_true)

def state0001_2389 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,6),(1,0,10),(2,1,11)],[0,4,5,6,7],560627712⟩

theorem verified0001_2389 : state0001_2389.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2389 (by kernel_check_true)

def state0001_2390 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,6),(1,0,10),(2,1,3)],[0,4,5,6,7],565051392⟩

theorem verified0001_2390 : state0001_2390.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2390 (by kernel_check_true)

def state0001_2391 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,8),(2,1,8)],[0,4,5,6,7],586678272⟩

theorem verified0001_2391 : state0001_2391.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2391 (by kernel_check_true)

def state0001_2392 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,8),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2392 : state0001_2392.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2392 (by kernel_check_true)

def state0001_2393 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,9),(2,1,9)],[0,4,5,6,7],586678272⟩

theorem verified0001_2393 : state0001_2393.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2393 (by kernel_check_true)

def state0001_2394 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,9),(2,1,2)],[0,4,5,6,7],587661312⟩

theorem verified0001_2394 : state0001_2394.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2394 (by kernel_check_true)

def state0001_2395 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,5),(2,1,2)],[0,4,5,6,7],590610432⟩

theorem verified0001_2395 : state0001_2395.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2395 (by kernel_check_true)

def state0001_2396 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,6),(1,0,6),(2,1,2)],[0,4,5,6,7],592576512⟩

theorem verified0001_2396 : state0001_2396.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2396 (by kernel_check_true)

def state0001_2397 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,2)],[0,2,4,5,6,7],416612352⟩

private def saved0001_2397 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2372 verified0001_2372 (
    PriceSearch.Saved.insert state0001_2373 verified0001_2373 (
    PriceSearch.Saved.insert state0001_2374 verified0001_2374 (
    PriceSearch.Saved.insert state0001_2375 verified0001_2375 (
    PriceSearch.Saved.insert state0001_2376 verified0001_2376 (
    PriceSearch.Saved.insert state0001_2377 verified0001_2377 (
    PriceSearch.Saved.insert state0001_2378 verified0001_2378 (
    PriceSearch.Saved.insert state0001_2379 verified0001_2379 (
    PriceSearch.Saved.insert state0001_2380 verified0001_2380 (
    PriceSearch.Saved.insert state0001_2381 verified0001_2381 (
    PriceSearch.Saved.insert state0001_2382 verified0001_2382 (
    PriceSearch.Saved.insert state0001_2383 verified0001_2383 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_2397 : state0001_2397.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2397 state0001_2397 (by kernel_check_true)

def state0001_2398 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,5)],[0,2,4,5,6,7],380239872⟩

private def saved0001_2398 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2395 verified0001_2395 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2398 : state0001_2398.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2398 state0001_2398 (by kernel_check_true)

def state0001_2399 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,0,10)],[0,2,4,5,6,7],386629632⟩

private def saved0001_2399 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2387 verified0001_2387 (
    PriceSearch.Saved.insert state0001_2388 verified0001_2388 (
    PriceSearch.Saved.insert state0001_2389 verified0001_2389 (
    PriceSearch.Saved.insert state0001_2390 verified0001_2390 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_2399 : state0001_2399.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2399 state0001_2399 (by kernel_check_true)

def state0001_2400 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,3)],[0,2,4,5,6,7],392036352⟩

private def saved0001_2400 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2384 verified0001_2384 (
    PriceSearch.Saved.insert state0001_2385 verified0001_2385 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2400 : state0001_2400.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2400 state0001_2400 (by kernel_check_true)

def state0001_2401 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,7)],[0,2,4,5,6,7],377290752⟩

theorem verified0001_2401 : state0001_2401.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2401 (by kernel_check_true)

def state0001_2402 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,4)],[0,2,4,5,6,7],392036352⟩

private def saved0001_2402 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2386 verified0001_2386 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2402 : state0001_2402.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2402 state0001_2402 (by kernel_check_true)

def state0001_2403 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,6)],[0,2,4,5,6,7],370409472⟩

private def saved0001_2403 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2396 verified0001_2396 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2403 : state0001_2403.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2403 state0001_2403 (by kernel_check_true)

def state0001_2404 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,8)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2404 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2391 verified0001_2391 (
    PriceSearch.Saved.insert state0001_2392 verified0001_2392 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2404 : state0001_2404.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2404 state0001_2404 (by kernel_check_true)

def state0001_2405 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,9)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2405 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2393 verified0001_2393 (
    PriceSearch.Saved.insert state0001_2394 verified0001_2394 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2405 : state0001_2405.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2405 state0001_2405 (by kernel_check_true)

def state0001_2406 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,0,1)],[0,2,4,5,6,7],379256832⟩

theorem verified0001_2406 : state0001_2406.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2406 (by kernel_check_true)

def state0001_2407 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,2)],[0,2,4,5,6,7],317816832⟩

theorem verified0001_2407 : state0001_2407.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2407 (by kernel_check_true)

def state0001_2408 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,1,2)],[0,2,4,5,6,7],294715392⟩

theorem verified0001_2408 : state0001_2408.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2408 (by kernel_check_true)

def state0001_2409 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,6,2)],[0,2,4,5,6,7],315359232⟩

theorem verified0001_2409 : state0001_2409.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2409 (by kernel_check_true)

def state0001_2410 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_2410 : state0001_2410.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2410 (by kernel_check_true)

def state0001_2411 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,2)],[0,2,4,5,6,7],312410112⟩

theorem verified0001_2411 : state0001_2411.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2411 (by kernel_check_true)

def state0001_2412 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,4,2)],[0,2,4,5,6,7],306511872⟩

theorem verified0001_2412 : state0001_2412.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2412 (by kernel_check_true)

def state0001_2413 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,2)],[0,2,4,5,6,7],306511872⟩

theorem verified0001_2413 : state0001_2413.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2413 (by kernel_check_true)

def state0001_2414 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,5,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0001_2414 : state0001_2414.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2414 (by kernel_check_true)

def state0001_2415 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,7,2)],[0,2,4,5,6,7],304545792⟩

theorem verified0001_2415 : state0001_2415.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2415 (by kernel_check_true)

def state0001_2416 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,6),(1,10,11)],[0,2,4,5,6,7],277266432⟩

theorem verified0001_2416 : state0001_2416.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2416 (by kernel_check_true)

def state0001_2417 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,1,3)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2417 : state0001_2417.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2417 (by kernel_check_true)

def state0001_2418 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,1,4)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2418 : state0001_2418.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2418 (by kernel_check_true)

def state0001_2419 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,1,10)],[0,2,4,5,6,7],262766592⟩

theorem verified0001_2419 : state0001_2419.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2419 (by kernel_check_true)

def state0001_2420 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,7)],[0,2,4,5,6,7],282427392⟩

theorem verified0001_2420 : state0001_2420.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2420 (by kernel_check_true)

def state0001_2421 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,5)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2421 : state0001_2421.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2421 (by kernel_check_true)

def state0001_2422 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,6)],[0,2,4,5,6,7],276529152⟩

theorem verified0001_2422 : state0001_2422.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2422 (by kernel_check_true)

def state0001_2423 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,3)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2423 : state0001_2423.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2423 (by kernel_check_true)

def state0001_2424 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,4)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2424 : state0001_2424.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2424 (by kernel_check_true)

def state0001_2425 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,8)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2425 : state0001_2425.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2425 (by kernel_check_true)

def state0001_2426 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,9)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2426 : state0001_2426.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2426 (by kernel_check_true)

def state0001_2427 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,8,10)],[0,2,4,5,6,7],275054592⟩

theorem verified0001_2427 : state0001_2427.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2427 (by kernel_check_true)

def state0001_2428 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,9,10)],[0,2,4,5,6,7],275054592⟩

theorem verified0001_2428 : state0001_2428.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2428 (by kernel_check_true)

def state0001_2429 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,3,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_2429 : state0001_2429.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2429 (by kernel_check_true)

def state0001_2430 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,4,10)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_2430 : state0001_2430.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2430 (by kernel_check_true)

def state0001_2431 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,6,10)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_2431 : state0001_2431.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2431 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2432 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,7,10)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2432 : state0001_2432.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2432 (by kernel_check_true)

def state0001_2433 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,1,8)],[0,2,4,5,6,7],260308992⟩

theorem verified0001_2433 : state0001_2433.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2433 (by kernel_check_true)

def state0001_2434 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,1,9)],[0,2,4,5,6,7],260308992⟩

theorem verified0001_2434 : state0001_2434.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2434 (by kernel_check_true)

def state0001_2435 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,1,5)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2435 : state0001_2435.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2435 (by kernel_check_true)

def state0001_2436 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,1,6)],[0,2,4,5,6,7],262275072⟩

theorem verified0001_2436 : state0001_2436.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2436 (by kernel_check_true)

def state0001_2437 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,10,1)],[0,2,4,5,6,7],291766272⟩

theorem verified0001_2437 : state0001_2437.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2437 (by kernel_check_true)

def state0001_2438 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,4)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2438 : state0001_2438.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2438 (by kernel_check_true)

def state0001_2439 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,4,3)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2439 : state0001_2439.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2439 (by kernel_check_true)

def state0001_2440 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,7)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2440 : state0001_2440.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2440 (by kernel_check_true)

def state0001_2441 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,7)],[0,2,4,5,6,7],279478272⟩

theorem verified0001_2441 : state0001_2441.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2441 (by kernel_check_true)

def state0001_2442 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,5)],[0,2,4,5,6,7],274071552⟩

theorem verified0001_2442 : state0001_2442.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2442 (by kernel_check_true)

def state0001_2443 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,4,6)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2443 : state0001_2443.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2443 (by kernel_check_true)

def state0001_2444 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,3)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2444 : state0001_2444.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2444 (by kernel_check_true)

def state0001_2445 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,4)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2445 : state0001_2445.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2445 (by kernel_check_true)

def state0001_2446 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,3)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2446 : state0001_2446.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2446 (by kernel_check_true)

def state0001_2447 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,4)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2447 : state0001_2447.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2447 (by kernel_check_true)

def state0001_2448 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,6)],[0,2,4,5,6,7],266207232⟩

theorem verified0001_2448 : state0001_2448.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2448 (by kernel_check_true)

def state0001_2449 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,5)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_2449 : state0001_2449.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2449 (by kernel_check_true)

def state0001_2450 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,6)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2450 : state0001_2450.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2450 (by kernel_check_true)

def state0001_2451 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,9)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2451 : state0001_2451.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2451 (by kernel_check_true)

def state0001_2452 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,5)],[0,2,4,5,6,7],278986752⟩

theorem verified0001_2452 : state0001_2452.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2452 (by kernel_check_true)

def state0001_2453 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,6)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2453 : state0001_2453.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2453 (by kernel_check_true)

def state0001_2454 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,8)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2454 : state0001_2454.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2454 (by kernel_check_true)

def state0001_2455 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,5,3)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2455 : state0001_2455.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2455 (by kernel_check_true)

def state0001_2456 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,6,4)],[0,2,4,5,6,7],283901952⟩

theorem verified0001_2456 : state0001_2456.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2456 (by kernel_check_true)

def state0001_2457 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,6),(1,5,10)],[0,2,4,5,6,7],269647872⟩

theorem verified0001_2457 : state0001_2457.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2457 (by kernel_check_true)

def state0001_2458 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,5,4)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2458 : state0001_2458.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2458 (by kernel_check_true)

def state0001_2459 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,6,3)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_2459 : state0001_2459.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2459 (by kernel_check_true)

def state0001_2460 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,6,8)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2460 : state0001_2460.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2460 (by kernel_check_true)

def state0001_2461 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,6,9)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2461 : state0001_2461.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2461 (by kernel_check_true)

def state0001_2462 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,7,3)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2462 : state0001_2462.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2462 (by kernel_check_true)

def state0001_2463 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,7,4)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2463 : state0001_2463.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2463 (by kernel_check_true)

def state0001_2464 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2464 : state0001_2464.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2464 (by kernel_check_true)

def state0001_2465 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,4,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2465 : state0001_2465.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2465 (by kernel_check_true)

def state0001_2466 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,8,1)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2466 : state0001_2466.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2466 (by kernel_check_true)

def state0001_2467 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,9,1)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2467 : state0001_2467.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2467 (by kernel_check_true)

def state0001_2468 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,7)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2468 : state0001_2468.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2468 (by kernel_check_true)

def state0001_2469 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,8)],[0,2,4,5,6,7],270630912⟩

theorem verified0001_2469 : state0001_2469.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2469 (by kernel_check_true)

def state0001_2470 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,3,9)],[0,2,4,5,6,7],270630912⟩

theorem verified0001_2470 : state0001_2470.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2470 (by kernel_check_true)

def state0001_2471 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,4,5)],[0,2,4,5,6,7],272105472⟩

theorem verified0001_2471 : state0001_2471.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2471 (by kernel_check_true)

def state0001_2472 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,4,7)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2472 : state0001_2472.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2472 (by kernel_check_true)

def state0001_2473 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,6),(1,4,8)],[0,2,4,5,6,7],270630912⟩

theorem verified0001_2473 : state0001_2473.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2473 (by kernel_check_true)

def state0001_2474 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,7),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],867827712⟩

theorem verified0001_2474 : state0001_2474.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2474 (by kernel_check_true)

def state0001_2475 : PriceSearch.SearchPosition := ⟨4,11,[(3,0,7),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],821133312⟩

theorem verified0001_2475 : state0001_2475.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2475 (by kernel_check_true)

def state0001_2476 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,7),(1,0,2),(2,1,2),(4,1,0)],[0,5,6,7],819658752⟩

theorem verified0001_2476 : state0001_2476.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2476 (by kernel_check_true)

def state0001_2477 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,7),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],818675712⟩

theorem verified0001_2477 : state0001_2477.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2477 (by kernel_check_true)

def state0001_2478 : PriceSearch.SearchPosition := ⟨4,10,[(3,0,7),(1,0,2),(2,1,2),(4,1,9)],[0,5,6,7],818675712⟩

theorem verified0001_2478 : state0001_2478.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2478 (by kernel_check_true)

def state0001_2479 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,2)],[0,4,5,6,7],654508032⟩

private def saved0001_2479 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2474 verified0001_2474 (
    PriceSearch.Saved.insert state0001_2475 verified0001_2475 (
    PriceSearch.Saved.insert state0001_2476 verified0001_2476 (
    PriceSearch.Saved.insert state0001_2477 verified0001_2477 (
    PriceSearch.Saved.insert state0001_2478 verified0001_2478 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))

theorem verified0001_2479 : state0001_2479.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2479 state0001_2479 (by kernel_check_true)

def state0001_2480 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,3)],[0,4,5,6,7],595525632⟩

theorem verified0001_2480 : state0001_2480.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2480 (by kernel_check_true)

def state0001_2481 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,7),(1,0,2),(2,1,10)],[0,4,5,6,7],592084992⟩

theorem verified0001_2481 : state0001_2481.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2481 (by kernel_check_true)

def state0001_2482 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,7)],[0,4,5,6,7],592576512⟩

theorem verified0001_2482 : state0001_2482.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2482 (by kernel_check_true)

def state0001_2483 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,8)],[0,4,5,6,7],589627392⟩

theorem verified0001_2483 : state0001_2483.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2483 (by kernel_check_true)

def state0001_2484 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,9)],[0,4,5,6,7],589627392⟩

theorem verified0001_2484 : state0001_2484.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2484 (by kernel_check_true)

def state0001_2485 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,5)],[0,4,5,6,7],583729152⟩

theorem verified0001_2485 : state0001_2485.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2485 (by kernel_check_true)

def state0001_2486 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,4)],[0,4,5,6,7],595525632⟩

theorem verified0001_2486 : state0001_2486.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2486 (by kernel_check_true)

def state0001_2487 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,6)],[0,4,5,6,7],583729152⟩

theorem verified0001_2487 : state0001_2487.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2487 (by kernel_check_true)

def state0001_2488 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,7),(1,0,2),(2,10,2)],[0,4,5,6,7],546865152⟩

theorem verified0001_2488 : state0001_2488.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2488 (by kernel_check_true)

def state0001_2489 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,1,0)],[0,4,5,6,7],550305792⟩

theorem verified0001_2489 : state0001_2489.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2489 (by kernel_check_true)

def state0001_2490 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,2),(2,4,2)],[0,4,5,6,7],536543232⟩

theorem verified0001_2490 : state0001_2490.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2490 (by kernel_check_true)

def state0001_2491 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,3),(2,1,3)],[0,4,5,6,7],602406912⟩

theorem verified0001_2491 : state0001_2491.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2491 (by kernel_check_true)

def state0001_2492 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,3),(2,1,2)],[0,4,5,6,7],595525632⟩

theorem verified0001_2492 : state0001_2492.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2492 (by kernel_check_true)

def state0001_2493 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,4),(2,1,2)],[0,4,5,6,7],595525632⟩

theorem verified0001_2493 : state0001_2493.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2493 (by kernel_check_true)

def state0001_2494 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,7),(1,0,10),(2,1,10)],[0,4,5,6,7],593559552⟩

theorem verified0001_2494 : state0001_2494.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2494 (by kernel_check_true)

def state0001_2495 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,7),(1,0,10),(2,1,2)],[0,4,5,6,7],592084992⟩

theorem verified0001_2495 : state0001_2495.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2495 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2496 : PriceSearch.SearchPosition := ⟨5,11,[(3,0,7),(1,0,10),(2,1,3)],[0,4,5,6,7],566034432⟩

theorem verified0001_2496 : state0001_2496.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2496 (by kernel_check_true)

def state0001_2497 : PriceSearch.SearchPosition := ⟨5,12,[(3,0,7),(1,0,10),(2,1,11)],[0,4,5,6,7],561610752⟩

theorem verified0001_2497 : state0001_2497.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2497 (by kernel_check_true)

def state0001_2498 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,8),(2,1,8)],[0,4,5,6,7],591593472⟩

theorem verified0001_2498 : state0001_2498.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2498 (by kernel_check_true)

def state0001_2499 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,8),(2,1,2)],[0,4,5,6,7],589627392⟩

theorem verified0001_2499 : state0001_2499.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2499 (by kernel_check_true)

def state0001_2500 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,9),(2,1,9)],[0,4,5,6,7],591593472⟩

theorem verified0001_2500 : state0001_2500.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2500 (by kernel_check_true)

def state0001_2501 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,9),(2,1,2)],[0,4,5,6,7],589627392⟩

theorem verified0001_2501 : state0001_2501.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2501 (by kernel_check_true)

def state0001_2502 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,5),(2,1,2)],[0,4,5,6,7],583729152⟩

theorem verified0001_2502 : state0001_2502.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2502 (by kernel_check_true)

def state0001_2503 : PriceSearch.SearchPosition := ⟨5,10,[(3,0,7),(1,0,7),(2,1,2)],[0,4,5,6,7],592576512⟩

theorem verified0001_2503 : state0001_2503.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2503 (by kernel_check_true)

def state0001_2504 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,6)],[0,2,4,5,6,7],379256832⟩

theorem verified0001_2504 : state0001_2504.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2504 (by kernel_check_true)

def state0001_2505 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,2)],[0,2,4,5,6,7],416612352⟩

private def saved0001_2505 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2479 verified0001_2479 (
    PriceSearch.Saved.insert state0001_2480 verified0001_2480 (
    PriceSearch.Saved.insert state0001_2481 verified0001_2481 (
    PriceSearch.Saved.insert state0001_2482 verified0001_2482 (
    PriceSearch.Saved.insert state0001_2483 verified0001_2483 (
    PriceSearch.Saved.insert state0001_2484 verified0001_2484 (
    PriceSearch.Saved.insert state0001_2485 verified0001_2485 (
    PriceSearch.Saved.insert state0001_2486 verified0001_2486 (
    PriceSearch.Saved.insert state0001_2487 verified0001_2487 (
    PriceSearch.Saved.insert state0001_2488 verified0001_2488 (
    PriceSearch.Saved.insert state0001_2489 verified0001_2489 (
    PriceSearch.Saved.insert state0001_2490 verified0001_2490 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))))

theorem verified0001_2505 : state0001_2505.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2505 state0001_2505 (by kernel_check_true)

def state0001_2506 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,3)],[0,2,4,5,6,7],392036352⟩

private def saved0001_2506 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2491 verified0001_2491 (
    PriceSearch.Saved.insert state0001_2492 verified0001_2492 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2506 : state0001_2506.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2506 state0001_2506 (by kernel_check_true)

def state0001_2507 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,0,10)],[0,2,4,5,6,7],387612672⟩

private def saved0001_2507 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2494 verified0001_2494 (
    PriceSearch.Saved.insert state0001_2495 verified0001_2495 (
    PriceSearch.Saved.insert state0001_2496 verified0001_2496 (
    PriceSearch.Saved.insert state0001_2497 verified0001_2497 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))

theorem verified0001_2507 : state0001_2507.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2507 state0001_2507 (by kernel_check_true)

def state0001_2508 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,5)],[0,2,4,5,6,7],379256832⟩

private def saved0001_2508 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2502 verified0001_2502 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2508 : state0001_2508.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2508 state0001_2508 (by kernel_check_true)

def state0001_2509 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,4)],[0,2,4,5,6,7],392036352⟩

private def saved0001_2509 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2493 verified0001_2493 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2509 : state0001_2509.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2509 state0001_2509 (by kernel_check_true)

def state0001_2510 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,8)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2510 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2498 verified0001_2498 (
    PriceSearch.Saved.insert state0001_2499 verified0001_2499 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2510 : state0001_2510.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2510 state0001_2510 (by kernel_check_true)

def state0001_2511 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,9)],[0,2,4,5,6,7],384172032⟩

private def saved0001_2511 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2500 verified0001_2500 (
    PriceSearch.Saved.insert state0001_2501 verified0001_2501 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2511 : state0001_2511.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2511 state0001_2511 (by kernel_check_true)

def state0001_2512 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,7)],[0,2,4,5,6,7],370409472⟩

private def saved0001_2512 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2503 verified0001_2503 (
    PriceSearch.Saved.empty ledger0001 ranks0001)

theorem verified0001_2512 : state0001_2512.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2512 state0001_2512 (by kernel_check_true)

def state0001_2513 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,0,1)],[0,2,4,5,6,7],379256832⟩

theorem verified0001_2513 : state0001_2513.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2513 (by kernel_check_true)

def state0001_2514 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,2)],[0,2,4,5,6,7],317816832⟩

theorem verified0001_2514 : state0001_2514.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2514 (by kernel_check_true)

def state0001_2515 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,8,2)],[0,2,4,5,6,7],314376192⟩

theorem verified0001_2515 : state0001_2515.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2515 (by kernel_check_true)

def state0001_2516 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,2)],[0,2,4,5,6,7],314376192⟩

theorem verified0001_2516 : state0001_2516.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2516 (by kernel_check_true)

def state0001_2517 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,1,2)],[0,2,4,5,6,7],294715392⟩

theorem verified0001_2517 : state0001_2517.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2517 (by kernel_check_true)

def state0001_2518 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,2)],[0,2,4,5,6,7],306511872⟩

theorem verified0001_2518 : state0001_2518.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2518 (by kernel_check_true)

def state0001_2519 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,5,2)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_2519 : state0001_2519.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2519 (by kernel_check_true)

def state0001_2520 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,2)],[0,2,4,5,6,7],306511872⟩

theorem verified0001_2520 : state0001_2520.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2520 (by kernel_check_true)

def state0001_2521 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,6,2)],[0,2,4,5,6,7],308477952⟩

theorem verified0001_2521 : state0001_2521.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2521 (by kernel_check_true)

def state0001_2522 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,7,2)],[0,2,4,5,6,7],311427072⟩

theorem verified0001_2522 : state0001_2522.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2522 (by kernel_check_true)

def state0001_2523 : PriceSearch.SearchPosition := ⟨6,12,[(3,0,7),(1,10,11)],[0,2,4,5,6,7],277757952⟩

theorem verified0001_2523 : state0001_2523.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2523 (by kernel_check_true)

def state0001_2524 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,1,3)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2524 : state0001_2524.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2524 (by kernel_check_true)

def state0001_2525 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,1,4)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2525 : state0001_2525.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2525 (by kernel_check_true)

def state0001_2526 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,1,10)],[0,2,4,5,6,7],263749632⟩

theorem verified0001_2526 : state0001_2526.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2526 (by kernel_check_true)

def state0001_2527 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,7)],[0,2,4,5,6,7],278495232⟩

theorem verified0001_2527 : state0001_2527.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2527 (by kernel_check_true)

def state0001_2528 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,5)],[0,2,4,5,6,7],281444352⟩

theorem verified0001_2528 : state0001_2528.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2528 (by kernel_check_true)

def state0001_2529 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,6)],[0,2,4,5,6,7],281444352⟩

theorem verified0001_2529 : state0001_2529.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2529 (by kernel_check_true)

def state0001_2530 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,3)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2530 : state0001_2530.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2530 (by kernel_check_true)

def state0001_2531 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,4)],[0,2,4,5,6,7],284393472⟩

theorem verified0001_2531 : state0001_2531.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2531 (by kernel_check_true)

def state0001_2532 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,8,7)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2532 : state0001_2532.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2532 (by kernel_check_true)

def state0001_2533 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,7)],[0,2,4,5,6,7],276037632⟩

theorem verified0001_2533 : state0001_2533.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2533 (by kernel_check_true)

def state0001_2534 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,8)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2534 : state0001_2534.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2534 (by kernel_check_true)

def state0001_2535 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,9)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2535 : state0001_2535.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2535 (by kernel_check_true)

def state0001_2536 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,8,10)],[0,2,4,5,6,7],275546112⟩

theorem verified0001_2536 : state0001_2536.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2536 (by kernel_check_true)

def state0001_2537 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,9,10)],[0,2,4,5,6,7],275546112⟩

theorem verified0001_2537 : state0001_2537.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2537 (by kernel_check_true)

def state0001_2538 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,3,10)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2538 : state0001_2538.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2538 (by kernel_check_true)

def state0001_2539 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,4,10)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2539 : state0001_2539.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2539 (by kernel_check_true)

def state0001_2540 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,5,10)],[0,2,4,5,6,7],274071552⟩

theorem verified0001_2540 : state0001_2540.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2540 (by kernel_check_true)

def state0001_2541 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,6,10)],[0,2,4,5,6,7],274071552⟩

theorem verified0001_2541 : state0001_2541.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2541 (by kernel_check_true)

def state0001_2542 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,7,10)],[0,2,4,5,6,7],277020672⟩

theorem verified0001_2542 : state0001_2542.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2542 (by kernel_check_true)

def state0001_2543 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,1,8)],[0,2,4,5,6,7],261292032⟩

theorem verified0001_2543 : state0001_2543.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2543 (by kernel_check_true)

def state0001_2544 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,1,9)],[0,2,4,5,6,7],261292032⟩

theorem verified0001_2544 : state0001_2544.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2544 (by kernel_check_true)

def state0001_2545 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,1,5)],[0,2,4,5,6,7],255393792⟩

theorem verified0001_2545 : state0001_2545.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2545 (by kernel_check_true)

def state0001_2546 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,1,6)],[0,2,4,5,6,7],255393792⟩

theorem verified0001_2546 : state0001_2546.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2546 (by kernel_check_true)

def state0001_2547 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,1,7)],[0,2,4,5,6,7],262275072⟩

theorem verified0001_2547 : state0001_2547.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2547 (by kernel_check_true)

def state0001_2548 : PriceSearch.SearchPosition := ⟨6,11,[(3,0,7),(1,10,1)],[0,2,4,5,6,7],291766272⟩

theorem verified0001_2548 : state0001_2548.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2548 (by kernel_check_true)

def state0001_2549 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,4)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2549 : state0001_2549.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2549 (by kernel_check_true)

def state0001_2550 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,3)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2550 : state0001_2550.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2550 (by kernel_check_true)

def state0001_2551 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,8,3)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2551 : state0001_2551.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2551 (by kernel_check_true)

def state0001_2552 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,8,4)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2552 : state0001_2552.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2552 (by kernel_check_true)

def state0001_2553 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,3)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2553 : state0001_2553.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2553 (by kernel_check_true)

def state0001_2554 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,4)],[0,2,4,5,6,7],280461312⟩

theorem verified0001_2554 : state0001_2554.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2554 (by kernel_check_true)

def state0001_2555 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,7)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2555 : state0001_2555.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2555 (by kernel_check_true)

def state0001_2556 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,8)],[0,2,4,5,6,7],271613952⟩

theorem verified0001_2556 : state0001_2556.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2556 (by kernel_check_true)

def state0001_2557 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,9)],[0,2,4,5,6,7],271613952⟩

theorem verified0001_2557 : state0001_2557.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2557 (by kernel_check_true)

def state0001_2558 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,7)],[0,2,4,5,6,7],268173312⟩

theorem verified0001_2558 : state0001_2558.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2558 (by kernel_check_true)

def state0001_2559 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,8)],[0,2,4,5,6,7],271613952⟩

theorem verified0001_2559 : state0001_2559.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2559 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2560 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,9)],[0,2,4,5,6,7],271613952⟩

theorem verified0001_2560 : state0001_2560.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2560 (by kernel_check_true)

def state0001_2561 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,8,9)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2561 : state0001_2561.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2561 (by kernel_check_true)

def state0001_2562 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,8)],[0,2,4,5,6,7],273088512⟩

theorem verified0001_2562 : state0001_2562.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2562 (by kernel_check_true)

def state0001_2563 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,5,3)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2563 : state0001_2563.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2563 (by kernel_check_true)

def state0001_2564 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,6,4)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2564 : state0001_2564.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2564 (by kernel_check_true)

def state0001_2565 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,5,4)],[0,2,4,5,6,7],275054592⟩

theorem verified0001_2565 : state0001_2565.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2565 (by kernel_check_true)

def state0001_2566 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,6,3)],[0,2,4,5,6,7],275054592⟩

theorem verified0001_2566 : state0001_2566.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2566 (by kernel_check_true)

def state0001_2567 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,5,8)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_2567 : state0001_2567.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2567 (by kernel_check_true)

def state0001_2568 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,5,9)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_2568 : state0001_2568.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2568 (by kernel_check_true)

def state0001_2569 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,6,8)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_2569 : state0001_2569.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2569 (by kernel_check_true)

def state0001_2570 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,6,9)],[0,2,4,5,6,7],272596992⟩

theorem verified0001_2570 : state0001_2570.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2570 (by kernel_check_true)

def state0001_2571 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,7,3)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2571 : state0001_2571.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2571 (by kernel_check_true)

def state0001_2572 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,7,4)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2572 : state0001_2572.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2572 (by kernel_check_true)

def state0001_2573 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2573 : state0001_2573.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2573 (by kernel_check_true)

def state0001_2574 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,1)],[0,2,4,5,6,7],282918912⟩

theorem verified0001_2574 : state0001_2574.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2574 (by kernel_check_true)

def state0001_2575 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,8,1)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2575 : state0001_2575.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2575 (by kernel_check_true)

def state0001_2576 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,9,1)],[0,2,4,5,6,7],284884992⟩

theorem verified0001_2576 : state0001_2576.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2576 (by kernel_check_true)

def state0001_2577 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,5)],[0,2,4,5,6,7],275054592⟩

theorem verified0001_2577 : state0001_2577.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2577 (by kernel_check_true)

def state0001_2578 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,6)],[0,2,4,5,6,7],275054592⟩

theorem verified0001_2578 : state0001_2578.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2578 (by kernel_check_true)

def state0001_2579 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,3,6)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2579 : state0001_2579.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2579 (by kernel_check_true)

def state0001_2580 : PriceSearch.SearchPosition := ⟨6,10,[(3,0,7),(1,4,5)],[0,2,4,5,6,7],269156352⟩

theorem verified0001_2580 : state0001_2580.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2580 (by kernel_check_true)

def state0001_2581 : PriceSearch.SearchPosition := ⟨4,10,[(3,2,1),(1,0,2),(2,1,2),(5,0,4)],[0,4,6,7],864878592⟩

theorem verified0001_2581 : state0001_2581.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2581 (by kernel_check_true)

def state0001_2582 : PriceSearch.SearchPosition := ⟨4,11,[(3,2,1),(1,0,2),(2,1,2),(5,0,10)],[0,4,6,7],807370752⟩

theorem verified0001_2582 : state0001_2582.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2582 (by kernel_check_true)

def state0001_2583 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,2)],[0,4,5,6,7],633864192⟩

private def saved0001_2583 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2581 verified0001_2581 (
    PriceSearch.Saved.insert state0001_2582 verified0001_2582 (
    PriceSearch.Saved.empty ledger0001 ranks0001))

theorem verified0001_2583 : state0001_2583.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2583 state0001_2583 (by kernel_check_true)

def state0001_2584 : PriceSearch.SearchPosition := ⟨5,11,[(3,2,1),(1,0,2),(2,1,10)],[0,4,5,6,7],564068352⟩

theorem verified0001_2584 : state0001_2584.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2584 (by kernel_check_true)

def state0001_2585 : PriceSearch.SearchPosition := ⟨5,11,[(3,2,1),(1,0,2),(2,10,2)],[0,4,5,6,7],531136512⟩

theorem verified0001_2585 : state0001_2585.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2585 (by kernel_check_true)

def state0001_2586 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,3)],[0,4,5,6,7],565051392⟩

theorem verified0001_2586 : state0001_2586.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2586 (by kernel_check_true)

def state0001_2587 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,4)],[0,4,5,6,7],565051392⟩

theorem verified0001_2587 : state0001_2587.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2587 (by kernel_check_true)

def state0001_2588 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,8)],[0,4,5,6,7],561119232⟩

theorem verified0001_2588 : state0001_2588.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2588 (by kernel_check_true)

def state0001_2589 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,9)],[0,4,5,6,7],561119232⟩

theorem verified0001_2589 : state0001_2589.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2589 (by kernel_check_true)

def state0001_2590 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,5)],[0,4,5,6,7],558170112⟩

theorem verified0001_2590 : state0001_2590.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2590 (by kernel_check_true)

def state0001_2591 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,6)],[0,4,5,6,7],558170112⟩

theorem verified0001_2591 : state0001_2591.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2591 (by kernel_check_true)

def state0001_2592 : PriceSearch.SearchPosition := ⟨5,10,[(3,2,1),(1,0,2),(2,1,7)],[0,4,5,6,7],556204032⟩

theorem verified0001_2592 : state0001_2592.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2592 (by kernel_check_true)

def state0001_2593 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,2)],[0,2,4,5,6,7],396951552⟩

private def saved0001_2593 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2583 verified0001_2583 (
    PriceSearch.Saved.insert state0001_2584 verified0001_2584 (
    PriceSearch.Saved.insert state0001_2585 verified0001_2585 (
    PriceSearch.Saved.insert state0001_2586 verified0001_2586 (
    PriceSearch.Saved.insert state0001_2587 verified0001_2587 (
    PriceSearch.Saved.insert state0001_2588 verified0001_2588 (
    PriceSearch.Saved.insert state0001_2589 verified0001_2589 (
    PriceSearch.Saved.insert state0001_2590 verified0001_2590 (
    PriceSearch.Saved.insert state0001_2591 verified0001_2591 (
    PriceSearch.Saved.insert state0001_2592 verified0001_2592 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_2593 : state0001_2593.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2593 state0001_2593 (by kernel_check_true)

def state0001_2594 : PriceSearch.SearchPosition := ⟨6,11,[(3,2,1),(1,0,10)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2594 : state0001_2594.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2594 (by kernel_check_true)

def state0001_2595 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,3)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2595 : state0001_2595.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2595 (by kernel_check_true)

def state0001_2596 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,5)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2596 : state0001_2596.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2596 (by kernel_check_true)

def state0001_2597 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,6)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2597 : state0001_2597.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2597 (by kernel_check_true)

def state0001_2598 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,8)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2598 : state0001_2598.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2598 (by kernel_check_true)

def state0001_2599 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,9)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2599 : state0001_2599.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2599 (by kernel_check_true)

def state0001_2600 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,7)],[0,2,4,5,6,7],346816512⟩

theorem verified0001_2600 : state0001_2600.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2600 (by kernel_check_true)

def state0001_2601 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,4)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2601 : state0001_2601.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2601 (by kernel_check_true)

def state0001_2602 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,0,1)],[0,2,4,5,6,7],338952192⟩

theorem verified0001_2602 : state0001_2602.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2602 (by kernel_check_true)

def state0001_2603 : PriceSearch.SearchPosition := ⟨6,11,[(3,2,1),(1,10,2)],[0,2,4,5,6,7],295206912⟩

theorem verified0001_2603 : state0001_2603.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2603 (by kernel_check_true)

def state0001_2604 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,8,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_2604 : state0001_2604.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2604 (by kernel_check_true)

def state0001_2605 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,9,2)],[0,2,4,5,6,7],288817152⟩

theorem verified0001_2605 : state0001_2605.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2605 (by kernel_check_true)

def state0001_2606 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,3,2)],[0,2,4,5,6,7],290783232⟩

theorem verified0001_2606 : state0001_2606.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2606 (by kernel_check_true)

def state0001_2607 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,4,2)],[0,2,4,5,6,7],290783232⟩

theorem verified0001_2607 : state0001_2607.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2607 (by kernel_check_true)

def state0001_2608 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,5,2)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_2608 : state0001_2608.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2608 (by kernel_check_true)

def state0001_2609 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,6,2)],[0,2,4,5,6,7],281935872⟩

theorem verified0001_2609 : state0001_2609.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2609 (by kernel_check_true)

def state0001_2610 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,7,2)],[0,2,4,5,6,7],278003712⟩

theorem verified0001_2610 : state0001_2610.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2610 (by kernel_check_true)

def state0001_2611 : PriceSearch.SearchPosition := ⟨6,10,[(3,2,1),(1,1,2)],[0,2,4,5,6,7],271122432⟩

theorem verified0001_2611 : state0001_2611.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2611 (by kernel_check_true)

def state0001_2612 : PriceSearch.SearchPosition := ⟨6,11,[(3,2,1),(1,10,7)],[0,2,4,5,6,7],255885312⟩

theorem verified0001_2612 : state0001_2612.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2612 (by kernel_check_true)

def state0001_2613 : PriceSearch.SearchPosition := ⟨6,11,[(3,2,1),(1,10,5)],[0,2,4,5,6,7],253919232⟩

theorem verified0001_2613 : state0001_2613.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2613 (by kernel_check_true)

def state0001_2614 : PriceSearch.SearchPosition := ⟨6,11,[(3,2,1),(1,10,6)],[0,2,4,5,6,7],253919232⟩

theorem verified0001_2614 : state0001_2614.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2614 (by kernel_check_true)

def state0001_2615 : PriceSearch.SearchPosition := ⟨6,11,[(3,2,1),(1,10,1)],[0,2,4,5,6,7],252936192⟩

theorem verified0001_2615 : state0001_2615.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2615 (by kernel_check_true)

def state0001_2616 : PriceSearch.SearchPosition := ⟨4,10,[(3,3,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],864878592⟩

theorem verified0001_2616 : state0001_2616.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2616 (by kernel_check_true)

def state0001_2617 : PriceSearch.SearchPosition := ⟨4,11,[(3,3,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],810319872⟩

theorem verified0001_2617 : state0001_2617.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2617 (by kernel_check_true)

def state0001_2618 : PriceSearch.SearchPosition := ⟨4,10,[(3,3,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],808845312⟩

theorem verified0001_2618 : state0001_2618.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2618 (by kernel_check_true)

def state0001_2619 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,2)],[0,4,5,6,7],639762432⟩

private def saved0001_2619 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2616 verified0001_2616 (
    PriceSearch.Saved.insert state0001_2617 verified0001_2617 (
    PriceSearch.Saved.insert state0001_2618 verified0001_2618 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_2619 : state0001_2619.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2619 state0001_2619 (by kernel_check_true)

def state0001_2620 : PriceSearch.SearchPosition := ⟨5,11,[(3,3,1),(1,0,2),(2,1,10)],[0,4,5,6,7],561610752⟩

theorem verified0001_2620 : state0001_2620.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2620 (by kernel_check_true)

def state0001_2621 : PriceSearch.SearchPosition := ⟨5,11,[(3,3,1),(1,0,2),(2,10,2)],[0,4,5,6,7],541949952⟩

theorem verified0001_2621 : state0001_2621.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2621 (by kernel_check_true)

def state0001_2622 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,3)],[0,4,5,6,7],554237952⟩

theorem verified0001_2622 : state0001_2622.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2622 (by kernel_check_true)

def state0001_2623 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,4)],[0,4,5,6,7],554237952⟩

theorem verified0001_2623 : state0001_2623.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2623 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees

namespace Levine.BookPair.PriceChecks.Subtrees

open PriceData

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000000

def state0001_2624 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,8)],[0,4,5,6,7],559153152⟩

theorem verified0001_2624 : state0001_2624.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2624 (by kernel_check_true)

def state0001_2625 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,9)],[0,4,5,6,7],559153152⟩

theorem verified0001_2625 : state0001_2625.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2625 (by kernel_check_true)

def state0001_2626 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,5)],[0,4,5,6,7],557187072⟩

theorem verified0001_2626 : state0001_2626.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2626 (by kernel_check_true)

def state0001_2627 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,6)],[0,4,5,6,7],557187072⟩

theorem verified0001_2627 : state0001_2627.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2627 (by kernel_check_true)

def state0001_2628 : PriceSearch.SearchPosition := ⟨5,10,[(3,3,1),(1,0,2),(2,1,7)],[0,4,5,6,7],555220992⟩

theorem verified0001_2628 : state0001_2628.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2628 (by kernel_check_true)

def state0001_2629 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,2)],[0,2,4,5,6,7],402849792⟩

private def saved0001_2629 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2619 verified0001_2619 (
    PriceSearch.Saved.insert state0001_2620 verified0001_2620 (
    PriceSearch.Saved.insert state0001_2621 verified0001_2621 (
    PriceSearch.Saved.insert state0001_2622 verified0001_2622 (
    PriceSearch.Saved.insert state0001_2623 verified0001_2623 (
    PriceSearch.Saved.insert state0001_2624 verified0001_2624 (
    PriceSearch.Saved.insert state0001_2625 verified0001_2625 (
    PriceSearch.Saved.insert state0001_2626 verified0001_2626 (
    PriceSearch.Saved.insert state0001_2627 verified0001_2627 (
    PriceSearch.Saved.insert state0001_2628 verified0001_2628 (
    PriceSearch.Saved.empty ledger0001 ranks0001))))))))))

theorem verified0001_2629 : state0001_2629.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2629 state0001_2629 (by kernel_check_true)

def state0001_2630 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,0,10)],[0,2,4,5,6,7],351240192⟩

theorem verified0001_2630 : state0001_2630.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2630 (by kernel_check_true)

def state0001_2631 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,8)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2631 : state0001_2631.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2631 (by kernel_check_true)

def state0001_2632 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,9)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2632 : state0001_2632.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2632 (by kernel_check_true)

def state0001_2633 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,5)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2633 : state0001_2633.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2633 (by kernel_check_true)

def state0001_2634 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,6)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2634 : state0001_2634.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2634 (by kernel_check_true)

def state0001_2635 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,7)],[0,2,4,5,6,7],346816512⟩

theorem verified0001_2635 : state0001_2635.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2635 (by kernel_check_true)

def state0001_2636 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,3)],[0,2,4,5,6,7],346816512⟩

theorem verified0001_2636 : state0001_2636.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2636 (by kernel_check_true)

def state0001_2637 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,4)],[0,2,4,5,6,7],336003072⟩

theorem verified0001_2637 : state0001_2637.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2637 (by kernel_check_true)

def state0001_2638 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,0,1)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_2638 : state0001_2638.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2638 (by kernel_check_true)

def state0001_2639 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,3,2)],[0,2,4,5,6,7],314376192⟩

theorem verified0001_2639 : state0001_2639.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2639 (by kernel_check_true)

def state0001_2640 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,10,2)],[0,2,4,5,6,7],307003392⟩

theorem verified0001_2640 : state0001_2640.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2640 (by kernel_check_true)

def state0001_2641 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,4,2)],[0,2,4,5,6,7],307494912⟩

theorem verified0001_2641 : state0001_2641.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2641 (by kernel_check_true)

def state0001_2642 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,8,2)],[0,2,4,5,6,7],300613632⟩

theorem verified0001_2642 : state0001_2642.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2642 (by kernel_check_true)

def state0001_2643 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,9,2)],[0,2,4,5,6,7],300613632⟩

theorem verified0001_2643 : state0001_2643.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2643 (by kernel_check_true)

def state0001_2644 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,5,2)],[0,2,4,5,6,7],294715392⟩

theorem verified0001_2644 : state0001_2644.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2644 (by kernel_check_true)

def state0001_2645 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,6,2)],[0,2,4,5,6,7],292749312⟩

theorem verified0001_2645 : state0001_2645.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2645 (by kernel_check_true)

def state0001_2646 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,1,2)],[0,2,4,5,6,7],280952832⟩

theorem verified0001_2646 : state0001_2646.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2646 (by kernel_check_true)

def state0001_2647 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,7,2)],[0,2,4,5,6,7],290783232⟩

theorem verified0001_2647 : state0001_2647.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2647 (by kernel_check_true)

def state0001_2648 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,10,1)],[0,2,4,5,6,7],266698752⟩

theorem verified0001_2648 : state0001_2648.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2648 (by kernel_check_true)

def state0001_2649 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,10,7)],[0,2,4,5,6,7],256376832⟩

theorem verified0001_2649 : state0001_2649.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2649 (by kernel_check_true)

def state0001_2650 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,10,5)],[0,2,4,5,6,7],255393792⟩

theorem verified0001_2650 : state0001_2650.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2650 (by kernel_check_true)

def state0001_2651 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,10,6)],[0,2,4,5,6,7],256376832⟩

theorem verified0001_2651 : state0001_2651.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2651 (by kernel_check_true)

def state0001_2652 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,3,10)],[0,2,4,5,6,7],256376832⟩

theorem verified0001_2652 : state0001_2652.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2652 (by kernel_check_true)

def state0001_2653 : PriceSearch.SearchPosition := ⟨6,11,[(3,3,1),(1,4,10)],[0,2,4,5,6,7],262275072⟩

theorem verified0001_2653 : state0001_2653.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2653 (by kernel_check_true)

def state0001_2654 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,3,1)],[0,2,4,5,6,7],265224192⟩

theorem verified0001_2654 : state0001_2654.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2654 (by kernel_check_true)

def state0001_2655 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,4,1)],[0,2,4,5,6,7],279969792⟩

theorem verified0001_2655 : state0001_2655.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2655 (by kernel_check_true)

def state0001_2656 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,8,1)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2656 : state0001_2656.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2656 (by kernel_check_true)

def state0001_2657 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,9,1)],[0,2,4,5,6,7],258342912⟩

theorem verified0001_2657 : state0001_2657.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2657 (by kernel_check_true)

def state0001_2658 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,4,3)],[0,2,4,5,6,7],254410752⟩

theorem verified0001_2658 : state0001_2658.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2658 (by kernel_check_true)

def state0001_2659 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,3,5)],[0,2,4,5,6,7],264241152⟩

theorem verified0001_2659 : state0001_2659.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2659 (by kernel_check_true)

def state0001_2660 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,4,6)],[0,2,4,5,6,7],270139392⟩

theorem verified0001_2660 : state0001_2660.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2660 (by kernel_check_true)

def state0001_2661 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,3,6)],[0,2,4,5,6,7],264241152⟩

theorem verified0001_2661 : state0001_2661.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2661 (by kernel_check_true)

def state0001_2662 : PriceSearch.SearchPosition := ⟨6,10,[(3,3,1),(1,3,7)],[0,2,4,5,6,7],262275072⟩

theorem verified0001_2662 : state0001_2662.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2662 (by kernel_check_true)

def state0001_2663 : PriceSearch.SearchPosition := ⟨4,10,[(3,4,1),(1,0,2),(2,1,2),(4,1,3)],[0,5,6,7],867827712⟩

theorem verified0001_2663 : state0001_2663.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2663 (by kernel_check_true)

def state0001_2664 : PriceSearch.SearchPosition := ⟨4,11,[(3,4,1),(1,0,2),(2,1,2),(4,1,10)],[0,5,6,7],811794432⟩

theorem verified0001_2664 : state0001_2664.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2664 (by kernel_check_true)

def state0001_2665 : PriceSearch.SearchPosition := ⟨4,10,[(3,4,1),(1,0,2),(2,1,2),(4,1,8)],[0,5,6,7],809828352⟩

theorem verified0001_2665 : state0001_2665.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2665 (by kernel_check_true)

def state0001_2666 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,2)],[0,4,5,6,7],639762432⟩

private def saved0001_2666 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2663 verified0001_2663 (
    PriceSearch.Saved.insert state0001_2664 verified0001_2664 (
    PriceSearch.Saved.insert state0001_2665 verified0001_2665 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))

theorem verified0001_2666 : state0001_2666.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2666 state0001_2666 (by kernel_check_true)

def state0001_2667 : PriceSearch.SearchPosition := ⟨5,11,[(3,4,1),(1,0,2),(2,1,10)],[0,4,5,6,7],561610752⟩

theorem verified0001_2667 : state0001_2667.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2667 (by kernel_check_true)

def state0001_2668 : PriceSearch.SearchPosition := ⟨5,11,[(3,4,1),(1,0,2),(2,10,2)],[0,4,5,6,7],541949952⟩

theorem verified0001_2668 : state0001_2668.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2668 (by kernel_check_true)

def state0001_2669 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,3)],[0,4,5,6,7],554237952⟩

theorem verified0001_2669 : state0001_2669.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2669 (by kernel_check_true)

def state0001_2670 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,4)],[0,4,5,6,7],554237952⟩

theorem verified0001_2670 : state0001_2670.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2670 (by kernel_check_true)

def state0001_2671 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,8)],[0,4,5,6,7],559153152⟩

theorem verified0001_2671 : state0001_2671.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2671 (by kernel_check_true)

def state0001_2672 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,9)],[0,4,5,6,7],559153152⟩

theorem verified0001_2672 : state0001_2672.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2672 (by kernel_check_true)

def state0001_2673 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,5)],[0,4,5,6,7],557187072⟩

theorem verified0001_2673 : state0001_2673.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2673 (by kernel_check_true)

def state0001_2674 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,6)],[0,4,5,6,7],557187072⟩

theorem verified0001_2674 : state0001_2674.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2674 (by kernel_check_true)

def state0001_2675 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,7)],[0,4,5,6,7],555220992⟩

theorem verified0001_2675 : state0001_2675.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2675 (by kernel_check_true)

def state0001_2676 : PriceSearch.SearchPosition := ⟨5,10,[(3,4,1),(1,0,2),(2,1,0)],[0,4,5,6,7],536543232⟩

theorem verified0001_2676 : state0001_2676.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2676 (by kernel_check_true)

def state0001_2677 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,2)],[0,2,4,5,6,7],402849792⟩

private def saved0001_2677 : PriceSearch.Saved ledger0001 ranks0001 :=
  PriceSearch.Saved.insert state0001_2666 verified0001_2666 (
    PriceSearch.Saved.insert state0001_2667 verified0001_2667 (
    PriceSearch.Saved.insert state0001_2668 verified0001_2668 (
    PriceSearch.Saved.insert state0001_2669 verified0001_2669 (
    PriceSearch.Saved.insert state0001_2670 verified0001_2670 (
    PriceSearch.Saved.insert state0001_2671 verified0001_2671 (
    PriceSearch.Saved.insert state0001_2672 verified0001_2672 (
    PriceSearch.Saved.insert state0001_2673 verified0001_2673 (
    PriceSearch.Saved.insert state0001_2674 verified0001_2674 (
    PriceSearch.Saved.insert state0001_2675 verified0001_2675 (
    PriceSearch.Saved.insert state0001_2676 verified0001_2676 (
    PriceSearch.Saved.empty ledger0001 ranks0001)))))))))))

theorem verified0001_2677 : state0001_2677.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromSavedRack _ rack0001_ok saved0001_2677 state0001_2677 (by kernel_check_true)

def state0001_2678 : PriceSearch.SearchPosition := ⟨6,11,[(3,4,1),(1,0,10)],[0,2,4,5,6,7],351240192⟩

theorem verified0001_2678 : state0001_2678.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2678 (by kernel_check_true)

def state0001_2679 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,8)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2679 : state0001_2679.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2679 (by kernel_check_true)

def state0001_2680 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,9)],[0,2,4,5,6,7],349765632⟩

theorem verified0001_2680 : state0001_2680.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2680 (by kernel_check_true)

def state0001_2681 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,5)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2681 : state0001_2681.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2681 (by kernel_check_true)

def state0001_2682 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,6)],[0,2,4,5,6,7],348782592⟩

theorem verified0001_2682 : state0001_2682.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2682 (by kernel_check_true)

def state0001_2683 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,7)],[0,2,4,5,6,7],346816512⟩

theorem verified0001_2683 : state0001_2683.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2683 (by kernel_check_true)

def state0001_2684 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,4)],[0,2,4,5,6,7],346816512⟩

theorem verified0001_2684 : state0001_2684.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2684 (by kernel_check_true)

def state0001_2685 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,3)],[0,2,4,5,6,7],336003072⟩

theorem verified0001_2685 : state0001_2685.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2685 (by kernel_check_true)

def state0001_2686 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,0,1)],[0,2,4,5,6,7],352714752⟩

theorem verified0001_2686 : state0001_2686.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2686 (by kernel_check_true)

def state0001_2687 : PriceSearch.SearchPosition := ⟨6,10,[(3,4,1),(1,4,2)],[0,2,4,5,6,7],314376192⟩

theorem verified0001_2687 : state0001_2687.Tested ledger0001 ranks0001 :=
  PriceSearch.ProgramReplay.fromRack _ ledger0001 ranks0001 rack0001_ok state0001_2687 (by kernel_check_true)

end Levine.BookPair.PriceChecks.Subtrees
