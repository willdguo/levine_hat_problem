import Levine.ChartWalshData.SignedPivot4_4718Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 4718 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4718 ledger0.rates packet5 = true)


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
def block5 : Section.Block 4 4718 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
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
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0xde], 7, ![
    ⟨extendPacket6 0x71, extendPacket6 0x4201⟩,
    ⟨extendPacket6 0xa2, extendPacket6 0x2322⟩,
    ⟨extendPacket6 0xf4, extendPacket6 0x2b28⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x5204⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x140⟩,
    ⟨extendPacket6 0x48, extendPacket6 0x6980⟩,
    ⟨extendPacket6 0x90, extendPacket6 0x4410⟩], [
    ⟨16, [
      ⟨extendPacket6 0xa2, extendPacket6 0x2, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x27, extendPacket6 0x7, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x51, extendPacket6 0x11, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x1c, extendPacket6 0x4848⟩,
      ⟨extendPacket6 0x48, extendPacket6 0x20, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0xbc, extendPacket6 0x24, extendPacket6 0x2a8⟩], [
      ⟨0, 1, extendPacket6 0x415f⟩,
      ⟨0, 2, extendPacket6 0xa87⟩,
      ⟨0, 3, extendPacket6 0x429a⟩,
      ⟨0, 4, extendPacket6 0x3c5⟩,
      ⟨0, 5, extendPacket6 0x4350⟩,
      ⟨1, 2, extendPacket6 0x8a2⟩,
      ⟨1, 3, extendPacket6 0x4350⟩,
      ⟨1, 4, extendPacket6 0x225⟩,
      ⟨1, 5, extendPacket6 0x6035⟩,
      ⟨2, 3, extendPacket6 0x888⟩,
      ⟨2, 4, extendPacket6 0x968⟩,
      ⟨2, 5, extendPacket6 0x1ca⟩,
      ⟨3, 4, extendPacket6 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x13, extendPacket6 0xb, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x76, extendPacket6 0x16, extendPacket6 0x942⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x17, extendPacket6 0x348⟩,
      ⟨extendPacket6 0x9b, extendPacket6 0x23, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x26, extendPacket6 0x208a⟩], [
      ⟨0, 1, extendPacket6 0x2140⟩,
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 4, extendPacket6 0x1ca⟩,
      ⟨0, 5, extendPacket6 0x1ca⟩,
      ⟨1, 2, extendPacket6 0x2285⟩,
      ⟨1, 3, extendPacket6 0x623a⟩,
      ⟨1, 4, extendPacket6 0x20f⟩,
      ⟨1, 5, extendPacket6 0x6035⟩,
      ⟨2, 4, extendPacket6 0x888⟩,
      ⟨2, 5, extendPacket6 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xa, extendPacket6 0x3a, extendPacket6 0x10c2⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0x3d, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x49, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x59, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x26, extendPacket6 0x5e, extendPacket6 0x606⟩], [
      ⟨0, 1, extendPacket6 0x4350⟩,
      ⟨0, 3, extendPacket6 0x1004⟩,
      ⟨0, 4, extendPacket6 0x415f⟩,
      ⟨0, 5, extendPacket6 0x429a⟩,
      ⟨0, 6, extendPacket6 0x468a⟩,
      ⟨1, 2, extendPacket6 0x942⟩,
      ⟨1, 3, extendPacket6 0x1004⟩,
      ⟨1, 4, extendPacket6 0x1e0⟩,
      ⟨1, 5, extendPacket6 0x8a2⟩,
      ⟨1, 6, extendPacket6 0x454f⟩,
      ⟨2, 3, extendPacket6 0x1004⟩,
      ⟨2, 4, extendPacket6 0x8a2⟩,
      ⟨2, 5, extendPacket6 0x1e0⟩,
      ⟨2, 6, extendPacket6 0x4485⟩,
      ⟨4, 5, extendPacket6 0x942⟩,
      ⟨4, 6, extendPacket6 0x5da⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x91, extendPacket6 0x19, extendPacket6 0x1144⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x2a, extendPacket6 0x10a4⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x31, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x45, extendPacket6 0x2121⟩], [
      ⟨0, 1, extendPacket6 0x4350⟩,
      ⟨0, 2, extendPacket6 0x225⟩,
      ⟨0, 3, extendPacket6 0x1004⟩,
      ⟨0, 4, extendPacket6 0x20f⟩,
      ⟨0, 5, extendPacket6 0x3c5⟩,
      ⟨0, 6, extendPacket6 0x20f⟩,
      ⟨1, 2, extendPacket6 0x2365⟩,
      ⟨1, 3, extendPacket6 0x11e4⟩,
      ⟨1, 4, extendPacket6 0x2285⟩,
      ⟨1, 5, extendPacket6 0x63f0⟩,
      ⟨1, 6, extendPacket6 0x2365⟩,
      ⟨3, 4, extendPacket6 0x11ce⟩,
      ⟨3, 5, extendPacket6 0x11ce⟩,
      ⟨4, 5, extendPacket6 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x7c, extendPacket6 0x2c, extendPacket6 0x10a4⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x2d, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x50, extendPacket6 0x48, extendPacket6 0x1414⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x4e, extendPacket6 0x618⟩], [
      ⟨0, 1, extendPacket6 0x4350⟩,
      ⟨0, 2, extendPacket6 0x2a⟩,
      ⟨0, 5, extendPacket6 0x1ca⟩,
      ⟨1, 2, extendPacket6 0x888⟩,
      ⟨1, 5, extendPacket6 0x4a38⟩,
      ⟨1, 6, extendPacket6 0x635⟩,
      ⟨2, 3, extendPacket6 0x1004⟩,
      ⟨2, 5, extendPacket6 0x2a⟩,
      ⟨2, 6, extendPacket6 0x43a⟩,
      ⟨3, 5, extendPacket6 0x1004⟩,
      ⟨3, 6, extendPacket6 0x1004⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x82, extendPacket6 0x12, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x52, extendPacket6 0x4422⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x63, extendPacket6 0x4830⟩,
      ⟨extendPacket6 0x2c, extendPacket6 0x64, extendPacket6 0x618⟩,
      ⟨extendPacket6 0xf4, extendPacket6 0x4, extendPacket6 0x2828⟩], [
      ⟨0, 2, extendPacket6 0x8a2⟩,
      ⟨0, 6, extendPacket6 0x429a⟩,
      ⟨1, 2, extendPacket6 0x2365⟩,
      ⟨1, 4, extendPacket6 0x2285⟩,
      ⟨1, 5, extendPacket6 0xb4d⟩,
      ⟨1, 6, extendPacket6 0x5da⟩,
      ⟨2, 5, extendPacket6 0x968⟩,
      ⟨2, 6, extendPacket6 0xc98⟩,
      ⟨4, 6, extendPacket6 0x4485⟩,
      ⟨5, 6, extendPacket6 0x454f⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x18, extendPacket6 0x68, extendPacket6 0x780⟩,
      ⟨extendPacket6 0x2b, extendPacket6 0x73, extendPacket6 0x891⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x74, extendPacket6 0x618⟩,
      ⟨extendPacket6 0x85, extendPacket6 0x5, extendPacket6 0x909⟩], [
      ⟨0, 1, extendPacket6 0x4095⟩,
      ⟨0, 2, extendPacket6 0x20f⟩,
      ⟨0, 3, extendPacket6 0x429a⟩,
      ⟨0, 4, extendPacket6 0x4095⟩,
      ⟨0, 5, extendPacket6 0x3c5⟩,
      ⟨0, 6, extendPacket6 0x4095⟩,
      ⟨1, 4, extendPacket6 0x225⟩,
      ⟨1, 5, extendPacket6 0xaad⟩,
      ⟨1, 6, extendPacket6 0x4350⟩,
      ⟨2, 4, extendPacket6 0x2a⟩,
      ⟨2, 5, extendPacket6 0x968⟩,
      ⟨2, 6, extendPacket6 0xc98⟩,
      ⟨3, 5, extendPacket6 0x1ca⟩,
      ⟨3, 6, extendPacket6 0x468a⟩,
      ⟨4, 5, extendPacket6 0x888⟩,
      ⟨4, 6, extendPacket6 0x4485⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1f, extendPacket6 0x7f, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x34, extendPacket6 0xc, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x45, extendPacket6 0xd, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x96, extendPacket6 0xe, extendPacket6 0x1806⟩], [
      ⟨0, 1, extendPacket6 0x601f⟩,
      ⟨0, 2, extendPacket6 0x2a⟩,
      ⟨0, 3, extendPacket6 0x1004⟩,
      ⟨0, 4, extendPacket6 0x20f⟩,
      ⟨0, 5, extendPacket6 0x20f⟩,
      ⟨0, 6, extendPacket6 0x20f⟩,
      ⟨1, 3, extendPacket6 0x4095⟩,
      ⟨1, 4, extendPacket6 0x208a⟩,
      ⟨1, 5, extendPacket6 0x2802⟩,
      ⟨1, 6, extendPacket6 0x208a⟩,
      ⟨3, 4, extendPacket6 0x120b⟩,
      ⟨3, 5, extendPacket6 0x120b⟩,
      ⟨3, 6, extendPacket6 0x120b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718
