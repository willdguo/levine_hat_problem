import Levine.ChartWalshData.SignedPivot4_2016Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2016 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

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

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x5e], 7, ![
    ⟨extendPacket1 0x51, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0x62, extendPacket1 0x6702⟩,
    ⟨extendPacket1 0xb4, extendPacket1 0x1208⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x24⟩,
    ⟨extendPacket1 0xf0, extendPacket1 0x6b30⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x6a40⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x1480⟩], [
    ⟨16, [
      ⟨extendPacket1 0x42, extendPacket1 0xa, extendPacket1 0x2424⟩,
      ⟨extendPacket1 0x92, extendPacket1 0x12, extendPacket1 0xc12⟩,
      ⟨extendPacket1 0x44, extendPacket1 0x14, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x1e, extendPacket1 0x1e⟩], [
      ⟨0, 1, extendPacket1 0x51c8⟩,
      ⟨0, 4, extendPacket1 0x45c2⟩,
      ⟨1, 2, extendPacket1 0x30db⟩,
      ⟨1, 3, extendPacket1 0x268b⟩,
      ⟨1, 4, extendPacket1 0x6865⟩,
      ⟨2, 3, extendPacket1 0x26e⟩,
      ⟨2, 4, extendPacket1 0x850⟩,
      ⟨3, 4, extendPacket1 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x13, extendPacket1 0xb, extendPacket1 0x2121⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x15, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x2c, extendPacket1 0x2828⟩], [
      ⟨0, 1, extendPacket1 0x6349⟩,
      ⟨0, 2, extendPacket1 0x6d9⟩,
      ⟨0, 3, extendPacket1 0x483⟩,
      ⟨0, 4, extendPacket1 0x4925⟩,
      ⟨1, 2, extendPacket1 0x24d1⟩,
      ⟨1, 3, extendPacket1 0x6d9⟩,
      ⟨1, 4, extendPacket1 0x4925⟩,
      ⟨1, 5, extendPacket1 0x2910⟩,
      ⟨2, 3, extendPacket1 0x25a⟩,
      ⟨2, 4, extendPacket1 0xb2c⟩,
      ⟨2, 5, extendPacket1 0xa0a⟩,
      ⟨3, 4, extendPacket1 0x942⟩,
      ⟨4, 5, extendPacket1 0xb2c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x26, extendPacket1 0x16, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x35, extendPacket1 0x1d, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x2f, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x119b⟩,
      ⟨0, 2, extendPacket1 0x25a⟩,
      ⟨0, 4, extendPacket1 0xdc1⟩,
      ⟨0, 5, extendPacket1 0x483⟩,
      ⟨1, 2, extendPacket1 0x1089⟩,
      ⟨1, 3, extendPacket1 0x112⟩,
      ⟨1, 4, extendPacket1 0x7cb⟩,
      ⟨1, 5, extendPacket1 0xf9b⟩,
      ⟨2, 3, extendPacket1 0x25a⟩,
      ⟨3, 4, extendPacket1 0x942⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x33, extendPacket1 0x3, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x27, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x51c8⟩,
      ⟨0, 2, extendPacket1 0x483⟩,
      ⟨0, 4, extendPacket1 0x45c2⟩,
      ⟨0, 5, extendPacket1 0x483⟩,
      ⟨1, 2, extendPacket1 0x1742⟩,
      ⟨1, 4, extendPacket1 0x4c80⟩,
      ⟨1, 5, extendPacket1 0xf9b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2016 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2016 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016
