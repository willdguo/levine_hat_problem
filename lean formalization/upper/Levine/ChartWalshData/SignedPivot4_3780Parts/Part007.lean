import Levine.ChartWalshData.SignedPivot4_3780Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3780 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3780 ledger0.rates packet3 = true)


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
def block3 : Section.Block 4 3780 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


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
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xbe00d800d200b4], 7, ![
    ⟨extendPacket4 0x91009100910091, extendPacket4 0x441044104410441⟩,
    ⟨extendPacket4 0x22002200b400a2, extendPacket4 0x6602660229083702⟩,
    ⟨extendPacket4 0xb400b400080008, extendPacket4 0x290829087f807f80⟩,
    ⟨extendPacket4 0x4000c000a20040, extendPacket4 0x504540437020504⟩,
    ⟨extendPacket4 0xd0005000c000d0, extendPacket4 0x5410051054045410⟩,
    ⟨extendPacket4 0xe000e0005000b4, extendPacket4 0x5460546005102908⟩,
    ⟨extendPacket4 0x88008800e000e0, extendPacket4 0x2e802e8054605460⟩], [
    ⟨16, [
      ⟨extendPacket4 0x220004001e001e, extendPacket4 0x20034000e0026, extendPacket4 0x66007800410a6180⟩,
      ⟨extendPacket4 0xf20088001f0002, extendPacket4 0x120040003f004a, extendPacket4 0x12122a8030486006⟩,
      ⟨extendPacket4 0x6003c0013000a, extendPacket4 0x1e00440059004e, extendPacket4 0x618078021210186⟩,
      ⟨extendPacket4 0x130018001b001e, extendPacket4 0x2b0058005d0026, extendPacket4 0x2222198048030000⟩,
      ⟨extendPacket4 0x14001b0004001e, extendPacket4 0x2c006b00620026, extendPacket4 0x50284c8018600000⟩], [
      ⟨0, 1, extendPacket4 0x623a66f80c5e0558⟩,
      ⟨0, 2, extendPacket4 0x4d6280244130558⟩,
      ⟨0, 3, extendPacket4 0x4d60000⟩,
      ⟨0, 4, extendPacket4 0x5002000000000000⟩,
      ⟨0, 5, extendPacket4 0x10300000054c0000⟩,
      ⟨0, 6, extendPacket4 0x28214700000⟩,
      ⟨1, 2, extendPacket4 0x43bc4d016a246503⟩,
      ⟨1, 3, extendPacket4 0x6503528002822208⟩,
      ⟨1, 4, extendPacket4 0x208a072d08880000⟩,
      ⟨1, 5, extendPacket4 0x5637324d2d2f2104⟩,
      ⟨1, 6, extendPacket4 0x4491217161d5⟩,
      ⟨2, 3, extendPacket4 0x14935c3d43bc⟩,
      ⟨2, 4, extendPacket4 0x30ba252550020000⟩,
      ⟨2, 5, extendPacket4 0x20eb0000052d40b0⟩,
      ⟨2, 6, extendPacket4 0x2a80554e40d1⟩,
      ⟨3, 4, extendPacket4 0x10304589019a0000⟩,
      ⟨3, 5, extendPacket4 0x149300000000⟩,
      ⟨3, 6, extendPacket4 0x1611413e0000⟩,
      ⟨4, 5, extendPacket4 0x1487000000000000⟩,
      ⟨4, 6, extendPacket4 0x28200610000⟩,
      ⟨5, 6, extendPacket4 0x28200610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x12002200510001, extendPacket4 0x32000200110019, extendPacket4 0x2222660050050055⟩,
      ⟨extendPacket4 0x15005100f20009, extendPacket4 0x3500090028001d, extendPacket4 0x2828500512120055⟩,
      ⟨extendPacket4 0x88000500900001, extendPacket4 0x40002d00300019, extendPacket4 0x2a80050541140000⟩,
      ⟨extendPacket4 0x1e000300170001, extendPacket4 0x460033003b0019, extendPacket4 0x208a330003030000⟩], [
      ⟨0, 1, extendPacket4 0x60b866f804b70000⟩,
      ⟨0, 2, extendPacket4 0xc5e04b742260061⟩,
      ⟨0, 3, extendPacket4 0x14f204b70000⟩,
      ⟨0, 4, extendPacket4 0x5002000010a60000⟩,
      ⟨0, 5, extendPacket4 0x10301493052d0000⟩,
      ⟨1, 2, extendPacket4 0x5bb000000000539⟩,
      ⟨1, 3, extendPacket4 0x4589449102821709⟩,
      ⟨1, 4, extendPacket4 0x368f072d00000000⟩,
      ⟨1, 5, extendPacket4 0x12b2324d0da50000⟩,
      ⟨1, 6, extendPacket4 0x282000000000000⟩,
      ⟨2, 3, extendPacket4 0x4b71411030c⟩,
      ⟨2, 4, extendPacket4 0x290e252517090539⟩,
      ⟨2, 5, extendPacket4 0x8e900005a080000⟩,
      ⟨2, 6, extendPacket4 0x888000000000000⟩,
      ⟨3, 4, extendPacket4 0x4589158b019a158b⟩,
      ⟨3, 5, extendPacket4 0x104503180000⟩,
      ⟨4, 5, extendPacket4 0x4b70000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x190007005c0008, extendPacket4 0x41000700460004, extendPacket4 0xa41414102a81e00⟩,
      ⟨extendPacket4 0x3c009000050016, extendPacket4 0x44001800530022, extendPacket4 0x7804114002d1e00⟩,
      ⟨extendPacket4 0x180001000d0008, extendPacket4 0x58001900570004, extendPacket4 0x1980005502850000⟩,
      ⟨extendPacket4 0x1f0007005c0008, extendPacket4 0x5f000700460004, extendPacket4 0x1441000000000000⟩], [
      ⟨0, 1, extendPacket4 0x668d0061019a0000⟩,
      ⟨0, 2, extendPacket4 0x2863006102e30000⟩,
      ⟨0, 3, extendPacket4 0x614047054c0000⟩,
      ⟨0, 4, extendPacket4 0x5063017914700000⟩,
      ⟨0, 6, extendPacket4 0x10a60000⟩,
      ⟨1, 2, extendPacket4 0x449103181709⟩,
      ⟨1, 3, extendPacket4 0x42b044910b900000⟩,
      ⟨1, 4, extendPacket4 0x22082525019a0000⟩,
      ⟨1, 5, extendPacket4 0x1051000000001f81⟩,
      ⟨2, 3, extendPacket4 0xd3300004d010000⟩,
      ⟨2, 4, extendPacket4 0x3c85252507af0000⟩,
      ⟨2, 5, extendPacket4 0x906⟩,
      ⟨2, 6, extendPacket4 0x282000000610000⟩,
      ⟨3, 4, extendPacket4 0x4589458900000000⟩,
      ⟨3, 6, extendPacket4 0x282000040c50000⟩,
      ⟨4, 6, extendPacket4 0x282000000610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf4001900080017, extendPacket4 0xc00410004003b, extendPacket4 0xc0c20c11e00004b⟩,
      ⟨extendPacket4 0xa001e0016001f, extendPacket4 0x6a0046000a003f, extendPacket4 0x8a2208a1e00004b⟩,
      ⟨extendPacket4 0xd001f00080017, extendPacket4 0x6d005f0004003b, extendPacket4 0x2d004b00000000⟩,
      ⟨extendPacket4 0xb001900080017, extendPacket4 0x7300410004003b, extendPacket4 0x483000000000000⟩], [
      ⟨0, 1, extendPacket4 0x26bf02e300000000⟩,
      ⟨0, 2, extendPacket4 0x20eb20eb00000061⟩,
      ⟨0, 3, extendPacket4 0x4b7006100000000⟩,
      ⟨0, 4, extendPacket4 0x1487006100000000⟩,
      ⟨0, 5, extendPacket4 0x1030000000000000⟩,
      ⟨0, 6, extendPacket4 0x282028200000000⟩,
      ⟨1, 2, extendPacket4 0x2cb52a801d030906⟩,
      ⟨1, 3, extendPacket4 0x282208a0b900000⟩,
      ⟨1, 4, extendPacket4 0x282208a00000000⟩,
      ⟨1, 5, extendPacket4 0x243d000000000b84⟩,
      ⟨1, 6, extendPacket4 0x243d088800000000⟩,
      ⟨2, 3, extendPacket4 0x208a17090000⟩,
      ⟨2, 4, extendPacket4 0x208a00000000⟩,
      ⟨2, 5, extendPacket4 0x296f00000000030c⟩,
      ⟨2, 6, extendPacket4 0x290e028200000000⟩,
      ⟨3, 5, extendPacket4 0x10c000000000000⟩,
      ⟨3, 6, extendPacket4 0x38e000000000000⟩,
      ⟨4, 6, extendPacket4 0x282000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7000600010003, extendPacket4 0x7001e00310053, extendPacket4 0x4141060600550033⟩,
      ⟨extendPacket4 0x9000020009000b, extendPacket4 0x18002a00350057, extendPacket4 0x4114060600550033⟩,
      ⟨extendPacket4 0x1000600010003, extendPacket4 0x19001e00310053, extendPacket4 0x55000000000000⟩], [
      ⟨0, 1, extendPacket4 0x6144f000000000⟩,
      ⟨0, 2, extendPacket4 0x61000000610061⟩,
      ⟨0, 3, extendPacket4 0x16d44f000000000⟩,
      ⟨0, 4, extendPacket4 0x4053000000000000⟩,
      ⟨1, 2, extendPacket4 0x4485028206354407⟩,
      ⟨1, 3, extendPacket4 0x253134190b900000⟩,
      ⟨1, 4, extendPacket4 0x4485028200004589⟩,
      ⟨1, 5, extendPacket4 0x12c70da50000⟩,
      ⟨2, 3, extendPacket4 0x253125254d010000⟩,
      ⟨2, 4, extendPacket4 0x52d0539⟩,
      ⟨2, 5, extendPacket4 0x9120000⟩,
      ⟨2, 6, extendPacket4 0x61⟩,
      ⟨3, 4, extendPacket4 0x458905af45890000⟩,
      ⟨3, 5, extendPacket4 0x4d600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780
