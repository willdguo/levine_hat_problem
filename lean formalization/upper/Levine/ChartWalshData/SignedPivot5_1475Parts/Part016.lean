import Levine.ChartWalshData.SignedPivot5_1475Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot5_1475

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1475 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0xda00da00da00da01d5019d01df00d1], 8, ![
    ⟨extendPacket0 0x710071007100710112011200f10192, extendPacket0 0x5421542154215421442244224c215c22⟩,
    ⟨extendPacket0 0x12401240124012400f1007101920124, extendPacket0 0x5a085a085a085a084c2154215c225a08⟩,
    ⟨extendPacket0 0x11201120112011201480124012401c8, extendPacket0 0x44224422442244225c805a085a084480⟩,
    ⟨extendPacket0 0x9000900090009000900090009000f1, extendPacket0 0x18041804180418041804180418044c21⟩,
    ⟨extendPacket0 0x200020002000200020002000200020, extendPacket0 0x300030003000300030003000300030⟩,
    ⟨extendPacket0 0x1000100010001000124018001800090, extendPacket0 0x22402240224022405a083a403a401804⟩,
    ⟨extendPacket0 0x1480148014801480180014801c80100, extendPacket0 0x5c805c805c805c803a405c8044802240⟩,
    ⟨extendPacket0 0x1c001c001c001c0014001c0014001c0, extendPacket0 0x3b003b003b003b0023003b0023003b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1120112011201120112011200f10096, extendPacket0 0x40004000400040001000100010013, extendPacket0 0x4422442244224422442244220c210618⟩,
      ⟨extendPacket0 0x1600160016001600f10051004700d1, extendPacket0 0x160016001600160002001200070018, extendPacket0 0xc120c120c120c120c21441148034411⟩,
      ⟨extendPacket0 0x86008600860086014800860102003d, extendPacket0 0x1e001e001e001e0004001d000a001e, extendPacket0 0x1e001e001e001e4c80001e44224209⟩,
      ⟨extendPacket0 0x24002400240024003b004500f10096, extendPacket0 0x22002200220022000f002e00010013, extendPacket0 0x48484848484848480483002d00000000⟩,
      ⟨extendPacket0 0x820082008200820112011200f10096, extendPacket0 0x2c002c002c002c0001000100010013, extendPacket0 0x660066006600660000000000000000⟩], [
      ⟨0, 1, extendPacket0 0xe740e740e740e74003344080cff0348⟩,
      ⟨0, 2, extendPacket0 0x408b09ff48f7093c⟩,
      ⟨0, 3, extendPacket0 0x588a588a588a588a00334947440804b0⟩,
      ⟨0, 4, extendPacket0 0x150e150e150e150e0000443b000004b0⟩,
      ⟨0, 5, extendPacket0 0x5106510651065106000040b800000000⟩,
      ⟨0, 7, extendPacket0 0x524e524e524e524e0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x4a7c4a7c4a7c4a7c08cd037b00334e4f⟩,
      ⟨1, 3, extendPacket0 0x524e524e524e524e003311cd0033037b⟩,
      ⟨1, 4, extendPacket0 0x118d118d118d118d0000003300000033⟩,
      ⟨1, 5, extendPacket0 0x30cd30cd30cd30cd0000128500000000⟩,
      ⟨1, 7, extendPacket0 0x70467046704670460000000000000000⟩,
      ⟨2, 3, extendPacket0 0x4835bc200000033⟩,
      ⟨2, 4, extendPacket0 0x9ff00000000⟩,
      ⟨2, 5, extendPacket0 0x37b037b037b037b0000588a00000000⟩,
      ⟨3, 4, extendPacket0 0x9bf09bf09bf09bf000009ff000004b0⟩,
      ⟨3, 5, extendPacket0 0xac40ac40ac40ac400000a8400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x36003600360036005a003600260047, extendPacket0 0x600060006000600050005000e000b, extendPacket0 0xa0a0a0a0a0a0a0a08a20a0a0a0a4209⟩,
      ⟨extendPacket0 0x4700470047004701c300470012001d, extendPacket0 0x7000700070007001300070022000e, extendPacket0 0xa0a0a0a0a0a0a0a00330a0a42424209⟩,
      ⟨extendPacket0 0x360036003600360109003600340047, extendPacket0 0x6000600060006001e0005002c000b, extendPacket0 0x891000048480000⟩], [
      ⟨0, 1, extendPacket0 0x4a7c4a7c4a7c4a7c0033514648c44e7c⟩,
      ⟨0, 2, extendPacket0 0x510651065106510608fe517543f0093c⟩,
      ⟨0, 3, extendPacket0 0x4b0000040b81801⟩,
      ⟨0, 4, extendPacket0 0x33000000000000⟩,
      ⟨0, 5, extendPacket0 0xb340000⟩,
      ⟨1, 2, extendPacket0 0x513551355135513510ff4a3c037b4e4f⟩,
      ⟨1, 3, extendPacket0 0x1801000000331832⟩,
      ⟨1, 4, extendPacket0 0xc4e000000000000⟩,
      ⟨1, 5, extendPacket0 0x37b0000⟩,
      ⟨2, 3, extendPacket0 0x483000000000033⟩,
      ⟨2, 4, extendPacket0 0x4b0000000000000⟩,
      ⟨2, 5, extendPacket0 0x3480000⟩,
      ⟨3, 4, extendPacket0 0x33000000000000⟩,
      ⟨3, 5, extendPacket0 0x3480000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1475
