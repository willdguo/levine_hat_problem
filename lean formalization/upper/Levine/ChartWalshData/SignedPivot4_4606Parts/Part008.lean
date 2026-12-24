import Levine.ChartWalshData.SignedPivot4_4606Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 4606 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4606 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 4606 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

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

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x24], 7, ![
    ⟨extendPacket4 0x91, extendPacket4 0x1101⟩,
    ⟨extendPacket4 0x52, extendPacket4 0x6c32⟩,
    ⟨extendPacket4 0xc8, extendPacket4 0x3180⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x24, extendPacket4 0x7938⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x4440⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x4e00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x81, extendPacket4 0x9, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x90, extendPacket4 0x28, extendPacket4 0x4444⟩,
      ⟨extendPacket4 0x67, extendPacket4 0x33, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x44, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0x82, extendPacket4 0x4a, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x27, extendPacket4 0x53, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x54, extendPacket4 0x618⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0x7d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x62ea⟩,
      ⟨0, 2, extendPacket4 0x3003⟩,
      ⟨0, 3, extendPacket4 0x111e⟩,
      ⟨0, 4, extendPacket4 0x189⟩,
      ⟨0, 5, extendPacket4 0x642⟩,
      ⟨0, 6, extendPacket4 0x1742⟩,
      ⟨1, 2, extendPacket4 0x668⟩,
      ⟨1, 3, extendPacket4 0x6482⟩,
      ⟨1, 4, extendPacket4 0x26e2⟩,
      ⟨1, 5, extendPacket4 0x676⟩,
      ⟨1, 6, extendPacket4 0x4416⟩,
      ⟨2, 3, extendPacket4 0x1e⟩,
      ⟨2, 4, extendPacket4 0x2103⟩,
      ⟨3, 4, extendPacket4 0x1e⟩,
      ⟨3, 5, extendPacket4 0x642⟩,
      ⟨3, 6, extendPacket4 0x65c⟩,
      ⟨4, 5, extendPacket4 0x4254⟩,
      ⟨4, 6, extendPacket4 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb, extendPacket4 0x7, extendPacket4 0x4cb3⟩,
      ⟨extendPacket4 0x49, extendPacket4 0xd, extendPacket4 0x2094⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x10, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x21, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x2e, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x4fbf⟩,
      ⟨0, 2, extendPacket4 0x2103⟩,
      ⟨0, 3, extendPacket4 0x1e⟩,
      ⟨0, 4, extendPacket4 0x1100⟩,
      ⟨0, 5, extendPacket4 0x16cb⟩,
      ⟨1, 2, extendPacket4 0x49c9⟩,
      ⟨1, 3, extendPacket4 0x676⟩,
      ⟨1, 4, extendPacket4 0x4840⟩,
      ⟨1, 5, extendPacket4 0x676⟩,
      ⟨2, 3, extendPacket4 0x208a⟩,
      ⟨2, 4, extendPacket4 0x2103⟩,
      ⟨2, 5, extendPacket4 0x642⟩,
      ⟨3, 5, extendPacket4 0x65c⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xbe, extendPacket4 0x16, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x17, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x26, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0x25, extendPacket4 0x39, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x6a, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x1a3⟩,
      ⟨0, 2, extendPacket4 0x2103⟩,
      ⟨0, 3, extendPacket4 0x197⟩,
      ⟨0, 4, extendPacket4 0x111e⟩,
      ⟨0, 5, extendPacket4 0x1089⟩,
      ⟨1, 2, extendPacket4 0x642⟩,
      ⟨1, 3, extendPacket4 0x26d6⟩,
      ⟨1, 4, extendPacket4 0x49fd⟩,
      ⟨1, 5, extendPacket4 0x6e88⟩,
      ⟨1, 6, extendPacket4 0xc62⟩,
      ⟨2, 3, extendPacket4 0x2103⟩,
      ⟨2, 4, extendPacket4 0x189⟩,
      ⟨2, 5, extendPacket4 0x26c8⟩,
      ⟨3, 4, extendPacket4 0x1e⟩,
      ⟨3, 5, extendPacket4 0x642⟩,
      ⟨3, 6, extendPacket4 0x1e⟩,
      ⟨4, 5, extendPacket4 0x4408⟩,
      ⟨4, 6, extendPacket4 0xc56⟩,
      ⟨5, 6, extendPacket4 0xc48⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1b, extendPacket4 0xf, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x3e, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x92, extendPacket4 0x42, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x6d, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x45b5⟩,
      ⟨0, 3, extendPacket4 0x1e⟩,
      ⟨0, 5, extendPacket4 0x189⟩,
      ⟨0, 6, extendPacket4 0x7cb⟩,
      ⟨1, 2, extendPacket4 0x26e2⟩,
      ⟨1, 3, extendPacket4 0x26d6⟩,
      ⟨1, 4, extendPacket4 0x2b17⟩,
      ⟨1, 5, extendPacket4 0x2a9e⟩,
      ⟨1, 6, extendPacket4 0x2aaa⟩,
      ⟨2, 5, extendPacket4 0x189⟩,
      ⟨2, 6, extendPacket4 0x7cb⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 6, extendPacket4 0x65c⟩,
      ⟨4, 5, extendPacket4 0x4416⟩,
      ⟨4, 6, extendPacket4 0xc56⟩,
      ⟨5, 6, extendPacket4 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1, extendPacket4 0x29, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x43, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x7a, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x197⟩,
      ⟨0, 3, extendPacket4 0x197⟩,
      ⟨0, 5, extendPacket4 0x189⟩,
      ⟨0, 6, extendPacket4 0x7cb⟩,
      ⟨1, 3, extendPacket4 0x676⟩,
      ⟨1, 4, extendPacket4 0xc56⟩,
      ⟨1, 5, extendPacket4 0xa0a⟩,
      ⟨1, 6, extendPacket4 0xc48⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 6, extendPacket4 0x65c⟩,
      ⟨4, 6, extendPacket4 0xa14⟩,
      ⟨5, 6, extendPacket4 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x13, extendPacket4 0x4b, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x62, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x65, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x9a, extendPacket4 0x6, extendPacket4 0x4092⟩,
      ⟨extendPacket4 0x42, extendPacket4 0xa, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0xb5, extendPacket4 0x11, extendPacket4 0x6018⟩,
      ⟨extendPacket4 0xa5, extendPacket4 0x19, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x62de⟩,
      ⟨0, 2, extendPacket4 0x189⟩,
      ⟨0, 3, extendPacket4 0x197⟩,
      ⟨0, 4, extendPacket4 0x197⟩,
      ⟨0, 5, extendPacket4 0x7cb⟩,
      ⟨0, 6, extendPacket4 0x7cb⟩,
      ⟨1, 2, extendPacket4 0x459f⟩,
      ⟨1, 3, extendPacket4 0x649c⟩,
      ⟨1, 4, extendPacket4 0x4fa1⟩,
      ⟨1, 5, extendPacket4 0x68ca⟩,
      ⟨1, 6, extendPacket4 0x4874⟩,
      ⟨2, 3, extendPacket4 0x2103⟩,
      ⟨2, 4, extendPacket4 0x2103⟩,
      ⟨2, 5, extendPacket4 0x7cb⟩,
      ⟨2, 6, extendPacket4 0x189⟩,
      ⟨3, 4, extendPacket4 0x1e⟩,
      ⟨3, 6, extendPacket4 0x642⟩,
      ⟨4, 6, extendPacket4 0xc56⟩,
      ⟨5, 6, extendPacket4 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x18, extendPacket4 0x4c, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x50, extendPacket4 0x68, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0x52, extendPacket4 0x2, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x8a, extendPacket4 0xe, extendPacket4 0x186⟩], [
      ⟨1, 2, extendPacket4 0x197⟩,
      ⟨1, 3, extendPacket4 0xc56⟩,
      ⟨1, 6, extendPacket4 0xc48⟩,
      ⟨2, 3, extendPacket4 0x1e⟩,
      ⟨2, 6, extendPacket4 0x7cb⟩,
      ⟨3, 5, extendPacket4 0x1e⟩,
      ⟨3, 6, extendPacket4 0x1e⟩,
      ⟨5, 6, extendPacket4 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xd8, extendPacket4 0xc, extendPacket4 0x2094⟩,
      ⟨extendPacket4 0x66, extendPacket4 0x1a, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x24, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0xf6, extendPacket4 0x32, extendPacket4 0x410a⟩], [
      ⟨1, 2, extendPacket4 0x6349⟩,
      ⟨1, 3, extendPacket4 0x1e⟩,
      ⟨1, 4, extendPacket4 0x62c0⟩,
      ⟨1, 5, extendPacket4 0x1e⟩,
      ⟨2, 3, extendPacket4 0x2094⟩,
      ⟨2, 4, extendPacket4 0x2103⟩,
      ⟨2, 5, extendPacket4 0x208a⟩,
      ⟨3, 4, extendPacket4 0x1e⟩,
      ⟨4, 5, extendPacket4 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xd3, extendPacket4 0xb, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x18, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x6d, extendPacket4 0x1d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0xba9⟩,
      ⟨0, 2, extendPacket4 0x2103⟩,
      ⟨0, 4, extendPacket4 0x189⟩,
      ⟨1, 2, extendPacket4 0x2129⟩,
      ⟨1, 3, extendPacket4 0x34⟩,
      ⟨1, 4, extendPacket4 0xa14⟩,
      ⟨2, 3, extendPacket4 0x1e⟩,
      ⟨2, 4, extendPacket4 0x211d⟩,
      ⟨3, 4, extendPacket4 0x34⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606
