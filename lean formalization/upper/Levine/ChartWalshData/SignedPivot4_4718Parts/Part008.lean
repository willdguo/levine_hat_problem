import Levine.ChartWalshData.SignedPivot4_4718Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4718 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4718 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4718 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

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

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x35003b], 7, ![
    ⟨extendPacket3 0xc20079, extendPacket3 0x34623d81⟩,
    ⟨extendPacket3 0x1100b4, extendPacket3 0x55413d28⟩,
    ⟨extendPacket3 0x4800e2, extendPacket3 0x69803522⟩,
    ⟨extendPacket3 0x800080, extendPacket3 0x44044404⟩,
    ⟨extendPacket3 0x940068, extendPacket3 0x3c6868c0⟩,
    ⟨extendPacket3 0x400040, extendPacket3 0x16001600⟩,
    ⟨extendPacket3 0xb000d8, extendPacket3 0x45502d90⟩], [
    ⟨16, [
      ⟨extendPacket3 0x48009b, extendPacket3 0x40005, extendPacket3 0x618008a2⟩,
      ⟨extendPacket3 0x1c002f, extendPacket3 0x3c0007, extendPacket3 0x4c81089⟩,
      ⟨extendPacket3 0xb0001b, extendPacket3 0x40000d, extendPacket3 0x5504803⟩,
      ⟨extendPacket3 0x210011, extendPacket3 0x4a0011, extendPacket3 0x50054141⟩,
      ⟨extendPacket3 0x2e0091, extendPacket3 0x5d0019, extendPacket3 0x1e1144⟩,
      ⟨extendPacket3 0x290025, extendPacket3 0x6e001b, extendPacket3 0x2805002d⟩,
      ⟨extendPacket3 0x26009b, extendPacket3 0x790005, extendPacket3 0x18060000⟩], [
      ⟨0, 1, extendPacket3 0x141415f4⟩,
      ⟨0, 2, extendPacket3 0x66e1d7c⟩,
      ⟨0, 3, extendPacket3 0x20d11a52⟩,
      ⟨0, 4, extendPacket3 0x1c9c1414⟩,
      ⟨0, 5, extendPacket3 0x34ef0000⟩,
      ⟨0, 6, extendPacket3 0x26950000⟩,
      ⟨1, 2, extendPacket3 0x695d0968⟩,
      ⟨1, 3, extendPacket3 0x4740072e⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x1910000⟩,
      ⟨1, 6, extendPacket3 0x41040000⟩,
      ⟨2, 3, extendPacket3 0x191465b⟩,
      ⟨2, 4, extendPacket3 0x8a20000⟩,
      ⟨2, 5, extendPacket3 0x1910000⟩,
      ⟨2, 6, extendPacket3 0x5b0000⟩,
      ⟨3, 4, extendPacket3 0x465b⟩,
      ⟨3, 6, extendPacket3 0x5b0000⟩,
      ⟨4, 5, extendPacket3 0x2a0000⟩,
      ⟨4, 6, extendPacket3 0x5b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1100a2, extendPacket3 0x20024, extendPacket3 0x14412222⟩,
      ⟨extendPacket3 0x910028, extendPacket3 0xa0030, extendPacket3 0x11442a80⟩,
      ⟨extendPacket3 0xa0051, extendPacket3 0xd0031, extendPacket3 0x1864141⟩,
      ⟨extendPacket3 0x1b0007, extendPacket3 0xf0037, extendPacket3 0x4834b4b⟩,
      ⟨extendPacket3 0x11001c, extendPacket3 0x2003a, extendPacket3 0x2a8⟩], [
      ⟨0, 1, extendPacket3 0x471b0f5d⟩,
      ⟨0, 2, extendPacket3 0x2fd7⟩,
      ⟨0, 3, extendPacket3 0x52c5468a⟩,
      ⟨0, 4, extendPacket3 0x6600⟩,
      ⟨0, 5, extendPacket3 0x6ce⟩,
      ⟨1, 2, extendPacket3 0x191002a⟩,
      ⟨1, 3, extendPacket3 0x61f465b⟩,
      ⟨1, 4, extendPacket3 0xd1⟩,
      ⟨2, 3, extendPacket3 0x61f4671⟩,
      ⟨2, 4, extendPacket3 0xfb⟩,
      ⟨3, 5, extendPacket3 0x465b⟩,
      ⟨4, 5, extendPacket3 0x468a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x820021, extendPacket3 0x210049, extendPacket3 0x22224411⟩,
      ⟨extendPacket3 0x51000e, extendPacket3 0x22004e, extendPacket3 0x4141410a⟩,
      ⟨extendPacket3 0x200b0, extendPacket3 0x290050, extendPacket3 0x60600550⟩,
      ⟨extendPacket3 0x13001f, extendPacket3 0x2b005f, extendPacket3 0x303004b⟩], [
      ⟨0, 1, extendPacket3 0x415f0ebd⟩,
      ⟨0, 2, extendPacket3 0x7ff⟩,
      ⟨0, 3, extendPacket3 0x20fb4740⟩,
      ⟨0, 4, extendPacket3 0xf5d⟩,
      ⟨0, 6, extendPacket3 0x1310⟩,
      ⟨1, 3, extendPacket3 0x471b4671⟩,
      ⟨1, 4, extendPacket3 0x968⟩,
      ⟨1, 5, extendPacket3 0x468a0000⟩,
      ⟨1, 6, extendPacket3 0x13c1⟩,
      ⟨2, 3, extendPacket3 0x4671⟩,
      ⟨2, 4, extendPacket3 0xfb⟩,
      ⟨3, 4, extendPacket3 0xd1⟩,
      ⟨3, 5, extendPacket3 0x468a0000⟩,
      ⟨3, 6, extendPacket3 0xd1⟩,
      ⟨4, 6, extendPacket3 0x11b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x9b0004, extendPacket3 0x70052, extendPacket3 0x8a21818⟩,
      ⟨extendPacket3 0x1e002c, extendPacket3 0x150062, extendPacket3 0x208a02a8⟩,
      ⟨extendPacket3 0x140003, extendPacket3 0x180065, extendPacket3 0x28280330⟩,
      ⟨extendPacket3 0x9b0018, extendPacket3 0x70068, extendPacket3 0x1980⟩], [
      ⟨0, 1, extendPacket3 0x2a1414⟩,
      ⟨0, 2, extendPacket3 0x282806e4⟩,
      ⟨0, 3, extendPacket3 0x20d11b98⟩,
      ⟨0, 4, extendPacket3 0x2a1310⟩,
      ⟨0, 5, extendPacket3 0x1b98⟩,
      ⟨0, 6, extendPacket3 0x1310⟩,
      ⟨1, 2, extendPacket3 0x8880131⟩,
      ⟨1, 3, extendPacket3 0x1ca0000⟩,
      ⟨1, 4, extendPacket3 0x888⟩,
      ⟨1, 5, extendPacket3 0x72e⟩,
      ⟨1, 6, extendPacket3 0x1310⟩,
      ⟨2, 3, extendPacket3 0x9190000⟩,
      ⟨2, 4, extendPacket3 0x8880000⟩,
      ⟨2, 5, extendPacket3 0x635⟩,
      ⟨2, 6, extendPacket3 0xd1⟩,
      ⟨3, 4, extendPacket3 0x2a0000⟩,
      ⟨4, 6, extendPacket3 0x11b⟩,
      ⟨5, 6, extendPacket3 0xd1⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf000a, extendPacket3 0x17001c, extendPacket3 0x348008a2⟩,
      ⟨extendPacket3 0x50016, extendPacket3 0x1a0026, extendPacket3 0x2d000a0a⟩,
      ⟨extendPacket3 0x8000d, extendPacket3 0x24002b, extendPacket3 0x198002a8⟩], [
      ⟨0, 1, extendPacket3 0x32f00888⟩,
      ⟨0, 2, extendPacket3 0x26e406e4⟩,
      ⟨0, 3, extendPacket3 0x32811a52⟩,
      ⟨0, 4, extendPacket3 0x12500888⟩,
      ⟨0, 5, extendPacket3 0x14140f8c⟩,
      ⟨1, 2, extendPacket3 0x29c8002a⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨1, 4, extendPacket3 0x1e00000⟩,
      ⟨1, 5, extendPacket3 0x41040131⟩,
      ⟨2, 3, extendPacket3 0x919002a⟩,
      ⟨2, 4, extendPacket3 0x8a2002a⟩,
      ⟨2, 5, extendPacket3 0x888061f⟩,
      ⟨3, 5, extendPacket3 0x5481120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x190022, extendPacket3 0x26002c, extendPacket3 0xa414422⟩,
      ⟨extendPacket3 0x160015, extendPacket3 0x310043, extendPacket3 0xa0a0c21⟩,
      ⟨extendPacket3 0x7002b, extendPacket3 0x330055, extendPacket3 0x4b4803⟩], [
      ⟨0, 1, extendPacket3 0x67bb07d5⟩,
      ⟨0, 2, extendPacket3 0xf2c0f77⟩,
      ⟨0, 3, extendPacket3 0x54815450⟩,
      ⟨0, 4, extendPacket3 0x644061f⟩,
      ⟨0, 5, extendPacket3 0x6350000⟩,
      ⟨1, 2, extendPacket3 0x28590131⟩,
      ⟨1, 4, extendPacket3 0x1bb08a2⟩,
      ⟨1, 5, extendPacket3 0x468a0000⟩,
      ⟨2, 3, extendPacket3 0x2a⟩,
      ⟨2, 4, extendPacket3 0x933002a⟩,
      ⟨2, 5, extendPacket3 0x61f002a⟩,
      ⟨2, 6, extendPacket3 0x2a⟩,
      ⟨3, 4, extendPacket3 0x468a⟩,
      ⟨3, 5, extendPacket3 0x54815450⟩,
      ⟨3, 6, extendPacket3 0x468a⟩,
      ⟨4, 5, extendPacket3 0x6350000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd0012, extendPacket3 0x3e0074, extendPacket3 0x50282442⟩,
      ⟨extendPacket3 0x2b0009, extendPacket3 0x470079, extendPacket3 0x48302244⟩,
      ⟨extendPacket3 0x240026, extendPacket3 0x50007e, extendPacket3 0x18180606⟩], [
      ⟨0, 1, extendPacket3 0x75b00704⟩,
      ⟨0, 2, extendPacket3 0x1b4929c8⟩,
      ⟨0, 3, extendPacket3 0x73de⟩,
      ⟨0, 4, extendPacket3 0x714044⟩,
      ⟨0, 5, extendPacket3 0x141406ce⟩,
      ⟨0, 6, extendPacket3 0x710000⟩,
      ⟨1, 2, extendPacket3 0x28020942⟩,
      ⟨1, 3, extendPacket3 0x468a0704⟩,
      ⟨1, 4, extendPacket3 0x412e0000⟩,
      ⟨1, 5, extendPacket3 0x635⟩,
      ⟨1, 6, extendPacket3 0x529e0000⟩,
      ⟨2, 3, extendPacket3 0x61f⟩,
      ⟨2, 4, extendPacket3 0x91900d1⟩,
      ⟨2, 5, extendPacket3 0x635⟩,
      ⟨2, 6, extendPacket3 0x5b0000⟩,
      ⟨3, 4, extendPacket3 0x2a00d1⟩,
      ⟨3, 5, extendPacket3 0x54815450⟩,
      ⟨4, 5, extendPacket3 0x2a4095⟩,
      ⟨4, 6, extendPacket3 0x5b0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x230079, extendPacket3 0x630001, extendPacket3 0x30303480⟩,
      ⟨extendPacket3 0x2c00b4, extendPacket3 0x740002, extendPacket3 0x4b00528⟩,
      ⟨extendPacket3 0xc200e2, extendPacket3 0x10004, extendPacket3 0x24421122⟩,
      ⟨extendPacket3 0x8a00f9, extendPacket3 0x50009, extendPacket3 0x10c26180⟩,
      ⟨extendPacket3 0x23004d, extendPacket3 0x63000b, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x2300af, extendPacket3 0x63000f, extendPacket3 0x186⟩], [
      ⟨0, 1, extendPacket3 0x1250002a⟩,
      ⟨0, 2, extendPacket3 0x15af1cb6⟩,
      ⟨0, 3, extendPacket3 0x208a⟩,
      ⟨0, 4, extendPacket3 0x6350000⟩,
      ⟨0, 5, extendPacket3 0x34c50000⟩,
      ⟨0, 6, extendPacket3 0x27750000⟩,
      ⟨1, 2, extendPacket3 0x21400873⟩,
      ⟨1, 3, extendPacket3 0x465b⟩,
      ⟨1, 4, extendPacket3 0x1e00000⟩,
      ⟨1, 5, extendPacket3 0x1ca0000⟩,
      ⟨1, 6, extendPacket3 0x139a0000⟩,
      ⟨2, 3, extendPacket3 0x61f⟩,
      ⟨2, 4, extendPacket3 0x1910000⟩,
      ⟨2, 5, extendPacket3 0x1910000⟩,
      ⟨2, 6, extendPacket3 0x1910000⟩,
      ⟨4, 6, extendPacket3 0x710000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718
