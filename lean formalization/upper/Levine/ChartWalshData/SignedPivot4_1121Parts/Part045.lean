import Levine.ChartWalshData.SignedPivot4_1121Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 2 0

def packet7 : Section.Packet :=
  ⟨2, masks 8 2 [0x2f002f00a30021], 7, ![
    ⟨extendPacket7 0x31003100310052, extendPacket7 0x5501550155016342⟩,
    ⟨extendPacket7 0xf200f200e400c4, extendPacket7 0x6902690277187748⟩,
    ⟨extendPacket7 0x64006400080008, extendPacket7 0x7d087d087f807f80⟩,
    ⟨extendPacket7 0x10001000100010, extendPacket7 0x4000400040004⟩,
    ⟨extendPacket7 0x80008000720031, extendPacket7 0xa100a1063125501⟩,
    ⟨extendPacket7 0x40004000400040, extendPacket7 0x520052005200520⟩,
    ⟨extendPacket7 0xa800a800a00080, extendPacket7 0x75c075c00a400a10⟩], [
    ⟨16, [
      ⟨extendPacket7 0x31003100960021, extendPacket7 0x1000100120018, extendPacket7 0x55005500140a0505⟩,
      ⟨extendPacket7 0x21002100a70029, extendPacket7 0x900090013001c, extendPacket7 0x5050505410a0285⟩,
      ⟨extendPacket7 0x45004500220002, extendPacket7 0xd000d00380029, extendPacket7 0x2805280544220606⟩,
      ⟨extendPacket7 0x1600160013000a, extendPacket7 0x1600160039002d, extendPacket7 0xa0a0a0a11220186⟩,
      ⟨extendPacket7 0x61006100960021, extendPacket7 0x29002900120018, extendPacket7 0x5005500500000000⟩,
      ⟨extendPacket7 0x5000500960021, extendPacket7 0x2d002d00120018, extendPacket7 0x2d002d00000000⟩,
      ⟨extendPacket7 0x22002200960021, extendPacket7 0x3a003a00120018, extendPacket7 0x2222222200000000⟩], [
      ⟨0, 1, extendPacket7 0x25482548551a0000⟩,
      ⟨0, 2, extendPacket7 0x81a081a0000029a⟩,
      ⟨0, 3, extendPacket7 0x5500550055000000⟩,
      ⟨0, 4, extendPacket7 0x5180798⟩,
      ⟨0, 5, extendPacket7 0x1122112244220000⟩,
      ⟨1, 2, extendPacket7 0x293b293b00000000⟩,
      ⟨1, 3, extendPacket7 0x16b016b00000000⟩,
      ⟨1, 4, extendPacket7 0x2121212100000502⟩,
      ⟨1, 5, extendPacket7 0x6c726c7210930502⟩,
      ⟨2, 3, extendPacket7 0x16b016b00000000⟩,
      ⟨2, 4, extendPacket7 0xa0a0a0a000001ab⟩,
      ⟨2, 5, extendPacket7 0x16b016b0000029a⟩,
      ⟨3, 4, extendPacket7 0xa0a0a0a00000000⟩,
      ⟨4, 5, extendPacket7 0xb610b6105180000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x96009600310008, extendPacket7 0x6000600010004, extendPacket7 0x140a140a55006600⟩,
      ⟨extendPacket7 0xa700a700080012, extendPacket7 0x7000700040021, extendPacket7 0x410a410a66006600⟩,
      ⟨extendPacket7 0x6000600030008, extendPacket7 0x1e001e00310004, extendPacket7 0x618061833000000⟩,
      ⟨extendPacket7 0x3000300310008, extendPacket7 0x33003300010004, extendPacket7 0x3333333300000000⟩,
      ⟨extendPacket7 0x99009900310008, extendPacket7 0x41004100010004, extendPacket7 0x20c120c100000000⟩,
      ⟨extendPacket7 0xf000f00310008, extendPacket7 0x47004700010004, extendPacket7 0x4b004b00000000⟩,
      ⟨extendPacket7 0x2b002b00310008, extendPacket7 0x63006300010004, extendPacket7 0x40a140a100000000⟩], [
      ⟨0, 1, extendPacket7 0x293b293b22400000⟩,
      ⟨0, 2, extendPacket7 0x5973597344226330⟩,
      ⟨0, 3, extendPacket7 0x502050200000000⟩,
      ⟨0, 4, extendPacket7 0x175b175b14200000⟩,
      ⟨0, 5, extendPacket7 0x5002500200006799⟩,
      ⟨0, 6, extendPacket7 0x6001600100000000⟩,
      ⟨1, 2, extendPacket7 0x502050222400502⟩,
      ⟨1, 4, extendPacket7 0x204a204a22400000⟩,
      ⟨1, 5, extendPacket7 0x204a204a32d30502⟩,
      ⟨1, 6, extendPacket7 0x24e324e300000000⟩,
      ⟨2, 3, extendPacket7 0x16b016b00000000⟩,
      ⟨2, 4, extendPacket7 0x37b037b00000000⟩,
      ⟨2, 6, extendPacket7 0x16b016b00000000⟩,
      ⟨3, 4, extendPacket7 0x210021000000000⟩,
      ⟨4, 5, extendPacket7 0x37b037b05180000⟩,
      ⟨5, 6, extendPacket7 0x1ab01ab00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x24002400210018, extendPacket7 0x2400240009000c, extendPacket7 0x2828282855001980⟩,
      ⟨extendPacket7 0x1500150018001a, extendPacket7 0x250025000c0025, extendPacket7 0x2828282819801980⟩,
      ⟨extendPacket7 0x240024000b0018, extendPacket7 0x2400240035000c, extendPacket7 0x4c800000⟩], [
      ⟨0, 1, extendPacket7 0x2548254800001420⟩,
      ⟨0, 2, extendPacket7 0x81a081a5dc00890⟩,
      ⟨0, 3, extendPacket7 0x442201e1⟩,
      ⟨0, 4, extendPacket7 0x41200000⟩,
      ⟨0, 5, extendPacket7 0x4120412055000548⟩,
      ⟨1, 3, extendPacket7 0x10c3⟩,
      ⟨1, 5, extendPacket7 0x45494549109310c3⟩,
      ⟨2, 3, extendPacket7 0x8c00890⟩,
      ⟨2, 4, extendPacket7 0x8c00000⟩,
      ⟨2, 5, extendPacket7 0x8c00890⟩,
      ⟨4, 5, extendPacket7 0x5180000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
