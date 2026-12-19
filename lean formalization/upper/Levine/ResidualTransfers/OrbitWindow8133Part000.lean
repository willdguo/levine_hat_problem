import Levine.ResidualTransfers.OrbitData8133

namespace Levine.BookPair.ResidualTransfers.Row8133
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem start0 : orbitPlan.Approved base cutLedger 0 0 := Plan.initial
private theorem to64 : orbitPlan.Approved base cutLedger 0 64 :=
  Fast.add dictionary 64 start0 (by kernel_check_true)
private theorem to128 : orbitPlan.Approved base cutLedger 0 128 :=
  Fast.add dictionary 64 to64 (by kernel_check_true)
private theorem to192 : orbitPlan.Approved base cutLedger 0 192 :=
  Fast.add dictionary 64 to128 (by kernel_check_true)
private theorem to256 : orbitPlan.Approved base cutLedger 0 256 :=
  Fast.add dictionary 64 to192 (by kernel_check_true)
private theorem to320 : orbitPlan.Approved base cutLedger 0 320 :=
  Fast.add dictionary 64 to256 (by kernel_check_true)
private theorem to384 : orbitPlan.Approved base cutLedger 0 384 :=
  Fast.add dictionary 64 to320 (by kernel_check_true)
private theorem to448 : orbitPlan.Approved base cutLedger 0 448 :=
  Fast.add dictionary 64 to384 (by kernel_check_true)
private theorem to512 : orbitPlan.Approved base cutLedger 0 512 :=
  Fast.add dictionary 64 to448 (by kernel_check_true)
private theorem to576 : orbitPlan.Approved base cutLedger 0 576 :=
  Fast.add dictionary 64 to512 (by kernel_check_true)
private theorem to640 : orbitPlan.Approved base cutLedger 0 640 :=
  Fast.add dictionary 64 to576 (by kernel_check_true)
private theorem to704 : orbitPlan.Approved base cutLedger 0 704 :=
  Fast.add dictionary 64 to640 (by kernel_check_true)
private theorem to768 : orbitPlan.Approved base cutLedger 0 768 :=
  Fast.add dictionary 64 to704 (by kernel_check_true)
private theorem to832 : orbitPlan.Approved base cutLedger 0 832 :=
  Fast.add dictionary 64 to768 (by kernel_check_true)
private theorem to896 : orbitPlan.Approved base cutLedger 0 896 :=
  Fast.add dictionary 64 to832 (by kernel_check_true)
private theorem to960 : orbitPlan.Approved base cutLedger 0 960 :=
  Fast.add dictionary 64 to896 (by kernel_check_true)
private theorem to1024 : orbitPlan.Approved base cutLedger 0 1024 :=
  Fast.add dictionary 64 to960 (by kernel_check_true)
private theorem to1088 : orbitPlan.Approved base cutLedger 0 1088 :=
  Fast.add dictionary 64 to1024 (by kernel_check_true)
private theorem to1152 : orbitPlan.Approved base cutLedger 0 1152 :=
  Fast.add dictionary 64 to1088 (by kernel_check_true)
private theorem to1216 : orbitPlan.Approved base cutLedger 0 1216 :=
  Fast.add dictionary 64 to1152 (by kernel_check_true)
private theorem to1280 : orbitPlan.Approved base cutLedger 0 1280 :=
  Fast.add dictionary 64 to1216 (by kernel_check_true)
private theorem to1344 : orbitPlan.Approved base cutLedger 0 1344 :=
  Fast.add dictionary 64 to1280 (by kernel_check_true)
private theorem to1408 : orbitPlan.Approved base cutLedger 0 1408 :=
  Fast.add dictionary 64 to1344 (by kernel_check_true)
private theorem to1472 : orbitPlan.Approved base cutLedger 0 1472 :=
  Fast.add dictionary 64 to1408 (by kernel_check_true)
private theorem to1536 : orbitPlan.Approved base cutLedger 0 1536 :=
  Fast.add dictionary 64 to1472 (by kernel_check_true)
