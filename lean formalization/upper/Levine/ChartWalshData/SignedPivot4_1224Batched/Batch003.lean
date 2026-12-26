import Levine.ChartWalshData.SignedPivot4_1224Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1224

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

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x440032, 0x7b0044], 6, ![
    ⟨extendPacket1 0x390031, extendPacket1 0x2a815501⟩,
    ⟨extendPacket1 0xba0008, extendPacket1 0x3b827f80⟩,
    ⟨extendPacket1 0x180012, extendPacket1 0x7f846662⟩,
    ⟨extendPacket1 0x2800b0, extendPacket1 0x7fd02264⟩,
    ⟨extendPacket1 0xe40044, extendPacket1 0x5c087e68⟩,
    ⟨extendPacket1 0xa80080, extendPacket1 0x5de02230⟩], [
    ⟨16, [
      ⟨extendPacket1 0x210039, extendPacket1 0x50003, extendPacket1 0x5052a80⟩,
      ⟨extendPacket1 0x2800b0, extendPacket1 0x80008, extendPacket1 0x19802244⟩,
      ⟨extendPacket1 0x4600b9, extendPacket1 0x160023, extendPacket1 0x18060891⟩,
      ⟨extendPacket1 0x2b0009, extendPacket1 0x23002b, extendPacket1 0x4830055⟩], [
      ⟨0, 1, extendPacket1 0xb72200⟩,
      ⟨0, 2, extendPacket1 0x83f0070⟩,
      ⟨0, 3, extendPacket1 0x9ce01bf⟩,
      ⟨0, 5, extendPacket1 0xc7050a⟩,
      ⟨1, 2, extendPacket1 0x11bf0070⟩,
      ⟨1, 3, extendPacket1 0x1544211f⟩,
      ⟨1, 4, extendPacket1 0x18b60000⟩,
      ⟨1, 5, extendPacket1 0xc70ba9⟩,
      ⟨2, 3, extendPacket1 0x2a0⟩,
      ⟨2, 4, extendPacket1 0xb70000⟩,
      ⟨2, 5, extendPacket1 0x48b0665⟩,
      ⟨3, 5, extendPacket1 0x3e⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x180008, extendPacket1 0x40002, extendPacket1 0x19800780⟩,
      ⟨extendPacket1 0x110023, extendPacket1 0x90005, extendPacket1 0x11110303⟩,
      ⟨extendPacket1 0x9002b, extendPacket1 0xd0007, extendPacket1 0x8910483⟩], [
      ⟨0, 1, extendPacket1 0x11080181⟩,
      ⟨0, 2, extendPacket1 0x1810794⟩,
      ⟨0, 3, extendPacket1 0x9ce0000⟩,
      ⟨0, 5, extendPacket1 0x2d00000⟩,
      ⟨1, 2, extendPacket1 0x1108029e⟩,
      ⟨1, 3, extendPacket1 0x11080000⟩,
      ⟨2, 3, extendPacket1 0x700000⟩,
      ⟨2, 5, extendPacket1 0x2d00000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1224 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1224 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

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

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x44008d00cb007300cc00ce00c900c1, 0x3a0000000000440000000000000000], 3, ![
    ⟨extendPacket2 0x10002000300030001000100020002, extendPacket2 0x55556666333333335555555566666666⟩,
    ⟨extendPacket2 0xa0005000400080002000600040004, extendPacket2 0x19e62d2d78787f8066661e1e78787878⟩,
    ⟨extendPacket2 0x12000900090011000c000a00090008, extendPacket2 0x66622ad52ad5555107f819e62ad57f80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1000200030003000100070004000a, extendPacket2 0x10001000100010001000300020005, extendPacket2 0x500560603030303050050348606001e0⟩,
      ⟨extendPacket2 0xa0007000400080002000a0009000c, extendPacket2 0x20003000200020002000400040006, extendPacket2 0x66484818607800600601e020c10078⟩,
      ⟨extendPacket2 0xb000900070011000d000c000d000e, extendPacket2 0x30004000300040005000600060007, extendPacket2 0xc212a800a415050500502a840a10198⟩,
      ⟨extendPacket2 0x12000c0009001a000e00070004000a, extendPacket2 0x40006000400070006000300020005, extendPacket2 0x244202a8221118606006000000000000⟩,
      ⟨extendPacket2 0x18000200030003000100070004000a, extendPacket2 0x60001000100010001000300020005, extendPacket2 0x78000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x5e6f5af93aa0282805a01b8802d02af8⟩,
      ⟨0, 2, extendPacket2 0x55c62121467100705423195840582828⟩,
      ⟨1, 2, extendPacket2 0x29170888212148446d0332f922a323a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x130005000a000b0003000b000b0006, extendPacket2 0x50002000500030003000500050003, extendPacket2 0x2211282811224830300340a104831e00⟩,
      ⟨extendPacket2 0x19000b000d0012000f000d000f0008, extendPacket2 0x70005000600050007000700070004, extendPacket2 0x2211483050286060300340a104831e00⟩,
      ⟨extendPacket2 0x13000e000e00190003000b000b0006, extendPacket2 0x50007000700060003000500050003, extendPacket2 0x6018410a28500000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x65b5af979ab282805a051832e035281⟩,
      ⟨0, 2, extendPacket2 0xce2121282800705423340a28284e28⟩,
      ⟨1, 2, extendPacket2 0x26450a58212148446d0355a022a35c22⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224
