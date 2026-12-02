import Levine.Quotient.Archive.Atlas
import Levine.Quotient.CensusActionsWide

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_maps_16384 : Holds (wideChecked groupMap groupEdge) 16384 16416 := @tile (wideChecked groupMap groupEdge) 16384 32 (by decide)

private theorem tile_maps_16416 : Holds (wideChecked groupMap groupEdge) 16416 16448 := @tile (wideChecked groupMap groupEdge) 16416 32 (by decide)

private theorem tile_maps_16448 : Holds (wideChecked groupMap groupEdge) 16448 16480 := @tile (wideChecked groupMap groupEdge) 16448 32 (by decide)

private theorem tile_maps_16480 : Holds (wideChecked groupMap groupEdge) 16480 16512 := @tile (wideChecked groupMap groupEdge) 16480 32 (by decide)

private theorem tile_maps_16512 : Holds (wideChecked groupMap groupEdge) 16512 16544 := @tile (wideChecked groupMap groupEdge) 16512 32 (by decide)

private theorem tile_maps_16544 : Holds (wideChecked groupMap groupEdge) 16544 16576 := @tile (wideChecked groupMap groupEdge) 16544 32 (by decide)

private theorem tile_maps_16576 : Holds (wideChecked groupMap groupEdge) 16576 16608 := @tile (wideChecked groupMap groupEdge) 16576 32 (by decide)

private theorem tile_maps_16608 : Holds (wideChecked groupMap groupEdge) 16608 16640 := @tile (wideChecked groupMap groupEdge) 16608 32 (by decide)

private theorem tile_maps_16640 : Holds (wideChecked groupMap groupEdge) 16640 16672 := @tile (wideChecked groupMap groupEdge) 16640 32 (by decide)

private theorem tile_maps_16672 : Holds (wideChecked groupMap groupEdge) 16672 16704 := @tile (wideChecked groupMap groupEdge) 16672 32 (by decide)

private theorem tile_maps_16704 : Holds (wideChecked groupMap groupEdge) 16704 16736 := @tile (wideChecked groupMap groupEdge) 16704 32 (by decide)

private theorem tile_maps_16736 : Holds (wideChecked groupMap groupEdge) 16736 16768 := @tile (wideChecked groupMap groupEdge) 16736 32 (by decide)

private theorem tile_maps_16768 : Holds (wideChecked groupMap groupEdge) 16768 16800 := @tile (wideChecked groupMap groupEdge) 16768 32 (by decide)

private theorem tile_maps_16800 : Holds (wideChecked groupMap groupEdge) 16800 16832 := @tile (wideChecked groupMap groupEdge) 16800 32 (by decide)

private theorem tile_maps_16832 : Holds (wideChecked groupMap groupEdge) 16832 16864 := @tile (wideChecked groupMap groupEdge) 16832 32 (by decide)

private theorem tile_maps_16864 : Holds (wideChecked groupMap groupEdge) 16864 16896 := @tile (wideChecked groupMap groupEdge) 16864 32 (by decide)

private theorem tile_maps_16896 : Holds (wideChecked groupMap groupEdge) 16896 16928 := @tile (wideChecked groupMap groupEdge) 16896 32 (by decide)

private theorem tile_maps_16928 : Holds (wideChecked groupMap groupEdge) 16928 16960 := @tile (wideChecked groupMap groupEdge) 16928 32 (by decide)

private theorem tile_maps_16960 : Holds (wideChecked groupMap groupEdge) 16960 16992 := @tile (wideChecked groupMap groupEdge) 16960 32 (by decide)

private theorem tile_maps_16992 : Holds (wideChecked groupMap groupEdge) 16992 17024 := @tile (wideChecked groupMap groupEdge) 16992 32 (by decide)

private theorem tile_maps_17024 : Holds (wideChecked groupMap groupEdge) 17024 17056 := @tile (wideChecked groupMap groupEdge) 17024 32 (by decide)

private theorem tile_maps_17056 : Holds (wideChecked groupMap groupEdge) 17056 17088 := @tile (wideChecked groupMap groupEdge) 17056 32 (by decide)

private theorem tile_maps_17088 : Holds (wideChecked groupMap groupEdge) 17088 17120 := @tile (wideChecked groupMap groupEdge) 17088 32 (by decide)

