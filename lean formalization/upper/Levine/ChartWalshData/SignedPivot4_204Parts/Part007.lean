import Levine.ChartWalshData.SignedPivot4_204Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0xf10032], 7, ![
    ⟨extendPacket3 0x9200f1, extendPacket3 0xc023e41⟩,
    ⟨extendPacket3 0xa40084, extendPacket3 0x12081218⟩,
    ⟨extendPacket3 0xc800c8, extendPacket3 0x14801480⟩,
    ⟨extendPacket3 0x710092, extendPacket3 0x54210c02⟩,
    ⟨extendPacket3 0x900030, extendPacket3 0x6a640014⟩,
    ⟨extendPacket3 0xa00080, extendPacket3 0x6a706a60⟩,
    ⟨extendPacket3 0xc000c0, extendPacket3 0x6b006b00⟩], [
    ⟨16, [
      ⟨extendPacket3 0xb90026, extendPacket3 0xc001a, extendPacket3 0x40a11806⟩,
      ⟨extendPacket3 0x34001f, extendPacket3 0x12001f, extendPacket3 0x4848004b⟩,
      ⟨extendPacket3 0x1f0004, extendPacket3 0x1f0022, extendPacket3 0x4b1818⟩,
      ⟨extendPacket3 0x320022, extendPacket3 0x210038, extendPacket3 0x22220066⟩,
      ⟨extendPacket3 0xc0001b, extendPacket3 0x40003d, extendPacket3 0x4b000033⟩,
      ⟨extendPacket3 0x80026, extendPacket3 0x44001a, extendPacket3 0x61800000⟩], [
      ⟨0, 1, extendPacket3 0x199f173f⟩,
      ⟨0, 2, extendPacket3 0x140a1e00⟩,
      ⟨0, 3, extendPacket3 0x4830da0⟩,
      ⟨0, 4, extendPacket3 0x286319aa⟩,
      ⟨0, 5, extendPacket3 0x4830a6b⟩,
      ⟨0, 6, extendPacket3 0xe890000⟩,
      ⟨1, 2, extendPacket3 0x31c173f⟩,
      ⟨1, 3, extendPacket3 0x4209001c⟩,
      ⟨1, 4, extendPacket3 0x13a0001c⟩,
      ⟨1, 5, extendPacket3 0x13a013dd⟩,
      ⟨2, 3, extendPacket3 0x4b61d29⟩,
      ⟨2, 4, extendPacket3 0x354a0000⟩,
      ⟨2, 5, extendPacket3 0x140a0061⟩,
      ⟨2, 6, extendPacket3 0x79f0000⟩,
      ⟨3, 4, extendPacket3 0x46eb0000⟩,
      ⟨4, 5, extendPacket3 0x2121001c⟩,
      ⟨4, 6, extendPacket3 0x22080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3600b9, extendPacket3 0x30025, extendPacket3 0x1e0040a1⟩,
      ⟨extendPacket3 0x20012, extendPacket3 0x110028, extendPacket3 0x662222⟩,
      ⟨extendPacket3 0x4002b, extendPacket3 0x22002d, extendPacket3 0x784803⟩,
      ⟨extendPacket3 0xa200c0, extendPacket3 0x310040, extendPacket3 0xc124b00⟩,
      ⟨extendPacket3 0x940008, extendPacket3 0x320044, extendPacket3 0x120c6180⟩], [
      ⟨0, 1, extendPacket3 0x1e001742⟩,
      ⟨0, 2, extendPacket3 0x31a8⟩,
      ⟨0, 3, extendPacket3 0x2b2b⟩,
      ⟨0, 4, extendPacket3 0xdf40000⟩,
      ⟨0, 5, extendPacket3 0x9167d28⟩,
      ⟨0, 6, extendPacket3 0x6e88⟩,
      ⟨1, 2, extendPacket3 0x1723⟩,
      ⟨1, 4, extendPacket3 0x37d0000⟩,
      ⟨1, 5, extendPacket3 0x139513c1⟩,
      ⟨2, 3, extendPacket3 0x923⟩,
      ⟨2, 4, extendPacket3 0x140a0000⟩,
      ⟨2, 5, extendPacket3 0x45a3⟩,
      ⟨2, 6, extendPacket3 0x7aa⟩,
      ⟨3, 4, extendPacket3 0x4e20000⟩,
      ⟨3, 5, extendPacket3 0x4e24120⟩,
      ⟨4, 5, extendPacket3 0x540000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2b000d, extendPacket3 0xd0037, extendPacket3 0x48035028⟩,
      ⟨extendPacket3 0x1d0031, extendPacket3 0xe0041, extendPacket3 0x42095500⟩,
      ⟨extendPacket3 0x290001, extendPacket3 0x1c0051, extendPacket3 0x2850550⟩,
      ⟨extendPacket3 0x190017, extendPacket3 0x2c005b, extendPacket3 0x891004b⟩,
      ⟨extendPacket3 0x60013, extendPacket3 0x330079, extendPacket3 0x1e0033⟩], [
      ⟨0, 1, extendPacket3 0x140a0923⟩,
      ⟨0, 2, extendPacket3 0x140a0000⟩,
      ⟨0, 3, extendPacket3 0x45a30000⟩,
      ⟨0, 4, extendPacket3 0x4b61742⟩,
      ⟨0, 5, extendPacket3 0x9160483⟩,
      ⟨0, 6, extendPacket3 0x10e8⟩,
      ⟨1, 2, extendPacket3 0x140a140a⟩,
      ⟨1, 3, extendPacket3 0x51a9049f⟩,
      ⟨1, 4, extendPacket3 0x31c0000⟩,
      ⟨1, 5, extendPacket3 0x10bc52fd⟩,
      ⟨1, 6, extendPacket3 0xa0a⟩,
      ⟨2, 3, extendPacket3 0x140a0000⟩,
      ⟨2, 4, extendPacket3 0x4b60000⟩,
      ⟨2, 5, extendPacket3 0x10bc4120⟩,
      ⟨3, 4, extendPacket3 0x350000⟩,
      ⟨3, 5, extendPacket3 0x3504e2⟩,
      ⟨4, 5, extendPacket3 0x354141⟩,
      ⟨4, 6, extendPacket3 0x329⟩,
      ⟨5, 6, extendPacket3 0x4268⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x230039, extendPacket3 0x490005, extendPacket3 0x30030a41⟩,
      ⟨extendPacket3 0x15002f, extendPacket3 0x4a000f, extendPacket3 0x24090483⟩,
      ⟨extendPacket3 0x210009, extendPacket3 0x580015, extendPacket3 0x50502d0⟩,
      ⟨extendPacket3 0x1100a2, extendPacket3 0x680018, extendPacket3 0x11110c12⟩,
      ⟨extendPacket3 0xe0039, extendPacket3 0x770005, extendPacket3 0x1e0000⟩], [
      ⟨0, 1, extendPacket3 0x140a1095⟩,
      ⟨0, 2, extendPacket3 0x140a140a⟩,
      ⟨0, 3, extendPacket3 0x143f1a83⟩,
      ⟨0, 4, extendPacket3 0x25970ee8⟩,
      ⟨0, 5, extendPacket3 0x4b60000⟩,
      ⟨1, 2, extendPacket3 0x140a1095⟩,
      ⟨1, 3, extendPacket3 0x143f07b6⟩,
      ⟨1, 4, extendPacket3 0x223d0000⟩,
      ⟨1, 5, extendPacket3 0x31c0000⟩,
      ⟨2, 3, extendPacket3 0x140a19aa⟩,
      ⟨2, 4, extendPacket3 0x350483⟩,
      ⟨2, 5, extendPacket3 0x143f0000⟩,
      ⟨3, 4, extendPacket3 0x350483⟩,
      ⟨3, 5, extendPacket3 0x350000⟩,
      ⟨4, 5, extendPacket3 0x350000⟩,
      ⟨4, 6, extendPacket3 0x3290000⟩,
      ⟨5, 6, extendPacket3 0x3290000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1b003d, extendPacket3 0x3d0027, extendPacket3 0x3340a1⟩,
      ⟨extendPacket3 0x2d0034, extendPacket3 0x3e0032, extendPacket3 0x2d6060⟩,
      ⟨extendPacket3 0xa0027, extendPacket3 0x55004b, extendPacket3 0x66004b⟩,
      ⟨extendPacket3 0xc001e, extendPacket3 0x66004e, extendPacket3 0x78208a⟩], [
      ⟨0, 1, extendPacket3 0x348⟩,
      ⟨0, 2, extendPacket3 0x1d1c268b⟩,
      ⟨0, 3, extendPacket3 0x143f25c3⟩,
      ⟨0, 4, extendPacket3 0x542140⟩,
      ⟨0, 5, extendPacket3 0x4b63663⟩,
      ⟨0, 6, extendPacket3 0x48364e3⟩,
      ⟨1, 2, extendPacket3 0x17160329⟩,
      ⟨1, 3, extendPacket3 0x143f0000⟩,
      ⟨1, 4, extendPacket3 0x10dd0000⟩,
      ⟨1, 5, extendPacket3 0x3513c1⟩,
      ⟨1, 6, extendPacket3 0x10890000⟩,
      ⟨2, 3, extendPacket3 0x140a0483⟩,
      ⟨2, 4, extendPacket3 0x1e000000⟩,
      ⟨2, 5, extendPacket3 0x45a3⟩,
      ⟨2, 6, extendPacket3 0x140a0483⟩,
      ⟨3, 4, extendPacket3 0x4b60000⟩,
      ⟨3, 5, extendPacket3 0x4b60000⟩,
      ⟨4, 5, extendPacket3 0x544120⟩,
      ⟨4, 6, extendPacket3 0x350000⟩,
      ⟨5, 6, extendPacket3 0x350000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2f004c, extendPacket3 0x2f0006, extendPacket3 0x208a0618⟩,
      ⟨extendPacket3 0x3e0016, extendPacket3 0x47000a, extendPacket3 0x208a0618⟩], [
      ⟨0, 1, extendPacket3 0xd950000⟩,
      ⟨0, 2, extendPacket3 0x1d1c0a0a⟩,
      ⟨0, 3, extendPacket3 0x140a13a0⟩,
      ⟨0, 5, extendPacket3 0x4830000⟩,
      ⟨0, 6, extendPacket3 0x4830000⟩,
      ⟨1, 2, extendPacket3 0x1c⟩,
      ⟨1, 3, extendPacket3 0x7aa001c⟩,
      ⟨1, 4, extendPacket3 0x13a00000⟩,
      ⟨1, 5, extendPacket3 0x10890000⟩,
      ⟨1, 6, extendPacket3 0xa0a0000⟩,
      ⟨2, 3, extendPacket3 0x4b61d29⟩,
      ⟨2, 4, extendPacket3 0x1d290000⟩,
      ⟨2, 5, extendPacket3 0x10890000⟩,
      ⟨2, 6, extendPacket3 0x4830000⟩,
      ⟨3, 4, extendPacket3 0x26ea0000⟩,
      ⟨3, 5, extendPacket3 0x4e20000⟩,
      ⟨4, 5, extendPacket3 0x21210000⟩,
      ⟨4, 6, extendPacket3 0x22080000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x170038, extendPacket3 0x5b0054, extendPacket3 0x41411980⟩,
      ⟨extendPacket3 0x3a0023, extendPacket3 0x650069, extendPacket3 0x11222121⟩,
      ⟨extendPacket3 0x13001a, extendPacket3 0x79006c, extendPacket3 0x300310c2⟩,
      ⟨extendPacket3 0xa6002a, extendPacket3 0x13007c, extendPacket3 0x60600066⟩,
      ⟨extendPacket3 0x1700c1, extendPacket3 0x5b0011, extendPacket3 0x2805⟩], [
      ⟨0, 1, extendPacket3 0xa16⟩,
      ⟨0, 2, extendPacket3 0x140a0942⟩,
      ⟨0, 3, extendPacket3 0x140a2121⟩,
      ⟨0, 4, extendPacket3 0x483329d⟩,
      ⟨0, 5, extendPacket3 0x67ab⟩,
      ⟨0, 6, extendPacket3 0x6943⟩,
      ⟨1, 2, extendPacket3 0x335⟩,
      ⟨1, 3, extendPacket3 0x350335⟩,
      ⟨1, 4, extendPacket3 0x21210000⟩,
      ⟨1, 5, extendPacket3 0x13a01095⟩,
      ⟨1, 6, extendPacket3 0x13950a16⟩,
      ⟨2, 3, extendPacket3 0x140a1089⟩,
      ⟨2, 4, extendPacket3 0x1723049f⟩,
      ⟨2, 5, extendPacket3 0x140a04e2⟩,
      ⟨2, 6, extendPacket3 0x17160329⟩,
      ⟨3, 4, extendPacket3 0x2140049f⟩,
      ⟨3, 5, extendPacket3 0x4830000⟩,
      ⟨3, 6, extendPacket3 0x45960329⟩,
      ⟨4, 5, extendPacket3 0x2121007d⟩,
      ⟨4, 6, extendPacket3 0x21400335⟩,
      ⟨5, 6, extendPacket3 0x3290348⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x3c002e, extendPacket3 0x56005e, extendPacket3 0x1e0210c⟩,
      ⟨extendPacket3 0x380005, extendPacket3 0x740073, extendPacket3 0x61800505⟩,
      ⟨extendPacket3 0x90003c, extendPacket3 0x100076, extendPacket3 0x606004c8⟩,
      ⟨extendPacket3 0x3c008d, extendPacket3 0x560017, extendPacket3 0x20c1⟩], [
      ⟨0, 1, extendPacket3 0xd950354⟩,
      ⟨0, 2, extendPacket3 0x483⟩,
      ⟨0, 3, extendPacket3 0x2208⟩,
      ⟨0, 4, extendPacket3 0x1c⟩,
      ⟨0, 5, extendPacket3 0x554b⟩,
      ⟨0, 6, extendPacket3 0x67ab⟩,
      ⟨1, 2, extendPacket3 0x4830335⟩,
      ⟨1, 3, extendPacket3 0x1c⟩,
      ⟨1, 4, extendPacket3 0x13c10000⟩,
      ⟨1, 5, extendPacket3 0x13a013dd⟩,
      ⟨1, 6, extendPacket3 0x9160000⟩,
      ⟨2, 3, extendPacket3 0x41200000⟩,
      ⟨2, 4, extendPacket3 0x354a001c⟩,
      ⟨2, 5, extendPacket3 0x10890483⟩,
      ⟨2, 6, extendPacket3 0x7aa⟩,
      ⟨3, 4, extendPacket3 0x7aa001c⟩,
      ⟨3, 5, extendPacket3 0x41200000⟩,
      ⟨3, 6, extendPacket3 0x423c0329⟩,
      ⟨4, 5, extendPacket3 0x2121001c⟩,
      ⟨4, 6, extendPacket3 0x22690000⟩,
      ⟨5, 6, extendPacket3 0x3290348⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x270035, extendPacket3 0x6b0063, extendPacket3 0x48482121⟩,
      ⟨extendPacket3 0x25000c, extendPacket3 0x7a0066, extendPacket3 0x282801e0⟩,
      ⟨extendPacket3 0xca00ab, extendPacket3 0x15000d, extendPacket3 0x606020c1⟩], [
      ⟨0, 1, extendPacket3 0x1d1c3281⟩,
      ⟨0, 2, extendPacket3 0x31c9⟩,
      ⟨0, 3, extendPacket3 0x10bc31c9⟩,
      ⟨0, 4, extendPacket3 0x2c810000⟩,
      ⟨0, 5, extendPacket3 0x3663⟩,
      ⟨0, 6, extendPacket3 0x25c3⟩,
      ⟨1, 2, extendPacket3 0x13a0⟩,
      ⟨1, 3, extendPacket3 0x45960000⟩,
      ⟨1, 4, extendPacket3 0x22690000⟩,
      ⟨1, 5, extendPacket3 0x13c1⟩,
      ⟨1, 6, extendPacket3 0x1a830000⟩,
      ⟨2, 3, extendPacket3 0x41201089⟩,
      ⟨2, 4, extendPacket3 0x21400000⟩,
      ⟨2, 5, extendPacket3 0x4e2⟩,
      ⟨2, 6, extendPacket3 0x140a07aa⟩,
      ⟨3, 4, extendPacket3 0x67ca0000⟩,
      ⟨3, 5, extendPacket3 0x41200000⟩,
      ⟨3, 6, extendPacket3 0x468a0000⟩,
      ⟨4, 5, extendPacket3 0x21400000⟩,
      ⟨4, 6, extendPacket3 0x22690000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 204 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 204 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 204 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204
