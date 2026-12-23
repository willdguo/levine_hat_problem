import Levine.ChartWalshData.SignedPivot3_721Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 721 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x6000600520006, 0x5b005b00540058], 5, ![
    ⟨extendPacket0 0x11001100510051, extendPacket0 0x554155415f415f41⟩,
    ⟨extendPacket0 0x16001600080056, extendPacket0 0x1e0a1e0a7f80140a⟩,
    ⟨extendPacket0 0x20002000160020, extendPacket0 0x16401641e0a0164⟩,
    ⟨extendPacket0 0x70007000200070, extendPacket0 0xb700b7001640b70⟩,
    ⟨extendPacket0 0x48004800700048, extendPacket0 0x758075800b707580⟩], [
    ⟨16, [
      ⟨extendPacket0 0x7000700080007, extendPacket0 0x3000300020003, extendPacket0 0x303030307800303⟩,
      ⟨extendPacket0 0x4f004f004f004f, extendPacket0 0x13001300070013, extendPacket0 0x483048304830483⟩,
      ⟨extendPacket0 0x18001800170018, extendPacket0 0x1c001c001d001c, extendPacket0 0x780078003030780⟩], [
      ⟨0, 1, extendPacket0 0x6c406c401950384⟩,
      ⟨0, 2, extendPacket0 0x7d003b0⟩,
      ⟨0, 3, extendPacket0 0x1a106a6⟩,
      ⟨0, 4, extendPacket0 0x195019501a106c7⟩,
      ⟨1, 2, extendPacket0 0x6f006f002930000⟩,
      ⟨1, 3, extendPacket0 0x6a506a500000000⟩,
      ⟨1, 4, extendPacket0 0x387038700000483⟩,
      ⟨2, 3, extendPacket0 0x2f20000⟩,
      ⟨2, 4, extendPacket0 0x1a101a102a704e2⟩,
      ⟨3, 4, extendPacket0 0x1a101a1000001a1⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x50005000160048, extendPacket0 0xc000c00040010, extendPacket0 0xa140a14140a3480⟩,
      ⟨extendPacket0 0xe000e0047004e, extendPacket0 0x1e001e0005001e, extendPacket0 0x1860186410a0186⟩,
      ⟨extendPacket0 0x1f001f00010076, extendPacket0 0x1f001f00190006, extendPacket0 0x483048305051122⟩,
      ⟨extendPacket0 0x70007000710068, extendPacket0 0x8000800090014, extendPacket0 0x330033050052424⟩,
      ⟨extendPacket0 0x61006100160048, extendPacket0 0x9000900040010, extendPacket0 0xc210c2100000000⟩], [
      ⟨0, 1, extendPacket0 0xf430f4300001400⟩,
      ⟨0, 2, extendPacket0 0x4830483551e1670⟩,
      ⟨0, 3, extendPacket0 0x226022657d204e2⟩,
      ⟨0, 4, extendPacket0 0x483048305431400⟩,
      ⟨1, 2, extendPacket0 0xcc40cc400000034⟩,
      ⟨1, 3, extendPacket0 0x483⟩,
      ⟨1, 4, extendPacket0 0x483⟩,
      ⟨2, 3, extendPacket0 0x212021200000244⟩,
      ⟨2, 4, extendPacket0 0x516051600002080⟩,
      ⟨3, 4, extendPacket0 0x2c601a1⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x110011001e0001, extendPacket0 0x100010006000d, extendPacket0 0x55005500208a5005⟩,
      ⟨extendPacket0 0x410041004e0071, extendPacket0 0xd000d001e0005, extendPacket0 0x505050501865005⟩,
      ⟨extendPacket0 0x31003100790001, extendPacket0 0x50005000b000d, extendPacket0 0x5005500521210000⟩,
      ⟨extendPacket0 0x11001100670001, extendPacket0 0x10001000d000d, extendPacket0 0x2d0000⟩], [
      ⟨0, 1, extendPacket0 0x22130000⟩,
      ⟨0, 2, extendPacket0 0x51c251c203590270⟩,
      ⟨0, 3, extendPacket0 0x543054301f45063⟩,
      ⟨0, 4, extendPacket0 0x4e20000⟩,
      ⟨1, 2, extendPacket0 0x691069122190000⟩,
      ⟨1, 3, extendPacket0 0x23860000⟩,
      ⟨1, 4, extendPacket0 0x1a10000⟩,
      ⟨2, 3, extendPacket0 0x2470247006b0244⟩,
      ⟨2, 4, extendPacket0 0x4830000⟩,
      ⟨3, 4, extendPacket0 0x2c60000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 721 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 721 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 721 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_721


namespace Levine.ChartWalshPrice.SignedPivot3_721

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

end Levine.ChartWalshPrice.SignedPivot3_721
