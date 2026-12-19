import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile2304 : Holds test 2304 2308 :=
  @tile test 2304 4 (by kernel_check_true)

private theorem tile2308 : Holds test 2308 2312 :=
  @tile test 2308 4 (by kernel_check_true)

private theorem tile2312 : Holds test 2312 2316 :=
  @tile test 2312 4 (by kernel_check_true)

private theorem tile2316 : Holds test 2316 2320 :=
  @tile test 2316 4 (by kernel_check_true)

private theorem tile2320 : Holds test 2320 2324 :=
  @tile test 2320 4 (by kernel_check_true)

private theorem tile2324 : Holds test 2324 2328 :=
  @tile test 2324 4 (by kernel_check_true)

private theorem tile2328 : Holds test 2328 2332 :=
  @tile test 2328 4 (by kernel_check_true)

private theorem tile2332 : Holds test 2332 2336 :=
  @tile test 2332 4 (by kernel_check_true)

private theorem tile2336 : Holds test 2336 2340 :=
  @tile test 2336 4 (by kernel_check_true)

private theorem tile2340 : Holds test 2340 2344 :=
  @tile test 2340 4 (by kernel_check_true)

private theorem tile2344 : Holds test 2344 2348 :=
  @tile test 2344 4 (by kernel_check_true)

private theorem tile2348 : Holds test 2348 2352 :=
  @tile test 2348 4 (by kernel_check_true)

private theorem tile2352 : Holds test 2352 2356 :=
  @tile test 2352 4 (by kernel_check_true)

private theorem tile2356 : Holds test 2356 2360 :=
  @tile test 2356 4 (by kernel_check_true)

private theorem tile2360 : Holds test 2360 2364 :=
  @tile test 2360 4 (by kernel_check_true)

private theorem tile2364 : Holds test 2364 2368 :=
  @tile test 2364 4 (by kernel_check_true)

private theorem tile2368 : Holds test 2368 2372 :=
  @tile test 2368 4 (by kernel_check_true)

private theorem tile2372 : Holds test 2372 2376 :=
  @tile test 2372 4 (by kernel_check_true)

private theorem tile2376 : Holds test 2376 2380 :=
  @tile test 2376 4 (by kernel_check_true)

private theorem tile2380 : Holds test 2380 2384 :=
  @tile test 2380 4 (by kernel_check_true)

private theorem tile2384 : Holds test 2384 2388 :=
  @tile test 2384 4 (by kernel_check_true)

private theorem tile2388 : Holds test 2388 2392 :=
  @tile test 2388 4 (by kernel_check_true)

private theorem tile2392 : Holds test 2392 2396 :=
  @tile test 2392 4 (by kernel_check_true)

private theorem tile2396 : Holds test 2396 2400 :=
  @tile test 2396 4 (by kernel_check_true)

private theorem tile2400 : Holds test 2400 2404 :=
  @tile test 2400 4 (by kernel_check_true)

private theorem tile2404 : Holds test 2404 2408 :=
  @tile test 2404 4 (by kernel_check_true)

private theorem tile2408 : Holds test 2408 2412 :=
  @tile test 2408 4 (by kernel_check_true)

private theorem tile2412 : Holds test 2412 2416 :=
  @tile test 2412 4 (by kernel_check_true)

private theorem tile2416 : Holds test 2416 2420 :=
  @tile test 2416 4 (by kernel_check_true)

private theorem tile2420 : Holds test 2420 2424 :=
  @tile test 2420 4 (by kernel_check_true)

private theorem tile2424 : Holds test 2424 2428 :=
  @tile test 2424 4 (by kernel_check_true)

private theorem tile2428 : Holds test 2428 2432 :=
  @tile test 2428 4 (by kernel_check_true)

private theorem tile2432 : Holds test 2432 2436 :=
  @tile test 2432 4 (by kernel_check_true)

private theorem tile2436 : Holds test 2436 2440 :=
  @tile test 2436 4 (by kernel_check_true)

private theorem tile2440 : Holds test 2440 2444 :=
  @tile test 2440 4 (by kernel_check_true)

private theorem tile2444 : Holds test 2444 2448 :=
  @tile test 2444 4 (by kernel_check_true)

private theorem tile2448 : Holds test 2448 2452 :=
  @tile test 2448 4 (by kernel_check_true)

