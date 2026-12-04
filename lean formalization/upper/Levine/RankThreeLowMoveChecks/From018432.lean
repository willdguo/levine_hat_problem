import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile18432 : Holds moveTest 18432 18464 :=
  @tile moveTest 18432 32 (by kernel_check_true)

private theorem tile18464 : Holds moveTest 18464 18496 :=
  @tile moveTest 18464 32 (by kernel_check_true)

private theorem tile18496 : Holds moveTest 18496 18528 :=
  @tile moveTest 18496 32 (by kernel_check_true)

private theorem tile18528 : Holds moveTest 18528 18560 :=
  @tile moveTest 18528 32 (by kernel_check_true)

private theorem tile18560 : Holds moveTest 18560 18592 :=
  @tile moveTest 18560 32 (by kernel_check_true)

private theorem tile18592 : Holds moveTest 18592 18624 :=
  @tile moveTest 18592 32 (by kernel_check_true)

private theorem tile18624 : Holds moveTest 18624 18656 :=
  @tile moveTest 18624 32 (by kernel_check_true)

private theorem tile18656 : Holds moveTest 18656 18688 :=
  @tile moveTest 18656 32 (by kernel_check_true)

private theorem tile18688 : Holds moveTest 18688 18720 :=
  @tile moveTest 18688 32 (by kernel_check_true)

private theorem tile18720 : Holds moveTest 18720 18752 :=
  @tile moveTest 18720 32 (by kernel_check_true)

private theorem tile18752 : Holds moveTest 18752 18784 :=
  @tile moveTest 18752 32 (by kernel_check_true)

private theorem tile18784 : Holds moveTest 18784 18816 :=
  @tile moveTest 18784 32 (by kernel_check_true)

private theorem tile18816 : Holds moveTest 18816 18848 :=
  @tile moveTest 18816 32 (by kernel_check_true)

private theorem tile18848 : Holds moveTest 18848 18880 :=
  @tile moveTest 18848 32 (by kernel_check_true)

private theorem tile18880 : Holds moveTest 18880 18912 :=
  @tile moveTest 18880 32 (by kernel_check_true)

private theorem tile18912 : Holds moveTest 18912 18944 :=
  @tile moveTest 18912 32 (by kernel_check_true)

private theorem tile18944 : Holds moveTest 18944 18976 :=
  @tile moveTest 18944 32 (by kernel_check_true)

private theorem tile18976 : Holds moveTest 18976 19008 :=
  @tile moveTest 18976 32 (by kernel_check_true)

private theorem tile19008 : Holds moveTest 19008 19040 :=
  @tile moveTest 19008 32 (by kernel_check_true)

private theorem tile19040 : Holds moveTest 19040 19072 :=
  @tile moveTest 19040 32 (by kernel_check_true)

private theorem tile19072 : Holds moveTest 19072 19104 :=
  @tile moveTest 19072 32 (by kernel_check_true)

private theorem tile19104 : Holds moveTest 19104 19136 :=
  @tile moveTest 19104 32 (by kernel_check_true)

private theorem tile19136 : Holds moveTest 19136 19168 :=
  @tile moveTest 19136 32 (by kernel_check_true)

private theorem tile19168 : Holds moveTest 19168 19200 :=
  @tile moveTest 19168 32 (by kernel_check_true)

private theorem tile19200 : Holds moveTest 19200 19232 :=
  @tile moveTest 19200 32 (by kernel_check_true)

private theorem tile19232 : Holds moveTest 19232 19264 :=
  @tile moveTest 19232 32 (by kernel_check_true)

private theorem tile19264 : Holds moveTest 19264 19296 :=
  @tile moveTest 19264 32 (by kernel_check_true)

private theorem tile19296 : Holds moveTest 19296 19328 :=
  @tile moveTest 19296 32 (by kernel_check_true)

private theorem tile19328 : Holds moveTest 19328 19360 :=
  @tile moveTest 19328 32 (by kernel_check_true)

private theorem tile19360 : Holds moveTest 19360 19392 :=
  @tile moveTest 19360 32 (by kernel_check_true)

private theorem tile19392 : Holds moveTest 19392 19424 :=
  @tile moveTest 19392 32 (by kernel_check_true)

private theorem tile19424 : Holds moveTest 19424 19456 :=
  @tile moveTest 19424 32 (by kernel_check_true)

private theorem tile19456 : Holds moveTest 19456 19488 :=
  @tile moveTest 19456 32 (by kernel_check_true)

private theorem tile19488 : Holds moveTest 19488 19520 :=
  @tile moveTest 19488 32 (by kernel_check_true)

private theorem tile19520 : Holds moveTest 19520 19552 :=
  @tile moveTest 19520 32 (by kernel_check_true)

private theorem tile19552 : Holds moveTest 19552 19584 :=
  @tile moveTest 19552 32 (by kernel_check_true)

