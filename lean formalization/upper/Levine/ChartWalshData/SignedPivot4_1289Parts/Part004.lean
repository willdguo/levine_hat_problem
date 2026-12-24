import Levine.ChartWalshData.SignedPivot4_1289Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1289 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1289 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1289 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1289 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x23002300d100f2, 0xd500d500320065], 6, ![
    ⟨extendPacket0 0x31003100c40031, extendPacket0 0x5501550106485501⟩,
    ⟨extendPacket0 0x8000800080008, extendPacket0 0x7f807f807f807f80⟩,
    ⟨extendPacket0 0x50005000310012, extendPacket0 0x624062455016662⟩,
    ⟨extendPacket0 0xb200b2005200f0, extendPacket0 0x1e221e2260427e64⟩,
    ⟨extendPacket0 0x84008400b00060, extendPacket0 0x68006878440670⟩,
    ⟨extendPacket0 0xc000c000c000c4, extendPacket0 0x7e307e307e300648⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31003100260008, extendPacket0 0x1000100190002, extendPacket0 0x5500550006060780⟩,
      ⟨extendPacket0 0x80008002e0023, extendPacket0 0x20002001b0005, extendPacket0 0x7f807f8001860303⟩,
      ⟨extendPacket0 0xe200e2000c002b, extendPacket0 0xc000c00230007, extendPacket0 0x1806180603300483⟩,
      ⟨extendPacket0 0x220022001b0008, extendPacket0 0x2c002c003e0002, extendPacket0 0x2222222204b00000⟩,
      ⟨extendPacket0 0x4c004c00260008, extendPacket0 0x32003200190002, extendPacket0 0x198019800000000⟩,
      ⟨extendPacket0 0x14001400260008, extendPacket0 0x34003400190002, extendPacket0 0x1818181800000000⟩,
      ⟨extendPacket0 0x25002500260008, extendPacket0 0x35003500190002, extendPacket0 0x924092400000000⟩], [
      ⟨0, 1, extendPacket0 0x5a065a0607800181⟩,
      ⟨0, 2, extendPacket0 0x7be07be07800780⟩,
      ⟨0, 3, extendPacket0 0x112c112c00000000⟩,
      ⟨0, 4, extendPacket0 0x1112111200000000⟩,
      ⟨0, 5, extendPacket0 0x112c112c06310000⟩,
      ⟨1, 2, extendPacket0 0x243924390298029e⟩,
      ⟨1, 3, extendPacket0 0x92d092d03570000⟩,
      ⟨1, 4, extendPacket0 0x1bf01bf03570000⟩,
      ⟨1, 5, extendPacket0 0x23b923b901810000⟩,
      ⟨2, 3, extendPacket0 0xa040a0400000000⟩,
      ⟨2, 4, extendPacket0 0x3e003e00000000⟩,
      ⟨2, 5, extendPacket0 0x3e003e00300000⟩,
      ⟨3, 5, extendPacket0 0x20ae20ae00300000⟩,
      ⟨4, 5, extendPacket0 0x300000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7000700080005, extendPacket0 0x19001900020029, extendPacket0 0x4b004b3300002d⟩,
      ⟨extendPacket0 0xf000f0004000d, extendPacket0 0x1b001b0021002b, extendPacket0 0x4b004b3030002d⟩,
      ⟨extendPacket0 0x7000700130005, extendPacket0 0x190019003c0029, extendPacket0 0x3300000⟩], [
      ⟨0, 1, extendPacket0 0x601060136020601⟩,
      ⟨0, 2, extendPacket0 0x780078000000780⟩,
      ⟨0, 5, extendPacket0 0x6310000⟩,
      ⟨1, 2, extendPacket0 0x528052805180540⟩,
      ⟨1, 3, extendPacket0 0x3e003e03190036⟩,
      ⟨1, 4, extendPacket0 0x48004803190000⟩,
      ⟨1, 5, extendPacket0 0x3003005e⟩,
      ⟨2, 5, extendPacket0 0x7b00000⟩,
      ⟨3, 5, extendPacket0 0x300000⟩,
      ⟨4, 5, extendPacket0 0x300000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13001300170017, extendPacket0 0x2d002d001d002d, extendPacket0 0x330033004b004b⟩,
      ⟨extendPacket0 0x1b001b001f001f, extendPacket0 0x2f002f001f002f, extendPacket0 0x330033004b004b⟩], [
      ⟨0, 1, extendPacket0 0x601060105180601⟩,
      ⟨0, 2, extendPacket0 0x780078007800780⟩,
      ⟨1, 2, extendPacket0 0x52805280601051e⟩,
      ⟨1, 3, extendPacket0 0x3e003e004e0000⟩,
      ⟨1, 5, extendPacket0 0x3e003e0000005e⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x2a002a00220039, extendPacket0 0x2e002e00380003, extendPacket0 0x10a410a466002a80⟩,
      ⟨extendPacket0 0x1c001c00f50012, extendPacket0 0x36003600050004, extendPacket0 0x2a802a842096060⟩,
      ⟨extendPacket0 0x2d002d00fd001a, extendPacket0 0x37003700070006, extendPacket0 0x2d002d240910c2⟩,
      ⟨extendPacket0 0x610061002200e2, extendPacket0 0x500050038000c, extendPacket0 0x1221122100001806⟩,
      ⟨extendPacket0 0x2a002a002200f0, extendPacket0 0x2e002e00380008, extendPacket0 0x4224⟩], [
      ⟨0, 1, extendPacket0 0x1205120565193e86⟩,
      ⟨0, 2, extendPacket0 0x3e003e07804418⟩,
      ⟨0, 3, extendPacket0 0x112c112c06015002⟩,
      ⟨0, 4, extendPacket0 0x1bf01bf06010000⟩,
      ⟨0, 5, extendPacket0 0x10ad10ad06010000⟩,
      ⟨1, 2, extendPacket0 0xa3a0a3a60012cc3⟩,
      ⟨1, 3, extendPacket0 0x181018160010a1a⟩,
      ⟨1, 4, extendPacket0 0x181018160010000⟩,
      ⟨1, 5, extendPacket0 0x60010000⟩,
      ⟨2, 3, extendPacket0 0x8ac08ac00000036⟩,
      ⟨2, 4, extendPacket0 0x296029600000000⟩,
      ⟨2, 5, extendPacket0 0x2a802a800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
