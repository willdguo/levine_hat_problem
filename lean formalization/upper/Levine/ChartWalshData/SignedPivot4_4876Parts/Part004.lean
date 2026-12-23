import Levine.ChartWalshData.SignedPivot4_4876Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4876 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4876 ledger0.rates packet0 = true)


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
def block0 : Section.Block 4 4876 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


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
theorem paid0 : Section.Scores.paid block0 = true :=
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
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x52005200520052003e005c003c0058], 7, ![
    ⟨extendPacket1 0xf100f100f100f100f100f100f100f1, extendPacket1 0x22012201220122012201220122012201⟩,
    ⟨extendPacket1 0xd400d400d400d40022002200aa0022, extendPacket1 0xe680e680e680e686722672268a26722⟩,
    ⟨extendPacket1 0x88008800880088003c00b4003c003c, extendPacket1 0xf800f800f800f8006a8092806a806a8⟩,
    ⟨extendPacket1 0x42004200420042004000c8004000c8, extendPacket1 0x60626062606260620604098406040984⟩,
    ⟨extendPacket1 0x2000200020002000d8005000d80050, extendPacket1 0x1440144014401440990061009900610⟩,
    ⟨extendPacket1 0x5000500050005000e800e800e800e8, extendPacket1 0x61006100610061008c008c008c008c0⟩,
    ⟨extendPacket1 0x800080008000800080008000800080, extendPacket1 0x70007000700070007000700070007000⟩], [
    ⟨16, [
      ⟨extendPacket1 0x5c005c005c005c0019000e000e001e, extendPacket1 0x60006000600060021001e001e0006, extendPacket1 0x1e001e001e001e00a4101866006410a⟩,
      ⟨extendPacket1 0x420042004200420007005c0042001b, extendPacket1 0x8000800080008002700240022000b, extendPacket1 0x6060606060606060480301e060604422⟩,
      ⟨extendPacket1 0x1e001e001e001e0012000200020005, extendPacket1 0xe000e000e000e0032002a002a000d, extendPacket1 0x208a208a208a208a4422006600660528⟩,
      ⟨extendPacket1 0x5000500050005000c000e000e001e, extendPacket1 0x130013001300130034001e001e0006, extendPacket1 0x9090909090909090660000000000000⟩,
      ⟨extendPacket1 0x1b001b001b001b0019000e000e001e, extendPacket1 0x1d001d001d001d0021001e001e0006, extendPacket1 0x48034803480348030000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x299029902990299522700000000512e⟩,
      ⟨0, 2, extendPacket1 0x31d031d031d031d30f100003602002a⟩,
      ⟨0, 3, extendPacket1 0x529b529b529b529b0000000036020000⟩,
      ⟨0, 4, extendPacket1 0x320e0000⟩,
      ⟨0, 5, extendPacket1 0xd80000320e0000⟩,
      ⟨1, 2, extendPacket1 0xa3b0a3b0a3b0a3b66f20866500254fe⟩,
      ⟨1, 3, extendPacket1 0x38ef38ef38ef38ef0000096850d851e2⟩,
      ⟨1, 4, extendPacket1 0x2990299029902995aaf010e50020000⟩,
      ⟨1, 5, extendPacket1 0x13801ca50020000⟩,
      ⟨2, 3, extendPacket1 0x6298629862986298000000c40227002a⟩,
      ⟨2, 4, extendPacket1 0x35303530353035308a2000000000000⟩,
      ⟨2, 5, extendPacket1 0xf200c400000000⟩,
      ⟨3, 4, extendPacket1 0x5002500250025002000000c4020d0000⟩,
      ⟨3, 5, extendPacket1 0xc402d70000⟩,
      ⟨4, 5, extendPacket1 0x1ca000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x88008800880088001e0019003c0007, extendPacket1 0x40004000400040006002100040027, extendPacket1 0x780078007800780208a0a4102a80348⟩,
      ⟨extendPacket1 0x12001200120012000b0017000c0002, extendPacket1 0x280028002800280013003f0034002a, extendPacket1 0x24422442244224420483004b01e00660⟩,
      ⟨extendPacket1 0xf800f800f800f8001500160017001c, extendPacket1 0x3400340034003400150046003f002c, extendPacket1 0x8c408c408c408c424090a0a03480528⟩,
      ⟨extendPacket1 0x9000900090009001e0019003c0007, extendPacket1 0x350035003500350006002100040027, extendPacket1 0x28052805280528050000000000000000⟩,
      ⟨extendPacket1 0x17001700170017001e0019003c0007, extendPacket1 0x3b003b003b003b0006002100040027, extendPacket1 0x3030303030303030000000000000000⟩], [
      ⟨0, 1, extendPacket1 0xec70ec70ec70ec7300302130000012c⟩,
      ⟨0, 2, extendPacket1 0x351f351f351f351f30db0a5f040c32fe⟩,
      ⟨0, 3, extendPacket1 0x30033003300330030000021336020000⟩,
      ⟨0, 4, extendPacket1 0x32d432d432d432d4320c300333c40000⟩,
      ⟨0, 5, extendPacket1 0x32d400cc⟩,
      ⟨1, 2, extendPacket1 0x601060106010601351f0000020d35f9⟩,
      ⟨1, 3, extendPacket1 0x4d604d604d604d600000a9b302903d1⟩,
      ⟨1, 4, extendPacket1 0x1e001e001e001e0020f312731c90000⟩,
      ⟨1, 5, extendPacket1 0x601060106010601000003f330d9012c⟩,
      ⟨1, 6, extendPacket1 0x21300000000⟩,
      ⟨2, 3, extendPacket1 0x31d031d031d031d00000888002a01ca⟩,
      ⟨2, 4, extendPacket1 0x1ca01ca01ca01ca01ca002a002a0000⟩,
      ⟨2, 5, extendPacket1 0x184018401840184000000ee002a00e6⟩,
      ⟨2, 6, extendPacket1 0x84c00000000⟩,
      ⟨3, 4, extendPacket1 0x2a002a002a002a000001ca01ca0000⟩,
      ⟨3, 5, extendPacket1 0x94200da01ca⟩,
      ⟨4, 5, extendPacket1 0xc400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x84008400840084003c001b001b003c, extendPacket1 0x220022002200220004000b000b0004, extendPacket1 0x7800780078007802a80c210c2102a8⟩,
      ⟨extendPacket1 0xc000c000c000c000d00150015001d, extendPacket1 0x26002600260026004d001500150055, extendPacket1 0x7800780078007802a80c210c2102a8⟩], [
      ⟨0, 1, extendPacket1 0x4240601020d0430⟩,
      ⟨0, 2, extendPacket1 0x360236023602360200d80213060100cc⟩,
      ⟨0, 3, extendPacket1 0x3602021306010000⟩,
      ⟨0, 4, extendPacket1 0x60130033602⟩,
      ⟨0, 5, extendPacket1 0x36023602360236020000000000000000⟩,
      ⟨1, 2, extendPacket1 0x4e004e004e004e0000072506f10000⟩,
      ⟨1, 3, extendPacket1 0x30290f6908780000⟩,
      ⟨1, 4, extendPacket1 0x60138a13029⟩,
      ⟨1, 5, extendPacket1 0x8a208a208a208a20000000000000000⟩,
      ⟨1, 6, extendPacket1 0x225000000000231⟩,
      ⟨2, 3, extendPacket1 0x302930293029302900d8094206010000⟩,
      ⟨2, 4, extendPacket1 0x8660c8400cc⟩,
      ⟨2, 5, extendPacket1 0xa110a110a110a110000000000000000⟩,
      ⟨2, 6, extendPacket1 0xd80000000000cc⟩,
      ⟨3, 5, extendPacket1 0x30293029302930290000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4876
