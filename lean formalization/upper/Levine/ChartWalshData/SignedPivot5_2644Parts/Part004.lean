import Levine.ChartWalshData.SignedPivot5_2644Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2644 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2644 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2644 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2644 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x31003100310031009e003d0033003f], 8, ![
    ⟨extendPacket0 0xb200b200b200b201f1015a01d10039, extendPacket0 0x441244124412441220014ec220512a81⟩,
    ⟨extendPacket0 0x1040104010401040112003901040092, extendPacket0 0x2a582a582a582a5834422a812a584442⟩,
    ⟨extendPacket0 0x1c801c801c801c800a4012401c80124, extendPacket0 0xa800a800a800a805a082a080a802a08⟩,
    ⟨extendPacket0 0x1d101d101d101d1019001d8009201d8, extendPacket0 0x205120512051205170040a8444420a84⟩,
    ⟨extendPacket0 0x30003000300030002001e8003001e8, extendPacket0 0x5400540054005400500ad000540ad0⟩,
    ⟨extendPacket0 0x400040004000400040004000400040, extendPacket0 0x5000500050005000500050005000500⟩,
    ⟨extendPacket0 0x800080008000800100008000800080, extendPacket0 0x22202220222022205220222022202220⟩,
    ⟨extendPacket0 0x18001800180018001c8018001800180, extendPacket0 0x70007000700070000a80700070007000⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8200820082008200e3008201f80009, extendPacket0 0x110011001100110003000900140019, extendPacket0 0x44444444444444441441444408c408c4⟩,
      ⟨extendPacket0 0x2900290029002900470007002901f6, extendPacket0 0x1c001c001c001c0007002700150026, extendPacket0 0x2850285028502854242414102850942⟩,
      ⟨extendPacket0 0x1f601f601f601f6006100700007002e, extendPacket0 0x2300230023002300090038002b002e, extendPacket0 0x4242424242424242500505504b4b0186⟩,
      ⟨extendPacket0 0x18801880188018800260049001e0009, extendPacket0 0x24002400240024000e003a002e0019, extendPacket0 0x78007800780078006060055410a0000⟩,
      ⟨extendPacket0 0x2700270027002700e3008201f80009, extendPacket0 0x2b002b002b002b0003000900140019, extendPacket0 0x3030303030303030000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5500550055005500352b65290a6f0888⟩,
      ⟨0, 2, extendPacket0 0x1286674402b50a20⟩,
      ⟨0, 3, extendPacket0 0x54f054f054f054f2007073d554f3a9c⟩,
      ⟨0, 4, extendPacket0 0x554d554d554d554d00000000004f3866⟩,
      ⟨0, 5, extendPacket0 0x5500550055005500000055c5054d0888⟩,
      ⟨1, 2, extendPacket0 0x55000970a3d0000⟩,
      ⟨1, 3, extendPacket0 0x2b702b702b702b7750700970a200597⟩,
      ⟨1, 4, extendPacket0 0x52005200520052000000970a2050c5⟩,
      ⟨1, 5, extendPacket0 0x550055005500550000005020a200000⟩,
      ⟨2, 3, extendPacket0 0x2b702b702b702b742843281554f3214⟩,
      ⟨2, 4, extendPacket0 0x2b702b702b702b700000000000000c7⟩,
      ⟨2, 5, extendPacket0 0x7aa07aa07aa07aa0000050205020000⟩,
      ⟨3, 4, extendPacket0 0x1f001f001f001f000000c5000000c7⟩,
      ⟨3, 5, extendPacket0 0x51d051d051d051d0000059500000597⟩,
      ⟨3, 7, extendPacket0 0x602b00000000⟩,
      ⟨4, 5, extendPacket0 0x502000000c7⟩,
      ⟨4, 7, extendPacket0 0x602b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x190019001900190082004700190017, extendPacket0 0xc000c000c000c000a00070005002f, extendPacket0 0x2a802a802a802a804444004b0a41410a⟩,
      ⟨extendPacket0 0x1f801f801f801f8004100090047001e, extendPacket0 0x140014001400140019001a000b0036, extendPacket0 0xa140a140a140a14505000550a41410a⟩,
      ⟨extendPacket0 0x4e004e004e004e0006004e00190017, extendPacket0 0x17001700170017001e001d0005002f, extendPacket0 0x20942094209420941e1e001e00000000⟩,
      ⟨extendPacket0 0x1900190019001901f6004700190017, extendPacket0 0xc000c000c000c002600070005002f, extendPacket0 0xa0a000000000000⟩], [
      ⟨0, 1, extendPacket0 0x32813281328132810000023f02e75552⟩,
      ⟨0, 2, extendPacket0 0x2a802a802a802a8500200c5004f02a8⟩,
      ⟨0, 3, extendPacket0 0x50c7504d0000⟩,
      ⟨0, 4, extendPacket0 0x501d501d501d501d005202fa00003246⟩,
      ⟨0, 5, extendPacket0 0x502⟩,
      ⟨0, 6, extendPacket0 0x32ce0000⟩,
      ⟨0, 7, extendPacket0 0x60360000⟩,
      ⟨1, 2, extendPacket0 0x32813281328132810550023f0a200000⟩,
      ⟨1, 3, extendPacket0 0xa200a200a200a20500200970a200502⟩,
      ⟨1, 4, extendPacket0 0x897089708970897157e009700000502⟩,
      ⟨1, 5, extendPacket0 0x102e000000000000⟩,
      ⟨1, 6, extendPacket0 0x3a163a163a163a160000000000000000⟩,
      ⟨1, 7, extendPacket0 0x2b50000⟩,
      ⟨2, 3, extendPacket0 0x2a802a802a802a81a0e30be00003029⟩,
      ⟨2, 4, extendPacket0 0x2a802a802a802a84a5e023f000002a8⟩,
      ⟨2, 5, extendPacket0 0x1a0e000000000000⟩,
      ⟨2, 6, extendPacket0 0x3a093a093a093a090000000000000000⟩,
      ⟨3, 4, extendPacket0 0x102e000000000000⟩,
      ⟨3, 5, extendPacket0 0x502⟩,
      ⟨3, 6, extendPacket0 0x329e329e329e329e00000000504d0000⟩,
      ⟨3, 7, extendPacket0 0x602b0000602b⟩,
      ⟨4, 5, extendPacket0 0x502⟩,
      ⟨4, 7, extendPacket0 0x602b602b602b602b000000000000602b⟩,
      ⟨6, 7, extendPacket0 0x62830000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644
