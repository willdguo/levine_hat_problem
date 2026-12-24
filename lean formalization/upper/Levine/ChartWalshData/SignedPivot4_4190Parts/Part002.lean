import Levine.ChartWalshData.SignedPivot4_4190Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4190 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4190 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4190


namespace Levine.ChartWalshPrice.SignedPivot4_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4190


namespace Levine.ChartWalshPrice.SignedPivot4_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4190 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4190


namespace Levine.ChartWalshPrice.SignedPivot4_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4190 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x27002700d100d1, 0x3a003a003800f6], 6, ![
    ⟨extendPacket0 0x31003100ea00e2, extendPacket0 0x540154013e864106⟩,
    ⟨extendPacket0 0xa200a2009c0008, extendPacket0 0x4342434223887f80⟩,
    ⟨extendPacket0 0x40004000310031, extendPacket0 0x244024454015401⟩,
    ⟨extendPacket0 0xb400b4002800b4, extendPacket0 0x5d485d487ec05d48⟩,
    ⟨extendPacket0 0x58005800700050, extendPacket0 0x7dd07dd003100250⟩,
    ⟨extendPacket0 0xc000c000c000c0, extendPacket0 0x2620262026202620⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa200a200280008, extendPacket0 0x2000200080002, extendPacket0 0x424242422a804b00⟩,
      ⟨extendPacket0 0x16001600190085, extendPacket0 0xa000a000c000c, extendPacket0 0xa0a0a0a20c10909⟩,
      ⟨extendPacket0 0x270027006f0061, extendPacket0 0xb000b000f0014, extendPacket0 0x48034803004b4411⟩,
      ⟨extendPacket0 0x67006700060006, extendPacket0 0xf000f00130019, extendPacket0 0x4b004b0a0a0618⟩], [
      ⟨0, 1, extendPacket0 0x447c447c09900619⟩,
      ⟨0, 2, extendPacket0 0x401b401b26730000⟩,
      ⟨0, 3, extendPacket0 0x81808180af20058⟩,
      ⟨0, 4, extendPacket0 0xbea4159⟩,
      ⟨0, 5, extendPacket0 0x16900000⟩,
      ⟨1, 2, extendPacket0 0x401b401b04a94e1a⟩,
      ⟨1, 3, extendPacket0 0x4422442200ca0f43⟩,
      ⟨1, 4, extendPacket0 0xca0641⟩,
      ⟨1, 5, extendPacket0 0x6d31103⟩,
      ⟨2, 3, extendPacket0 0x27802780000057b⟩,
      ⟨2, 4, extendPacket0 0x4f1⟩,
      ⟨2, 5, extendPacket0 0x165a1690⟩,
      ⟨3, 4, extendPacket0 0x33a⟩,
      ⟨3, 5, extendPacket0 0x793⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x690069002e0067, extendPacket0 0x110011001b000d, extendPacket0 0x89108912094004b⟩,
      ⟨extendPacket0 0x1800180069006f, extendPacket0 0x140014001c000f, extendPacket0 0x2a802a800891004b⟩,
      ⟨extendPacket0 0x290029001f0067, extendPacket0 0x150015001f000d, extendPacket0 0x285028530030000⟩,
      ⟨extendPacket0 0xe000e002a0067, extendPacket0 0x1e001e0021000d, extendPacket0 0x2094209418060000⟩], [
      ⟨0, 1, extendPacket0 0x278027816964422⟩,
      ⟨0, 2, extendPacket0 0x40454045386b45a8⟩,
      ⟨0, 3, extendPacket0 0x846084618070000⟩,
      ⟨0, 4, extendPacket0 0x5e005e1ab70000⟩,
      ⟨0, 5, extendPacket0 0x18070000⟩,
      ⟨1, 2, extendPacket0 0x4045404505b14101⟩,
      ⟨1, 3, extendPacket0 0x641064100000058⟩,
      ⟨1, 4, extendPacket0 0x2499249902b00000⟩,
      ⟨2, 3, extendPacket0 0x846084600000000⟩,
      ⟨2, 4, extendPacket0 0x90009001180000⟩,
      ⟨3, 4, extendPacket0 0x90009000000000⟩,
      ⟨3, 5, extendPacket0 0x2216221600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4190
