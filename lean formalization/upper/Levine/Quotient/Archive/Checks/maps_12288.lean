import Levine.Quotient.Archive.Atlas
import Levine.Quotient.CensusActionsWide

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_maps_12288 : Holds (wideChecked groupMap groupEdge) 12288 12320 := @tile (wideChecked groupMap groupEdge) 12288 32 (by decide)

private theorem tile_maps_12320 : Holds (wideChecked groupMap groupEdge) 12320 12352 := @tile (wideChecked groupMap groupEdge) 12320 32 (by decide)

private theorem tile_maps_12352 : Holds (wideChecked groupMap groupEdge) 12352 12384 := @tile (wideChecked groupMap groupEdge) 12352 32 (by decide)

private theorem tile_maps_12384 : Holds (wideChecked groupMap groupEdge) 12384 12416 := @tile (wideChecked groupMap groupEdge) 12384 32 (by decide)

private theorem tile_maps_12416 : Holds (wideChecked groupMap groupEdge) 12416 12448 := @tile (wideChecked groupMap groupEdge) 12416 32 (by decide)

private theorem tile_maps_12448 : Holds (wideChecked groupMap groupEdge) 12448 12480 := @tile (wideChecked groupMap groupEdge) 12448 32 (by decide)

private theorem tile_maps_12480 : Holds (wideChecked groupMap groupEdge) 12480 12512 := @tile (wideChecked groupMap groupEdge) 12480 32 (by decide)

private theorem tile_maps_12512 : Holds (wideChecked groupMap groupEdge) 12512 12544 := @tile (wideChecked groupMap groupEdge) 12512 32 (by decide)

private theorem tile_maps_12544 : Holds (wideChecked groupMap groupEdge) 12544 12576 := @tile (wideChecked groupMap groupEdge) 12544 32 (by decide)

private theorem tile_maps_12576 : Holds (wideChecked groupMap groupEdge) 12576 12608 := @tile (wideChecked groupMap groupEdge) 12576 32 (by decide)

private theorem tile_maps_12608 : Holds (wideChecked groupMap groupEdge) 12608 12640 := @tile (wideChecked groupMap groupEdge) 12608 32 (by decide)

private theorem tile_maps_12640 : Holds (wideChecked groupMap groupEdge) 12640 12672 := @tile (wideChecked groupMap groupEdge) 12640 32 (by decide)

private theorem tile_maps_12672 : Holds (wideChecked groupMap groupEdge) 12672 12704 := @tile (wideChecked groupMap groupEdge) 12672 32 (by decide)

private theorem tile_maps_12704 : Holds (wideChecked groupMap groupEdge) 12704 12736 := @tile (wideChecked groupMap groupEdge) 12704 32 (by decide)

private theorem tile_maps_12736 : Holds (wideChecked groupMap groupEdge) 12736 12768 := @tile (wideChecked groupMap groupEdge) 12736 32 (by decide)

private theorem tile_maps_12768 : Holds (wideChecked groupMap groupEdge) 12768 12800 := @tile (wideChecked groupMap groupEdge) 12768 32 (by decide)

private theorem tile_maps_12800 : Holds (wideChecked groupMap groupEdge) 12800 12832 := @tile (wideChecked groupMap groupEdge) 12800 32 (by decide)

private theorem tile_maps_12832 : Holds (wideChecked groupMap groupEdge) 12832 12864 := @tile (wideChecked groupMap groupEdge) 12832 32 (by decide)

private theorem tile_maps_12864 : Holds (wideChecked groupMap groupEdge) 12864 12896 := @tile (wideChecked groupMap groupEdge) 12864 32 (by decide)

private theorem tile_maps_12896 : Holds (wideChecked groupMap groupEdge) 12896 12928 := @tile (wideChecked groupMap groupEdge) 12896 32 (by decide)

private theorem tile_maps_12928 : Holds (wideChecked groupMap groupEdge) 12928 12960 := @tile (wideChecked groupMap groupEdge) 12928 32 (by decide)

