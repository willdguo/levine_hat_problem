import Levine.ChartWalshData.SignedPivot3_729Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 729 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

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

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 7 3 [0x420042004200450006004100410032, 0x4900490049000b0048000600480034], 5, ![
    ⟨extendPacket1 0x340034003400590011001600220031, extendPacket1 0x79087908790824c155411e0a67025425⟩,
    ⟨extendPacket1 0x1900190019002a0016000800340048, extendPacket1 0x2ac12ac12ac118821e0a7f8079087180⟩,
    ⟨extendPacket1 0x200020002000200020002000200056, extendPacket1 0x164016401640164016401640164100a⟩,
    ⟨extendPacket1 0x300030003000300030003000300030, extendPacket1 0x1700170017001700170017001700170⟩,
    ⟨extendPacket1 0x6a006a006a00740048005100590040, extendPacket1 0x168216821682770871805b4124c10e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x190019001900730007000800020079, extendPacket1 0x20002000200030003000200050003, extendPacket1 0xa410a410a4124420303078042420505⟩,
      ⟨extendPacket1 0x1400140014007900010006007b0001, extendPacket1 0x5000500050005000d000d00110009, extendPacket1 0x28282828282824240505060642420505⟩,
      ⟨extendPacket1 0xd000d000d000a0006000e00020079, extendPacket1 0x7000700070006000e000f00050003, extendPacket1 0x2d002d002d00660606018600000000⟩,
      ⟨extendPacket1 0x730073007300730007000800020079, extendPacket1 0x120012001200030003000200050003, extendPacket1 0x24422442244200000000000000000000⟩,
      ⟨extendPacket1 0x7e007e007e00730007000800020079, extendPacket1 0x150015001500030003000200050003, extendPacket1 0x6060606060600000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x3a093a093a09340a16d7048200000635⟩,
      ⟨0, 2, extendPacket1 0x28002800280025fe10b707c1460b0000⟩,
      ⟨0, 3, extendPacket1 0x1a1060100001687⟩,
      ⟨0, 4, extendPacket1 0x2c022c022c0211161540065443160000⟩,
      ⟨1, 2, extendPacket1 0x2370237023700b7025701f400000000⟩,
      ⟨1, 3, extendPacket1 0x20201a100001122⟩,
      ⟨1, 4, extendPacket1 0x1e021e021e0200001515065400000000⟩,
      ⟨2, 4, extendPacket1 0x4570457045700001143000005480000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 729 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 729 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_729
