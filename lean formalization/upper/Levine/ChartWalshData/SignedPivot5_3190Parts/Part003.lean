import Levine.ChartWalshData.SignedPivot5_3190Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3190 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3190 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3190 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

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

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0x19b019b013b00970135009501930133], 8, ![
    ⟨extendPacket1 0x13901390131013101a2006201d10131, extendPacket1 0x5a815a81250125011202670220412501⟩,
    ⟨extendPacket1 0x7c007c007401a20131013100940074, extendPacket1 0x688068879081202250125017c487908⟩,
    ⟨extendPacket1 0x6a006a006200080008000801c80008, extendPacket1 0x1882188267027f807f807f800a807f80⟩,
    ⟨extendPacket1 0xc800c800c0010000c0010000820062, extendPacket1 0x7a847a84050470040504700462426702⟩,
    ⟨extendPacket1 0x1100110011000740110007400200110, extendPacket1 0x70107010701079087010790800447010⟩,
    ⟨extendPacket1 0x1800180004000400040004001800040, extendPacket1 0x74207420012001200120012074200120⟩,
    ⟨extendPacket1 0xe800e8012000d001b400d0011000c0, extendPacket1 0x7ac07ac0704005100c08051070100504⟩,
    ⟨extendPacket1 0x1c001c001c801200120012001c00120, extendPacket1 0x750075000a8070407040704075007040⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1d801d80016009b009b001600820021, extendPacket1 0x180018000600070007001100080011, extendPacket1 0xa140a140a0a480348030a0a42424411⟩,
      ⟨extendPacket1 0x1a401a4003701de00e1001e009b0029, extendPacket1 0x1a001a00170016001a0015000d0015, extendPacket1 0xc0c0c0c0303140a5005208a48030891⟩,
      ⟨extendPacket1 0x1b201b20034004d0048004501e80037, extendPacket1 0x1c001c0022001d0024001a0014001b, extendPacket1 0x12121212282810891e00280508c44803⟩,
      ⟨extendPacket1 0xd000d01b100480032004d0039004b, extendPacket1 0x2b002b002900240039001e0015001d, extendPacket1 0x1089108921214c800606028502850483⟩,
      ⟨extendPacket1 0x1b001b0016009b009b001600820021, extendPacket1 0x2d002d000600070007001100080011, extendPacket1 0x4830483000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0xcf00cf6001352b145f217449b23003⟩,
      ⟨0, 2, extendPacket1 0xcf00cf43f740cc4b7f028202820528⟩,
      ⟨0, 3, extendPacket1 0x205b01b911770339004f0528⟩,
      ⟨0, 4, extendPacket1 0x12f0c1902820bb1004f31ac⟩,
      ⟨0, 5, extendPacket1 0x149014902573000010d2000000000000⟩,
      ⟨1, 2, extendPacket1 0x7650765088848440c050bb141751850⟩,
      ⟨1, 3, extendPacket1 0x847084700003281048d000000004852⟩,
      ⟨1, 4, extendPacket1 0x52805280000033b048d000000003003⟩,
      ⟨1, 5, extendPacket1 0x145f145f29fc00000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x282425229fc0a0a01af⟩,
      ⟨2, 4, extendPacket1 0x1177117702820282500203390a0a1177⟩,
      ⟨2, 5, extendPacket1 0xcf00cf00004cd50c05000000000000⟩,
      ⟨3, 4, extendPacket1 0x1b90000000000000000⟩,
      ⟨3, 5, extendPacket1 0x5280000048d000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x16001600a200080008000800190008, extendPacket1 0x60006000c00040004000400050004, extendPacket1 0x1e001e0060060780330007802a802a80⟩,
      ⟨extendPacket1 0x290029004300310021003100160016, extendPacket1 0x110011001500090012000a000a000a, extendPacket1 0x2a802a8030030505111105051e000a0a⟩,
      ⟨extendPacket1 0x43004300e1003900290039000f001e, extendPacket1 0x1500150019000d0016000e000f000e, extendPacket1 0x3003300350050285221102853480208a⟩,
      ⟨extendPacket1 0x3f003f00a200080008000800190008, extendPacket1 0x170017000c00040004000400050004, extendPacket1 0x4830483000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x13f513f56406124c0000245c35642174⟩,
      ⟨0, 2, extendPacket1 0x8880888012f25e50000245c0a0a0000⟩,
      ⟨0, 3, extendPacket1 0x12f34920000061121742174⟩,
      ⟨0, 4, extendPacket1 0x3ac63ac6000000000000000000000000⟩,
      ⟨0, 5, extendPacket1 0x245c245c000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x847084754050000032713f51cd70888⟩,
      ⟨1, 3, extendPacket1 0x30030000000031b80a450ba5⟩,
      ⟨1, 4, extendPacket1 0x5e705e76001000031a6000000000000⟩,
      ⟨2, 3, extendPacket1 0x23392339012f23f6000020cf02cd0282⟩,
      ⟨2, 4, extendPacket1 0x12f00001250000000000000⟩,
      ⟨3, 4, extendPacket1 0x12f00000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190
