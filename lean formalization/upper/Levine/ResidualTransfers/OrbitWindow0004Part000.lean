import Levine.ResidualTransfers.OrbitData0004

namespace Levine.BookPair.ResidualTransfers.Row0004
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem start0 : orbitPlan.Approved base cutLedger 0 0 := Plan.initial
private theorem to32 : orbitPlan.Approved base cutLedger 0 32 :=
  Fast.add dictionary 32 start0 (by kernel_check_true)
private theorem to64 : orbitPlan.Approved base cutLedger 0 64 :=
  Fast.add dictionary 32 to32 (by kernel_check_true)
private theorem to96 : orbitPlan.Approved base cutLedger 0 96 :=
  Fast.add dictionary 32 to64 (by kernel_check_true)
private theorem to128 : orbitPlan.Approved base cutLedger 0 128 :=
  Fast.add dictionary 32 to96 (by kernel_check_true)
private theorem to160 : orbitPlan.Approved base cutLedger 0 160 :=
  Fast.add dictionary 32 to128 (by kernel_check_true)
private theorem to192 : orbitPlan.Approved base cutLedger 0 192 :=
  Fast.add dictionary 32 to160 (by kernel_check_true)
private theorem to224 : orbitPlan.Approved base cutLedger 0 224 :=
  Fast.add dictionary 32 to192 (by kernel_check_true)
private theorem to256 : orbitPlan.Approved base cutLedger 0 256 :=
  Fast.add dictionary 32 to224 (by kernel_check_true)
private theorem to288 : orbitPlan.Approved base cutLedger 0 288 :=
  Fast.add dictionary 32 to256 (by kernel_check_true)
private theorem to320 : orbitPlan.Approved base cutLedger 0 320 :=
  Fast.add dictionary 32 to288 (by kernel_check_true)
private theorem to352 : orbitPlan.Approved base cutLedger 0 352 :=
  Fast.add dictionary 32 to320 (by kernel_check_true)
private theorem to384 : orbitPlan.Approved base cutLedger 0 384 :=
  Fast.add dictionary 32 to352 (by kernel_check_true)
private theorem to416 : orbitPlan.Approved base cutLedger 0 416 :=
  Fast.add dictionary 32 to384 (by kernel_check_true)
private theorem to448 : orbitPlan.Approved base cutLedger 0 448 :=
  Fast.add dictionary 32 to416 (by kernel_check_true)
private theorem to480 : orbitPlan.Approved base cutLedger 0 480 :=
  Fast.add dictionary 32 to448 (by kernel_check_true)
private theorem to512 : orbitPlan.Approved base cutLedger 0 512 :=
  Fast.add dictionary 32 to480 (by kernel_check_true)
private theorem to544 : orbitPlan.Approved base cutLedger 0 544 :=
  Fast.add dictionary 32 to512 (by kernel_check_true)
private theorem to576 : orbitPlan.Approved base cutLedger 0 576 :=
  Fast.add dictionary 32 to544 (by kernel_check_true)
private theorem to608 : orbitPlan.Approved base cutLedger 0 608 :=
  Fast.add dictionary 32 to576 (by kernel_check_true)
private theorem to640 : orbitPlan.Approved base cutLedger 0 640 :=
  Fast.add dictionary 32 to608 (by kernel_check_true)
private theorem to672 : orbitPlan.Approved base cutLedger 0 672 :=
  Fast.add dictionary 32 to640 (by kernel_check_true)
private theorem to704 : orbitPlan.Approved base cutLedger 0 704 :=
  Fast.add dictionary 32 to672 (by kernel_check_true)
private theorem to736 : orbitPlan.Approved base cutLedger 0 736 :=
  Fast.add dictionary 32 to704 (by kernel_check_true)
private theorem to768 : orbitPlan.Approved base cutLedger 0 768 :=
  Fast.add dictionary 32 to736 (by kernel_check_true)
private theorem to800 : orbitPlan.Approved base cutLedger 0 800 :=
  Fast.add dictionary 32 to768 (by kernel_check_true)
private theorem to832 : orbitPlan.Approved base cutLedger 0 832 :=
  Fast.add dictionary 32 to800 (by kernel_check_true)
private theorem to864 : orbitPlan.Approved base cutLedger 0 864 :=
  Fast.add dictionary 32 to832 (by kernel_check_true)
private theorem to896 : orbitPlan.Approved base cutLedger 0 896 :=
  Fast.add dictionary 32 to864 (by kernel_check_true)
private theorem to928 : orbitPlan.Approved base cutLedger 0 928 :=
  Fast.add dictionary 32 to896 (by kernel_check_true)
private theorem to960 : orbitPlan.Approved base cutLedger 0 960 :=
  Fast.add dictionary 32 to928 (by kernel_check_true)
private theorem to992 : orbitPlan.Approved base cutLedger 0 992 :=
  Fast.add dictionary 32 to960 (by kernel_check_true)
private theorem to1024 : orbitPlan.Approved base cutLedger 0 1024 :=
  Fast.add dictionary 32 to992 (by kernel_check_true)
