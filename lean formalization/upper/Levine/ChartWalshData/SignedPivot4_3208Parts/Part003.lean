import Levine.ChartWalshData.SignedPivot4_3208Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3208

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3208


namespace Levine.ChartWalshPrice.SignedPivot4_3208

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3208 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3208


namespace Levine.ChartWalshPrice.SignedPivot4_3208

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3208 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x64006400340014], 7, ![
    ⟨extendPacket0 0x71007100710055, extendPacket0 0x5001500150012819⟩,
    ⟨extendPacket0 0xf200f200f200d6, extendPacket0 0x401240124012380a⟩,
    ⟨extendPacket0 0x8000800c800c8, extendPacket0 0x7f807f8059805980⟩,
    ⟨extendPacket0 0x10001000700034, extendPacket0 0x1400140554780c⟩,
    ⟨extendPacket0 0x24002400240040, extendPacket0 0x7818781878180520⟩,
    ⟨extendPacket0 0x60006000400060, extendPacket0 0x540054005200540⟩,
    ⟨extendPacket0 0x80008000c000c0, extendPacket0 0x2320232026002600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80008007000c8, extendPacket0 0x4000400080004, extendPacket0 0x5500550005501980⟩,
      ⟨extendPacket0 0x610061000b0061, extendPacket0 0x9000900270009, extendPacket0 0x5005500504b05005⟩,
      ⟨extendPacket0 0x70007000c2000b, extendPacket0 0x280028002a0017, extendPacket0 0x550055000664c80⟩,
      ⟨extendPacket0 0x90009000a0021, extendPacket0 0x2d002d002e0019, extendPacket0 0x55005501860505⟩], [
      ⟨0, 1, extendPacket0 0x501c501c00000888⟩,
      ⟨0, 2, extendPacket0 0x1169116901a419ee⟩,
      ⟨0, 3, extendPacket0 0x5002500256380888⟩,
      ⟨0, 4, extendPacket0 0xf⟩,
      ⟨0, 5, extendPacket0 0x416b416b51a60000⟩,
      ⟨0, 6, extendPacket0 0x5002500200000000⟩,
      ⟨1, 2, extendPacket0 0x501c501c001e51ed⟩,
      ⟨1, 3, extendPacket0 0x47511089⟩,
      ⟨1, 4, extendPacket0 0x780⟩,
      ⟨1, 5, extendPacket0 0x4095409540950000⟩,
      ⟨1, 6, extendPacket0 0x4095409500000000⟩,
      ⟨2, 3, extendPacket0 0x53e053e16ad4803⟩,
      ⟨2, 4, extendPacket0 0x2156215600004f83⟩,
      ⟨2, 5, extendPacket0 0x6600660112d0000⟩,
      ⟨2, 6, extendPacket0 0x3501350100000000⟩,
      ⟨3, 4, extendPacket0 0x78f⟩,
      ⟨3, 5, extendPacket0 0x1e001e06600000⟩,
      ⟨4, 6, extendPacket0 0x2156215600000000⟩,
      ⟨5, 6, extendPacket0 0x780078000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18001800c8001e, extendPacket0 0xc000c00040006, extendPacket0 0x2a802a801980208a⟩,
      ⟨extendPacket0 0x450045002400fc, extendPacket0 0x1900190010000c, extendPacket0 0x280528057800210c⟩,
      ⟨extendPacket0 0x10001001e002a, extendPacket0 0x2900290016000e, extendPacket0 0x55005561800186⟩,
      ⟨extendPacket0 0x4c004c00c8001e, extendPacket0 0x34003400040006, extendPacket0 0x2d002d000000000⟩], [
      ⟨0, 1, extendPacket0 0x501c501c00002a80⟩,
      ⟨0, 2, extendPacket0 0x714a714a00000000⟩,
      ⟨0, 3, extendPacket0 0x2a80⟩,
      ⟨0, 4, extendPacket0 0x1801180100000000⟩,
      ⟨0, 5, extendPacket0 0x416b416b00000000⟩,
      ⟨0, 6, extendPacket0 0x5002500200000000⟩,
      ⟨1, 2, extendPacket0 0x501c501c49b90968⟩,
      ⟨1, 3, extendPacket0 0xf⟩,
      ⟨1, 4, extendPacket0 0x2a800000⟩,
      ⟨1, 5, extendPacket0 0x4095409500000000⟩,
      ⟨1, 6, extendPacket0 0x4095409500000000⟩,
      ⟨2, 3, extendPacket0 0xbc80bc800000888⟩,
      ⟨2, 4, extendPacket0 0x1aa11aa13bb30000⟩,
      ⟨2, 5, extendPacket0 0x1e001e000000000⟩,
      ⟨2, 6, extendPacket0 0x3501350100000000⟩,
      ⟨3, 4, extendPacket0 0x896089600000000⟩,
      ⟨3, 5, extendPacket0 0x1fe01fe00000000⟩,
      ⟨4, 5, extendPacket0 0x1e001e000000000⟩,
      ⟨4, 6, extendPacket0 0x2156215600000000⟩,
      ⟨5, 6, extendPacket0 0x780078000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2c002c0001002b, extendPacket0 0x14001400090027, extendPacket0 0x780078011444411⟩,
      ⟨extendPacket0 0x25002500250001, extendPacket0 0x39003900190029, extendPacket0 0x5050505210c4411⟩,
      ⟨extendPacket0 0x2d002d001f002b, extendPacket0 0x3d003d001f0027, extendPacket0 0x285028530480000⟩], [
      ⟨0, 1, extendPacket0 0x501c501c00000011⟩,
      ⟨0, 2, extendPacket0 0x4f834f8300002219⟩,
      ⟨0, 3, extendPacket0 0x11⟩,
      ⟨0, 4, extendPacket0 0x896089600000000⟩,
      ⟨1, 2, extendPacket0 0x501c501c112d4164⟩,
      ⟨1, 3, extendPacket0 0x1e00000⟩,
      ⟨1, 4, extendPacket0 0x22080780⟩,
      ⟨2, 3, extendPacket0 0x79e079e005a416b⟩,
      ⟨2, 4, extendPacket0 0x333b0000⟩,
      ⟨2, 5, extendPacket0 0x780078000000000⟩,
      ⟨2, 6, extendPacket0 0x2467⟩,
      ⟨3, 4, extendPacket0 0x440780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3208


namespace Levine.ChartWalshPrice.SignedPivot4_3208

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3208 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3208 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3208