private theorem tile_maps_17120 : Holds (wideChecked groupMap groupEdge) 17120 17152 := @tile (wideChecked groupMap groupEdge) 17120 32 (by decide)

private theorem tile_maps_17152 : Holds (wideChecked groupMap groupEdge) 17152 17184 := @tile (wideChecked groupMap groupEdge) 17152 32 (by decide)

private theorem tile_maps_17184 : Holds (wideChecked groupMap groupEdge) 17184 17216 := @tile (wideChecked groupMap groupEdge) 17184 32 (by decide)

private theorem tile_maps_17216 : Holds (wideChecked groupMap groupEdge) 17216 17248 := @tile (wideChecked groupMap groupEdge) 17216 32 (by decide)

private theorem tile_maps_17248 : Holds (wideChecked groupMap groupEdge) 17248 17280 := @tile (wideChecked groupMap groupEdge) 17248 32 (by decide)

private theorem tile_maps_17280 : Holds (wideChecked groupMap groupEdge) 17280 17312 := @tile (wideChecked groupMap groupEdge) 17280 32 (by decide)

private theorem tile_maps_17312 : Holds (wideChecked groupMap groupEdge) 17312 17344 := @tile (wideChecked groupMap groupEdge) 17312 32 (by decide)

private theorem tile_maps_17344 : Holds (wideChecked groupMap groupEdge) 17344 17376 := @tile (wideChecked groupMap groupEdge) 17344 32 (by decide)

private theorem tile_maps_17376 : Holds (wideChecked groupMap groupEdge) 17376 17408 := @tile (wideChecked groupMap groupEdge) 17376 32 (by decide)

theorem maps_16384 : Holds (wideChecked groupMap groupEdge) 16384 17408 :=
  (join (join (join (join (join tile_maps_16384 tile_maps_16416) (join tile_maps_16448 tile_maps_16480)) (join (join tile_maps_16512 tile_maps_16544) (join tile_maps_16576 tile_maps_16608))) (join (join (join tile_maps_16640 tile_maps_16672) (join tile_maps_16704 tile_maps_16736)) (join (join tile_maps_16768 tile_maps_16800) (join tile_maps_16832 tile_maps_16864)))) (join (join (join (join tile_maps_16896 tile_maps_16928) (join tile_maps_16960 tile_maps_16992)) (join (join tile_maps_17024 tile_maps_17056) (join tile_maps_17088 tile_maps_17120))) (join (join (join tile_maps_17152 tile_maps_17184) (join tile_maps_17216 tile_maps_17248)) (join (join tile_maps_17280 tile_maps_17312) (join tile_maps_17344 tile_maps_17376)))))

private theorem tile_maps_17408 : Holds (wideChecked groupMap groupEdge) 17408 17440 := @tile (wideChecked groupMap groupEdge) 17408 32 (by decide)

private theorem tile_maps_17440 : Holds (wideChecked groupMap groupEdge) 17440 17472 := @tile (wideChecked groupMap groupEdge) 17440 32 (by decide)

private theorem tile_maps_17472 : Holds (wideChecked groupMap groupEdge) 17472 17504 := @tile (wideChecked groupMap groupEdge) 17472 32 (by decide)

private theorem tile_maps_17504 : Holds (wideChecked groupMap groupEdge) 17504 17536 := @tile (wideChecked groupMap groupEdge) 17504 32 (by decide)

private theorem tile_maps_17536 : Holds (wideChecked groupMap groupEdge) 17536 17568 := @tile (wideChecked groupMap groupEdge) 17536 32 (by decide)

private theorem tile_maps_17568 : Holds (wideChecked groupMap groupEdge) 17568 17600 := @tile (wideChecked groupMap groupEdge) 17568 32 (by decide)

private theorem tile_maps_17600 : Holds (wideChecked groupMap groupEdge) 17600 17632 := @tile (wideChecked groupMap groupEdge) 17600 32 (by decide)

private theorem tile_maps_17632 : Holds (wideChecked groupMap groupEdge) 17632 17664 := @tile (wideChecked groupMap groupEdge) 17632 32 (by decide)

