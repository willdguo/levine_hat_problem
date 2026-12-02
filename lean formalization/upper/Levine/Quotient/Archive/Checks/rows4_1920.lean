import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows4_1920 : Holds (rowTest 4) 1920 1928 := @tile (rowTest 4) 1920 8 (by kernel_check_true)

private theorem tile_rows4_1928 : Holds (rowTest 4) 1928 1936 := @tile (rowTest 4) 1928 8 (by kernel_check_true)

private theorem tile_rows4_1936 : Holds (rowTest 4) 1936 1944 := @tile (rowTest 4) 1936 8 (by kernel_check_true)

private theorem tile_rows4_1944 : Holds (rowTest 4) 1944 1952 := @tile (rowTest 4) 1944 8 (by kernel_check_true)

private theorem tile_rows4_1952 : Holds (rowTest 4) 1952 1960 := @tile (rowTest 4) 1952 8 (by kernel_check_true)

private theorem tile_rows4_1960 : Holds (rowTest 4) 1960 1968 := @tile (rowTest 4) 1960 8 (by kernel_check_true)

private theorem tile_rows4_1968 : Holds (rowTest 4) 1968 1976 := @tile (rowTest 4) 1968 8 (by kernel_check_true)

private theorem tile_rows4_1976 : Holds (rowTest 4) 1976 1984 := @tile (rowTest 4) 1976 8 (by kernel_check_true)

private theorem tile_rows4_1984 : Holds (rowTest 4) 1984 1992 := @tile (rowTest 4) 1984 8 (by kernel_check_true)

private theorem tile_rows4_1992 : Holds (rowTest 4) 1992 2000 := @tile (rowTest 4) 1992 8 (by kernel_check_true)

private theorem tile_rows4_2000 : Holds (rowTest 4) 2000 2008 := @tile (rowTest 4) 2000 8 (by kernel_check_true)

private theorem tile_rows4_2008 : Holds (rowTest 4) 2008 2016 := @tile (rowTest 4) 2008 8 (by kernel_check_true)

private theorem tile_rows4_2016 : Holds (rowTest 4) 2016 2024 := @tile (rowTest 4) 2016 8 (by kernel_check_true)

private theorem tile_rows4_2024 : Holds (rowTest 4) 2024 2032 := @tile (rowTest 4) 2024 8 (by kernel_check_true)

private theorem tile_rows4_2032 : Holds (rowTest 4) 2032 2040 := @tile (rowTest 4) 2032 8 (by kernel_check_true)

private theorem tile_rows4_2040 : Holds (rowTest 4) 2040 2048 := @tile (rowTest 4) 2040 8 (by kernel_check_true)

private theorem tile_rows4_2048 : Holds (rowTest 4) 2048 2056 := @tile (rowTest 4) 2048 8 (by kernel_check_true)

private theorem tile_rows4_2056 : Holds (rowTest 4) 2056 2064 := @tile (rowTest 4) 2056 8 (by kernel_check_true)

private theorem tile_rows4_2064 : Holds (rowTest 4) 2064 2072 := @tile (rowTest 4) 2064 8 (by kernel_check_true)

private theorem tile_rows4_2072 : Holds (rowTest 4) 2072 2080 := @tile (rowTest 4) 2072 8 (by kernel_check_true)

private theorem tile_rows4_2080 : Holds (rowTest 4) 2080 2088 := @tile (rowTest 4) 2080 8 (by kernel_check_true)

private theorem tile_rows4_2088 : Holds (rowTest 4) 2088 2096 := @tile (rowTest 4) 2088 8 (by kernel_check_true)

private theorem tile_rows4_2096 : Holds (rowTest 4) 2096 2104 := @tile (rowTest 4) 2096 8 (by kernel_check_true)

private theorem tile_rows4_2104 : Holds (rowTest 4) 2104 2112 := @tile (rowTest 4) 2104 8 (by kernel_check_true)

private theorem tile_rows4_2112 : Holds (rowTest 4) 2112 2120 := @tile (rowTest 4) 2112 8 (by kernel_check_true)

private theorem tile_rows4_2120 : Holds (rowTest 4) 2120 2128 := @tile (rowTest 4) 2120 8 (by kernel_check_true)

private theorem tile_rows4_2128 : Holds (rowTest 4) 2128 2136 := @tile (rowTest 4) 2128 8 (by kernel_check_true)

private theorem tile_rows4_2136 : Holds (rowTest 4) 2136 2144 := @tile (rowTest 4) 2136 8 (by kernel_check_true)

private theorem tile_rows4_2144 : Holds (rowTest 4) 2144 2152 := @tile (rowTest 4) 2144 8 (by kernel_check_true)

private theorem tile_rows4_2152 : Holds (rowTest 4) 2152 2160 := @tile (rowTest 4) 2152 8 (by kernel_check_true)

private theorem tile_rows4_2160 : Holds (rowTest 4) 2160 2168 := @tile (rowTest 4) 2160 8 (by kernel_check_true)

private theorem tile_rows4_2168 : Holds (rowTest 4) 2168 2176 := @tile (rowTest 4) 2168 8 (by kernel_check_true)

