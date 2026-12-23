import Levine.ChartWalshData.SignedPivot4_399Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 399 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 399 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 399 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 399 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf600f600f600f60014003200170096, 0x98009800980098007a005c007900f8], 6, ![
    ⟨extendPacket0 0xf100f100f100f1009d007100d200f1, extendPacket0 0x422142214221422144a9542171224221⟩,
    ⟨extendPacket0 0xd200d200d200d2003e004400710052, extendPacket0 0x712271227122712261aa793854216722⟩,
    ⟨extendPacket0 0x9000900090009000fc00d200fc0090, extendPacket0 0x1604160416041604108c7122108c1604⟩,
    ⟨extendPacket0 0xec00ec00ec00ec00a800b800a80028, extendPacket0 0x108810881088108869b069b469b07fb0⟩,
    ⟨extendPacket0 0xa800a800a800a800c800c800c80048, extendPacket0 0x69b069b069b069b068c068c068c07ec0⟩,
    ⟨extendPacket0 0xc800c800c800c800800080008000ec, extendPacket0 0x68c068c068c068c01600160016001088⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2300230023002300340044002e0033, extendPacket0 0x30003000300030014000200050007, extendPacket0 0x3030303030303034848483060063300⟩,
      ⟨extendPacket0 0x1d001d001d001d000a0035000b0028, extendPacket0 0x900090009000900160003000b0008, extendPacket0 0x528052805280528018062d0048031980⟩,
      ⟨extendPacket0 0x380038003800380001001b00250049, extendPacket0 0x14001400140014001d000d000e000d, extendPacket0 0x1980198019801980500504b028052a80⟩,
      ⟨extendPacket0 0x1b001b001b001b003f002e002e0033, extendPacket0 0x17001700170017001f000e00050007, extendPacket0 0x4803480348034803004b618000000000⟩], [
      ⟨0, 1, extendPacket0 0x434443444344434400eb2e3061130544⟩,
      ⟨0, 2, extendPacket0 0x4053405340534053120447404087140a⟩,
      ⟨0, 3, extendPacket0 0x50b650b650b650b648e8468a7a820888⟩,
      ⟨0, 4, extendPacket0 0x4803480348034803086c000000000000⟩,
      ⟨1, 2, extendPacket0 0x1120112011201121204214000e71319⟩,
      ⟨1, 3, extendPacket0 0x863339301c62140⟩,
      ⟨1, 4, extendPacket0 0x94209420942094200d8000000000000⟩,
      ⟨2, 3, extendPacket0 0x12d312d312d312d3120412381a641a83⟩,
      ⟨3, 4, extendPacket0 0x10e510e510e510e500e4000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x42004200420042003e001a001a001b, extendPacket0 0x6000600060006000200140011000f, extendPacket0 0x4422442244224422410a10c218604c80⟩,
      ⟨extendPacket0 0x3e003e003e003e0035002f00340048, extendPacket0 0xa000a000a000a0009001700140010, extendPacket0 0x410a410a410a410a090910c230484c80⟩,
      ⟨extendPacket0 0x44004400440044000b001a0045001b, extendPacket0 0x18001800180018000b00140016000f, extendPacket0 0x28282828282828284803000028280000⟩,
      ⟨extendPacket0 0x25002500250025003e001a001a001b, extendPacket0 0x1d001d001d001d000200140011000f, extendPacket0 0x2d002d002d002d000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x3378337833783378000f133633744524⟩,
      ⟨0, 2, extendPacket0 0x546a546a546a546a0000010e00004060⟩,
      ⟨0, 3, extendPacket0 0x4256425642564256414e123808844922⟩,
      ⟨0, 4, extendPacket0 0xa660a660a660a66000000c400d440b8⟩,
      ⟨1, 2, extendPacket0 0x27722772277227720000003312381439⟩,
      ⟨1, 3, extendPacket0 0xeb00eb00eb00eb0942000009421c69⟩,
      ⟨1, 4, extendPacket0 0x11c411c411c411c4000000c4000004bd⟩,
      ⟨2, 3, extendPacket0 0x6010601060106010000123800000888⟩,
      ⟨2, 4, extendPacket0 0xe620e620e620e620000000008500000⟩,
      ⟨3, 4, extendPacket0 0x100e100e100e100e0000000000000888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399
