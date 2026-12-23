import Levine.ChartWalshData.SignedPivot4_3368Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3368 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3368 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3368 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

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

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xb100b100b100b10036009400d40037], 7, ![
    ⟨extendPacket1 0xe200e200e200e2007100a500510051, extendPacket1 0x400240024002400252210c4952415241⟩,
    ⟨extendPacket1 0xd400d400d400d400e2001600e200e2, extendPacket1 0x5e685e685e685e6840021e0a40024002⟩,
    ⟨extendPacket1 0x480048004800480048004800080048, extendPacket1 0x7880788078807880788078807f807880⟩,
    ⟨extendPacket1 0x5100510051005100c0003400c000c0, extendPacket1 0x52415241524152412604780c26042604⟩,
    ⟨extendPacket1 0xe000e000e000e000d40020002000d4, extendPacket1 0x26642664266426645e68006000605e68⟩,
    ⟨extendPacket1 0x400040004000400040004000f40040, extendPacket1 0x700070007000700070007005e080700⟩,
    ⟨extendPacket1 0xd000d000d000d000f000d0009000f0, extendPacket1 0x26102610261026102670261021102670⟩], [
    ⟨16, [
      ⟨extendPacket1 0x850085008500850093004800ea0085, extendPacket1 0xa000a000a000a0003000400060011, extendPacket1 0xc210c210c210c21122178002d000c21⟩,
      ⟨extendPacket1 0x9e009e009e009e004800ed0022002f, extendPacket1 0x1700170017001700040005000a0017, extendPacket1 0x408c408c408c408c7800108906062409⟩,
      ⟨extendPacket1 0xea00ea00ea00ea000f0022002a0014, extendPacket1 0x250025002500250017000a000e0018, extendPacket1 0x7800780078007801089660001862828⟩,
      ⟨extendPacket1 0x27002700270027001400e500020085, extendPacket1 0x2b002b002b002b00180021001a0011, extendPacket1 0x42094209420942092828090922220000⟩,
      ⟨extendPacket1 0xe800e800e800e8002d0008000a0085, extendPacket1 0x34003400340034001d0024001e0011, extendPacket1 0x9240924092409245280078008a20000⟩], [
      ⟨0, 1, extendPacket1 0x66006600660066013941394000013cd⟩,
      ⟨0, 2, extendPacket1 0x301d0d9b06602845⟩,
      ⟨0, 3, extendPacket1 0x4d004d004d004d6302000016880000⟩,
      ⟨0, 4, extendPacket1 0x2c002c002c002c43af000000000038⟩,
      ⟨0, 5, extendPacket1 0x31d031d031d031d0000031d00000000⟩,
      ⟨1, 2, extendPacket1 0x6eba6eba6eba6eba108960100000301d⟩,
      ⟨1, 3, extendPacket1 0x4e2e4e2e4e2e4e2e0000060100000601⟩,
      ⟨1, 4, extendPacket1 0x632e632e632e632e0039000000000059⟩,
      ⟨1, 5, extendPacket1 0x46eb46eb46eb46eb0000060100000000⟩,
      ⟨2, 3, extendPacket1 0x3b8860103f042d00⟩,
      ⟨2, 4, extendPacket1 0x888088808880888281c00002af00059⟩,
      ⟨2, 5, extendPacket1 0x88808880888088800000b9500000000⟩,
      ⟨3, 4, extendPacket1 0x39000000000038⟩,
      ⟨3, 5, extendPacket1 0x4d004d004d004d0000000000000000⟩,
      ⟨4, 5, extendPacket1 0x31d031d031d031d0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x190019001900190071001600080048, extendPacket1 0xc000c000c000c0001000200040004, extendPacket1 0x20c120c120c120c112210a0a34807800⟩,
      ⟨extendPacket1 0xe000e000e000e00022001400e00019, extendPacket1 0x10001000100010000a001800180005, extendPacket1 0x24242424242424246600282824242a80⟩,
      ⟨extendPacket1 0x2000200020002001b000200e8000d, extendPacket1 0x11001100110011000f001a001c001d, extendPacket1 0x6600660066006640a1222210a45280⟩,
      ⟨extendPacket1 0x1b001b001b001b00ed001600080048, extendPacket1 0x1d001d001d001d0015000200040004, extendPacket1 0x4830483048304833480000000000000⟩], [
      ⟨0, 1, extendPacket1 0x551055105510551003910e800000000⟩,
      ⟨0, 2, extendPacket1 0x408b408b408b408b503b180e06601858⟩,
      ⟨0, 3, extendPacket1 0x408b408b408b408b25b1088816886302⟩,
      ⟨0, 4, extendPacket1 0x2c002c002c002c1394088812044396⟩,
      ⟨1, 2, extendPacket1 0x55325532553255322094281c00000000⟩,
      ⟨1, 3, extendPacket1 0x55325532553255320601031200000000⟩,
      ⟨1, 4, extendPacket1 0x37300000000⟩,
      ⟨2, 3, extendPacket1 0x30503050305030502588000026951089⟩,
      ⟨2, 4, extendPacket1 0x20b820b820b820b82094000026f410d0⟩,
      ⟨3, 4, extendPacket1 0x610061006100610601000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x480048004800480008001e00280022, extendPacket1 0x4000400040004002400260014000a, extendPacket1 0x78007800780078006180618078006006⟩,
      ⟨extendPacket1 0x2f002f002f002f0062006200140008, extendPacket1 0xf000f000f000f002a002a00380024, extendPacket1 0x34803480348034806006600678006180⟩,
      ⟨extendPacket1 0x2d002d002d002d002a002a0028002a, extendPacket1 0x1e001e001e001e002e002e0014002e, extendPacket1 0x52805280528052800186018600000186⟩,
      ⟨extendPacket1 0x80008000800080008001e00280022, extendPacket1 0x24002400240024002400260014000a, extendPacket1 0x1e001e001e001e000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x15951595159515951394000000001394⟩,
      ⟨0, 2, extendPacket1 0x20942094209420940000180e50020000⟩,
      ⟨0, 3, extendPacket1 0x468a1d125002468a⟩,
      ⟨0, 5, extendPacket1 0x1688000050021688⟩,
      ⟨1, 2, extendPacket1 0x7096000f00007096⟩,
      ⟨1, 3, extendPacket1 0x4e024e024e024e020000060100000000⟩,
      ⟨1, 4, extendPacket1 0x7b037b037b037b030000000000000000⟩,
      ⟨1, 5, extendPacket1 0x1e001e001e001e00031d000000004396⟩,
      ⟨2, 3, extendPacket1 0x281c281c281c281c2094689722192094⟩,
      ⟨2, 4, extendPacket1 0x8880888088808880000000000000000⟩,
      ⟨2, 5, extendPacket1 0x301d00000a05301d⟩,
      ⟨3, 5, extendPacket1 0x238903122a91031d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368
