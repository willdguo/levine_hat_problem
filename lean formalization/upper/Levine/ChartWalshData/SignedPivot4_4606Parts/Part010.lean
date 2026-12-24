import Levine.ChartWalshData.SignedPivot4_4606Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 4606 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4606 ledger0.rates packet5 = true)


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
def block5 : Section.Block 4 4606 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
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
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x6d], 7, ![
    ⟨extendPacket6 0x92, extendPacket6 0x2232⟩,
    ⟨extendPacket6 0x31, extendPacket6 0x5401⟩,
    ⟨extendPacket6 0x44, extendPacket6 0x7238⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x14⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x4440⟩,
    ⟨extendPacket6 0x60, extendPacket6 0xb00⟩,
    ⟨extendPacket6 0xa8, extendPacket6 0x3a80⟩], [
    ⟨16, [
      ⟨extendPacket6 0x82, extendPacket6 0x9, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x17, extendPacket6 0x3f, extendPacket6 0x4242⟩,
      ⟨extendPacket6 0xa8, extendPacket6 0x40, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x43, extendPacket6 0x33⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x49, extendPacket6 0x1806⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x50, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x5a, extendPacket6 0x55⟩], [
      ⟨0, 1, extendPacket6 0x5721⟩,
      ⟨0, 2, extendPacket6 0x1303⟩,
      ⟨0, 3, extendPacket6 0x231e⟩,
      ⟨0, 4, extendPacket6 0x7cb⟩,
      ⟨0, 5, extendPacket6 0xa0a⟩,
      ⟨0, 6, extendPacket6 0x3029⟩,
      ⟨1, 2, extendPacket6 0x4416⟩,
      ⟨1, 3, extendPacket6 0x4057⟩,
      ⟨1, 4, extendPacket6 0x1089⟩,
      ⟨1, 5, extendPacket6 0x4408⟩,
      ⟨1, 6, extendPacket6 0x4408⟩,
      ⟨2, 3, extendPacket6 0x10a3⟩,
      ⟨2, 4, extendPacket6 0x441⟩,
      ⟨3, 4, extendPacket6 0x1e⟩,
      ⟨3, 5, extendPacket6 0xa0a⟩,
      ⟨4, 5, extendPacket6 0x441⟩,
      ⟨4, 6, extendPacket6 0x7cb⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x56, extendPacket6 0x15, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x67, extendPacket6 0x17, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0xa1, extendPacket6 0x1a, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x24, extendPacket6 0x24, extendPacket6 0x3030⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x26, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x2e, extendPacket6 0x2d⟩], [
      ⟨0, 1, extendPacket6 0x3037⟩,
      ⟨0, 4, extendPacket6 0x441⟩,
      ⟨1, 2, extendPacket6 0x4049⟩,
      ⟨1, 3, extendPacket6 0x14c8⟩,
      ⟨1, 4, extendPacket6 0x4408⟩,
      ⟨1, 5, extendPacket6 0x14c8⟩,
      ⟨2, 3, extendPacket6 0x10bd⟩,
      ⟨2, 4, extendPacket6 0x50c0⟩,
      ⟨3, 4, extendPacket6 0x45f⟩,
      ⟨3, 5, extendPacket6 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x92, extendPacket6 0x1, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x21, extendPacket6 0xa, extendPacket6 0x1414⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x11, extendPacket6 0x660⟩,
      ⟨extendPacket6 0x23, extendPacket6 0x13, extendPacket6 0x3030⟩,
      ⟨extendPacket6 0x2, extendPacket6 0x19, extendPacket6 0x66⟩], [
      ⟨0, 1, extendPacket6 0x3468⟩,
      ⟨0, 3, extendPacket6 0x1e⟩,
      ⟨0, 4, extendPacket6 0x232a⟩,
      ⟨1, 2, extendPacket6 0x4416⟩,
      ⟨1, 3, extendPacket6 0x1e⟩,
      ⟨1, 4, extendPacket6 0x4408⟩,
      ⟨2, 3, extendPacket6 0x10a3⟩,
      ⟨2, 4, extendPacket6 0x5481⟩,
      ⟨3, 4, extendPacket6 0x45f⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1e, extendPacket6 0x65, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x6d, extendPacket6 0x1e⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x74, extendPacket6 0x198⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0x7e, extendPacket6 0x408c⟩], [
      ⟨0, 1, extendPacket6 0x5354⟩,
      ⟨0, 3, extendPacket6 0x3be⟩,
      ⟨0, 4, extendPacket6 0x394⟩,
      ⟨0, 5, extendPacket6 0x980⟩,
      ⟨0, 6, extendPacket6 0x1909⟩,
      ⟨1, 2, extendPacket6 0x4408⟩,
      ⟨1, 3, extendPacket6 0x50de⟩,
      ⟨1, 6, extendPacket6 0x38a⟩,
      ⟨2, 3, extendPacket6 0x10a3⟩,
      ⟨2, 4, extendPacket6 0x4416⟩,
      ⟨3, 4, extendPacket6 0x1e⟩,
      ⟨3, 6, extendPacket6 0x38a⟩,
      ⟨4, 5, extendPacket6 0x38a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x90, extendPacket6 0x18, extendPacket6 0x4444⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x37, extendPacket6 0x4242⟩,
      ⟨extendPacket6 0x26, extendPacket6 0x3d, extendPacket6 0x606⟩], [
      ⟨0, 1, extendPacket6 0x50de⟩,
      ⟨0, 2, extendPacket6 0x394⟩,
      ⟨0, 3, extendPacket6 0x3be⟩,
      ⟨0, 4, extendPacket6 0x441⟩,
      ⟨0, 6, extendPacket6 0x131d⟩,
      ⟨1, 2, extendPacket6 0x14d6⟩,
      ⟨1, 3, extendPacket6 0x4408⟩,
      ⟨1, 4, extendPacket6 0x50c0⟩,
      ⟨1, 5, extendPacket6 0x50c0⟩,
      ⟨1, 6, extendPacket6 0x534a⟩,
      ⟨2, 3, extendPacket6 0x34⟩,
      ⟨2, 4, extendPacket6 0x50c0⟩,
      ⟨2, 5, extendPacket6 0x1097⟩,
      ⟨2, 6, extendPacket6 0x5354⟩,
      ⟨3, 4, extendPacket6 0x441⟩,
      ⟨3, 5, extendPacket6 0x1e⟩,
      ⟨4, 5, extendPacket6 0x441⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1b, extendPacket6 0x4b, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x67, extendPacket6 0x483⟩], [
      ⟨0, 2, extendPacket6 0x1303⟩,
      ⟨0, 3, extendPacket6 0x38a⟩,
      ⟨0, 5, extendPacket6 0x1e⟩,
      ⟨0, 6, extendPacket6 0x131d⟩,
      ⟨1, 2, extendPacket6 0x441⟩,
      ⟨1, 3, extendPacket6 0x441⟩,
      ⟨1, 5, extendPacket6 0x441⟩,
      ⟨2, 5, extendPacket6 0x1097⟩,
      ⟨2, 6, extendPacket6 0x394⟩,
      ⟨3, 6, extendPacket6 0x38a⟩,
      ⟨5, 6, extendPacket6 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x19, extendPacket6 0x52, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x7c, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0xa3, extendPacket6 0x3, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0xb3, extendPacket6 0xb, extendPacket6 0x606⟩,
      ⟨extendPacket6 0x65, extendPacket6 0xe, extendPacket6 0x2d⟩], [
      ⟨0, 1, extendPacket6 0x14c8⟩,
      ⟨0, 2, extendPacket6 0x34⟩,
      ⟨0, 3, extendPacket6 0x1e⟩,
      ⟨0, 4, extendPacket6 0x2094⟩,
      ⟨0, 6, extendPacket6 0x301d⟩,
      ⟨1, 2, extendPacket6 0x1089⟩,
      ⟨1, 3, extendPacket6 0x441⟩,
      ⟨1, 4, extendPacket6 0x441⟩,
      ⟨1, 6, extendPacket6 0x5481⟩,
      ⟨2, 3, extendPacket6 0x34⟩,
      ⟨2, 4, extendPacket6 0x45f⟩,
      ⟨2, 5, extendPacket6 0x1089⟩,
      ⟨2, 6, extendPacket6 0x50de⟩,
      ⟨3, 4, extendPacket6 0x441⟩,
      ⟨3, 6, extendPacket6 0x38a⟩,
      ⟨4, 5, extendPacket6 0x441⟩,
      ⟨5, 6, extendPacket6 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xc4, extendPacket6 0x14, extendPacket6 0x78⟩,
      ⟨extendPacket6 0xf5, extendPacket6 0x16, extendPacket6 0x78⟩], [
      ⟨0, 1, extendPacket6 0x34⟩,
      ⟨1, 2, extendPacket6 0x4408⟩,
      ⟨1, 4, extendPacket6 0x50c0⟩,
      ⟨2, 4, extendPacket6 0x5481⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606
