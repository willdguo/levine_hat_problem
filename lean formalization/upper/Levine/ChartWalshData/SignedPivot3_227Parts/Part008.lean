import Levine.ChartWalshData.SignedPivot3_227Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x42004e], 6, ![
    ⟨extendPacket4 0x310031, extendPacket4 0x50015001⟩,
    ⟨extendPacket4 0x240072, extendPacket4 0x7d287242⟩,
    ⟨extendPacket4 0x80044, extendPacket4 0x7f806908⟩,
    ⟨extendPacket4 0x100010, extendPacket4 0x40004⟩,
    ⟨extendPacket4 0x200020, extendPacket4 0x5500550⟩,
    ⟨extendPacket4 0x720068, extendPacket4 0x72426ba0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1d0011, extendPacket4 0x70011, extendPacket4 0x10891111⟩,
      ⟨extendPacket4 0x50063, extendPacket4 0xb0013, extendPacket4 0x210c0303⟩,
      ⟨extendPacket4 0xd0016, extendPacket4 0xf0016, extendPacket4 0x2d1212⟩,
      ⟨extendPacket4 0x40011, extendPacket4 0x120011, extendPacket4 0x18600000⟩,
      ⟨extendPacket4 0x670011, extendPacket4 0x230011, extendPacket4 0x48480000⟩,
      ⟨extendPacket4 0x620011, extendPacket4 0x280011, extendPacket4 0x60060000⟩,
      ⟨extendPacket4 0x6a0011, extendPacket4 0x2c0011, extendPacket4 0x1860000⟩], [
      ⟨0, 1, extendPacket4 0x79b21273⟩,
      ⟨0, 2, extendPacket4 0x1980000⟩,
      ⟨0, 3, extendPacket4 0x408b0000⟩,
      ⟨0, 4, extendPacket4 0x1ca0052⟩,
      ⟨1, 2, extendPacket4 0x10a31273⟩,
      ⟨1, 3, extendPacket4 0x1b00000⟩,
      ⟨1, 4, extendPacket4 0x19e10138⟩,
      ⟨1, 5, extendPacket4 0x29c80000⟩,
      ⟨2, 3, extendPacket4 0x1980000⟩,
      ⟨2, 4, extendPacket4 0x3480052⟩,
      ⟨2, 5, extendPacket4 0x1ca0000⟩,
      ⟨4, 5, extendPacket4 0x3480000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc0064, extendPacket4 0x160014, extendPacket4 0x1984848⟩,
      ⟨extendPacket4 0x10001, extendPacket4 0x190019, extendPacket4 0x11445050⟩,
      ⟨extendPacket4 0x140006, extendPacket4 0x1a001e, extendPacket4 0x78001818⟩,
      ⟨extendPacket4 0x90064, extendPacket4 0x1d0014, extendPacket4 0x550000⟩,
      ⟨extendPacket4 0x6b0064, extendPacket4 0x350014, extendPacket4 0x8910000⟩,
      ⟨extendPacket4 0x660064, extendPacket4 0x3a0014, extendPacket4 0x1e0000⟩,
      ⟨extendPacket4 0x6e0064, extendPacket4 0x3e0014, extendPacket4 0x60060000⟩], [
      ⟨0, 1, extendPacket4 0x9105028⟩,
      ⟨0, 2, extendPacket4 0x51980000⟩,
      ⟨0, 3, extendPacket4 0x108b5028⟩,
      ⟨0, 4, extendPacket4 0x1ca0052⟩,
      ⟨0, 5, extendPacket4 0x40d90000⟩,
      ⟨1, 2, extendPacket4 0x38895938⟩,
      ⟨1, 3, extendPacket4 0x199b1051⟩,
      ⟨1, 4, extendPacket4 0x9420138⟩,
      ⟨1, 5, extendPacket4 0x29c80000⟩,
      ⟨2, 3, extendPacket4 0x828⟩,
      ⟨2, 4, extendPacket4 0x9100052⟩,
      ⟨2, 5, extendPacket4 0x1ca0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x150007, extendPacket4 0x30007, extendPacket4 0x2d004242⟩,
      ⟨extendPacket4 0x80062, extendPacket4 0x4000a, extendPacket4 0x19804242⟩,
      ⟨extendPacket4 0x200007, extendPacket4 0x100007, extendPacket4 0x5500000⟩,
      ⟨extendPacket4 0x110007, extendPacket4 0x110007, extendPacket4 0x11110000⟩,
      ⟨extendPacket4 0x6f0007, extendPacket4 0x270007, extendPacket4 0x20c10000⟩], [
      ⟨0, 1, extendPacket4 0x1d03225a⟩,
      ⟨0, 2, extendPacket4 0x108b7002⟩,
      ⟨0, 3, extendPacket4 0x5028⟩,
      ⟨0, 4, extendPacket4 0x11130000⟩,
      ⟨0, 5, extendPacket4 0x10d90000⟩,
      ⟨1, 2, extendPacket4 0x2a801273⟩,
      ⟨1, 3, extendPacket4 0x1273⟩,
      ⟨1, 4, extendPacket4 0x5000000⟩,
      ⟨1, 5, extendPacket4 0x32d10000⟩,
      ⟨2, 4, extendPacket4 0x3480000⟩,
      ⟨2, 5, extendPacket4 0x1980000⟩,
      ⟨4, 5, extendPacket4 0x3480000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x180065, extendPacket4 0xc000d, extendPacket4 0x2a800909⟩,
      ⟨extendPacket4 0x190017, extendPacket4 0x15000f, extendPacket4 0x8910909⟩,
      ⟨extendPacket4 0x630065, extendPacket4 0x31000d, extendPacket4 0x22110000⟩], [
      ⟨0, 1, extendPacket4 0x28026001⟩,
      ⟨0, 2, extendPacket4 0x13917002⟩,
      ⟨0, 4, extendPacket4 0x1ca0000⟩,
      ⟨0, 5, extendPacket4 0x10d90000⟩,
      ⟨1, 2, extendPacket4 0x30015938⟩,
      ⟨1, 3, extendPacket4 0x28020000⟩,
      ⟨1, 4, extendPacket4 0x28020000⟩,
      ⟨1, 5, extendPacket4 0x30010000⟩,
      ⟨2, 3, extendPacket4 0x2820000⟩,
      ⟨2, 4, extendPacket4 0x2d00000⟩,
      ⟨2, 5, extendPacket4 0x3480000⟩,
      ⟨4, 5, extendPacket4 0x1980000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 227 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 227 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227
