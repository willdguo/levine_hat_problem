import Levine.ChartWalshData.SignedPivot3_1281Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 7 1 [0x430031], 6, ![
    ⟨extendPacket3 0x510042, extendPacket3 0x73014066⟩,
    ⟨extendPacket3 0x340034, extendPacket3 0x79087908⟩,
    ⟨extendPacket3 0x80048, extendPacket3 0x7f805980⟩,
    ⟨extendPacket3 0x200011, extendPacket3 0x1245501⟩,
    ⟨extendPacket3 0x300030, extendPacket3 0x1700170⟩,
    ⟨extendPacket3 0x620040, extendPacket3 0x41422600⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8000a, extendPacket3 0x40005, extendPacket3 0x78000924⟩,
      ⟨extendPacket3 0x40072, extendPacket3 0x120011, extendPacket3 0x30484114⟩,
      ⟨extendPacket3 0x70004, extendPacket3 0x230012, extendPacket3 0x48484830⟩], [
      ⟨0, 1, extendPacket3 0x799c4831⟩,
      ⟨0, 2, extendPacket3 0x71140034⟩,
      ⟨0, 3, extendPacket3 0x11220000⟩,
      ⟨0, 4, extendPacket3 0x30660034⟩,
      ⟨0, 5, extendPacket3 0x41140000⟩,
      ⟨1, 2, extendPacket3 0x9170911⟩,
      ⟨1, 3, extendPacket3 0x11220000⟩,
      ⟨1, 4, extendPacket3 0x1ab0911⟩,
      ⟨1, 5, extendPacket3 0x8880000⟩,
      ⟨4, 5, extendPacket3 0x1cd0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc000e, extendPacket3 0x160017, extendPacket3 0x786006⟩,
      ⟨extendPacket3 0xf0002, extendPacket3 0x270021, extendPacket3 0x4b6006⟩,
      ⟨extendPacket3 0xb000e, extendPacket3 0x350017, extendPacket3 0x330000⟩], [
      ⟨0, 1, extendPacket3 0x19f0006⟩,
      ⟨0, 2, extendPacket3 0x6⟩,
      ⟨0, 3, extendPacket3 0x50020000⟩,
      ⟨0, 4, extendPacket3 0x1f90006⟩,
      ⟨0, 5, extendPacket3 0x6⟩,
      ⟨1, 2, extendPacket3 0x4112⟩,
      ⟨1, 3, extendPacket3 0x11220f10⟩,
      ⟨1, 4, extendPacket3 0x19f6283⟩,
      ⟨1, 5, extendPacket3 0x19f6482⟩,
      ⟨2, 3, extendPacket3 0xf10⟩,
      ⟨2, 5, extendPacket3 0x2409⟩,
      ⟨3, 5, extendPacket3 0x41200000⟩,
      ⟨4, 5, extendPacket3 0x520000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x510011, extendPacket3 0x10008, extendPacket3 0x33005500⟩,
      ⟨extendPacket3 0x6d0025, extendPacket3 0x7000a, extendPacket3 0x34802409⟩,
      ⟨extendPacket3 0x140019, extendPacket3 0xa002c, extendPacket3 0x28282a80⟩,
      ⟨extendPacket3 0x450006, extendPacket3 0xb0033, extendPacket3 0x2d1212⟩,
      ⟨extendPacket3 0x28000c, extendPacket3 0xc0036, extendPacket3 0x2a800198⟩,
      ⟨extendPacket3 0x79001b, extendPacket3 0xd000d, extendPacket3 0x5054803⟩], [
      ⟨0, 1, extendPacket3 0x10891833⟩,
      ⟨0, 2, extendPacket3 0x13974112⟩,
      ⟨0, 3, extendPacket3 0x11220633⟩,
      ⟨0, 4, extendPacket3 0x4112⟩,
      ⟨0, 5, extendPacket3 0x468a⟩,
      ⟨1, 2, extendPacket3 0xd970199⟩,
      ⟨1, 3, extendPacket3 0x11163519⟩,
      ⟨1, 4, extendPacket3 0x51a9⟩,
      ⟨1, 5, extendPacket3 0x7b1b⟩,
      ⟨2, 3, extendPacket3 0x79e0199⟩,
      ⟨2, 4, extendPacket3 0x199⟩,
      ⟨2, 5, extendPacket3 0x2208⟩,
      ⟨3, 4, extendPacket3 0x7aa⟩,
      ⟨3, 5, extendPacket3 0x2208⟩,
      ⟨4, 5, extendPacket3 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4d0076, extendPacket3 0xf0003, extendPacket3 0x2d1806⟩,
      ⟨extendPacket3 0x610067, extendPacket3 0x11000b, extendPacket3 0x30302424⟩,
      ⟨extendPacket3 0x5d006d, extendPacket3 0x17000e, extendPacket3 0x30483480⟩,
      ⟨extendPacket3 0x41002f, extendPacket3 0x19000f, extendPacket3 0x550483⟩,
      ⟨extendPacket3 0x4d0078, extendPacket3 0xf0014, extendPacket3 0x4830⟩,
      ⟨extendPacket3 0x4d0021, extendPacket3 0xf0018, extendPacket3 0x4411⟩], [
      ⟨0, 1, extendPacket3 0x39177ab0⟩,
      ⟨0, 2, extendPacket3 0x3917408b⟩,
      ⟨0, 3, extendPacket3 0x5328019f⟩,
      ⟨0, 4, extendPacket3 0x1ab4120⟩,
      ⟨1, 2, extendPacket3 0x1801⟩,
      ⟨1, 3, extendPacket3 0x10bd5603⟩,
      ⟨1, 4, extendPacket3 0x1cd4803⟩,
      ⟨2, 3, extendPacket3 0x31e0601⟩,
      ⟨2, 4, extendPacket3 0x660032⟩,
      ⟨2, 5, extendPacket3 0x2409⟩,
      ⟨3, 4, extendPacket3 0x340633⟩,
      ⟨3, 5, extendPacket3 0x40d90000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x720042, extendPacket3 0x380001, extendPacket3 0x41140066⟩,
      ⟨extendPacket3 0x550053, extendPacket3 0x130009, extendPacket3 0x3481144⟩,
      ⟨extendPacket3 0x240046, extendPacket3 0x1a0013, extendPacket3 0x4848001e⟩,
      ⟨extendPacket3 0x750063, extendPacket3 0x1b0019, extendPacket3 0xa141414⟩,
      ⟨extendPacket3 0x720015, extendPacket3 0x38001a, extendPacket3 0x528⟩], [
      ⟨0, 1, extendPacket3 0x499c40bf⟩,
      ⟨0, 3, extendPacket3 0x531c46d8⟩,
      ⟨0, 4, extendPacket3 0x5201ab⟩,
      ⟨0, 5, extendPacket3 0x41140000⟩,
      ⟨1, 3, extendPacket3 0x10bd468a⟩,
      ⟨1, 4, extendPacket3 0x341110⟩,
      ⟨3, 4, extendPacket3 0x32⟩,
      ⟨3, 5, extendPacket3 0x40ed0000⟩,
      ⟨4, 5, extendPacket3 0x340000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1c004c, extendPacket3 0xe0016, extendPacket3 0x7800078⟩,
      ⟨extendPacket3 0x180069, extendPacket3 0x1c001c, extendPacket3 0x78004b0⟩,
      ⟨extendPacket3 0x49002b, extendPacket3 0x1d001d, extendPacket3 0x550483⟩,
      ⟨extendPacket3 0x7d005d, extendPacket3 0x1f001e, extendPacket3 0x553048⟩,
      ⟨extendPacket3 0x1c001f, extendPacket3 0xe001f, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x2817393⟩,
      ⟨0, 2, extendPacket3 0x199⟩,
      ⟨0, 3, extendPacket3 0x112246d8⟩,
      ⟨0, 4, extendPacket3 0x32a0000⟩,
      ⟨1, 2, extendPacket3 0x4800000⟩,
      ⟨1, 3, extendPacket3 0x1116408b⟩,
      ⟨1, 4, extendPacket3 0x520032⟩,
      ⟨2, 4, extendPacket3 0x4800000⟩,
      ⟨3, 4, extendPacket3 0x32⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x33003e, extendPacket3 0x210007, extendPacket3 0x30036006⟩,
      ⟨extendPacket3 0x560074, extendPacket3 0x220022, extendPacket3 0x30481e00⟩,
      ⟨extendPacket3 0x27004a, extendPacket3 0x2b0025, extendPacket3 0x4b0924⟩,
      ⟨extendPacket3 0x33007e, extendPacket3 0x210027, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0x330051, extendPacket3 0x210028, extendPacket3 0x3300⟩], [
      ⟨0, 1, extendPacket3 0x319f2ab4⟩,
      ⟨0, 3, extendPacket3 0x1ab0798⟩,
      ⟨0, 4, extendPacket3 0x660000⟩,
      ⟨0, 5, extendPacket3 0x6⟩,
      ⟨1, 2, extendPacket3 0x911⟩,
      ⟨1, 3, extendPacket3 0x1ab1110⟩,
      ⟨1, 4, extendPacket3 0x660000⟩,
      ⟨1, 5, extendPacket3 0x526283⟩,
      ⟨2, 5, extendPacket3 0x2409⟩,
      ⟨3, 5, extendPacket3 0x522208⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x30048, extendPacket3 0x310004, extendPacket3 0x12211980⟩,
      ⟨extendPacket3 0x710008, extendPacket3 0x90024, extendPacket3 0x12216180⟩,
      ⟨extendPacket3 0x30034, extendPacket3 0x310002, extendPacket3 0x7800⟩], [
      ⟨0, 3, extendPacket3 0x52830000⟩,
      ⟨0, 4, extendPacket3 0x13c50000⟩,
      ⟨0, 5, extendPacket3 0x13c50000⟩,
      ⟨1, 2, extendPacket3 0x5913⟩,
      ⟨1, 3, extendPacket3 0xf10⟩,
      ⟨1, 5, extendPacket3 0x6482⟩,
      ⟨2, 3, extendPacket3 0xf10⟩,
      ⟨2, 5, extendPacket3 0x2590⟩,
      ⟨3, 4, extendPacket3 0x1ab0000⟩,
      ⟨3, 5, extendPacket3 0x41200000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1281 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1281 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1281 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281
