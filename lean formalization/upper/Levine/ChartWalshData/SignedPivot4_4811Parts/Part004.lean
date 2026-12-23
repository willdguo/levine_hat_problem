import Levine.ChartWalshData.SignedPivot4_4811Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4811 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4811 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4811 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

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

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x32], 7, ![
    ⟨extendPacket1 0xf1, extendPacket1 0x805⟩,
    ⟨extendPacket1 0xb4, extendPacket1 0x2148⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x2380⟩,
    ⟨extendPacket1 0x62, extendPacket1 0x6342⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x150⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x5860⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x5c00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x9, extendPacket1 0x15, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x4c, extendPacket1 0x16, extendPacket1 0x198⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x1b, extendPacket1 0x909⟩], [
      ⟨0, 1, extendPacket1 0xc5b⟩,
      ⟨0, 2, extendPacket1 0xdbb⟩,
      ⟨0, 3, extendPacket1 0xc21⟩,
      ⟨0, 4, extendPacket1 0x7a⟩,
      ⟨1, 2, extendPacket1 0x2f8⟩,
      ⟨1, 3, extendPacket1 0x318⟩,
      ⟨1, 4, extendPacket1 0x2110⟩,
      ⟨2, 4, extendPacket1 0x216a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0xe, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x27, extendPacket1 0x40a1⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x29, extendPacket1 0x2121⟩], [
      ⟨0, 1, extendPacket1 0x2cd1⟩,
      ⟨0, 2, extendPacket1 0xdbb⟩,
      ⟨0, 3, extendPacket1 0x4879⟩,
      ⟨1, 2, extendPacket1 0x2272⟩,
      ⟨1, 3, extendPacket1 0x4740⟩,
      ⟨1, 5, extendPacket1 0x68f3⟩,
      ⟨2, 3, extendPacket1 0x1e0⟩,
      ⟨2, 5, extendPacket1 0xdbb⟩,
      ⟨3, 5, extendPacket1 0x4879⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x9a, extendPacket1 0x1c, extendPacket1 0x4092⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x2c, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x32, extendPacket1 0x4830⟩], [
      ⟨1, 4, extendPacket1 0x20f0⟩,
      ⟨1, 5, extendPacket1 0x49e3⟩,
      ⟨2, 3, extendPacket1 0x4458⟩,
      ⟨2, 4, extendPacket1 0x20f0⟩,
      ⟨2, 5, extendPacket1 0xdbb⟩,
      ⟨3, 4, extendPacket1 0x7a⟩,
      ⟨3, 5, extendPacket1 0x49e3⟩,
      ⟨4, 5, extendPacket1 0xdbb⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811
