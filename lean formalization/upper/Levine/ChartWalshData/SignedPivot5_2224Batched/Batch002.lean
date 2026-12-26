import Levine.ChartWalshData.SignedPivot5_2224Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2224 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2224 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x800000000000000000000000000000000000000000000000000000000000a080008, 0x80400000000000000000000000000000000000000000000000c0000000c08480048, 0x40000000000000000000000000000000000000000000040060000000400000044, 0x500000000000000000000000000000000000000000000000000000000000000060, 0x50000000000000000000000000000000000000000000005008000000000a480048, 0xc08080028, 0x10060000000000000004, 0x900000000000000000000000000000000000000000000005000000000000b002000, 0x28, 0x400000000000000000000000000000000000000000000100c000000080140204c, 0x9040000000000000000000000000000000000000000000000060000000400000064, 0x50000000000000000000000000000000000000000000000000000000000a000000, 0x1500000000000000000000000000000000000000000000000080000000001402008, 0x1000000000000000000000000000000000000000000000040040000000c0000000c, 0x60000000401002004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2224 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2224 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2224 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2224 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 9 4 [0x1da01da01da01da01da01da00d80077017400d9007901f800f4007101260122, 0xd800d8], 3, ![
    ⟨extendPacket0 0x1000100010001000100010001000300950002000200010001000200010001, extendPacket0 0x5555555555555555555555555555333333296666666655555555666655555555⟩,
    ⟨extendPacket0 0x1b301b301b301b301b301b301b10041004c00f701b201b100dc01b201db008c, extendPacket0 0x6d476d476d476d476d476d470b21547506d8543f38120b2118dc381213b719f8⟩,
    ⟨extendPacket0 0xc500c500c500c500c500c500c30080018600b900c700c3001700c7007201f8, extendPacket0 0x320d320d320d320d320d320d2c131e00403e3481546b2c134b4f546b671220d4⟩], [
    ⟨8, [
      ⟨extendPacket0 0x10001000100010001000100010041004c0002000200010016000200010174, extendPacket0 0x1000100010001000100010001000200020001000100010005000100010006, extendPacket0 0x1414141414141414141414140550144106184224606011441212606050052828⟩,
      ⟨extendPacket0 0xc500c500c500c500c500c500c30080018600bb017500c200cb017501a90175, extendPacket0 0x4000400040004000400040004000400040005000600050006000600060007, extendPacket0 0x120c120c120c120c120c120c0c121e00001e4224606011441212606050052828⟩,
      ⟨extendPacket0 0xc400c400c400c400c400c400c200c101ca0002000200010016000200010174, extendPacket0 0x5000500050005000500050005000600060001000100010005000100010006, extendPacket0 0x6180618061806180618061809420a4106060000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x30ac30ac30ac30ac30ac30ac0c0b1e00003c2c8161aa0c0b185361aa3b0f083e⟩,
      ⟨0, 2, extendPacket0 0x3ed83ed83ed83ed83ed83ed8065314580a58472141721a652ad24172532b213a⟩,
      ⟨1, 2, extendPacket0 0x10741074107410741074107405850c590c372f0421c645450653214649444314⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224
