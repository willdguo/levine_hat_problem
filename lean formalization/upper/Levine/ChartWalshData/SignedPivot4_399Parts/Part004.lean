import Levine.ChartWalshData.SignedPivot4_399Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 399 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 399 ledger0.rates packet0 = true)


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
def block0 : Section.Block 4 399 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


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
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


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
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xf300f30012006300730032007200b7, 0x6d006d007c00fd001d00ac001c0029], 6, ![
    ⟨extendPacket1 0x790079006100b1007100f100b90052, extendPacket1 0x2ba12ba154254361542142213ce16722⟩,
    ⟨extendPacket1 0x6c006c00ec00e400ec00c400ec00f1, extendPacket1 0x688068810886f0810886f3810884221⟩,
    ⟨extendPacket1 0xda00da00d20090001a0052001a0090, extendPacket1 0xea20ea27122160419e2672219e21604⟩,
    ⟨extendPacket1 0x90009000a8005200d800b000d8006c, extendPacket1 0x1604160469b0672268c4163468c40688⟩,
    ⟨extendPacket1 0xa800a800c800600060004000600040, extendPacket1 0x69b069b068c001700170014001700140⟩,
    ⟨extendPacket1 0xc800c80080008800800088008000a8, extendPacket1 0x68c068c01600698016006980160069b0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x150015003e0021001a0041001a0033, extendPacket1 0x30003000600050004000900040007, extendPacket1 0x2d002d00410a05051860141410c20303⟩,
      ⟨extendPacket1 0x4a004a0044000700340013004f0012, extendPacket1 0xc000c000a000b000a000d00070011, extendPacket1 0x180618064830030330481212208a4242⟩,
      ⟨extendPacket1 0x330033002500260045002600340021, extendPacket1 0xd000d000b000e000b000e000a0016, extendPacket1 0x33003300090906062828060630484141⟩,
      ⟨extendPacket1 0x260026001b0021001a0041001a0033, extendPacket1 0xe000e000d00050004000900040007, extendPacket1 0x6060606003300000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2bf42bf4120b0601123807e4125c454f⟩,
      ⟨0, 2, extendPacket1 0x29c829c8526b020f1a6801ca32d64172⟩,
      ⟨0, 3, extendPacket1 0x3dc23dc25b1a020f326a40a420520000⟩,
      ⟨0, 4, extendPacket1 0x36e⟩,
      ⟨1, 2, extendPacket1 0x4e604e6120b039408500412008f0632⟩,
      ⟨1, 3, extendPacket1 0x4d504d512380595000040a4120b0000⟩,
      ⟨1, 4, extendPacket1 0x161⟩,
      ⟨2, 3, extendPacket1 0x112020f0850100400000000⟩,
      ⟨2, 4, extendPacket1 0x152⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399