private theorem to1056 : orbitPlan.Approved base cutLedger 0 1056 :=
  Fast.add dictionary 32 to1024 (by kernel_check_true)
private theorem to1088 : orbitPlan.Approved base cutLedger 0 1088 :=
  Fast.add dictionary 32 to1056 (by kernel_check_true)
private theorem to1120 : orbitPlan.Approved base cutLedger 0 1120 :=
  Fast.add dictionary 32 to1088 (by kernel_check_true)
private theorem to1152 : orbitPlan.Approved base cutLedger 0 1152 :=
  Fast.add dictionary 32 to1120 (by kernel_check_true)
private theorem to1184 : orbitPlan.Approved base cutLedger 0 1184 :=
  Fast.add dictionary 32 to1152 (by kernel_check_true)
private theorem to1216 : orbitPlan.Approved base cutLedger 0 1216 :=
  Fast.add dictionary 32 to1184 (by kernel_check_true)
private theorem to1248 : orbitPlan.Approved base cutLedger 0 1248 :=
  Fast.add dictionary 32 to1216 (by kernel_check_true)
private theorem to1280 : orbitPlan.Approved base cutLedger 0 1280 :=
  Fast.add dictionary 32 to1248 (by kernel_check_true)
private theorem to1312 : orbitPlan.Approved base cutLedger 0 1312 :=
  Fast.add dictionary 32 to1280 (by kernel_check_true)
private theorem to1344 : orbitPlan.Approved base cutLedger 0 1344 :=
  Fast.add dictionary 32 to1312 (by kernel_check_true)
private theorem to1376 : orbitPlan.Approved base cutLedger 0 1376 :=
  Fast.add dictionary 32 to1344 (by kernel_check_true)
private theorem to1408 : orbitPlan.Approved base cutLedger 0 1408 :=
  Fast.add dictionary 32 to1376 (by kernel_check_true)
private theorem to1440 : orbitPlan.Approved base cutLedger 0 1440 :=
  Fast.add dictionary 32 to1408 (by kernel_check_true)
private theorem to1472 : orbitPlan.Approved base cutLedger 0 1472 :=
  Fast.add dictionary 32 to1440 (by kernel_check_true)
private theorem to1504 : orbitPlan.Approved base cutLedger 0 1504 :=
  Fast.add dictionary 32 to1472 (by kernel_check_true)
private theorem to1536 : orbitPlan.Approved base cutLedger 0 1536 :=
  Fast.add dictionary 32 to1504 (by kernel_check_true)
private theorem to1568 : orbitPlan.Approved base cutLedger 0 1568 :=
  Fast.add dictionary 32 to1536 (by kernel_check_true)
private theorem to1600 : orbitPlan.Approved base cutLedger 0 1600 :=
  Fast.add dictionary 32 to1568 (by kernel_check_true)
private theorem to1632 : orbitPlan.Approved base cutLedger 0 1632 :=
  Fast.add dictionary 32 to1600 (by kernel_check_true)
private theorem to1664 : orbitPlan.Approved base cutLedger 0 1664 :=
  Fast.add dictionary 32 to1632 (by kernel_check_true)
private theorem to1696 : orbitPlan.Approved base cutLedger 0 1696 :=
  Fast.add dictionary 32 to1664 (by kernel_check_true)
private theorem to1728 : orbitPlan.Approved base cutLedger 0 1728 :=
  Fast.add dictionary 32 to1696 (by kernel_check_true)
private theorem to1760 : orbitPlan.Approved base cutLedger 0 1760 :=
  Fast.add dictionary 32 to1728 (by kernel_check_true)
private theorem to1792 : orbitPlan.Approved base cutLedger 0 1792 :=
  Fast.add dictionary 32 to1760 (by kernel_check_true)
private theorem to1824 : orbitPlan.Approved base cutLedger 0 1824 :=
  Fast.add dictionary 32 to1792 (by kernel_check_true)
private theorem to1856 : orbitPlan.Approved base cutLedger 0 1856 :=
  Fast.add dictionary 32 to1824 (by kernel_check_true)
private theorem to1888 : orbitPlan.Approved base cutLedger 0 1888 :=
  Fast.add dictionary 32 to1856 (by kernel_check_true)
private theorem to1920 : orbitPlan.Approved base cutLedger 0 1920 :=
  Fast.add dictionary 32 to1888 (by kernel_check_true)
private theorem to1952 : orbitPlan.Approved base cutLedger 0 1952 :=
  Fast.add dictionary 32 to1920 (by kernel_check_true)
private theorem to1984 : orbitPlan.Approved base cutLedger 0 1984 :=
  Fast.add dictionary 32 to1952 (by kernel_check_true)
private theorem to2016 : orbitPlan.Approved base cutLedger 0 2016 :=
  Fast.add dictionary 32 to1984 (by kernel_check_true)
private theorem to2048 : orbitPlan.Approved base cutLedger 0 2048 :=
  Fast.add dictionary 32 to2016 (by kernel_check_true)