private theorem to1600 : orbitPlan.Approved base cutLedger 0 1600 :=
  Fast.add dictionary 64 to1536 (by kernel_check_true)
private theorem to1664 : orbitPlan.Approved base cutLedger 0 1664 :=
  Fast.add dictionary 64 to1600 (by kernel_check_true)
private theorem to1728 : orbitPlan.Approved base cutLedger 0 1728 :=
  Fast.add dictionary 64 to1664 (by kernel_check_true)
private theorem to1792 : orbitPlan.Approved base cutLedger 0 1792 :=
  Fast.add dictionary 64 to1728 (by kernel_check_true)
private theorem to1856 : orbitPlan.Approved base cutLedger 0 1856 :=
  Fast.add dictionary 64 to1792 (by kernel_check_true)
private theorem to1920 : orbitPlan.Approved base cutLedger 0 1920 :=
  Fast.add dictionary 64 to1856 (by kernel_check_true)
private theorem to1984 : orbitPlan.Approved base cutLedger 0 1984 :=
  Fast.add dictionary 64 to1920 (by kernel_check_true)
private theorem to2048 : orbitPlan.Approved base cutLedger 0 2048 :=
  Fast.add dictionary 64 to1984 (by kernel_check_true)
private theorem to2112 : orbitPlan.Approved base cutLedger 0 2112 :=
  Fast.add dictionary 64 to2048 (by kernel_check_true)
private theorem to2176 : orbitPlan.Approved base cutLedger 0 2176 :=
  Fast.add dictionary 64 to2112 (by kernel_check_true)
private theorem to2240 : orbitPlan.Approved base cutLedger 0 2240 :=
  Fast.add dictionary 64 to2176 (by kernel_check_true)
private theorem to2304 : orbitPlan.Approved base cutLedger 0 2304 :=
  Fast.add dictionary 64 to2240 (by kernel_check_true)
private theorem to2368 : orbitPlan.Approved base cutLedger 0 2368 :=
  Fast.add dictionary 64 to2304 (by kernel_check_true)
private theorem to2432 : orbitPlan.Approved base cutLedger 0 2432 :=
  Fast.add dictionary 64 to2368 (by kernel_check_true)
private theorem to2496 : orbitPlan.Approved base cutLedger 0 2496 :=
  Fast.add dictionary 64 to2432 (by kernel_check_true)
private theorem to2560 : orbitPlan.Approved base cutLedger 0 2560 :=
  Fast.add dictionary 64 to2496 (by kernel_check_true)
private theorem to2624 : orbitPlan.Approved base cutLedger 0 2624 :=
  Fast.add dictionary 64 to2560 (by kernel_check_true)
private theorem to2688 : orbitPlan.Approved base cutLedger 0 2688 :=
  Fast.add dictionary 64 to2624 (by kernel_check_true)
private theorem to2752 : orbitPlan.Approved base cutLedger 0 2752 :=
  Fast.add dictionary 64 to2688 (by kernel_check_true)
private theorem to2816 : orbitPlan.Approved base cutLedger 0 2816 :=
  Fast.add dictionary 64 to2752 (by kernel_check_true)
private theorem to2880 : orbitPlan.Approved base cutLedger 0 2880 :=
  Fast.add dictionary 64 to2816 (by kernel_check_true)
private theorem to2944 : orbitPlan.Approved base cutLedger 0 2944 :=
  Fast.add dictionary 64 to2880 (by kernel_check_true)
private theorem to3008 : orbitPlan.Approved base cutLedger 0 3008 :=
  Fast.add dictionary 64 to2944 (by kernel_check_true)
private theorem to3072 : orbitPlan.Approved base cutLedger 0 3072 :=
  Fast.add dictionary 64 to3008 (by kernel_check_true)
private theorem to3136 : orbitPlan.Approved base cutLedger 0 3136 :=
  Fast.add dictionary 64 to3072 (by kernel_check_true)
private theorem to3200 : orbitPlan.Approved base cutLedger 0 3200 :=
  Fast.add dictionary 64 to3136 (by kernel_check_true)
private theorem to3264 : orbitPlan.Approved base cutLedger 0 3264 :=
  Fast.add dictionary 64 to3200 (by kernel_check_true)
