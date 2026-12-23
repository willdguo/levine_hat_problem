import Levine.ChartWalshData.SignedPivot4_5583Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 5583 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5583 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 5583 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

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

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0x91, extendPacket4 0x4141⟩,
    ⟨extendPacket4 0xe2, extendPacket4 0x7902⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7908⟩,
    ⟨extendPacket4 0xc8, extendPacket4 0x6180⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x164⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x170⟩,
    ⟨extendPacket4 0x40, extendPacket4 0xa00⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket4 0xc8, extendPacket4 0x8, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0xe, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x8f, extendPacket4 0xf, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x82, extendPacket4 0x52, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x53, extendPacket4 0x2121⟩], [
      ⟨0, 1, extendPacket4 0x6a5e⟩,
      ⟨0, 2, extendPacket4 0xa5f⟩,
      ⟨0, 3, extendPacket4 0x4141⟩,
      ⟨0, 4, extendPacket4 0x61⟩,
      ⟨0, 6, extendPacket4 0x4141⟩,
      ⟨1, 2, extendPacket4 0x2115⟩,
      ⟨1, 3, extendPacket4 0xb95⟩,
      ⟨1, 4, extendPacket4 0x4141⟩,
      ⟨2, 3, extendPacket4 0xb95⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x91, extendPacket4 0x1, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0xdc, extendPacket4 0x1c, extendPacket4 0x1860⟩,
      ⟨extendPacket4 0xd2, extendPacket4 0x22, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0x43, extendPacket4 0x23, extendPacket4 0x1111⟩], [
      ⟨0, 1, extendPacket4 0x5481⟩,
      ⟨0, 4, extendPacket4 0x4120⟩,
      ⟨0, 5, extendPacket4 0x4175⟩,
      ⟨1, 2, extendPacket4 0x1e00⟩,
      ⟨1, 3, extendPacket4 0x1e00⟩,
      ⟨1, 4, extendPacket4 0x5f20⟩,
      ⟨1, 5, extendPacket4 0x1e00⟩,
      ⟨2, 4, extendPacket4 0x61⟩,
      ⟨3, 4, extendPacket4 0x61⟩,
      ⟨4, 5, extendPacket4 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x59, extendPacket4 0x9, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x24, extendPacket4 0x2850⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x2a, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x8b, extendPacket4 0x2b, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x20df⟩,
      ⟨0, 3, extendPacket4 0x1ca⟩,
      ⟨0, 4, extendPacket4 0x4120⟩,
      ⟨0, 5, extendPacket4 0x55⟩,
      ⟨1, 2, extendPacket4 0x2a80⟩,
      ⟨1, 3, extendPacket4 0x2a80⟩,
      ⟨1, 4, extendPacket4 0x4141⟩,
      ⟨1, 5, extendPacket4 0x2115⟩,
      ⟨2, 4, extendPacket4 0x61⟩,
      ⟨2, 5, extendPacket4 0x34⟩,
      ⟨3, 5, extendPacket4 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xc6, extendPacket4 0x36, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x49, extendPacket4 0x39, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x63, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x64, extendPacket4 0x78⟩], [
      ⟨0, 1, extendPacket4 0x19f⟩,
      ⟨0, 3, extendPacket4 0x55⟩,
      ⟨0, 4, extendPacket4 0x4175⟩,
      ⟨0, 6, extendPacket4 0x55⟩,
      ⟨1, 2, extendPacket4 0x19f⟩,
      ⟨1, 4, extendPacket4 0x40bf⟩,
      ⟨1, 6, extendPacket4 0x19f⟩,
      ⟨2, 4, extendPacket4 0x1fe⟩,
      ⟨2, 6, extendPacket4 0x19f⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 5, extendPacket4 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd8, extendPacket4 0x38, extendPacket4 0x4114⟩,
      ⟨extendPacket4 0xd1, extendPacket4 0x41, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x5d, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x8c, extendPacket4 0x6c, extendPacket4 0x78⟩], [
      ⟨0, 1, extendPacket4 0xbc0⟩,
      ⟨0, 2, extendPacket4 0xa5f⟩,
      ⟨0, 3, extendPacket4 0x4141⟩,
      ⟨0, 4, extendPacket4 0x19f⟩,
      ⟨0, 5, extendPacket4 0x40ea⟩,
      ⟨0, 6, extendPacket4 0x4114⟩,
      ⟨1, 4, extendPacket4 0x4141⟩,
      ⟨2, 4, extendPacket4 0x19f⟩,
      ⟨2, 5, extendPacket4 0x19f⟩,
      ⟨4, 5, extendPacket4 0x34⟩,
      ⟨4, 6, extendPacket4 0x34⟩,
      ⟨5, 6, extendPacket4 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x47, extendPacket4 0x7, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x1a, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x4d, extendPacket4 0x1d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x19f⟩,
      ⟨0, 3, extendPacket4 0x55⟩,
      ⟨0, 4, extendPacket4 0x4175⟩,
      ⟨1, 2, extendPacket4 0x19f⟩,
      ⟨1, 3, extendPacket4 0xa0a⟩,
      ⟨1, 4, extendPacket4 0x40bf⟩,
      ⟨2, 3, extendPacket4 0xa0a⟩,
      ⟨2, 4, extendPacket4 0x1fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x81, extendPacket4 0x31, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x4a, extendPacket4 0x5a, extendPacket4 0x1144⟩,
      ⟨extendPacket4 0xdb, extendPacket4 0x5b, extendPacket4 0x5005⟩], [
      ⟨0, 1, extendPacket4 0x5481⟩,
      ⟨0, 3, extendPacket4 0x4141⟩,
      ⟨0, 4, extendPacket4 0x4114⟩,
      ⟨0, 5, extendPacket4 0x4141⟩,
      ⟨0, 6, extendPacket4 0x4141⟩,
      ⟨1, 4, extendPacket4 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0x14, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x85, extendPacket4 0x15, extendPacket4 0x2828⟩], [
      ⟨0, 1, extendPacket4 0x2140⟩,
      ⟨0, 2, extendPacket4 0xa0a⟩,
      ⟨0, 4, extendPacket4 0x4120⟩,
      ⟨1, 4, extendPacket4 0x4141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583
