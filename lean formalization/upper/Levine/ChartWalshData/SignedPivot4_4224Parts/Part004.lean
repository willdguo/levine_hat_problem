import Levine.ChartWalshData.SignedPivot4_4224Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000380000003800000028000000300000003000000030000000200000002800000028000000380000002800000030000000300000002000000030000000380000003800000030000000300000003800000028000000300000002000000028000000280000003000000030000000380000002800000020000000300000003800000038000000300000003000000028000000380000003000000020000000300000002000000038000000280000003000000030000000280000002800000038000000380000002800000038000000300000003000000030000000200000003000000020000000300000003000000038000000280000002800000028000000400000003000000038000000380000003000000030000000380000002800000038000000280000003000000030000000380000003800000018000000300000003800000038000000380000003800000030000000300000004000000018000000300000003000000030000000300000003800000038000000280000002800000038000000380000003800000038000000300000003000000030000000300000003800000028000000380000002800000040000000300000001800000030000000280000003800000030000000300000002800000028000000300000002000000028000000280000003000000020000000380000002800000020000000200000004000000030000000380000002800000038000000380000003000000030000000300000003000000038000000380000002800000038000000300000001800000040000000300000003000000030000000400000003000000030000000300000003000000030000000300000004000000030000000300000003000000010000000380000003800000038000000280000003800000038000000280000003800000030000000300000004000000030000000300000003000000030000000180000003800000038000000300000003000000040000000300000002800000038000000300000003000000038000000380000003800000028000000300000001800000038000000280000003800000028000000380000002800000028000000380000003000000030000000300000003000000030000000300000002000000020000000380000003800000040000000300000004000000030000000380000003800000030000000400000003800000038000000380000003800000030000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xf0f0cccccc33f00f33cef10ff0f2cccc3c3d0000ff01c33dff00c33c3c3c0000, 0xee2dfa39f6acdeb87ebffdfcffa772286ff777efeddff5fba9fcd7bf7e7f0000, 0xffffffffffffffff7ffdfcfffff5ffff7ffe77eeffdef7feffffd7be7e7e0000, 0x80000200000800008000881000200800000028408180fffe]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4224) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000082a8a020002000000a0a82aaaaaa2, 0x4000000040000000084ccc000000000000c48c04c88c84, 0x10000020010000000000000020000000000642400002224, 0x40000000000000100070e0100000000000d0b0b0d0a0f0, 0x10000020000000000005a0a000002000000500800000040, 0x10000000003c3c100000000000343c3c342424, 0x20040000010001696000000000000000096868496, 0x10000000000000010006600000002000000f4003f00af00, 0x40000100000000000000001000000000000000052a0520, 0x40000000000000000000000000308c334c0304, 0x10010000010000046100000000000900411660922, 0x73002000200000005b007700df0, 0x1000000000008255a000000000000a500a55a8142, 0x1000000001000000008433c020000000000013c823c0104, 0x4000010040000000006116000000000000418428162990]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4224 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4224 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4224 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4224 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xf600b3, 0xaa0045], 6, ![
    ⟨extendPacket0 0x990061, extendPacket0 0x76815651⟩,
    ⟨extendPacket0 0xea00a8, extendPacket0 0x46a22280⟩,
    ⟨extendPacket0 0x680012, extendPacket0 0x7c846672⟩,
    ⟨extendPacket0 0x7c0090, extendPacket0 0x4e85c54⟩,
    ⟨extendPacket0 0x5000d4, extendPacket0 0x2502668⟩,
    ⟨extendPacket0 0xa000a0, extendPacket0 0x5d005d00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x680059, extendPacket0 0x4000b, extendPacket0 0x78002805⟩,
      ⟨extendPacket0 0x1b002a, extendPacket0 0x7000e, extendPacket0 0x40a108a2⟩,
      ⟨extendPacket0 0xf006e, extendPacket0 0xb0016, extendPacket0 0x1089208a⟩,
      ⟨extendPacket0 0x140025, extendPacket0 0xc0019, extendPacket0 0x2828002d⟩], [
      ⟨0, 1, extendPacket0 0x41882201⟩,
      ⟨0, 2, extendPacket0 0x1399029c⟩,
      ⟨0, 3, extendPacket0 0x33390b98⟩,
      ⟨0, 4, extendPacket0 0x3d⟩,
      ⟨1, 2, extendPacket0 0x1399223c⟩,
      ⟨1, 3, extendPacket0 0x239209d⟩,
      ⟨1, 4, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x98b0bb2⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨3, 4, extendPacket0 0x3d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7c0061, extendPacket0 0x80001, extendPacket0 0x4c84411⟩,
      ⟨extendPacket0 0x6700a0, extendPacket0 0xf0020, extendPacket0 0x4b5500⟩,
      ⟨extendPacket0 0x230008, extendPacket0 0x130022, extendPacket0 0x331980⟩,
      ⟨extendPacket0 0x2c0069, extendPacket0 0x180023, extendPacket0 0x4b00891⟩], [
      ⟨0, 1, extendPacket0 0x3497⟩,
      ⟨0, 2, extendPacket0 0x2133198⟩,
      ⟨0, 3, extendPacket0 0x2390b98⟩,
      ⟨0, 4, extendPacket0 0x5570000⟩,
      ⟨0, 5, extendPacket0 0x441f⟩,
      ⟨1, 2, extendPacket0 0x2130000⟩,
      ⟨1, 3, extendPacket0 0x2a0000⟩,
      ⟨1, 4, extendPacket0 0xd70000⟩,
      ⟨1, 5, extendPacket0 0x50f⟩,
      ⟨2, 3, extendPacket0 0x581399⟩,
      ⟨3, 4, extendPacket0 0x2130000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x730012, extendPacket0 0x30004, extendPacket0 0x30030660⟩,
      ⟨extendPacket0 0x22007c, extendPacket0 0x260012, extendPacket0 0x222204c8⟩,
      ⟨extendPacket0 0x2d001d, extendPacket0 0x2d0013, extendPacket0 0x122102a8⟩], [
      ⟨0, 1, extendPacket0 0x21307dc⟩,
      ⟨0, 2, extendPacket0 0x388b0784⟩,
      ⟨0, 3, extendPacket0 0x13b30000⟩,
      ⟨0, 4, extendPacket0 0x7ae⟩,
      ⟨0, 5, extendPacket0 0x388b0000⟩,
      ⟨1, 2, extendPacket0 0x118a003d⟩,
      ⟨1, 3, extendPacket0 0xa50000⟩,
      ⟨1, 5, extendPacket0 0x8f0000⟩,
      ⟨2, 4, extendPacket0 0x65⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x690073, extendPacket0 0x310005, extendPacket0 0x20c13003⟩,
      ⟨extendPacket0 0x1a001a, extendPacket0 0x320026, extendPacket0 0x1e01122⟩,
      ⟨extendPacket0 0x150015, extendPacket0 0x390031, extendPacket0 0x21212121⟩], [
      ⟨0, 1, extendPacket0 0x1420140a⟩,
      ⟨0, 2, extendPacket0 0xb9807cb⟩,
      ⟨0, 3, extendPacket0 0x27410000⟩,
      ⟨0, 4, extendPacket0 0x7e1⟩,
      ⟨0, 5, extendPacket0 0x9041399⟩,
      ⟨1, 2, extendPacket0 0x1399222b⟩,
      ⟨1, 3, extendPacket0 0x2610000⟩,
      ⟨1, 4, extendPacket0 0x2201⟩,
      ⟨1, 5, extendPacket0 0x525270e⟩,
      ⟨2, 4, extendPacket0 0x65⟩,
      ⟨2, 5, extendPacket0 0x532⟩,
      ⟨3, 5, extendPacket0 0x5250000⟩,
      ⟨4, 5, extendPacket0 0x525⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4224 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224

namespace Levine.ChartWalshPrice.SignedPivot4_4224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4224 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4224
