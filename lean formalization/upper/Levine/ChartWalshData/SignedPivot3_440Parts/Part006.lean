import Levine.ChartWalshData.SignedPivot3_440Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 440 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 440 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 440 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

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

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x11001100770021, 0x7a007a006b003a], 5, ![
    ⟨extendPacket1 0x4c004c00190044, extendPacket1 0x19801982ac17e18⟩,
    ⟨extendPacket1 0x420042007a0052, extendPacket1 0x600660061ed26012⟩,
    ⟨extendPacket1 0x31003100380018, extendPacket1 0x540154017ed47f94⟩,
    ⟨extendPacket1 0x280028004c0031, extendPacket1 0x7ec07ec001985401⟩,
    ⟨extendPacket1 0x60006000600040, extendPacket1 0x720072007200660⟩], [
    ⟨16, [
      ⟨extendPacket1 0x4c004c0019000e, extendPacket1 0x1000100010007, extendPacket1 0x19801982a80408c⟩,
      ⟨extendPacket1 0x4200420021002d, extendPacket1 0x200020005001d, extendPacket1 0x600660065005408c⟩,
      ⟨extendPacket1 0xe000e0042000e, extendPacket1 0x3000300060007, extendPacket1 0x2094209460060000⟩,
      ⟨extendPacket1 0x2800280017000e, extendPacket1 0x80008000f0007, extendPacket1 0x5280528003030000⟩,
      ⟨extendPacket1 0x170017001a000e, extendPacket1 0xf000f00120007, extendPacket1 0x303030319800000⟩,
      ⟨extendPacket1 0x1d001d0019000e, extendPacket1 0x15001500010007, extendPacket1 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket1 0x613761373a23042d⟩,
      ⟨0, 2, extendPacket1 0x512a512a62260000⟩,
      ⟨0, 3, extendPacket1 0x380038001a7001e⟩,
      ⟨0, 4, extendPacket1 0xc800c80888400f⟩,
      ⟨1, 2, extendPacket1 0x24232423501c0084⟩,
      ⟨1, 3, extendPacket1 0x468a468a00d6443c⟩,
      ⟨1, 4, extendPacket1 0x10180000⟩,
      ⟨2, 3, extendPacket1 0x32ab32ab01710084⟩,
      ⟨2, 4, extendPacket1 0x1041104100000084⟩,
      ⟨3, 4, extendPacket1 0x3110000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x260026004c0075, extendPacket1 0xb000b00080009, extendPacket1 0x1414141401982211⟩,
      ⟨extendPacket1 0x220022002f0027, extendPacket1 0x120012000b000b, extendPacket1 0x6006600610894209⟩,
      ⟨extendPacket1 0x13001300030004, extendPacket1 0x16001600130011, extendPacket1 0x3003300303036018⟩,
      ⟨extendPacket1 0x7d007d007a0075, extendPacket1 0x5000500020009, extendPacket1 0x4411441112120000⟩], [
      ⟨0, 1, extendPacket1 0x409540951006022c⟩,
      ⟨0, 2, extendPacket1 0x1171117100000000⟩,
      ⟨0, 3, extendPacket1 0x130013002ef200e⟩,
      ⟨0, 4, extendPacket1 0x30f601f⟩,
      ⟨1, 2, extendPacket1 0x2423242300000000⟩,
      ⟨1, 3, extendPacket1 0x408d408d11f84011⟩,
      ⟨1, 4, extendPacket1 0x40454045001e0000⟩,
      ⟨2, 3, extendPacket1 0x5002500200000000⟩,
      ⟨2, 4, extendPacket1 0x549054900000000⟩,
      ⟨3, 4, extendPacket1 0x1508150803110000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x190019000e007b, extendPacket1 0xc000c000e000e, extendPacket1 0xa410a41410a4b00⟩,
      ⟨extendPacket1 0x2c002c00220018, extendPacket1 0x11001100160004, extendPacket1 0x618061822224b00⟩,
      ⟨extendPacket1 0x400040014007b, extendPacket1 0x190019001c000e, extendPacket1 0x78007828280000⟩,
      ⟨extendPacket1 0x7900790074007b, extendPacket1 0x1c001c000c000e, extendPacket1 0xc210c214b000000⟩], [
      ⟨0, 1, extendPacket1 0x2a80c21⟩,
      ⟨0, 3, extendPacket1 0x479047921a20a20⟩,
      ⟨0, 4, extendPacket1 0x26002600b080000⟩,
      ⟨1, 2, extendPacket1 0x60010328⟩,
      ⟨1, 3, extendPacket1 0x8f443c⟩,
      ⟨1, 4, extendPacket1 0x1360000⟩,
      ⟨2, 3, extendPacket1 0x26002600000011a⟩,
      ⟨2, 4, extendPacket1 0x461046100000000⟩,
      ⟨3, 4, extendPacket1 0xe410e4102390000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440