private theorem tile_maps_12960 : Holds (wideChecked groupMap groupEdge) 12960 12992 := @tile (wideChecked groupMap groupEdge) 12960 32 (by decide)

private theorem tile_maps_12992 : Holds (wideChecked groupMap groupEdge) 12992 13024 := @tile (wideChecked groupMap groupEdge) 12992 32 (by decide)

private theorem tile_maps_13024 : Holds (wideChecked groupMap groupEdge) 13024 13056 := @tile (wideChecked groupMap groupEdge) 13024 32 (by decide)

private theorem tile_maps_13056 : Holds (wideChecked groupMap groupEdge) 13056 13088 := @tile (wideChecked groupMap groupEdge) 13056 32 (by decide)

private theorem tile_maps_13088 : Holds (wideChecked groupMap groupEdge) 13088 13120 := @tile (wideChecked groupMap groupEdge) 13088 32 (by decide)

private theorem tile_maps_13120 : Holds (wideChecked groupMap groupEdge) 13120 13152 := @tile (wideChecked groupMap groupEdge) 13120 32 (by decide)

private theorem tile_maps_13152 : Holds (wideChecked groupMap groupEdge) 13152 13184 := @tile (wideChecked groupMap groupEdge) 13152 32 (by decide)

private theorem tile_maps_13184 : Holds (wideChecked groupMap groupEdge) 13184 13216 := @tile (wideChecked groupMap groupEdge) 13184 32 (by decide)

private theorem tile_maps_13216 : Holds (wideChecked groupMap groupEdge) 13216 13248 := @tile (wideChecked groupMap groupEdge) 13216 32 (by decide)

private theorem tile_maps_13248 : Holds (wideChecked groupMap groupEdge) 13248 13280 := @tile (wideChecked groupMap groupEdge) 13248 32 (by decide)

private theorem tile_maps_13280 : Holds (wideChecked groupMap groupEdge) 13280 13312 := @tile (wideChecked groupMap groupEdge) 13280 32 (by decide)

theorem maps_12288 : Holds (wideChecked groupMap groupEdge) 12288 13312 :=
  (join (join (join (join (join tile_maps_12288 tile_maps_12320) (join tile_maps_12352 tile_maps_12384)) (join (join tile_maps_12416 tile_maps_12448) (join tile_maps_12480 tile_maps_12512))) (join (join (join tile_maps_12544 tile_maps_12576) (join tile_maps_12608 tile_maps_12640)) (join (join tile_maps_12672 tile_maps_12704) (join tile_maps_12736 tile_maps_12768)))) (join (join (join (join tile_maps_12800 tile_maps_12832) (join tile_maps_12864 tile_maps_12896)) (join (join tile_maps_12928 tile_maps_12960) (join tile_maps_12992 tile_maps_13024))) (join (join (join tile_maps_13056 tile_maps_13088) (join tile_maps_13120 tile_maps_13152)) (join (join tile_maps_13184 tile_maps_13216) (join tile_maps_13248 tile_maps_13280)))))

private theorem tile_maps_13312 : Holds (wideChecked groupMap groupEdge) 13312 13344 := @tile (wideChecked groupMap groupEdge) 13312 32 (by decide)

private theorem tile_maps_13344 : Holds (wideChecked groupMap groupEdge) 13344 13376 := @tile (wideChecked groupMap groupEdge) 13344 32 (by decide)

private theorem tile_maps_13376 : Holds (wideChecked groupMap groupEdge) 13376 13408 := @tile (wideChecked groupMap groupEdge) 13376 32 (by decide)

private theorem tile_maps_13408 : Holds (wideChecked groupMap groupEdge) 13408 13440 := @tile (wideChecked groupMap groupEdge) 13408 32 (by decide)

private theorem tile_maps_13440 : Holds (wideChecked groupMap groupEdge) 13440 13472 := @tile (wideChecked groupMap groupEdge) 13440 32 (by decide)

