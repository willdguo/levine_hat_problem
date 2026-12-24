import Levine.ChartWalshData.SignedPivot4_4152Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 4152 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4152 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 4152 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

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

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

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
    ⟨extendPacket4 0xd1, extendPacket4 0xc41⟩,
    ⟨extendPacket4 0x62, extendPacket4 0x7802⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7808⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x3880⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x64⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x70⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1e00⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x5900⟩], [
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0x14, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x1b, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x52, extendPacket4 0x22, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x2b, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x3f, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x42, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x52, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x5b, extendPacket4 0x5b, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x15de⟩,
      ⟨0, 2, extendPacket4 0xb8b⟩,
      ⟨0, 3, extendPacket4 0x1e00⟩,
      ⟨0, 4, extendPacket4 0xbbf⟩,
      ⟨0, 5, extendPacket4 0xbde⟩,
      ⟨0, 6, extendPacket4 0x601⟩,
      ⟨1, 2, extendPacket4 0x208a⟩,
      ⟨1, 3, extendPacket4 0x410a⟩,
      ⟨1, 4, extendPacket4 0x20eb⟩,
      ⟨1, 5, extendPacket4 0x4a81⟩,
      ⟨1, 6, extendPacket4 0x6c0a⟩,
      ⟨2, 3, extendPacket4 0x410a⟩,
      ⟨2, 4, extendPacket4 0x61⟩,
      ⟨2, 5, extendPacket4 0xb8b⟩,
      ⟨3, 4, extendPacket4 0x55⟩,
      ⟨3, 5, extendPacket4 0x34⟩,
      ⟨3, 6, extendPacket4 0xb8b⟩,
      ⟨4, 6, extendPacket4 0x660⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xe1, extendPacket4 0x21, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x8e, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x9a, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0x15, extendPacket4 0xa5, extendPacket4 0x2d00⟩,
      ⟨extendPacket4 0x1, extendPacket4 0xb1, extendPacket4 0x55⟩,
      ⟨extendPacket4 0xb2, extendPacket4 0xb2, extendPacket4 0x2112⟩,
      ⟨extendPacket4 0xe4, extendPacket4 0xb4, extendPacket4 0x210c⟩], [
      ⟨0, 1, extendPacket4 0x2b54⟩,
      ⟨0, 2, extendPacket4 0x654⟩,
      ⟨0, 4, extendPacket4 0x55⟩,
      ⟨0, 5, extendPacket4 0x34⟩,
      ⟨0, 7, extendPacket4 0xddf⟩,
      ⟨1, 2, extendPacket4 0x208a⟩,
      ⟨1, 3, extendPacket4 0x6a0b⟩,
      ⟨1, 4, extendPacket4 0xb8b⟩,
      ⟨1, 5, extendPacket4 0x20be⟩,
      ⟨2, 3, extendPacket4 0xb8b⟩,
      ⟨2, 4, extendPacket4 0xbde⟩,
      ⟨2, 5, extendPacket4 0xb8b⟩,
      ⟨3, 4, extendPacket4 0xbea⟩,
      ⟨3, 7, extendPacket4 0x410a⟩,
      ⟨4, 5, extendPacket4 0x61⟩,
      ⟨4, 7, extendPacket4 0xbea⟩,
      ⟨5, 7, extendPacket4 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x34, extendPacket4 0x4, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x24, extendPacket4 0x3030⟩,
      ⟨extendPacket4 0x5d, extendPacket4 0x2d, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x54, extendPacket4 0x54, extendPacket4 0x4224⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x5d, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x1e00⟩,
      ⟨0, 4, extendPacket4 0x55⟩,
      ⟨0, 5, extendPacket4 0x55⟩,
      ⟨0, 6, extendPacket4 0x13df⟩,
      ⟨1, 4, extendPacket4 0x4a81⟩,
      ⟨1, 5, extendPacket4 0x3300⟩,
      ⟨1, 6, extendPacket4 0x4c80⟩,
      ⟨3, 4, extendPacket4 0xbbf⟩,
      ⟨3, 5, extendPacket4 0xbbf⟩,
      ⟨3, 6, extendPacket4 0xb8b⟩,
      ⟨4, 5, extendPacket4 0x61⟩,
      ⟨4, 6, extendPacket4 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb1, extendPacket4 0x51, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x6d, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x81, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x53, extendPacket4 0x93, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x95, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x55⟩,
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨0, 4, extendPacket4 0xb8b⟩,
      ⟨0, 5, extendPacket4 0x601⟩,
      ⟨0, 6, extendPacket4 0x1854⟩,
      ⟨0, 7, extendPacket4 0x1854⟩,
      ⟨1, 2, extendPacket4 0x4a81⟩,
      ⟨1, 4, extendPacket4 0x1854⟩,
      ⟨1, 5, extendPacket4 0x4a81⟩,
      ⟨1, 6, extendPacket4 0x5481⟩,
      ⟨1, 7, extendPacket4 0x7981⟩,
      ⟨2, 3, extendPacket4 0x410a⟩,
      ⟨2, 4, extendPacket4 0xbbf⟩,
      ⟨2, 5, extendPacket4 0xb8b⟩,
      ⟨2, 6, extendPacket4 0xb8b⟩,
      ⟨2, 7, extendPacket4 0x208a⟩,
      ⟨3, 6, extendPacket4 0x601⟩,
      ⟨4, 6, extendPacket4 0x660⟩,
      ⟨4, 7, extendPacket4 0xbea⟩,
      ⟨5, 6, extendPacket4 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x59, extendPacket4 0x9, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0xf, extendPacket4 0xf, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x40, extendPacket4 0x40, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x46, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x13df⟩,
      ⟨0, 2, extendPacket4 0x13df⟩,
      ⟨0, 3, extendPacket4 0x1e00⟩,
      ⟨0, 6, extendPacket4 0xd8a⟩,
      ⟨1, 3, extendPacket4 0x590b⟩,
      ⟨1, 6, extendPacket4 0x138a⟩,
      ⟨2, 3, extendPacket4 0x410a⟩,
      ⟨2, 6, extendPacket4 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf1, extendPacket4 0x11, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x62, extendPacket4 0x660⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x76, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0x5f, extendPacket4 0x7f, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x1e55⟩,
      ⟨0, 2, extendPacket4 0x1e55⟩,
      ⟨0, 3, extendPacket4 0x55⟩,
      ⟨0, 4, extendPacket4 0x34⟩,
      ⟨0, 5, extendPacket4 0xddf⟩,
      ⟨0, 6, extendPacket4 0xddf⟩,
      ⟨1, 4, extendPacket4 0x61⟩,
      ⟨2, 6, extendPacket4 0x601⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 5, extendPacket4 0x34⟩,
      ⟨4, 5, extendPacket4 0x61⟩,
      ⟨4, 6, extendPacket4 0x660⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x46, extendPacket4 0x36, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0xfa, extendPacket4 0x3a, extendPacket4 0x4092⟩,
      ⟨extendPacket4 0xac, extendPacket4 0x3c, extendPacket4 0x408c⟩], [
      ⟨0, 1, extendPacket4 0x1854⟩,
      ⟨0, 2, extendPacket4 0x1854⟩,
      ⟨1, 2, extendPacket4 0x410a⟩,
      ⟨1, 3, extendPacket4 0xb8b⟩,
      ⟨1, 4, extendPacket4 0x55⟩,
      ⟨2, 3, extendPacket4 0xb8b⟩,
      ⟨2, 4, extendPacket4 0x61⟩,
      ⟨2, 5, extendPacket4 0x34⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 5, extendPacket4 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x49, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0x50, extendPacket4 0x70, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x79, extendPacket4 0x55⟩], [
      ⟨0, 3, extendPacket4 0x1e00⟩,
      ⟨0, 4, extendPacket4 0xddf⟩,
      ⟨0, 5, extendPacket4 0xddf⟩,
      ⟨0, 6, extendPacket4 0x138a⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 5, extendPacket4 0x34⟩,
      ⟨3, 6, extendPacket4 0x601⟩,
      ⟨4, 6, extendPacket4 0x601⟩,
      ⟨5, 6, extendPacket4 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152
