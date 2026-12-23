import Levine.ChartWalshData.SignedPivot3_143Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket7 0x71, extendPacket7 0x4221⟩,
    ⟨extendPacket7 0x12, extendPacket7 0x6662⟩,
    ⟨extendPacket7 0x24, extendPacket7 0x7808⟩,
    ⟨extendPacket7 0x48, extendPacket7 0x6880⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x70⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket7 0x63, extendPacket7 0x3, extendPacket7 0x2442⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x12, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x1d, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x601⟩,
      ⟨0, 2, extendPacket7 0x2b32⟩,
      ⟨0, 3, extendPacket7 0x4b00⟩,
      ⟨1, 2, extendPacket7 0x40ea⟩,
      ⟨1, 3, extendPacket7 0x52⟩,
      ⟨1, 4, extendPacket7 0x25da⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x4, extendPacket7 0x24, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x26, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x29, extendPacket7 0x2211⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x2b, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x23db⟩,
      ⟨0, 2, extendPacket7 0x330⟩,
      ⟨0, 3, extendPacket7 0x330⟩,
      ⟨0, 5, extendPacket7 0x362⟩,
      ⟨1, 2, extendPacket7 0x208a⟩,
      ⟨1, 3, extendPacket7 0x2802⟩,
      ⟨1, 5, extendPacket7 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x14, extendPacket7 0x34, extendPacket7 0x78⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x36, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x39, extendPacket7 0xa41⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x3b, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x23db⟩,
      ⟨0, 2, extendPacket7 0x2b32⟩,
      ⟨0, 3, extendPacket7 0x330⟩,
      ⟨0, 5, extendPacket7 0x330⟩,
      ⟨1, 2, extendPacket7 0x20eb⟩,
      ⟨1, 3, extendPacket7 0x2863⟩,
      ⟨1, 5, extendPacket7 0x330⟩,
      ⟨2, 3, extendPacket7 0x2802⟩,
      ⟨2, 5, extendPacket7 0x33⟩,
      ⟨3, 5, extendPacket7 0x33⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x12, extendPacket7 0x2, extendPacket7 0x4242⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0xd, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x23db⟩,
      ⟨0, 2, extendPacket7 0x2b32⟩,
      ⟨0, 3, extendPacket7 0x4b00⟩,
      ⟨1, 2, extendPacket7 0x40ea⟩,
      ⟨1, 3, extendPacket7 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1a, extendPacket7 0x4a, extendPacket7 0x942⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x55, extendPacket7 0x909⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x57, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x23db⟩,
      ⟨0, 2, extendPacket7 0x2b32⟩,
      ⟨0, 3, extendPacket7 0x330⟩,
      ⟨0, 4, extendPacket7 0x330⟩,
      ⟨0, 6, extendPacket7 0x330⟩,
      ⟨1, 2, extendPacket7 0x20eb⟩,
      ⟨1, 3, extendPacket7 0x2863⟩,
      ⟨1, 4, extendPacket7 0x20eb⟩,
      ⟨1, 6, extendPacket7 0x330⟩,
      ⟨2, 3, extendPacket7 0x2802⟩,
      ⟨2, 4, extendPacket7 0x2802⟩,
      ⟨2, 6, extendPacket7 0x303⟩,
      ⟨3, 6, extendPacket7 0x303⟩,
      ⟨4, 6, extendPacket7 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1e, extendPacket7 0x6e, extendPacket7 0x2112⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x71, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x73, extendPacket7 0x3003⟩], [
      ⟨0, 1, extendPacket7 0x43bb⟩,
      ⟨0, 2, extendPacket7 0x6302⟩,
      ⟨0, 3, extendPacket7 0x330⟩,
      ⟨0, 4, extendPacket7 0x330⟩,
      ⟨0, 5, extendPacket7 0x330⟩,
      ⟨0, 6, extendPacket7 0x330⟩,
      ⟨1, 2, extendPacket7 0x79b2⟩,
      ⟨1, 3, extendPacket7 0x2802⟩,
      ⟨1, 4, extendPacket7 0x208a⟩,
      ⟨1, 5, extendPacket7 0x330⟩,
      ⟨1, 6, extendPacket7 0x330⟩,
      ⟨2, 5, extendPacket7 0x33⟩,
      ⟨2, 6, extendPacket7 0x303⟩,
      ⟨3, 5, extendPacket7 0x33⟩,
      ⟨3, 6, extendPacket7 0x303⟩,
      ⟨4, 5, extendPacket7 0x33⟩,
      ⟨4, 6, extendPacket7 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x15, extendPacket7 0x45, extendPacket7 0x909⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x47, extendPacket7 0x909⟩], [
      ⟨0, 1, extendPacket7 0x601⟩,
      ⟨0, 6, extendPacket7 0x632⟩,
      ⟨1, 2, extendPacket7 0x888⟩,
      ⟨1, 6, extendPacket7 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x24, extendPacket7 0x4, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x48, extendPacket7 0x7800⟩], [
      ⟨0, 2, extendPacket7 0x4b00⟩,
      ⟨0, 3, extendPacket7 0x4b00⟩,
      ⟨0, 6, extendPacket7 0x40b8⟩,
      ⟨1, 6, extendPacket7 0x20b9⟩,
      ⟨2, 3, extendPacket7 0x2802⟩,
      ⟨2, 6, extendPacket7 0x1a83⟩,
      ⟨3, 6, extendPacket7 0x120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2c, extendPacket7 0x4c, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x58, extendPacket7 0x780⟩], [
      ⟨0, 3, extendPacket7 0x330⟩,
      ⟨1, 2, extendPacket7 0x2d00⟩,
      ⟨1, 3, extendPacket7 0x2831⟩,
      ⟨1, 4, extendPacket7 0x2588⟩,
      ⟨2, 3, extendPacket7 0x3182⟩,
      ⟨2, 4, extendPacket7 0x2802⟩,
      ⟨2, 6, extendPacket7 0x303⟩,
      ⟨3, 4, extendPacket7 0x888⟩,
      ⟨3, 6, extendPacket7 0x120b⟩,
      ⟨4, 6, extendPacket7 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x11, extendPacket7 0x61, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0x3, extendPacket7 0x63, extendPacket7 0x1111⟩], [
      ⟨0, 1, extendPacket7 0x6661⟩,
      ⟨0, 2, extendPacket7 0x6032⟩,
      ⟨0, 5, extendPacket7 0x362⟩,
      ⟨0, 6, extendPacket7 0x632⟩,
      ⟨1, 2, extendPacket7 0x51b0⟩,
      ⟨1, 5, extendPacket7 0x330⟩,
      ⟨1, 6, extendPacket7 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xa, extendPacket7 0x5a, extendPacket7 0x1e0⟩,
      ⟨extendPacket7 0xc, extendPacket7 0x6c, extendPacket7 0x1e0⟩], [
      ⟨0, 1, extendPacket7 0x6600⟩,
      ⟨0, 2, extendPacket7 0x6302⟩,
      ⟨0, 3, extendPacket7 0x330⟩,
      ⟨0, 4, extendPacket7 0x330⟩,
      ⟨0, 6, extendPacket7 0x632⟩,
      ⟨1, 2, extendPacket7 0x6060⟩,
      ⟨1, 3, extendPacket7 0x20b9⟩,
      ⟨1, 4, extendPacket7 0x20d8⟩,
      ⟨1, 5, extendPacket7 0x23e8⟩,
      ⟨1, 6, extendPacket7 0x330⟩,
      ⟨2, 3, extendPacket7 0x3182⟩,
      ⟨2, 4, extendPacket7 0x2802⟩,
      ⟨2, 5, extendPacket7 0x2802⟩,
      ⟨2, 6, extendPacket7 0x303⟩,
      ⟨3, 4, extendPacket7 0x888⟩,
      ⟨3, 5, extendPacket7 0x888⟩,
      ⟨3, 6, extendPacket7 0x120b⟩,
      ⟨4, 6, extendPacket7 0x303⟩,
      ⟨5, 6, extendPacket7 0x303⟩]⟩]⟩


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
theorem packet7_ok : packet7.valid 3 143 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 143 ledger0.rates packet7 = true)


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
def block7 : Section.Block 3 143 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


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
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143