private theorem tile_maps_13472 : Holds (wideChecked groupMap groupEdge) 13472 13504 := @tile (wideChecked groupMap groupEdge) 13472 32 (by decide)

private theorem tile_maps_13504 : Holds (wideChecked groupMap groupEdge) 13504 13536 := @tile (wideChecked groupMap groupEdge) 13504 32 (by decide)

private theorem tile_maps_13536 : Holds (wideChecked groupMap groupEdge) 13536 13568 := @tile (wideChecked groupMap groupEdge) 13536 32 (by decide)

private theorem tile_maps_13568 : Holds (wideChecked groupMap groupEdge) 13568 13600 := @tile (wideChecked groupMap groupEdge) 13568 32 (by decide)

private theorem tile_maps_13600 : Holds (wideChecked groupMap groupEdge) 13600 13632 := @tile (wideChecked groupMap groupEdge) 13600 32 (by decide)

private theorem tile_maps_13632 : Holds (wideChecked groupMap groupEdge) 13632 13664 := @tile (wideChecked groupMap groupEdge) 13632 32 (by decide)

private theorem tile_maps_13664 : Holds (wideChecked groupMap groupEdge) 13664 13696 := @tile (wideChecked groupMap groupEdge) 13664 32 (by decide)

private theorem tile_maps_13696 : Holds (wideChecked groupMap groupEdge) 13696 13728 := @tile (wideChecked groupMap groupEdge) 13696 32 (by decide)

private theorem tile_maps_13728 : Holds (wideChecked groupMap groupEdge) 13728 13760 := @tile (wideChecked groupMap groupEdge) 13728 32 (by decide)

private theorem tile_maps_13760 : Holds (wideChecked groupMap groupEdge) 13760 13792 := @tile (wideChecked groupMap groupEdge) 13760 32 (by decide)

private theorem tile_maps_13792 : Holds (wideChecked groupMap groupEdge) 13792 13824 := @tile (wideChecked groupMap groupEdge) 13792 32 (by decide)

private theorem tile_maps_13824 : Holds (wideChecked groupMap groupEdge) 13824 13856 := @tile (wideChecked groupMap groupEdge) 13824 32 (by decide)

private theorem tile_maps_13856 : Holds (wideChecked groupMap groupEdge) 13856 13888 := @tile (wideChecked groupMap groupEdge) 13856 32 (by decide)

private theorem tile_maps_13888 : Holds (wideChecked groupMap groupEdge) 13888 13920 := @tile (wideChecked groupMap groupEdge) 13888 32 (by decide)

private theorem tile_maps_13920 : Holds (wideChecked groupMap groupEdge) 13920 13952 := @tile (wideChecked groupMap groupEdge) 13920 32 (by decide)

private theorem tile_maps_13952 : Holds (wideChecked groupMap groupEdge) 13952 13984 := @tile (wideChecked groupMap groupEdge) 13952 32 (by decide)

private theorem tile_maps_13984 : Holds (wideChecked groupMap groupEdge) 13984 14016 := @tile (wideChecked groupMap groupEdge) 13984 32 (by decide)

private theorem tile_maps_14016 : Holds (wideChecked groupMap groupEdge) 14016 14048 := @tile (wideChecked groupMap groupEdge) 14016 32 (by decide)

private theorem tile_maps_14048 : Holds (wideChecked groupMap groupEdge) 14048 14080 := @tile (wideChecked groupMap groupEdge) 14048 32 (by decide)

private theorem tile_maps_14080 : Holds (wideChecked groupMap groupEdge) 14080 14112 := @tile (wideChecked groupMap groupEdge) 14080 32 (by decide)

private theorem tile_maps_14112 : Holds (wideChecked groupMap groupEdge) 14112 14144 := @tile (wideChecked groupMap groupEdge) 14112 32 (by decide)

