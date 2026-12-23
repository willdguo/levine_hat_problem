import Levine.ChartWalshData.SignedPivot4_4198Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4198 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4198 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4198 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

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

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x440044007800690027006d007c00f4], 7, ![
    ⟨extendPacket1 0x310031003100aa003100aa00310031, extendPacket1 0x54015401540128825401288254015401⟩,
    ⟨extendPacket1 0xa200a200aa00bc00a2003100aa00a2, extendPacket1 0x57025702288236885702540128825702⟩,
    ⟨extendPacket1 0x8000800b40031000800b400bc0008, extendPacket1 0x7f807f80490854017f80490836887f80⟩,
    ⟨extendPacket1 0x800080006000600040006000600060, extendPacket1 0x30243024030403040244030403040304⟩,
    ⟨extendPacket1 0x2000200028002800b40028002800b4, extendPacket1 0x14001407ec07ec049087ec07ec04908⟩,
    ⟨extendPacket1 0x540054007800700050007000780050, extendPacket1 0x7a287a287c900310025003107c900250⟩,
    ⟨extendPacket1 0x90009000e000e000c000e000e000c0, extendPacket1 0x30303030332033203260332033203260⟩], [
    ⟨16, [
      ⟨extendPacket1 0x13001300fc0016002700fc00160068, extendPacket1 0xb000b001c00030013001c0006000c, extendPacket1 0x112211223480140a480330481e004c80⟩,
      ⟨extendPacket1 0x2a002a00670027002f006700190061, extendPacket1 0xe000e001f00070017001f00110021, extendPacket1 0x18061806480348030483004b2a804411⟩,
      ⟨extendPacket1 0x1b001b0049009400610021000f0069, extendPacket1 0xf000f002100120021002a00170025, extendPacket1 0x48034803089148484411500534800891⟩,
      ⟨extendPacket1 0x11001100fd00190069000e00160068, extendPacket1 0x110011002500140025002d0006000c, extendPacket1 0x41414141601820c10891600600000000⟩,
      ⟨extendPacket1 0x200020066000f002700fc00160068, extendPacket1 0x1a001a002600170013001c0006000c, extendPacket1 0x660066140a34800000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x41494149388b28285314480308881718⟩,
      ⟨0, 2, extendPacket1 0x480348030c0b48030000013c02b6498d⟩,
      ⟨0, 3, extendPacket1 0x54ab54ab5479000002c2013c00004408⟩,
      ⟨0, 4, extendPacket1 0x4149414954ab08884582206214200000⟩,
      ⟨0, 5, extendPacket1 0x54ab000044082062000046ce⟩,
      ⟨0, 6, extendPacket1 0x1454000000001450⟩,
      ⟨1, 2, extendPacket1 0x49fd546107bf5d1f2a440635⟩,
      ⟨1, 3, extendPacket1 0x54105412bb200000348013c00000000⟩,
      ⟨1, 4, extendPacket1 0x1c201c22a9e5ce90bb4106108880000⟩,
      ⟨1, 5, extendPacket1 0x2cab00000000106100000348⟩,
      ⟨1, 6, extendPacket1 0x1454000000001450⟩,
      ⟨2, 3, extendPacket1 0x115d115d000000000348027400000888⟩,
      ⟨2, 4, extendPacket1 0x48340410bb4063502b60000⟩,
      ⟨2, 5, extendPacket1 0xd2000008fc000000000bb0⟩,
      ⟨3, 4, extendPacket1 0x1fe01fe000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x190019002f00fb00f4002f006f00fb, extendPacket1 0x1500150007000d00180007001f000f, extendPacket1 0x20c120c134802a800348348010890780⟩,
      ⟨extendPacket1 0xa000a00fb002800fc00fb004900f2, extendPacket1 0x1e001e000b0010001c000b00210022, extendPacket1 0x1e001e01e002a8004c81e0008910550⟩,
      ⟨extendPacket1 0x650065002800fb00f2002800f500fa, extendPacket1 0x2100210010000d0022001000250026, extendPacket1 0x240924092a80000005502a80181802d0⟩,
      ⟨extendPacket1 0xf600f6002f00fb00fa002f006f00fb, extendPacket1 0x2200220007000d00260007001f000f, extendPacket1 0x52805280000000002d0000000000000⟩], [
      ⟨0, 1, extendPacket1 0x20a020a0531420a010791420⟩,
      ⟨0, 2, extendPacket1 0x25dd25dd1d562828000029144051018e⟩,
      ⟨0, 3, extendPacket1 0x3480348017682b6002c20bc010790000⟩,
      ⟨0, 4, extendPacket1 0x115d115d00002828458220a010a30000⟩,
      ⟨0, 5, extendPacket1 0x109f109f000000000000000010a302c6⟩,
      ⟨0, 6, extendPacket1 0x21941454000000001450⟩,
      ⟨1, 2, extendPacket1 0x25dd25dd290402b60d811d560888050d⟩,
      ⟨1, 3, extendPacket1 0x25e125e10bc003820509176800000338⟩,
      ⟨1, 4, extendPacket1 0x348034820a002b64ab5000000000000⟩,
      ⟨1, 5, extendPacket1 0x3c003c000000000641000000000645⟩,
      ⟨1, 6, extendPacket1 0x21941454000000001450⟩,
      ⟨2, 3, extendPacket1 0x1c201c20000000002c2000000da0483⟩,
      ⟨2, 4, extendPacket1 0x2216221609a40000018a09b4408b0000⟩,
      ⟨2, 5, extendPacket1 0x216221620000000001fe000000da01fe⟩,
      ⟨3, 4, extendPacket1 0x11611161039a00000000038a00000000⟩,
      ⟨3, 5, extendPacket1 0x10a310a3000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80008001e006f0008001e00fb0008, extendPacket1 0x400040006001f00040005000b0004, extendPacket1 0x66006600208a140a1e00208a2a801e00⟩,
      ⟨extendPacket1 0x220022001900660016001900280016, extendPacket1 0xa000a001100230012001200100012, extendPacket1 0x6600660020c1140a1e0020c12a801e00⟩,
      ⟨extendPacket1 0x800080007006f0008000700fb0008, extendPacket1 0x400040017001f00040017000b0004, extendPacket1 0x4b00000000004b00000000⟩], [
      ⟨0, 1, extendPacket1 0x5014501468a30af4142068a328281420⟩,
      ⟨0, 2, extendPacket1 0x501450140c0b00ca1420686150f21420⟩,
      ⟨0, 3, extendPacket1 0x44084408000000ca0000000003480000⟩,
      ⟨0, 4, extendPacket1 0x2b6142028ea00001420⟩,
      ⟨0, 5, extendPacket1 0xca0000000000000000⟩,
      ⟨0, 6, extendPacket1 0x15040000⟩,
      ⟨1, 2, extendPacket1 0x6090609687114ea033c0c0b0ae40338⟩,
      ⟨1, 3, extendPacket1 0x32893289000014ea0000000028280000⟩,
      ⟨1, 4, extendPacket1 0x28fa1ca80bb4000028280bb0⟩,
      ⟨1, 5, extendPacket1 0x14ea0000000000000000⟩,
      ⟨2, 3, extendPacket1 0x30033003000000000000000003920000⟩,
      ⟨2, 4, extendPacket1 0xcd9000009020cc94ab50906⟩,
      ⟨2, 6, extendPacket1 0x15040000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198