private theorem to2080 : orbitPlan.Approved base cutLedger 0 2080 :=
  Fast.add dictionary 32 to2048 (by kernel_check_true)
private theorem to2112 : orbitPlan.Approved base cutLedger 0 2112 :=
  Fast.add dictionary 32 to2080 (by kernel_check_true)
private theorem to2144 : orbitPlan.Approved base cutLedger 0 2144 :=
  Fast.add dictionary 32 to2112 (by kernel_check_true)
private theorem to2176 : orbitPlan.Approved base cutLedger 0 2176 :=
  Fast.add dictionary 32 to2144 (by kernel_check_true)
private theorem to2208 : orbitPlan.Approved base cutLedger 0 2208 :=
  Fast.add dictionary 32 to2176 (by kernel_check_true)
private theorem to2240 : orbitPlan.Approved base cutLedger 0 2240 :=
  Fast.add dictionary 32 to2208 (by kernel_check_true)
private theorem to2272 : orbitPlan.Approved base cutLedger 0 2272 :=
  Fast.add dictionary 32 to2240 (by kernel_check_true)
private theorem to2304 : orbitPlan.Approved base cutLedger 0 2304 :=
  Fast.add dictionary 32 to2272 (by kernel_check_true)
private theorem to2336 : orbitPlan.Approved base cutLedger 0 2336 :=
  Fast.add dictionary 32 to2304 (by kernel_check_true)
private theorem to2368 : orbitPlan.Approved base cutLedger 0 2368 :=
  Fast.add dictionary 32 to2336 (by kernel_check_true)
private theorem to2400 : orbitPlan.Approved base cutLedger 0 2400 :=
  Fast.add dictionary 32 to2368 (by kernel_check_true)
private theorem to2432 : orbitPlan.Approved base cutLedger 0 2432 :=
  Fast.add dictionary 32 to2400 (by kernel_check_true)
private theorem to2464 : orbitPlan.Approved base cutLedger 0 2464 :=
  Fast.add dictionary 32 to2432 (by kernel_check_true)
private theorem to2496 : orbitPlan.Approved base cutLedger 0 2496 :=
  Fast.add dictionary 32 to2464 (by kernel_check_true)
private theorem to2528 : orbitPlan.Approved base cutLedger 0 2528 :=
  Fast.add dictionary 32 to2496 (by kernel_check_true)
private theorem to2560 : orbitPlan.Approved base cutLedger 0 2560 :=
  Fast.add dictionary 32 to2528 (by kernel_check_true)
private theorem to2592 : orbitPlan.Approved base cutLedger 0 2592 :=
  Fast.add dictionary 32 to2560 (by kernel_check_true)
private theorem to2624 : orbitPlan.Approved base cutLedger 0 2624 :=
  Fast.add dictionary 32 to2592 (by kernel_check_true)
private theorem to2656 : orbitPlan.Approved base cutLedger 0 2656 :=
  Fast.add dictionary 32 to2624 (by kernel_check_true)
private theorem to2688 : orbitPlan.Approved base cutLedger 0 2688 :=
  Fast.add dictionary 32 to2656 (by kernel_check_true)
private theorem to2720 : orbitPlan.Approved base cutLedger 0 2720 :=
  Fast.add dictionary 32 to2688 (by kernel_check_true)
private theorem to2752 : orbitPlan.Approved base cutLedger 0 2752 :=
  Fast.add dictionary 32 to2720 (by kernel_check_true)
private theorem to2784 : orbitPlan.Approved base cutLedger 0 2784 :=
  Fast.add dictionary 32 to2752 (by kernel_check_true)
private theorem to2816 : orbitPlan.Approved base cutLedger 0 2816 :=
  Fast.add dictionary 32 to2784 (by kernel_check_true)
private theorem to2848 : orbitPlan.Approved base cutLedger 0 2848 :=
  Fast.add dictionary 32 to2816 (by kernel_check_true)
private theorem to2880 : orbitPlan.Approved base cutLedger 0 2880 :=
  Fast.add dictionary 32 to2848 (by kernel_check_true)
private theorem to2912 : orbitPlan.Approved base cutLedger 0 2912 :=
  Fast.add dictionary 32 to2880 (by kernel_check_true)
private theorem to2944 : orbitPlan.Approved base cutLedger 0 2944 :=
  Fast.add dictionary 32 to2912 (by kernel_check_true)
private theorem to2976 : orbitPlan.Approved base cutLedger 0 2976 :=
  Fast.add dictionary 32 to2944 (by kernel_check_true)
private theorem to3008 : orbitPlan.Approved base cutLedger 0 3008 :=
  Fast.add dictionary 32 to2976 (by kernel_check_true)
private theorem to3040 : orbitPlan.Approved base cutLedger 0 3040 :=
  Fast.add dictionary 32 to3008 (by kernel_check_true)
private theorem to3072 : orbitPlan.Approved base cutLedger 0 3072 :=
  Fast.add dictionary 32 to3040 (by kernel_check_true)
