import Levine.ChartWalshData.SignedPivot4_4699Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4699 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4699 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4699 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4699 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf200f200f200f2007400a400c20074, 0x3800380038003800aa007a007400ca], 6, ![
    ⟨extendPacket0 0x310031003100310039001900310031, extendPacket0 0x54015401540154012b812ac154015401⟩,
    ⟨extendPacket0 0xf400f400f400f400ea00ea000800ea, extendPacket0 0x2908290829082908488248827f804882⟩,
    ⟨extendPacket0 0xea00ea00ea00ea008800a800e00088, extendPacket0 0x48824882488248823b843ac451643b84⟩,
    ⟨extendPacket0 0xa800a800a800a800f400d400f400f4, extendPacket0 0x3ac43ac43ac43ac42908284829082908⟩,
    ⟨extendPacket0 0x680068006800680068004800820068, extendPacket0 0x6ae06ae06ae06ae06ae06ba022626ae0⟩,
    ⟨extendPacket0 0x9800980098009800b000b000d000b8, extendPacket0 0x3b903b903b903b904550455050303ad0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x82008200820082001e00480025001e, extendPacket0 0x14001400140014000a0010000d000a, extendPacket0 0x2222222222222222208a2a802424208a⟩,
      ⟨extendPacket0 0x470047004700470027000a0082002f, extendPacket0 0x17001700170017000b00160010000b, extendPacket0 0x9420942094209420a0a180622223003⟩,
      ⟨extendPacket0 0x2a002a002a002a008200130047007c, extendPacket0 0x1c001c001c001c001200170019000c, extendPacket0 0x8a208a208a208a2222230030303120c⟩,
      ⟨extendPacket0 0x1b001b001b001b000a002d0001004d, extendPacket0 0x1d001d001d001d0016001d0025000d, extendPacket0 0x48304830483048308a2028505050285⟩,
      ⟨extendPacket0 0x43004300430043001e00480025001e, extendPacket0 0x25002500250025000a0010000d000a, extendPacket0 0x22112211221122110000000000000000⟩,
      ⟨extendPacket0 0x1000100010001001e00480025001e, extendPacket0 0x29002900290029000a0010000d000a, extendPacket0 0x5500550055005500000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x280228022802280248ba285f220810a3⟩,
      ⟨0, 2, extendPacket0 0x449444944494449408883a840481321d⟩,
      ⟨0, 3, extendPacket0 0x42734273427342732208022510950000⟩,
      ⟨0, 4, extendPacket0 0x54535453545354536b08000004b70000⟩,
      ⟨0, 5, extendPacket0 0x4010401040104010000000004810000⟩,
      ⟨1, 2, extendPacket0 0xb600b600b600b601ba005d27330888⟩,
      ⟨1, 3, extendPacket0 0x9900990099009900995000027050888⟩,
      ⟨1, 4, extendPacket0 0x214021402140214000000000243d0000⟩,
      ⟨1, 5, extendPacket0 0x21242124212421240000000000000000⟩,
      ⟨2, 3, extendPacket0 0x40f140f140f140f1000000a710950888⟩,
      ⟨2, 4, extendPacket0 0x409540954095409501ba000003380000⟩,
      ⟨2, 5, extendPacket0 0x11801180118011800000000018c0000⟩,
      ⟨3, 4, extendPacket0 0x12f312f312f312f30000000000360000⟩,
      ⟨3, 5, extendPacket0 0x2500250025002500000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e001e001e001e0045001900080047, extendPacket0 0x6000600060006000d00010002001b, extendPacket0 0x618061806180618028050a412a804848⟩,
      ⟨extendPacket0 0x2f002f002f002f0014004200140014, extendPacket0 0x7000700070007001c0006000c001c, extendPacket0 0x4830483048304832828424228284848⟩,
      ⟨extendPacket0 0x42004200420042002d0027001c0047, extendPacket0 0xc000c000c000c001d000b000e001b, extendPacket0 0x6006600660066006002d480302a80000⟩,
      ⟨extendPacket0 0x50005000500050045001900080047, extendPacket0 0x1b001b001b001b000d00010002001b, extendPacket0 0x5050505050505050000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x9260926092609264900421700000888⟩,
      ⟨0, 2, extendPacket0 0x5cbf5cbf5cbf5cbf00000278000001ba⟩,
      ⟨0, 3, extendPacket0 0x465046504650465088800a71414010c⟩,
      ⟨0, 4, extendPacket0 0x5453545354535453692d000000005046⟩,
      ⟨1, 2, extendPacket0 0x49b349b349b349b30000403223b242a1⟩,
      ⟨1, 3, extendPacket0 0x21f621f621f621f6099548e72f8d0888⟩,
      ⟨1, 4, extendPacket0 0x94209420942094200000000000042d1⟩,
      ⟨2, 3, extendPacket0 0x50365036503650360000000019910888⟩,
      ⟨2, 4, extendPacket0 0x481d481d481d481d011d0000000010d3⟩,
      ⟨3, 4, extendPacket0 0x10151015101510150000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699