private theorem tile_maps_14144 : Holds (wideChecked groupMap groupEdge) 14144 14176 := @tile (wideChecked groupMap groupEdge) 14144 32 (by decide)

private theorem tile_maps_14176 : Holds (wideChecked groupMap groupEdge) 14176 14208 := @tile (wideChecked groupMap groupEdge) 14176 32 (by decide)

private theorem tile_maps_14208 : Holds (wideChecked groupMap groupEdge) 14208 14240 := @tile (wideChecked groupMap groupEdge) 14208 32 (by decide)

private theorem tile_maps_14240 : Holds (wideChecked groupMap groupEdge) 14240 14272 := @tile (wideChecked groupMap groupEdge) 14240 32 (by decide)

private theorem tile_maps_14272 : Holds (wideChecked groupMap groupEdge) 14272 14304 := @tile (wideChecked groupMap groupEdge) 14272 32 (by decide)

private theorem tile_maps_14304 : Holds (wideChecked groupMap groupEdge) 14304 14336 := @tile (wideChecked groupMap groupEdge) 14304 32 (by decide)

theorem maps_13312 : Holds (wideChecked groupMap groupEdge) 13312 14336 :=
  (join (join (join (join (join tile_maps_13312 tile_maps_13344) (join tile_maps_13376 tile_maps_13408)) (join (join tile_maps_13440 tile_maps_13472) (join tile_maps_13504 tile_maps_13536))) (join (join (join tile_maps_13568 tile_maps_13600) (join tile_maps_13632 tile_maps_13664)) (join (join tile_maps_13696 tile_maps_13728) (join tile_maps_13760 tile_maps_13792)))) (join (join (join (join tile_maps_13824 tile_maps_13856) (join tile_maps_13888 tile_maps_13920)) (join (join tile_maps_13952 tile_maps_13984) (join tile_maps_14016 tile_maps_14048))) (join (join (join tile_maps_14080 tile_maps_14112) (join tile_maps_14144 tile_maps_14176)) (join (join tile_maps_14208 tile_maps_14240) (join tile_maps_14272 tile_maps_14304)))))

private theorem tile_maps_14336 : Holds (wideChecked groupMap groupEdge) 14336 14368 := @tile (wideChecked groupMap groupEdge) 14336 32 (by decide)

private theorem tile_maps_14368 : Holds (wideChecked groupMap groupEdge) 14368 14400 := @tile (wideChecked groupMap groupEdge) 14368 32 (by decide)

private theorem tile_maps_14400 : Holds (wideChecked groupMap groupEdge) 14400 14432 := @tile (wideChecked groupMap groupEdge) 14400 32 (by decide)

private theorem tile_maps_14432 : Holds (wideChecked groupMap groupEdge) 14432 14464 := @tile (wideChecked groupMap groupEdge) 14432 32 (by decide)

private theorem tile_maps_14464 : Holds (wideChecked groupMap groupEdge) 14464 14496 := @tile (wideChecked groupMap groupEdge) 14464 32 (by decide)

private theorem tile_maps_14496 : Holds (wideChecked groupMap groupEdge) 14496 14528 := @tile (wideChecked groupMap groupEdge) 14496 32 (by decide)

private theorem tile_maps_14528 : Holds (wideChecked groupMap groupEdge) 14528 14560 := @tile (wideChecked groupMap groupEdge) 14528 32 (by decide)

private theorem tile_maps_14560 : Holds (wideChecked groupMap groupEdge) 14560 14592 := @tile (wideChecked groupMap groupEdge) 14560 32 (by decide)

private theorem tile_maps_14592 : Holds (wideChecked groupMap groupEdge) 14592 14624 := @tile (wideChecked groupMap groupEdge) 14592 32 (by decide)

private theorem tile_maps_14624 : Holds (wideChecked groupMap groupEdge) 14624 14656 := @tile (wideChecked groupMap groupEdge) 14624 32 (by decide)