private theorem to3104 : orbitPlan.Approved base cutLedger 0 3104 :=
  Fast.add dictionary 32 to3072 (by kernel_check_true)
private theorem to3136 : orbitPlan.Approved base cutLedger 0 3136 :=
  Fast.add dictionary 32 to3104 (by kernel_check_true)
private theorem to3168 : orbitPlan.Approved base cutLedger 0 3168 :=
  Fast.add dictionary 32 to3136 (by kernel_check_true)
private theorem to3200 : orbitPlan.Approved base cutLedger 0 3200 :=
  Fast.add dictionary 32 to3168 (by kernel_check_true)
private theorem to3232 : orbitPlan.Approved base cutLedger 0 3232 :=
  Fast.add dictionary 32 to3200 (by kernel_check_true)
private theorem to3264 : orbitPlan.Approved base cutLedger 0 3264 :=
  Fast.add dictionary 32 to3232 (by kernel_check_true)
private theorem to3296 : orbitPlan.Approved base cutLedger 0 3296 :=
  Fast.add dictionary 32 to3264 (by kernel_check_true)
private theorem to3328 : orbitPlan.Approved base cutLedger 0 3328 :=
  Fast.add dictionary 32 to3296 (by kernel_check_true)
private theorem to3360 : orbitPlan.Approved base cutLedger 0 3360 :=
  Fast.add dictionary 32 to3328 (by kernel_check_true)
private theorem to3392 : orbitPlan.Approved base cutLedger 0 3392 :=
  Fast.add dictionary 32 to3360 (by kernel_check_true)
private theorem to3424 : orbitPlan.Approved base cutLedger 0 3424 :=
  Fast.add dictionary 32 to3392 (by kernel_check_true)
private theorem to3456 : orbitPlan.Approved base cutLedger 0 3456 :=
  Fast.add dictionary 32 to3424 (by kernel_check_true)
private theorem to3488 : orbitPlan.Approved base cutLedger 0 3488 :=
  Fast.add dictionary 32 to3456 (by kernel_check_true)
private theorem to3520 : orbitPlan.Approved base cutLedger 0 3520 :=
  Fast.add dictionary 32 to3488 (by kernel_check_true)
private theorem to3552 : orbitPlan.Approved base cutLedger 0 3552 :=
  Fast.add dictionary 32 to3520 (by kernel_check_true)
private theorem to3584 : orbitPlan.Approved base cutLedger 0 3584 :=
  Fast.add dictionary 32 to3552 (by kernel_check_true)
private theorem to3616 : orbitPlan.Approved base cutLedger 0 3616 :=
  Fast.add dictionary 32 to3584 (by kernel_check_true)
private theorem to3648 : orbitPlan.Approved base cutLedger 0 3648 :=
  Fast.add dictionary 32 to3616 (by kernel_check_true)
private theorem to3680 : orbitPlan.Approved base cutLedger 0 3680 :=
  Fast.add dictionary 32 to3648 (by kernel_check_true)
private theorem to3712 : orbitPlan.Approved base cutLedger 0 3712 :=
  Fast.add dictionary 32 to3680 (by kernel_check_true)
private theorem to3744 : orbitPlan.Approved base cutLedger 0 3744 :=
  Fast.add dictionary 32 to3712 (by kernel_check_true)
private theorem to3776 : orbitPlan.Approved base cutLedger 0 3776 :=
  Fast.add dictionary 32 to3744 (by kernel_check_true)
private theorem to3808 : orbitPlan.Approved base cutLedger 0 3808 :=
  Fast.add dictionary 32 to3776 (by kernel_check_true)
private theorem to3840 : orbitPlan.Approved base cutLedger 0 3840 :=
  Fast.add dictionary 32 to3808 (by kernel_check_true)
private theorem to3872 : orbitPlan.Approved base cutLedger 0 3872 :=
  Fast.add dictionary 32 to3840 (by kernel_check_true)
private theorem to3904 : orbitPlan.Approved base cutLedger 0 3904 :=
  Fast.add dictionary 32 to3872 (by kernel_check_true)
private theorem to3936 : orbitPlan.Approved base cutLedger 0 3936 :=
  Fast.add dictionary 32 to3904 (by kernel_check_true)
private theorem to3968 : orbitPlan.Approved base cutLedger 0 3968 :=
  Fast.add dictionary 32 to3936 (by kernel_check_true)
private theorem to4000 : orbitPlan.Approved base cutLedger 0 4000 :=
  Fast.add dictionary 32 to3968 (by kernel_check_true)
private theorem to4032 : orbitPlan.Approved base cutLedger 0 4032 :=
  Fast.add dictionary 32 to4000 (by kernel_check_true)
private theorem to4064 : orbitPlan.Approved base cutLedger 0 4064 :=
  Fast.add dictionary 32 to4032 (by kernel_check_true)
private theorem to4096 : orbitPlan.Approved base cutLedger 0 4096 :=
  Fast.add dictionary 32 to4064 (by kernel_check_true)
