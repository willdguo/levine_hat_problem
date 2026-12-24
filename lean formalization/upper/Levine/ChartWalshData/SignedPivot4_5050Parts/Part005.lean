import Levine.ChartWalshData.SignedPivot4_5050Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5050 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5050 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5050 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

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

end Levine.ChartWalshPrice.SignedPivot4_5050


namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xb500d3], 7, ![
    ⟨extendPacket1 0xa20011, extendPacket1 0x41425541⟩,
    ⟨extendPacket1 0x1100b4, extendPacket1 0x55415f48⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0x4000a2, extendPacket1 0xa044142⟩,
    ⟨extendPacket1 0x300020, extendPacket1 0x1500144⟩,
    ⟨extendPacket1 0xb40050, extendPacket1 0x5f480a10⟩,
    ⟨extendPacket1 0xe000e0, extendPacket1 0x2d202d20⟩], [
    ⟨16, [
      ⟨extendPacket1 0x190019, extendPacket1 0x60005, extendPacket1 0x20c10a41⟩,
      ⟨extendPacket1 0xfb0031, extendPacket1 0xf0011, extendPacket1 0x60065005⟩,
      ⟨extendPacket1 0x21009c, extendPacket1 0x120016, extendPacket1 0x4411210c⟩,
      ⟨extendPacket1 0xf400fd, extendPacket1 0x280027, extendPacket1 0x11446600⟩,
      ⟨extendPacket1 0x5600f2, extendPacket1 0x290028, extendPacket1 0x140a0942⟩,
      ⟨extendPacket1 0x8c0046, extendPacket1 0x34002a, extendPacket1 0x198140a⟩], [
      ⟨0, 1, extendPacket1 0x10d25a22⟩,
      ⟨0, 2, extendPacket1 0x660e6655⟩,
      ⟨0, 3, extendPacket1 0x43bc1420⟩,
      ⟨0, 4, extendPacket1 0x504d⟩,
      ⟨0, 5, extendPacket1 0x5b5002⟩,
      ⟨1, 2, extendPacket1 0x2d70958⟩,
      ⟨1, 3, extendPacket1 0x67e0a6f⟩,
      ⟨1, 4, extendPacket1 0x4479004f⟩,
      ⟨1, 5, extendPacket1 0x4f20a6f⟩,
      ⟨2, 3, extendPacket1 0x222c0378⟩,
      ⟨2, 4, extendPacket1 0x1bb210f⟩,
      ⟨2, 5, extendPacket1 0x28c210f⟩,
      ⟨3, 5, extendPacket1 0x28c0000⟩,
      ⟨4, 5, extendPacket1 0x5b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf30011, extendPacket1 0xb0001, extendPacket1 0x1e005500⟩,
      ⟨extendPacket1 0xfc0008, extendPacket1 0x2c0004, extendPacket1 0x2a806180⟩,
      ⟨extendPacket1 0xe0001e, extendPacket1 0x40000e, extendPacket1 0x2d00208a⟩,
      ⟨extendPacket1 0xf1000f, extendPacket1 0x42000f, extendPacket1 0x1860140a⟩,
      ⟨extendPacket1 0xf90011, extendPacket1 0x460001, extendPacket1 0x1e00000⟩], [
      ⟨0, 1, extendPacket1 0x142016b8⟩,
      ⟨0, 2, extendPacket1 0xf69567c⟩,
      ⟨0, 3, extendPacket1 0x1126⟩,
      ⟨0, 6, extendPacket1 0x5490000⟩,
      ⟨1, 2, extendPacket1 0x28c20a0⟩,
      ⟨1, 3, extendPacket1 0x14200631⟩,
      ⟨1, 6, extendPacket1 0x15c00000⟩,
      ⟨2, 3, extendPacket1 0x20a023d8⟩,
      ⟨2, 5, extendPacket1 0x2a800000⟩,
      ⟨2, 6, extendPacket1 0x20a00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1100fa, extendPacket1 0x2002c, extendPacket1 0x55003480⟩,
      ⟨extendPacket1 0x800e0, extendPacket1 0x40040, extendPacket1 0x61802d00⟩,
      ⟨extendPacket1 0x1e00f1, extendPacket1 0x250041, extendPacket1 0x208a1860⟩,
      ⟨extendPacket1 0xf00f9, extendPacket1 0x270045, extendPacket1 0x140a01e0⟩], [
      ⟨0, 1, extendPacket1 0x50020000⟩,
      ⟨0, 2, extendPacket1 0x64d915c0⟩,
      ⟨0, 3, extendPacket1 0x1420⟩,
      ⟨0, 5, extendPacket1 0x1420⟩,
      ⟨0, 6, extendPacket1 0x1c98⟩,
      ⟨1, 2, extendPacket1 0x174c0000⟩,
      ⟨1, 5, extendPacket1 0x16ac0000⟩,
      ⟨2, 3, extendPacket1 0x20a0⟩,
      ⟨2, 5, extendPacket1 0x20a020a0⟩,
      ⟨2, 6, extendPacket1 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe800e8, extendPacket1 0x440044, extendPacket1 0x52805280⟩,
      ⟨extendPacket1 0xf600f6, extendPacket1 0x61004a, extendPacket1 0x22222222⟩,
      ⟨extendPacket1 0xfe00fe, extendPacket1 0x65004e, extendPacket1 0x8a208a2⟩,
      ⟨extendPacket1 0x140004, extendPacket1 0x680062, extendPacket1 0x78007800⟩], [
      ⟨0, 1, extendPacket1 0x1e05002⟩,
      ⟨0, 2, extendPacket1 0x6beb5002⟩,
      ⟨0, 3, extendPacket1 0x40d00000⟩,
      ⟨0, 5, extendPacket1 0x40d05002⟩,
      ⟨1, 2, extendPacket1 0x11320bc0⟩,
      ⟨1, 3, extendPacket1 0x10d20a20⟩,
      ⟨1, 5, extendPacket1 0x10d20000⟩,
      ⟨1, 6, extendPacket1 0x917⟩,
      ⟨2, 3, extendPacket1 0x211b20ef⟩,
      ⟨2, 5, extendPacket1 0x2d7210f⟩,
      ⟨2, 6, extendPacket1 0xa200337⟩,
      ⟨3, 6, extendPacket1 0xb9b0000⟩,
      ⟨5, 6, extendPacket1 0xb8f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x160049, extendPacket1 0x210025, extendPacket1 0xa0a20c1⟩,
      ⟨extendPacket1 0x70015, extendPacket1 0x230063, extendPacket1 0xa0a2121⟩,
      ⟨extendPacket1 0x16000c, extendPacket1 0x210066, extendPacket1 0x1e0⟩], [
      ⟨0, 1, extendPacket1 0x51208f7⟩,
      ⟨0, 2, extendPacket1 0x54901af⟩,
      ⟨0, 6, extendPacket1 0x8f7⟩,
      ⟨1, 2, extendPacket1 0x94c20a0⟩,
      ⟨1, 5, extendPacket1 0x28c0000⟩,
      ⟨2, 6, extendPacket1 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2001d, extendPacket1 0x490067, extendPacket1 0x22221221⟩,
      ⟨extendPacket1 0x130012, extendPacket1 0x4b0068, extendPacket1 0x22222222⟩,
      ⟨extendPacket1 0x20003, extendPacket1 0x490069, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x5121211⟩,
      ⟨0, 2, extendPacket1 0x3029⟩,
      ⟨0, 3, extendPacket1 0x158f⟩,
      ⟨0, 6, extendPacket1 0x54901e0⟩,
      ⟨1, 2, extendPacket1 0x222c0337⟩,
      ⟨1, 3, extendPacket1 0x631⟩,
      ⟨1, 6, extendPacket1 0x1e00337⟩,
      ⟨2, 6, extendPacket1 0x337⟩,
      ⟨3, 6, extendPacket1 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xa0016, extendPacket1 0x4d000a, extendPacket1 0x8a20a0a⟩,
      ⟨extendPacket1 0x1b0007, extendPacket1 0x4f000b, extendPacket1 0x8a20a0a⟩], [
      ⟨0, 1, extendPacket1 0x51208b8⟩,
      ⟨0, 2, extendPacket1 0x378⟩,
      ⟨0, 3, extendPacket1 0x506⟩,
      ⟨0, 6, extendPacket1 0x5490000⟩,
      ⟨1, 2, extendPacket1 0x8ac0000⟩,
      ⟨1, 3, extendPacket1 0x631⟩,
      ⟨1, 6, extendPacket1 0x1e00000⟩,
      ⟨2, 3, extendPacket1 0x378⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x5001a, extendPacket1 0x6a006c, extendPacket1 0x52808a2⟩,
      ⟨extendPacket1 0x1c000b, extendPacket1 0x6c006d, extendPacket1 0x52808a2⟩], [
      ⟨0, 2, extendPacket1 0x1e0⟩,
      ⟨0, 3, extendPacket1 0x506⟩,
      ⟨0, 6, extendPacket1 0x8b8⟩,
      ⟨1, 2, extendPacket1 0x67e0000⟩,
      ⟨1, 3, extendPacket1 0x631⟩,
      ⟨1, 5, extendPacket1 0x28c0000⟩,
      ⟨1, 6, extendPacket1 0x11320000⟩,
      ⟨2, 3, extendPacket1 0x378⟩,
      ⟨2, 5, extendPacket1 0x5b0000⟩,
      ⟨2, 6, extendPacket1 0x11320000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050