private theorem tile_rows4_2176 : Holds (rowTest 4) 2176 2184 := @tile (rowTest 4) 2176 8 (by kernel_check_true)

private theorem tile_rows4_2184 : Holds (rowTest 4) 2184 2192 := @tile (rowTest 4) 2184 8 (by kernel_check_true)

private theorem tile_rows4_2192 : Holds (rowTest 4) 2192 2200 := @tile (rowTest 4) 2192 8 (by kernel_check_true)

private theorem tile_rows4_2200 : Holds (rowTest 4) 2200 2208 := @tile (rowTest 4) 2200 8 (by kernel_check_true)

private theorem tile_rows4_2208 : Holds (rowTest 4) 2208 2216 := @tile (rowTest 4) 2208 8 (by kernel_check_true)

private theorem tile_rows4_2216 : Holds (rowTest 4) 2216 2224 := @tile (rowTest 4) 2216 8 (by kernel_check_true)

private theorem tile_rows4_2224 : Holds (rowTest 4) 2224 2232 := @tile (rowTest 4) 2224 8 (by kernel_check_true)

private theorem tile_rows4_2232 : Holds (rowTest 4) 2232 2240 := @tile (rowTest 4) 2232 8 (by kernel_check_true)

theorem rows4_1920 : Holds (rowTest 4) 1920 2240 :=
  (join (join (join (join (join tile_rows4_1920 tile_rows4_1928) (join tile_rows4_1936 (join tile_rows4_1944 tile_rows4_1952))) (join (join tile_rows4_1960 tile_rows4_1968) (join tile_rows4_1976 (join tile_rows4_1984 tile_rows4_1992)))) (join (join (join tile_rows4_2000 tile_rows4_2008) (join tile_rows4_2016 (join tile_rows4_2024 tile_rows4_2032))) (join (join tile_rows4_2040 tile_rows4_2048) (join tile_rows4_2056 (join tile_rows4_2064 tile_rows4_2072))))) (join (join (join (join tile_rows4_2080 tile_rows4_2088) (join tile_rows4_2096 (join tile_rows4_2104 tile_rows4_2112))) (join (join tile_rows4_2120 tile_rows4_2128) (join tile_rows4_2136 (join tile_rows4_2144 tile_rows4_2152)))) (join (join (join tile_rows4_2160 tile_rows4_2168) (join tile_rows4_2176 (join tile_rows4_2184 tile_rows4_2192))) (join (join tile_rows4_2200 tile_rows4_2208) (join tile_rows4_2216 (join tile_rows4_2224 tile_rows4_2232))))))

private theorem tile_rows4_2240 : Holds (rowTest 4) 2240 2248 := @tile (rowTest 4) 2240 8 (by kernel_check_true)

private theorem tile_rows4_2248 : Holds (rowTest 4) 2248 2256 := @tile (rowTest 4) 2248 8 (by kernel_check_true)

private theorem tile_rows4_2256 : Holds (rowTest 4) 2256 2264 := @tile (rowTest 4) 2256 8 (by kernel_check_true)

private theorem tile_rows4_2264 : Holds (rowTest 4) 2264 2272 := @tile (rowTest 4) 2264 8 (by kernel_check_true)

private theorem tile_rows4_2272 : Holds (rowTest 4) 2272 2280 := @tile (rowTest 4) 2272 8 (by kernel_check_true)

private theorem tile_rows4_2280 : Holds (rowTest 4) 2280 2288 := @tile (rowTest 4) 2280 8 (by kernel_check_true)

private theorem tile_rows4_2288 : Holds (rowTest 4) 2288 2296 := @tile (rowTest 4) 2288 8 (by kernel_check_true)

private theorem tile_rows4_2296 : Holds (rowTest 4) 2296 2304 := @tile (rowTest 4) 2296 8 (by kernel_check_true)

private theorem tile_rows4_2304 : Holds (rowTest 4) 2304 2312 := @tile (rowTest 4) 2304 8 (by kernel_check_true)

private theorem tile_rows4_2312 : Holds (rowTest 4) 2312 2320 := @tile (rowTest 4) 2312 8 (by kernel_check_true)

private theorem tile_rows4_2320 : Holds (rowTest 4) 2320 2328 := @tile (rowTest 4) 2320 8 (by kernel_check_true)

private theorem tile_rows4_2328 : Holds (rowTest 4) 2328 2336 := @tile (rowTest 4) 2328 8 (by kernel_check_true)

private theorem tile_rows4_2336 : Holds (rowTest 4) 2336 2344 := @tile (rowTest 4) 2336 8 (by kernel_check_true)

private theorem tile_rows4_2344 : Holds (rowTest 4) 2344 2352 := @tile (rowTest 4) 2344 8 (by kernel_check_true)

private theorem tile_rows4_2352 : Holds (rowTest 4) 2352 2360 := @tile (rowTest 4) 2352 8 (by kernel_check_true)

private theorem tile_rows4_2360 : Holds (rowTest 4) 2360 2368 := @tile (rowTest 4) 2360 8 (by kernel_check_true)