private theorem to4128 : orbitPlan.Approved base cutLedger 0 4128 :=
  Fast.add dictionary 32 to4096 (by kernel_check_true)
private theorem to4160 : orbitPlan.Approved base cutLedger 0 4160 :=
  Fast.add dictionary 32 to4128 (by kernel_check_true)
private theorem to4192 : orbitPlan.Approved base cutLedger 0 4192 :=
  Fast.add dictionary 32 to4160 (by kernel_check_true)
private theorem to4224 : orbitPlan.Approved base cutLedger 0 4224 :=
  Fast.add dictionary 32 to4192 (by kernel_check_true)
private theorem to4256 : orbitPlan.Approved base cutLedger 0 4256 :=
  Fast.add dictionary 32 to4224 (by kernel_check_true)
private theorem to4288 : orbitPlan.Approved base cutLedger 0 4288 :=
  Fast.add dictionary 32 to4256 (by kernel_check_true)
private theorem to4320 : orbitPlan.Approved base cutLedger 0 4320 :=
  Fast.add dictionary 32 to4288 (by kernel_check_true)
private theorem to4352 : orbitPlan.Approved base cutLedger 0 4352 :=
  Fast.add dictionary 32 to4320 (by kernel_check_true)
private theorem to4384 : orbitPlan.Approved base cutLedger 0 4384 :=
  Fast.add dictionary 32 to4352 (by kernel_check_true)
private theorem to4416 : orbitPlan.Approved base cutLedger 0 4416 :=
  Fast.add dictionary 32 to4384 (by kernel_check_true)
private theorem to4448 : orbitPlan.Approved base cutLedger 0 4448 :=
  Fast.add dictionary 32 to4416 (by kernel_check_true)
private theorem to4480 : orbitPlan.Approved base cutLedger 0 4480 :=
  Fast.add dictionary 32 to4448 (by kernel_check_true)
private theorem to4512 : orbitPlan.Approved base cutLedger 0 4512 :=
  Fast.add dictionary 32 to4480 (by kernel_check_true)
private theorem to4544 : orbitPlan.Approved base cutLedger 0 4544 :=
  Fast.add dictionary 32 to4512 (by kernel_check_true)
private theorem to4576 : orbitPlan.Approved base cutLedger 0 4576 :=
  Fast.add dictionary 32 to4544 (by kernel_check_true)
private theorem to4608 : orbitPlan.Approved base cutLedger 0 4608 :=
  Fast.add dictionary 32 to4576 (by kernel_check_true)
private theorem to4640 : orbitPlan.Approved base cutLedger 0 4640 :=
  Fast.add dictionary 32 to4608 (by kernel_check_true)
private theorem to4672 : orbitPlan.Approved base cutLedger 0 4672 :=
  Fast.add dictionary 32 to4640 (by kernel_check_true)
private theorem to4704 : orbitPlan.Approved base cutLedger 0 4704 :=
  Fast.add dictionary 32 to4672 (by kernel_check_true)
private theorem to4736 : orbitPlan.Approved base cutLedger 0 4736 :=
  Fast.add dictionary 32 to4704 (by kernel_check_true)
private theorem to4768 : orbitPlan.Approved base cutLedger 0 4768 :=
  Fast.add dictionary 32 to4736 (by kernel_check_true)
private theorem to4800 : orbitPlan.Approved base cutLedger 0 4800 :=
  Fast.add dictionary 32 to4768 (by kernel_check_true)
private theorem to4832 : orbitPlan.Approved base cutLedger 0 4832 :=
  Fast.add dictionary 32 to4800 (by kernel_check_true)
private theorem to4864 : orbitPlan.Approved base cutLedger 0 4864 :=
  Fast.add dictionary 32 to4832 (by kernel_check_true)
private theorem to4896 : orbitPlan.Approved base cutLedger 0 4896 :=
  Fast.add dictionary 32 to4864 (by kernel_check_true)
private theorem to4928 : orbitPlan.Approved base cutLedger 0 4928 :=
  Fast.add dictionary 32 to4896 (by kernel_check_true)
private theorem to4960 : orbitPlan.Approved base cutLedger 0 4960 :=
  Fast.add dictionary 32 to4928 (by kernel_check_true)
private theorem to4992 : orbitPlan.Approved base cutLedger 0 4992 :=
  Fast.add dictionary 32 to4960 (by kernel_check_true)
private theorem to5024 : orbitPlan.Approved base cutLedger 0 5024 :=
  Fast.add dictionary 32 to4992 (by kernel_check_true)
private theorem to5056 : orbitPlan.Approved base cutLedger 0 5056 :=
  Fast.add dictionary 32 to5024 (by kernel_check_true)
private theorem to5088 : orbitPlan.Approved base cutLedger 0 5088 :=
  Fast.add dictionary 32 to5056 (by kernel_check_true)
private theorem to5120 : orbitPlan.Approved base cutLedger 0 5120 :=
  Fast.add dictionary 32 to5088 (by kernel_check_true)