private theorem tile_maps_14656 : Holds (wideChecked groupMap groupEdge) 14656 14688 := @tile (wideChecked groupMap groupEdge) 14656 32 (by decide)

private theorem tile_maps_14688 : Holds (wideChecked groupMap groupEdge) 14688 14720 := @tile (wideChecked groupMap groupEdge) 14688 32 (by decide)

private theorem tile_maps_14720 : Holds (wideChecked groupMap groupEdge) 14720 14752 := @tile (wideChecked groupMap groupEdge) 14720 32 (by decide)

private theorem tile_maps_14752 : Holds (wideChecked groupMap groupEdge) 14752 14784 := @tile (wideChecked groupMap groupEdge) 14752 32 (by decide)

private theorem tile_maps_14784 : Holds (wideChecked groupMap groupEdge) 14784 14816 := @tile (wideChecked groupMap groupEdge) 14784 32 (by decide)

private theorem tile_maps_14816 : Holds (wideChecked groupMap groupEdge) 14816 14848 := @tile (wideChecked groupMap groupEdge) 14816 32 (by decide)

private theorem tile_maps_14848 : Holds (wideChecked groupMap groupEdge) 14848 14880 := @tile (wideChecked groupMap groupEdge) 14848 32 (by decide)

private theorem tile_maps_14880 : Holds (wideChecked groupMap groupEdge) 14880 14912 := @tile (wideChecked groupMap groupEdge) 14880 32 (by decide)

private theorem tile_maps_14912 : Holds (wideChecked groupMap groupEdge) 14912 14944 := @tile (wideChecked groupMap groupEdge) 14912 32 (by decide)

private theorem tile_maps_14944 : Holds (wideChecked groupMap groupEdge) 14944 14976 := @tile (wideChecked groupMap groupEdge) 14944 32 (by decide)

private theorem tile_maps_14976 : Holds (wideChecked groupMap groupEdge) 14976 15008 := @tile (wideChecked groupMap groupEdge) 14976 32 (by decide)

private theorem tile_maps_15008 : Holds (wideChecked groupMap groupEdge) 15008 15040 := @tile (wideChecked groupMap groupEdge) 15008 32 (by decide)

private theorem tile_maps_15040 : Holds (wideChecked groupMap groupEdge) 15040 15072 := @tile (wideChecked groupMap groupEdge) 15040 32 (by decide)

private theorem tile_maps_15072 : Holds (wideChecked groupMap groupEdge) 15072 15104 := @tile (wideChecked groupMap groupEdge) 15072 32 (by decide)

private theorem tile_maps_15104 : Holds (wideChecked groupMap groupEdge) 15104 15136 := @tile (wideChecked groupMap groupEdge) 15104 32 (by decide)

private theorem tile_maps_15136 : Holds (wideChecked groupMap groupEdge) 15136 15168 := @tile (wideChecked groupMap groupEdge) 15136 32 (by decide)

private theorem tile_maps_15168 : Holds (wideChecked groupMap groupEdge) 15168 15200 := @tile (wideChecked groupMap groupEdge) 15168 32 (by decide)

private theorem tile_maps_15200 : Holds (wideChecked groupMap groupEdge) 15200 15232 := @tile (wideChecked groupMap groupEdge) 15200 32 (by decide)

private theorem tile_maps_15232 : Holds (wideChecked groupMap groupEdge) 15232 15264 := @tile (wideChecked groupMap groupEdge) 15232 32 (by decide)

private theorem tile_maps_15264 : Holds (wideChecked groupMap groupEdge) 15264 15296 := @tile (wideChecked groupMap groupEdge) 15264 32 (by decide)

private theorem tile_maps_15296 : Holds (wideChecked groupMap groupEdge) 15296 15328 := @tile (wideChecked groupMap groupEdge) 15296 32 (by decide)

private theorem tile_maps_15328 : Holds (wideChecked groupMap groupEdge) 15328 15360 := @tile (wideChecked groupMap groupEdge) 15328 32 (by decide)

