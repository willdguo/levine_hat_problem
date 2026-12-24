import Levine.ChartWalshData.SignedPivot5_3542Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3542 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3542 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3542 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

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

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0x66006600f400c600c500e600d70014, 0x9a009a0059003a01e9001a01fb00e8], 7, ![
    ⟨extendPacket1 0x1910191016a013100ea00b9013101a1, extendPacket1 0x334133415c8211013a82088111013311⟩,
    ⟨extendPacket1 0x1c201c20131016200b900ea01620162, extendPacket1 0x14201421101230208813a8223022302⟩,
    ⟨extendPacket1 0x1000100010001000108010001080100, extendPacket1 0x44044404440444043b8444043b844404⟩,
    ⟨extendPacket1 0x1d401d400980118011800fc00f40174, extendPacket1 0x1f481f485d903b903b9024885b083d08⟩,
    ⟨extendPacket1 0x60006000c80174017c00c0009000c0, extendPacket1 0x16001605ca03d084288232022102320⟩,
    ⟨extendPacket1 0x90009000a000c000c000a000c000a0, extendPacket1 0x22102210224023202320224023202240⟩,
    ⟨extendPacket1 0x1880188017401280120011801200188, extendPacket1 0x198019803d083bc044403b9044401980⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa200a2006a005301c50053006a00a2, extendPacket1 0x160016000500030012000300060016, extendPacket1 0x44224422180630034209300318064422⟩,
      ⟨extendPacket1 0x100010031006c0037001600370101, extendPacket1 0x25002500060018001b000a001b0021, extendPacket1 0x55005500550006184b000a0a03031111⟩,
      ⟨extendPacket1 0x24002401a901f1002a01fc00030002, extendPacket1 0x3c003c000a00210021000c00330036, extendPacket1 0x282828284c8012211980408c03030066⟩,
      ⟨extendPacket1 0x1880188009300a201c801af003a01a3, extendPacket1 0x400040001300260024000f00360037, extendPacket1 0x198019801122442210a4500518065555⟩,
      ⟨extendPacket1 0x19001901c801ac000d0019006a00a2, extendPacket1 0x4100410014003c0036002100060016, extendPacket1 0x20c120c110a46018002d2a8000000000⟩,
      ⟨extendPacket1 0xf000f006a005301c50053006a00a2, extendPacket1 0x4b004b000500030012000300060016, extendPacket1 0x4b004b000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x6b006b19aa237308880afa131c0011⟩,
      ⟨0, 2, extendPacket1 0x7550755048be00001228409f00005137⟩,
      ⟨0, 3, extendPacket1 0x3d903d94c8000000a29081303112604⟩,
      ⟨0, 4, extendPacket1 0x2208220814b700004a61000011220011⟩,
      ⟨0, 5, extendPacket1 0x332a332a0000017b08880888100d21c0⟩,
      ⟨0, 6, extendPacket1 0x30983098000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x4463446311226472009f508d18010000⟩,
      ⟨1, 3, extendPacket1 0x6b006b00003a09000012fb0a321341⟩,
      ⟨1, 4, extendPacket1 0x6b006b11222a5000000000012f0000⟩,
      ⟨1, 5, extendPacket1 0x237301ab2208031101ab⟩,
      ⟨1, 6, extendPacket1 0x6b006b000000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x88808880000457301ab009b00000000⟩,
      ⟨2, 4, extendPacket1 0x44084408043e4408009f0000080c0000⟩,
      ⟨2, 5, extendPacket1 0x440844080000017b030a0000080c4408⟩,
      ⟨3, 4, extendPacket1 0xafa0afa0000000041e3000000001341⟩,
      ⟨3, 5, extendPacket1 0x2aeb2aeb0000105900000000000023a3⟩,
      ⟨3, 6, extendPacket1 0x9480948000000000000000000000000⟩,
      ⟨4, 5, extendPacket1 0x6b006b0000040c023e0000000001ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x53005300a200290122002a003901a1, extendPacket1 0x30003001500090025001200050001, extendPacket1 0x3003300344222a80222211222a803300⟩,
      ⟨extendPacket1 0x1f101f1000b0045003a003c01a10016, extendPacket1 0x110011001b0011002d00180011000a, extendPacket1 0x12211221003324090186052822111e00⟩,
      ⟨extendPacket1 0x33003301a00016001d004a00a90015, extendPacket1 0x13001300240012003a002200150019, extendPacket1 0x2222222244440a0a02a810c208912d00⟩,
      ⟨extendPacket1 0x5300530009003f01ac000f003901a1, extendPacket1 0x30003002e001b003c002b00050001, extendPacket1 0x550483210c04c800000000⟩], [
      ⟨0, 1, extendPacket1 0x11491149103b017b00002208131c03c8⟩,
      ⟨0, 2, extendPacket1 0xb200000395000003110000⟩,
      ⟨0, 3, extendPacket1 0x14b7030923a32cfe00003c66⟩,
      ⟨0, 4, extendPacket1 0x33413341548108582a800000000021c0⟩,
      ⟨0, 5, extendPacket1 0x548100000134027200000000⟩,
      ⟨0, 6, extendPacket1 0x548100000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x5270000030a000039180000⟩,
      ⟨1, 3, extendPacket1 0xa910a91112223a300000e6d2a041fc5⟩,
      ⟨1, 4, extendPacket1 0x6b006b103b2e5c0888112222080000⟩,
      ⟨1, 5, extendPacket1 0x307300000134101200000000⟩,
      ⟨1, 6, extendPacket1 0x9480948355400000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x43e000001ab000000000000⟩,
      ⟨2, 4, extendPacket1 0xb20000009f00000b990000⟩,
      ⟨2, 5, extendPacket1 0x1ab000000000000⟩,
      ⟨2, 6, extendPacket1 0x451100000000000000000000⟩,
      ⟨3, 4, extendPacket1 0xa910a9100b20c840000053c23270c84⟩,
      ⟨3, 5, extendPacket1 0x20fa000001ab067e00000000⟩,
      ⟨3, 6, extendPacket1 0x21e300000000000000000000⟩,
      ⟨4, 5, extendPacket1 0x134000000000000⟩,
      ⟨4, 6, extendPacket1 0x9480948000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x16001600a900310053003300530003, extendPacket1 0xa000a000e00050003003300030013, extendPacket1 0xa0a0a0a089150053003330030032211⟩,
      ⟨extendPacket1 0x250025003a001801a101a101af01a0, extendPacket1 0x190019001d000c000a0041000f0024, extendPacket1 0x909090908a219803300330050052244⟩,
      ⟨extendPacket1 0x1700170002002700270033000e0001, extendPacket1 0x2f002f0035001700170033001e0025, extendPacket1 0x3030303006648030303000060060055⟩,
      ⟨extendPacket1 0x16001601ab000e0053003300530003, extendPacket1 0xa000a003f001e0003003300030013, extendPacket1 0x5501860000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1ab01ab1801122b0000000020362219⟩,
      ⟨0, 2, extendPacket1 0x3d903d91089040c030a0000100d2615⟩,
      ⟨0, 3, extendPacket1 0x2208220814b71b083281000050452604⟩,
      ⟨0, 4, extendPacket1 0x2190219180105770ab6000000002219⟩,
      ⟨0, 5, extendPacket1 0x1ab01ab103b000000000000000003d9⟩,
      ⟨0, 6, extendPacket1 0x9480948548100000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x6b006b151c400402a10000283a0000⟩,
      ⟨1, 3, extendPacket1 0x8880888112219aa000000000a320000⟩,
      ⟨1, 4, extendPacket1 0x1089000002a1315823270000⟩,
      ⟨1, 5, extendPacket1 0x6b006b307300000000328100000000⟩,
      ⟨1, 6, extendPacket1 0x355400000000306800000000⟩,
      ⟨2, 3, extendPacket1 0x48c040c01ab000000000000⟩,
      ⟨2, 4, extendPacket1 0x400409230000012f0000⟩,
      ⟨2, 6, extendPacket1 0x451100000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x219021900b20c840000000062400000⟩,
      ⟨3, 5, extendPacket1 0x2263226320fa000000000000000023a3⟩,
      ⟨3, 6, extendPacket1 0x21e300000000000000000000⟩,
      ⟨4, 5, extendPacket1 0xb200000000000000000000⟩,
      ⟨4, 6, extendPacket1 0x9480948000000000000034200000000⟩,
      ⟨5, 6, extendPacket1 0x1ab00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542
