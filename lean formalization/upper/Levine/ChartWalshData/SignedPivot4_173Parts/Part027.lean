import Levine.ChartWalshData.SignedPivot4_173Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot4_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x82008200070083], 7, ![
    ⟨extendPacket3 0x310031005500b1, extendPacket3 0x554155412c495b41⟩,
    ⟨extendPacket3 0x64006400b60064, extendPacket3 0x79087908100a7908⟩,
    ⟨extendPacket3 0x8000800880008, extendPacket3 0x7f807f8071807f80⟩,
    ⟨extendPacket3 0x10001000100010, extendPacket3 0x4000400040004⟩,
    ⟨extendPacket3 0x20002000200020, extendPacket3 0x10001000100010⟩,
    ⟨extendPacket3 0x40004000400040, extendPacket3 0x160016001600160⟩,
    ⟨extendPacket3 0xd200d2008000d2, extendPacket3 0x690269020e006902⟩], [
    ⟨16, [
      ⟨extendPacket3 0x390039003e00b9, extendPacket3 0x5000500060005, extendPacket3 0x2a802a80208a20c1⟩,
      ⟨extendPacket3 0x21002100150028, extendPacket3 0x9000900210014, extendPacket3 0x550055002d005280⟩,
      ⟨extendPacket3 0x280028003600e1, extendPacket3 0x14001400420029, extendPacket3 0x7800780140a1221⟩,
      ⟨extendPacket3 0x1d001d00080034, extendPacket3 0x2700270044002a, extendPacket3 0x5028502819806060⟩,
      ⟨extendPacket3 0x50005003e00b9, extendPacket3 0x2b002b00060005, extendPacket3 0x2828282800000000⟩], [
      ⟨0, 1, extendPacket3 0x5da25da226804120⟩,
      ⟨0, 2, extendPacket3 0x5ee85ee82b4a73c3⟩,
      ⟨0, 3, extendPacket3 0x54e254e200005349⟩,
      ⟨0, 4, extendPacket3 0x52a052a00005328⟩,
      ⟨0, 5, extendPacket3 0x500250022c8a5a69⟩,
      ⟨0, 6, extendPacket3 0xc000000⟩,
      ⟨1, 2, extendPacket3 0x2d2a2d2a10822121⟩,
      ⟨1, 3, extendPacket3 0x29ab29ab00002121⟩,
      ⟨1, 5, extendPacket3 0x2800280010892860⟩,
      ⟨1, 6, extendPacket3 0xb0000⟩,
      ⟨2, 4, extendPacket3 0x2800280000001ab⟩,
      ⟨2, 5, extendPacket3 0x61006111430000⟩,
      ⟨2, 6, extendPacket3 0x1a00000⟩,
      ⟨3, 5, extendPacket3 0x61006100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x31003100880018, extendPacket3 0x100010004000c, extendPacket3 0x1441144161802a80⟩,
      ⟨extendPacket3 0x80008002b0024, extendPacket3 0x4000400270022, extendPacket3 0x7800780040a12828⟩,
      ⟨extendPacket3 0x24002400e8002c, extendPacket3 0x22002200340026, extendPacket3 0x48484848606002a8⟩,
      ⟨extendPacket3 0x15001500eb0018, extendPacket3 0x2300230047000c, extendPacket3 0x2409240941410000⟩], [
      ⟨0, 1, extendPacket3 0x652b652b00000bc0⟩,
      ⟨0, 2, extendPacket3 0x5002500201a00920⟩,
      ⟨0, 3, extendPacket3 0xa0a⟩,
      ⟨0, 4, extendPacket3 0x208a0000⟩,
      ⟨0, 5, extendPacket3 0x5549554920eb0a0a⟩,
      ⟨0, 6, extendPacket3 0x610000⟩,
      ⟨1, 2, extendPacket3 0x2800280001a0208a⟩,
      ⟨1, 3, extendPacket3 0x2121⟩,
      ⟨1, 4, extendPacket3 0x10890000⟩,
      ⟨1, 5, extendPacket3 0x3943394310e82140⟩,
      ⟨2, 3, extendPacket3 0x1ab⟩,
      ⟨2, 4, extendPacket3 0x50020000⟩,
      ⟨2, 5, extendPacket3 0x108201ab⟩,
      ⟨2, 6, extendPacket3 0x41200000⟩,
      ⟨4, 5, extendPacket3 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x110011002e00e9, extendPacket3 0x110011000e002d, extendPacket3 0x14411441208a2121⟩,
      ⟨extendPacket3 0x19001900050004, extendPacket3 0x15001500290032, extendPacket3 0x20c120c12d002828⟩,
      ⟨extendPacket3 0xd000d00260007, extendPacket3 0x2f002f004a0043, extendPacket3 0x10891089140a0909⟩,
      ⟨extendPacket3 0x350035001800e9, extendPacket3 0x330033004c002d, extendPacket3 0x2409240919800000⟩], [
      ⟨0, 1, extendPacket3 0x15c215c2268020eb⟩,
      ⟨0, 2, extendPacket3 0x112211222b4a0061⟩,
      ⟨0, 3, extendPacket3 0x1089108900000061⟩,
      ⟨0, 4, extendPacket3 0x10891089000008ea⟩,
      ⟨0, 5, extendPacket3 0x140814082c8a01ab⟩,
      ⟨0, 6, extendPacket3 0xc0019a9⟩,
      ⟨1, 2, extendPacket3 0x208a208a10822121⟩,
      ⟨1, 3, extendPacket3 0x1ab01ab00002121⟩,
      ⟨1, 4, extendPacket3 0x1ab01ab0000208a⟩,
      ⟨1, 5, extendPacket3 0x21402140108908ea⟩,
      ⟨1, 6, extendPacket3 0xb1089⟩,
      ⟨2, 3, extendPacket3 0x1ab01ab00000000⟩,
      ⟨2, 4, extendPacket3 0x1ab01ab00000000⟩,
      ⟨2, 5, extendPacket3 0x1ca01ca11430061⟩,
      ⟨2, 6, extendPacket3 0x1a00000⟩,
      ⟨3, 5, extendPacket3 0x61⟩,
      ⟨4, 5, extendPacket3 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x290029001e0008, extendPacket3 0xd000d00160004, extendPacket3 0x2a802a80410a5500⟩,
      ⟨extendPacket3 0x340034003b00ed, extendPacket3 0x2a002a002f001f, extendPacket3 0x282828284c805500⟩,
      ⟨extendPacket3 0x3c003c00160008, extendPacket3 0x2e002e00520004, extendPacket3 0x2a802a8140a0000⟩,
      ⟨extendPacket3 0x29002900280008, extendPacket3 0xd000d00540004, extendPacket3 0x19800000⟩], [
      ⟨0, 1, extendPacket3 0x25a025a02a8073a2⟩,
      ⟨0, 2, extendPacket3 0xbc00bc0468a240a⟩,
      ⟨0, 3, extendPacket3 0xc005002⟩,
      ⟨0, 4, extendPacket3 0xc005002⟩,
      ⟨0, 5, extendPacket3 0xc000000⟩,
      ⟨0, 6, extendPacket3 0xc000000⟩,
      ⟨1, 2, extendPacket3 0x2faa2faa31a30601⟩,
      ⟨1, 5, extendPacket3 0x2800280000000000⟩,
      ⟨1, 6, extendPacket3 0xb0000⟩,
      ⟨2, 3, extendPacket3 0x4080052b⟩,
      ⟨2, 4, extendPacket3 0x4080052b⟩,
      ⟨2, 5, extendPacket3 0x2e102e140800000⟩,
      ⟨2, 6, extendPacket3 0x1a00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18001800e30038, extendPacket3 0xc000c0003001c, extendPacket3 0x780078014410780⟩,
      ⟨extendPacket3 0x2c002c00ed003c, extendPacket3 0x260026001d002e, extendPacket3 0x780078014410780⟩], [
      ⟨0, 1, extendPacket3 0x4e004e026e102e0⟩,
      ⟨0, 2, extendPacket3 0x66b0000⟩,
      ⟨0, 3, extendPacket3 0x52a052a066b0000⟩,
      ⟨0, 4, extendPacket3 0x66b032a⟩,
      ⟨0, 5, extendPacket3 0x1408140800000a0a⟩,
      ⟨1, 2, extendPacket3 0x280028030080480⟩,
      ⟨1, 3, extendPacket3 0x10890000⟩,
      ⟨1, 4, extendPacket3 0x10890000⟩,
      ⟨1, 5, extendPacket3 0x1143114300000941⟩,
      ⟨2, 3, extendPacket3 0x280028000000000⟩,
      ⟨2, 4, extendPacket3 0x480⟩,
      ⟨2, 5, extendPacket3 0x280028000000480⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_173
