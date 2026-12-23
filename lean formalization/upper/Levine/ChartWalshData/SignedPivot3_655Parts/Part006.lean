import Levine.ChartWalshData.SignedPivot3_655Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x46004600470047, 0x1a001a001a001b], 5, ![
    ⟨extendPacket2 0x19001900610069, extendPacket2 0x2ac12ac152512dd1⟩,
    ⟨extendPacket2 0x4a004a004a004a, extendPacket2 0x1f821f821f821f82⟩,
    ⟨extendPacket2 0x18001800180018, extendPacket2 0x7f947f947f947f94⟩,
    ⟨extendPacket2 0x20002000200020, extendPacket2 0x160016001600160⟩,
    ⟨extendPacket2 0x5c005c005c005c, extendPacket2 0x188018801880188⟩], [
    ⟨16, [
      ⟨extendPacket2 0x18001800180018, extendPacket2 0x4000400040004, extendPacket2 0x660066004c803300⟩,
      ⟨extendPacket2 0x10001000b0003, extendPacket2 0x50005000b000b, extendPacket2 0x50505054c803300⟩,
      ⟨extendPacket2 0x52005200180018, extendPacket2 0x6000600040004, extendPacket2 0x6006600600000000⟩,
      ⟨extendPacket2 0x17001700180018, extendPacket2 0x17001700040004, extendPacket2 0x303030300000000⟩], [
      ⟨0, 1, extendPacket2 0x268b268b4e8c3264⟩,
      ⟨0, 2, extendPacket2 0x12e012e4202212a⟩,
      ⟨0, 3, extendPacket2 0x4202208a⟩,
      ⟨0, 4, extendPacket2 0x1a101a100000000⟩,
      ⟨1, 2, extendPacket2 0x400440040e891200⟩,
      ⟨1, 3, extendPacket2 0xe8913c1⟩,
      ⟨1, 4, extendPacket2 0x3a603a600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 655 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 655 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 655 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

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

end Levine.ChartWalshPrice.SignedPivot3_655
