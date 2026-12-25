import Levine.ChartWalshData.SignedPivot4_4718Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 4718 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4718 ledger0.rates packet4 = true)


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
def block4 : Section.Block 4 4718 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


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
theorem paid4 : Section.Scores.paid block4 = true :=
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
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [0x4c], 7, ![
    ⟨extendPacket5 0x31, extendPacket5 0x5401⟩,
    ⟨extendPacket5 0xa2, extendPacket5 0x2322⟩,
    ⟨extendPacket5 0xf4, extendPacket5 0x2b28⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x4404⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x140⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x6980⟩,
    ⟨extendPacket5 0x90, extendPacket5 0x4410⟩], [
    ⟨16, [
      ⟨extendPacket5 0x82, extendPacket5 0x12, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x27, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x2d, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x49, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x81, extendPacket5 0x51, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x59, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x1d, extendPacket5 0x65, extendPacket5 0x4209⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x6e, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x74, extendPacket5 0x1e0⟩], [
      ⟨0, 1, extendPacket5 0x5741⟩,
      ⟨0, 2, extendPacket5 0x4095⟩,
      ⟨0, 3, extendPacket5 0x415⟩,
      ⟨0, 4, extendPacket5 0x15de⟩,
      ⟨0, 5, extendPacket5 0x5df⟩,
      ⟨0, 6, extendPacket5 0x4480⟩,
      ⟨1, 2, extendPacket5 0x22aa⟩,
      ⟨1, 3, extendPacket5 0x249f⟩,
      ⟨1, 4, extendPacket5 0x22aa⟩,
      ⟨1, 5, extendPacket5 0x22aa⟩,
      ⟨1, 6, extendPacket5 0x234a⟩,
      ⟨2, 4, extendPacket5 0x1e0⟩,
      ⟨2, 6, extendPacket5 0x2a⟩,
      ⟨3, 4, extendPacket5 0x5df⟩,
      ⟨3, 5, extendPacket5 0x454a⟩,
      ⟨3, 6, extendPacket5 0x415⟩,
      ⟨4, 5, extendPacket5 0x1ca⟩,
      ⟨5, 6, extendPacket5 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa2, extendPacket5 0x2, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0xa0, extendPacket5 0x18, extendPacket5 0x4444⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x1a, extendPacket5 0x66⟩,
      ⟨extendPacket5 0x48, extendPacket5 0x20, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0xbc, extendPacket5 0x24, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x1c, extendPacket5 0x3c, extendPacket5 0x528⟩], [
      ⟨0, 1, extendPacket5 0x4480⟩,
      ⟨0, 2, extendPacket5 0x4480⟩,
      ⟨1, 2, extendPacket5 0x3c0⟩,
      ⟨1, 3, extendPacket5 0x43f⟩,
      ⟨1, 4, extendPacket5 0x1ca⟩,
      ⟨1, 5, extendPacket5 0x6215⟩,
      ⟨2, 3, extendPacket5 0x2a⟩,
      ⟨2, 4, extendPacket5 0x888⟩,
      ⟨2, 5, extendPacket5 0x4095⟩,
      ⟨3, 5, extendPacket5 0x454a⟩,
      ⟨4, 5, extendPacket5 0x481d⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e, extendPacket5 0x26, extendPacket5 0x410a⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x37, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x43, extendPacket5 0x33⟩,
      ⟨extendPacket5 0xb0, extendPacket5 0x50, extendPacket5 0x550⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x52, extendPacket5 0x4422⟩], [
      ⟨0, 2, extendPacket5 0x40bf⟩,
      ⟨0, 4, extendPacket5 0x5df⟩,
      ⟨0, 5, extendPacket5 0x415f⟩,
      ⟨0, 6, extendPacket5 0x4095⟩,
      ⟨1, 4, extendPacket5 0x1e0⟩,
      ⟨1, 6, extendPacket5 0x415⟩,
      ⟨2, 4, extendPacket5 0x1ca⟩,
      ⟨4, 5, extendPacket5 0x415f⟩,
      ⟨4, 6, extendPacket5 0x5df⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x22, extendPacket5 0xa, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x13, extendPacket5 0xb, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x11, extendPacket5 0x4141⟩,
      ⟨extendPacket5 0x91, extendPacket5 0x19, extendPacket5 0x1144⟩], [
      ⟨0, 1, extendPacket5 0x740b⟩,
      ⟨0, 3, extendPacket5 0x4095⟩,
      ⟨0, 4, extendPacket5 0x5481⟩,
      ⟨1, 3, extendPacket5 0x415⟩,
      ⟨3, 4, extendPacket5 0x5df⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x2d, extendPacket5 0x3d, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0x46, extendPacket5 0x4e, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x2c, extendPacket5 0x64, extendPacket5 0x618⟩,
      ⟨extendPacket5 0x93, extendPacket5 0x3, extendPacket5 0x303⟩,
      ⟨extendPacket5 0xf4, extendPacket5 0x4, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0xc5, extendPacket5 0x5, extendPacket5 0x2d00⟩], [
      ⟨0, 1, extendPacket5 0x623f⟩,
      ⟨0, 2, extendPacket5 0x481d⟩,
      ⟨0, 3, extendPacket5 0x415⟩,
      ⟨0, 4, extendPacket5 0x415⟩,
      ⟨0, 5, extendPacket5 0x415⟩,
      ⟨1, 2, extendPacket5 0x20a⟩,
      ⟨1, 3, extendPacket5 0x43f⟩,
      ⟨1, 5, extendPacket5 0x4355⟩,
      ⟨1, 6, extendPacket5 0x61f⟩,
      ⟨2, 4, extendPacket5 0x2a⟩,
      ⟨2, 5, extendPacket5 0x4175⟩,
      ⟨3, 4, extendPacket5 0x415⟩,
      ⟨3, 5, extendPacket5 0x415⟩,
      ⟨3, 6, extendPacket5 0x415⟩,
      ⟨5, 6, extendPacket5 0x415⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1f, extendPacket5 0x7f, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x45, extendPacket5 0xd, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0xd6, extendPacket5 0xe, extendPacket5 0xc0c⟩,
      ⟨extendPacket5 0xb3, extendPacket5 0x13, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0xe5, extendPacket5 0x15, extendPacket5 0x5028⟩], [
      ⟨0, 1, extendPacket5 0x5481⟩,
      ⟨0, 2, extendPacket5 0x4c08⟩,
      ⟨0, 3, extendPacket5 0x1414⟩,
      ⟨0, 4, extendPacket5 0x415⟩,
      ⟨0, 5, extendPacket5 0x1001⟩,
      ⟨0, 6, extendPacket5 0x1001⟩,
      ⟨1, 2, extendPacket5 0x2a⟩,
      ⟨1, 3, extendPacket5 0x43f⟩,
      ⟨1, 4, extendPacket5 0x20a0⟩,
      ⟨1, 5, extendPacket5 0x2802⟩,
      ⟨1, 6, extendPacket5 0x208a⟩,
      ⟨2, 3, extendPacket5 0x2a⟩,
      ⟨2, 4, extendPacket5 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x23, extendPacket5 0x53, extendPacket5 0x3030⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0x7e, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x74, extendPacket5 0xc, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0xe7, extendPacket5 0xf, extendPacket5 0x1806⟩], [
      ⟨0, 1, extendPacket5 0x208a⟩,
      ⟨0, 2, extendPacket5 0x1cb6⟩,
      ⟨0, 3, extendPacket5 0x1414⟩,
      ⟨0, 4, extendPacket5 0x1414⟩,
      ⟨0, 6, extendPacket5 0x1414⟩,
      ⟨1, 2, extendPacket5 0x2828⟩,
      ⟨1, 3, extendPacket5 0x20a0⟩,
      ⟨1, 4, extendPacket5 0x208a⟩,
      ⟨1, 5, extendPacket5 0x2a⟩,
      ⟨1, 6, extendPacket5 0x208a⟩,
      ⟨2, 4, extendPacket5 0x2a⟩,
      ⟨2, 5, extendPacket5 0x2a⟩,
      ⟨2, 6, extendPacket5 0x43f⟩,
      ⟨3, 4, extendPacket5 0x415⟩,
      ⟨3, 5, extendPacket5 0x415⟩,
      ⟨3, 6, extendPacket5 0x415⟩,
      ⟨5, 6, extendPacket5 0x415⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718
