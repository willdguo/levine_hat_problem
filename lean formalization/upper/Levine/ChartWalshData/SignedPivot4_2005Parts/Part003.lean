import Levine.ChartWalshData.SignedPivot4_2005Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2005 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2005 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x240024002400240051009400530051, 0x7800780078007800a4007800740074], 6, ![
    ⟨extendPacket0 0x5100510051005100f200b100b10082, extendPacket0 0x54015401540154014552772177214422⟩,
    ⟨extendPacket0 0x820082008200820008006200080008, extendPacket0 0x44224422442244227f8067027f807f80⟩,
    ⟨extendPacket0 0xc800c800c800c800110028006200b1, extendPacket0 0x5c845c845c845c8455417fa467027721⟩,
    ⟨extendPacket0 0x7c007c007c007c0050007c00800080, extendPacket0 0x6880688068806880154068822442244⟩,
    ⟨extendPacket0 0x480048004800480074004800740074, extendPacket0 0x7ec07ec07ec07ec079087ec079087908⟩,
    ⟨extendPacket0 0xd000d000d000d000a000d000d000d0, extendPacket0 0x23102310231023102260231023102310⟩], [
    ⟨16, [
      ⟨extendPacket0 0x820082008200820008004a00080008, extendPacket0 0x20002000200020002000600020002, extendPacket0 0x4422442244224422550010a42a805280⟩,
      ⟨extendPacket0 0x4a004a004a004a0011002a00160047, extendPacket0 0x60006000600060004001200140015, extendPacket0 0x10a410a410a410a4414110c20a0a4209⟩,
      ⟨extendPacket0 0x1b001b001b001b00410002001e004f, extendPacket0 0x7000700070007000c001600160017, extendPacket0 0x48304830483048344110066208a1089⟩,
      ⟨extendPacket0 0x2d002d002d002d0024004a00080008, extendPacket0 0x90009000900090018000600020002, extendPacket0 0x52805280528052805050000000000000⟩,
      ⟨extendPacket0 0x490049004900490008004a00080008, extendPacket0 0x250025002500250002000600020002, extendPacket0 0x2850285028502850000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x404740474047404744080348030c578d⟩,
      ⟨0, 2, extendPacket0 0x14c614c614c614c6050c115222084408⟩,
      ⟨0, 3, extendPacket0 0x50025002500250020000038400000000⟩,
      ⟨0, 4, extendPacket0 0x417510ac21044591⟩,
      ⟨0, 5, extendPacket0 0x44f044f044f044f0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x1067106710671067000001db019b169f⟩,
      ⟨1, 3, extendPacket0 0x140a038400000000⟩,
      ⟨1, 4, extendPacket0 0x110600000888169f⟩,
      ⟨2, 3, extendPacket0 0xad00ad00ad00ad00071000000000000⟩,
      ⟨2, 4, extendPacket0 0xcc0b840000⟩,
      ⟨2, 5, extendPacket0 0x44f044f044f044f0000000000000000⟩,
      ⟨3, 4, extendPacket0 0x28142814281428140000000000000000⟩,
      ⟨3, 5, extendPacket0 0x22c422c422c422c40000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x360036003600360019002800450045, extendPacket0 0xe000e000e000e000600040019001c, extendPacket0 0xa0a0a0a0a0a0a0a0a416180002d002d⟩,
      ⟨extendPacket0 0x480048004800480049001e004d004d, extendPacket0 0x10001000100010000e000a001b001e, extendPacket0 0x2a802a802a802a8008916180002d002d⟩,
      ⟨extendPacket0 0x2e002e002e002e002c002800450045, extendPacket0 0x2a002a002a002a001a00040019001c, extendPacket0 0x208a208a208a208a02d0000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6358032d0000⟩,
      ⟨0, 2, extendPacket0 0x635800000000⟩,
      ⟨0, 3, extendPacket0 0x50025002500250020000601022080000⟩,
      ⟨0, 4, extendPacket0 0x71000021040000⟩,
      ⟨1, 2, extendPacket0 0xc0b0c0b0c0b0c0b02a0000000000023⟩,
      ⟨1, 3, extendPacket0 0x46504650465046500a280384030c2104⟩,
      ⟨1, 4, extendPacket0 0x209c209c209c209c02a00000030c2208⟩,
      ⟨1, 5, extendPacket0 0x44f044f044f044f0000000000000000⟩,
      ⟨2, 3, extendPacket0 0x1eda1eda1eda1eda0071029300000000⟩,
      ⟨2, 4, extendPacket0 0x8880888088808880000000000000000⟩,
      ⟨2, 5, extendPacket0 0x4830483048304830000000000000000⟩,
      ⟨3, 4, extendPacket0 0x23932391⟩,
      ⟨3, 5, extendPacket0 0x22082208220822080000000000000000⟩,
      ⟨4, 5, extendPacket0 0x22082208220822080000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005


namespace Levine.ChartWalshPrice.SignedPivot4_2005

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2005 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2005 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2005
