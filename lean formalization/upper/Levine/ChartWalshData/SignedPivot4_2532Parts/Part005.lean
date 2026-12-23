import Levine.ChartWalshData.SignedPivot4_2532Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xf20011, 0xd40066], 6, ![
    ⟨extendPacket1 0x510022, extendPacket1 0x50416622⟩,
    ⟨extendPacket1 0xc80088, extendPacket1 0x61806480⟩,
    ⟨extendPacket1 0xe20091, extendPacket1 0x78224e41⟩,
    ⟨extendPacket1 0x3400e0, extendPacket1 0x78281e44⟩,
    ⟨extendPacket1 0x5000c4, extendPacket1 0x5146678⟩,
    ⟨extendPacket1 0xc00080, extendPacket1 0x1e001b00⟩], [
    ⟨16, [
      ⟨extendPacket1 0xc8004a, extendPacket1 0x2000b, extendPacket1 0x61801860⟩,
      ⟨extendPacket1 0x2a004c, extendPacket1 0x60012, extendPacket1 0x19800078⟩,
      ⟨extendPacket1 0x340024, extendPacket1 0x80018, extendPacket1 0x28281818⟩,
      ⟨extendPacket1 0x1004a, extendPacket1 0x11000b, extendPacket1 0x50050000⟩,
      ⟨extendPacket1 0x35004a, extendPacket1 0x19000b, extendPacket1 0x2d0000⟩], [
      ⟨0, 1, extendPacket1 0x720a0000⟩,
      ⟨0, 2, extendPacket1 0x20a00a20⟩,
      ⟨0, 3, extendPacket1 0x120b1149⟩,
      ⟨0, 4, extendPacket1 0x52800325⟩,
      ⟨1, 2, extendPacket1 0xba40948⟩,
      ⟨1, 3, extendPacket1 0x21241149⟩,
      ⟨1, 4, extendPacket1 0x18⟩,
      ⟨2, 3, extendPacket1 0x18010000⟩,
      ⟨2, 4, extendPacket1 0xa20⟩,
      ⟨3, 4, extendPacket1 0x1ae117b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2532 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2532 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532
