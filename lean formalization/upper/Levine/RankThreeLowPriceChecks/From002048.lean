import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile2048 : Holds test 2048 2052 :=
  @tile test 2048 4 (by kernel_check_true)

private theorem tile2052 : Holds test 2052 2056 :=
  @tile test 2052 4 (by kernel_check_true)

private theorem tile2056 : Holds test 2056 2060 :=
  @tile test 2056 4 (by kernel_check_true)

private theorem tile2060 : Holds test 2060 2064 :=
  @tile test 2060 4 (by kernel_check_true)

private theorem tile2064 : Holds test 2064 2068 :=
  @tile test 2064 4 (by kernel_check_true)

private theorem tile2068 : Holds test 2068 2072 :=
  @tile test 2068 4 (by kernel_check_true)

private theorem tile2072 : Holds test 2072 2076 :=
  @tile test 2072 4 (by kernel_check_true)

private theorem tile2076 : Holds test 2076 2080 :=
  @tile test 2076 4 (by kernel_check_true)

private theorem tile2080 : Holds test 2080 2084 :=
  @tile test 2080 4 (by kernel_check_true)

private theorem tile2084 : Holds test 2084 2088 :=
  @tile test 2084 4 (by kernel_check_true)

private theorem tile2088 : Holds test 2088 2092 :=
  @tile test 2088 4 (by kernel_check_true)

private theorem tile2092 : Holds test 2092 2096 :=
  @tile test 2092 4 (by kernel_check_true)

private theorem tile2096 : Holds test 2096 2100 :=
  @tile test 2096 4 (by kernel_check_true)

private theorem tile2100 : Holds test 2100 2104 :=
  @tile test 2100 4 (by kernel_check_true)

private theorem tile2104 : Holds test 2104 2108 :=
  @tile test 2104 4 (by kernel_check_true)

private theorem tile2108 : Holds test 2108 2112 :=
  @tile test 2108 4 (by kernel_check_true)

private theorem tile2112 : Holds test 2112 2116 :=
  @tile test 2112 4 (by kernel_check_true)

private theorem tile2116 : Holds test 2116 2120 :=
  @tile test 2116 4 (by kernel_check_true)

private theorem tile2120 : Holds test 2120 2124 :=
  @tile test 2120 4 (by kernel_check_true)

private theorem tile2124 : Holds test 2124 2128 :=
  @tile test 2124 4 (by kernel_check_true)

private theorem tile2128 : Holds test 2128 2132 :=
  @tile test 2128 4 (by kernel_check_true)

private theorem tile2132 : Holds test 2132 2136 :=
  @tile test 2132 4 (by kernel_check_true)

private theorem tile2136 : Holds test 2136 2140 :=
  @tile test 2136 4 (by kernel_check_true)

private theorem tile2140 : Holds test 2140 2144 :=
  @tile test 2140 4 (by kernel_check_true)

private theorem tile2144 : Holds test 2144 2148 :=
  @tile test 2144 4 (by kernel_check_true)

private theorem tile2148 : Holds test 2148 2152 :=
  @tile test 2148 4 (by kernel_check_true)

private theorem tile2152 : Holds test 2152 2156 :=
  @tile test 2152 4 (by kernel_check_true)

private theorem tile2156 : Holds test 2156 2160 :=
  @tile test 2156 4 (by kernel_check_true)

private theorem tile2160 : Holds test 2160 2164 :=
  @tile test 2160 4 (by kernel_check_true)

private theorem tile2164 : Holds test 2164 2168 :=
  @tile test 2164 4 (by kernel_check_true)

private theorem tile2168 : Holds test 2168 2172 :=
  @tile test 2168 4 (by kernel_check_true)

private theorem tile2172 : Holds test 2172 2176 :=
  @tile test 2172 4 (by kernel_check_true)

private theorem tile2176 : Holds test 2176 2180 :=
  @tile test 2176 4 (by kernel_check_true)

private theorem tile2180 : Holds test 2180 2184 :=
  @tile test 2180 4 (by kernel_check_true)

private theorem tile2184 : Holds test 2184 2188 :=
  @tile test 2184 4 (by kernel_check_true)

private theorem tile2188 : Holds test 2188 2192 :=
  @tile test 2188 4 (by kernel_check_true)

private theorem tile2192 : Holds test 2192 2196 :=
  @tile test 2192 4 (by kernel_check_true)

