import Levine.ChartWalshData.SignedPivot4_907Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 907 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 907 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x470072, 0x5a00cc], 6, ![
    ⟨extendPacket0 0x510031, extendPacket0 0x56415501⟩,
    ⟨extendPacket0 0xfa00ec, extendPacket0 0x3f822198⟩,
    ⟨extendPacket0 0x1800f2, extendPacket0 0x7f844002⟩,
    ⟨extendPacket0 0x200058, extendPacket0 0x507c94⟩,
    ⟨extendPacket0 0xcc0068, extendPacket0 0x21c87cc0⟩,
    ⟨extendPacket0 0x800088, extendPacket0 0x25205aa0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x670031, extendPacket0 0x130001, extendPacket0 0x48035500⟩,
      ⟨extendPacket0 0x2b001e, extendPacket0 0x230006, extendPacket0 0x40a16180⟩,
      ⟨extendPacket0 0xf1002f, extendPacket0 0x290007, extendPacket0 0x30303003⟩,
      ⟨extendPacket0 0xb0001, extendPacket0 0x2b0019, extendPacket0 0x330505⟩,
      ⟨extendPacket0 0x1d002e, extendPacket0 0x31001e, extendPacket0 0x10890186⟩,
      ⟨extendPacket0 0x50031, extendPacket0 0x350001, extendPacket0 0x28280000⟩], [
      ⟨0, 1, extendPacket0 0x2897417⟩,
      ⟨0, 2, extendPacket0 0x2d0510b⟩,
      ⟨0, 3, extendPacket0 0x10074537⟩,
      ⟨0, 4, extendPacket0 0x5002452b⟩,
      ⟨0, 5, extendPacket0 0x425b0000⟩,
      ⟨1, 2, extendPacket0 0x2b0101e5⟩,
      ⟨1, 3, extendPacket0 0x207701e5⟩,
      ⟨1, 4, extendPacket0 0x21d705a0⟩,
      ⟨1, 5, extendPacket0 0xa8f0000⟩,
      ⟨2, 3, extendPacket0 0x4067⟩,
      ⟨2, 4, extendPacket0 0x59408b⟩,
      ⟨2, 5, extendPacket0 0x1a00000⟩,
      ⟨4, 5, extendPacket0 0x1770000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xfa000d, extendPacket0 0x2002b, extendPacket0 0x19805005⟩,
      ⟨extendPacket0 0xec0022, extendPacket0 0x18002c, extendPacket0 0x1986006⟩,
      ⟨extendPacket0 0x160023, extendPacket0 0x1a0035, extendPacket0 0xa0a3003⟩,
      ⟨extendPacket0 0xf4000d, extendPacket0 0x1c002b, extendPacket0 0x120c0000⟩,
      ⟨extendPacket0 0xe000d, extendPacket0 0x1e002b, extendPacket0 0x1e0000⟩], [
      ⟨0, 1, extendPacket0 0x10d07417⟩,
      ⟨0, 2, extendPacket0 0x10d0510b⟩,
      ⟨0, 3, extendPacket0 0x12005117⟩,
      ⟨0, 4, extendPacket0 0x1200510b⟩,
      ⟨1, 2, extendPacket0 0x20701e5⟩,
      ⟨1, 3, extendPacket0 0xbf82145⟩,
      ⟨1, 4, extendPacket0 0xba12500⟩,
      ⟨2, 3, extendPacket0 0x594067⟩,
      ⟨2, 4, extendPacket0 0x408b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18001f, extendPacket0 0x4001f, extendPacket0 0x61803003⟩,
      ⟨extendPacket0 0x2e0013, extendPacket0 0x16002d, extendPacket0 0x61803003⟩], [
      ⟨0, 1, extendPacket0 0x405c5447⟩,
      ⟨0, 4, extendPacket0 0x4202510b⟩,
      ⟨0, 5, extendPacket0 0x510b⟩,
      ⟨1, 2, extendPacket0 0x4067⟩,
      ⟨1, 4, extendPacket0 0x23d02500⟩,
      ⟨1, 5, extendPacket0 0x2145⟩,
      ⟨2, 4, extendPacket0 0x408b⟩,
      ⟨2, 5, extendPacket0 0x408b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 907 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 907 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_907


namespace Levine.ChartWalshPrice.SignedPivot4_907

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 907 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_907