private theorem tile2452 : Holds test 2452 2456 :=
  @tile test 2452 4 (by kernel_check_true)

private theorem tile2456 : Holds test 2456 2460 :=
  @tile test 2456 4 (by kernel_check_true)

private theorem tile2460 : Holds test 2460 2464 :=
  @tile test 2460 4 (by kernel_check_true)

private theorem tile2464 : Holds test 2464 2468 :=
  @tile test 2464 4 (by kernel_check_true)

private theorem tile2468 : Holds test 2468 2472 :=
  @tile test 2468 4 (by kernel_check_true)

private theorem tile2472 : Holds test 2472 2476 :=
  @tile test 2472 4 (by kernel_check_true)

private theorem tile2476 : Holds test 2476 2480 :=
  @tile test 2476 4 (by kernel_check_true)

private theorem tile2480 : Holds test 2480 2484 :=
  @tile test 2480 4 (by kernel_check_true)

private theorem tile2484 : Holds test 2484 2488 :=
  @tile test 2484 4 (by kernel_check_true)

private theorem tile2488 : Holds test 2488 2492 :=
  @tile test 2488 4 (by kernel_check_true)

private theorem tile2492 : Holds test 2492 2496 :=
  @tile test 2492 4 (by kernel_check_true)

private theorem tile2496 : Holds test 2496 2500 :=
  @tile test 2496 4 (by kernel_check_true)

private theorem tile2500 : Holds test 2500 2504 :=
  @tile test 2500 4 (by kernel_check_true)

private theorem tile2504 : Holds test 2504 2508 :=
  @tile test 2504 4 (by kernel_check_true)

private theorem tile2508 : Holds test 2508 2512 :=
  @tile test 2508 4 (by kernel_check_true)

private theorem tile2512 : Holds test 2512 2516 :=
  @tile test 2512 4 (by kernel_check_true)

private theorem tile2516 : Holds test 2516 2520 :=
  @tile test 2516 4 (by kernel_check_true)

private theorem tile2520 : Holds test 2520 2524 :=
  @tile test 2520 4 (by kernel_check_true)

private theorem tile2524 : Holds test 2524 2528 :=
  @tile test 2524 4 (by kernel_check_true)

private theorem tile2528 : Holds test 2528 2532 :=
  @tile test 2528 4 (by kernel_check_true)

private theorem tile2532 : Holds test 2532 2536 :=
  @tile test 2532 4 (by kernel_check_true)

private theorem tile2536 : Holds test 2536 2540 :=
  @tile test 2536 4 (by kernel_check_true)

private theorem tile2540 : Holds test 2540 2544 :=
  @tile test 2540 4 (by kernel_check_true)

private theorem tile2544 : Holds test 2544 2548 :=
  @tile test 2544 4 (by kernel_check_true)

private theorem tile2548 : Holds test 2548 2552 :=
  @tile test 2548 4 (by kernel_check_true)

private theorem tile2552 : Holds test 2552 2556 :=
  @tile test 2552 4 (by kernel_check_true)

private theorem tile2556 : Holds test 2556 2560 :=
  @tile test 2556 4 (by kernel_check_true)

theorem rows2304 : Holds test 2304 2560 :=
  (join (join (join (join (join (join tile2304 tile2308) (join tile2312 tile2316)) (join (join tile2320 tile2324) (join tile2328 tile2332))) (join (join (join tile2336 tile2340) (join tile2344 tile2348)) (join (join tile2352 tile2356) (join tile2360 tile2364)))) (join (join (join (join tile2368 tile2372) (join tile2376 tile2380)) (join (join tile2384 tile2388) (join tile2392 tile2396))) (join (join (join tile2400 tile2404) (join tile2408 tile2412)) (join (join tile2416 tile2420) (join tile2424 tile2428))))) (join (join (join (join (join tile2432 tile2436) (join tile2440 tile2444)) (join (join tile2448 tile2452) (join tile2456 tile2460))) (join (join (join tile2464 tile2468) (join tile2472 tile2476)) (join (join tile2480 tile2484) (join tile2488 tile2492)))) (join (join (join (join tile2496 tile2500) (join tile2504 tile2508)) (join (join tile2512 tile2516) (join tile2520 tile2524))) (join (join (join tile2528 tile2532) (join tile2536 tile2540)) (join (join tile2544 tile2548) (join tile2552 tile2556))))))

end Levine.RankThreeLowModel