private theorem tile19584 : Holds moveTest 19584 19616 :=
  @tile moveTest 19584 32 (by kernel_check_true)

private theorem tile19616 : Holds moveTest 19616 19648 :=
  @tile moveTest 19616 32 (by kernel_check_true)

private theorem tile19648 : Holds moveTest 19648 19680 :=
  @tile moveTest 19648 32 (by kernel_check_true)

private theorem tile19680 : Holds moveTest 19680 19712 :=
  @tile moveTest 19680 32 (by kernel_check_true)

private theorem tile19712 : Holds moveTest 19712 19744 :=
  @tile moveTest 19712 32 (by kernel_check_true)

private theorem tile19744 : Holds moveTest 19744 19776 :=
  @tile moveTest 19744 32 (by kernel_check_true)

private theorem tile19776 : Holds moveTest 19776 19808 :=
  @tile moveTest 19776 32 (by kernel_check_true)

private theorem tile19808 : Holds moveTest 19808 19840 :=
  @tile moveTest 19808 32 (by kernel_check_true)

private theorem tile19840 : Holds moveTest 19840 19872 :=
  @tile moveTest 19840 32 (by kernel_check_true)

private theorem tile19872 : Holds moveTest 19872 19904 :=
  @tile moveTest 19872 32 (by kernel_check_true)

private theorem tile19904 : Holds moveTest 19904 19936 :=
  @tile moveTest 19904 32 (by kernel_check_true)

private theorem tile19936 : Holds moveTest 19936 19968 :=
  @tile moveTest 19936 32 (by kernel_check_true)

private theorem tile19968 : Holds moveTest 19968 20000 :=
  @tile moveTest 19968 32 (by kernel_check_true)

private theorem tile20000 : Holds moveTest 20000 20032 :=
  @tile moveTest 20000 32 (by kernel_check_true)

private theorem tile20032 : Holds moveTest 20032 20064 :=
  @tile moveTest 20032 32 (by kernel_check_true)

private theorem tile20064 : Holds moveTest 20064 20096 :=
  @tile moveTest 20064 32 (by kernel_check_true)

private theorem tile20096 : Holds moveTest 20096 20128 :=
  @tile moveTest 20096 32 (by kernel_check_true)

private theorem tile20128 : Holds moveTest 20128 20160 :=
  @tile moveTest 20128 32 (by kernel_check_true)

private theorem tile20160 : Holds moveTest 20160 20192 :=
  @tile moveTest 20160 32 (by kernel_check_true)

private theorem tile20192 : Holds moveTest 20192 20224 :=
  @tile moveTest 20192 32 (by kernel_check_true)

private theorem tile20224 : Holds moveTest 20224 20256 :=
  @tile moveTest 20224 32 (by kernel_check_true)

private theorem tile20256 : Holds moveTest 20256 20288 :=
  @tile moveTest 20256 32 (by kernel_check_true)

private theorem tile20288 : Holds moveTest 20288 20320 :=
  @tile moveTest 20288 32 (by kernel_check_true)

private theorem tile20320 : Holds moveTest 20320 20352 :=
  @tile moveTest 20320 32 (by kernel_check_true)

private theorem tile20352 : Holds moveTest 20352 20384 :=
  @tile moveTest 20352 32 (by kernel_check_true)

private theorem tile20384 : Holds moveTest 20384 20416 :=
  @tile moveTest 20384 32 (by kernel_check_true)

private theorem tile20416 : Holds moveTest 20416 20448 :=
  @tile moveTest 20416 32 (by kernel_check_true)

private theorem tile20448 : Holds moveTest 20448 20480 :=
  @tile moveTest 20448 32 (by kernel_check_true)

theorem rows18432 : Holds moveTest 18432 20480 :=
  (join (join (join (join (join (join tile18432 tile18464) (join tile18496 tile18528)) (join (join tile18560 tile18592) (join tile18624 tile18656))) (join (join (join tile18688 tile18720) (join tile18752 tile18784)) (join (join tile18816 tile18848) (join tile18880 tile18912)))) (join (join (join (join tile18944 tile18976) (join tile19008 tile19040)) (join (join tile19072 tile19104) (join tile19136 tile19168))) (join (join (join tile19200 tile19232) (join tile19264 tile19296)) (join (join tile19328 tile19360) (join tile19392 tile19424))))) (join (join (join (join (join tile19456 tile19488) (join tile19520 tile19552)) (join (join tile19584 tile19616) (join tile19648 tile19680))) (join (join (join tile19712 tile19744) (join tile19776 tile19808)) (join (join tile19840 tile19872) (join tile19904 tile19936)))) (join (join (join (join tile19968 tile20000) (join tile20032 tile20064)) (join (join tile20096 tile20128) (join tile20160 tile20192))) (join (join (join tile20224 tile20256) (join tile20288 tile20320)) (join (join tile20352 tile20384) (join tile20416 tile20448))))))

end Levine.RankThreeLowData
