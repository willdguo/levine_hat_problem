import Levine.ChartWalshData.SignedPivot5_2976Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 5 0

def blocks := masks 9 5 [
  0x17f017f017f017f017f017f017f017f017f017f015f00cf00bc00cb01c801680138009701a6015601d5017500a5019401340093015200d2017100a101b20066,
  0x5c003a]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x7100710071007100710071007100710071007101f100710071007101f90071007100710011007100e200e200e20131007100710071007100e200e200710071, fill 0x54015401540154015401540154015401540154016e015401540154011181540154015401554154016502650265026d2154015401540154016502650254015401⟩,
  ⟨fill 0x16201620162016201620162016201620162016200e2016200e200f400e200e2016200e2008200e200110071007101a2016200f400f40174000800f4011401a2, fill 0x5f025f025f025f025f025f025f025f025f025f0265025f0265027b08650265025f026502644265025541540154015c225f027b087b0841087f807b0840485c22⟩,
  ⟨fill 0xf400f400f400f400f400f400f400f400f400f401c0017400f4018801c800f400f4000801200008014000080008003401d000e200e200080071007100820034, fill 0x7b087b087b087b087b087b087b087b087b087b083b0441087b08458044847b087b087f8038607f8039207f807f8078283b10650265027f805401540164427828⟩,
  ⟨fill 0x188018801880188018801880188018801880188000001c00000000001400000018801d0000001c0000000f40140000001740000000001c001c0000001b801e8, fill 0x458045804580458045804580458045804580458000003b04000000003920000045803b1000003b0400007b08392000004108000000003b043b04000045d044c0⟩,
  ⟨fill 0x1c80098, fill 0x44847db0⟩,
  ⟨fill 0x1200000, fill 0x38600000⟩], [
  ⟨0, 1, fill 0x14ac14ac14ac14ac14ac14ac14ac14ac14ac14ac23dc50dc510c45f63128514814d815cc3068159831b851d8159c3038505845f645f645f6175c54e116360000⟩,
  ⟨0, 2, fill 0x1552155215521552155215521552155215521552251a45f645f6512a000045f61526143226ca1466171912211d7c16a251a651cc5198504c15d8519c44084436⟩,
  ⟨0, 3, fill 0x1552155215521552155215521552155215521552000051220000000023dc0000152615cc00001598000046840d9d000045f60000000051b207f9000000005294⟩,
  ⟨0, 4, fill 0x440800ee⟩,
  ⟨0, 5, fill 0x44080000⟩,
  ⟨1, 2, fill 0x11d111d111d111d111d111d111d111d111d111d126a14780547154570000543511a5175c16c9175c271a0000146226a1112d54b154e54710142645f640650000⟩,
  ⟨1, 3, fill 0x175c175c175c175c175c175c175c175c175c175c000011a900000000175c0000175c07ed000007b9000045f6159c00004704000000004393115b000004831221⟩,
  ⟨1, 4, fill 0x40f10000⟩,
  ⟨1, 5, fill 0x52440000⟩,
  ⟨2, 3, fill 0x7730773077307730773077307730773077307730000430300000000048300000707114f0000111b00000000111f0000438700000000113915d8000022cc4436⟩,
  ⟨2, 4, fill 0x4f90000⟩,
  ⟨3, 5, fill 0x264f0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2976 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 2976 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976
