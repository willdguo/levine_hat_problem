import Levine.ChartWalshData.SignedPivot4_797Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_797

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0x6b00260022006f], 7, ![
    ⟨extendPacket5 0xb100d100d100b1, extendPacket5 0x1101106110611101⟩,
    ⟨extendPacket5 0xcc00f20044007a, extendPacket5 0x42c8230279481882⟩,
    ⟨extendPacket5 0x7a008800880044, extendPacket5 0x18823b803b807948⟩,
    ⟨extendPacket5 0x10001000100010, extendPacket5 0x4000400040004⟩,
    ⟨extendPacket5 0xa8002400f200a8, extendPacket5 0x3bd0782823023bd0⟩,
    ⟨extendPacket5 0x60004000400060, extendPacket5 0x160013001300160⟩,
    ⟨extendPacket5 0x80008000800080, extendPacket5 0x4400440044004400⟩], [
    ⟨16, [
      ⟨extendPacket5 0xa00b2001d0024, extendPacket5 0x2c002200070024, extendPacket5 0x10c2222250282828⟩,
      ⟨extendPacket5 0x21002d0085000a, extendPacket5 0x49003d000b002a, extendPacket5 0x5054209212108a2⟩,
      ⟨extendPacket5 0x26000e009100b2, extendPacket5 0x4e003e00210032, extendPacket5 0x120c618011112222⟩,
      ⟨extendPacket5 0x28002b0004002d, extendPacket5 0x5000470022003d, extendPacket5 0x78008a2601802a8⟩,
      ⟨extendPacket5 0x890087001d0024, extendPacket5 0x59005300070024, extendPacket5 0x55090900000000⟩,
      ⟨extendPacket5 0x8e00b2001d0024, extendPacket5 0x5e002200070024, extendPacket5 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket5 0x4470120b740b0888⟩,
      ⟨0, 2, extendPacket5 0x19931122081a⟩,
      ⟨0, 3, extendPacket5 0x1122003900310000⟩,
      ⟨0, 4, extendPacket5 0x1315c3000000268⟩,
      ⟨0, 5, extendPacket5 0x108911130078⟩,
      ⟨0, 6, extendPacket5 0x4408108900000000⟩,
      ⟨1, 2, extendPacket5 0x1273331344082890⟩,
      ⟨1, 3, extendPacket5 0x461022082110081a⟩,
      ⟨1, 4, extendPacket5 0x4759663900000282⟩,
      ⟨1, 5, extendPacket5 0x1d301ab65180000⟩,
      ⟨1, 6, extendPacket5 0xe2019200000000⟩,
      ⟨2, 3, extendPacket5 0x1089019200000078⟩,
      ⟨2, 4, extendPacket5 0x9a19aa00002208⟩,
      ⟨2, 5, extendPacket5 0x1013108900000000⟩,
      ⟨2, 6, extendPacket5 0x1013108900000000⟩,
      ⟨3, 4, extendPacket5 0x3900000268⟩,
      ⟨3, 6, extendPacket5 0x4408000000000000⟩,
      ⟨4, 5, extendPacket5 0x1ab00000000⟩,
      ⟨4, 6, extendPacket5 0x4408003900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1d0024002e002e, extendPacket5 0x230010001e000e, extendPacket5 0x5280780061806180⟩,
      ⟨extendPacket5 0x1a001700190027, extendPacket5 0x24001b00250017, extendPacket5 0x10c2414108914b00⟩,
      ⟨extendPacket5 0x4009100810009, extendPacket5 0x32002100290019, extendPacket5 0x6060111111112a80⟩,
      ⟨extendPacket5 0xb200190014002e, extendPacket5 0x340025002a000e, extendPacket5 0x2222285078000000⟩], [
      ⟨0, 1, extendPacket5 0x57322159091211b0⟩,
      ⟨0, 2, extendPacket5 0x11b8115a10896410⟩,
      ⟨0, 3, extendPacket5 0x10f100311122⟩,
      ⟨0, 4, extendPacket5 0x4cc100001122⟩,
      ⟨0, 5, extendPacket5 0x4100000000⟩,
      ⟨1, 2, extendPacket5 0x26000007c8329d1⟩,
      ⟨1, 3, extendPacket5 0x9121801⟩,
      ⟨1, 4, extendPacket5 0x66e244316d9012e1⟩,
      ⟨1, 5, extendPacket5 0x131212164820000⟩,
      ⟨2, 3, extendPacket5 0x111b019a4470⟩,
      ⟨2, 4, extendPacket5 0x21c3392008886600⟩,
      ⟨2, 5, extendPacket5 0x781838019a0000⟩,
      ⟨3, 4, extendPacket5 0x443100000268⟩,
      ⟨3, 5, extendPacket5 0x310000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7008100090086, extendPacket5 0x70029002d001e, extendPacket5 0xa0a11112a801818⟩,
      ⟨extendPacket5 0x19000900b2001a, extendPacket5 0x11002d00300022, extendPacket5 0x2a80089122221980⟩,
      ⟨extendPacket5 0x1e002a002a008c, extendPacket5 0x16002e003c0034, extendPacket5 0x208a198008a20198⟩], [
      ⟨0, 1, extendPacket5 0x7810b028020000⟩,
      ⟨0, 2, extendPacket5 0x9a199302fa1122⟩,
      ⟨0, 3, extendPacket5 0x780000⟩,
      ⟨0, 4, extendPacket5 0x2068000000001122⟩,
      ⟨1, 2, extendPacket5 0xa902990224109c9⟩,
      ⟨1, 3, extendPacket5 0x20c31801⟩,
      ⟨1, 4, extendPacket5 0x220821212a8008f0⟩,
      ⟨1, 5, extendPacket5 0x1089⟩,
      ⟨2, 3, extendPacket5 0x3180078⟩,
      ⟨2, 4, extendPacket5 0x2802212102820000⟩,
      ⟨2, 5, extendPacket5 0x390000081a⟩,
      ⟨3, 4, extendPacket5 0x19a0078⟩,
      ⟨4, 5, extendPacket5 0x92⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x17001e00880085, extendPacket5 0xf00360004002d, extendPacket5 0x4848019833000909⟩,
      ⟨extendPacket5 0x900860023000f, extendPacket5 0x19003a00110047, extendPacket5 0x2850181833001089⟩,
      ⟨extendPacket5 0xe000800880028, extendPacket5 0x1e004400040050, extendPacket5 0x6018198000001980⟩], [
      ⟨0, 1, extendPacket5 0x440810b021101089⟩,
      ⟨0, 2, extendPacket5 0x12421940⟩,
      ⟨0, 3, extendPacket5 0x101b⟩,
      ⟨0, 4, extendPacket5 0x2010000010c01122⟩,
      ⟨0, 5, extendPacket5 0x141⟩,
      ⟨0, 6, extendPacket5 0x101b⟩,
      ⟨1, 2, extendPacket5 0x8f0299022410888⟩,
      ⟨1, 3, extendPacket5 0x1801⟩,
      ⟨1, 4, extendPacket5 0x64fa212122410888⟩,
      ⟨1, 6, extendPacket5 0x1801⟩,
      ⟨2, 3, extendPacket5 0x180100000139⟩,
      ⟨2, 4, extendPacket5 0x2898388b03180000⟩,
      ⟨2, 5, extendPacket5 0x19930000081a⟩,
      ⟨2, 6, extendPacket5 0x199300000139⟩,
      ⟨3, 4, extendPacket5 0x3900000000⟩,
      ⟨3, 5, extendPacket5 0x3900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd0023000d0003, extendPacket5 0x2b0003000f0033, extendPacket5 0x5028330002a81212⟩,
      ⟨extendPacket5 0x30088008c001f, extendPacket5 0x3500040026004f, extendPacket5 0x3030330002a810c2⟩,
      ⟨extendPacket5 0x140023000d0089, extendPacket5 0x3a0003000f0059, extendPacket5 0x60180000000002d0⟩], [
      ⟨0, 1, extendPacket5 0x440832b8019a0000⟩,
      ⟨0, 2, extendPacket5 0x112202821122⟩,
      ⟨0, 3, extendPacket5 0x780000⟩,
      ⟨0, 4, extendPacket5 0x2010000000001122⟩,
      ⟨0, 5, extendPacket5 0x1e20000⟩,
      ⟨1, 2, extendPacket5 0x10f1031000000092⟩,
      ⟨1, 3, extendPacket5 0xe200000049101b⟩,
      ⟨1, 4, extendPacket5 0x64fa2121000002fa⟩,
      ⟨1, 5, extendPacket5 0xe200000049101b⟩,
      ⟨1, 6, extendPacket5 0x101b⟩,
      ⟨2, 3, extendPacket5 0x1089000002820000⟩,
      ⟨2, 4, extendPacket5 0x3099212100000141⟩,
      ⟨2, 5, extendPacket5 0x78000002820000⟩,
      ⟨3, 4, extendPacket5 0x2010000000000210⟩,
      ⟨3, 5, extendPacket5 0x78000000000000⟩,
      ⟨4, 5, extendPacket5 0xe2000000000210⟩,
      ⟨4, 6, extendPacket5 0x210⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4c00070027008f, extendPacket5 0x42001300330007, extendPacket5 0x4c8004b090920c1⟩,
      ⟨extendPacket5 0x87008f00150019, extendPacket5 0x47001700430011, extendPacket5 0x4b004b090920c1⟩,
      ⟨extendPacket5 0x2f00070027008f, extendPacket5 0x57001300330007, extendPacket5 0x483000000000000⟩], [
      ⟨0, 1, extendPacket5 0x552a10b011220139⟩,
      ⟨0, 2, extendPacket5 0x11b80041115a1063⟩,
      ⟨0, 4, extendPacket5 0x106b000000491063⟩,
      ⟨0, 5, extendPacket5 0x490000⟩,
      ⟨0, 6, extendPacket5 0x4408000000490000⟩,
      ⟨1, 2, extendPacket5 0x54f93003124231d0⟩,
      ⟨1, 4, extendPacket5 0x45a321210bd91089⟩,
      ⟨1, 5, extendPacket5 0x96a0000⟩,
      ⟨1, 6, extendPacket5 0x95b0000⟩,
      ⟨2, 4, extendPacket5 0x1122211800002060⟩,
      ⟨2, 6, extendPacket5 0x4408000000000000⟩,
      ⟨4, 6, extendPacket5 0x4408000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_797