private theorem tile2196 : Holds test 2196 2200 :=
  @tile test 2196 4 (by kernel_check_true)

private theorem tile2200 : Holds test 2200 2204 :=
  @tile test 2200 4 (by kernel_check_true)

private theorem tile2204 : Holds test 2204 2208 :=
  @tile test 2204 4 (by kernel_check_true)

private theorem tile2208 : Holds test 2208 2212 :=
  @tile test 2208 4 (by kernel_check_true)

private theorem tile2212 : Holds test 2212 2216 :=
  @tile test 2212 4 (by kernel_check_true)

private theorem tile2216 : Holds test 2216 2220 :=
  @tile test 2216 4 (by kernel_check_true)

private theorem tile2220 : Holds test 2220 2224 :=
  @tile test 2220 4 (by kernel_check_true)

private theorem tile2224 : Holds test 2224 2228 :=
  @tile test 2224 4 (by kernel_check_true)

private theorem tile2228 : Holds test 2228 2232 :=
  @tile test 2228 4 (by kernel_check_true)

private theorem tile2232 : Holds test 2232 2236 :=
  @tile test 2232 4 (by kernel_check_true)

private theorem tile2236 : Holds test 2236 2240 :=
  @tile test 2236 4 (by kernel_check_true)

private theorem tile2240 : Holds test 2240 2244 :=
  @tile test 2240 4 (by kernel_check_true)

private theorem tile2244 : Holds test 2244 2248 :=
  @tile test 2244 4 (by kernel_check_true)

private theorem tile2248 : Holds test 2248 2252 :=
  @tile test 2248 4 (by kernel_check_true)

private theorem tile2252 : Holds test 2252 2256 :=
  @tile test 2252 4 (by kernel_check_true)

private theorem tile2256 : Holds test 2256 2260 :=
  @tile test 2256 4 (by kernel_check_true)

private theorem tile2260 : Holds test 2260 2264 :=
  @tile test 2260 4 (by kernel_check_true)

private theorem tile2264 : Holds test 2264 2268 :=
  @tile test 2264 4 (by kernel_check_true)

private theorem tile2268 : Holds test 2268 2272 :=
  @tile test 2268 4 (by kernel_check_true)

private theorem tile2272 : Holds test 2272 2276 :=
  @tile test 2272 4 (by kernel_check_true)

private theorem tile2276 : Holds test 2276 2280 :=
  @tile test 2276 4 (by kernel_check_true)

private theorem tile2280 : Holds test 2280 2284 :=
  @tile test 2280 4 (by kernel_check_true)

private theorem tile2284 : Holds test 2284 2288 :=
  @tile test 2284 4 (by kernel_check_true)

private theorem tile2288 : Holds test 2288 2292 :=
  @tile test 2288 4 (by kernel_check_true)

private theorem tile2292 : Holds test 2292 2296 :=
  @tile test 2292 4 (by kernel_check_true)

private theorem tile2296 : Holds test 2296 2300 :=
  @tile test 2296 4 (by kernel_check_true)

private theorem tile2300 : Holds test 2300 2304 :=
  @tile test 2300 4 (by kernel_check_true)

theorem rows2048 : Holds test 2048 2304 :=
  (join (join (join (join (join (join tile2048 tile2052) (join tile2056 tile2060)) (join (join tile2064 tile2068) (join tile2072 tile2076))) (join (join (join tile2080 tile2084) (join tile2088 tile2092)) (join (join tile2096 tile2100) (join tile2104 tile2108)))) (join (join (join (join tile2112 tile2116) (join tile2120 tile2124)) (join (join tile2128 tile2132) (join tile2136 tile2140))) (join (join (join tile2144 tile2148) (join tile2152 tile2156)) (join (join tile2160 tile2164) (join tile2168 tile2172))))) (join (join (join (join (join tile2176 tile2180) (join tile2184 tile2188)) (join (join tile2192 tile2196) (join tile2200 tile2204))) (join (join (join tile2208 tile2212) (join tile2216 tile2220)) (join (join tile2224 tile2228) (join tile2232 tile2236)))) (join (join (join (join tile2240 tile2244) (join tile2248 tile2252)) (join (join tile2256 tile2260) (join tile2264 tile2268))) (join (join (join tile2272 tile2276) (join tile2280 tile2284)) (join (join tile2288 tile2292) (join tile2296 tile2300))))))

end Levine.RankThreeLowModel