private theorem to5152 : orbitPlan.Approved base cutLedger 0 5152 :=
  Fast.add dictionary 32 to5120 (by kernel_check_true)
private theorem to5184 : orbitPlan.Approved base cutLedger 0 5184 :=
  Fast.add dictionary 32 to5152 (by kernel_check_true)
private theorem to5216 : orbitPlan.Approved base cutLedger 0 5216 :=
  Fast.add dictionary 32 to5184 (by kernel_check_true)
private theorem to5248 : orbitPlan.Approved base cutLedger 0 5248 :=
  Fast.add dictionary 32 to5216 (by kernel_check_true)
private theorem to5280 : orbitPlan.Approved base cutLedger 0 5280 :=
  Fast.add dictionary 32 to5248 (by kernel_check_true)
private theorem to5312 : orbitPlan.Approved base cutLedger 0 5312 :=
  Fast.add dictionary 32 to5280 (by kernel_check_true)
private theorem to5344 : orbitPlan.Approved base cutLedger 0 5344 :=
  Fast.add dictionary 32 to5312 (by kernel_check_true)
private theorem to5376 : orbitPlan.Approved base cutLedger 0 5376 :=
  Fast.add dictionary 32 to5344 (by kernel_check_true)
private theorem to5408 : orbitPlan.Approved base cutLedger 0 5408 :=
  Fast.add dictionary 32 to5376 (by kernel_check_true)
private theorem to5440 : orbitPlan.Approved base cutLedger 0 5440 :=
  Fast.add dictionary 32 to5408 (by kernel_check_true)
private theorem to5472 : orbitPlan.Approved base cutLedger 0 5472 :=
  Fast.add dictionary 32 to5440 (by kernel_check_true)
private theorem to5504 : orbitPlan.Approved base cutLedger 0 5504 :=
  Fast.add dictionary 32 to5472 (by kernel_check_true)
private theorem to5536 : orbitPlan.Approved base cutLedger 0 5536 :=
  Fast.add dictionary 32 to5504 (by kernel_check_true)
private theorem to5568 : orbitPlan.Approved base cutLedger 0 5568 :=
  Fast.add dictionary 32 to5536 (by kernel_check_true)
private theorem to5600 : orbitPlan.Approved base cutLedger 0 5600 :=
  Fast.add dictionary 32 to5568 (by kernel_check_true)
private theorem to5632 : orbitPlan.Approved base cutLedger 0 5632 :=
  Fast.add dictionary 32 to5600 (by kernel_check_true)
private theorem to5664 : orbitPlan.Approved base cutLedger 0 5664 :=
  Fast.add dictionary 32 to5632 (by kernel_check_true)
private theorem to5696 : orbitPlan.Approved base cutLedger 0 5696 :=
  Fast.add dictionary 32 to5664 (by kernel_check_true)
private theorem to5728 : orbitPlan.Approved base cutLedger 0 5728 :=
  Fast.add dictionary 32 to5696 (by kernel_check_true)
private theorem to5760 : orbitPlan.Approved base cutLedger 0 5760 :=
  Fast.add dictionary 32 to5728 (by kernel_check_true)
private theorem to5792 : orbitPlan.Approved base cutLedger 0 5792 :=
  Fast.add dictionary 32 to5760 (by kernel_check_true)
private theorem to5824 : orbitPlan.Approved base cutLedger 0 5824 :=
  Fast.add dictionary 32 to5792 (by kernel_check_true)
private theorem to5856 : orbitPlan.Approved base cutLedger 0 5856 :=
  Fast.add dictionary 32 to5824 (by kernel_check_true)
private theorem to5888 : orbitPlan.Approved base cutLedger 0 5888 :=
  Fast.add dictionary 32 to5856 (by kernel_check_true)
private theorem to5920 : orbitPlan.Approved base cutLedger 0 5920 :=
  Fast.add dictionary 32 to5888 (by kernel_check_true)
private theorem to5952 : orbitPlan.Approved base cutLedger 0 5952 :=
  Fast.add dictionary 32 to5920 (by kernel_check_true)
private theorem to5984 : orbitPlan.Approved base cutLedger 0 5984 :=
  Fast.add dictionary 32 to5952 (by kernel_check_true)
private theorem to6016 : orbitPlan.Approved base cutLedger 0 6016 :=
  Fast.add dictionary 32 to5984 (by kernel_check_true)
private theorem to6048 : orbitPlan.Approved base cutLedger 0 6048 :=
  Fast.add dictionary 32 to6016 (by kernel_check_true)
private theorem to6080 : orbitPlan.Approved base cutLedger 0 6080 :=
  Fast.add dictionary 32 to6048 (by kernel_check_true)
private theorem to6112 : orbitPlan.Approved base cutLedger 0 6112 :=
  Fast.add dictionary 32 to6080 (by kernel_check_true)
private theorem to6144 : orbitPlan.Approved base cutLedger 0 6144 :=
  Fast.add dictionary 32 to6112 (by kernel_check_true)
private theorem to6176 : orbitPlan.Approved base cutLedger 0 6176 :=
  Fast.add dictionary 32 to6144 (by kernel_check_true)
