import Levine.ChartWalshData.SignedPivot4_5050Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5050

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5050 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5050 ledger0.rates packet1 = true)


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
def block1 : Section.Block 4 5050 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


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
theorem paid1 : Section.Scores.paid block1 = true :=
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
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x16], 7, ![
    ⟨extendPacket2 0x21, extendPacket2 0x5411⟩,
    ⟨extendPacket2 0x92, extendPacket2 0x4012⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x40, extendPacket2 0xa04⟩,
    ⟨extendPacket2 0xd4, extendPacket2 0x5408⟩,
    ⟨extendPacket2 0x60, extendPacket2 0xb40⟩,
    ⟨extendPacket2 0xe0, extendPacket2 0x2d20⟩], [
    ⟨16, [
      ⟨extendPacket2 0x21, extendPacket2 0x1, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xf3, extendPacket2 0xb, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x46, extendPacket2 0x12, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x1a, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x33, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x5011⟩,
      ⟨0, 2, extendPacket2 0x5326⟩,
      ⟨0, 3, extendPacket2 0x67e⟩,
      ⟨0, 4, extendPacket2 0x5011⟩,
      ⟨0, 5, extendPacket2 0x13⟩,
      ⟨1, 2, extendPacket2 0x549⟩,
      ⟨1, 4, extendPacket2 0x4422⟩,
      ⟨1, 5, extendPacket2 0x13⟩,
      ⟨2, 3, extendPacket2 0xf69⟩,
      ⟨2, 5, extendPacket2 0x324⟩,
      ⟨2, 6, extendPacket2 0x1e00⟩,
      ⟨3, 4, extendPacket2 0x66d⟩,
      ⟨3, 6, extendPacket2 0xbc0⟩,
      ⟨4, 6, extendPacket2 0x15c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe, extendPacket2 0x1e, extendPacket2 0x4092⟩,
      ⟨extendPacket2 0xfa, extendPacket2 0x26, extendPacket2 0x2442⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x29, extendPacket2 0x55⟩,
      ⟨extendPacket2 0xfc, extendPacket2 0x3c, extendPacket2 0x2244⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x55, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x80, extendPacket2 0x60, extendPacket2 0x660⟩], [
      ⟨0, 1, extendPacket2 0x4098⟩,
      ⟨0, 2, extendPacket2 0x43af⟩,
      ⟨0, 3, extendPacket2 0x46f5⟩,
      ⟨0, 4, extendPacket2 0x4431⟩,
      ⟨0, 5, extendPacket2 0x549⟩,
      ⟨0, 6, extendPacket2 0x54ab⟩,
      ⟨1, 2, extendPacket2 0x61d8⟩,
      ⟨1, 3, extendPacket2 0x13⟩,
      ⟨1, 4, extendPacket2 0x4422⟩,
      ⟨1, 5, extendPacket2 0x1f3⟩,
      ⟨2, 3, extendPacket2 0x26cd⟩,
      ⟨2, 4, extendPacket2 0x2140⟩,
      ⟨2, 6, extendPacket2 0x4a9⟩,
      ⟨3, 4, extendPacket2 0x2c4⟩,
      ⟨4, 5, extendPacket2 0x1e0⟩,
      ⟨4, 6, extendPacket2 0x1420⟩,
      ⟨5, 6, extendPacket2 0x66d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf4, extendPacket2 0x38, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xe0, extendPacket2 0x40, extendPacket2 0x2d00⟩,
      ⟨extendPacket2 0xe8, extendPacket2 0x44, extendPacket2 0x5280⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x62, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x66, extendPacket2 0x8a2⟩], [
      ⟨0, 2, extendPacket2 0x5558⟩,
      ⟨0, 3, extendPacket2 0x5002⟩,
      ⟨0, 4, extendPacket2 0x5002⟩,
      ⟨0, 5, extendPacket2 0x5002⟩,
      ⟨0, 6, extendPacket2 0x45c2⟩,
      ⟨1, 2, extendPacket2 0x2a93⟩,
      ⟨2, 3, extendPacket2 0x549⟩,
      ⟨2, 5, extendPacket2 0x2a80⟩,
      ⟨2, 6, extendPacket2 0x66d⟩,
      ⟨4, 6, extendPacket2 0x15c0⟩,
      ⟨5, 6, extendPacket2 0x78d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xfd, extendPacket2 0x15, extendPacket2 0x2d00⟩,
      ⟨extendPacket2 0xf2, extendPacket2 0x22, extendPacket2 0x942⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x25, extendPacket2 0x20c1⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x37, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x408b⟩,
      ⟨0, 2, extendPacket2 0x4d26⟩,
      ⟨0, 4, extendPacket2 0x13⟩,
      ⟨0, 5, extendPacket2 0x1e0⟩,
      ⟨0, 6, extendPacket2 0x15c0⟩,
      ⟨1, 2, extendPacket2 0x4cc6⟩,
      ⟨1, 4, extendPacket2 0x13⟩,
      ⟨1, 5, extendPacket2 0x1e0⟩,
      ⟨2, 4, extendPacket2 0x29a4⟩,
      ⟨2, 5, extendPacket2 0x2844⟩,
      ⟨2, 6, extendPacket2 0x1704⟩,
      ⟨5, 6, extendPacket2 0x78d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9c, extendPacket2 0x1c, extendPacket2 0x210c⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x2d, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x51, extendPacket2 0x2121⟩,
      ⟨extendPacket2 0x3c, extendPacket2 0x54, extendPacket2 0x2a8⟩], [
      ⟨0, 2, extendPacket2 0x6491⟩,
      ⟨0, 3, extendPacket2 0x66d⟩,
      ⟨0, 4, extendPacket2 0x4431⟩,
      ⟨0, 5, extendPacket2 0x4a9⟩,
      ⟨0, 6, extendPacket2 0x1169⟩,
      ⟨1, 2, extendPacket2 0x4431⟩,
      ⟨1, 4, extendPacket2 0x4431⟩,
      ⟨2, 3, extendPacket2 0x20a0⟩,
      ⟨2, 4, extendPacket2 0x1e0⟩,
      ⟨2, 5, extendPacket2 0x4a9⟩,
      ⟨2, 6, extendPacket2 0x37a4⟩,
      ⟨3, 4, extendPacket2 0x66d⟩,
      ⟨3, 5, extendPacket2 0x324⟩,
      ⟨4, 6, extendPacket2 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xfb, extendPacket2 0xf, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x4b, extendPacket2 0x2121⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x4f, extendPacket2 0x40a1⟩], [
      ⟨0, 2, extendPacket2 0x549⟩,
      ⟨0, 6, extendPacket2 0x45c2⟩,
      ⟨2, 6, extendPacket2 0x25e9⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x9a, extendPacket2 0x6, extendPacket2 0x3300⟩,
      ⟨extendPacket2 0xda, extendPacket2 0xe, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x4e, extendPacket2 0x16, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x94, extendPacket2 0x18, extendPacket2 0x120c⟩], [
      ⟨0, 1, extendPacket2 0x1420⟩,
      ⟨0, 2, extendPacket2 0x5558⟩,
      ⟨0, 3, extendPacket2 0x109a⟩,
      ⟨0, 4, extendPacket2 0x5002⟩,
      ⟨0, 6, extendPacket2 0x15c0⟩,
      ⟨1, 2, extendPacket2 0x4431⟩,
      ⟨1, 3, extendPacket2 0x2d7⟩,
      ⟨1, 4, extendPacket2 0x408b⟩,
      ⟨2, 3, extendPacket2 0x78d⟩,
      ⟨2, 4, extendPacket2 0x25e9⟩,
      ⟨3, 4, extendPacket2 0x66d⟩,
      ⟨4, 6, extendPacket2 0x15c0⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x14, extendPacket2 0x78, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x7c, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x5, extendPacket2 0x2a80⟩], [
      ⟨0, 2, extendPacket2 0x2a80⟩,
      ⟨2, 3, extendPacket2 0x2a80⟩,
      ⟨2, 4, extendPacket2 0x2fc9⟩,
      ⟨2, 5, extendPacket2 0x2a80⟩,
      ⟨2, 6, extendPacket2 0x3ea0⟩,
      ⟨4, 6, extendPacket2 0x15c0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5050
