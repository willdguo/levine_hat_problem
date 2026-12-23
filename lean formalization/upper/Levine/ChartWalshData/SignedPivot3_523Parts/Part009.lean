import Levine.ChartWalshData.SignedPivot3_523Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 7 2 [0x3c003c001a0023], 6, ![
    ⟨extendPacket5 0x19001900190021, extendPacket5 0x2ac12ac12ac15411⟩,
    ⟨extendPacket5 0x6a006a007c0044, extendPacket5 0x1ec21ec200c87e18⟩,
    ⟨extendPacket5 0x7c007c006a0008, extendPacket5 0xc800c81ec27f80⟩,
    ⟨extendPacket5 0x28002800200010, extendPacket5 0x7ec47ec401440014⟩,
    ⟨extendPacket5 0x30003000380062, extendPacket5 0x15001507ed06142⟩,
    ⟨extendPacket5 0x40004000400040, extendPacket5 0x660066006600660⟩], [
    ⟨16, [
      ⟨extendPacket5 0x31003100400021, extendPacket5 0x9000900200001, extendPacket5 0x5005500506604411⟩,
      ⟨extendPacket5 0x420042003c0040, extendPacket5 0xa000a00220020, extendPacket5 0x6006600602a80660⟩,
      ⟨extendPacket5 0x4c004c001c000c, extendPacket5 0x140014002a0026, extendPacket5 0x198019804c802d0⟩,
      ⟨extendPacket5 0x18001800050014, extendPacket5 0x180018002b002a, extendPacket5 0x3480348028057800⟩,
      ⟨extendPacket5 0x10001000a002a, extendPacket5 0x190019002c0034, extendPacket5 0x5500550180608a2⟩,
      ⟨extendPacket5 0x17001700130013, extendPacket5 0x1f001f002d0039, extendPacket5 0x4b004b30033003⟩], [
      ⟨0, 1, extendPacket5 0x300330032a317694⟩,
      ⟨0, 2, extendPacket5 0x8f008f386f061c⟩,
      ⟨0, 3, extendPacket5 0x40f440f400e4408b⟩,
      ⟨0, 4, extendPacket5 0x21152115000010eb⟩,
      ⟨0, 5, extendPacket5 0x4d604d60000445d⟩,
      ⟨1, 2, extendPacket5 0x7f007f06012f81⟩,
      ⟨1, 3, extendPacket5 0x40044004007f0a20⟩,
      ⟨1, 4, extendPacket5 0x1006100600000bc0⟩,
      ⟨1, 5, extendPacket5 0x2330000⟩,
      ⟨2, 3, extendPacket5 0x2580258044d032a⟩,
      ⟨2, 4, extendPacket5 0x11001100000208a⟩,
      ⟨2, 5, extendPacket5 0x2d702d700000062⟩,
      ⟨3, 4, extendPacket5 0x110011000000182⟩,
      ⟨4, 5, extendPacket5 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x40004000190008, extendPacket5 0x20002000010004, extendPacket5 0x66006602a803300⟩,
      ⟨extendPacket5 0x3c003c00730007, extendPacket5 0x24002400050013, extendPacket5 0x2a802a830030303⟩,
      ⟨extendPacket5 0x200020016000f, extendPacket5 0x2a002a00060017, extendPacket5 0x6600661e003003⟩,
      ⟨extendPacket5 0x1b001b000f0008, extendPacket5 0x2b002b00070004, extendPacket5 0x483048304830000⟩,
      ⟨extendPacket5 0x14001400190008, extendPacket5 0x2c002c00010004, extendPacket5 0x5028502800000000⟩,
      ⟨extendPacket5 0xd000d00190008, extendPacket5 0x2d002d00010004, extendPacket5 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket5 0x30f330f308f73602⟩,
      ⟨0, 2, extendPacket5 0x2d702d73ab8052b⟩,
      ⟨0, 3, extendPacket5 0x40f440f400000000⟩,
      ⟨0, 4, extendPacket5 0x1094⟩,
      ⟨0, 5, extendPacket5 0x4d604d604d60000⟩,
      ⟨1, 2, extendPacket5 0x10120601⟩,
      ⟨1, 3, extendPacket5 0x245c245c00000000⟩,
      ⟨1, 4, extendPacket5 0x2115⟩,
      ⟨1, 5, extendPacket5 0xf000f002d70000⟩,
      ⟨2, 3, extendPacket5 0x7f007f00000000⟩,
      ⟨2, 4, extendPacket5 0x32a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x70007000180018, extendPacket5 0x3000300018000c, extendPacket5 0x330033055003300⟩,
      ⟨extendPacket5 0x1a001a00010017, extendPacket5 0x3200320019001b, extendPacket5 0x1122112255550303⟩,
      ⟨extendPacket5 0x30003000e001f, extendPacket5 0x330033001e001f, extendPacket5 0x30033003001e3003⟩,
      ⟨extendPacket5 0xc000c00170018, extendPacket5 0x340034001f000c, extendPacket5 0x6180618004b0000⟩,
      ⟨extendPacket5 0x15001500180018, extendPacket5 0x3500350018000c, extendPacket5 0x2409240900000000⟩], [
      ⟨0, 1, extendPacket5 0x30033003007f3602⟩,
      ⟨0, 2, extendPacket5 0x225d225d3003052b⟩,
      ⟨0, 3, extendPacket5 0x1040000⟩,
      ⟨0, 4, extendPacket5 0x40101094⟩,
      ⟨0, 5, extendPacket5 0x4d604d604d60000⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0xe40000⟩,
      ⟨1, 4, extendPacket5 0x1e001e002332115⟩,
      ⟨1, 5, extendPacket5 0xf000f002d70000⟩,
      ⟨2, 3, extendPacket5 0xe40000⟩,
      ⟨2, 4, extendPacket5 0xf000f02011032a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19001900040004, extendPacket5 0x1000100320022, extendPacket5 0x2a802a8050283030⟩,
      ⟨extendPacket5 0x730073001d0003, extendPacket5 0x3000300330031, extendPacket5 0x3003300350283030⟩,
      ⟨extendPacket5 0x16001600040004, extendPacket5 0x6000600320022, extendPacket5 0x1e001e0000000000⟩,
      ⟨extendPacket5 0xf000f00040004, extendPacket5 0x7000700320022, extendPacket5 0x483048300000000⟩], [
      ⟨0, 1, extendPacket5 0x3aac3aac024c32b6⟩,
      ⟨0, 2, extendPacket5 0x8f708f71420032a⟩,
      ⟨0, 4, extendPacket5 0x44221174⟩,
      ⟨0, 5, extendPacket5 0x4d604d600e40062⟩,
      ⟨1, 2, extendPacket5 0x1006100600000000⟩,
      ⟨1, 4, extendPacket5 0x2240⟩,
      ⟨1, 5, extendPacket5 0x2d70062⟩,
      ⟨2, 5, extendPacket5 0x2d702d700000000⟩,
      ⟨4, 5, extendPacket5 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xe000e002a004c, extendPacket5 0x1e001e00240006, extendPacket5 0x186018608a20198⟩,
      ⟨extendPacket5 0x5b005b00120031, extendPacket5 0xb000b00340009, extendPacket5 0xa410a4106605005⟩,
      ⟨extendPacket5 0x5400540039001c, extendPacket5 0xc000c0009002e, extendPacket5 0x1e001e0002850528⟩,
      ⟨extendPacket5 0x2900290053000b, extendPacket5 0x110011000d0035, extendPacket5 0x8910891144140a1⟩,
      ⟨extendPacket5 0x55005500360054, extendPacket5 0x150015000e000a, extendPacket5 0xa410a4118061e00⟩,
      ⟨extendPacket5 0x260026002a0075, extendPacket5 0x1600160024000b, extendPacket5 0x1212121200000a14⟩,
      ⟨extendPacket5 0x7d007d002a004c, extendPacket5 0x1d001d00240006, extendPacket5 0x505050500000000⟩], [
      ⟨0, 1, extendPacket5 0xcd10cd10a201ab4⟩,
      ⟨0, 2, extendPacket5 0xf000f012c545bd⟩,
      ⟨0, 3, extendPacket5 0x4d604d60ac4408b⟩,
      ⟨0, 4, extendPacket5 0x19f019f024c4109⟩,
      ⟨0, 5, extendPacket5 0x4d604d60e12443f⟩,
      ⟨1, 2, extendPacket5 0x10120182⟩,
      ⟨1, 3, extendPacket5 0x1006100600e4001d⟩,
      ⟨1, 4, extendPacket5 0x15301530000001e0⟩,
      ⟨1, 5, extendPacket5 0x2d7007f⟩,
      ⟨2, 3, extendPacket5 0x4d60000⟩,
      ⟨2, 4, extendPacket5 0xf000f0044d02a8⟩,
      ⟨2, 5, extendPacket5 0x2d702d704d60182⟩,
      ⟨3, 4, extendPacket5 0x1e0⟩,
      ⟨3, 5, extendPacket5 0x62⟩,
      ⟨4, 5, extendPacket5 0xe402a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x280028000b0029, extendPacket5 0x8000800350005, extendPacket5 0x7800780048030891⟩,
      ⟨extendPacket5 0x270027002f0039, extendPacket5 0xf000f000f000d, extendPacket5 0x4803480330030285⟩,
      ⟨extendPacket5 0x3f003f0038007d, extendPacket5 0x1700170010000f, extendPacket5 0x3003300378001414⟩,
      ⟨extendPacket5 0x280028000b0026, extendPacket5 0x8000800350012, extendPacket5 0x1e00⟩], [
      ⟨0, 1, extendPacket5 0x3804380420110a20⟩,
      ⟨0, 2, extendPacket5 0x2802280238101420⟩,
      ⟨0, 3, extendPacket5 0x6001600120111089⟩,
      ⟨0, 4, extendPacket5 0x2005200560011420⟩,
      ⟨0, 5, extendPacket5 0x8130000⟩,
      ⟨1, 2, extendPacket5 0x1221122110120a20⟩,
      ⟨1, 3, extendPacket5 0x50025002000004b4⟩,
      ⟨1, 4, extendPacket5 0x1006100600000a20⟩,
      ⟨2, 3, extendPacket5 0x42234223101202a8⟩,
      ⟨2, 4, extendPacket5 0x50020000⟩,
      ⟨2, 5, extendPacket5 0x9b0000⟩,
      ⟨4, 5, extendPacket5 0x408b0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 523 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523
