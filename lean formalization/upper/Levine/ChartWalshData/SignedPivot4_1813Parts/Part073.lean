import Levine.ChartWalshData.SignedPivot4_1813Parts.Part072

namespace Levine.ChartWalshPrice.SignedPivot4_1813

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket14 := widen 8 1 0

def packet14 : Section.Packet :=
  ⟨1, masks 8 1 [0x6e0062], 7, ![
    ⟨extendPacket14 0x710071, extendPacket14 0x50015001⟩,
    ⟨extendPacket14 0xd20064, extendPacket14 0x1427d28⟩,
    ⟨extendPacket14 0x240088, extendPacket14 0x78081d80⟩,
    ⟨extendPacket14 0x100010, extendPacket14 0x40004⟩,
    ⟨extendPacket14 0x6000d2, extendPacket14 0x5500142⟩,
    ⟨extendPacket14 0xc80060, extendPacket14 0x18a00550⟩,
    ⟨extendPacket14 0x800080, extendPacket14 0x62006200⟩], [
    ⟨8, [
      ⟨extendPacket14 0x240005, extendPacket14 0x4000b, extendPacket14 0x7800002d⟩,
      ⟨extendPacket14 0x610004, extendPacket14 0x90022, extendPacket14 0x50057800⟩,
      ⟨extendPacket14 0x450008, extendPacket14 0xd0044, extendPacket14 0x28051980⟩,
      ⟨extendPacket14 0x10074, extendPacket14 0x19000a, extendPacket14 0x4114210c⟩,
      ⟨extendPacket14 0xb900fc, extendPacket14 0x21000e, extendPacket14 0x40a1408c⟩,
      ⟨extendPacket14 0x1a008d, extendPacket14 0x22000f, extendPacket14 0x1122002d⟩,
      ⟨extendPacket14 0xd80005, extendPacket14 0x28000b, extendPacket14 0x10a40000⟩,
      ⟨extendPacket14 0x170005, extendPacket14 0x4f000b, extendPacket14 0x4b0000⟩,
      ⟨extendPacket14 0x860005, extendPacket14 0x1e000b, extendPacket14 0x1e0000⟩,
      ⟨extendPacket14 0x7b0005, extendPacket14 0x2b000b, extendPacket14 0x660000⟩], [
      ⟨0, 1, extendPacket14 0x11690000⟩,
      ⟨0, 2, extendPacket14 0x70284209⟩,
      ⟨0, 3, extendPacket14 0x10295280⟩,
      ⟨0, 4, extendPacket14 0x52720000⟩,
      ⟨0, 5, extendPacket14 0x4a815280⟩,
      ⟨0, 6, extendPacket14 0x10290000⟩,
      ⟨1, 2, extendPacket14 0x19b3⟩,
      ⟨1, 3, extendPacket14 0x1123281⟩,
      ⟨1, 4, extendPacket14 0x1120000⟩,
      ⟨1, 5, extendPacket14 0x1402a80⟩,
      ⟨1, 6, extendPacket14 0x521801⟩,
      ⟨2, 3, extendPacket14 0x3221019a⟩,
      ⟨2, 4, extendPacket14 0x107b0000⟩,
      ⟨2, 6, extendPacket14 0x1029019a⟩,
      ⟨3, 5, extendPacket14 0x8880000⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x700019, extendPacket14 0x180065, extendPacket14 0x5500891⟩,
      ⟨extendPacket14 0xa000c, extendPacket14 0x2a0066, extendPacket14 0x1e00198⟩,
      ⟨extendPacket14 0x6009d, extendPacket14 0x5e0007, extendPacket14 0x1e1089⟩,
      ⟨extendPacket14 0xd00a3, extendPacket14 0x6d0011, extendPacket14 0x2d4141⟩,
      ⟨extendPacket14 0x25004a, extendPacket14 0x1d001c, extendPacket14 0x50510c2⟩,
      ⟨extendPacket14 0x2e003b, extendPacket14 0x2e001d, extendPacket14 0x1864803⟩], [
      ⟨0, 1, extendPacket14 0x1401089⟩,
      ⟨0, 2, extendPacket14 0x8284209⟩,
      ⟨0, 3, extendPacket14 0x4209⟩,
      ⟨0, 4, extendPacket14 0x146b019a⟩,
      ⟨0, 5, extendPacket14 0x4a2110db⟩,
      ⟨0, 6, extendPacket14 0x10291089⟩,
      ⟨1, 2, extendPacket14 0x8280000⟩,
      ⟨1, 3, extendPacket14 0x1801⟩,
      ⟨1, 4, extendPacket14 0x521801⟩,
      ⟨1, 5, extendPacket14 0x87a199b⟩,
      ⟨1, 6, extendPacket14 0x52199b⟩,
      ⟨2, 3, extendPacket14 0x19a⟩,
      ⟨2, 4, extendPacket14 0x143901c8⟩,
      ⟨2, 5, extendPacket14 0x42a90000⟩,
      ⟨2, 6, extendPacket14 0x18010000⟩,
      ⟨3, 4, extendPacket14 0x1c8⟩,
      ⟨4, 6, extendPacket14 0x520000⟩,
      ⟨5, 6, extendPacket14 0x8280000⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0xb0015, extendPacket14 0x330003, extendPacket14 0x4cb30909⟩,
      ⟨extendPacket14 0xc0001, extendPacket14 0x740029, extendPacket14 0x1e04141⟩,
      ⟨extendPacket14 0xf6001d, extendPacket14 0x60047, extendPacket14 0x48481089⟩,
      ⟨extendPacket14 0x87005a, extendPacket14 0x70014, extendPacket14 0x90910c2⟩,
      ⟨extendPacket14 0x7a002b, extendPacket14 0x320015, extendPacket14 0xc124803⟩], [
      ⟨0, 1, extendPacket14 0x1120000⟩,
      ⟨0, 2, extendPacket14 0x42095280⟩,
      ⟨0, 3, extendPacket14 0x4209⟩,
      ⟨0, 4, extendPacket14 0x4619425b⟩,
      ⟨0, 5, extendPacket14 0x42a94209⟩,
      ⟨0, 6, extendPacket14 0x1089⟩,
      ⟨1, 2, extendPacket14 0x199b⟩,
      ⟨1, 4, extendPacket14 0x1401801⟩,
      ⟨1, 5, extendPacket14 0x1e00000⟩,
      ⟨1, 6, extendPacket14 0x140019a⟩,
      ⟨2, 4, extendPacket14 0x1c8⟩,
      ⟨2, 5, extendPacket14 0xa00000⟩,
      ⟨2, 6, extendPacket14 0x19a⟩,
      ⟨3, 4, extendPacket14 0x1c8⟩,
      ⟨4, 5, extendPacket14 0x1c8⟩,
      ⟨5, 6, extendPacket14 0xa00000⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x600014, extendPacket14 0x10002a, extendPacket14 0x5504848⟩,
      ⟨extendPacket14 0x110018, extendPacket14 0x11004c, extendPacket14 0x44111980⟩,
      ⟨extendPacket14 0x7000d, extendPacket14 0x47004f, extendPacket14 0x4b1089⟩,
      ⟨extendPacket14 0x3e003e, extendPacket14 0x260016, extendPacket14 0x410a410a⟩,
      ⟨extendPacket14 0x60004f, extendPacket14 0x100017, extendPacket14 0x4b⟩], [
      ⟨0, 1, extendPacket14 0x425b0000⟩,
      ⟨0, 2, extendPacket14 0x42095280⟩,
      ⟨0, 3, extendPacket14 0x4209⟩,
      ⟨0, 4, extendPacket14 0x4619425b⟩,
      ⟨0, 5, extendPacket14 0x5280⟩,
      ⟨0, 6, extendPacket14 0x10291089⟩,
      ⟨1, 2, extendPacket14 0x140199b⟩,
      ⟨1, 4, extendPacket14 0x1400550⟩,
      ⟨1, 5, extendPacket14 0x11219c9⟩,
      ⟨1, 6, extendPacket14 0x52199b⟩,
      ⟨2, 4, extendPacket14 0x550⟩,
      ⟨2, 5, extendPacket14 0x42090000⟩,
      ⟨2, 6, extendPacket14 0x10290000⟩,
      ⟨3, 4, extendPacket14 0x1c8⟩,
      ⟨4, 5, extendPacket14 0x1c8⟩]⟩,
    ⟨8, [
      ⟨extendPacket14 0x1b0088, extendPacket14 0x3b0004, extendPacket14 0x4831980⟩,
      ⟨extendPacket14 0x2f0011, extendPacket14 0x370021, extendPacket14 0x4835500⟩,
      ⟨extendPacket14 0x1b00f9, extendPacket14 0x3b0005, extendPacket14 0x4c80⟩], [
      ⟨0, 1, extendPacket14 0x912⟩,
      ⟨0, 2, extendPacket14 0x18015280⟩,
      ⟨0, 3, extendPacket14 0x10290000⟩,
      ⟨0, 5, extendPacket14 0x5a085280⟩,
      ⟨1, 2, extendPacket14 0x520502⟩,
      ⟨1, 3, extendPacket14 0x520000⟩,
      ⟨1, 5, extendPacket14 0x502⟩,
      ⟨2, 3, extendPacket14 0x18010000⟩,
      ⟨2, 4, extendPacket14 0x4420000⟩,
      ⟨2, 5, extendPacket14 0x52800000⟩,
      ⟨3, 4, extendPacket14 0x4420000⟩,
      ⟨3, 5, extendPacket14 0x8880000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1813
