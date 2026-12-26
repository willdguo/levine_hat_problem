import Levine.ChartWalshData.SignedPivot4_1301Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1301 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1301 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1301 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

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

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0x86008600820032, 0xb900b900bd00b4], 6, ![
    ⟨extendPacket4 0xfa00fa00390031, extendPacket4 0x3e823e822a815501⟩,
    ⟨extendPacket4 0x390039004c0008, extendPacket4 0x2a812a8101c87f80⟩,
    ⟨extendPacket4 0x18001800180092, extendPacket4 0x7f847f847f844762⟩,
    ⟨extendPacket4 0x28002800280070, extendPacket4 0x7fd07fd07fd00664⟩,
    ⟨extendPacket4 0x68006800680040, extendPacket4 0x79e079e079e00630⟩,
    ⟨extendPacket4 0xcc00cc00fa00c4, extendPacket4 0x20c820c83e825f48⟩], [
    ⟨16, [
      ⟨extendPacket4 0x21002100180001, extendPacket4 0x6000600040019, extendPacket4 0x505050519800055⟩,
      ⟨extendPacket4 0x28002800110009, extendPacket4 0x800080009001b, extendPacket4 0x780078011110055⟩,
      ⟨extendPacket4 0x8a008a00090001, extendPacket4 0x150015000d0019, extendPacket4 0x8c408c408910000⟩,
      ⟨extendPacket4 0xf500f500180001, extendPacket4 0x22002200040019, extendPacket4 0xa410a4100000000⟩], [
      ⟨0, 1, extendPacket4 0xa200a2003940315⟩,
      ⟨0, 2, extendPacket4 0xd150d151089139c⟩,
      ⟨0, 3, extendPacket4 0x74d074d08880000⟩,
      ⟨0, 4, extendPacket4 0x888088800000000⟩,
      ⟨0, 5, extendPacket4 0xa200a2000000000⟩,
      ⟨1, 2, extendPacket4 0x59d059d0353114c⟩,
      ⟨1, 3, extendPacket4 0x1830036⟩,
      ⟨1, 4, extendPacket4 0x36⟩,
      ⟨1, 5, extendPacket4 0xc700c700000000⟩,
      ⟨2, 3, extendPacket4 0x18b018b10f10000⟩,
      ⟨2, 4, extendPacket4 0xc700c700000000⟩,
      ⟨3, 4, extendPacket4 0xc700c700000000⟩,
      ⟨3, 5, extendPacket4 0xc700c700000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18001800280085, extendPacket4 0x4000400080029, extendPacket4 0x198019801980002d⟩,
      ⟨extendPacket4 0x110011001d008d, extendPacket4 0xa000a0013002b, extendPacket4 0x111111111089002d⟩,
      ⟨extendPacket4 0x9000900050085, extendPacket4 0xe000e00170029, extendPacket4 0x891089109090000⟩], [
      ⟨0, 1, extendPacket4 0x1ca81ca809b40315⟩,
      ⟨0, 2, extendPacket4 0x108910891801139c⟩,
      ⟨0, 3, extendPacket4 0x1801180108880000⟩,
      ⟨0, 4, extendPacket4 0x8880000⟩,
      ⟨1, 2, extendPacket4 0x4a904a9110a114c⟩,
      ⟨1, 3, extendPacket4 0x14c014c01830036⟩,
      ⟨1, 4, extendPacket4 0x2d002d001830000⟩,
      ⟨1, 5, extendPacket4 0x4e⟩,
      ⟨2, 3, extendPacket4 0x1f301f310890000⟩,
      ⟨2, 4, extendPacket4 0x2d002d010890000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1301 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1301 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1301 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301
