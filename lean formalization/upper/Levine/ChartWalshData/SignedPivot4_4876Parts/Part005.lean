import Levine.ChartWalshData.SignedPivot4_4876Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4876 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4876 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4876 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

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

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x34003400340034006e0062007b001d], 7, ![
    ⟨extendPacket2 0xf100f100f100f100f100f100f10022, extendPacket2 0x22012201220122012201220122016722⟩,
    ⟨extendPacket2 0x42004200420042002200e400b400f1, extendPacket2 0x606260626062606267220f3809282201⟩,
    ⟨extendPacket2 0x8800880088008800b40088002200b4, extendPacket2 0xf800f800f800f8009280f8067220928⟩,
    ⟨extendPacket2 0x4000400040004000c8001000c80040, extendPacket2 0x6040604060406040984001409840604⟩,
    ⟨extendPacket2 0x3000300030003000d80022005000d8, extendPacket2 0x1500150015001500990672206100990⟩,
    ⟨extendPacket2 0xd400d400d400d40060006000600060, extendPacket2 0xe680e680e680e680740074007400740⟩,
    ⟨extendPacket2 0x800080008000800080008000800080, extendPacket2 0x70007000700070007000700070007000⟩], [
    ⟨16, [
      ⟨extendPacket2 0x4200420042004200e100e100840002, extendPacket2 0x20002000200020019000900320029, extendPacket2 0x60606060606060602211221100780606⟩,
      ⟨extendPacket2 0x880088008800880042000500090016, extendPacket2 0x40004000400040022000b00390045, extendPacket2 0x78007800780078060602d0000551e00⟩,
      ⟨extendPacket2 0xb000b000b000b000d00f8000d0056, extendPacket2 0x17001700170017004d002c004b004d, extendPacket2 0x40a140a140a140a1502808c4002d1806⟩,
      ⟨extendPacket2 0xf800f800f800f80006000900840002, extendPacket2 0x1c001c001c001c005e002d00320029, extendPacket2 0x8c408c408c408c40618005500000000⟩,
      ⟨extendPacket2 0x90009000900090011000800840002, extendPacket2 0x1d001d001d001d0061004400320029, extendPacket2 0x2850285028502851441078000000000⟩,
      ⟨extendPacket2 0x1500150015001500e100e100840002, extendPacket2 0x310031003100310019000900320029, extendPacket2 0x2d002d002d002d000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x6001600160016001051c0d94031d051c⟩,
      ⟨0, 2, extendPacket2 0x3f1a3f1a3f1a3f1a326a030104780446⟩,
      ⟨0, 3, extendPacket2 0x28d028d028d028d0389001c00000771⟩,
      ⟨0, 4, extendPacket2 0x3097000034510000⟩,
      ⟨0, 5, extendPacket2 0x32a432a432a432a4024331c9314d3602⟩,
      ⟨0, 6, extendPacket2 0x6001000002530446⟩,
      ⟨1, 2, extendPacket2 0x619161916191619156290c7400000000⟩,
      ⟨1, 3, extendPacket2 0x57c90601014e3602⟩,
      ⟨1, 4, extendPacket2 0x61e161e161e161e104fc3941031d0000⟩,
      ⟨1, 5, extendPacket2 0x575d0036014e331e⟩,
      ⟨1, 6, extendPacket2 0x62680601014e0000⟩,
      ⟨2, 3, extendPacket2 0x91809180918091801e001ca02790a75⟩,
      ⟨2, 4, extendPacket2 0x7cb07cb07cb07cb00be096830290000⟩,
      ⟨2, 5, extendPacket2 0xf330f330f330f330337088830290000⟩,
      ⟨2, 6, extendPacket2 0x300301ca02790000⟩,
      ⟨3, 4, extendPacket2 0x1ca01ca01ca01ca00000000031d0000⟩,
      ⟨3, 5, extendPacket2 0x14e031d⟩,
      ⟨3, 6, extendPacket2 0x31c90000014e3244⟩,
      ⟨4, 5, extendPacket2 0x302900000000⟩,
      ⟨4, 6, extendPacket2 0x94000000000000⟩,
      ⟨5, 6, extendPacket2 0x315d000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2000200020002001b0015001c0005, extendPacket2 0xa000a000a000a000b0003002a000e, extendPacket2 0x222222222222222208a22d0005280c21⟩,
      ⟨extendPacket2 0x1e001e001e001e000700880016000b, extendPacket2 0x260026002600260027000400460013, extendPacket2 0x208a208a208a208a0a0a0780140a0c21⟩,
      ⟨extendPacket2 0x1c001c001c001c001c001900f20005, extendPacket2 0x2c002c002c002c002c00250054000e, extendPacket2 0x2a802a802a802a802a82a8011220000⟩], [
      ⟨0, 1, extendPacket2 0x700070007000700000360232500601⟩,
      ⟨0, 2, extendPacket2 0x331e331e331e331e002a32c800000771⟩,
      ⟨0, 3, extendPacket2 0x1ca000000000601⟩,
      ⟨0, 4, extendPacket2 0x1ca01ca01ca01ca0000000000000f69⟩,
      ⟨0, 5, extendPacket2 0x32a432a432a432a4331e330200000000⟩,
      ⟨1, 2, extendPacket2 0x2a702a702a702a7002a0f430b3b0247⟩,
      ⟨1, 3, extendPacket2 0x307330733073307301ca0000002a0601⟩,
      ⟨1, 4, extendPacket2 0x1640247⟩,
      ⟨1, 5, extendPacket2 0x2a002a002a002a331e0000002a0000⟩,
      ⟨1, 6, extendPacket2 0x314d0000⟩,
      ⟨2, 3, extendPacket2 0x190019001900190088800000d100832⟩,
      ⟨2, 4, extendPacket2 0x30030942⟩,
      ⟨2, 5, extendPacket2 0x8360888051c0000⟩,
      ⟨2, 6, extendPacket2 0x4780000⟩,
      ⟨3, 4, extendPacket2 0x1ca01ca01ca01ca0000000000000000⟩,
      ⟨3, 5, extendPacket2 0x2a002a002a002a0389000000000000⟩,
      ⟨4, 6, extendPacket2 0x30030000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5c005c005c005c000b0084001b000e, extendPacket2 0x2400240024002400130022000d001d, extendPacket2 0x1e001e001e001e004b000780c21410a⟩,
      ⟨extendPacket2 0xa000a000a000a000c000c00150007, extendPacket2 0x4e004e004e004e0034002600130027, extendPacket2 0x10c210c210c210c204b000780c21410a⟩,
      ⟨extendPacket2 0xf200f200f200f2000b0084001b000e, extendPacket2 0x5200520052005200130022000d001d, extendPacket2 0x11221122112211220000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x468330202535172⟩,
      ⟨0, 2, extendPacket2 0x6010b05⟩,
      ⟨0, 3, extendPacket2 0x2535172⟩,
      ⟨0, 4, extendPacket2 0x328e328e328e328e009400000601596a⟩,
      ⟨0, 5, extendPacket2 0x330200005002⟩,
      ⟨1, 2, extendPacket2 0x31e331e331e331e30775001c0765002a⟩,
      ⟨1, 3, extendPacket2 0x30033003300330030000000009420000⟩,
      ⟨1, 4, extendPacket2 0x2a002a002a002a0094394108260000⟩,
      ⟨1, 5, extendPacket2 0x70007000700070051c0ba300000000⟩,
      ⟨1, 6, extendPacket2 0x700070007000700000000000000000⟩,
      ⟨2, 3, extendPacket2 0x190019001900190000000000f69002a⟩,
      ⟨2, 4, extendPacket2 0x347034703470347009409680601002a⟩,
      ⟨2, 5, extendPacket2 0x190019001900190033709420000031d⟩,
      ⟨2, 6, extendPacket2 0x31933193319331930000000000000000⟩,
      ⟨3, 4, extendPacket2 0x1ca01ca01ca01ca0000000000000000⟩,
      ⟨3, 6, extendPacket2 0x30033003300330030000000000000000⟩,
      ⟨4, 5, extendPacket2 0x94302900000000⟩,
      ⟨4, 6, extendPacket2 0x30033003300330030000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x170017001700170017001c000e000c, extendPacket2 0x3b003b003b003b003f002e001e0034, extendPacket2 0x4b004b004b004b000a0a02a8410a02d0⟩,
      ⟨extendPacket2 0x80008000800080016001d00070009, extendPacket2 0x44004400440044004600470027003a, extendPacket2 0x4b004b004b004b000a0a02a8410a02d0⟩], [
      ⟨0, 1, extendPacket2 0x32a432a432a432a4015e002a014e051c⟩,
      ⟨0, 2, extendPacket2 0x3f1a3f1a3f1a3f1a081c01ca50020000⟩,
      ⟨0, 3, extendPacket2 0x36023602360236020000000000003159⟩,
      ⟨0, 4, extendPacket2 0x328e328e328e328e0000000000000000⟩,
      ⟨0, 5, extendPacket2 0x32a432a432a432a4331e330200000000⟩,
      ⟨0, 6, extendPacket2 0x628c628c628c628c0000000000000000⟩,
      ⟨1, 2, extendPacket2 0x6969696969696969000000000b110000⟩,
      ⟨1, 3, extendPacket2 0x60016001600160010243032b002a3602⟩,
      ⟨1, 4, extendPacket2 0x600160016001600102430000014e0090⟩,
      ⟨1, 5, extendPacket2 0x600160016001600130030888031d015a⟩,
      ⟨1, 6, extendPacket2 0x60016001600160010243032b00000000⟩,
      ⟨2, 3, extendPacket2 0x918091809180918088801ca596a0000⟩,
      ⟨2, 4, extendPacket2 0x9420942094209420888000050020090⟩,
      ⟨2, 5, extendPacket2 0x932093209320932081c088850020247⟩,
      ⟨2, 6, extendPacket2 0x918091809180918081c01ca00000000⟩,
      ⟨3, 4, extendPacket2 0x90⟩,
      ⟨3, 5, extendPacket2 0x15a⟩,
      ⟨4, 5, extendPacket2 0x302900000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876