private theorem tile_maps_17664 : Holds (wideChecked groupMap groupEdge) 17664 17696 := @tile (wideChecked groupMap groupEdge) 17664 32 (by decide)

private theorem tile_maps_17696 : Holds (wideChecked groupMap groupEdge) 17696 17728 := @tile (wideChecked groupMap groupEdge) 17696 32 (by decide)

private theorem tile_maps_17728 : Holds (wideChecked groupMap groupEdge) 17728 17760 := @tile (wideChecked groupMap groupEdge) 17728 32 (by decide)

private theorem tile_maps_17760 : Holds (wideChecked groupMap groupEdge) 17760 17792 := @tile (wideChecked groupMap groupEdge) 17760 32 (by decide)

private theorem tile_maps_17792 : Holds (wideChecked groupMap groupEdge) 17792 17824 := @tile (wideChecked groupMap groupEdge) 17792 32 (by decide)

private theorem tile_maps_17824 : Holds (wideChecked groupMap groupEdge) 17824 17856 := @tile (wideChecked groupMap groupEdge) 17824 32 (by decide)

private theorem tile_maps_17856 : Holds (wideChecked groupMap groupEdge) 17856 17888 := @tile (wideChecked groupMap groupEdge) 17856 32 (by decide)

private theorem tile_maps_17888 : Holds (wideChecked groupMap groupEdge) 17888 17920 := @tile (wideChecked groupMap groupEdge) 17888 32 (by decide)

private theorem tile_maps_17920 : Holds (wideChecked groupMap groupEdge) 17920 17952 := @tile (wideChecked groupMap groupEdge) 17920 32 (by decide)

private theorem tile_maps_17952 : Holds (wideChecked groupMap groupEdge) 17952 17984 := @tile (wideChecked groupMap groupEdge) 17952 32 (by decide)

private theorem tile_maps_17984 : Holds (wideChecked groupMap groupEdge) 17984 18016 := @tile (wideChecked groupMap groupEdge) 17984 32 (by decide)

private theorem tile_maps_18016 : Holds (wideChecked groupMap groupEdge) 18016 18048 := @tile (wideChecked groupMap groupEdge) 18016 32 (by decide)

private theorem tile_maps_18048 : Holds (wideChecked groupMap groupEdge) 18048 18080 := @tile (wideChecked groupMap groupEdge) 18048 32 (by decide)

private theorem tile_maps_18080 : Holds (wideChecked groupMap groupEdge) 18080 18112 := @tile (wideChecked groupMap groupEdge) 18080 32 (by decide)

private theorem tile_maps_18112 : Holds (wideChecked groupMap groupEdge) 18112 18144 := @tile (wideChecked groupMap groupEdge) 18112 32 (by decide)

private theorem tile_maps_18144 : Holds (wideChecked groupMap groupEdge) 18144 18176 := @tile (wideChecked groupMap groupEdge) 18144 32 (by decide)

private theorem tile_maps_18176 : Holds (wideChecked groupMap groupEdge) 18176 18208 := @tile (wideChecked groupMap groupEdge) 18176 32 (by decide)

private theorem tile_maps_18208 : Holds (wideChecked groupMap groupEdge) 18208 18240 := @tile (wideChecked groupMap groupEdge) 18208 32 (by decide)

private theorem tile_maps_18240 : Holds (wideChecked groupMap groupEdge) 18240 18272 := @tile (wideChecked groupMap groupEdge) 18240 32 (by decide)

private theorem tile_maps_18272 : Holds (wideChecked groupMap groupEdge) 18272 18304 := @tile (wideChecked groupMap groupEdge) 18272 32 (by decide)

private theorem tile_maps_18304 : Holds (wideChecked groupMap groupEdge) 18304 18336 := @tile (wideChecked groupMap groupEdge) 18304 32 (by decide)

private theorem tile_maps_18336 : Holds (wideChecked groupMap groupEdge) 18336 18368 := @tile (wideChecked groupMap groupEdge) 18336 32 (by decide)

private theorem tile_maps_18368 : Holds (wideChecked groupMap groupEdge) 18368 18400 := @tile (wideChecked groupMap groupEdge) 18368 32 (by decide)

private theorem tile_maps_18400 : Holds (wideChecked groupMap groupEdge) 18400 18432 := @tile (wideChecked groupMap groupEdge) 18400 32 (by decide)