private theorem tile_rows4_2368 : Holds (rowTest 4) 2368 2376 := @tile (rowTest 4) 2368 8 (by kernel_check_true)

private theorem tile_rows4_2376 : Holds (rowTest 4) 2376 2384 := @tile (rowTest 4) 2376 8 (by kernel_check_true)

private theorem tile_rows4_2384 : Holds (rowTest 4) 2384 2392 := @tile (rowTest 4) 2384 8 (by kernel_check_true)

private theorem tile_rows4_2392 : Holds (rowTest 4) 2392 2400 := @tile (rowTest 4) 2392 8 (by kernel_check_true)

private theorem tile_rows4_2400 : Holds (rowTest 4) 2400 2408 := @tile (rowTest 4) 2400 8 (by kernel_check_true)

private theorem tile_rows4_2408 : Holds (rowTest 4) 2408 2416 := @tile (rowTest 4) 2408 8 (by kernel_check_true)

private theorem tile_rows4_2416 : Holds (rowTest 4) 2416 2424 := @tile (rowTest 4) 2416 8 (by kernel_check_true)

private theorem tile_rows4_2424 : Holds (rowTest 4) 2424 2432 := @tile (rowTest 4) 2424 8 (by kernel_check_true)

private theorem tile_rows4_2432 : Holds (rowTest 4) 2432 2440 := @tile (rowTest 4) 2432 8 (by kernel_check_true)

private theorem tile_rows4_2440 : Holds (rowTest 4) 2440 2448 := @tile (rowTest 4) 2440 8 (by kernel_check_true)

private theorem tile_rows4_2448 : Holds (rowTest 4) 2448 2456 := @tile (rowTest 4) 2448 8 (by kernel_check_true)

private theorem tile_rows4_2456 : Holds (rowTest 4) 2456 2464 := @tile (rowTest 4) 2456 8 (by kernel_check_true)

private theorem tile_rows4_2464 : Holds (rowTest 4) 2464 2472 := @tile (rowTest 4) 2464 8 (by kernel_check_true)

private theorem tile_rows4_2472 : Holds (rowTest 4) 2472 2480 := @tile (rowTest 4) 2472 8 (by kernel_check_true)

private theorem tile_rows4_2480 : Holds (rowTest 4) 2480 2488 := @tile (rowTest 4) 2480 8 (by kernel_check_true)

private theorem tile_rows4_2488 : Holds (rowTest 4) 2488 2496 := @tile (rowTest 4) 2488 8 (by kernel_check_true)

private theorem tile_rows4_2496 : Holds (rowTest 4) 2496 2504 := @tile (rowTest 4) 2496 8 (by kernel_check_true)

private theorem tile_rows4_2504 : Holds (rowTest 4) 2504 2512 := @tile (rowTest 4) 2504 8 (by kernel_check_true)

private theorem tile_rows4_2512 : Holds (rowTest 4) 2512 2520 := @tile (rowTest 4) 2512 8 (by kernel_check_true)

private theorem tile_rows4_2520 : Holds (rowTest 4) 2520 2528 := @tile (rowTest 4) 2520 8 (by kernel_check_true)

private theorem tile_rows4_2528 : Holds (rowTest 4) 2528 2536 := @tile (rowTest 4) 2528 8 (by kernel_check_true)

private theorem tile_rows4_2536 : Holds (rowTest 4) 2536 2544 := @tile (rowTest 4) 2536 8 (by kernel_check_true)

private theorem tile_rows4_2544 : Holds (rowTest 4) 2544 2552 := @tile (rowTest 4) 2544 8 (by kernel_check_true)

private theorem tile_rows4_2552 : Holds (rowTest 4) 2552 2560 := @tile (rowTest 4) 2552 8 (by kernel_check_true)

theorem rows4_2240 : Holds (rowTest 4) 2240 2560 :=
  (join (join (join (join (join tile_rows4_2240 tile_rows4_2248) (join tile_rows4_2256 (join tile_rows4_2264 tile_rows4_2272))) (join (join tile_rows4_2280 tile_rows4_2288) (join tile_rows4_2296 (join tile_rows4_2304 tile_rows4_2312)))) (join (join (join tile_rows4_2320 tile_rows4_2328) (join tile_rows4_2336 (join tile_rows4_2344 tile_rows4_2352))) (join (join tile_rows4_2360 tile_rows4_2368) (join tile_rows4_2376 (join tile_rows4_2384 tile_rows4_2392))))) (join (join (join (join tile_rows4_2400 tile_rows4_2408) (join tile_rows4_2416 (join tile_rows4_2424 tile_rows4_2432))) (join (join tile_rows4_2440 tile_rows4_2448) (join tile_rows4_2456 (join tile_rows4_2464 tile_rows4_2472)))) (join (join (join tile_rows4_2480 tile_rows4_2488) (join tile_rows4_2496 (join tile_rows4_2504 tile_rows4_2512))) (join (join tile_rows4_2520 tile_rows4_2528) (join tile_rows4_2536 (join tile_rows4_2544 tile_rows4_2552))))))

end Levine.SpaceCensus.Archive
