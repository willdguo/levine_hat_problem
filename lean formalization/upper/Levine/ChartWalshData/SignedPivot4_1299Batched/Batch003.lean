import Levine.ChartWalshData.SignedPivot4_1299Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1299 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1299 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1299 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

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

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xe100e100e100e100e100e100e100f4, 0xf800f800f800f8009800f400140098], 6, ![
    ⟨extendPacket1 0xba00ba00ba00ba00b20016001600f1, extendPacket1 0x820082008200827f021e1a1e1a4a01⟩,
    ⟨extendPacket1 0x64006400640064006400c800c80092, extendPacket1 0x7e187e187e187e187e18608060807f52⟩,
    ⟨extendPacket1 0xd800d800d800d800d00074007400f0, extendPacket1 0x60846084608460841f047e1c7e1c1f54⟩,
    ⟨extendPacket1 0xf100f100f100f100f100f100950044, extendPacket1 0x4a014a014a014a014a014a0134197e48⟩,
    ⟨extendPacket1 0x600060006000600060006000600060, extendPacket1 0x6600660066006600660066006600660⟩,
    ⟨extendPacket1 0xc000c000c000c000c800c000c000c8, extendPacket1 0x1f001f001f001f0060801f001f006080⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6200620062006200b2001600160001, extendPacket1 0x50005000500050001000100010005, extendPacket1 0x60066006600660063300121212125005⟩,
      ⟨extendPacket1 0xbc00bc00bc00bc0062006200620027, extendPacket1 0x6000600060006000500050005000b, extendPacket1 0x18181818181818186006600660064803⟩,
      ⟨extendPacket1 0x6000600060006002700bc00bc0026, extendPacket1 0x7000700070007000b00060006000e, extendPacket1 0x1e001e001e001e0303120c120c1806⟩,
      ⟨extendPacket1 0x2f002f002f002f002100be00be0001, extendPacket1 0xb000b000b000b000c001300130005, extendPacket1 0x30033003300330035005601860180000⟩,
      ⟨extendPacket1 0x2b002b002b002b00b2001600160001, extendPacket1 0x190019001900190001000100010005, extendPacket1 0x48034803480348030000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x181918191819181901061239123950eb⟩,
      ⟨0, 2, extendPacket1 0x700f122f122e080f⟩,
      ⟨0, 3, extendPacket1 0x54ab0000000040e5⟩,
      ⟨0, 4, extendPacket1 0x860086008600860000001800180000⟩,
      ⟨1, 2, extendPacket1 0x3b243b243b243b240000600f600e606f⟩,
      ⟨1, 3, extendPacket1 0x18011801180118010601000000001060⟩,
      ⟨1, 4, extendPacket1 0x60016001600160010000600160010000⟩,
      ⟨2, 3, extendPacket1 0x6328632863286328418d0000000020e4⟩,
      ⟨2, 4, extendPacket1 0x208a208a208a208a0000000000000000⟩,
      ⟨3, 4, extendPacket1 0x9090909090909090000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1299 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1299 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299

namespace Levine.ChartWalshPrice.SignedPivot4_1299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1299 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1299
