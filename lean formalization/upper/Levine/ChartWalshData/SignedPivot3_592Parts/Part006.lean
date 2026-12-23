import Levine.ChartWalshData.SignedPivot3_592Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x170017007f001800560031003c0024], 6, ![
    ⟨extendPacket2 0x510051005900590051004200590051, extendPacket2 0x7b017b01048104817b01482604817b01⟩,
    ⟨extendPacket2 0x5200520022002200620034002a0052, extendPacket2 0x48324832672267224962792818a24832⟩,
    ⟨extendPacket2 0x80008003c003c00080008003c0008, extendPacket2 0x7f807f8006a806a87f807f8006a87f80⟩,
    ⟨extendPacket2 0x600060006000600020005100680010, extendPacket2 0x2f042f042f042f0401447b0150840014⟩,
    ⟨extendPacket2 0x340034007800780034007000700034, extendPacket2 0x792879285090509079282f102f107928⟩,
    ⟨extendPacket2 0x400040004800400070004000400040, extendPacket2 0x2e402e4051c02e402f102e402e402e40⟩], [
    ⟨16, [
      ⟨extendPacket2 0x5200520011003c0008001300310052, extendPacket2 0x20002002100040004000900090002, extendPacket2 0x48304830144102a83300030350054830⟩,
      ⟨extendPacket2 0x300030056001e0013000e000e0003, extendPacket2 0x3000300260006000b0017001e0003, extendPacket2 0x3030303304861800303411460060330⟩,
      ⟨extendPacket2 0x80008000f00050056002100560008, extendPacket2 0x400040027000d0012001800260004, extendPacket2 0x19801980004b21213048441130481e00⟩,
      ⟨extendPacket2 0x3100310012001d00070002000f0011, extendPacket2 0x90009003200150013002100270021, extendPacket2 0x5005500522224209004b0606004b5500⟩,
      ⟨extendPacket2 0x3c003c000c003c0008001300310052, extendPacket2 0x140014003400040004000900090002, extendPacket2 0x2a802a8066000000000000000000000⟩,
      ⟨extendPacket2 0x600060011003c0008001300310052, extendPacket2 0x1a001a002100040004000900090002, extendPacket2 0x1e001e000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x4aab4aab019f631c2208411404734b34⟩,
      ⟨0, 2, extendPacket2 0x124c124c040f002a331e445d02fd1842⟩,
      ⟨0, 3, extendPacket2 0x518f518f000000990bd3408b508d0000⟩,
      ⟨0, 4, extendPacket2 0xa200a201486044f318f01b5068e0000⟩,
      ⟨0, 5, extendPacket2 0x5900000000000060459578a⟩,
      ⟨1, 2, extendPacket2 0x9680968222200000000000014d00000⟩,
      ⟨1, 3, extendPacket2 0x19f019f00002140089b000050a70000⟩,
      ⟨1, 4, extendPacket2 0x97a097a31e346a0111601b3008f0000⟩,
      ⟨1, 5, extendPacket2 0x42500000000000010060000⟩,
      ⟨2, 3, extendPacket2 0xb30000034842760000⟩,
      ⟨2, 4, extendPacket2 0x18d018d10a3002a0000145906010000⟩,
      ⟨2, 5, extendPacket2 0xf300000000060106010601⟩,
      ⟨3, 4, extendPacket2 0x18d018d0000000000001459620c0000⟩,
      ⟨4, 5, extendPacket2 0x14600000000000022080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe000e003c0019003c003c00160013, extendPacket2 0x1e001e00040021001400060006000b, extendPacket2 0x208a208a02a80a4102a802a80a0a3300⟩,
      ⟨extendPacket2 0x1a001a001e00070014001b00030018, extendPacket2 0x260026000600270018000d0013000c, extendPacket2 0x8a208a261800303606040a103031980⟩,
      ⟨extendPacket2 0x1400140005001a001c001d00150019, extendPacket2 0x380038000d0032001c001e00150025, extendPacket2 0x282828282121112204c8420909092a80⟩,
      ⟨extendPacket2 0xe000e001d00040012003c00160013, extendPacket2 0x1e001e00150034002200060006000b, extendPacket2 0x420918606600000000000000⟩], [
      ⟨0, 1, extendPacket2 0x21402140631c473f603840a108f73308⟩,
      ⟨0, 2, extendPacket2 0x21402140002a00b3030e019902fd37c8⟩,
      ⟨0, 3, extendPacket2 0x1c821c8200d90c926012019900002b4a⟩,
      ⟨0, 4, extendPacket2 0x9420942040f44c4633640a100000000⟩,
      ⟨0, 5, extendPacket2 0x258425840000024e2208000000002f8a⟩,
      ⟨1, 2, extendPacket2 0x9680968000000b3054902d1008f0000⟩,
      ⟨1, 3, extendPacket2 0x2a002a21400c21000002fb00000000⟩,
      ⟨1, 4, extendPacket2 0x2a002a46a016a20000002a09420000⟩,
      ⟨1, 5, extendPacket2 0x2a002a00000a204385000000000000⟩,
      ⟨2, 3, extendPacket2 0x1089108900f309f10490079800000189⟩,
      ⟨2, 4, extendPacket2 0x18d018d002a10a30525034803480000⟩,
      ⟨2, 5, extendPacket2 0x18d018d00000264050f000000000189⟩,
      ⟨3, 4, extendPacket2 0x942002a054900000000⟩,
      ⟨4, 5, extendPacket2 0x2a002a0000024e0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x50005001b000200210015002a000b, extendPacket2 0x190019000b002a0021001a00020007, extendPacket2 0x2d002d442200664411282808a24422⟩,
      ⟨extendPacket2 0xd000d0021001c001d0019001b0012, extendPacket2 0x1d001d0011002c0035002c000b0022, extendPacket2 0x2d002d4411052842092a8008a24422⟩,
      ⟨extendPacket2 0x50005000300010006000c002a000b, extendPacket2 0x19001900130039003a003600020007, extendPacket2 0x330505061802a800000000⟩,
      ⟨extendPacket2 0x50005001b001f00210015002a000b, extendPacket2 0x190019000b003f0021001a00020007, extendPacket2 0x4b0000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x54902d712180000187e002a⟩,
      ⟨0, 2, extendPacket2 0x54905490000044f471503480000424a⟩,
      ⟨0, 3, extendPacket2 0x15c015c0059001060a0a000014d00000⟩,
      ⟨0, 4, extendPacket2 0x408b096800000000⟩,
      ⟨0, 5, extendPacket2 0x24e41140a200000468a⟩,
      ⟨1, 2, extendPacket2 0x3fb05492af90000002a⟩,
      ⟨1, 3, extendPacket2 0x4052084408b1002a08520000⟩,
      ⟨1, 4, extendPacket2 0x4477062b1089222200000000⟩,
      ⟨1, 5, extendPacket2 0xa20417822080000002a⟩,
      ⟨2, 3, extendPacket2 0x1104110400f300000549079804730000⟩,
      ⟨2, 4, extendPacket2 0x2a002a0000002a050f13c100000000⟩,
      ⟨2, 5, extendPacket2 0x2640000000000000601⟩,
      ⟨3, 4, extendPacket2 0x106002a15c000000000⟩,
      ⟨3, 5, extendPacket2 0x1d9000000000000⟩,
      ⟨4, 5, extendPacket2 0x24e01b5000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb000b0018001b001b0008003c001b, extendPacket2 0x700070018000b000f00040004000f, extendPacket2 0x442244221e00442204831e0002a808a2⟩,
      ⟨extendPacket2 0x12001200060021000f0006000d001a, extendPacket2 0x220022001e001100170013000d0026, extendPacket2 0x442244221e00441104831e0002a808a2⟩,
      ⟨extendPacket2 0xb000b00180003001b0008003c001b, extendPacket2 0x7000700180013000f00040004000f, extendPacket2 0x330000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x2a002a41140549113c1110102c002a⟩,
      ⟨0, 2, extendPacket2 0x424e424e04d6000000000601025804c0⟩,
      ⟨0, 3, extendPacket2 0x59005d0089b000014d00942⟩,
      ⟨0, 4, extendPacket2 0x4484000001b5096800000000⟩,
      ⟨0, 5, extendPacket2 0x468a468a000000000000000000000d82⟩,
      ⟨1, 2, extendPacket2 0x2a002a0391000000001e5300000000⟩,
      ⟨1, 3, extendPacket2 0xc214012089b00000000002a⟩,
      ⟨1, 4, extendPacket2 0x14ac4477111610a300000000⟩,
      ⟨1, 5, extendPacket2 0x2a002a00000000000000000000002a⟩,
      ⟨2, 3, extendPacket2 0x9b100b304900000062b0189⟩,
      ⟨2, 4, extendPacket2 0x10a300000490060100000000⟩,
      ⟨2, 5, extendPacket2 0x6010601000000000000000000000189⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x170017000a00180001000a00180001, extendPacket2 0x3b003b002a00180029002500180029, extendPacket2 0x4b004b08c41e00005518602a800055⟩,
      ⟨extendPacket2 0x1f001f000900060009000400190009, extendPacket2 0x3f003f0039001e002d00320021002d, extendPacket2 0x4b004b08c41e00005518602a800055⟩], [
      ⟨0, 1, extendPacket2 0x41144114000019e118540000⟩,
      ⟨0, 2, extendPacket2 0x6010601000004d6050f0a2000000601⟩,
      ⟨0, 3, extendPacket2 0x80405d00000000014d00000⟩,
      ⟨0, 4, extendPacket2 0x448444c40000096822080000⟩,
      ⟨0, 5, extendPacket2 0x78c078c01460000158602d100000788⟩,
      ⟨1, 2, extendPacket2 0x2a002a000003d10000111000000000⟩,
      ⟨1, 3, extendPacket2 0x8040c210000000008780000⟩,
      ⟨1, 4, extendPacket2 0x54914ec000013c10a850000⟩,
      ⟨1, 5, extendPacket2 0xd90000000002d10a850000⟩,
      ⟨2, 3, extendPacket2 0x9f10046000004730016⟩,
      ⟨2, 4, extendPacket2 0x2a002a000010a30000034800000000⟩,
      ⟨2, 5, extendPacket2 0x3480348000000001116034800000348⟩,
      ⟨3, 4, extendPacket2 0x80400000000000022080000⟩,
      ⟨4, 5, extendPacket2 0x14600000000034822080000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 592 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 592 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 592 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592