private theorem to6208 : orbitPlan.Approved base cutLedger 0 6208 :=
  Fast.add dictionary 32 to6176 (by kernel_check_true)
private theorem to6240 : orbitPlan.Approved base cutLedger 0 6240 :=
  Fast.add dictionary 32 to6208 (by kernel_check_true)
private theorem to6272 : orbitPlan.Approved base cutLedger 0 6272 :=
  Fast.add dictionary 32 to6240 (by kernel_check_true)
private theorem to6304 : orbitPlan.Approved base cutLedger 0 6304 :=
  Fast.add dictionary 32 to6272 (by kernel_check_true)
private theorem to6336 : orbitPlan.Approved base cutLedger 0 6336 :=
  Fast.add dictionary 32 to6304 (by kernel_check_true)
private theorem to6368 : orbitPlan.Approved base cutLedger 0 6368 :=
  Fast.add dictionary 32 to6336 (by kernel_check_true)
private theorem to6400 : orbitPlan.Approved base cutLedger 0 6400 :=
  Fast.add dictionary 32 to6368 (by kernel_check_true)
private theorem to6432 : orbitPlan.Approved base cutLedger 0 6432 :=
  Fast.add dictionary 32 to6400 (by kernel_check_true)
private theorem to6464 : orbitPlan.Approved base cutLedger 0 6464 :=
  Fast.add dictionary 32 to6432 (by kernel_check_true)
private theorem to6496 : orbitPlan.Approved base cutLedger 0 6496 :=
  Fast.add dictionary 32 to6464 (by kernel_check_true)
private theorem to6528 : orbitPlan.Approved base cutLedger 0 6528 :=
  Fast.add dictionary 32 to6496 (by kernel_check_true)
private theorem to6560 : orbitPlan.Approved base cutLedger 0 6560 :=
  Fast.add dictionary 32 to6528 (by kernel_check_true)
private theorem to6592 : orbitPlan.Approved base cutLedger 0 6592 :=
  Fast.add dictionary 32 to6560 (by kernel_check_true)
private theorem to6624 : orbitPlan.Approved base cutLedger 0 6624 :=
  Fast.add dictionary 32 to6592 (by kernel_check_true)
private theorem to6656 : orbitPlan.Approved base cutLedger 0 6656 :=
  Fast.add dictionary 32 to6624 (by kernel_check_true)
private theorem to6688 : orbitPlan.Approved base cutLedger 0 6688 :=
  Fast.add dictionary 32 to6656 (by kernel_check_true)
private theorem to6720 : orbitPlan.Approved base cutLedger 0 6720 :=
  Fast.add dictionary 32 to6688 (by kernel_check_true)
private theorem to6752 : orbitPlan.Approved base cutLedger 0 6752 :=
  Fast.add dictionary 32 to6720 (by kernel_check_true)
private theorem to6784 : orbitPlan.Approved base cutLedger 0 6784 :=
  Fast.add dictionary 32 to6752 (by kernel_check_true)
private theorem to6816 : orbitPlan.Approved base cutLedger 0 6816 :=
  Fast.add dictionary 32 to6784 (by kernel_check_true)
private theorem to6848 : orbitPlan.Approved base cutLedger 0 6848 :=
  Fast.add dictionary 32 to6816 (by kernel_check_true)
private theorem to6880 : orbitPlan.Approved base cutLedger 0 6880 :=
  Fast.add dictionary 32 to6848 (by kernel_check_true)
private theorem to6912 : orbitPlan.Approved base cutLedger 0 6912 :=
  Fast.add dictionary 32 to6880 (by kernel_check_true)
private theorem to6944 : orbitPlan.Approved base cutLedger 0 6944 :=
  Fast.add dictionary 32 to6912 (by kernel_check_true)
private theorem to6976 : orbitPlan.Approved base cutLedger 0 6976 :=
  Fast.add dictionary 32 to6944 (by kernel_check_true)
private theorem to7008 : orbitPlan.Approved base cutLedger 0 7008 :=
  Fast.add dictionary 32 to6976 (by kernel_check_true)
private theorem to7040 : orbitPlan.Approved base cutLedger 0 7040 :=
  Fast.add dictionary 32 to7008 (by kernel_check_true)
private theorem to7072 : orbitPlan.Approved base cutLedger 0 7072 :=
  Fast.add dictionary 32 to7040 (by kernel_check_true)
private theorem to7104 : orbitPlan.Approved base cutLedger 0 7104 :=
  Fast.add dictionary 32 to7072 (by kernel_check_true)
private theorem to7136 : orbitPlan.Approved base cutLedger 0 7136 :=
  Fast.add dictionary 32 to7104 (by kernel_check_true)
private theorem to7168 : orbitPlan.Approved base cutLedger 0 7168 :=
  Fast.add dictionary 32 to7136 (by kernel_check_true)
private theorem to7200 : orbitPlan.Approved base cutLedger 0 7200 :=
  Fast.add dictionary 32 to7168 (by kernel_check_true)
