import Levine.ChartWalshData.SignedPivot4_3854Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3854 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3854 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3854 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x62, extendPacket3 0x6002⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7808⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x7980⟩,
    ⟨extendPacket3 0xe0, extendPacket3 0x1544⟩,
    ⟨extendPacket3 0xf0, extendPacket3 0x1550⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x600⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x1520⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2a, extendPacket3 0xa, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x6c, extendPacket3 0x3c, extendPacket3 0x198⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x3e, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x46, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x76, extendPacket3 0x606⟩], [
      ⟨0, 1, extendPacket3 0x715c⟩,
      ⟨0, 2, extendPacket3 0x2802⟩,
      ⟨0, 3, extendPacket3 0x4856⟩,
      ⟨0, 6, extendPacket3 0x40de⟩,
      ⟨1, 2, extendPacket3 0x10bd⟩,
      ⟨1, 3, extendPacket3 0x408b⟩,
      ⟨1, 5, extendPacket3 0x55⟩,
      ⟨1, 6, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x1980⟩,
      ⟨2, 6, extendPacket3 0x1835⟩,
      ⟨3, 4, extendPacket3 0x1b5⟩,
      ⟨3, 5, extendPacket3 0x1e0⟩,
      ⟨4, 6, extendPacket3 0x635⟩,
      ⟨5, 6, extendPacket3 0x660⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x49, extendPacket3 0x39, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x48, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x49, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0x4f, extendPacket3 0x4f, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x77, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x1688⟩,
      ⟨0, 2, extendPacket3 0x57b6⟩,
      ⟨0, 3, extendPacket3 0x4f83⟩,
      ⟨0, 4, extendPacket3 0x660⟩,
      ⟨0, 5, extendPacket3 0x660⟩,
      ⟨0, 6, extendPacket3 0x416b⟩,
      ⟨1, 2, extendPacket3 0x6001⟩,
      ⟨1, 3, extendPacket3 0x413e⟩,
      ⟨1, 4, extendPacket3 0x208a⟩,
      ⟨1, 5, extendPacket3 0x208a⟩,
      ⟨1, 6, extendPacket3 0x6634⟩,
      ⟨2, 6, extendPacket3 0x635⟩,
      ⟨3, 4, extendPacket3 0x1e0⟩,
      ⟨3, 5, extendPacket3 0x1e0⟩,
      ⟨3, 6, extendPacket3 0x780⟩,
      ⟨4, 6, extendPacket3 0x660⟩,
      ⟨5, 6, extendPacket3 0x660⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x41, extendPacket3 0x71, extendPacket3 0x1144⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x78, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x4e, extendPacket3 0x7e, extendPacket3 0x186⟩,
      ⟨extendPacket3 0xea, extendPacket3 0x8a, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x42, extendPacket3 0x92, extendPacket3 0x6060⟩], [
      ⟨0, 1, extendPacket3 0x61b4⟩,
      ⟨0, 2, extendPacket3 0x7834⟩,
      ⟨0, 3, extendPacket3 0x1860⟩,
      ⟨0, 4, extendPacket3 0x5036⟩,
      ⟨0, 5, extendPacket3 0x1e0⟩,
      ⟨0, 6, extendPacket3 0x51d6⟩,
      ⟨1, 2, extendPacket3 0x4803⟩,
      ⟨1, 3, extendPacket3 0x6001⟩,
      ⟨1, 4, extendPacket3 0x40de⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨1, 6, extendPacket3 0x208a⟩,
      ⟨1, 7, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x1b5⟩,
      ⟨2, 4, extendPacket3 0x1835⟩,
      ⟨2, 5, extendPacket3 0x2802⟩,
      ⟨2, 6, extendPacket3 0x1835⟩,
      ⟨2, 7, extendPacket3 0x2802⟩,
      ⟨3, 4, extendPacket3 0x1b5⟩,
      ⟨3, 5, extendPacket3 0x1e0⟩,
      ⟨3, 6, extendPacket3 0x1b5⟩,
      ⟨3, 7, extendPacket3 0x1b5⟩,
      ⟨4, 7, extendPacket3 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x47, extendPacket3 0x7, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x48, extendPacket3 0x8, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0xf, extendPacket3 0xf, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x1688⟩,
      ⟨0, 2, extendPacket3 0x57b6⟩,
      ⟨0, 3, extendPacket3 0x4f83⟩,
      ⟨1, 2, extendPacket3 0x1835⟩,
      ⟨1, 3, extendPacket3 0x408b⟩,
      ⟨2, 3, extendPacket3 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0xe, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x3f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x42, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x47, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x61b4⟩,
      ⟨0, 2, extendPacket3 0x2802⟩,
      ⟨0, 3, extendPacket3 0x4f83⟩,
      ⟨0, 4, extendPacket3 0x470b⟩,
      ⟨0, 5, extendPacket3 0x470b⟩,
      ⟨0, 6, extendPacket3 0x470b⟩,
      ⟨1, 2, extendPacket3 0x6001⟩,
      ⟨1, 3, extendPacket3 0x213f⟩,
      ⟨1, 4, extendPacket3 0x408b⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨1, 6, extendPacket3 0x208a⟩,
      ⟨2, 6, extendPacket3 0x635⟩,
      ⟨3, 4, extendPacket3 0x1e0⟩,
      ⟨3, 5, extendPacket3 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3c, extendPacket3 0x4c, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x79, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x94, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x95, extendPacket3 0x528⟩], [
      ⟨0, 2, extendPacket3 0x6ebc⟩,
      ⟨0, 3, extendPacket3 0x57b6⟩,
      ⟨0, 5, extendPacket3 0x780⟩,
      ⟨0, 6, extendPacket3 0x57b6⟩,
      ⟨0, 7, extendPacket3 0x57b6⟩,
      ⟨1, 2, extendPacket3 0x6001⟩,
      ⟨1, 3, extendPacket3 0x6001⟩,
      ⟨1, 6, extendPacket3 0x6001⟩,
      ⟨1, 7, extendPacket3 0x6001⟩,
      ⟨2, 3, extendPacket3 0x1980⟩,
      ⟨2, 5, extendPacket3 0x2802⟩,
      ⟨2, 6, extendPacket3 0x1e00⟩,
      ⟨2, 7, extendPacket3 0x1980⟩,
      ⟨3, 4, extendPacket3 0x1e0⟩,
      ⟨3, 5, extendPacket3 0x1e0⟩,
      ⟨4, 6, extendPacket3 0x660⟩,
      ⟨5, 6, extendPacket3 0x660⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe0, extendPacket3 0x10, extendPacket3 0x1144⟩,
      ⟨extendPacket3 0xf0, extendPacket3 0x20, extendPacket3 0x550⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x31, extendPacket3 0x1414⟩], [
      ⟨0, 4, extendPacket3 0x57b6⟩,
      ⟨0, 5, extendPacket3 0x413e⟩,
      ⟨1, 4, extendPacket3 0x6001⟩,
      ⟨1, 5, extendPacket3 0x6001⟩,
      ⟨2, 4, extendPacket3 0x3062⟩,
      ⟨2, 5, extendPacket3 0x3062⟩,
      ⟨4, 5, extendPacket3 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x34, extendPacket3 0x4, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x72, extendPacket3 0x32, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x46, extendPacket3 0x36, extendPacket3 0x1806⟩], [
      ⟨0, 1, extendPacket3 0x70bc⟩,
      ⟨0, 2, extendPacket3 0x6054⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x6001⟩,
      ⟨1, 5, extendPacket3 0x6001⟩,
      ⟨2, 4, extendPacket3 0x1835⟩,
      ⟨2, 5, extendPacket3 0x1860⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854