theorem maps_14336 : Holds (wideChecked groupMap groupEdge) 14336 15360 :=
  (join (join (join (join (join tile_maps_14336 tile_maps_14368) (join tile_maps_14400 tile_maps_14432)) (join (join tile_maps_14464 tile_maps_14496) (join tile_maps_14528 tile_maps_14560))) (join (join (join tile_maps_14592 tile_maps_14624) (join tile_maps_14656 tile_maps_14688)) (join (join tile_maps_14720 tile_maps_14752) (join tile_maps_14784 tile_maps_14816)))) (join (join (join (join tile_maps_14848 tile_maps_14880) (join tile_maps_14912 tile_maps_14944)) (join (join tile_maps_14976 tile_maps_15008) (join tile_maps_15040 tile_maps_15072))) (join (join (join tile_maps_15104 tile_maps_15136) (join tile_maps_15168 tile_maps_15200)) (join (join tile_maps_15232 tile_maps_15264) (join tile_maps_15296 tile_maps_15328)))))

private theorem tile_maps_15360 : Holds (wideChecked groupMap groupEdge) 15360 15392 := @tile (wideChecked groupMap groupEdge) 15360 32 (by decide)

private theorem tile_maps_15392 : Holds (wideChecked groupMap groupEdge) 15392 15424 := @tile (wideChecked groupMap groupEdge) 15392 32 (by decide)

private theorem tile_maps_15424 : Holds (wideChecked groupMap groupEdge) 15424 15456 := @tile (wideChecked groupMap groupEdge) 15424 32 (by decide)

private theorem tile_maps_15456 : Holds (wideChecked groupMap groupEdge) 15456 15488 := @tile (wideChecked groupMap groupEdge) 15456 32 (by decide)

private theorem tile_maps_15488 : Holds (wideChecked groupMap groupEdge) 15488 15520 := @tile (wideChecked groupMap groupEdge) 15488 32 (by decide)

private theorem tile_maps_15520 : Holds (wideChecked groupMap groupEdge) 15520 15552 := @tile (wideChecked groupMap groupEdge) 15520 32 (by decide)

private theorem tile_maps_15552 : Holds (wideChecked groupMap groupEdge) 15552 15584 := @tile (wideChecked groupMap groupEdge) 15552 32 (by decide)

private theorem tile_maps_15584 : Holds (wideChecked groupMap groupEdge) 15584 15616 := @tile (wideChecked groupMap groupEdge) 15584 32 (by decide)

private theorem tile_maps_15616 : Holds (wideChecked groupMap groupEdge) 15616 15648 := @tile (wideChecked groupMap groupEdge) 15616 32 (by decide)

private theorem tile_maps_15648 : Holds (wideChecked groupMap groupEdge) 15648 15680 := @tile (wideChecked groupMap groupEdge) 15648 32 (by decide)

private theorem tile_maps_15680 : Holds (wideChecked groupMap groupEdge) 15680 15712 := @tile (wideChecked groupMap groupEdge) 15680 32 (by decide)

private theorem tile_maps_15712 : Holds (wideChecked groupMap groupEdge) 15712 15744 := @tile (wideChecked groupMap groupEdge) 15712 32 (by decide)

private theorem tile_maps_15744 : Holds (wideChecked groupMap groupEdge) 15744 15776 := @tile (wideChecked groupMap groupEdge) 15744 32 (by decide)

private theorem tile_maps_15776 : Holds (wideChecked groupMap groupEdge) 15776 15808 := @tile (wideChecked groupMap groupEdge) 15776 32 (by decide)

private theorem tile_maps_15808 : Holds (wideChecked groupMap groupEdge) 15808 15840 := @tile (wideChecked groupMap groupEdge) 15808 32 (by decide)

private theorem tile_maps_15840 : Holds (wideChecked groupMap groupEdge) 15840 15872 := @tile (wideChecked groupMap groupEdge) 15840 32 (by decide)

