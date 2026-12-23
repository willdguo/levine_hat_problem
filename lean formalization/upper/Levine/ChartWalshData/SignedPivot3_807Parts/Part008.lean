import Levine.ChartWalshData.SignedPivot3_807Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_807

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
    ⟨extendPacket4 0x62, extendPacket4 0x7162⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x6b80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7b68⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket4 0x51, extendPacket4 0x1, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x33, extendPacket4 0x3, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x4, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x6, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x18, extendPacket4 0x1860⟩], [
      ⟨0, 1, extendPacket4 0x350b⟩,
      ⟨0, 2, extendPacket4 0x4100⟩,
      ⟨0, 3, extendPacket4 0x1c0⟩,
      ⟨0, 4, extendPacket4 0x1c0⟩,
      ⟨1, 2, extendPacket4 0x29a3⟩,
      ⟨1, 3, extendPacket4 0x1420⟩,
      ⟨1, 4, extendPacket4 0x1420⟩,
      ⟨2, 3, extendPacket4 0x903⟩,
      ⟨2, 4, extendPacket4 0x903⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x5, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x23, extendPacket4 0xb, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x15, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x21, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x22, extendPacket4 0x4422⟩], [
      ⟨0, 1, extendPacket4 0x75cb⟩,
      ⟨0, 2, extendPacket4 0x604a⟩,
      ⟨0, 3, extendPacket4 0x4b⟩,
      ⟨0, 4, extendPacket4 0x4161⟩,
      ⟨0, 5, extendPacket4 0x5481⟩,
      ⟨1, 2, extendPacket4 0x2101⟩,
      ⟨1, 3, extendPacket4 0x34cb⟩,
      ⟨1, 4, extendPacket4 0x61⟩,
      ⟨1, 5, extendPacket4 0x146b⟩,
      ⟨2, 4, extendPacket4 0x1a1⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2b, extendPacket4 0x2f, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x25, extendPacket4 0x31, extendPacket4 0xc21⟩], [
      ⟨0, 1, extendPacket4 0x1a1⟩,
      ⟨0, 2, extendPacket4 0x4b⟩,
      ⟨0, 3, extendPacket4 0x18b⟩,
      ⟨0, 4, extendPacket4 0x1a1⟩,
      ⟨1, 2, extendPacket4 0x1d68⟩,
      ⟨1, 3, extendPacket4 0x1420⟩,
      ⟨1, 4, extendPacket4 0x1420⟩,
      ⟨1, 5, extendPacket4 0x1420⟩,
      ⟨2, 3, extendPacket4 0x903⟩,
      ⟨2, 4, extendPacket4 0x903⟩,
      ⟨2, 5, extendPacket4 0x140a⟩,
      ⟨3, 5, extendPacket4 0x140a⟩,
      ⟨4, 5, extendPacket4 0x1420⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x7, extendPacket4 0x13, extendPacket4 0x348⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x29, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x2c, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x3d, extendPacket4 0x1d, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x32, extendPacket4 0x2a, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x3480⟩,
      ⟨0, 2, extendPacket4 0x2249⟩,
      ⟨0, 4, extendPacket4 0x61⟩,
      ⟨0, 5, extendPacket4 0x1441⟩,
      ⟨1, 2, extendPacket4 0x16e3⟩,
      ⟨1, 3, extendPacket4 0x61⟩,
      ⟨1, 4, extendPacket4 0x2a⟩,
      ⟨1, 5, extendPacket4 0x2a⟩,
      ⟨2, 3, extendPacket4 0x303⟩,
      ⟨2, 4, extendPacket4 0x288⟩,
      ⟨2, 5, extendPacket4 0x1682⟩,
      ⟨3, 4, extendPacket4 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x9, extendPacket4 0xd, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x3c, extendPacket4 0x34, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x3a, extendPacket4 0xe, extendPacket4 0x1860⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x10, extendPacket4 0x2828⟩], [
      ⟨0, 2, extendPacket4 0x2a8a⟩,
      ⟨0, 5, extendPacket4 0x1c0⟩,
      ⟨1, 2, extendPacket4 0x2828⟩,
      ⟨1, 3, extendPacket4 0x34e1⟩,
      ⟨1, 4, extendPacket4 0x34e1⟩,
      ⟨2, 3, extendPacket4 0x288⟩,
      ⟨2, 4, extendPacket4 0x888⟩,
      ⟨2, 5, extendPacket4 0xb8b⟩,
      ⟨4, 5, extendPacket4 0x140a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 807 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 807 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 807 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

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

end Levine.ChartWalshPrice.SignedPivot3_807
