import Levine.ChartWalshData.SignedPivot4_5659Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5659 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5659 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5659 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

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

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x46], 7, ![
    ⟨extendPacket1 0xb1, extendPacket1 0x4241⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x7822⟩,
    ⟨extendPacket1 0xa8, extendPacket1 0x6880⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1404⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x1410⟩,
    ⟨extendPacket1 0xf4, extendPacket1 0x6628⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket1 0x9, extendPacket1 0x1d, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x22, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x2e, extendPacket1 0x36, extendPacket1 0x4092⟩,
      ⟨extendPacket1 0x81, extendPacket1 0x51, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x55, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x63, extendPacket1 0x909⟩], [
      ⟨0, 1, extendPacket1 0x309⟩,
      ⟨0, 2, extendPacket1 0xbca⟩,
      ⟨0, 3, extendPacket1 0x43c3⟩,
      ⟨0, 4, extendPacket1 0x615⟩,
      ⟨0, 5, extendPacket1 0x408b⟩,
      ⟨0, 6, extendPacket1 0x46df⟩,
      ⟨1, 2, extendPacket1 0x408b⟩,
      ⟨1, 3, extendPacket1 0x5c29⟩,
      ⟨1, 4, extendPacket1 0x536⟩,
      ⟨1, 5, extendPacket1 0x1994⟩,
      ⟨1, 6, extendPacket1 0x1994⟩,
      ⟨2, 5, extendPacket1 0x882⟩,
      ⟨2, 6, extendPacket1 0x882⟩,
      ⟨3, 5, extendPacket1 0x1420⟩,
      ⟨3, 6, extendPacket1 0x140a⟩,
      ⟨4, 5, extendPacket1 0x536⟩,
      ⟨4, 6, extendPacket1 0x51c⟩,
      ⟨5, 6, extendPacket1 0x309⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x21, extendPacket1 0x11, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x27, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x2b, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x91, extendPacket1 0x49, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x5c, extendPacket1 0x1980⟩], [
      ⟨0, 2, extendPacket1 0xb8b⟩,
      ⟨0, 3, extendPacket1 0x54c0⟩,
      ⟨0, 4, extendPacket1 0x43c3⟩,
      ⟨0, 6, extendPacket1 0x55d⟩,
      ⟨1, 2, extendPacket1 0x882⟩,
      ⟨1, 3, extendPacket1 0x4823⟩,
      ⟨1, 4, extendPacket1 0x5481⟩,
      ⟨1, 5, extendPacket1 0x5294⟩,
      ⟨1, 6, extendPacket1 0x5294⟩,
      ⟨2, 3, extendPacket1 0x1c88⟩,
      ⟨2, 4, extendPacket1 0x882⟩,
      ⟨2, 5, extendPacket1 0x882⟩,
      ⟨2, 6, extendPacket1 0xb8b⟩,
      ⟨3, 4, extendPacket1 0x140a⟩,
      ⟨3, 5, extendPacket1 0x1420⟩,
      ⟨4, 6, extendPacket1 0x309⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x5, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0x28, extendPacket1 0xc, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x41, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x44, extendPacket1 0x1980⟩], [
      ⟨0, 1, extendPacket1 0x319c⟩,
      ⟨0, 2, extendPacket1 0x43c3⟩,
      ⟨0, 3, extendPacket1 0x140a⟩,
      ⟨0, 6, extendPacket1 0x55d⟩,
      ⟨1, 3, extendPacket1 0x7c89⟩,
      ⟨1, 5, extendPacket1 0x615⟩,
      ⟨1, 6, extendPacket1 0x5294⟩,
      ⟨2, 6, extendPacket1 0xb8b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659
