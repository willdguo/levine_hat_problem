import Levine.GraphSpanUnsignedSplit
import Levine.RankFourUnsigned.Chart3521.Data
namespace Levine.RankFourUnsigned.Chart3521
open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
theorem prefix72_8 :
  Segment (table.unsignedPrefixSlot table.flats stop 1 72) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)

end Levine.RankFourUnsigned.Chart3521
