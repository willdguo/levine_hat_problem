import Levine.ChartWalshData.SignedPivot5_2152Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2152 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2152 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0xb300b301920037, 0x9c009c01bd0018], 7, ![
    ⟨extendPacket0 0x1f101f100990099, extendPacket0 0x2801280138c138c1⟩,
    ⟨extendPacket0 0x1a401a401a4005a, extendPacket0 0x4080408040818c2⟩,
    ⟨extendPacket0 0xf200f2005a0178, extendPacket0 0x7502750218c210c4⟩,
    ⟨extendPacket0 0x1d001d001e801a4, extendPacket0 0x7d047d0402d00408⟩,
    ⟨extendPacket0 0x40004001800180, extendPacket0 0x12001207c207c20⟩,
    ⟨extendPacket0 0xa800a801780080, extendPacket0 0x6dc06dc010c41210⟩,
    ⟨extendPacket0 0x140014001c001c0, extendPacket0 0x6f106f107d007d00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5500550167005a, extendPacket0 0x3000300070002, extendPacket0 0x24092409240910c2⟩,
      ⟨extendPacket0 0xa700a7004c013d, extendPacket0 0x70007000a0009, extendPacket0 0x909090906181089⟩,
      ⟨extendPacket0 0x21002101b2001f, extendPacket0 0x90009000c000f, extendPacket0 0x50505051212004b⟩,
      ⟨extendPacket0 0x1b101b101cc005a, extendPacket0 0x110011001a0002, extendPacket0 0x2121212130300000⟩,
      ⟨extendPacket0 0x15001500ab005a, extendPacket0 0x130013001d0002, extendPacket0 0x909090900330000⟩,
      ⟨extendPacket0 0x13701370167005a, extendPacket0 0x1f001f00070002, extendPacket0 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket0 0x1d7b1893⟩,
      ⟨0, 2, extendPacket0 0x39721853⟩,
      ⟨0, 3, extendPacket0 0x285511b0⟩,
      ⟨0, 4, extendPacket0 0x855085539251814⟩,
      ⟨1, 2, extendPacket0 0x2121212105280923⟩,
      ⟨1, 3, extendPacket0 0x45e045e076f056f⟩,
      ⟨1, 4, extendPacket0 0x176017609230c4c⟩,
      ⟨2, 3, extendPacket0 0x85508550b640528⟩,
      ⟨2, 4, extendPacket0 0x2121212109231458⟩,
      ⟨3, 4, extendPacket0 0x176017600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x860086013d01e1, extendPacket0 0xe000e00030005, extendPacket0 0xc0c0c0c20c12805⟩,
      ⟨extendPacket0 0x1430143005a0143, extendPacket0 0x15001500040013, extendPacket0 0x4803480310c24803⟩,
      ⟨extendPacket0 0x1c501c5002400a2, extendPacket0 0x1b001b00120016, extendPacket0 0x5005500578006006⟩,
      ⟨extendPacket0 0x5a005a014301e1, extendPacket0 0x24002400150005, extendPacket0 0x10c210c248030000⟩,
      ⟨extendPacket0 0xf000f013d01e1, extendPacket0 0x27002700030005, extendPacket0 0x4c804c800000000⟩], [
      ⟨0, 1, extendPacket0 0xc0b0c0b11e70047⟩,
      ⟨0, 2, extendPacket0 0x1853185311e70047⟩,
      ⟨0, 3, extendPacket0 0x855085500000000⟩,
      ⟨0, 4, extendPacket0 0x2802280278056001⟩,
      ⟨0, 5, extendPacket0 0xc000c000000000⟩,
      ⟨1, 2, extendPacket0 0x5050505000000047⟩,
      ⟨1, 3, extendPacket0 0x528052800000000⟩,
      ⟨1, 4, extendPacket0 0x48032845⟩,
      ⟨1, 5, extendPacket0 0x5e805e800000000⟩,
      ⟨2, 3, extendPacket0 0x5805580500000000⟩,
      ⟨2, 4, extendPacket0 0x340f340f48034844⟩,
      ⟨2, 5, extendPacket0 0x1006100600000000⟩,
      ⟨3, 4, extendPacket0 0x45e045e00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e401e400160045, extendPacket0 0x120012000e000d, extendPacket0 0x5280528140a2805⟩,
      ⟨extendPacket0 0xa800a800450043, extendPacket0 0x20002000230023, extendPacket0 0x4c804c8024093003⟩,
      ⟨extendPacket0 0x1ab01ab001f01a2, extendPacket0 0x25002500270026, extendPacket0 0x10c210c230031806⟩,
      ⟨extendPacket0 0x14c014c00160045, extendPacket0 0x320032000e000d, extendPacket0 0x4848484800000000⟩,
      ⟨extendPacket0 0x1a001a00160045, extendPacket0 0x340034000e000d, extendPacket0 0x1122112200000000⟩], [
      ⟨0, 1, extendPacket0 0x2802280205280047⟩,
      ⟨0, 2, extendPacket0 0x1006100609232845⟩,
      ⟨0, 3, extendPacket0 0x18042845⟩,
      ⟨0, 4, extendPacket0 0x2802280218041814⟩,
      ⟨0, 5, extendPacket0 0xc000c000002845⟩,
      ⟨1, 2, extendPacket0 0x6001600105280047⟩,
      ⟨1, 3, extendPacket0 0x5280000⟩,
      ⟨1, 4, extendPacket0 0x176017600002845⟩,
      ⟨1, 5, extendPacket0 0x45e045e05280000⟩,
      ⟨2, 3, extendPacket0 0x9230047⟩,
      ⟨2, 4, extendPacket0 0x752f752f28551853⟩,
      ⟨2, 5, extendPacket0 0xc000c009230047⟩,
      ⟨4, 5, extendPacket0 0x176017618530000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2152 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2152 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2152 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2152
