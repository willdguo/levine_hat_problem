import Levine.ChartWalshData.SignedPivot3_681Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_681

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

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x770024005100470047004700470076, 0x2b00780028005a001a005b001b002a], 5, ![
    ⟨extendPacket2 0x190019002a00490041004100490039, extendPacket2 0x2ac12ac118860cd1735173510cd12ba1⟩,
    ⟨extendPacket2 0x4a004a007c0062006a0062006a004a, extendPacket2 0x3fe23fe2208841023e8241023e823fe2⟩,
    ⟨extendPacket2 0x680048001100180018001800180068, extendPacket2 0x58e4598455417f947f947f947f9458e4⟩,
    ⟨extendPacket2 0x7c007c00280020002000200020007c, extendPacket2 0x208820887ee001600160016001602088⟩,
    ⟨extendPacket2 0x50005000500074007c0074007c0050, extendPacket2 0x2610261026105f0820885f0820882610⟩], [
    ⟨16, [
      ⟨extendPacket2 0x19000200110018001800180018001b, extendPacket2 0x10006000400040004000400040007, extendPacket2 0x2a80606041414c804c80330033000483⟩,
      ⟨extendPacket2 0x14001a0002000b000b00030003000f, extendPacket2 0xc00120009000b000b000b000b000b, extendPacket2 0x282801e042424c804c80330033000483⟩,
      ⟨extendPacket2 0xd001800170018001800180018001b, extendPacket2 0xd0014001700040004000400040007, extendPacket2 0x2a86180030300000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x258010234dc44e8c326432940000⟩,
      ⟨0, 2, extendPacket2 0xa3201ca51030dca4202332a01ca201b⟩,
      ⟨0, 3, extendPacket2 0x2a48000010420c904202720a009a0027⟩,
      ⟨0, 4, extendPacket2 0x2486102300000000000000000000⟩,
      ⟨1, 2, extendPacket2 0x4120114341200e89000033b00412⟩,
      ⟨1, 3, extendPacket2 0x610000025141410e89414132810412⟩,
      ⟨1, 4, extendPacket2 0x61000000000000000000000000⟩,
      ⟨2, 3, extendPacket2 0x20b200005452015a00000000015020b3⟩,
      ⟨2, 4, extendPacket2 0x408b172300000000000000000000⟩,
      ⟨3, 4, extendPacket2 0x60100000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 681 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 681 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 681 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681
