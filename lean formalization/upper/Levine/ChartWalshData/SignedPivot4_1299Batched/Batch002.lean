import Levine.ChartWalshData.SignedPivot4_1299Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1299 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1299 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0xa2aa00000000000000000000000000000000aaaaaaaaaaaa, 0x4000000000000c8c8ccccc0cc, 0x990100000000000000000004000000000000224200006246, 0xf0e0001000000000000010000000000000004050e0f0f0f0, 0x5a4a0010000000000000100000000000000000004a5a5a5a, 0x80810000000000000001000100000000000000382c1c303c, 0x92800000000000000010001000000000000000086969296, 0x1000000000000200cb00ef00df00, 0x280500000000000000001000000000000002418a45aa55a2, 0x132cc0000000000000001000100000000020003c823cc33c0, 0x1196200000000000000010001000000000002896289669966, 0x1700d0000000000000000000000000000020009f00ff00ff0, 0x150a400000000000000000000000000000002a05aa552a552, 0x422c00100000000000000004000000000200c018c334c334, 0x698600100000000000000004000000000002699269964996]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1299 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1299 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1299 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1299 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0xaa00aa00aa00aa00aa00b200b300b300b300b200b200b200b300b300b20081, 0xc00b50085000c003c00b40084003c003800380032], 3, ![
    ⟨extendPacket0 0x1000100010001000100010007000700030001000100010003000300010004, extendPacket0 0x5555555555555555555555554b4b4b4b33335555555555553333333355557878⟩,
    ⟨extendPacket0 0x40004000400040004000c00080008000c000c00080008000c000400040008, extendPacket0 0x7878787878787878787807f87f807f8007f807f87f807f8007f8787878787f80⟩,
    ⟨extendPacket0 0xa000a000a000a000a001200110012001100160016001200150019001a0012, extendPacket0 0x19e619e619e619e619e666625551666255511e1a1e1a66622d292ad119e26662⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa000a000a000a000a000c001100120011000d00010001001500070004000c, extendPacket0 0x4000400040004000400020004000400040003000100010004000300020003, extendPacket0 0x19801980198019801980066055006600441112210505500524094b0078000660⟩,
      ⟨extendPacket0 0xb000b000b000b000b00130016001500120017000900090016001a001a0016, extendPacket0 0x5000500050005000500050005000500050005000300030005000500040005, extendPacket0 0x4c804c804c804c804c8003301e002d0066004b00280528050618198019801e00⟩,
      ⟨extendPacket0 0xe000e000e000e000e001e0019001a001d001a001600120019001d001e001a, extendPacket0 0x6000600060006000600060006000600060006000400040006000600060006, extendPacket0 0x6180618061806180618001982a801980420919800c1260602211528061801860⟩,
      ⟨extendPacket0 0xf000f000f000f000f001f001e001d001e001b001e001a001500070004000c, extendPacket0 0x7000700070007000700070007000700070007000600060004000300020003, extendPacket0 0x3480348034803480348004c861805280601840a1211218600000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x7c607c607c607c607c6043da3bd079b62e4c41802b1718472e34594413223a22⟩,
      ⟨0, 2, extendPacket0 0x780078007800780078052846800e800a58180146807080426c0fc472202ae4⟩,
      ⟨1, 2, extendPacket0 0x35103510351035103514b6442660a1e02170a20690228340223488028802e34⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x10001000100010001000100070007000c000c00170013000c0004001b0004, extendPacket0 0x1000100010001000100010001000100020002000500050002000200050001, extendPacket0 0x5500550055005500550014414b004b0004c80618004b003301e0601804836060⟩,
      ⟨extendPacket0 0x40004000400040004000d00080008000f0016001f001b001a001e001f0012, extendPacket0 0x2000200020002000200030002000200030004000700070007000700070004, extendPacket0 0x7800780078007800780012217f807f8004c80618004b003301e0601804836060⟩,
      ⟨extendPacket0 0x500050005000500050012000f000f000c000c00170013000c0004001b0004, extendPacket0 0x3000300030003000300040003000300020002000500050002000200050001, extendPacket0 0x2d002d002d002d002d0006603480348000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x7c607c607c607c607c605e033bd079b6449d1602067306790ce544d915232223⟩,
      ⟨0, 2, extendPacket0 0x780078007800780078007846800e800a582780468007884744246c72204ae5⟩,
      ⟨1, 2, extendPacket0 0x35103510351035103514e3442660a1e0217331c441e056e02e7403f51832835⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299
