import Levine.ChartWalshData.SignedPivot3_514Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0xe0003], 6, ![
    ⟨extendPacket3 0x310043, extendPacket3 0x54015933⟩,
    ⟨extendPacket3 0x3a0024, extendPacket3 0x18b27938⟩,
    ⟨extendPacket3 0x6c0048, extendPacket3 0x6cb81580⟩,
    ⟨extendPacket3 0x100010, extendPacket3 0x140014⟩,
    ⟨extendPacket3 0x200020, extendPacket3 0x1400140⟩,
    ⟨extendPacket3 0x400040, extendPacket3 0x6a006a00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x21002b, extendPacket3 0x90015, extendPacket3 0x14144092⟩,
      ⟨extendPacket3 0x2a000f, extendPacket3 0xa0017, extendPacket3 0x10a4208a⟩,
      ⟨extendPacket3 0x1b002c, extendPacket3 0xb0026, extendPacket3 0x4830618⟩,
      ⟨extendPacket3 0xd0018, extendPacket3 0x2d002c, extendPacket3 0x2d6600⟩,
      ⟨extendPacket3 0x6002b, extendPacket3 0x2e0015, extendPacket3 0x1e0000⟩], [
      ⟨0, 1, extendPacket3 0x10a3001e⟩,
      ⟨0, 2, extendPacket3 0x101d0000⟩,
      ⟨0, 3, extendPacket3 0x49e0⟩,
      ⟨0, 4, extendPacket3 0x4214⟩,
      ⟨0, 5, extendPacket3 0x1003601c⟩,
      ⟨1, 2, extendPacket3 0x143e0480⟩,
      ⟨1, 3, extendPacket3 0x2221⟩,
      ⟨1, 4, extendPacket3 0x2208⟩,
      ⟨1, 5, extendPacket3 0x10372208⟩,
      ⟨2, 3, extendPacket3 0x549⟩,
      ⟨3, 5, extendPacket3 0xa09⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x110024, extendPacket3 0x110002, extendPacket3 0x14413030⟩,
      ⟨extendPacket3 0x1a000b, extendPacket3 0x120005, extendPacket3 0x10c20033⟩,
      ⟨extendPacket3 0x2b0003, extendPacket3 0x130021, extendPacket3 0x4b03003⟩,
      ⟨extendPacket3 0xc0024, extendPacket3 0x340002, extendPacket3 0x780000⟩,
      ⟨extendPacket3 0x70024, extendPacket3 0x370002, extendPacket3 0x4b0000⟩], [
      ⟨0, 1, extendPacket3 0x10a31ab4⟩,
      ⟨0, 2, extendPacket3 0x101d0037⟩,
      ⟨0, 5, extendPacket3 0x1003388b⟩,
      ⟨1, 2, extendPacket3 0x143e0000⟩,
      ⟨1, 5, extendPacket3 0x10372801⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1002f, extendPacket3 0x190007, extendPacket3 0x14412409⟩,
      ⟨extendPacket3 0xa0027, extendPacket3 0x1a0023, extendPacket3 0x11224209⟩,
      ⟨extendPacket3 0x1c0008, extendPacket3 0x3c0024, extendPacket3 0x5286600⟩,
      ⟨extendPacket3 0x17002f, extendPacket3 0x3f0007, extendPacket3 0x4b0000⟩], [
      ⟨0, 1, extendPacket3 0x100343c0⟩,
      ⟨0, 2, extendPacket3 0x4094d49⟩,
      ⟨0, 5, extendPacket3 0x40923c1⟩,
      ⟨1, 2, extendPacket3 0x2a0549⟩,
      ⟨1, 4, extendPacket3 0x1400000⟩,
      ⟨1, 5, extendPacket3 0x2a2208⟩,
      ⟨2, 4, extendPacket3 0x1400000⟩,
      ⟨2, 5, extendPacket3 0xf40⟩,
      ⟨4, 5, extendPacket3 0x1400000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xb001b, extendPacket3 0x3000d, extendPacket3 0x4834803⟩,
      ⟨extendPacket3 0x1d0004, extendPacket3 0x250012, extendPacket3 0x10897800⟩,
      ⟨extendPacket3 0x160013, extendPacket3 0x260029, extendPacket3 0x140a3003⟩], [
      ⟨0, 1, extendPacket3 0x10035280⟩,
      ⟨0, 2, extendPacket3 0x4094803⟩,
      ⟨0, 3, extendPacket3 0x58a0⟩,
      ⟨0, 4, extendPacket3 0x5894⟩,
      ⟨0, 5, extendPacket3 0x409388b⟩,
      ⟨1, 2, extendPacket3 0x8a0000⟩,
      ⟨1, 3, extendPacket3 0x2221⟩,
      ⟨1, 4, extendPacket3 0x2215⟩,
      ⟨1, 5, extendPacket3 0x8a2801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 514 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 514 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514
