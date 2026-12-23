import Levine.ChartWalshData.SignedPivot4_2296Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2296


namespace Levine.ChartWalshPrice.SignedPivot4_2296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2296 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2296


namespace Levine.ChartWalshPrice.SignedPivot4_2296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2296 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x37003700710063], 7, ![
    ⟨extendPacket0 0x11001100e20021, extendPacket0 0x5541554121065511⟩,
    ⟨extendPacket0 0xa200a200540064, extendPacket0 0x2022202279487918⟩,
    ⟨extendPacket0 0x88008800880088, extendPacket0 0x3980398039803980⟩,
    ⟨extendPacket0 0x40004000110010, extendPacket0 0x124012455410014⟩,
    ⟨extendPacket0 0x300030003000c2, extendPacket0 0x50005000502142⟩,
    ⟨extendPacket0 0x54005400600060, extendPacket0 0x7948794801600160⟩,
    ⟨extendPacket0 0x80008000800080, extendPacket0 0x4600460046004600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11001100110021, extendPacket0 0x1000100080001, extendPacket0 0x5500550041414411⟩,
      ⟨extendPacket0 0x21002100450088, extendPacket0 0x110011000a0004, extendPacket0 0x1111111124091980⟩,
      ⟨extendPacket0 0x1a001a002f0031, extendPacket0 0x160016000f0009, extendPacket0 0x1980198034800505⟩,
      ⟨extendPacket0 0x3e003e000e00fc, extendPacket0 0x2e002e0017000e, extendPacket0 0x410a410a0186408c⟩,
      ⟨extendPacket0 0x2f002f00820004, extendPacket0 0x2f002f00210022, extendPacket0 0x483048300661818⟩,
      ⟨extendPacket0 0x24002400340021, extendPacket0 0x38003800220001, extendPacket0 0x1818181850280000⟩], [
      ⟨0, 1, extendPacket0 0x5573557310f65280⟩,
      ⟨0, 2, extendPacket0 0x5481548121275336⟩,
      ⟨0, 3, extendPacket0 0x5573557306784415⟩,
      ⟨0, 4, extendPacket0 0x115d115d00060000⟩,
      ⟨0, 5, extendPacket0 0x55555555007f1094⟩,
      ⟨1, 2, extendPacket0 0x905090511220888⟩,
      ⟨1, 3, extendPacket0 0x52f9001d⟩,
      ⟨1, 5, extendPacket0 0x59005952f90888⟩,
      ⟨2, 3, extendPacket0 0x888088807aa01b6⟩,
      ⟨2, 4, extendPacket0 0x18d018d01ab0000⟩,
      ⟨2, 5, extendPacket0 0x888088800000000⟩,
      ⟨3, 4, extendPacket0 0x59005900000000⟩,
      ⟨4, 5, extendPacket0 0x59005900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a002a00880045, extendPacket0 0x6000600040003, extendPacket0 0x8a208a219802409⟩,
      ⟨extendPacket0 0x3b003b006a004a, extendPacket0 0x7000700050014, extendPacket0 0x4830483180610c2⟩,
      ⟨extendPacket0 0x450045003e000f, extendPacket0 0x21002100070017, extendPacket0 0x24092409018604c8⟩,
      ⟨extendPacket0 0x14001400880014, extendPacket0 0x2800280004002a, extendPacket0 0x2828282800007800⟩,
      ⟨extendPacket0 0x2a002a0088000b, extendPacket0 0x6000600040035, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x275f275f10f65ba3⟩,
      ⟨0, 2, extendPacket0 0xe890e8908885481⟩,
      ⟨0, 3, extendPacket0 0x10d010d021585280⟩,
      ⟨0, 4, extendPacket0 0x75df⟩,
      ⟨0, 5, extendPacket0 0xe890e8900001089⟩,
      ⟨1, 2, extendPacket0 0x2824282401d20888⟩,
      ⟨1, 3, extendPacket0 0x2121212128022802⟩,
      ⟨1, 4, extendPacket0 0x95c⟩,
      ⟨1, 5, extendPacket0 0x20f520f500000000⟩,
      ⟨2, 3, extendPacket0 0x18011801095a0000⟩,
      ⟨2, 5, extendPacket0 0x2802280200000000⟩,
      ⟨3, 5, extendPacket0 0x59005900000000⟩,
      ⟨4, 5, extendPacket0 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x880088001f002e, extendPacket0 0x40004001f0016, extendPacket0 0x198019801089208a⟩,
      ⟨extendPacket0 0x6a006a000a0025, extendPacket0 0xe000e00250023, extendPacket0 0x1806180619802828⟩,
      ⟨extendPacket0 0xb000b0025002a, extendPacket0 0x170017002a0034, extendPacket0 0x4830483090908a2⟩,
      ⟨extendPacket0 0x50005001f002e, extendPacket0 0x290029001f0016, extendPacket0 0x505050500000000⟩], [
      ⟨0, 1, extendPacket0 0x365b365b08880888⟩,
      ⟨0, 2, extendPacket0 0x268b268b00000000⟩,
      ⟨0, 3, extendPacket0 0x1705170500790000⟩,
      ⟨0, 4, extendPacket0 0x6010601000020e8⟩,
      ⟨0, 5, extendPacket0 0x601060121580062⟩,
      ⟨1, 2, extendPacket0 0x29a929a9088829a9⟩,
      ⟨1, 3, extendPacket0 0x2107210711220000⟩,
      ⟨1, 4, extendPacket0 0x208a208a108929cb⟩,
      ⟨1, 5, extendPacket0 0x20f520f5208a20e8⟩,
      ⟨2, 3, extendPacket0 0x2824282408f10000⟩,
      ⟨2, 4, extendPacket0 0x208a208a01ab0000⟩,
      ⟨2, 5, extendPacket0 0x2107210701d201ab⟩,
      ⟨3, 4, extendPacket0 0x1ab0000⟩,
      ⟨3, 5, extendPacket0 0x26002610890000⟩,
      ⟨4, 5, extendPacket0 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2296


namespace Levine.ChartWalshPrice.SignedPivot4_2296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2296 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2296 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2296