theorem maps_17408 : Holds (wideChecked groupMap groupEdge) 17408 18432 :=
  (join (join (join (join (join tile_maps_17408 tile_maps_17440) (join tile_maps_17472 tile_maps_17504)) (join (join tile_maps_17536 tile_maps_17568) (join tile_maps_17600 tile_maps_17632))) (join (join (join tile_maps_17664 tile_maps_17696) (join tile_maps_17728 tile_maps_17760)) (join (join tile_maps_17792 tile_maps_17824) (join tile_maps_17856 tile_maps_17888)))) (join (join (join (join tile_maps_17920 tile_maps_17952) (join tile_maps_17984 tile_maps_18016)) (join (join tile_maps_18048 tile_maps_18080) (join tile_maps_18112 tile_maps_18144))) (join (join (join tile_maps_18176 tile_maps_18208) (join tile_maps_18240 tile_maps_18272)) (join (join tile_maps_18304 tile_maps_18336) (join tile_maps_18368 tile_maps_18400)))))

private theorem tile_maps_18432 : Holds (wideChecked groupMap groupEdge) 18432 18464 := @tile (wideChecked groupMap groupEdge) 18432 32 (by decide)

private theorem tile_maps_18464 : Holds (wideChecked groupMap groupEdge) 18464 18496 := @tile (wideChecked groupMap groupEdge) 18464 32 (by decide)

private theorem tile_maps_18496 : Holds (wideChecked groupMap groupEdge) 18496 18528 := @tile (wideChecked groupMap groupEdge) 18496 32 (by decide)

private theorem tile_maps_18528 : Holds (wideChecked groupMap groupEdge) 18528 18560 := @tile (wideChecked groupMap groupEdge) 18528 32 (by decide)

private theorem tile_maps_18560 : Holds (wideChecked groupMap groupEdge) 18560 18592 := @tile (wideChecked groupMap groupEdge) 18560 32 (by decide)

private theorem tile_maps_18592 : Holds (wideChecked groupMap groupEdge) 18592 18624 := @tile (wideChecked groupMap groupEdge) 18592 32 (by decide)

private theorem tile_maps_18624 : Holds (wideChecked groupMap groupEdge) 18624 18656 := @tile (wideChecked groupMap groupEdge) 18624 32 (by decide)

private theorem tile_maps_18656 : Holds (wideChecked groupMap groupEdge) 18656 18688 := @tile (wideChecked groupMap groupEdge) 18656 32 (by decide)

private theorem tile_maps_18688 : Holds (wideChecked groupMap groupEdge) 18688 18720 := @tile (wideChecked groupMap groupEdge) 18688 32 (by decide)

private theorem tile_maps_18720 : Holds (wideChecked groupMap groupEdge) 18720 18752 := @tile (wideChecked groupMap groupEdge) 18720 32 (by decide)

private theorem tile_maps_18752 : Holds (wideChecked groupMap groupEdge) 18752 18784 := @tile (wideChecked groupMap groupEdge) 18752 32 (by decide)

private theorem tile_maps_18784 : Holds (wideChecked groupMap groupEdge) 18784 18816 := @tile (wideChecked groupMap groupEdge) 18784 32 (by decide)

private theorem tile_maps_18816 : Holds (wideChecked groupMap groupEdge) 18816 18848 := @tile (wideChecked groupMap groupEdge) 18816 32 (by decide)

private theorem tile_maps_18848 : Holds (wideChecked groupMap groupEdge) 18848 18880 := @tile (wideChecked groupMap groupEdge) 18848 32 (by decide)

private theorem tile_maps_18880 : Holds (wideChecked groupMap groupEdge) 18880 18912 := @tile (wideChecked groupMap groupEdge) 18880 32 (by decide)

private theorem tile_maps_18912 : Holds (wideChecked groupMap groupEdge) 18912 18944 := @tile (wideChecked groupMap groupEdge) 18912 32 (by decide)

private theorem tile_maps_18944 : Holds (wideChecked groupMap groupEdge) 18944 18976 := @tile (wideChecked groupMap groupEdge) 18944 32 (by decide)

