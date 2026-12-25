import Levine.ChartWalshData.SignedPivot5_444Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot5_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x11c00bc], 8, ![
    ⟨extendPacket2 0x1710171, extendPacket2 0x14011401⟩,
    ⟨extendPacket2 0x5a00d2, extendPacket2 0x19826002⟩,
    ⟨extendPacket2 0xec0064, extendPacket2 0x1887808⟩,
    ⟨extendPacket2 0x980090, extendPacket2 0x79840604⟩,
    ⟨extendPacket2 0x2000a0, extendPacket2 0x100610⟩,
    ⟨extendPacket2 0x1880100, extendPacket2 0x38a04120⟩,
    ⟨extendPacket2 0x800088, extendPacket2 0x6007980⟩,
    ⟨extendPacket2 0x1c80140, extendPacket2 0x38c04140⟩], [
    ⟨16, [
      ⟨extendPacket2 0x5a0042, extendPacket2 0x2000a, extendPacket2 0x19800606⟩,
      ⟨extendPacket2 0xc20026, extendPacket2 0xa000e, extendPacket2 0x60060606⟩,
      ⟨extendPacket2 0xe0103, extendPacket2 0x1e0013, extendPacket2 0x208a1212⟩,
      ⟨extendPacket2 0x150016, extendPacket2 0x250016, extendPacket2 0x9091212⟩,
      ⟨extendPacket2 0x8d0042, extendPacket2 0x2d000a, extendPacket2 0x50050000⟩], [
      ⟨0, 1, extendPacket2 0x968208a⟩,
      ⟨0, 2, extendPacket2 0xee3416⟩,
      ⟨0, 3, extendPacket2 0x508d0000⟩,
      ⟨0, 4, extendPacket2 0x214⟩,
      ⟨1, 2, extendPacket2 0x190f0000⟩,
      ⟨1, 3, extendPacket2 0x40040000⟩,
      ⟨1, 4, extendPacket2 0xee0000⟩,
      ⟨1, 5, extendPacket2 0x18010000⟩,
      ⟨2, 3, extendPacket2 0x608e0214⟩,
      ⟨2, 4, extendPacket2 0xee0214⟩,
      ⟨2, 5, extendPacket2 0x10e0000⟩,
      ⟨3, 4, extendPacket2 0x208a0000⟩,
      ⟨3, 5, extendPacket2 0x40040000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x10b0141, extendPacket2 0x130019, extendPacket2 0x4831414⟩,
      ⟨extendPacket2 0x3b0086, extendPacket2 0x2b001e, extendPacket2 0x4803001e⟩,
      ⟨extendPacket2 0x1fc0015, extendPacket2 0x2c0025, extendPacket2 0x408c2409⟩,
      ⟨extendPacket2 0x350033, extendPacket2 0x35002b, extendPacket2 0x9093003⟩,
      ⟨extendPacket2 0x410141, extendPacket2 0x390019, extendPacket2 0x5050000⟩], [
      ⟨0, 1, extendPacket2 0x16883003⟩,
      ⟨0, 2, extendPacket2 0x1089249f⟩,
      ⟨0, 3, extendPacket2 0x568c0415⟩,
      ⟨0, 4, extendPacket2 0x1067149c⟩,
      ⟨0, 5, extendPacket2 0x601149c⟩,
      ⟨1, 2, extendPacket2 0x19e1208a⟩,
      ⟨1, 3, extendPacket2 0x590b0214⟩,
      ⟨1, 4, extendPacket2 0x18ef229e⟩,
      ⟨1, 5, extendPacket2 0x10e208a⟩,
      ⟨2, 3, extendPacket2 0x488c229e⟩,
      ⟨2, 4, extendPacket2 0xee229e⟩,
      ⟨2, 5, extendPacket2 0x986208a⟩,
      ⟨3, 4, extendPacket2 0xee0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1050064, extendPacket2 0xd0004, extendPacket2 0x24097800⟩,
      ⟨extendPacket2 0x2e0085, extendPacket2 0xe002d, extendPacket2 0x208a0924⟩,
      ⟨extendPacket2 0x4f0003, extendPacket2 0x270033, extendPacket2 0x4833030⟩,
      ⟨extendPacket2 0x1050041, extendPacket2 0xd0039, extendPacket2 0x4114⟩], [
      ⟨0, 1, extendPacket2 0x6ef74fc⟩,
      ⟨0, 2, extendPacket2 0xee1c14⟩,
      ⟨0, 3, extendPacket2 0x268b1688⟩,
      ⟨0, 4, extendPacket2 0x1688⟩,
      ⟨0, 5, extendPacket2 0x6010000⟩,
      ⟨1, 2, extendPacket2 0x8886060⟩,
      ⟨1, 3, extendPacket2 0x208a0601⟩,
      ⟨1, 4, extendPacket2 0x6274⟩,
      ⟨1, 5, extendPacket2 0x10e6060⟩,
      ⟨2, 3, extendPacket2 0x1c14⟩,
      ⟨2, 5, extendPacket2 0x98619e1⟩,
      ⟨3, 4, extendPacket2 0x415⟩,
      ⟨3, 5, extendPacket2 0x40ea⟩,
      ⟨4, 5, extendPacket2 0x1e0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_444
