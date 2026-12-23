import Levine.ChartWalshData.SignedPivot4_4807Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4807 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4807 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4807 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xa300e2], 7, ![
    ⟨extendPacket2 0x2100b1, extendPacket2 0x54111441⟩,
    ⟨extendPacket2 0x4400d4, extendPacket2 0x7c183c48⟩,
    ⟨extendPacket2 0xa800a8, extendPacket2 0x3e803e80⟩,
    ⟨extendPacket2 0x1000c0, extendPacket2 0x144424⟩,
    ⟨extendPacket2 0xc20082, extendPacket2 0x22422622⟩,
    ⟨extendPacket2 0x4000d0, extendPacket2 0x4604430⟩,
    ⟨extendPacket2 0xa000a0, extendPacket2 0x41004100⟩], [
    ⟨16, [
      ⟨extendPacket2 0xa800a8, extendPacket2 0x40004, extendPacket2 0x2a802a80⟩,
      ⟨extendPacket2 0x310014, extendPacket2 0x9000a, extendPacket2 0x50052828⟩,
      ⟨extendPacket2 0xfc00a5, extendPacket2 0xe000b, extendPacket2 0x408c002d⟩,
      ⟨extendPacket2 0xa7000d, extendPacket2 0x13000f, extendPacket2 0xa0a0285⟩,
      ⟨extendPacket2 0xf00a8, extendPacket2 0x170004, extendPacket2 0x30030000⟩], [
      ⟨0, 1, extendPacket2 0x799f0888⟩,
      ⟨0, 2, extendPacket2 0x531f0e95⟩,
      ⟨0, 3, extendPacket2 0x143d04e0⟩,
      ⟨0, 4, extendPacket2 0x143d0000⟩,
      ⟨1, 2, extendPacket2 0x8882a80⟩,
      ⟨1, 3, extendPacket2 0x1d20c3⟩,
      ⟨1, 4, extendPacket2 0x2a9d0000⟩,
      ⟨2, 3, extendPacket2 0x4b40e95⟩,
      ⟨2, 4, extendPacket2 0x62b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x210082, extendPacket2 0x10010, extendPacket2 0x44112222⟩,
      ⟨extendPacket2 0xac0042, extendPacket2 0x260018, extendPacket2 0x6606006⟩,
      ⟨extendPacket2 0x14001d, extendPacket2 0x2a0027, extendPacket2 0x60604209⟩,
      ⟨extendPacket2 0x820005, extendPacket2 0x30004b, extendPacket2 0x2222002d⟩,
      ⟨extendPacket2 0xa30082, extendPacket2 0x310010, extendPacket2 0x330000⟩], [
      ⟨0, 1, extendPacket2 0x45a00000⟩,
      ⟨0, 2, extendPacket2 0x636061d⟩,
      ⟨0, 3, extendPacket2 0x45a045bd⟩,
      ⟨0, 4, extendPacket2 0x29f0000⟩,
      ⟨0, 5, extendPacket2 0x45bd0049⟩,
      ⟨0, 6, extendPacket2 0x49⟩,
      ⟨1, 2, extendPacket2 0x2215061d⟩,
      ⟨1, 3, extendPacket2 0x24236dbf⟩,
      ⟨1, 5, extendPacket2 0x49⟩,
      ⟨1, 6, extendPacket2 0x49⟩,
      ⟨2, 3, extendPacket2 0x4b28⟩,
      ⟨2, 4, extendPacket2 0x2208061d⟩,
      ⟨2, 5, extendPacket2 0x62062b⟩,
      ⟨3, 4, extendPacket2 0x473f⟩,
      ⟨3, 5, extendPacket2 0x62458b⟩,
      ⟨3, 6, extendPacket2 0x36⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2a0019, extendPacket2 0x340005, extendPacket2 0x8a22a80⟩,
      ⟨extendPacket2 0xb0004, extendPacket2 0x350022, extendPacket2 0x4cb32828⟩,
      ⟨extendPacket2 0x8100ac, extendPacket2 0x410026, extendPacket2 0x111102a8⟩,
      ⟨extendPacket2 0x80019, extendPacket2 0x440005, extendPacket2 0x55000000⟩], [
      ⟨0, 1, extendPacket2 0x2802⟩,
      ⟨0, 2, extendPacket2 0x5b9704d6⟩,
      ⟨0, 3, extendPacket2 0x4e0⟩,
      ⟨0, 4, extendPacket2 0x473f02b4⟩,
      ⟨0, 5, extendPacket2 0x45bd0000⟩,
      ⟨0, 6, extendPacket2 0x45bd0000⟩,
      ⟨1, 2, extendPacket2 0x2ac9⟩,
      ⟨1, 3, extendPacket2 0x8c1⟩,
      ⟨1, 5, extendPacket2 0x2802⟩,
      ⟨2, 3, extendPacket2 0xc21⟩,
      ⟨2, 5, extendPacket2 0x282⟩,
      ⟨2, 6, extendPacket2 0x41090000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1f0009, extendPacket2 0x1f002d, extendPacket2 0x30482a80⟩,
      ⟨extendPacket2 0x4001c, extendPacket2 0x22004e, extendPacket2 0x304802a8⟩,
      ⟨extendPacket2 0x1f00a4, extendPacket2 0x1f0062, extendPacket2 0x2828⟩], [
      ⟨0, 1, extendPacket2 0x208a2802⟩,
      ⟨0, 2, extendPacket2 0x142004d6⟩,
      ⟨0, 3, extendPacket2 0x14200000⟩,
      ⟨0, 4, extendPacket2 0x142002b4⟩,
      ⟨0, 5, extendPacket2 0x144204e0⟩,
      ⟨1, 2, extendPacket2 0x22082ac9⟩,
      ⟨1, 3, extendPacket2 0x208a208a⟩,
      ⟨1, 4, extendPacket2 0x22080000⟩,
      ⟨1, 5, extendPacket2 0x208a0049⟩,
      ⟨1, 6, extendPacket2 0x2802⟩,
      ⟨2, 3, extendPacket2 0x62b0c21⟩,
      ⟨2, 5, extendPacket2 0x6490282⟩,
      ⟨2, 6, extendPacket2 0x282⟩,
      ⟨3, 4, extendPacket2 0x2e00000⟩,
      ⟨3, 5, extendPacket2 0x4a9⟩,
      ⟨4, 5, extendPacket2 0x6490000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807
