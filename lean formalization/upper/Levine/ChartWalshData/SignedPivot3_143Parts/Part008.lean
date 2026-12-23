import Levine.ChartWalshData.SignedPivot3_143Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x32], 6, ![
    ⟨extendPacket4 0x71, extendPacket4 0x4221⟩,
    ⟨extendPacket4 0x4, extendPacket4 0x7878⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x6880⟩,
    ⟨extendPacket4 0x12, extendPacket4 0x6662⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x74⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket4 0x12, extendPacket4 0x8, extendPacket4 0x660⟩,
      ⟨extendPacket4 0x16, extendPacket4 0xa, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x1d, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x1f, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x34d⟩,
      ⟨0, 4, extendPacket4 0x40b8⟩,
      ⟨1, 2, extendPacket4 0x7d⟩,
      ⟨1, 3, extendPacket4 0x502⟩,
      ⟨1, 4, extendPacket4 0x40d9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1a, extendPacket4 0x2c, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x2e, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x31, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x33, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x4b7d⟩,
      ⟨0, 2, extendPacket4 0x482c⟩,
      ⟨1, 2, extendPacket4 0x40d9⟩,
      ⟨1, 3, extendPacket4 0x7d⟩,
      ⟨1, 4, extendPacket4 0x7d⟩,
      ⟨1, 5, extendPacket4 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4, extendPacket4 0x2, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x15, extendPacket4 0x891⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x17, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x19af⟩,
      ⟨0, 4, extendPacket4 0x40b8⟩,
      ⟨1, 2, extendPacket4 0x199c⟩,
      ⟨1, 4, extendPacket4 0x5938⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x780⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x26, extendPacket4 0x780⟩], [
      ⟨0, 1, extendPacket4 0x4b00⟩,
      ⟨0, 2, extendPacket4 0x482c⟩,
      ⟨1, 2, extendPacket4 0x40a4⟩,
      ⟨1, 3, extendPacket4 0x601⟩,
      ⟨1, 5, extendPacket4 0x303⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x63, extendPacket4 0x9, extendPacket4 0x2442⟩,
      ⟨extendPacket4 0x75, extendPacket4 0x3, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0x3d, extendPacket4 0x7, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x67, extendPacket4 0xb, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0x45, extendPacket4 0x13, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x18, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x894⟩,
      ⟨0, 2, extendPacket4 0x4b2f⟩,
      ⟨0, 3, extendPacket4 0x468a⟩,
      ⟨0, 4, extendPacket4 0x31f⟩,
      ⟨1, 2, extendPacket4 0x2f⟩,
      ⟨1, 3, extendPacket4 0x2b60⟩,
      ⟨1, 4, extendPacket4 0x2f⟩,
      ⟨3, 4, extendPacket4 0x51e⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x13, extendPacket4 0x39, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x3b, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0x6, extendPacket4 0x78⟩], [
      ⟨0, 1, extendPacket4 0x34d⟩,
      ⟨0, 4, extendPacket4 0x40b8⟩,
      ⟨1, 2, extendPacket4 0x7d⟩,
      ⟨1, 3, extendPacket4 0x37e⟩,
      ⟨1, 4, extendPacket4 0x40d9⟩,
      ⟨1, 5, extendPacket4 0x7d⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2b, extendPacket4 0xd, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0xf, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x4803⟩,
      ⟨0, 2, extendPacket4 0x482c⟩,
      ⟨1, 2, extendPacket4 0x40a4⟩,
      ⟨1, 3, extendPacket4 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 143 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 143 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 143 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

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

end Levine.ChartWalshPrice.SignedPivot3_143
