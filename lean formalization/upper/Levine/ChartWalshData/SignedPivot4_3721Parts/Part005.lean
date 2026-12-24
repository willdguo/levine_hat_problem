import Levine.ChartWalshData.SignedPivot4_3721Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x3200320032003200d20022002200d2, 0x640064006400540075007400540065], 6, ![
    ⟨extendPacket1 0x710071007100710091005100510051, extendPacket1 0x50255025502550257d41504150415041⟩,
    ⟨extendPacket1 0x880088008800880008008800880008, extendPacket1 0x57805780578057807f80578057807f80⟩,
    ⟨extendPacket1 0x620062006200220062005000500062, extendPacket1 0x63026302630266026302051405146302⟩,
    ⟨extendPacket1 0xb400b400b400b400e00062002200e0, extendPacket1 0x50085008500850082d64630266022d64⟩,
    ⟨extendPacket1 0x70007000700070007400c400c40070, extendPacket1 0x5700570057005707d08557855780570⟩,
    ⟨extendPacket1 0x8000800080008000b00080008000b4, extendPacket1 0x28002800280028002870280028005008⟩], [
    ⟨16, [
      ⟨extendPacket1 0x710071007100880008000100010082, extendPacket1 0x1000100010002000200050005000c, extendPacket1 0x50055005500552806600144114410066⟩,
      ⟨extendPacket1 0x880088008800220071001d001d008a, extendPacket1 0x2000200020004000900130013000e, extendPacket1 0x52805280528066005005108910890066⟩,
      ⟨extendPacket1 0x1300130013004d0082001c001c0082, extendPacket1 0x500050005000b000c00160016000c, extendPacket1 0x1221122112211089060604c804c80000⟩,
      ⟨extendPacket1 0xc500c500c5001e0013000100010082, extendPacket1 0x900090009000e000d00050005000c, extendPacket1 0x2d002d002d208a3003000000000000⟩,
      ⟨extendPacket1 0x4d004d004d001f0008000100010082, extendPacket1 0xb000b000b001f000200050005000c, extendPacket1 0x10891089108904830000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1399139913994428664e04c504c74148⟩,
      ⟨0, 2, extendPacket1 0x51a151a151a1408b37c3004900495194⟩,
      ⟨0, 3, extendPacket1 0x340034003410b86516000000000000⟩,
      ⟨0, 4, extendPacket1 0x10890000004900490000⟩,
      ⟨1, 2, extendPacket1 0x4209420942093a09030d108910895002⟩,
      ⟨1, 3, extendPacket1 0x10891089108907800358000000000034⟩,
      ⟨1, 4, extendPacket1 0x16a80000140514070000⟩,
      ⟨2, 3, extendPacket1 0x3a090055000000000000⟩,
      ⟨2, 4, extendPacket1 0x2820000004900490000⟩,
      ⟨3, 4, extendPacket1 0x1a10000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3721 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3721 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3721 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3721
