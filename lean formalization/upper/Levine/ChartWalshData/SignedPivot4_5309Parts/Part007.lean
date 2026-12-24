import Levine.ChartWalshData.SignedPivot4_5309Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5309 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5309 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x630075, 0x750018], 6, ![
    ⟨extendPacket0 0x210082, extendPacket0 0x54112422⟩,
    ⟨extendPacket0 0xe80019, extendPacket0 0x2a802ac1⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x42444244⟩,
    ⟨extendPacket0 0x520038, extendPacket0 0x70727ed0⟩,
    ⟨extendPacket0 0x94007c, extendPacket0 0x3a2810a8⟩,
    ⟨extendPacket0 0xe000e0, extendPacket0 0x55005500⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe00019, extendPacket0 0x200002, extendPacket0 0x55002a80⟩,
      ⟨extendPacket0 0x800fb, extendPacket0 0x220027, extendPacket0 0x7f8008a2⟩,
      ⟨extendPacket0 0x13001e, extendPacket0 0x2d0031, extendPacket0 0x2222208a⟩,
      ⟨extendPacket0 0xfb001c, extendPacket0 0x2f0034, extendPacket0 0x18602a8⟩,
      ⟨extendPacket0 0xf40019, extendPacket0 0x340002, extendPacket0 0x9240000⟩], [
      ⟨0, 1, extendPacket0 0x34802d3a⟩,
      ⟨0, 2, extendPacket0 0x79e002a⟩,
      ⟨0, 3, extendPacket0 0x442c0000⟩,
      ⟨0, 4, extendPacket0 0x512002a⟩,
      ⟨0, 5, extendPacket0 0x41140000⟩,
      ⟨1, 2, extendPacket0 0x498f4b10⟩,
      ⟨1, 3, extendPacket0 0x208a4406⟩,
      ⟨1, 4, extendPacket0 0xa042206⟩,
      ⟨1, 5, extendPacket0 0x2a8e⟩,
      ⟨2, 3, extendPacket0 0x61b40000⟩,
      ⟨2, 4, extendPacket0 0x2a6002a⟩,
      ⟨2, 5, extendPacket0 0x44400000⟩,
      ⟨3, 4, extendPacket0 0x2b50000⟩,
      ⟨3, 5, extendPacket0 0x5540000⟩,
      ⟨4, 5, extendPacket0 0x5010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe80002, extendPacket0 0x20005, extendPacket0 0x2a802424⟩,
      ⟨extendPacket0 0xf300fe, extendPacket0 0xd0011, extendPacket0 0x42243480⟩,
      ⟨extendPacket0 0x1400fc, extendPacket0 0x140014, extendPacket0 0x282810a4⟩,
      ⟨extendPacket0 0xfc0002, extendPacket0 0x160005, extendPacket0 0x408c0000⟩], [
      ⟨0, 2, extendPacket0 0x43de2554⟩,
      ⟨0, 3, extendPacket0 0x6c114d⟩,
      ⟨0, 4, extendPacket0 0x411405a1⟩,
      ⟨1, 2, extendPacket0 0x498f0000⟩,
      ⟨1, 4, extendPacket0 0x2a8e2046⟩,
      ⟨2, 3, extendPacket0 0x61b41181⟩,
      ⟨2, 4, extendPacket0 0x2a60055⟩,
      ⟨3, 4, extendPacket0 0x2b50000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b001b, extendPacket0 0xf0007, extendPacket0 0x4830483⟩,
      ⟨extendPacket0 0xf00f9, extendPacket0 0x1b0022, extendPacket0 0x4830780⟩,
      ⟨extendPacket0 0x1b0007, extendPacket0 0xf0033, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x4114028c⟩,
      ⟨0, 2, extendPacket0 0x5010512⟩,
      ⟨0, 4, extendPacket0 0x44150512⟩,
      ⟨0, 5, extendPacket0 0x512⟩,
      ⟨1, 2, extendPacket0 0x438b0099⟩,
      ⟨1, 3, extendPacket0 0x390000⟩,
      ⟨1, 4, extendPacket0 0x2a60215⟩,
      ⟨1, 5, extendPacket0 0x99⟩,
      ⟨2, 3, extendPacket0 0x2a0000⟩,
      ⟨2, 4, extendPacket0 0x43a10000⟩,
      ⟨3, 4, extendPacket0 0x130000⟩,
      ⟨4, 5, extendPacket0 0x512⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x210021, extendPacket0 0x1000a, extendPacket0 0x44114411⟩,
      ⟨extendPacket0 0x1c0046, extendPacket0 0x36001d, extendPacket0 0x528001e⟩,
      ⟨extendPacket0 0x700e0, extendPacket0 0x390020, extendPacket0 0x9095500⟩,
      ⟨extendPacket0 0xc90005, extendPacket0 0x30036, extendPacket0 0x7800210c⟩,
      ⟨extendPacket0 0x5200a3, extendPacket0 0x8000b, extendPacket0 0x30303003⟩], [
      ⟨0, 1, extendPacket0 0x331e00b3⟩,
      ⟨0, 2, extendPacket0 0x2ca2046⟩,
      ⟨0, 3, extendPacket0 0x14753174⟩,
      ⟨0, 4, extendPacket0 0x443f058b⟩,
      ⟨0, 5, extendPacket0 0x5012039⟩,
      ⟨1, 2, extendPacket0 0x63014114⟩,
      ⟨1, 3, extendPacket0 0x28111118⟩,
      ⟨1, 4, extendPacket0 0xa2e206c⟩,
      ⟨1, 5, extendPacket0 0xf050512⟩,
      ⟨2, 3, extendPacket0 0x20a04114⟩,
      ⟨2, 4, extendPacket0 0x438b0000⟩,
      ⟨2, 5, extendPacket0 0x7cb4114⟩,
      ⟨3, 4, extendPacket0 0x39007f⟩,
      ⟨3, 5, extendPacket0 0x56d140a⟩,
      ⟨4, 5, extendPacket0 0x538⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5309 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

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

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x82, 0x79], 6, ![
    ⟨extendPacket1 0x34, extendPacket1 0x7928⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x1744⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x150⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x6980⟩,
    ⟨extendPacket1 0x82, extendPacket1 0x2422⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x2, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x9, extendPacket1 0x5050⟩,
      ⟨extendPacket1 0x21, extendPacket1 0xa, extendPacket1 0x4411⟩], [
      ⟨0, 1, extendPacket1 0x5084⟩,
      ⟨0, 3, extendPacket1 0x55⟩,
      ⟨1, 3, extendPacket1 0x145f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x18, extendPacket1 0x1c, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0xf3, extendPacket1 0x26, extendPacket1 0x606⟩,
      ⟨extendPacket1 0xf7, extendPacket1 0x2f, extendPacket1 0x1806⟩], [
      ⟨0, 1, extendPacket1 0x1420⟩,
      ⟨0, 2, extendPacket1 0x4114⟩,
      ⟨0, 3, extendPacket1 0x1027⟩,
      ⟨0, 4, extendPacket1 0x915⟩,
      ⟨0, 5, extendPacket1 0x1c82⟩,
      ⟨1, 2, extendPacket1 0x4310⟩,
      ⟨1, 3, extendPacket1 0x140a⟩,
      ⟨1, 4, extendPacket1 0x1d4a⟩,
      ⟨1, 5, extendPacket1 0x478⟩,
      ⟨2, 3, extendPacket1 0x204⟩,
      ⟨2, 4, extendPacket1 0x251⟩,
      ⟨2, 5, extendPacket1 0x251⟩,
      ⟨3, 5, extendPacket1 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x15, extendPacket1 0xb, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x1c, extendPacket1 0x15, extendPacket1 0x528⟩], [
      ⟨0, 1, extendPacket1 0x96a⟩,
      ⟨0, 2, extendPacket1 0x2a⟩,
      ⟨0, 3, extendPacket1 0x11ef⟩,
      ⟨0, 4, extendPacket1 0x2a⟩,
      ⟨1, 2, extendPacket1 0x59a⟩,
      ⟨1, 3, extendPacket1 0x140a⟩,
      ⟨1, 4, extendPacket1 0xd12⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xd, extendPacket1 0x17, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x1e, extendPacket1 0x285⟩], [
      ⟨0, 1, extendPacket1 0x55⟩,
      ⟨0, 2, extendPacket1 0x204⟩,
      ⟨0, 3, extendPacket1 0x11c5⟩,
      ⟨0, 4, extendPacket1 0x1190⟩,
      ⟨1, 3, extendPacket1 0x100d⟩,
      ⟨1, 4, extendPacket1 0x1058⟩,
      ⟨2, 3, extendPacket1 0x204⟩,
      ⟨3, 4, extendPacket1 0x1c8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5309 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5309 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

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

end Levine.ChartWalshPrice.SignedPivot4_5309

namespace Levine.ChartWalshPrice.SignedPivot4_5309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x96, 0xcb], 6, ![
    ⟨extendPacket2 0xb1, extendPacket2 0x1641⟩,
    ⟨extendPacket2 0x82, extendPacket2 0x2422⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x144⟩,
    ⟨extendPacket2 0x34, extendPacket2 0x7928⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x6980⟩,
    ⟨extendPacket2 0xd0, extendPacket2 0x5450⟩], [
    ⟨16, [
      ⟨extendPacket2 0xfe, extendPacket2 0x1a, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0xd0, extendPacket2 0x20, extendPacket2 0x5050⟩,
      ⟨extendPacket2 0xf0, extendPacket2 0x24, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xf7, extendPacket2 0x2f, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x32, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x35, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x39, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x140a⟩,
      ⟨0, 2, extendPacket2 0x1d9⟩,
      ⟨0, 3, extendPacket2 0x5c4f⟩,
      ⟨0, 4, extendPacket2 0x1586⟩,
      ⟨0, 5, extendPacket2 0x5492⟩,
      ⟨1, 2, extendPacket2 0x1a6⟩,
      ⟨1, 3, extendPacket2 0x18c⟩,
      ⟨1, 4, extendPacket2 0x1a6⟩,
      ⟨1, 5, extendPacket2 0x2a⟩,
      ⟨2, 3, extendPacket2 0x40e7⟩,
      ⟨2, 4, extendPacket2 0x904⟩,
      ⟨2, 5, extendPacket2 0x413⟩,
      ⟨3, 4, extendPacket2 0x8a2⟩,
      ⟨3, 5, extendPacket2 0x2a⟩,
      ⟨4, 5, extendPacket2 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x14, extendPacket2 0xc, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x10, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0xf9, extendPacket2 0x11, extendPacket2 0x1980⟩], [
      ⟨0, 2, extendPacket2 0x140a⟩,
      ⟨0, 3, extendPacket2 0x1c82⟩,
      ⟨0, 4, extendPacket2 0x1586⟩,
      ⟨1, 2, extendPacket2 0x2499⟩,
      ⟨1, 3, extendPacket2 0x2515⟩,
      ⟨1, 4, extendPacket2 0x2515⟩,
      ⟨2, 3, extendPacket2 0x4810⟩,
      ⟨3, 4, extendPacket2 0x4810⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x13, extendPacket2 0x7, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x7, extendPacket2 0xb, extendPacket2 0x303⟩], [
      ⟨0, 2, extendPacket2 0x201⟩,
      ⟨0, 3, extendPacket2 0x647⟩,
      ⟨1, 2, extendPacket2 0x2a⟩,
      ⟨1, 3, extendPacket2 0x413⟩,
      ⟨2, 3, extendPacket2 0x1f3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5309