private theorem to3328 : orbitPlan.Approved base cutLedger 0 3328 :=
  Fast.add dictionary 64 to3264 (by kernel_check_true)
private theorem to3392 : orbitPlan.Approved base cutLedger 0 3392 :=
  Fast.add dictionary 64 to3328 (by kernel_check_true)
private theorem to3456 : orbitPlan.Approved base cutLedger 0 3456 :=
  Fast.add dictionary 64 to3392 (by kernel_check_true)
private theorem to3520 : orbitPlan.Approved base cutLedger 0 3520 :=
  Fast.add dictionary 64 to3456 (by kernel_check_true)
private theorem to3584 : orbitPlan.Approved base cutLedger 0 3584 :=
  Fast.add dictionary 64 to3520 (by kernel_check_true)
private theorem to3648 : orbitPlan.Approved base cutLedger 0 3648 :=
  Fast.add dictionary 64 to3584 (by kernel_check_true)
private theorem to3712 : orbitPlan.Approved base cutLedger 0 3712 :=
  Fast.add dictionary 64 to3648 (by kernel_check_true)
private theorem to3776 : orbitPlan.Approved base cutLedger 0 3776 :=
  Fast.add dictionary 64 to3712 (by kernel_check_true)
private theorem to3840 : orbitPlan.Approved base cutLedger 0 3840 :=
  Fast.add dictionary 64 to3776 (by kernel_check_true)
private theorem to3904 : orbitPlan.Approved base cutLedger 0 3904 :=
  Fast.add dictionary 64 to3840 (by kernel_check_true)
private theorem to3968 : orbitPlan.Approved base cutLedger 0 3968 :=
  Fast.add dictionary 64 to3904 (by kernel_check_true)
private theorem to4032 : orbitPlan.Approved base cutLedger 0 4032 :=
  Fast.add dictionary 64 to3968 (by kernel_check_true)
private theorem to4096 : orbitPlan.Approved base cutLedger 0 4096 :=
  Fast.add dictionary 64 to4032 (by kernel_check_true)
private theorem to4160 : orbitPlan.Approved base cutLedger 0 4160 :=
  Fast.add dictionary 64 to4096 (by kernel_check_true)
private theorem to4224 : orbitPlan.Approved base cutLedger 0 4224 :=
  Fast.add dictionary 64 to4160 (by kernel_check_true)
private theorem to4288 : orbitPlan.Approved base cutLedger 0 4288 :=
  Fast.add dictionary 64 to4224 (by kernel_check_true)
private theorem to4352 : orbitPlan.Approved base cutLedger 0 4352 :=
  Fast.add dictionary 64 to4288 (by kernel_check_true)
private theorem to4416 : orbitPlan.Approved base cutLedger 0 4416 :=
  Fast.add dictionary 64 to4352 (by kernel_check_true)
private theorem to4480 : orbitPlan.Approved base cutLedger 0 4480 :=
  Fast.add dictionary 64 to4416 (by kernel_check_true)
private theorem to4544 : orbitPlan.Approved base cutLedger 0 4544 :=
  Fast.add dictionary 64 to4480 (by kernel_check_true)
private theorem to4608 : orbitPlan.Approved base cutLedger 0 4608 :=
  Fast.add dictionary 64 to4544 (by kernel_check_true)
private theorem to4672 : orbitPlan.Approved base cutLedger 0 4672 :=
  Fast.add dictionary 64 to4608 (by kernel_check_true)
private theorem to4736 : orbitPlan.Approved base cutLedger 0 4736 :=
  Fast.add dictionary 64 to4672 (by kernel_check_true)
private theorem to4800 : orbitPlan.Approved base cutLedger 0 4800 :=
  Fast.add dictionary 64 to4736 (by kernel_check_true)
private theorem to4864 : orbitPlan.Approved base cutLedger 0 4864 :=
  Fast.add dictionary 64 to4800 (by kernel_check_true)
private theorem to4928 : orbitPlan.Approved base cutLedger 0 4928 :=
  Fast.add dictionary 64 to4864 (by kernel_check_true)
