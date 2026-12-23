import Levine.ChartWalshData.SignedPivot4_5591Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5591 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5591 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5591 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591


namespace Levine.ChartWalshPrice.SignedPivot4_5591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x4e00c3], 7, ![
    ⟨extendPacket3 0x910091, extendPacket3 0x41414141⟩,
    ⟨extendPacket3 0x620034, extendPacket3 0x69027908⟩,
    ⟨extendPacket3 0xf400c8, extendPacket3 0x63086580⟩,
    ⟨extendPacket3 0x200020, extendPacket3 0x1640164⟩,
    ⟨extendPacket3 0x300030, extendPacket3 0x1700170⟩,
    ⟨extendPacket3 0x480062, extendPacket3 0x71806902⟩,
    ⟨extendPacket3 0x8000c0, extendPacket3 0x14001a00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8100c8, extendPacket3 0x190004, extendPacket3 0x556180⟩,
      ⟨extendPacket3 0x170059, extendPacket3 0x1f0005, extendPacket3 0x480320c1⟩,
      ⟨extendPacket3 0x480004, extendPacket3 0x200012, extendPacket3 0x61805028⟩,
      ⟨extendPacket3 0xa000f, extendPacket3 0x2a0027, extendPacket3 0x19e6004b⟩,
      ⟨extendPacket3 0x780076, extendPacket3 0x30002a, extendPacket3 0x30301122⟩], [
      ⟨0, 1, extendPacket3 0x68034b4b⟩,
      ⟨0, 2, extendPacket3 0x6001619e⟩,
      ⟨0, 3, extendPacket3 0x411440ea⟩,
      ⟨0, 4, extendPacket3 0x40de40ea⟩,
      ⟨0, 5, extendPacket3 0x41140a5f⟩,
      ⟨1, 2, extendPacket3 0x8020a0a⟩,
      ⟨1, 3, extendPacket3 0x555283⟩,
      ⟨1, 4, extendPacket3 0x29231208⟩,
      ⟨1, 5, extendPacket3 0x1c821208⟩,
      ⟨2, 5, extendPacket3 0xa0a⟩,
      ⟨3, 4, extendPacket3 0x340061⟩,
      ⟨3, 5, extendPacket3 0x14d501ab⟩,
      ⟨4, 5, extendPacket3 0x151f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x910091, extendPacket3 0x10001, extendPacket3 0x41414141⟩,
      ⟨extendPacket3 0x700e8, extendPacket3 0x7000c, extendPacket3 0x4b4444⟩,
      ⟨extendPacket3 0x720079, extendPacket3 0x1a000d, extendPacket3 0x60060505⟩,
      ⟨extendPacket3 0xe40091, extendPacket3 0x1c0001, extendPacket3 0x210c0000⟩], [
      ⟨0, 1, extendPacket3 0x408b2140⟩,
      ⟨0, 2, extendPacket3 0x19f654b⟩,
      ⟨0, 3, extendPacket3 0x41200055⟩,
      ⟨0, 4, extendPacket3 0x41200000⟩,
      ⟨1, 2, extendPacket3 0x208a0000⟩,
      ⟨1, 3, extendPacket3 0x1fe4141⟩,
      ⟨1, 4, extendPacket3 0x1ab0000⟩,
      ⟨2, 3, extendPacket3 0x1fe0000⟩,
      ⟨2, 4, extendPacket3 0x1ab0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x960081, extendPacket3 0x60019, extendPacket3 0xa0a4141⟩,
      ⟨extendPacket3 0xe3008a, extendPacket3 0x1b002c, extendPacket3 0x280501e0⟩,
      ⟨extendPacket3 0x75001b, extendPacket3 0x1d002d, extendPacket3 0x221140a1⟩,
      ⟨extendPacket3 0x860081, extendPacket3 0x1e0019, extendPacket3 0x1e0000⟩], [
      ⟨0, 1, extendPacket3 0x28dd2140⟩,
      ⟨0, 2, extendPacket3 0x22d761cb⟩,
      ⟨0, 3, extendPacket3 0x344120⟩,
      ⟨0, 4, extendPacket3 0x344141⟩,
      ⟨0, 5, extendPacket3 0x4141⟩,
      ⟨1, 2, extendPacket3 0x2a800000⟩,
      ⟨1, 3, extendPacket3 0x8634141⟩,
      ⟨1, 4, extendPacket3 0x8360000⟩,
      ⟨2, 3, extendPacket3 0x25d0000⟩,
      ⟨2, 4, extendPacket3 0x2080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd90014, extendPacket3 0x21000a, extendPacket3 0x20c12828⟩,
      ⟨extendPacket3 0xe90085, extendPacket3 0x31000b, extendPacket3 0x30302828⟩,
      ⟨extendPacket3 0x1a0014, extendPacket3 0x32000a, extendPacket3 0x18600000⟩,
      ⟨extendPacket3 0x8b0014, extendPacket3 0x33000a, extendPacket3 0x8910000⟩], [
      ⟨0, 1, extendPacket3 0x99d2b4a⟩,
      ⟨0, 3, extendPacket3 0x4120⟩,
      ⟨0, 4, extendPacket3 0x610000⟩,
      ⟨0, 5, extendPacket3 0x154a0000⟩,
      ⟨1, 3, extendPacket3 0x614141⟩,
      ⟨1, 4, extendPacket3 0x21150000⟩,
      ⟨1, 5, extendPacket3 0x14800000⟩,
      ⟨3, 5, extendPacket3 0x610000⟩,
      ⟨4, 5, extendPacket3 0x1ab0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5591
