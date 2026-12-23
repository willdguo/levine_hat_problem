import Levine.ChartWalshData.SignedPivot4_2032Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2032 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2032


namespace Levine.ChartWalshPrice.SignedPivot4_2032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2032


namespace Levine.ChartWalshPrice.SignedPivot4_2032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x52], 7, ![
    ⟨extendPacket1 0x71, extendPacket1 0x5421⟩,
    ⟨extendPacket1 0x54, extendPacket1 0x7928⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x6980⟩,
    ⟨extendPacket1 0xc2, extendPacket1 0x7122⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x24⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x150⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1600⟩], [
    ⟨16, [
      ⟨extendPacket1 0x4a, extendPacket1 0xc, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0x2c, extendPacket1 0x1122⟩,
      ⟨extendPacket1 0x3f, extendPacket1 0x2f, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x31, extendPacket1 0x550⟩,
      ⟨extendPacket1 0x24, extendPacket1 0x32, extendPacket1 0x1818⟩], [
      ⟨0, 1, extendPacket1 0x140a⟩,
      ⟨0, 2, extendPacket1 0x1590⟩,
      ⟨0, 3, extendPacket1 0x1590⟩,
      ⟨0, 4, extendPacket1 0x140a⟩,
      ⟨0, 5, extendPacket1 0x19a⟩,
      ⟨1, 2, extendPacket1 0x888⟩,
      ⟨1, 3, extendPacket1 0x888⟩,
      ⟨1, 4, extendPacket1 0x888⟩,
      ⟨1, 5, extendPacket1 0x8f7⟩,
      ⟨2, 5, extendPacket1 0x1ca⟩,
      ⟨3, 5, extendPacket1 0x1ca⟩,
      ⟨4, 5, extendPacket1 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0xe, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x51, extendPacket1 0x11, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x13, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x6a, extendPacket1 0x1c, extendPacket1 0x1806⟩], [
      ⟨0, 1, extendPacket1 0x93d⟩,
      ⟨0, 2, extendPacket1 0x1224⟩,
      ⟨0, 3, extendPacket1 0x5280⟩,
      ⟨0, 4, extendPacket1 0x40a4⟩,
      ⟨1, 2, extendPacket1 0x482c⟩,
      ⟨1, 3, extendPacket1 0x2f⟩,
      ⟨1, 4, extendPacket1 0x19a⟩,
      ⟨2, 3, extendPacket1 0x93d⟩,
      ⟨2, 4, extendPacket1 0x2f⟩,
      ⟨3, 4, extendPacket1 0x2f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1b, extendPacket1 0x1d, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x3e, extendPacket1 0x1e, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x21, extendPacket1 0x1111⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x22, extendPacket1 0x1818⟩], [
      ⟨0, 1, extendPacket1 0x1b36⟩,
      ⟨0, 2, extendPacket1 0x4111⟩,
      ⟨0, 3, extendPacket1 0x2f⟩,
      ⟨0, 4, extendPacket1 0x120b⟩,
      ⟨0, 5, extendPacket1 0x1b5⟩,
      ⟨1, 2, extendPacket1 0x482c⟩,
      ⟨1, 3, extendPacket1 0x2f⟩,
      ⟨1, 4, extendPacket1 0x1b19⟩,
      ⟨1, 5, extendPacket1 0x93d⟩,
      ⟨2, 3, extendPacket1 0x93d⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x25, extendPacket1 0x3, extendPacket1 0x2d00⟩,
      ⟨extendPacket1 0x88, extendPacket1 0x4, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x3b, extendPacket1 0xd, extendPacket1 0x4c80⟩], [
      ⟨0, 1, extendPacket1 0x6600⟩,
      ⟨0, 2, extendPacket1 0x468a⟩,
      ⟨0, 3, extendPacket1 0x4710⟩,
      ⟨1, 2, extendPacket1 0x6913⟩,
      ⟨2, 3, extendPacket1 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2032


namespace Levine.ChartWalshPrice.SignedPivot4_2032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2032 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2032 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2032
