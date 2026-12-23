import Levine.ChartWalshData.SignedPivot4_2015Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2015

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2015


namespace Levine.ChartWalshPrice.SignedPivot4_2015

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2015 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2015


namespace Levine.ChartWalshPrice.SignedPivot4_2015

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2015 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x54005400540054005700f400740056, 0x5a005a005a005a005900fa007a0058], 6, ![
    ⟨extendPacket0 0x51005100510051006a005100510051, extendPacket0 0x54015401540154011882540154015401⟩,
    ⟨extendPacket0 0x2a002a002a002a0011006a006a006a, extendPacket0 0x19c219c219c219c25541188218821882⟩,
    ⟨extendPacket0 0x20002000200020002000a000600020, extendPacket0 0x2400240024002400246a2401640024⟩,
    ⟨extendPacket0 0xbc00bc00bc00bc00bc0030003000bc, extendPacket0 0x6dc86dc86dc86dc86dc8003000306dc8⟩,
    ⟨extendPacket0 0x700070007000700070007c00fc0070, extendPacket0 0x170017001700170017006886c880170⟩,
    ⟨extendPacket0 0x80008000800080008000c000800080, extendPacket0 0x6a006a006a006a006a006b406a006a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa000a000a000a004a003b003b003b, extendPacket0 0x60006000600060005000300030003, extendPacket0 0x660066006600661806048304834c80⟩,
      ⟨extendPacket0 0xb000b000b000b0031002d002d0021, extendPacket0 0x130013001300130006001100310011, extendPacket0 0x4830483048304830505108910895500⟩,
      ⟨extendPacket0 0x3c003c003c003c001a00160016001a, extendPacket0 0x280028002800280011001200320012, extendPacket0 0x4c804c804c804c81980140a140a1980⟩,
      ⟨extendPacket0 0x4d004d004d004d000b003b003b003b, extendPacket0 0x2d002d002d002d0013000300030003, extendPacket0 0x2d002d002d002d0483000000000000⟩], [
      ⟨0, 1, extendPacket0 0x48304830483048305c3100310035800⟩,
      ⟨0, 2, extendPacket0 0x10371037103710370a3e000000000000⟩,
      ⟨0, 3, extendPacket0 0x4090409040904090000000000000192⟩,
      ⟨0, 4, extendPacket0 0x4090409040904090a67040904094600⟩,
      ⟨0, 5, extendPacket0 0x4090409040904090000000004090000⟩,
      ⟨1, 2, extendPacket0 0x10371037103710371527000000000000⟩,
      ⟨1, 3, extendPacket0 0xd000d000d000d00000000000000511⟩,
      ⟨1, 4, extendPacket0 0x8a008a008a008a1527008a008a0a80⟩,
      ⟨1, 5, extendPacket0 0xd000d000d000d000000000008a0000⟩,
      ⟨2, 3, extendPacket0 0x6e006e006e006e0000000000000000⟩,
      ⟨2, 5, extendPacket0 0x340034003400340000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2015


namespace Levine.ChartWalshPrice.SignedPivot4_2015

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2015 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2015 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2015
