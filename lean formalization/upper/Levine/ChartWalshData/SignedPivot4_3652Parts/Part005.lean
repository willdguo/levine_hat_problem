import Levine.ChartWalshData.SignedPivot4_3652Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3652 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3652 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3652 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3652 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xa400a400f60065, 0x980098005a0059], 6, ![
    ⟨extendPacket0 0x190019005100ea, extendPacket0 0x2ac12ac156611f82⟩,
    ⟨extendPacket0 0xea00ea00e200d9, extendPacket0 0x1f821f8260022cc1⟩,
    ⟨extendPacket0 0xa800a800a00068, extendPacket0 0x7ac47ac405447cc4⟩,
    ⟨extendPacket0 0x3c003c00f0003c, extendPacket0 0x788078806700788⟩,
    ⟨extendPacket0 0x40004000740070, extendPacket0 0x32003207b280350⟩,
    ⟨extendPacket0 0xb000b000c80080, extendPacket0 0x550055079800520⟩], [
    ⟨16, [
      ⟨extendPacket0 0x190019001300b1, extendPacket0 0x1000100070006, extendPacket0 0x2a802a8021215005⟩,
      ⟨extendPacket0 0x1b001b001200c1, extendPacket0 0x170017000a0016, extendPacket0 0x4803480344221111⟩,
      ⟨extendPacket0 0xcd00cd000100ce, extendPacket0 0x1d001d000d001d, extendPacket0 0x500550050505001e⟩,
      ⟨extendPacket0 0x43004300c70017, extendPacket0 0x2300230013001f, extendPacket0 0x3003300348034803⟩,
      ⟨extendPacket0 0x1000100850015, extendPacket0 0x2500250015003a, extendPacket0 0x55005528050909⟩,
      ⟨extendPacket0 0x8c008c001300b1, extendPacket0 0x28002800070006, extendPacket0 0x2d002d000000000⟩], [
      ⟨0, 1, extendPacket0 0x3804380424ca042f⟩,
      ⟨0, 2, extendPacket0 0x180118010599496c⟩,
      ⟨0, 3, extendPacket0 0xaa70aa71089093d⟩,
      ⟨0, 4, extendPacket0 0x852085261b410dc⟩,
      ⟨0, 5, extendPacket0 0x22f022f000000d9d⟩,
      ⟨1, 2, extendPacket0 0x5002500201d9008f⟩,
      ⟨1, 3, extendPacket0 0x18011801408b0888⟩,
      ⟨1, 4, extendPacket0 0x10061006280201b5⟩,
      ⟨1, 5, extendPacket0 0x1006100600000515⟩,
      ⟨2, 3, extendPacket0 0x40044004018c40de⟩,
      ⟨2, 4, extendPacket0 0x55005508e44004⟩,
      ⟨2, 5, extendPacket0 0x55005500000000⟩,
      ⟨3, 4, extendPacket0 0x10e50055⟩,
      ⟨3, 5, extendPacket0 0x5500550000008f⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb100b100c6003c, extendPacket0 0x50005001e0008, extendPacket0 0x50055005001e0780⟩,
      ⟨extendPacket0 0x3c003c00c9000f, extendPacket0 0x80008002d000b, extendPacket0 0x780078000553480⟩,
      ⟨extendPacket0 0xcf00cf000f0018, extendPacket0 0xb000b00330014, extendPacket0 0x30033003004b3300⟩,
      ⟨extendPacket0 0x2000200c6003c, extendPacket0 0x160016001e0008, extendPacket0 0x606060600000000⟩,
      ⟨extendPacket0 0x18001800c6003c, extendPacket0 0x240024001e0008, extendPacket0 0x6180618000000000⟩], [
      ⟨0, 1, extendPacket0 0x3343334340e7342c⟩,
      ⟨0, 2, extendPacket0 0x72a772a740e713a9⟩,
      ⟨0, 3, extendPacket0 0x22a522a550571b21⟩,
      ⟨0, 4, extendPacket0 0x340034001d913a9⟩,
      ⟨0, 5, extendPacket0 0x208a208a41520000⟩,
      ⟨1, 2, extendPacket0 0x152615264107208a⟩,
      ⟨1, 3, extendPacket0 0x1526152640b22802⟩,
      ⟨1, 4, extendPacket0 0x41a041a0000208a⟩,
      ⟨1, 5, extendPacket0 0x1e001e041070000⟩,
      ⟨2, 4, extendPacket0 0x550055006c0000⟩,
      ⟨2, 5, extendPacket0 0x408b408b00550000⟩,
      ⟨3, 4, extendPacket0 0x10dc0000⟩,
      ⟨3, 5, extendPacket0 0x390000⟩,
      ⟨4, 5, extendPacket0 0x390000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652
