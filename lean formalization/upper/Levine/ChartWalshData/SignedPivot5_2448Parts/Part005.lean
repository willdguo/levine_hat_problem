import Levine.ChartWalshData.SignedPivot5_2448Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2448 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2448 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x122011201620152, 0x34003400340034], 7, ![
    ⟨extendPacket0 0x171017101310131, extendPacket0 0x1021102111111111⟩,
    ⟨extendPacket0 0x88008800880088, extendPacket0 0x5d805d805d805d80⟩,
    ⟨extendPacket0 0x13000f2013001f2, extendPacket0 0x4444450244440112⟩,
    ⟨extendPacket0 0xf2002401f20164, extendPacket0 0x4502782801123d08⟩,
    ⟨extendPacket0 0x40004000640130, extendPacket0 0x130013079184444⟩,
    ⟨extendPacket0 0x80008000800080, extendPacket0 0x2200220022002200⟩,
    ⟨extendPacket0 0x164013001400140, extendPacket0 0x3d08444445204520⟩], [
    ⟨16, [
      ⟨extendPacket0 0x88008800880088, extendPacket0 0x2000200020002, extendPacket0 0x4c80550055001980⟩,
      ⟨extendPacket0 0x13001f1000101b9, extendPacket0 0x4002100050003, extendPacket0 0x4444122105050891⟩,
      ⟨extendPacket0 0x1b90008002f0172, extendPacket0 0x130022001b0024, extendPacket0 0x891078030032112⟩,
      ⟨extendPacket0 0x101d5002e0043, extendPacket0 0x150029001e0025, extendPacket0 0x505420960063003⟩,
      ⟨extendPacket0 0x15002c00880088, extendPacket0 0x41002a00020002, extendPacket0 0x52802a800000000⟩,
      ⟨extendPacket0 0x14008800880088, extendPacket0 0x54000200020002, extendPacket0 0x78000000000000⟩], [
      ⟨0, 1, extendPacket0 0xdad503e001b1cad⟩,
      ⟨0, 2, extendPacket0 0x1407000004bf0013⟩,
      ⟨0, 3, extendPacket0 0x3901ab26a4⟩,
      ⟨0, 4, extendPacket0 0x10b8000032810000⟩,
      ⟨0, 5, extendPacket0 0x1131⟩,
      ⟨0, 6, extendPacket0 0x19a000000000000⟩,
      ⟨1, 2, extendPacket0 0x551b0000050f1131⟩,
      ⟨1, 3, extendPacket0 0x408e55310000⟩,
      ⟨1, 4, extendPacket0 0x1cbe000000000000⟩,
      ⟨1, 5, extendPacket0 0x551300000000⟩,
      ⟨2, 3, extendPacket0 0x4bf0000⟩,
      ⟨2, 4, extendPacket0 0x75000062a40000⟩,
      ⟨2, 6, extendPacket0 0x4ca000000000000⟩,
      ⟨4, 6, extendPacket0 0x19a000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x131010b01310131, extendPacket0 0x11000700010001, extendPacket0 0x111108a211111111⟩,
      ⟨extendPacket0 0x1f100240172001e, extendPacket0 0x2100080028000e, extendPacket0 0x1221282821122112⟩,
      ⟨extendPacket0 0xc0001e0043001f, extendPacket0 0x30001e0029001f, extendPacket0 0x330208a30033003⟩], [
      ⟨0, 1, extendPacket0 0x112219aa09381425⟩,
      ⟨0, 2, extendPacket0 0x112200000013⟩,
      ⟨0, 3, extendPacket0 0x10b0001b3795⟩,
      ⟨0, 4, extendPacket0 0x3100002a801131⟩,
      ⟨0, 5, extendPacket0 0x2239000011390000⟩,
      ⟨0, 6, extendPacket0 0x32b0000000000000⟩,
      ⟨1, 2, extendPacket0 0x591d00001131⟩,
      ⟨1, 3, extendPacket0 0x7abe11390000⟩,
      ⟨1, 4, extendPacket0 0x112201ab00000000⟩,
      ⟨1, 5, extendPacket0 0x1113000000000000⟩,
      ⟨1, 6, extendPacket0 0x1113000000000000⟩,
      ⟨2, 3, extendPacket0 0x62bf00000000⟩,
      ⟨2, 4, extendPacket0 0x1ab00000013⟩,
      ⟨3, 4, extendPacket0 0x2208000023a3⟩,
      ⟨4, 5, extendPacket0 0x2239000000000000⟩,
      ⟨4, 6, extendPacket0 0x23a3000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2448 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2448 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2448 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448
