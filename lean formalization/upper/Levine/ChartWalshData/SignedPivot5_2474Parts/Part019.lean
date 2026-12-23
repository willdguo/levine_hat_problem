import Levine.ChartWalshData.SignedPivot5_2474Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_2474

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0xb400bc], 8, ![
    ⟨extendPacket1 0x310031, extendPacket1 0x55015501⟩,
    ⟨extendPacket1 0x720072, extendPacket1 0x67026702⟩,
    ⟨extendPacket1 0x1080184, extendPacket1 0x27800448⟩,
    ⟨extendPacket1 0xd000d0, extendPacket1 0x25042504⟩,
    ⟨extendPacket1 0x18400e0, extendPacket1 0x4482550⟩,
    ⟨extendPacket1 0xe000a0, extendPacket1 0x25502460⟩,
    ⟨extendPacket1 0xa001c8, extendPacket1 0x24600280⟩,
    ⟨extendPacket1 0x1000100, extendPacket1 0x58005800⟩], [
    ⟨16, [
      ⟨extendPacket1 0x310031, extendPacket1 0x10001, extendPacket1 0x55005500⟩,
      ⟨extendPacket1 0x430043, extendPacket1 0x30003, extendPacket1 0x30033003⟩,
      ⟨extendPacket1 0x10801c7, extendPacket1 0x40007, extendPacket1 0x7802409⟩,
      ⟨extendPacket1 0x2e01c6, extendPacket1 0x1e001e, extendPacket1 0x60066006⟩,
      ⟨extendPacket1 0x1e800b5, extendPacket1 0x240085, extendPacket1 0x2d00909⟩,
      ⟨extendPacket1 0x101e1, extendPacket1 0x290089, extendPacket1 0x552805⟩], [
      ⟨0, 1, extendPacket1 0x740b552a⟩,
      ⟨0, 2, extendPacket1 0x5002⟩,
      ⟨0, 3, extendPacket1 0x4bf543d⟩,
      ⟨0, 4, extendPacket1 0x4cc46922⟩,
      ⟨0, 5, extendPacket1 0x1970000⟩,
      ⟨0, 7, extendPacket1 0x528⟩,
      ⟨1, 2, extendPacket1 0x6922016f⟩,
      ⟨1, 3, extendPacket1 0x6a370117⟩,
      ⟨1, 4, extendPacket1 0x25e6204e⟩,
      ⟨1, 5, extendPacket1 0x36d0000⟩,
      ⟨1, 7, extendPacket1 0x2121⟩,
      ⟨2, 3, extendPacket1 0x3150447⟩,
      ⟨2, 4, extendPacket1 0x5500000⟩,
      ⟨2, 5, extendPacket1 0x1970000⟩,
      ⟨2, 7, extendPacket1 0x1c3e⟩,
      ⟨3, 4, extendPacket1 0x4c7016f⟩,
      ⟨3, 5, extendPacket1 0x1970000⟩,
      ⟨3, 7, extendPacket1 0x1916⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e0001, extendPacket1 0x360019, extendPacket1 0x1980055⟩,
      ⟨extendPacket1 0x1c60002, extendPacket1 0x3a002a, extendPacket1 0x1e0606⟩,
      ⟨extendPacket1 0x1a8000f, extendPacket1 0x440047, extendPacket1 0x1e00483⟩,
      ⟨extendPacket1 0x201f8, extendPacket1 0x4a0058, extendPacket1 0x6602d0⟩], [
      ⟨0, 1, extendPacket1 0x271c23a3⟩,
      ⟨0, 2, extendPacket1 0x4e3e0117⟩,
      ⟨0, 3, extendPacket1 0x5286835⟩,
      ⟨0, 4, extendPacket1 0x5500117⟩,
      ⟨0, 5, extendPacket1 0x20ce0550⟩,
      ⟨0, 6, extendPacket1 0x6bd⟩,
      ⟨1, 2, extendPacket1 0x49940282⟩,
      ⟨1, 3, extendPacket1 0x4b96⟩,
      ⟨1, 4, extendPacket1 0x4c70000⟩,
      ⟨1, 5, extendPacket1 0x1ef0282⟩,
      ⟨1, 6, extendPacket1 0x1ef0282⟩,
      ⟨2, 3, extendPacket1 0x550⟩,
      ⟨2, 4, extendPacket1 0x4bf0000⟩,
      ⟨2, 5, extendPacket1 0x1970000⟩,
      ⟨2, 6, extendPacket1 0x1ef0282⟩,
      ⟨3, 4, extendPacket1 0x4bf016f⟩,
      ⟨3, 5, extendPacket1 0x1970117⟩,
      ⟨3, 6, extendPacket1 0x1ef0282⟩,
      ⟨4, 6, extendPacket1 0x2fa⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1f0003, extendPacket1 0x1f0033, extendPacket1 0x4830303⟩,
      ⟨extendPacket1 0x6c000e, extendPacket1 0x34005e, extendPacket1 0x6180186⟩,
      ⟨extendPacket1 0x2c000d, extendPacket1 0x54006d, extendPacket1 0x2a80285⟩,
      ⟨extendPacket1 0x30003, extendPacket1 0x630033, extendPacket1 0x330000⟩], [
      ⟨0, 1, extendPacket1 0x52823a3⟩,
      ⟨0, 2, extendPacket1 0x1970447⟩,
      ⟨0, 3, extendPacket1 0x24096d1d⟩,
      ⟨0, 4, extendPacket1 0x197016f⟩,
      ⟨0, 5, extendPacket1 0x24710000⟩,
      ⟨0, 6, extendPacket1 0x1ef0395⟩,
      ⟨1, 2, extendPacket1 0x1970282⟩,
      ⟨1, 3, extendPacket1 0x2824b96⟩,
      ⟨1, 4, extendPacket1 0x1970000⟩,
      ⟨1, 5, extendPacket1 0x2fa0282⟩,
      ⟨1, 6, extendPacket1 0x2fa0282⟩,
      ⟨2, 3, extendPacket1 0x2820550⟩,
      ⟨2, 5, extendPacket1 0x780000⟩,
      ⟨2, 6, extendPacket1 0x1ef0000⟩,
      ⟨3, 4, extendPacket1 0x16f⟩,
      ⟨3, 5, extendPacket1 0x117⟩,
      ⟨4, 5, extendPacket1 0x780000⟩,
      ⟨4, 6, extendPacket1 0x780282⟩,
      ⟨5, 6, extendPacket1 0x780282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2474
