import Levine.ChartWalshData.SignedPivot3_888Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x26], 6, ![
    ⟨extendPacket4 0x51, extendPacket4 0x4141⟩,
    ⟨extendPacket4 0x72, extendPacket4 0x7132⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x6b80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x24, extendPacket4 0x7b38⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket4 0x9, extendPacket4 0xd, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x29, extendPacket4 0x505⟩], [
      ⟨0, 1, extendPacket4 0x3480⟩,
      ⟨0, 2, extendPacket4 0x2389⟩,
      ⟨0, 5, extendPacket4 0x1581⟩,
      ⟨1, 2, extendPacket4 0x1414⟩,
      ⟨1, 3, extendPacket4 0x1581⟩,
      ⟨1, 5, extendPacket4 0x195⟩,
      ⟨2, 3, extendPacket4 0x296⟩,
      ⟨2, 5, extendPacket4 0x1682⟩,
      ⟨3, 5, extendPacket4 0x1414⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x2c, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x3a, extendPacket4 0x606⟩], [
      ⟨1, 2, extendPacket4 0x1682⟩,
      ⟨1, 4, extendPacket4 0x1581⟩,
      ⟨1, 5, extendPacket4 0x140a⟩,
      ⟨2, 3, extendPacket4 0x1e⟩,
      ⟨2, 4, extendPacket4 0x296⟩,
      ⟨2, 5, extendPacket4 0x1581⟩,
      ⟨3, 5, extendPacket4 0x1e⟩,
      ⟨4, 5, extendPacket4 0x1414⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x51, extendPacket4 0x1, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x4, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x41, extendPacket4 0x9, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x56, extendPacket4 0x12, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x13, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x7c, extendPacket4 0x1c, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0x72, extendPacket4 0x2, extendPacket4 0x2112⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x3, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x10, extendPacket4 0x1818⟩], [
      ⟨0, 1, extendPacket4 0x20a0⟩,
      ⟨0, 2, extendPacket4 0x6302⟩,
      ⟨0, 3, extendPacket4 0x5f⟩,
      ⟨0, 4, extendPacket4 0x195⟩,
      ⟨1, 2, extendPacket4 0x3f21⟩,
      ⟨1, 3, extendPacket4 0x1581⟩,
      ⟨1, 4, extendPacket4 0x329⟩,
      ⟨2, 3, extendPacket4 0x195⟩,
      ⟨2, 4, extendPacket4 0x195⟩,
      ⟨3, 4, extendPacket4 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x19, extendPacket4 0x5, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x16, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x7b, extendPacket4 0xf, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x1d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x1ca⟩,
      ⟨0, 2, extendPacket4 0x208a⟩,
      ⟨0, 3, extendPacket4 0x41⟩,
      ⟨0, 4, extendPacket4 0x18b⟩,
      ⟨1, 2, extendPacket4 0x195⟩,
      ⟨1, 3, extendPacket4 0x1e⟩,
      ⟨1, 4, extendPacket4 0x20be⟩,
      ⟨2, 4, extendPacket4 0x195⟩,
      ⟨3, 4, extendPacket4 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x46, extendPacket4 0x1a, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0xe, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x75, extendPacket4 0x11, extendPacket4 0x1818⟩], [
      ⟨0, 1, extendPacket4 0x3480⟩,
      ⟨0, 2, extendPacket4 0x2802⟩,
      ⟨0, 4, extendPacket4 0x1e⟩,
      ⟨1, 2, extendPacket4 0x1d17⟩,
      ⟨1, 3, extendPacket4 0x1581⟩,
      ⟨1, 4, extendPacket4 0x159f⟩,
      ⟨2, 3, extendPacket4 0x91d⟩,
      ⟨2, 4, extendPacket4 0x903⟩,
      ⟨3, 4, extendPacket4 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x4f, extendPacket4 0x17, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x27, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x7d, extendPacket4 0x35, extendPacket4 0x78⟩], [
      ⟨0, 1, extendPacket4 0x1d4⟩,
      ⟨0, 4, extendPacket4 0x195⟩,
      ⟨0, 5, extendPacket4 0x41⟩,
      ⟨1, 4, extendPacket4 0x1bf⟩,
      ⟨1, 5, extendPacket4 0x1e⟩,
      ⟨4, 5, extendPacket4 0x1e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 888 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 888 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 888 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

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

end Levine.ChartWalshPrice.SignedPivot3_888
