import Levine.ChartWalshData.SignedPivot3_1281Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 7 2 [0x24002400470044], 6, ![
    ⟨extendPacket5 0x11001100510011, extendPacket5 0x5501550173015501⟩,
    ⟨extendPacket5 0x52005200620022, extendPacket5 0x4032403241426742⟩,
    ⟨extendPacket5 0x48004800080008, extendPacket5 0x598059807f807f80⟩,
    ⟨extendPacket5 0x10001000200020, extendPacket5 0x54005401240124⟩,
    ⟨extendPacket5 0x34003400300030, extendPacket5 0x7908790801700170⟩,
    ⟨extendPacket5 0x40004000740074, extendPacket5 0x260026005f085f08⟩], [
    ⟨16, [
      ⟨extendPacket5 0x1000100080003, extendPacket5 0x9000900040013, extendPacket5 0x55005578000033⟩,
      ⟨extendPacket5 0xa000a0003000b, extendPacket5 0xe000e00130017, extendPacket5 0x186018611220033⟩,
      ⟨extendPacket5 0x80008000b0003, extendPacket5 0x24002400170013, extendPacket5 0x6180618000330000⟩,
      ⟨extendPacket5 0x2000200720003, extendPacket5 0x2a002a001a0013, extendPacket5 0x6006600641140000⟩,
      ⟨extendPacket5 0x9000900050003, extendPacket5 0x2d002d00290013, extendPacket5 0x55005528050000⟩], [
      ⟨0, 1, extendPacket5 0x52d9139c⟩,
      ⟨0, 2, extendPacket5 0x6010601780b0315⟩,
      ⟨0, 3, extendPacket5 0x4102410220b50000⟩,
      ⟨0, 4, extendPacket5 0x51fb0000⟩,
      ⟨0, 5, extendPacket5 0x408b408b20810000⟩,
      ⟨1, 2, extendPacket5 0x408b408b03161116⟩,
      ⟨1, 3, extendPacket5 0x41140000⟩,
      ⟨1, 4, extendPacket5 0x2381238100000000⟩,
      ⟨1, 5, extendPacket5 0x408b408b00000000⟩,
      ⟨2, 3, extendPacket5 0x1db01db0a010000⟩,
      ⟨2, 4, extendPacket5 0x340034⟩,
      ⟨2, 5, extendPacket5 0x2580258009170000⟩,
      ⟨3, 4, extendPacket5 0x23812381019f0000⟩,
      ⟨3, 5, extendPacket5 0x52005203160000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x11001100250001, extendPacket5 0x1000100210019, extendPacket5 0x5500550024090055⟩,
      ⟨extendPacket5 0x480048000d0009, extendPacket5 0x40004002d001d, extendPacket5 0x1980198002850055⟩,
      ⟨extendPacket5 0xb000b00060001, extendPacket5 0x70007003a0019, extendPacket5 0x4cb34cb306180000⟩,
      ⟨extendPacket5 0x30003000e0001, extendPacket5 0x230023003e0019, extendPacket5 0x33003320940000⟩], [
      ⟨0, 1, extendPacket5 0x7880788214c139c⟩,
      ⟨0, 2, extendPacket5 0x1f891f8923970315⟩,
      ⟨0, 3, extendPacket5 0x20b50000⟩,
      ⟨0, 4, extendPacket5 0x226e0000⟩,
      ⟨0, 5, extendPacket5 0x408b408b04880000⟩,
      ⟨1, 2, extendPacket5 0x49be49be04881144⟩,
      ⟨1, 3, extendPacket5 0x1cd0000⟩,
      ⟨1, 5, extendPacket5 0x40bf40bf02890000⟩,
      ⟨2, 3, extendPacket5 0x5230034⟩,
      ⟨2, 4, extendPacket5 0x4bc0034⟩,
      ⟨3, 4, extendPacket5 0x1cd0000⟩,
      ⟨3, 5, extendPacket5 0x1ab0000⟩,
      ⟨4, 5, extendPacket5 0x1ab0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x42004200420019, extendPacket5 0xa000a000a0005, extendPacket5 0x66006600662a80⟩,
      ⟨extendPacket5 0x250025003b002a, extendPacket5 0x11001100070006, extendPacket5 0x24092409480310c2⟩,
      ⟨extendPacket5 0x43004300280002, extendPacket5 0x30003000c000a, extendPacket5 0x33003378004242⟩,
      ⟨extendPacket5 0x49004900610031, extendPacket5 0xd000d00110009, extendPacket5 0x55005530305005⟩,
      ⟨extendPacket5 0x66006600410039, extendPacket5 0x1200120019000d, extendPacket5 0x3030303000552805⟩,
      ⟨extendPacket5 0x77007700420019, extendPacket5 0x130013000a0005, extendPacket5 0xc210c2100000000⟩,
      ⟨extendPacket5 0x24002400420019, extendPacket5 0x180018000a0005, extendPacket5 0x1818181800000000⟩], [
      ⟨0, 1, extendPacket5 0x578a578a408b43cc⟩,
      ⟨0, 2, extendPacket5 0x48034803391f1089⟩,
      ⟨0, 3, extendPacket5 0x10cd10cd32b51122⟩,
      ⟨0, 4, extendPacket5 0x2208220831c50066⟩,
      ⟨1, 2, extendPacket5 0x48154815091713ce⟩,
      ⟨1, 3, extendPacket5 0x66006640bf225a⟩,
      ⟨1, 4, extendPacket5 0x2381238101cd0000⟩,
      ⟨2, 3, extendPacket5 0x94509450a010917⟩,
      ⟨3, 4, extendPacket5 0x189018900340000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x19001900330011, extendPacket5 0x25002500030001, extendPacket5 0x2a802a8030035500⟩,
      ⟨extendPacket5 0x1a001a006a000a, extendPacket5 0x600060006000e, extendPacket5 0x19801980348010c2⟩,
      ⟨extendPacket5 0x6d006d00790022, extendPacket5 0x150015000d0002, extendPacket5 0x3480348005054242⟩,
      ⟨extendPacket5 0x2f002f004a0013, extendPacket5 0x1f001f000e000b, extendPacket5 0x483048301860303⟩,
      ⟨extendPacket5 0x1300130033001b, extendPacket5 0x2b002b0003000f, extendPacket5 0x303030300000483⟩], [
      ⟨0, 1, extendPacket5 0x11001100019f46d8⟩,
      ⟨0, 2, extendPacket5 0x4f8b4f8b351f159d⟩,
      ⟨0, 3, extendPacket5 0x19f1122⟩,
      ⟨0, 4, extendPacket5 0x5603560300000066⟩,
      ⟨0, 5, extendPacket5 0x408b408b00000000⟩,
      ⟨1, 2, extendPacket5 0x4803480305171144⟩,
      ⟨1, 3, extendPacket5 0x19f0653⟩,
      ⟨1, 4, extendPacket5 0x4102410200000000⟩,
      ⟨1, 5, extendPacket5 0x468a468a00000000⟩,
      ⟨2, 3, extendPacket5 0x189018904880000⟩,
      ⟨2, 5, extendPacket5 0xe890e8900000000⟩,
      ⟨3, 5, extendPacket5 0x601060100000000⟩,
      ⟨4, 5, extendPacket5 0x2580258000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x76007600180012, extendPacket5 0x1a001a001c0012, extendPacket5 0x66006607804422⟩,
      ⟨extendPacket5 0x670067002b0038, extendPacket5 0x1b001b001f0014, extendPacket5 0x2424242404837800⟩,
      ⟨extendPacket5 0x7d007d0016001a, extendPacket5 0x1d001d00220016, extendPacket5 0x55005500a0a08a2⟩,
      ⟨extendPacket5 0x51005100470023, extendPacket5 0x2100210023001b, extendPacket5 0x3300330009093003⟩,
      ⟨extendPacket5 0x2600260018002b, extendPacket5 0x320032001c001f, extendPacket5 0x1212121200000483⟩], [
      ⟨0, 1, extendPacket5 0x11341134031661c4⟩,
      ⟨0, 2, extendPacket5 0xf000f000e895489⟩,
      ⟨0, 3, extendPacket5 0x44004402891122⟩,
      ⟨0, 4, extendPacket5 0x3b803b8002890066⟩,
      ⟨0, 5, extendPacket5 0x2208220802890000⟩,
      ⟨1, 2, extendPacket5 0x79e391c⟩,
      ⟨1, 3, extendPacket5 0x52005201ab2409⟩,
      ⟨1, 4, extendPacket5 0x2381238101ab0000⟩,
      ⟨1, 5, extendPacket5 0x617061703160000⟩,
      ⟨2, 3, extendPacket5 0x520052000001ab⟩,
      ⟨3, 4, extendPacket5 0x2381238100000000⟩,
      ⟨4, 5, extendPacket5 0x2381238100000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1b001b00510008, extendPacket5 0xf000f00010004, extendPacket5 0x4803480333007800⟩,
      ⟨extendPacket5 0x34003400710033, extendPacket5 0x10001000090003, extendPacket5 0x7800780012213003⟩,
      ⟨extendPacket5 0x3f003f0013003b, extendPacket5 0x170017000b0007, extendPacket5 0x3003300321214803⟩], [
      ⟨0, 1, extendPacket5 0x1100110020817080⟩,
      ⟨0, 2, extendPacket5 0x5f025f0200001801⟩,
      ⟨0, 3, extendPacket5 0x1890189720a0000⟩,
      ⟨0, 4, extendPacket5 0x2381238100000000⟩,
      ⟨1, 2, extendPacket5 0x90109010000280a⟩,
      ⟨1, 3, extendPacket5 0x408b408b41200000⟩,
      ⟨1, 4, extendPacket5 0x6283628300000000⟩,
      ⟨2, 3, extendPacket5 0x901090100000000⟩,
      ⟨2, 4, extendPacket5 0x901090100000000⟩,
      ⟨2, 5, extendPacket5 0x2409240900000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x2e002e001b0028, extendPacket5 0x160016000f000c, extendPacket5 0x409240920c214c80⟩,
      ⟨extendPacket5 0x6c006c00690021, extendPacket5 0x1c001c00150011, extendPacket5 0x2094209404b04411⟩,
      ⟨extendPacket5 0x3e003e00490029, extendPacket5 0x1e001e001d0015, extendPacket5 0x6006600608910891⟩], [
      ⟨0, 1, extendPacket5 0x1cd02d8⟩,
      ⟨0, 2, extendPacket5 0x4f9d⟩,
      ⟨0, 3, extendPacket5 0x4102410200004120⟩,
      ⟨0, 4, extendPacket5 0x1cd4466⟩,
      ⟨1, 2, extendPacket5 0x18901890c000000⟩,
      ⟨1, 3, extendPacket5 0x16001601f90601⟩,
      ⟨1, 4, extendPacket5 0x2381238100000000⟩,
      ⟨2, 3, extendPacket5 0x189018904880ba9⟩,
      ⟨2, 4, extendPacket5 0xc0008bc⟩,
      ⟨3, 4, extendPacket5 0x1f90000⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 3 1281 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1281 ledger0.rates packet5 = true)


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
def block5 : Section.Block 3 1281 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281