private theorem to7232 : orbitPlan.Approved base cutLedger 0 7232 :=
  Fast.add dictionary 32 to7200 (by kernel_check_true)
private theorem to7264 : orbitPlan.Approved base cutLedger 0 7264 :=
  Fast.add dictionary 32 to7232 (by kernel_check_true)
private theorem to7296 : orbitPlan.Approved base cutLedger 0 7296 :=
  Fast.add dictionary 32 to7264 (by kernel_check_true)
private theorem to7328 : orbitPlan.Approved base cutLedger 0 7328 :=
  Fast.add dictionary 32 to7296 (by kernel_check_true)
private theorem to7360 : orbitPlan.Approved base cutLedger 0 7360 :=
  Fast.add dictionary 32 to7328 (by kernel_check_true)
private theorem to7392 : orbitPlan.Approved base cutLedger 0 7392 :=
  Fast.add dictionary 32 to7360 (by kernel_check_true)
private theorem to7424 : orbitPlan.Approved base cutLedger 0 7424 :=
  Fast.add dictionary 32 to7392 (by kernel_check_true)
private theorem to7456 : orbitPlan.Approved base cutLedger 0 7456 :=
  Fast.add dictionary 32 to7424 (by kernel_check_true)
private theorem to7488 : orbitPlan.Approved base cutLedger 0 7488 :=
  Fast.add dictionary 32 to7456 (by kernel_check_true)
private theorem to7520 : orbitPlan.Approved base cutLedger 0 7520 :=
  Fast.add dictionary 32 to7488 (by kernel_check_true)
private theorem to7552 : orbitPlan.Approved base cutLedger 0 7552 :=
  Fast.add dictionary 32 to7520 (by kernel_check_true)
private theorem to7584 : orbitPlan.Approved base cutLedger 0 7584 :=
  Fast.add dictionary 32 to7552 (by kernel_check_true)
private theorem to7616 : orbitPlan.Approved base cutLedger 0 7616 :=
  Fast.add dictionary 32 to7584 (by kernel_check_true)
private theorem to7648 : orbitPlan.Approved base cutLedger 0 7648 :=
  Fast.add dictionary 32 to7616 (by kernel_check_true)
private theorem to7680 : orbitPlan.Approved base cutLedger 0 7680 :=
  Fast.add dictionary 32 to7648 (by kernel_check_true)
private theorem to7712 : orbitPlan.Approved base cutLedger 0 7712 :=
  Fast.add dictionary 32 to7680 (by kernel_check_true)
private theorem to7744 : orbitPlan.Approved base cutLedger 0 7744 :=
  Fast.add dictionary 32 to7712 (by kernel_check_true)
private theorem to7776 : orbitPlan.Approved base cutLedger 0 7776 :=
  Fast.add dictionary 32 to7744 (by kernel_check_true)
private theorem to7808 : orbitPlan.Approved base cutLedger 0 7808 :=
  Fast.add dictionary 32 to7776 (by kernel_check_true)
private theorem to7840 : orbitPlan.Approved base cutLedger 0 7840 :=
  Fast.add dictionary 32 to7808 (by kernel_check_true)
private theorem to7872 : orbitPlan.Approved base cutLedger 0 7872 :=
  Fast.add dictionary 32 to7840 (by kernel_check_true)
private theorem to7904 : orbitPlan.Approved base cutLedger 0 7904 :=
  Fast.add dictionary 32 to7872 (by kernel_check_true)
private theorem to7936 : orbitPlan.Approved base cutLedger 0 7936 :=
  Fast.add dictionary 32 to7904 (by kernel_check_true)
private theorem to7968 : orbitPlan.Approved base cutLedger 0 7968 :=
  Fast.add dictionary 32 to7936 (by kernel_check_true)
private theorem to8000 : orbitPlan.Approved base cutLedger 0 8000 :=
  Fast.add dictionary 32 to7968 (by kernel_check_true)
private theorem to8032 : orbitPlan.Approved base cutLedger 0 8032 :=
  Fast.add dictionary 32 to8000 (by kernel_check_true)
private theorem to8064 : orbitPlan.Approved base cutLedger 0 8064 :=
  Fast.add dictionary 32 to8032 (by kernel_check_true)
private theorem to8096 : orbitPlan.Approved base cutLedger 0 8096 :=
  Fast.add dictionary 32 to8064 (by kernel_check_true)
private theorem to8128 : orbitPlan.Approved base cutLedger 0 8128 :=
  Fast.add dictionary 32 to8096 (by kernel_check_true)
private theorem to8160 : orbitPlan.Approved base cutLedger 0 8160 :=
  Fast.add dictionary 32 to8128 (by kernel_check_true)
private theorem to8192 : orbitPlan.Approved base cutLedger 0 8192 :=
  Fast.add dictionary 32 to8160 (by kernel_check_true)

theorem paid0to8192 : orbitPlan.Approved base cutLedger 0 8192 := to8192

end Levine.BookPair.ResidualTransfers.Row0004