private theorem tile_maps_15872 : Holds (wideChecked groupMap groupEdge) 15872 15904 := @tile (wideChecked groupMap groupEdge) 15872 32 (by decide)

private theorem tile_maps_15904 : Holds (wideChecked groupMap groupEdge) 15904 15936 := @tile (wideChecked groupMap groupEdge) 15904 32 (by decide)

private theorem tile_maps_15936 : Holds (wideChecked groupMap groupEdge) 15936 15968 := @tile (wideChecked groupMap groupEdge) 15936 32 (by decide)

private theorem tile_maps_15968 : Holds (wideChecked groupMap groupEdge) 15968 16000 := @tile (wideChecked groupMap groupEdge) 15968 32 (by decide)

private theorem tile_maps_16000 : Holds (wideChecked groupMap groupEdge) 16000 16032 := @tile (wideChecked groupMap groupEdge) 16000 32 (by decide)

private theorem tile_maps_16032 : Holds (wideChecked groupMap groupEdge) 16032 16064 := @tile (wideChecked groupMap groupEdge) 16032 32 (by decide)

private theorem tile_maps_16064 : Holds (wideChecked groupMap groupEdge) 16064 16096 := @tile (wideChecked groupMap groupEdge) 16064 32 (by decide)

private theorem tile_maps_16096 : Holds (wideChecked groupMap groupEdge) 16096 16128 := @tile (wideChecked groupMap groupEdge) 16096 32 (by decide)

private theorem tile_maps_16128 : Holds (wideChecked groupMap groupEdge) 16128 16160 := @tile (wideChecked groupMap groupEdge) 16128 32 (by decide)

private theorem tile_maps_16160 : Holds (wideChecked groupMap groupEdge) 16160 16192 := @tile (wideChecked groupMap groupEdge) 16160 32 (by decide)

private theorem tile_maps_16192 : Holds (wideChecked groupMap groupEdge) 16192 16224 := @tile (wideChecked groupMap groupEdge) 16192 32 (by decide)

private theorem tile_maps_16224 : Holds (wideChecked groupMap groupEdge) 16224 16256 := @tile (wideChecked groupMap groupEdge) 16224 32 (by decide)

private theorem tile_maps_16256 : Holds (wideChecked groupMap groupEdge) 16256 16288 := @tile (wideChecked groupMap groupEdge) 16256 32 (by decide)

private theorem tile_maps_16288 : Holds (wideChecked groupMap groupEdge) 16288 16320 := @tile (wideChecked groupMap groupEdge) 16288 32 (by decide)

private theorem tile_maps_16320 : Holds (wideChecked groupMap groupEdge) 16320 16352 := @tile (wideChecked groupMap groupEdge) 16320 32 (by decide)

private theorem tile_maps_16352 : Holds (wideChecked groupMap groupEdge) 16352 16384 := @tile (wideChecked groupMap groupEdge) 16352 32 (by decide)

theorem maps_15360 : Holds (wideChecked groupMap groupEdge) 15360 16384 :=
  (join (join (join (join (join tile_maps_15360 tile_maps_15392) (join tile_maps_15424 tile_maps_15456)) (join (join tile_maps_15488 tile_maps_15520) (join tile_maps_15552 tile_maps_15584))) (join (join (join tile_maps_15616 tile_maps_15648) (join tile_maps_15680 tile_maps_15712)) (join (join tile_maps_15744 tile_maps_15776) (join tile_maps_15808 tile_maps_15840)))) (join (join (join (join tile_maps_15872 tile_maps_15904) (join tile_maps_15936 tile_maps_15968)) (join (join tile_maps_16000 tile_maps_16032) (join tile_maps_16064 tile_maps_16096))) (join (join (join tile_maps_16128 tile_maps_16160) (join tile_maps_16192 tile_maps_16224)) (join (join tile_maps_16256 tile_maps_16288) (join tile_maps_16320 tile_maps_16352)))))

end Levine.SpaceCensus.Archive