private theorem tile_maps_18976 : Holds (wideChecked groupMap groupEdge) 18976 19008 := @tile (wideChecked groupMap groupEdge) 18976 32 (by decide)

private theorem tile_maps_19008 : Holds (wideChecked groupMap groupEdge) 19008 19040 := @tile (wideChecked groupMap groupEdge) 19008 32 (by decide)

private theorem tile_maps_19040 : Holds (wideChecked groupMap groupEdge) 19040 19072 := @tile (wideChecked groupMap groupEdge) 19040 32 (by decide)

private theorem tile_maps_19072 : Holds (wideChecked groupMap groupEdge) 19072 19104 := @tile (wideChecked groupMap groupEdge) 19072 32 (by decide)

private theorem tile_maps_19104 : Holds (wideChecked groupMap groupEdge) 19104 19136 := @tile (wideChecked groupMap groupEdge) 19104 32 (by decide)

private theorem tile_maps_19136 : Holds (wideChecked groupMap groupEdge) 19136 19168 := @tile (wideChecked groupMap groupEdge) 19136 32 (by decide)

private theorem tile_maps_19168 : Holds (wideChecked groupMap groupEdge) 19168 19200 := @tile (wideChecked groupMap groupEdge) 19168 32 (by decide)

private theorem tile_maps_19200 : Holds (wideChecked groupMap groupEdge) 19200 19232 := @tile (wideChecked groupMap groupEdge) 19200 32 (by decide)

private theorem tile_maps_19232 : Holds (wideChecked groupMap groupEdge) 19232 19264 := @tile (wideChecked groupMap groupEdge) 19232 32 (by decide)

private theorem tile_maps_19264 : Holds (wideChecked groupMap groupEdge) 19264 19296 := @tile (wideChecked groupMap groupEdge) 19264 32 (by decide)

private theorem tile_maps_19296 : Holds (wideChecked groupMap groupEdge) 19296 19328 := @tile (wideChecked groupMap groupEdge) 19296 32 (by decide)

private theorem tile_maps_19328 : Holds (wideChecked groupMap groupEdge) 19328 19360 := @tile (wideChecked groupMap groupEdge) 19328 32 (by decide)

private theorem tile_maps_19360 : Holds (wideChecked groupMap groupEdge) 19360 19392 := @tile (wideChecked groupMap groupEdge) 19360 32 (by decide)

private theorem tile_maps_19392 : Holds (wideChecked groupMap groupEdge) 19392 19424 := @tile (wideChecked groupMap groupEdge) 19392 32 (by decide)

private theorem tile_maps_19424 : Holds (wideChecked groupMap groupEdge) 19424 19456 := @tile (wideChecked groupMap groupEdge) 19424 32 (by decide)

theorem maps_18432 : Holds (wideChecked groupMap groupEdge) 18432 19456 :=
  (join (join (join (join (join tile_maps_18432 tile_maps_18464) (join tile_maps_18496 tile_maps_18528)) (join (join tile_maps_18560 tile_maps_18592) (join tile_maps_18624 tile_maps_18656))) (join (join (join tile_maps_18688 tile_maps_18720) (join tile_maps_18752 tile_maps_18784)) (join (join tile_maps_18816 tile_maps_18848) (join tile_maps_18880 tile_maps_18912)))) (join (join (join (join tile_maps_18944 tile_maps_18976) (join tile_maps_19008 tile_maps_19040)) (join (join tile_maps_19072 tile_maps_19104) (join tile_maps_19136 tile_maps_19168))) (join (join (join tile_maps_19200 tile_maps_19232) (join tile_maps_19264 tile_maps_19296)) (join (join tile_maps_19328 tile_maps_19360) (join tile_maps_19392 tile_maps_19424)))))

private theorem tile_maps_19456 : Holds (wideChecked groupMap groupEdge) 19456 19488 := @tile (wideChecked groupMap groupEdge) 19456 32 (by decide)

private theorem tile_maps_19488 : Holds (wideChecked groupMap groupEdge) 19488 19520 := @tile (wideChecked groupMap groupEdge) 19488 32 (by decide)

private theorem tile_maps_19520 : Holds (wideChecked groupMap groupEdge) 19520 19552 := @tile (wideChecked groupMap groupEdge) 19520 32 (by decide)

