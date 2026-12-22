import Levine.RankFourUnsigned.Chart3521.Prefix88_0
import Levine.RankFourUnsigned.Chart3521.Prefix88_4
import Levine.RankFourUnsigned.Chart3521.Prefix88_8
import Levine.RankFourUnsigned.Chart3521.Prefix88_12
import Levine.RankFourUnsigned.Chart3521.Prefix88_16
import Levine.RankFourUnsigned.Chart3521.Prefix88_20
import Levine.RankFourUnsigned.Chart3521.Prefix88_24
import Levine.RankFourUnsigned.Chart3521.Prefix88_28
import Levine.RankFourUnsigned.Chart3521.Prefix88_32
import Levine.RankFourUnsigned.Chart3521.Prefix88_36
import Levine.RankFourUnsigned.Chart3521.Prefix88_40
import Levine.RankFourUnsigned.Chart3521.Prefix88_44
import Levine.RankFourUnsigned.Chart3521.Prefix88_48
import Levine.RankFourUnsigned.Chart3521.Prefix88_52
import Levine.RankFourUnsigned.Chart3521.Prefix88_56
import Levine.RankFourUnsigned.Chart3521.Prefix88_60
import Levine.GraphSpanUnsignedSplit
import Levine.RankFourUnsigned.Chart3521.Data
namespace Levine.RankFourUnsigned.Chart3521
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
theorem part88 : Segment (table.fastSlot stop) 88 89 :=
  table.target_of_unsigned_prefixes table.flats stop 1 88 64
    (by kernel_check_true) (combine (combine (combine (combine prefix88_0 prefix88_4) (combine prefix88_8 prefix88_12)) (combine (combine prefix88_16 prefix88_20) (combine prefix88_24 prefix88_28))) (combine (combine (combine prefix88_32 prefix88_36) (combine prefix88_40 prefix88_44)) (combine (combine prefix88_48 prefix88_52) (combine prefix88_56 prefix88_60))))

end Levine.RankFourUnsigned.Chart3521
