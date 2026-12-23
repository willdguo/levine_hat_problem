import Levine.ChartWalshData.SignedPivot3_786Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 1 0

def packet6 : Section.Packet :=
  ⟨1, masks 7 1 [0x47006e], 6, ![
    ⟨extendPacket6 0x710071, extendPacket6 0x3e413e41⟩,
    ⟨extendPacket6 0x420042, extendPacket6 0xc020c02⟩,
    ⟨extendPacket6 0x80054, extendPacket6 0x7f801208⟩,
    ⟨extendPacket6 0x200028, extendPacket6 0x1647ee4⟩,
    ⟨extendPacket6 0x300038, extendPacket6 0x1707ef0⟩,
    ⟨extendPacket6 0x540060, extendPacket6 0x12086b00⟩], [
    ⟨16, [
      ⟨extendPacket6 0x80016, extendPacket6 0x40006, extendPacket6 0x1e001e00⟩,
      ⟨extendPacket6 0xb000d, extendPacket6 0x17000d, extendPacket6 0x33002d⟩,
      ⟨extendPacket6 0x52000b, extendPacket6 0x1a0013, extendPacket6 0xc120033⟩,
      ⟨extendPacket6 0xd0052, extendPacket6 0x2d001a, extendPacket6 0x2d0c12⟩,
      ⟨extendPacket6 0x440044, extendPacket6 0x38001c, extendPacket6 0x120c120c⟩], [
      ⟨0, 1, extendPacket6 0xa5f1717⟩,
      ⟨0, 2, extendPacket6 0x180a0e1d⟩,
      ⟨0, 3, extendPacket6 0x1ab71a17⟩,
      ⟨0, 4, extendPacket6 0x1cbd1d1d⟩,
      ⟨0, 5, extendPacket6 0x145f0000⟩,
      ⟨1, 2, extendPacket6 0x60a0000⟩,
      ⟨1, 3, extendPacket6 0x4e20423⟩,
      ⟨2, 3, extendPacket6 0x340000⟩,
      ⟨2, 4, extendPacket6 0x340329⟩,
      ⟨2, 5, extendPacket6 0x60a0000⟩,
      ⟨3, 4, extendPacket6 0x340034⟩,
      ⟨3, 5, extendPacket6 0x610000⟩,
      ⟨4, 5, extendPacket6 0x2890000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x30006, extendPacket6 0x13001e, extendPacket6 0x33001e⟩,
      ⟨extendPacket6 0x5000a, extendPacket6 0x29002a, extendPacket6 0x2d0066⟩,
      ⟨extendPacket6 0xe000c, extendPacket6 0x3e0034, extendPacket6 0x1e0078⟩], [
      ⟨0, 1, extendPacket6 0x4830d00⟩,
      ⟨0, 2, extendPacket6 0x60a0d00⟩,
      ⟨0, 3, extendPacket6 0x4b70348⟩,
      ⟨0, 4, extendPacket6 0x2bd0442⟩,
      ⟨0, 5, extendPacket6 0x2890a0a⟩,
      ⟨1, 2, extendPacket6 0x60a070a⟩,
      ⟨1, 3, extendPacket6 0x4b70061⟩,
      ⟨1, 4, extendPacket6 0x417⟩,
      ⟨1, 5, extendPacket6 0x60a0a0a⟩,
      ⟨2, 3, extendPacket6 0x34037c⟩,
      ⟨2, 4, extendPacket6 0x340000⟩,
      ⟨2, 5, extendPacket6 0x60a0a0a⟩,
      ⟨3, 4, extendPacket6 0x340034⟩,
      ⟨3, 5, extendPacket6 0x34⟩,
      ⟨4, 5, extendPacket6 0x2bd0034⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x490049, extendPacket6 0x150011, extendPacket6 0x40a140a1⟩,
      ⟨extendPacket6 0x180011, extendPacket6 0x1c0021, extendPacket6 0x55004141⟩,
      ⟨extendPacket6 0x16001a, extendPacket6 0x220032, extendPacket6 0xa0a1980⟩,
      ⟨extendPacket6 0x670017, extendPacket6 0x23003f, extendPacket6 0x4b004b⟩,
      ⟨extendPacket6 0x150038, extendPacket6 0x310010, extendPacket6 0x9097800⟩,
      ⟨extendPacket6 0x6002e, extendPacket6 0x3a0016, extendPacket6 0x6186018⟩,
      ⟨extendPacket6 0x62005f, extendPacket6 0xa0017, extendPacket6 0x660033⟩,
      ⟨extendPacket6 0x410049, extendPacket6 0x110011, extendPacket6 0x11110000⟩,
      ⟨extendPacket6 0x5a0049, extendPacket6 0x1e0011, extendPacket6 0x1860000⟩], [
      ⟨0, 1, extendPacket6 0x8833f40⟩,
      ⟨0, 2, extendPacket6 0x519d2208⟩,
      ⟨0, 3, extendPacket6 0x11480483⟩,
      ⟨0, 4, extendPacket6 0xebd031d⟩,
      ⟨0, 5, extendPacket6 0xd00⟩,
      ⟨1, 2, extendPacket6 0x79e0000⟩,
      ⟨1, 3, extendPacket6 0x45a3⟩,
      ⟨1, 4, extendPacket6 0x4b70000⟩,
      ⟨1, 5, extendPacket6 0x289070a⟩,
      ⟨2, 3, extendPacket6 0x40b44268⟩,
      ⟨2, 5, extendPacket6 0x517101d⟩,
      ⟨3, 4, extendPacket6 0x344141⟩,
      ⟨3, 5, extendPacket6 0x2e842a9⟩,
      ⟨4, 5, extendPacket6 0x340329⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1d0067, extendPacket6 0x350007, extendPacket6 0x1221004b⟩,
      ⟨extendPacket6 0x280059, extendPacket6 0xc0009, extendPacket6 0x660040a1⟩,
      ⟨extendPacket6 0x61001d, extendPacket6 0x190015, extendPacket6 0x28501089⟩,
      ⟨extendPacket6 0x2b0033, extendPacket6 0x1f0003, extendPacket6 0x44113003⟩,
      ⟨extendPacket6 0x6f006a, extendPacket6 0x27000a, extendPacket6 0x4b6060⟩,
      ⟨extendPacket6 0x360067, extendPacket6 0x2a0007, extendPacket6 0x18060000⟩,
      ⟨extendPacket6 0x470067, extendPacket6 0x2b0007, extendPacket6 0x2d0000⟩], [
      ⟨0, 1, extendPacket6 0x185f1300⟩,
      ⟨0, 2, extendPacket6 0x77431742⟩,
      ⟨0, 3, extendPacket6 0x159e6001⟩,
      ⟨0, 4, extendPacket6 0x3c081361⟩,
      ⟨0, 5, extendPacket6 0xc550000⟩,
      ⟨1, 2, extendPacket6 0x4403070a⟩,
      ⟨1, 3, extendPacket6 0x4834120⟩,
      ⟨1, 4, extendPacket6 0x340000⟩,
      ⟨2, 3, extendPacket6 0xa0⟩,
      ⟨2, 4, extendPacket6 0x423d0329⟩,
      ⟨2, 5, extendPacket6 0x60a0000⟩,
      ⟨3, 4, extendPacket6 0x6100c1⟩,
      ⟨3, 5, extendPacket6 0x2890000⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x13001b, extendPacket6 0xb000b, extendPacket6 0x21214422⟩,
      ⟨extendPacket6 0x590025, extendPacket6 0xd0005, extendPacket6 0x40a12409⟩,
      ⟨extendPacket6 0x1b003e, extendPacket6 0xf000e, extendPacket6 0x4836006⟩,
      ⟨extendPacket6 0x51004f, extendPacket6 0x9000f, extendPacket6 0x505002d⟩,
      ⟨extendPacket6 0x6a001b, extendPacket6 0xe000b, extendPacket6 0x60060000⟩], [
      ⟨0, 1, extendPacket6 0x60a261f⟩,
      ⟨0, 2, extendPacket6 0x65160942⟩,
      ⟨0, 3, extendPacket6 0x194261f⟩,
      ⟨0, 5, extendPacket6 0x5214⟩,
      ⟨1, 2, extendPacket6 0x439d070a⟩,
      ⟨1, 3, extendPacket6 0x340000⟩,
      ⟨2, 3, extendPacket6 0x344268⟩,
      ⟨2, 5, extendPacket6 0x1a17⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x690007, extendPacket6 0x1d0027, extendPacket6 0x550348⟩,
      ⟨extendPacket6 0x4f001c, extendPacket6 0x2f002c, extendPacket6 0x2d0528⟩,
      ⟨extendPacket6 0x640028, extendPacket6 0x300008, extendPacket6 0x786600⟩,
      ⟨extendPacket6 0x69006c, extendPacket6 0x1d0014, extendPacket6 0x6060⟩], [
      ⟨0, 1, extendPacket6 0x2890348⟩,
      ⟨0, 2, extendPacket6 0x3482f08⟩,
      ⟨0, 3, extendPacket6 0x3482208⟩,
      ⟨0, 4, extendPacket6 0x2bd2140⟩,
      ⟨0, 5, extendPacket6 0x65f1742⟩,
      ⟨1, 2, extendPacket6 0x31d⟩,
      ⟨1, 3, extendPacket6 0x340000⟩,
      ⟨1, 5, extendPacket6 0x289031d⟩,
      ⟨2, 3, extendPacket6 0x4209⟩,
      ⟨2, 4, extendPacket6 0x340000⟩,
      ⟨2, 5, extendPacket6 0x60a1a17⟩,
      ⟨3, 4, extendPacket6 0x344120⟩,
      ⟨3, 5, extendPacket6 0x2bd0329⟩,
      ⟨4, 5, extendPacket6 0x2bd0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 786 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 786 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786
