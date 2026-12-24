import Levine.ChartWalshData.SignedPivot4_4699Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 4699 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4699 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 4699 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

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

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x4e], 7, ![
    ⟨extendPacket4 0x31, extendPacket4 0x5401⟩,
    ⟨extendPacket4 0xe2, extendPacket4 0x3702⟩,
    ⟨extendPacket4 0xf4, extendPacket4 0x2908⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x4404⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x140⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x6ba0⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x4410⟩], [
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x11, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x17, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x554b⟩,
      ⟨0, 2, extendPacket4 0x1169⟩,
      ⟨0, 4, extendPacket4 0x1414⟩,
      ⟨1, 2, extendPacket4 0xd55⟩,
      ⟨1, 4, extendPacket4 0x16a⟩,
      ⟨1, 5, extendPacket4 0x481d⟩,
      ⟨2, 4, extendPacket4 0x16a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x27, extendPacket4 0x7, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x2b, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x4548⟩,
      ⟨0, 2, extendPacket4 0x4035⟩,
      ⟨0, 3, extendPacket4 0x5421⟩,
      ⟨0, 5, extendPacket4 0x415f⟩,
      ⟨1, 2, extendPacket4 0x942⟩,
      ⟨1, 3, extendPacket4 0x554b⟩,
      ⟨1, 5, extendPacket4 0x942⟩,
      ⟨2, 3, extendPacket4 0x942⟩,
      ⟨2, 5, extendPacket4 0x942⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699
