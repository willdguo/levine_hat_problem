import Levine.ChartWalshData.SignedPivot4_227Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 227 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 227 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xc100cc], 7, ![
    ⟨extendPacket1 0xd20031, extendPacket1 0x40425541⟩,
    ⟨extendPacket1 0xe400d2, extendPacket1 0x5e484042⟩,
    ⟨extendPacket1 0x800a4, extendPacket1 0x7f805d48⟩,
    ⟨extendPacket1 0x100010, extendPacket1 0x40004⟩,
    ⟨extendPacket1 0x200020, extendPacket1 0x100010⟩,
    ⟨extendPacket1 0x710048, extendPacket1 0x56417c80⟩,
    ⟨extendPacket1 0xc000c0, extendPacket1 0x26202620⟩], [
    ⟨16, [
      ⟨extendPacket1 0x3e0021, extendPacket1 0x70009, extendPacket1 0x410a1441⟩,
      ⟨extendPacket1 0x260057, extendPacket1 0xb000f, extendPacket1 0x1e004848⟩,
      ⟨extendPacket1 0x180048, extendPacket1 0xc0020, extendPacket1 0x7804c80⟩,
      ⟨extendPacket1 0x57000f, extendPacket1 0x2b0027, extendPacket1 0x48031089⟩,
      ⟨extendPacket1 0x5f0021, extendPacket1 0x2f0009, extendPacket1 0x10890000⟩], [
      ⟨0, 1, extendPacket1 0x60055e9⟩,
      ⟨0, 2, extendPacket1 0x43a258c1⟩,
      ⟨0, 3, extendPacket1 0x408b54ab⟩,
      ⟨0, 5, extendPacket1 0x422254ab⟩,
      ⟨1, 2, extendPacket1 0x15a00981⟩,
      ⟨1, 3, extendPacket1 0x2a90000⟩,
      ⟨1, 5, extendPacket1 0x1aa804a9⟩,
      ⟨2, 3, extendPacket1 0x3290888⟩,
      ⟨2, 5, extendPacket1 0x2a90888⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x510031, extendPacket1 0x300001, extendPacket1 0x14414141⟩,
      ⟨extendPacket1 0x590047, extendPacket1 0x340007, extendPacket1 0x20c1004b⟩,
      ⟨extendPacket1 0x2c003e, extendPacket1 0x460026, extendPacket1 0x4c8410a⟩,
      ⟨extendPacket1 0x340031, extendPacket1 0x4a0001, extendPacket1 0x28280000⟩,
      ⟨extendPacket1 0xa0031, extendPacket1 0x4d0001, extendPacket1 0x18600000⟩], [
      ⟨0, 1, extendPacket1 0x58c105eb⟩,
      ⟨0, 2, extendPacket1 0x426941c9⟩,
      ⟨0, 5, extendPacket1 0x142⟩,
      ⟨0, 6, extendPacket1 0x2a90000⟩,
      ⟨1, 2, extendPacket1 0x7cc80000⟩,
      ⟨1, 3, extendPacket1 0x126b0000⟩,
      ⟨1, 4, extendPacket1 0x14200000⟩,
      ⟨1, 5, extendPacket1 0x14204422⟩,
      ⟨1, 6, extendPacket1 0x14200000⟩,
      ⟨2, 3, extendPacket1 0x22090000⟩,
      ⟨2, 4, extendPacket1 0x20a00000⟩,
      ⟨2, 5, extendPacket1 0x20eb004b⟩,
      ⟨2, 6, extendPacket1 0x20a00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x360011, extendPacket1 0x30011, extendPacket1 0x140a5500⟩,
      ⟨extendPacket1 0x80058, extendPacket1 0x40028, extendPacket1 0x4c803480⟩,
      ⟨extendPacket1 0x47002e, extendPacket1 0x23002e, extendPacket1 0x48036180⟩,
      ⟨extendPacket1 0x4f0011, extendPacket1 0x270011, extendPacket1 0x10890000⟩], [
      ⟨0, 1, extendPacket1 0xc2105a0⟩,
      ⟨0, 2, extendPacket1 0x2a94182⟩,
      ⟨0, 3, extendPacket1 0x55a2⟩,
      ⟨0, 4, extendPacket1 0x55a2⟩,
      ⟨0, 5, extendPacket1 0x42221562⟩,
      ⟨1, 2, extendPacket1 0x5e8a0000⟩,
      ⟨1, 5, extendPacket1 0x1aa864c9⟩,
      ⟨2, 5, extendPacket1 0x2a920a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x160001, extendPacket1 0x130019, extendPacket1 0x1e005500⟩,
      ⟨extendPacket1 0x1e0046, extendPacket1 0x17001e, extendPacket1 0x6180140a⟩,
      ⟨extendPacket1 0x38001e, extendPacket1 0x1c0036, extendPacket1 0x780410a⟩,
      ⟨extendPacket1 0x240001, extendPacket1 0x420019, extendPacket1 0x78000000⟩], [
      ⟨0, 1, extendPacket1 0x1e011180⟩,
      ⟨0, 2, extendPacket1 0x61e055a2⟩,
      ⟨0, 3, extendPacket1 0x4182⟩,
      ⟨0, 4, extendPacket1 0x40c00000⟩,
      ⟨0, 5, extendPacket1 0x142⟩,
      ⟨0, 6, extendPacket1 0x40c00000⟩,
      ⟨1, 2, extendPacket1 0x25c20000⟩,
      ⟨1, 3, extendPacket1 0x600004b⟩,
      ⟨1, 4, extendPacket1 0x1ae30000⟩,
      ⟨1, 5, extendPacket1 0x4422⟩,
      ⟨1, 6, extendPacket1 0x3a430000⟩,
      ⟨2, 3, extendPacket1 0x180004b⟩,
      ⟨2, 4, extendPacket1 0x22090000⟩,
      ⟨2, 5, extendPacket1 0x4b⟩,
      ⟨2, 6, extendPacket1 0x22090000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2e0056, extendPacket1 0xf0016, extendPacket1 0x6180140a⟩,
      ⟨extendPacket1 0x28001f, extendPacket1 0x14002f, extendPacket1 0x780140a⟩,
      ⟨extendPacket1 0x120056, extendPacket1 0x410016, extendPacket1 0x66000000⟩], [
      ⟨0, 1, extendPacket1 0x6004422⟩,
      ⟨0, 2, extendPacket1 0x1800888⟩,
      ⟨0, 3, extendPacket1 0x40c01420⟩,
      ⟨0, 4, extendPacket1 0x1420⟩,
      ⟨0, 5, extendPacket1 0x5c68⟩,
      ⟨0, 6, extendPacket1 0x40c00000⟩,
      ⟨1, 2, extendPacket1 0x45a20000⟩,
      ⟨1, 3, extendPacket1 0x2e2004b⟩,
      ⟨1, 4, extendPacket1 0x600004b⟩,
      ⟨1, 5, extendPacket1 0x4422⟩,
      ⟨1, 6, extendPacket1 0x24420000⟩,
      ⟨2, 3, extendPacket1 0x2389004b⟩,
      ⟨2, 4, extendPacket1 0x180004b⟩,
      ⟨2, 5, extendPacket1 0x4b⟩,
      ⟨2, 6, extendPacket1 0x22090000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x60059, extendPacket1 0x1b0031, extendPacket1 0x1e0020c1⟩,
      ⟨extendPacket1 0x1a002f, extendPacket1 0x450037, extendPacket1 0x186020c1⟩,
      ⟨extendPacket1 0x20059, extendPacket1 0x490031, extendPacket1 0x6600000⟩], [
      ⟨0, 1, extendPacket1 0x4469⟩,
      ⟨0, 2, extendPacket1 0x8c3⟩,
      ⟨0, 5, extendPacket1 0x4848⟩,
      ⟨1, 2, extendPacket1 0x3a430000⟩,
      ⟨1, 3, extendPacket1 0x1ae30000⟩,
      ⟨1, 4, extendPacket1 0x1e010000⟩,
      ⟨1, 5, extendPacket1 0x64c9⟩,
      ⟨1, 6, extendPacket1 0x34800000⟩,
      ⟨2, 5, extendPacket1 0x20a0⟩,
      ⟨2, 6, extendPacket1 0xa210000⟩,
      ⟨3, 6, extendPacket1 0x2a90000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe000e, extendPacket1 0x1f003e, extendPacket1 0x208a208a⟩,
      ⟨extendPacket1 0x3c003f, extendPacket1 0x4e003f, extendPacket1 0x2a8208a⟩,
      ⟨extendPacket1 0x32000e, extendPacket1 0x51003e, extendPacket1 0x22220000⟩], [
      ⟨0, 1, extendPacket1 0x408b4422⟩,
      ⟨0, 2, extendPacket1 0x408b0888⟩,
      ⟨0, 3, extendPacket1 0x4b0000⟩,
      ⟨0, 5, extendPacket1 0x68e8⟩,
      ⟨0, 6, extendPacket1 0x2e20000⟩,
      ⟨1, 2, extendPacket1 0x42220000⟩,
      ⟨1, 3, extendPacket1 0x2e20000⟩,
      ⟨1, 4, extendPacket1 0x2a90000⟩,
      ⟨1, 5, extendPacket1 0x4469⟩,
      ⟨1, 6, extendPacket1 0x20eb0000⟩,
      ⟨2, 3, extendPacket1 0x22090000⟩,
      ⟨2, 4, extendPacket1 0x2a90000⟩,
      ⟨2, 6, extendPacket1 0x20a00000⟩,
      ⟨3, 6, extendPacket1 0x2a90000⟩,
      ⟨4, 6, extendPacket1 0x2a90000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x40012, extendPacket1 0x520042, extendPacket1 0x18602222⟩,
      ⟨extendPacket1 0x3a0023, extendPacket1 0x550043, extendPacket1 0x18602222⟩], [
      ⟨0, 1, extendPacket1 0x58c14422⟩,
      ⟨0, 2, extendPacket1 0x42690000⟩,
      ⟨0, 5, extendPacket1 0x6060⟩,
      ⟨0, 6, extendPacket1 0x2a90220⟩,
      ⟨1, 2, extendPacket1 0x5a230000⟩,
      ⟨1, 5, extendPacket1 0x4469⟩,
      ⟨1, 6, extendPacket1 0xa210000⟩,
      ⟨2, 6, extendPacket1 0xa210000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 227 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 227 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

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

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 4 227) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem signedGate_ok : Pivot.Spaces.Safe 4 227 signedGate :=
  Section.Scores.safe patterns4 packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def route := Pivot.Spaces.alternate blockGate signedGate


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_227
