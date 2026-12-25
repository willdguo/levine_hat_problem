import Levine.ChartWalshData.SignedPivot5_2605Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot5_2605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0xe500e9], 8, ![
    ⟨extendPacket2 0x1720172, extendPacket2 0x13221322⟩,
    ⟨extendPacket2 0x1f101a4, extendPacket2 0x29010128⟩,
    ⟨extendPacket2 0x1c801f1, extendPacket2 0x3802901⟩,
    ⟨extendPacket2 0x100010, extendPacket2 0x40004⟩,
    ⟨extendPacket2 0x240100, extendPacket2 0x78287010⟩,
    ⟨extendPacket2 0x1000048, extendPacket2 0x70107a80⟩,
    ⟨extendPacket2 0xa000a0, extendPacket2 0x9400940⟩,
    ⟨extendPacket2 0x1c001c0, extendPacket2 0x7c007c00⟩], [
    ⟨16, [
      ⟨extendPacket2 0xaa00c6, extendPacket2 0xd000b, extendPacket2 0x10a4120c⟩,
      ⟨extendPacket2 0x1d000d, extendPacket2 0x16002e, extendPacket2 0x40a1120c⟩,
      ⟨extendPacket2 0xd00e5, extendPacket2 0x1e004e, extendPacket2 0x2d210c⟩,
      ⟨extendPacket2 0x4b0087, extendPacket2 0x270057, extendPacket2 0x33004b⟩,
      ⟨extendPacket2 0xe1002e, extendPacket2 0x2a006b, extendPacket2 0x50050186⟩,
      ⟨extendPacket2 0x460019, extendPacket2 0x390074, extendPacket2 0x1e20c1⟩], [
      ⟨0, 1, extendPacket2 0x29931610⟩,
      ⟨0, 2, extendPacket2 0x1c30e43⟩,
      ⟨0, 3, extendPacket2 0x15f303e3⟩,
      ⟨0, 4, extendPacket2 0xd8a03e3⟩,
      ⟨0, 5, extendPacket2 0x30291afb⟩,
      ⟨0, 6, extendPacket2 0x161⟩,
      ⟨1, 2, extendPacket2 0x1c3014b⟩,
      ⟨1, 3, extendPacket2 0x2a⟩,
      ⟨1, 4, extendPacket2 0x2a3029⟩,
      ⟨1, 5, extendPacket2 0x141a02a8⟩,
      ⟨1, 6, extendPacket2 0x161⟩,
      ⟨2, 3, extendPacket2 0x1c325da⟩,
      ⟨2, 4, extendPacket2 0x45db3148⟩,
      ⟨2, 5, extendPacket2 0x141a2491⟩,
      ⟨3, 4, extendPacket2 0x44320000⟩,
      ⟨3, 5, extendPacket2 0x141a0282⟩,
      ⟨4, 5, extendPacket2 0x44180282⟩,
      ⟨5, 6, extendPacket2 0x14b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa70055, extendPacket2 0x130006, extendPacket2 0x42092828⟩,
      ⟨extendPacket2 0xec0045, extendPacket2 0x34000e, extendPacket2 0x2a8002d⟩,
      ⟨extendPacket2 0xa00e1, extendPacket2 0x4d001c, extendPacket2 0x10c25005⟩,
      ⟨extendPacket2 0x84008e, extendPacket2 0x50002b, extendPacket2 0x50286006⟩,
      ⟨extendPacket2 0x7002a, extendPacket2 0x530039, extendPacket2 0x4b1806⟩], [
      ⟨0, 1, extendPacket2 0x2a1492⟩,
      ⟨0, 2, extendPacket2 0x16b22850⟩,
      ⟨0, 3, extendPacket2 0x141a0000⟩,
      ⟨0, 4, extendPacket2 0x50025002⟩,
      ⟨0, 5, extendPacket2 0x3410000⟩,
      ⟨1, 2, extendPacket2 0xf080cc1⟩,
      ⟨1, 3, extendPacket2 0x2a⟩,
      ⟨1, 4, extendPacket2 0x44325002⟩,
      ⟨1, 6, extendPacket2 0x1c30000⟩,
      ⟨2, 3, extendPacket2 0x1c32850⟩,
      ⟨2, 4, extendPacket2 0xd8a5cc3⟩,
      ⟨2, 5, extendPacket2 0x1c32850⟩,
      ⟨2, 6, extendPacket2 0x1c30000⟩,
      ⟨3, 6, extendPacket2 0x1c30000⟩,
      ⟨4, 5, extendPacket2 0x2a5002⟩,
      ⟨4, 6, extendPacket2 0x45f10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x510048, extendPacket2 0x620020, extendPacket2 0x50502a80⟩,
      ⟨extendPacket2 0xeb00ec, extendPacket2 0x670032, extendPacket2 0x40920198⟩,
      ⟨extendPacket2 0x1840023, extendPacket2 0x700045, extendPacket2 0x783300⟩,
      ⟨extendPacket2 0x4c0004, extendPacket2 0x740052, extendPacket2 0x2a81818⟩,
      ⟨extendPacket2 0xe60048, extendPacket2 0x790020, extendPacket2 0x12120000⟩], [
      ⟨0, 1, extendPacket2 0x1b121610⟩,
      ⟨0, 2, extendPacket2 0x16b233e0⟩,
      ⟨0, 3, extendPacket2 0x2820000⟩,
      ⟨0, 4, extendPacket2 0x50020000⟩,
      ⟨0, 5, extendPacket2 0x1771⟩,
      ⟨0, 6, extendPacket2 0xda002a8⟩,
      ⟨1, 2, extendPacket2 0x2820da0⟩,
      ⟨1, 5, extendPacket2 0x2a8⟩,
      ⟨1, 6, extendPacket2 0x25da002a⟩,
      ⟨2, 4, extendPacket2 0x45db0d8a⟩,
      ⟨2, 5, extendPacket2 0x141a2850⟩,
      ⟨2, 6, extendPacket2 0xd8a⟩,
      ⟨3, 5, extendPacket2 0x141a0000⟩,
      ⟨4, 5, extendPacket2 0x1492⟩,
      ⟨4, 6, extendPacket2 0x25f02491⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8300cb, extendPacket2 0x30025, extendPacket2 0x222240a1⟩,
      ⟨extendPacket2 0x39001d, extendPacket2 0x60026, extendPacket2 0x2a801089⟩,
      ⟨extendPacket2 0x240051, extendPacket2 0x100054, extendPacket2 0x28285050⟩,
      ⟨extendPacket2 0x8e0014, extendPacket2 0x1d005a, extendPacket2 0x208a0078⟩], [
      ⟨0, 1, extendPacket2 0x2821771⟩,
      ⟨0, 2, extendPacket2 0x2823d89⟩,
      ⟨0, 3, extendPacket2 0x2a15d9⟩,
      ⟨0, 4, extendPacket2 0x2a6001⟩,
      ⟨0, 5, extendPacket2 0xcc1⟩,
      ⟨0, 6, extendPacket2 0x14b8⟩,
      ⟨1, 2, extendPacket2 0x28224bb⟩,
      ⟨1, 3, extendPacket2 0x25da002a⟩,
      ⟨1, 4, extendPacket2 0xda024bb⟩,
      ⟨1, 5, extendPacket2 0x2a8⟩,
      ⟨1, 6, extendPacket2 0x14b⟩,
      ⟨2, 3, extendPacket2 0x1c30000⟩,
      ⟨2, 4, extendPacket2 0xd8a1492⟩,
      ⟨2, 6, extendPacket2 0x25da⟩,
      ⟨3, 4, extendPacket2 0x2a1492⟩,
      ⟨3, 6, extendPacket2 0x14b⟩,
      ⟨4, 5, extendPacket2 0x5002⟩,
      ⟨4, 6, extendPacket2 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1720172, extendPacket2 0x10001, extendPacket2 0x11221122⟩,
      ⟨extendPacket2 0x290083, extendPacket2 0xe0005, extendPacket2 0x2a801221⟩,
      ⟨extendPacket2 0x230027, extendPacket2 0x430017, extendPacket2 0x33000303⟩,
      ⟨extendPacket2 0x1a0172, extendPacket2 0x450001, extendPacket2 0x8a20000⟩], [
      ⟨0, 1, extendPacket2 0x3ec80282⟩,
      ⟨0, 2, extendPacket2 0x2821492⟩,
      ⟨0, 3, extendPacket2 0x3410000⟩,
      ⟨0, 4, extendPacket2 0x282⟩,
      ⟨0, 6, extendPacket2 0x141a0000⟩,
      ⟨1, 2, extendPacket2 0x2ad20161⟩,
      ⟨1, 3, extendPacket2 0x28500000⟩,
      ⟨1, 6, extendPacket2 0xd8a0000⟩,
      ⟨2, 3, extendPacket2 0x1c30000⟩,
      ⟨2, 4, extendPacket2 0xc63014b⟩,
      ⟨2, 6, extendPacket2 0x2820000⟩,
      ⟨4, 6, extendPacket2 0x24330000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x890041, extendPacket2 0x4e005c, extendPacket2 0x20c15050⟩,
      ⟨extendPacket2 0x1700e8, extendPacket2 0x5b0060, extendPacket2 0x41415280⟩,
      ⟨extendPacket2 0x2e0009, extendPacket2 0x5d007c, extendPacket2 0x618002d0⟩], [
      ⟨0, 1, extendPacket2 0x24190000⟩,
      ⟨0, 2, extendPacket2 0x1e92850⟩,
      ⟨0, 4, extendPacket2 0x3281⟩,
      ⟨0, 5, extendPacket2 0x1918⟩,
      ⟨0, 6, extendPacket2 0x3410000⟩,
      ⟨1, 2, extendPacket2 0x1c30000⟩,
      ⟨1, 4, extendPacket2 0x60010000⟩,
      ⟨2, 4, extendPacket2 0x45f15002⟩,
      ⟨2, 5, extendPacket2 0x282⟩,
      ⟨2, 6, extendPacket2 0x3410000⟩,
      ⟨3, 4, extendPacket2 0x5002⟩,
      ⟨3, 5, extendPacket2 0x282⟩,
      ⟨4, 5, extendPacket2 0x4490⟩,
      ⟨4, 6, extendPacket2 0x1c30000⟩,
      ⟨5, 6, extendPacket2 0x14b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2605