private theorem tile_maps_19552 : Holds (wideChecked groupMap groupEdge) 19552 19584 := @tile (wideChecked groupMap groupEdge) 19552 32 (by decide)

private theorem tile_maps_19584 : Holds (wideChecked groupMap groupEdge) 19584 19616 := @tile (wideChecked groupMap groupEdge) 19584 32 (by decide)

private theorem tile_maps_19616 : Holds (wideChecked groupMap groupEdge) 19616 19648 := @tile (wideChecked groupMap groupEdge) 19616 32 (by decide)

private theorem tile_maps_19648 : Holds (wideChecked groupMap groupEdge) 19648 19680 := @tile (wideChecked groupMap groupEdge) 19648 32 (by decide)

private theorem tile_maps_19680 : Holds (wideChecked groupMap groupEdge) 19680 19712 := @tile (wideChecked groupMap groupEdge) 19680 32 (by decide)

private theorem tile_maps_19712 : Holds (wideChecked groupMap groupEdge) 19712 19744 := @tile (wideChecked groupMap groupEdge) 19712 32 (by decide)

private theorem tile_maps_19744 : Holds (wideChecked groupMap groupEdge) 19744 19776 := @tile (wideChecked groupMap groupEdge) 19744 32 (by decide)

private theorem tile_maps_19776 : Holds (wideChecked groupMap groupEdge) 19776 19808 := @tile (wideChecked groupMap groupEdge) 19776 32 (by decide)

private theorem tile_maps_19808 : Holds (wideChecked groupMap groupEdge) 19808 19840 := @tile (wideChecked groupMap groupEdge) 19808 32 (by decide)

private theorem tile_maps_19840 : Holds (wideChecked groupMap groupEdge) 19840 19872 := @tile (wideChecked groupMap groupEdge) 19840 32 (by decide)

private theorem tile_maps_19872 : Holds (wideChecked groupMap groupEdge) 19872 19904 := @tile (wideChecked groupMap groupEdge) 19872 32 (by decide)

private theorem tile_maps_19904 : Holds (wideChecked groupMap groupEdge) 19904 19936 := @tile (wideChecked groupMap groupEdge) 19904 32 (by decide)

private theorem tile_maps_19936 : Holds (wideChecked groupMap groupEdge) 19936 19968 := @tile (wideChecked groupMap groupEdge) 19936 32 (by decide)

private theorem tile_maps_19968 : Holds (wideChecked groupMap groupEdge) 19968 20000 := @tile (wideChecked groupMap groupEdge) 19968 32 (by decide)

private theorem tile_maps_20000 : Holds (wideChecked groupMap groupEdge) 20000 20032 := @tile (wideChecked groupMap groupEdge) 20000 32 (by decide)

private theorem tile_maps_20032 : Holds (wideChecked groupMap groupEdge) 20032 20064 := @tile (wideChecked groupMap groupEdge) 20032 32 (by decide)

private theorem tile_maps_20064 : Holds (wideChecked groupMap groupEdge) 20064 20096 := @tile (wideChecked groupMap groupEdge) 20064 32 (by decide)

private theorem tile_maps_20096 : Holds (wideChecked groupMap groupEdge) 20096 20128 := @tile (wideChecked groupMap groupEdge) 20096 32 (by decide)

private theorem tile_maps_20128 : Holds (wideChecked groupMap groupEdge) 20128 20160 := @tile (wideChecked groupMap groupEdge) 20128 32 (by decide)

theorem maps_19456 : Holds (wideChecked groupMap groupEdge) 19456 20160 :=
  (join (join (join (join tile_maps_19456 tile_maps_19488) (join tile_maps_19520 (join tile_maps_19552 tile_maps_19584))) (join (join tile_maps_19616 (join tile_maps_19648 tile_maps_19680)) (join tile_maps_19712 (join tile_maps_19744 tile_maps_19776)))) (join (join (join tile_maps_19808 tile_maps_19840) (join tile_maps_19872 (join tile_maps_19904 tile_maps_19936))) (join (join tile_maps_19968 (join tile_maps_20000 tile_maps_20032)) (join tile_maps_20064 (join tile_maps_20096 tile_maps_20128)))))

end Levine.SpaceCensus.Archive
