import Levine.ChartWalshData.SignedPivot4_472Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_472

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xaa00aa00a900a3], 7, ![
    ⟨extendPacket4 0x510051007a00d1, extendPacket4 0x5401540118826441⟩,
    ⟨extendPacket4 0xa400a400a400a4, extendPacket4 0x4808480848084808⟩,
    ⟨extendPacket4 0x72007200590008, extendPacket4 0x670267022b817f80⟩,
    ⟨extendPacket4 0x10001000100010, extendPacket4 0x4000400040004⟩,
    ⟨extendPacket4 0xc800c800c80072, extendPacket4 0x4e904e904e906702⟩,
    ⟨extendPacket4 0xe000e000e00040, extendPacket4 0x3120312031200150⟩,
    ⟨extendPacket4 0x880088008800e0, extendPacket4 0x4fc04fc04fc03120⟩], [
    ⟨16, [
      ⟨extendPacket4 0x330033006c0007, extendPacket4 0xd000d00120013, extendPacket4 0x30303030618004b⟩,
      ⟨extendPacket4 0x3d003d0006000f, extendPacket4 0x130013001b0017, extendPacket4 0x42094209001e004b⟩,
      ⟨extendPacket4 0x1e001e00250007, extendPacket4 0x160016001e0013, extendPacket4 0x4092409205050000⟩,
      ⟨extendPacket4 0x2d002d002e0007, extendPacket4 0x1b001b002b0013, extendPacket4 0x285028501860000⟩,
      ⟨extendPacket4 0xe000e000d0007, extendPacket4 0x1e001e002e0013, extendPacket4 0x1e001e02850000⟩,
      ⟨extendPacket4 0x50005006c0007, extendPacket4 0x2b002b00120013, extendPacket4 0x505050500000000⟩,
      ⟨extendPacket4 0x260026006c0007, extendPacket4 0x2e002e00120013, extendPacket4 0x606060600000000⟩], [
      ⟨0, 1, extendPacket4 0xc0b0c0b08880000⟩,
      ⟨0, 2, extendPacket4 0x567b567b19184459⟩,
      ⟨0, 3, extendPacket4 0x405b405b08880000⟩,
      ⟨0, 4, extendPacket4 0x888088800d34408⟩,
      ⟨0, 5, extendPacket4 0x453045300d30000⟩,
      ⟨1, 2, extendPacket4 0xf3b0f3b48d04139⟩,
      ⟨1, 3, extendPacket4 0x405b405b085b0000⟩,
      ⟨1, 4, extendPacket4 0x49b1⟩,
      ⟨2, 3, extendPacket4 0x252025202820000⟩,
      ⟨2, 4, extendPacket4 0x888088847eb0c0b⟩,
      ⟨2, 5, extendPacket4 0x1742174213c10000⟩,
      ⟨3, 4, extendPacket4 0xd000d004500000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x23002300230017, extendPacket4 0x500050005001b, extendPacket4 0x30303030303004b⟩,
      ⟨extendPacket4 0x150015003e001f, extendPacket4 0x2300230023001f, extendPacket4 0x9090909410a004b⟩,
      ⟨extendPacket4 0x360036001d0017, extendPacket4 0x2600260026001b, extendPacket4 0xa0a0a0a42090000⟩], [
      ⟨0, 1, extendPacket4 0xc0b0c0b408b0000⟩,
      ⟨0, 2, extendPacket4 0x1273127312734459⟩,
      ⟨0, 4, extendPacket4 0x4408⟩,
      ⟨0, 5, extendPacket4 0x453045300d30000⟩,
      ⟨1, 2, extendPacket4 0xf3b0f3b43bb4139⟩,
      ⟨1, 4, extendPacket4 0x49b1⟩,
      ⟨2, 4, extendPacket4 0xc0b⟩,
      ⟨2, 5, extendPacket4 0x1742174213c10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x28002800330008, extendPacket4 0x300030000d0004, extendPacket4 0x780078033002d00⟩,
      ⟨extendPacket4 0x2c002c00160035, extendPacket4 0x42004200130023, extendPacket4 0x78007801e002d00⟩,
      ⟨extendPacket4 0x28002800280008, extendPacket4 0x30003000300004, extendPacket4 0x2d000000⟩], [
      ⟨0, 1, extendPacket4 0x4c504c50582168a0⟩,
      ⟨0, 2, extendPacket4 0x5228522833e06548⟩,
      ⟨0, 3, extendPacket4 0x10f10000⟩,
      ⟨0, 4, extendPacket4 0xa0a0a0a56a80000⟩,
      ⟨0, 5, extendPacket4 0x8886028⟩,
      ⟨1, 2, extendPacket4 0x4961496102824d32⟩,
      ⟨1, 4, extendPacket4 0x282028204830000⟩,
      ⟨1, 5, extendPacket4 0x4803⟩,
      ⟨2, 3, extendPacket4 0x23c20000⟩,
      ⟨2, 4, extendPacket4 0xd690d6923c20000⟩,
      ⟨2, 5, extendPacket4 0x1510151021400560⟩,
      ⟨2, 6, extendPacket4 0x531053100000000⟩,
      ⟨4, 5, extendPacket4 0x282028204830000⟩,
      ⟨4, 6, extendPacket4 0x282028200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_472
