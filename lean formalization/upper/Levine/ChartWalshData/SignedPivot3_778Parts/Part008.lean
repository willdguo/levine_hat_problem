import Levine.ChartWalshData.SignedPivot3_778Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x6], 6, ![
    ⟨extendPacket4 0x71, extendPacket4 0xa41⟩,
    ⟨extendPacket4 0x16, extendPacket4 0x1e0a⟩,
    ⟨extendPacket4 0x68, extendPacket4 0x2080⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x5e64⟩,
    ⟨extendPacket4 0x50, extendPacket4 0x5e70⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x5f00⟩], [
    ⟨8, [
      ⟨extendPacket4 0x6, extendPacket4 0x1a, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x1d, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x1f, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x60, extendPacket4 0x20, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x23, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x28, extendPacket4 0xc, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x3e, extendPacket4 0xe, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x49, extendPacket4 0x15, extendPacket4 0x4411⟩], [
      ⟨0, 1, extendPacket4 0xa00⟩,
      ⟨0, 2, extendPacket4 0x317⟩,
      ⟨0, 3, extendPacket4 0x4b14⟩,
      ⟨0, 4, extendPacket4 0x917⟩,
      ⟨0, 5, extendPacket4 0x917⟩,
      ⟨1, 2, extendPacket4 0x2681⟩,
      ⟨1, 3, extendPacket4 0x4436⟩,
      ⟨1, 4, extendPacket4 0x635⟩,
      ⟨1, 5, extendPacket4 0x317⟩,
      ⟨2, 3, extendPacket4 0x4120⟩,
      ⟨2, 4, extendPacket4 0x34⟩,
      ⟨3, 4, extendPacket4 0x4114⟩,
      ⟨3, 5, extendPacket4 0x4203⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x6e, extendPacket4 0x1e, extendPacket4 0xc0c⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x21, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x6f, extendPacket4 0x27, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x3c, extendPacket4 0x780⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x50, extendPacket4 0x10, extendPacket4 0x5050⟩,
      ⟨extendPacket4 0x38, extendPacket4 0x14, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x16, extendPacket4 0x6018⟩], [
      ⟨0, 1, extendPacket4 0xf43⟩,
      ⟨0, 2, extendPacket4 0x55⟩,
      ⟨0, 3, extendPacket4 0x4d40⟩,
      ⟨1, 2, extendPacket4 0x3281⟩,
      ⟨1, 3, extendPacket4 0x414b⟩,
      ⟨1, 4, extendPacket4 0x317⟩,
      ⟨1, 5, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x61⟩,
      ⟨2, 4, extendPacket4 0x34⟩,
      ⟨2, 5, extendPacket4 0x317⟩,
      ⟨3, 4, extendPacket4 0x4141⟩,
      ⟨3, 5, extendPacket4 0x4256⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x78, extendPacket4 0x1c, extendPacket4 0x2094⟩,
      ⟨extendPacket4 0x76, extendPacket4 0x22, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x39, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x46, extendPacket4 0x12, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x5f, extendPacket4 0x17, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x543⟩,
      ⟨0, 2, extendPacket4 0x55⟩,
      ⟨0, 3, extendPacket4 0x577⟩,
      ⟨0, 5, extendPacket4 0x55⟩,
      ⟨1, 2, extendPacket4 0x317⟩,
      ⟨1, 4, extendPacket4 0xa⟩,
      ⟨1, 5, extendPacket4 0x411e⟩,
      ⟨2, 3, extendPacket4 0x61f5⟩,
      ⟨2, 4, extendPacket4 0x2080⟩,
      ⟨2, 5, extendPacket4 0x2397⟩,
      ⟨3, 5, extendPacket4 0x34⟩,
      ⟨4, 5, extendPacket4 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x19, extendPacket4 0x5, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x7, extendPacket4 0x3480⟩,
      ⟨extendPacket4 0x61, extendPacket4 0x19, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x59, extendPacket4 0xd, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x11, extendPacket4 0x4411⟩], [
      ⟨0, 2, extendPacket4 0x342⟩,
      ⟨0, 3, extendPacket4 0x342⟩,
      ⟨0, 4, extendPacket4 0x342⟩,
      ⟨1, 2, extendPacket4 0x2681⟩,
      ⟨1, 3, extendPacket4 0x1201⟩,
      ⟨1, 4, extendPacket4 0x601⟩,
      ⟨2, 3, extendPacket4 0x4114⟩,
      ⟨3, 4, extendPacket4 0x4114⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x71, extendPacket4 0x1, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x2, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x40, extendPacket4 0x8, extendPacket4 0x4444⟩,
      ⟨extendPacket4 0x31, extendPacket4 0x9, extendPacket4 0x5005⟩], [
      ⟨0, 1, extendPacket4 0x1e00⟩,
      ⟨0, 3, extendPacket4 0x4457⟩,
      ⟨1, 3, extendPacket4 0x1400⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x17, extendPacket4 0x3b, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x69, extendPacket4 0x3d, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x36, extendPacket4 0x2a, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x47, extendPacket4 0x2b, extendPacket4 0x505⟩], [
      ⟨0, 1, extendPacket4 0x1742⟩,
      ⟨0, 2, extendPacket4 0x342⟩,
      ⟨0, 3, extendPacket4 0x34⟩,
      ⟨0, 4, extendPacket4 0x923⟩,
      ⟨0, 5, extendPacket4 0x654⟩,
      ⟨1, 2, extendPacket4 0x1400⟩,
      ⟨1, 3, extendPacket4 0x61⟩,
      ⟨1, 4, extendPacket4 0x1723⟩,
      ⟨1, 5, extendPacket4 0x4114⟩,
      ⟨2, 3, extendPacket4 0x4141⟩,
      ⟨2, 5, extendPacket4 0x317⟩,
      ⟨3, 5, extendPacket4 0x61⟩,
      ⟨4, 5, extendPacket4 0x323⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x67, extendPacket4 0x3, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x56, extendPacket4 0xa, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x4f, extendPacket4 0xf, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x516⟩,
      ⟨0, 2, extendPacket4 0x317⟩,
      ⟨0, 3, extendPacket4 0x577⟩,
      ⟨1, 2, extendPacket4 0x31d⟩,
      ⟨1, 3, extendPacket4 0xa⟩,
      ⟨2, 3, extendPacket4 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x51, extendPacket4 0x29, extendPacket4 0x924⟩,
      ⟨extendPacket4 0x5e, extendPacket4 0x2e, extendPacket4 0x924⟩], [
      ⟨0, 1, extendPacket4 0xc54⟩,
      ⟨0, 2, extendPacket4 0xa00⟩,
      ⟨0, 3, extendPacket4 0x34⟩,
      ⟨0, 5, extendPacket4 0x516⟩,
      ⟨1, 3, extendPacket4 0x4175⟩,
      ⟨1, 5, extendPacket4 0x4114⟩,
      ⟨2, 3, extendPacket4 0x34⟩,
      ⟨2, 5, extendPacket4 0x317⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 778 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 778 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 778 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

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

end Levine.ChartWalshPrice.SignedPivot3_778
