import Levine.ChartWalshData.SignedPivot3_1145Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x4f004f00660064], 6, ![
    ⟨extendPacket4 0x71007100710071, extendPacket4 0x4c614c614c614c61⟩,
    ⟨extendPacket4 0x42004200420012, extendPacket4 0x7e227e227e226652⟩,
    ⟨extendPacket4 0x54005400680068, extendPacket4 0x6008600866806680⟩,
    ⟨extendPacket4 0x20002000100010, extendPacket4 0x144014400340034⟩,
    ⟨extendPacket4 0x30003000540054, extendPacket4 0x170017060086008⟩,
    ⟨extendPacket4 0x68006800600060, extendPacket4 0x6680668019001900⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2a002a00680011, extendPacket4 0x22002200040021, extendPacket4 0x8a208a266001441⟩,
      ⟨extendPacket4 0x1c001c00110003, extendPacket4 0x2c002c00210023, extendPacket4 0x348034841410303⟩,
      ⟨extendPacket4 0x1a001a00080008, extendPacket4 0x32003200240024, extendPacket4 0x942094207800780⟩,
      ⟨extendPacket4 0xc000c001e001a, extendPacket4 0x34003400360026, extendPacket4 0x780078208a10c2⟩,
      ⟨extendPacket4 0x9000900170011, extendPacket4 0x390039003b0021, extendPacket4 0x2d002d0004b0000⟩], [
      ⟨0, 1, extendPacket4 0x6540654334b0043⟩,
      ⟨0, 2, extendPacket4 0x6600664b0a0642⟩,
      ⟨0, 3, extendPacket4 0x172017200410000⟩,
      ⟨0, 4, extendPacket4 0xd940d9420cb0000⟩,
      ⟨0, 5, extendPacket4 0x4b004b0550a1100⟩,
      ⟨1, 2, extendPacket4 0x2b102b1208a0282⟩,
      ⟨1, 3, extendPacket4 0x23492349208a0000⟩,
      ⟨1, 4, extendPacket4 0x246f246f00000000⟩,
      ⟨1, 5, extendPacket4 0x4b004b022081100⟩,
      ⟨2, 3, extendPacket4 0x21cb21cb00000000⟩,
      ⟨2, 4, extendPacket4 0x20b920b9208a0000⟩,
      ⟨2, 5, extendPacket4 0x9031100⟩,
      ⟨3, 4, extendPacket4 0x1720172208a0000⟩,
      ⟨3, 5, extendPacket4 0x282028200000000⟩,
      ⟨4, 5, extendPacket4 0x282028200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x13001300190012, extendPacket4 0xb000b00050002, extendPacket4 0x30303032a802442⟩,
      ⟨extendPacket4 0x15001500160019, extendPacket4 0x15001500120005, extendPacket4 0x2d002d001e0020c1⟩,
      ⟨extendPacket4 0x190019000f000b, extendPacket4 0x21002100170007, extendPacket4 0x2a802a8034800483⟩,
      ⟨extendPacket4 0xf000f00190012, extendPacket4 0x27002700050002, extendPacket4 0x483048300000000⟩], [
      ⟨0, 1, extendPacket4 0x605460547800224b⟩,
      ⟨0, 2, extendPacket4 0x685768570f020642⟩,
      ⟨0, 3, extendPacket4 0x141014100000000⟩,
      ⟨0, 4, extendPacket4 0x942094269020000⟩,
      ⟨0, 5, extendPacket4 0x803080300000000⟩,
      ⟨1, 2, extendPacket4 0x628362831380208a⟩,
      ⟨1, 3, extendPacket4 0x3c303c300000000⟩,
      ⟨1, 4, extendPacket4 0x2409240960010000⟩,
      ⟨1, 5, extendPacket4 0x268b268b00000000⟩,
      ⟨2, 3, extendPacket4 0x141014100000000⟩,
      ⟨2, 4, extendPacket4 0x2820000⟩,
      ⟨2, 5, extendPacket4 0x282028200000000⟩,
      ⟨3, 4, extendPacket4 0x141014100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1600160009001b, extendPacket4 0x60006000d000f, extendPacket4 0x140a140a0a144803⟩,
      ⟨extendPacket4 0x5000500060001, extendPacket4 0xd000d001a0029, extendPacket4 0x52805280a145005⟩,
      ⟨extendPacket4 0x300030009000a, extendPacket4 0x130013000d002e, extendPacket4 0x1122112200001806⟩], [
      ⟨0, 1, extendPacket4 0x540a540a0d804b3b⟩,
      ⟨0, 2, extendPacket4 0x40de40de0f024b4b⟩,
      ⟨0, 3, extendPacket4 0x5c205c200140016⟩,
      ⟨0, 4, extendPacket4 0x5c205c209240000⟩,
      ⟨0, 5, extendPacket4 0x58c9⟩,
      ⟨1, 2, extendPacket4 0x50ba50ba06010055⟩,
      ⟨1, 3, extendPacket4 0x21f821f800140025⟩,
      ⟨1, 4, extendPacket4 0x14e714e702a50000⟩,
      ⟨1, 5, extendPacket4 0x1842⟩,
      ⟨2, 3, extendPacket4 0x21cb21cb00140016⟩,
      ⟨2, 5, extendPacket4 0x1801⟩,
      ⟨3, 4, extendPacket4 0x141014100140000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x60006001f0002, extendPacket4 0x1e001e001f000a, extendPacket4 0x18061806004b2244⟩,
      ⟨extendPacket4 0xa000a00070009, extendPacket4 0x2a002a0033000d, extendPacket4 0x18061806004b2244⟩], [
      ⟨0, 1, extendPacket4 0x66002278⟩,
      ⟨0, 2, extendPacket4 0x856085606670000⟩,
      ⟨0, 3, extendPacket4 0x172017200410016⟩,
      ⟨0, 4, extendPacket4 0x942094260260000⟩,
      ⟨0, 5, extendPacket4 0x856085600410000⟩,
      ⟨1, 2, extendPacket4 0x10021002242e225d⟩,
      ⟨1, 3, extendPacket4 0x208a0025⟩,
      ⟨1, 4, extendPacket4 0x1002100262a40000⟩,
      ⟨1, 5, extendPacket4 0x10021002208a0000⟩,
      ⟨2, 3, extendPacket4 0x55005500000016⟩,
      ⟨2, 4, extendPacket4 0x22080000⟩,
      ⟨3, 4, extendPacket4 0x660066208a0000⟩,
      ⟨3, 5, extendPacket4 0x55005500000000⟩,
      ⟨4, 5, extendPacket4 0x208a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145