private theorem to4992 : orbitPlan.Approved base cutLedger 0 4992 :=
  Fast.add dictionary 64 to4928 (by kernel_check_true)
private theorem to5056 : orbitPlan.Approved base cutLedger 0 5056 :=
  Fast.add dictionary 64 to4992 (by kernel_check_true)
private theorem to5120 : orbitPlan.Approved base cutLedger 0 5120 :=
  Fast.add dictionary 64 to5056 (by kernel_check_true)
private theorem to5184 : orbitPlan.Approved base cutLedger 0 5184 :=
  Fast.add dictionary 64 to5120 (by kernel_check_true)
private theorem to5248 : orbitPlan.Approved base cutLedger 0 5248 :=
  Fast.add dictionary 64 to5184 (by kernel_check_true)
private theorem to5312 : orbitPlan.Approved base cutLedger 0 5312 :=
  Fast.add dictionary 64 to5248 (by kernel_check_true)
private theorem to5376 : orbitPlan.Approved base cutLedger 0 5376 :=
  Fast.add dictionary 64 to5312 (by kernel_check_true)
private theorem to5440 : orbitPlan.Approved base cutLedger 0 5440 :=
  Fast.add dictionary 64 to5376 (by kernel_check_true)
private theorem to5504 : orbitPlan.Approved base cutLedger 0 5504 :=
  Fast.add dictionary 64 to5440 (by kernel_check_true)
private theorem to5568 : orbitPlan.Approved base cutLedger 0 5568 :=
  Fast.add dictionary 64 to5504 (by kernel_check_true)
private theorem to5632 : orbitPlan.Approved base cutLedger 0 5632 :=
  Fast.add dictionary 64 to5568 (by kernel_check_true)
private theorem to5696 : orbitPlan.Approved base cutLedger 0 5696 :=
  Fast.add dictionary 64 to5632 (by kernel_check_true)
private theorem to5760 : orbitPlan.Approved base cutLedger 0 5760 :=
  Fast.add dictionary 64 to5696 (by kernel_check_true)
private theorem to5824 : orbitPlan.Approved base cutLedger 0 5824 :=
  Fast.add dictionary 64 to5760 (by kernel_check_true)
private theorem to5888 : orbitPlan.Approved base cutLedger 0 5888 :=
  Fast.add dictionary 64 to5824 (by kernel_check_true)
private theorem to5952 : orbitPlan.Approved base cutLedger 0 5952 :=
  Fast.add dictionary 64 to5888 (by kernel_check_true)
private theorem to6016 : orbitPlan.Approved base cutLedger 0 6016 :=
  Fast.add dictionary 64 to5952 (by kernel_check_true)
private theorem to6080 : orbitPlan.Approved base cutLedger 0 6080 :=
  Fast.add dictionary 64 to6016 (by kernel_check_true)
private theorem to6144 : orbitPlan.Approved base cutLedger 0 6144 :=
  Fast.add dictionary 64 to6080 (by kernel_check_true)
private theorem to6208 : orbitPlan.Approved base cutLedger 0 6208 :=
  Fast.add dictionary 64 to6144 (by kernel_check_true)
private theorem to6272 : orbitPlan.Approved base cutLedger 0 6272 :=
  Fast.add dictionary 64 to6208 (by kernel_check_true)
private theorem to6336 : orbitPlan.Approved base cutLedger 0 6336 :=
  Fast.add dictionary 64 to6272 (by kernel_check_true)
private theorem to6400 : orbitPlan.Approved base cutLedger 0 6400 :=
  Fast.add dictionary 64 to6336 (by kernel_check_true)
private theorem to6464 : orbitPlan.Approved base cutLedger 0 6464 :=
  Fast.add dictionary 64 to6400 (by kernel_check_true)
private theorem to6528 : orbitPlan.Approved base cutLedger 0 6528 :=
  Fast.add dictionary 64 to6464 (by kernel_check_true)
private theorem to6592 : orbitPlan.Approved base cutLedger 0 6592 :=
  Fast.add dictionary 64 to6528 (by kernel_check_true)
