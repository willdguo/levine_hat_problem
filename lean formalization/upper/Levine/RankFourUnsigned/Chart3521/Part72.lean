import Levine.RankFourUnsigned.Chart3521.Prefix72_0
import Levine.RankFourUnsigned.Chart3521.Prefix72_4
import Levine.RankFourUnsigned.Chart3521.Prefix72_8
import Levine.RankFourUnsigned.Chart3521.Prefix72_12
import Levine.RankFourUnsigned.Chart3521.Prefix72_16
import Levine.RankFourUnsigned.Chart3521.Prefix72_20
import Levine.RankFourUnsigned.Chart3521.Prefix72_24
import Levine.RankFourUnsigned.Chart3521.Prefix72_28
import Levine.RankFourUnsigned.Chart3521.Prefix72_32
import Levine.RankFourUnsigned.Chart3521.Prefix72_36
import Levine.RankFourUnsigned.Chart3521.Prefix72_40
import Levine.RankFourUnsigned.Chart3521.Prefix72_44
import Levine.RankFourUnsigned.Chart3521.Prefix72_48
import Levine.RankFourUnsigned.Chart3521.Prefix72_52
import Levine.RankFourUnsigned.Chart3521.Prefix72_56
import Levine.RankFourUnsigned.Chart3521.Prefix72_60
import Levine.GraphSpanUnsignedSplit
import Levine.RankFourUnsigned.Chart3521.Data
namespace Levine.RankFourUnsigned.Chart3521
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
theorem part72 : Segment (table.fastSlot stop) 72 73 :=
  table.target_of_unsigned_prefixes table.flats stop 1 72 64
    (by kernel_check_true) (combine (combine (combine (combine prefix72_0 prefix72_4) (combine prefix72_8 prefix72_12)) (combine (combine prefix72_16 prefix72_20) (combine prefix72_24 prefix72_28))) (combine (combine (combine prefix72_32 prefix72_36) (combine prefix72_40 prefix72_44)) (combine (combine prefix72_48 prefix72_52) (combine prefix72_56 prefix72_60))))

end Levine.RankFourUnsigned.Chart3521
