import Levine.ChartWalshData.SignedPivot4_1289Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 1289 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0xd5], 7, ![
    ⟨extendPacket8 0x52, extendPacket8 0x6042⟩,
    ⟨extendPacket8 0x31, extendPacket8 0x5501⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0xb0, extendPacket8 0x7844⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x50⟩,
    ⟨extendPacket8 0x64, extendPacket8 0x7e08⟩,
    ⟨extendPacket8 0xe0, extendPacket8 0x7e60⟩], [
    ⟨16, [
      ⟨extendPacket8 0x31, extendPacket8 0x2, extendPacket8 0x5500⟩,
      ⟨extendPacket8 0x39, extendPacket8 0x6, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x16, extendPacket8 0x31, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x35, extendPacket8 0x4092⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x49, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x13, extendPacket8 0x5b, extendPacket8 0x330⟩], [
      ⟨0, 1, extendPacket8 0x1404⟩,
      ⟨0, 2, extendPacket8 0x61f6⟩,
      ⟨0, 3, extendPacket8 0x68db⟩,
      ⟨0, 4, extendPacket8 0x40af⟩,
      ⟨0, 5, extendPacket8 0x76⟩,
      ⟨0, 6, extendPacket8 0x62df⟩,
      ⟨1, 2, extendPacket8 0x2aaa⟩,
      ⟨1, 3, extendPacket8 0x4158⟩,
      ⟨1, 4, extendPacket8 0x1472⟩,
      ⟨1, 5, extendPacket8 0x5782⟩,
      ⟨1, 6, extendPacket8 0x412e⟩,
      ⟨2, 4, extendPacket8 0x1f7⟩,
      ⟨2, 5, extendPacket8 0xb85⟩,
      ⟨3, 4, extendPacket8 0x8da⟩,
      ⟨4, 5, extendPacket8 0x76⟩,
      ⟨4, 6, extendPacket8 0x76⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xe8, extendPacket8 0x44, extendPacket8 0x1e0⟩,
      ⟨extendPacket8 0xa, extendPacket8 0x4d, extendPacket8 0x66⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x5f, extendPacket8 0x483⟩,
      ⟨extendPacket8 0x5, extendPacket8 0x6a, extendPacket8 0x505⟩], [
      ⟨0, 1, extendPacket8 0x4587⟩,
      ⟨0, 2, extendPacket8 0x49f4⟩,
      ⟨0, 3, extendPacket8 0x4875⟩,
      ⟨0, 4, extendPacket8 0x40af⟩,
      ⟨0, 5, extendPacket8 0x4271⟩,
      ⟨0, 6, extendPacket8 0x2a8⟩,
      ⟨1, 2, extendPacket8 0x4587⟩,
      ⟨1, 3, extendPacket8 0x412e⟩,
      ⟨1, 4, extendPacket8 0x4587⟩,
      ⟨1, 5, extendPacket8 0x4587⟩,
      ⟨2, 3, extendPacket8 0x2de⟩,
      ⟨2, 4, extendPacket8 0x181⟩,
      ⟨3, 5, extendPacket8 0x76⟩,
      ⟨3, 6, extendPacket8 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x8, extendPacket8 0x4, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x11, extendPacket8 0x12, extendPacket8 0x1111⟩,
      ⟨extendPacket8 0x19, extendPacket8 0x16, extendPacket8 0x891⟩], [
      ⟨0, 1, extendPacket8 0x6180⟩,
      ⟨0, 2, extendPacket8 0x4158⟩,
      ⟨1, 2, extendPacket8 0x7981⟩,
      ⟨1, 4, extendPacket8 0x112c⟩,
      ⟨2, 4, extendPacket8 0x8da⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x28, extendPacket8 0x14, extendPacket8 0x780⟩,
      ⟨extendPacket8 0x27, extendPacket8 0x33, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x2f, extendPacket8 0x37, extendPacket8 0x483⟩], [
      ⟨0, 1, extendPacket8 0x64a8⟩,
      ⟨0, 2, extendPacket8 0x4386⟩,
      ⟨1, 2, extendPacket8 0x6781⟩,
      ⟨2, 5, extendPacket8 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xe2, extendPacket8 0x9, extendPacket8 0x1806⟩,
      ⟨extendPacket8 0x2a, extendPacket8 0x5d, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x6e, extendPacket8 0x10a4⟩], [
      ⟨0, 1, extendPacket8 0x112c⟩,
      ⟨0, 2, extendPacket8 0x4982⟩,
      ⟨0, 3, extendPacket8 0x4875⟩,
      ⟨0, 4, extendPacket8 0x40af⟩,
      ⟨0, 6, extendPacket8 0x76⟩,
      ⟨1, 2, extendPacket8 0x52aa⟩,
      ⟨1, 3, extendPacket8 0x412e⟩,
      ⟨1, 4, extendPacket8 0x412e⟩,
      ⟨1, 5, extendPacket8 0x1384⟩,
      ⟨1, 6, extendPacket8 0x112c⟩,
      ⟨2, 3, extendPacket8 0x35f⟩,
      ⟨2, 4, extendPacket8 0xb85⟩,
      ⟨2, 5, extendPacket8 0x181⟩,
      ⟨2, 6, extendPacket8 0x95b⟩,
      ⟨3, 5, extendPacket8 0x76⟩,
      ⟨3, 6, extendPacket8 0x2de⟩,
      ⟨4, 6, extendPacket8 0x2a8⟩,
      ⟨5, 6, extendPacket8 0x76⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x22, extendPacket8 0x59, extendPacket8 0x2424⟩,
      ⟨extendPacket8 0x14, extendPacket8 0x78, extendPacket8 0x2828⟩,
      ⟨extendPacket8 0x25, extendPacket8 0x7a, extendPacket8 0xc0c⟩], [
      ⟨0, 1, extendPacket8 0x4470⟩,
      ⟨0, 2, extendPacket8 0xa04⟩,
      ⟨0, 3, extendPacket8 0x8ac⟩,
      ⟨0, 5, extendPacket8 0x6001⟩,
      ⟨0, 6, extendPacket8 0x2a8⟩,
      ⟨1, 2, extendPacket8 0xa04⟩,
      ⟨1, 3, extendPacket8 0x76⟩,
      ⟨1, 5, extendPacket8 0x46ae⟩,
      ⟨3, 5, extendPacket8 0x76⟩,
      ⟨5, 6, extendPacket8 0x76⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x7, extendPacket8 0x23, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0xf, extendPacket8 0x27, extendPacket8 0x4b⟩], [
      ⟨0, 2, extendPacket8 0x76⟩,
      ⟨1, 2, extendPacket8 0x601⟩,
      ⟨1, 5, extendPacket8 0x780⟩,
      ⟨2, 5, extendPacket8 0x528⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x4c, extendPacket8 0x34, extendPacket8 0x198⟩,
      ⟨extendPacket8 0xf4, extendPacket8 0x38, extendPacket8 0x618⟩,
      ⟨extendPacket8 0x1c, extendPacket8 0x7c, extendPacket8 0x4c8⟩,
      ⟨extendPacket8 0x2d, extendPacket8 0x7e, extendPacket8 0x1089⟩,
      ⟨extendPacket8 0x5a, extendPacket8 0x5, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x6b, extendPacket8 0x7, extendPacket8 0xa41⟩], [
      ⟨0, 1, extendPacket8 0x51f5⟩,
      ⟨0, 2, extendPacket8 0x40d9⟩,
      ⟨0, 5, extendPacket8 0x4271⟩,
      ⟨0, 6, extendPacket8 0x40d9⟩,
      ⟨1, 2, extendPacket8 0x4caa⟩,
      ⟨1, 3, extendPacket8 0x10db⟩,
      ⟨1, 4, extendPacket8 0x10ad⟩,
      ⟨1, 5, extendPacket8 0x532b⟩,
      ⟨1, 6, extendPacket8 0x54dd⟩,
      ⟨2, 4, extendPacket8 0xbf3⟩,
      ⟨2, 5, extendPacket8 0x2a8⟩,
      ⟨3, 4, extendPacket8 0x8da⟩,
      ⟨3, 5, extendPacket8 0x2a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
