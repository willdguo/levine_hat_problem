import Levine.ChartWalshData.SignedPivot4_3780Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3780 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3780 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3780 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3780 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x7600f5005100f1, 0x98009900c40022], 6, ![
    ⟨extendPacket0 0x2500aa00220054, extendPacket0 0x2d49488266027d68⟩,
    ⟨extendPacket0 0x22001100080008, extendPacket0 0x660255417f807f80⟩,
    ⟨extendPacket0 0xf400c800110011, extendPacket0 0x2c0c2b8455415541⟩,
    ⟨extendPacket0 0xd00058002000a2, extendPacket0 0x54107a9000643702⟩,
    ⟨extendPacket0 0x60006000540050, extendPacket0 0x56005607d680510⟩,
    ⟨extendPacket0 0x8800b400d000c0, extendPacket0 0x2e80290854105404⟩], [
    ⟨16, [
      ⟨extendPacket0 0x22001100080008, extendPacket0 0x2000200020002, extendPacket0 0x6600550007801980⟩,
      ⟨extendPacket0 0xf200f200130015, extendPacket0 0xa0009000d0015, extendPacket0 0x1212121203030909⟩,
      ⟨extendPacket0 0x60090001b001d, extendPacket0 0xe000c000f0017, extendPacket0 0x1818411404831089⟩,
      ⟨extendPacket0 0x45000200080008, extendPacket0 0x11001500020002, extendPacket0 0x2828060600000000⟩,
      ⟨extendPacket0 0x1b001100080008, extendPacket0 0x37000200020002, extendPacket0 0x4422000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6afe559802820bd8⟩,
      ⟨0, 2, extendPacket0 0x888413e07901114⟩,
      ⟨0, 3, extendPacket0 0x888401306194690⟩,
      ⟨0, 4, extendPacket0 0x2802009600000504⟩,
      ⟨0, 5, extendPacket0 0x654000000000000⟩,
      ⟨1, 2, extendPacket0 0x40120440018908c1⟩,
      ⟨1, 3, extendPacket0 0x28211aa01890000⟩,
      ⟨1, 4, extendPacket0 0x4073050c00000888⟩,
      ⟨1, 5, extendPacket0 0x4012000000000000⟩,
      ⟨2, 3, extendPacket0 0x1010021400000000⟩,
      ⟨2, 4, extendPacket0 0x4ba03ce00000000⟩,
      ⟨3, 5, extendPacket0 0x4589⟩,
      ⟨4, 5, extendPacket0 0x6100000000158b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7001300020004, extendPacket0 0x3001700090011, extendPacket0 0x909222200660078⟩,
      ⟨extendPacket0 0xf4001e000a000c, extendPacket0 0x40021000b0013, extendPacket0 0xc0c208a00660078⟩,
      ⟨extendPacket0 0x1001c00020004, extendPacket0 0xd003400090011, extendPacket0 0x50502a800000000⟩], [
      ⟨0, 1, extendPacket0 0x4d6d095205120378⟩,
      ⟨0, 2, extendPacket0 0xd7f028207900000⟩,
      ⟨0, 3, extendPacket0 0x4589000000004690⟩,
      ⟨0, 4, extendPacket0 0x208a407200001d03⟩,
      ⟨0, 5, extendPacket0 0x413e00000000⟩,
      ⟨1, 2, extendPacket0 0x220806540000⟩,
      ⟨1, 3, extendPacket0 0x2c0000⟩,
      ⟨1, 4, extendPacket0 0x2451413e00000913⟩,
      ⟨1, 5, extendPacket0 0x492000000000⟩,
      ⟨2, 3, extendPacket0 0xd000000000000⟩,
      ⟨2, 4, extendPacket0 0x4db208a00000000⟩,
      ⟨2, 5, extendPacket0 0x220800000000⟩,
      ⟨3, 5, extendPacket0 0x4589⟩,
      ⟨4, 5, extendPacket0 0x12d0000158b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780