private theorem to6656 : orbitPlan.Approved base cutLedger 0 6656 :=
  Fast.add dictionary 64 to6592 (by kernel_check_true)
private theorem to6720 : orbitPlan.Approved base cutLedger 0 6720 :=
  Fast.add dictionary 64 to6656 (by kernel_check_true)
private theorem to6784 : orbitPlan.Approved base cutLedger 0 6784 :=
  Fast.add dictionary 64 to6720 (by kernel_check_true)
private theorem to6848 : orbitPlan.Approved base cutLedger 0 6848 :=
  Fast.add dictionary 64 to6784 (by kernel_check_true)
private theorem to6912 : orbitPlan.Approved base cutLedger 0 6912 :=
  Fast.add dictionary 64 to6848 (by kernel_check_true)
private theorem to6976 : orbitPlan.Approved base cutLedger 0 6976 :=
  Fast.add dictionary 64 to6912 (by kernel_check_true)
private theorem to7040 : orbitPlan.Approved base cutLedger 0 7040 :=
  Fast.add dictionary 64 to6976 (by kernel_check_true)
private theorem to7104 : orbitPlan.Approved base cutLedger 0 7104 :=
  Fast.add dictionary 64 to7040 (by kernel_check_true)
private theorem to7168 : orbitPlan.Approved base cutLedger 0 7168 :=
  Fast.add dictionary 64 to7104 (by kernel_check_true)
private theorem to7232 : orbitPlan.Approved base cutLedger 0 7232 :=
  Fast.add dictionary 64 to7168 (by kernel_check_true)
private theorem to7296 : orbitPlan.Approved base cutLedger 0 7296 :=
  Fast.add dictionary 64 to7232 (by kernel_check_true)
private theorem to7360 : orbitPlan.Approved base cutLedger 0 7360 :=
  Fast.add dictionary 64 to7296 (by kernel_check_true)
private theorem to7424 : orbitPlan.Approved base cutLedger 0 7424 :=
  Fast.add dictionary 64 to7360 (by kernel_check_true)
private theorem to7488 : orbitPlan.Approved base cutLedger 0 7488 :=
  Fast.add dictionary 64 to7424 (by kernel_check_true)
private theorem to7552 : orbitPlan.Approved base cutLedger 0 7552 :=
  Fast.add dictionary 64 to7488 (by kernel_check_true)
private theorem to7616 : orbitPlan.Approved base cutLedger 0 7616 :=
  Fast.add dictionary 64 to7552 (by kernel_check_true)
private theorem to7680 : orbitPlan.Approved base cutLedger 0 7680 :=
  Fast.add dictionary 64 to7616 (by kernel_check_true)
private theorem to7744 : orbitPlan.Approved base cutLedger 0 7744 :=
  Fast.add dictionary 64 to7680 (by kernel_check_true)
private theorem to7808 : orbitPlan.Approved base cutLedger 0 7808 :=
  Fast.add dictionary 64 to7744 (by kernel_check_true)
private theorem to7872 : orbitPlan.Approved base cutLedger 0 7872 :=
  Fast.add dictionary 64 to7808 (by kernel_check_true)
private theorem to7936 : orbitPlan.Approved base cutLedger 0 7936 :=
  Fast.add dictionary 64 to7872 (by kernel_check_true)
private theorem to8000 : orbitPlan.Approved base cutLedger 0 8000 :=
  Fast.add dictionary 64 to7936 (by kernel_check_true)
private theorem to8064 : orbitPlan.Approved base cutLedger 0 8064 :=
  Fast.add dictionary 64 to8000 (by kernel_check_true)
private theorem to8128 : orbitPlan.Approved base cutLedger 0 8128 :=
  Fast.add dictionary 64 to8064 (by kernel_check_true)
private theorem to8192 : orbitPlan.Approved base cutLedger 0 8192 :=
  Fast.add dictionary 64 to8128 (by kernel_check_true)

theorem paid0to8192 : orbitPlan.Approved base cutLedger 0 8192 := to8192

end Levine.BookPair.ResidualTransfers.Row8133
