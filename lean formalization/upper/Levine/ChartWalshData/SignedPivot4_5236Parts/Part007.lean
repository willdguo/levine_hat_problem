import Levine.ChartWalshData.SignedPivot4_5236Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5236 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5236 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0x24], 6, ![
    ⟨extendPacket0 0xd2, extendPacket0 0x5452⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x5f08⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x1414⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2620⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x4, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x6, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x49, extendPacket0 0x16, extendPacket0 0x285⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x33, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x37, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x4cf9⟩,
      ⟨0, 2, extendPacket0 0x19f⟩,
      ⟨0, 4, extendPacket0 0x4424⟩,
      ⟨0, 5, extendPacket0 0x5051⟩,
      ⟨1, 2, extendPacket0 0x189⟩,
      ⟨1, 4, extendPacket0 0xf10⟩,
      ⟨1, 5, extendPacket0 0x198e⟩,
      ⟨2, 4, extendPacket0 0x16⟩,
      ⟨2, 5, extendPacket0 0x43⟩,
      ⟨4, 5, extendPacket0 0x16⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x43, extendPacket0 0x25, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0x27, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x652⟩,
      ⟨0, 5, extendPacket0 0x1688⟩,
      ⟨1, 2, extendPacket0 0x43⟩,
      ⟨1, 5, extendPacket0 0x1420⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x31, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x603d⟩,
      ⟨0, 5, extendPacket0 0x468c⟩,
      ⟨1, 4, extendPacket0 0x663a⟩,
      ⟨1, 5, extendPacket0 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xa5, extendPacket0 0xc, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x14, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x3c, extendPacket0 0x2a, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x35, extendPacket0 0x1122⟩,
      ⟨extendPacket0 0xd2, extendPacket0 0x1, extendPacket0 0x5050⟩,
      ⟨extendPacket0 0xda, extendPacket0 0x3, extendPacket0 0x2d0⟩,
      ⟨extendPacket0 0x77, extendPacket0 0xd, extendPacket0 0xa0a⟩], [
      ⟨0, 1, extendPacket0 0x888⟩,
      ⟨0, 2, extendPacket0 0x5004⟩,
      ⟨0, 3, extendPacket0 0x1ca⟩,
      ⟨0, 4, extendPacket0 0x54ab⟩,
      ⟨0, 5, extendPacket0 0x4af⟩,
      ⟨1, 2, extendPacket0 0x362⟩,
      ⟨1, 3, extendPacket0 0x189⟩,
      ⟨1, 4, extendPacket0 0x611⟩,
      ⟨1, 5, extendPacket0 0x15a9⟩,
      ⟨2, 3, extendPacket0 0x189⟩,
      ⟨2, 4, extendPacket0 0x43⟩,
      ⟨2, 5, extendPacket0 0x2a8⟩,
      ⟨3, 5, extendPacket0 0x2a8⟩,
      ⟨4, 5, extendPacket0 0x2a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5236 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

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

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0x6], 6, ![
    ⟨extendPacket1 0x56, extendPacket1 0xa0a⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x150⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x1544⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x2620⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x5280⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x4, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x60, extendPacket1 0x10, extendPacket1 0x1144⟩,
      ⟨extendPacket1 0x49, extendPacket1 0x1e, extendPacket1 0x285⟩], [
      ⟨1, 2, extendPacket1 0x43e3⟩,
      ⟨1, 3, extendPacket1 0x2a2⟩,
      ⟨1, 4, extendPacket1 0x13e7⟩,
      ⟨2, 3, extendPacket1 0x4a5⟩,
      ⟨2, 4, extendPacket1 0x55⟩,
      ⟨3, 4, extendPacket1 0x4a5⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x4f, extendPacket1 0x7, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x50, extendPacket1 0x18, extendPacket1 0x1414⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x19, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x1b, extendPacket1 0x186⟩,
      ⟨extendPacket1 0x91, extendPacket1 0x24, extendPacket1 0x2121⟩,
      ⟨extendPacket1 0x99, extendPacket1 0x26, extendPacket1 0xc21⟩], [
      ⟨0, 1, extendPacket1 0x3938⟩,
      ⟨0, 2, extendPacket1 0xa2a⟩,
      ⟨0, 3, extendPacket1 0xa7f⟩,
      ⟨0, 4, extendPacket1 0xa7f⟩,
      ⟨1, 2, extendPacket1 0x195⟩,
      ⟨1, 3, extendPacket1 0x7c7⟩,
      ⟨1, 4, extendPacket1 0x7c7⟩,
      ⟨1, 5, extendPacket1 0x2822⟩,
      ⟨2, 5, extendPacket1 0x792⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x21, extendPacket1 0xc, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x41, extendPacket1 0x1c, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x66, extendPacket1 0x9, extendPacket1 0x942⟩,
      ⟨extendPacket1 0x38, extendPacket1 0xa, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0x6e, extendPacket1 0xb, extendPacket1 0x10c2⟩,
      ⟨extendPacket1 0xb8, extendPacket1 0x2a, extendPacket1 0x5050⟩], [
      ⟨0, 1, extendPacket1 0x1992⟩,
      ⟨1, 2, extendPacket1 0x530⟩,
      ⟨1, 3, extendPacket1 0x530⟩,
      ⟨1, 5, extendPacket1 0x5004⟩,
      ⟨2, 3, extendPacket1 0x530⟩,
      ⟨2, 4, extendPacket1 0x4141⟩,
      ⟨3, 5, extendPacket1 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x56, extendPacket1 0x1, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x47, extendPacket1 0x5, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x6, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0xd6, extendPacket1 0x21, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0xde, extendPacket1 0x23, extendPacket1 0x2a8⟩], [
      ⟨0, 1, extendPacket1 0x26ad⟩,
      ⟨0, 2, extendPacket1 0x5f⟩,
      ⟨0, 5, extendPacket1 0xe85⟩,
      ⟨1, 2, extendPacket1 0x20f5⟩,
      ⟨1, 5, extendPacket1 0x20a0⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x17, extendPacket1 0x1d, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x1f, extendPacket1 0x483⟩,
      ⟨extendPacket1 0xcf, extendPacket1 0x27, extendPacket1 0x4c8⟩], [
      ⟨0, 1, extendPacket1 0xa⟩,
      ⟨0, 3, extendPacket1 0x2a8⟩,
      ⟨0, 4, extendPacket1 0x2a8⟩,
      ⟨0, 5, extendPacket1 0x888⟩,
      ⟨1, 2, extendPacket1 0x607⟩,
      ⟨1, 3, extendPacket1 0x7c7⟩,
      ⟨1, 4, extendPacket1 0x792⟩,
      ⟨1, 5, extendPacket1 0x882⟩,
      ⟨2, 3, extendPacket1 0x1c0⟩,
      ⟨2, 4, extendPacket1 0x1c0⟩,
      ⟨2, 5, extendPacket1 0x652⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5236 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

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

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0xc400b4, 0x580058], 6, ![
    ⟨extendPacket2 0x1900d1, extendPacket2 0x2ac16761⟩,
    ⟨extendPacket2 0xea00a2, extendPacket2 0x2a824102⟩,
    ⟨extendPacket2 0x2000a0, extendPacket2 0x1442764⟩,
    ⟨extendPacket2 0x380070, extendPacket2 0x7ed01550⟩,
    ⟨extendPacket2 0xbc0048, extendPacket2 0x20886b80⟩,
    ⟨extendPacket2 0xc800f4, extendPacket2 0x4da04b08⟩], [
    ⟨16, [
      ⟨extendPacket2 0x190048, extendPacket2 0x10010, extendPacket2 0x20c14b00⟩,
      ⟨extendPacket2 0x21004a, extendPacket2 0x90016, extendPacket2 0x44110186⟩,
      ⟨extendPacket2 0x18004b, extendPacket2 0xc001b, extendPacket2 0x61804803⟩,
      ⟨extendPacket2 0x10049, extendPacket2 0xd001d, extendPacket2 0x550285⟩,
      ⟨extendPacket2 0x4e0048, extendPacket2 0x1e0010, extendPacket2 0x1860000⟩,
      ⟨extendPacket2 0x1b0048, extendPacket2 0x270010, extendPacket2 0x4830000⟩], [
      ⟨0, 1, extendPacket2 0xbb408b⟩,
      ⟨0, 2, extendPacket2 0x204e028d⟩,
      ⟨0, 3, extendPacket2 0x644e02a8⟩,
      ⟨0, 4, extendPacket2 0x2460888⟩,
      ⟨0, 5, extendPacket2 0x26830000⟩,
      ⟨1, 2, extendPacket2 0x124019f⟩,
      ⟨1, 3, extendPacket2 0x48b408b⟩,
      ⟨1, 4, extendPacket2 0x2130888⟩,
      ⟨1, 5, extendPacket2 0x2130000⟩,
      ⟨2, 3, extendPacket2 0x44bb0025⟩,
      ⟨2, 4, extendPacket2 0x550000⟩,
      ⟨3, 4, extendPacket2 0x888⟩,
      ⟨3, 5, extendPacket2 0x48b0000⟩,
      ⟨4, 5, extendPacket2 0x21840000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa50002, extendPacket2 0x110006, extendPacket2 0xa416006⟩,
      ⟨extendPacket2 0x4f0003, extendPacket2 0x13000b, extendPacket2 0x20c13003⟩,
      ⟨extendPacket2 0x20001, extendPacket2 0x26000d, extendPacket2 0x22225005⟩,
      ⟨extendPacket2 0x1a0002, extendPacket2 0x2a0006, extendPacket2 0x8a20000⟩], [
      ⟨0, 1, extendPacket2 0xa75408b⟩,
      ⟨0, 2, extendPacket2 0x2208214f⟩,
      ⟨0, 3, extendPacket2 0x88861c4⟩,
      ⟨0, 4, extendPacket2 0x2a800000⟩,
      ⟨0, 5, extendPacket2 0x28c60000⟩,
      ⟨1, 2, extendPacket2 0x1ca019f⟩,
      ⟨1, 3, extendPacket2 0xee118f⟩,
      ⟨1, 5, extendPacket2 0x38c0000⟩,
      ⟨2, 3, extendPacket2 0x1045⟩,
      ⟨2, 5, extendPacket2 0xbb0000⟩,
      ⟨3, 5, extendPacket2 0xee0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236
