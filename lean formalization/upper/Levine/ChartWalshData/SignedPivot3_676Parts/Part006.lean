import Levine.ChartWalshData.SignedPivot3_676Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x5100460044005e], 6, ![
    ⟨extendPacket2 0x22001100110019, extendPacket2 0x6706554155412ac1⟩,
    ⟨extendPacket2 0x74006200320062, extendPacket2 0x5d08430267124302⟩,
    ⟨extendPacket2 0x800080008007c, extendPacket2 0x7f807f807f802288⟩,
    ⟨extendPacket2 0x11001000100048, extendPacket2 0x5541001400145b84⟩,
    ⟨extendPacket2 0x20002000200020, extendPacket2 0x160016001600160⟩,
    ⟨extendPacket2 0x50007400740050, extendPacket2 0x24105d085d082410⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a00080011002a, extendPacket2 0x500040001000a, extendPacket2 0x1806078055001806⟩,
      ⟨extendPacket2 0x54000100190045, extendPacket2 0x12000900050015, extendPacket2 0x1860050520c10909⟩,
      ⟨extendPacket2 0x5c000900180013, extendPacket2 0x16000d000c001b, extendPacket2 0x1e0028507801122⟩,
      ⟨extendPacket2 0x1300520012000d, extendPacket2 0x19001a0012001d, extendPacket2 0x30300664242002d⟩,
      ⟨extendPacket2 0x1b005a0003002a, extendPacket2 0x1d001e0013000a, extendPacket2 0x483006630030000⟩,
      ⟨extendPacket2 0x600080011002a, extendPacket2 0x2300040001000a, extendPacket2 0x606000000000000⟩], [
      ⟨0, 1, extendPacket2 0x29b707a0532b0942⟩,
      ⟨0, 2, extendPacket2 0x49d048907c30ae6⟩,
      ⟨0, 3, extendPacket2 0x1690052205201ba5⟩,
      ⟨0, 4, extendPacket2 0x619000055430a0a⟩,
      ⟨0, 5, extendPacket2 0x32f000000000000⟩,
      ⟨1, 2, extendPacket2 0x1a830522220003a4⟩,
      ⟨1, 3, extendPacket2 0x329032903a4⟩,
      ⟨1, 4, extendPacket2 0x180100002741026e⟩,
      ⟨1, 5, extendPacket2 0x25a2000000000000⟩,
      ⟨2, 3, extendPacket2 0x1ab01ab01ab008d⟩,
      ⟨2, 4, extendPacket2 0x61006100000061⟩,
      ⟨3, 4, extendPacket2 0x1004⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x11001100080019, extendPacket2 0x8000100040001, extendPacket2 0x41411441078020c1⟩,
      ⟨extendPacket2 0x1900190001001e, extendPacket2 0xc000500090006, extendPacket2 0x20c10a410505208a⟩,
      ⟨extendPacket2 0x2001600090007, extendPacket2 0x110022000d0007, extendPacket2 0x60061e000285004b⟩,
      ⟨extendPacket2 0xa001100080019, extendPacket2 0x15000100040001, extendPacket2 0x186000000000000⟩], [
      ⟨0, 1, extendPacket2 0x1801140013a02277⟩,
      ⟨0, 2, extendPacket2 0x29b70a6b048b2aff⟩,
      ⟨0, 3, extendPacket2 0x7090000005200000⟩,
      ⟨0, 4, extendPacket2 0x6019000000000000⟩,
      ⟨0, 5, extendPacket2 0x140000000000⟩,
      ⟨1, 2, extendPacket2 0xf28113403a4⟩,
      ⟨1, 3, extendPacket2 0x3290000⟩,
      ⟨1, 5, extendPacket2 0x7a000000000⟩,
      ⟨2, 3, extendPacket2 0x1ab000001bd0923⟩,
      ⟨2, 4, extendPacket2 0x1ca000000000000⟩,
      ⟨2, 5, extendPacket2 0x92300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x450053001a0051, extendPacket2 0x1a001300160009, extendPacket2 0x909030308a24141⟩,
      ⟨extendPacket2 0x580007000b005b, extendPacket2 0x24002300170013, extendPacket2 0x4b00030308a240a1⟩,
      ⟨extendPacket2 0xe0053001a000a, extendPacket2 0x2700130016001a, extendPacket2 0x410a0000000001e0⟩,
      ⟨extendPacket2 0x170053001a0051, extendPacket2 0x2b001300160009, extendPacket2 0x303000000000000⟩], [
      ⟨0, 1, extendPacket2 0x49a8034801ca0329⟩,
      ⟨0, 2, extendPacket2 0xa0a0a0a08880000⟩,
      ⟨0, 3, extendPacket2 0x2e30000000002e3⟩,
      ⟨0, 4, extendPacket2 0x551408b05200061⟩,
      ⟨0, 5, extendPacket2 0x92300000000⟩,
      ⟨1, 2, extendPacket2 0xa0a000000000000⟩,
      ⟨1, 3, extendPacket2 0x888000000004209⟩,
      ⟨1, 4, extendPacket2 0x88843c305414141⟩,
      ⟨1, 5, extendPacket2 0x888028200000000⟩,
      ⟨3, 4, extendPacket2 0x49b000000000061⟩,
      ⟨3, 5, extendPacket2 0x1ab000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x56001800020056, extendPacket2 0x3000c001a000e, extendPacket2 0x18061e0022220a0a⟩,
      ⟨extendPacket2 0x8000600130042, extendPacket2 0x4002a001b0012, extendPacket2 0x19801e0022224242⟩,
      ⟨extendPacket2 0x5e001800020057, extendPacket2 0x7000c001a0027, extendPacket2 0x186000000004848⟩], [
      ⟨0, 1, extendPacket2 0x13a0140023ca4120⟩,
      ⟨0, 2, extendPacket2 0x88e1400000000ec⟩,
      ⟨0, 3, extendPacket2 0x888⟩,
      ⟨0, 4, extendPacket2 0x5200348⟩,
      ⟨0, 5, extendPacket2 0x140000000ae6⟩,
      ⟨1, 2, extendPacket2 0x1a830f28000043a2⟩,
      ⟨1, 3, extendPacket2 0x282⟩,
      ⟨1, 4, extendPacket2 0x5414006⟩,
      ⟨1, 5, extendPacket2 0x7a000004209⟩,
      ⟨2, 3, extendPacket2 0x1ab⟩,
      ⟨2, 5, extendPacket2 0x9230000008d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 676 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 676 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 676 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676
