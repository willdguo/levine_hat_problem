import Levine.ChartWalshData.SignedPivot5_286Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 286 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 286 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0xb100b100a100d1, 0x164016400c20104, 0x1a801a80174006a], 6, ![
    ⟨extendPacket0 0x9a009a00080052, extendPacket0 0x18c218c27f806602⟩,
    ⟨extendPacket0 0xf100f1011000f1, extendPacket0 0x5401540124045401⟩,
    ⟨extendPacket0 0x1d001d000310028, extendPacket0 0x2544254455417f90⟩,
    ⟨extendPacket0 0xa400a400520090, extendPacket0 0x7948794866020124⟩,
    ⟨extendPacket0 0xe000e000e000c8, extendPacket0 0x150015001507ec0⟩,
    ⟨extendPacket0 0x148014801e401e4, extendPacket0 0x5be05be05d285d28⟩], [
    ⟨16, [
      ⟨extendPacket0 0x9a009a003100a3, extendPacket0 0x1000100040003, extendPacket0 0x10c210c214413003⟩,
      ⟨extendPacket0 0x121012100390028, extendPacket0 0x6000600050004, extendPacket0 0x4141414120c13480⟩,
      ⟨extendPacket0 0x3e003e0083008b, extendPacket0 0x90009001c0007, extendPacket0 0x208a208a30030483⟩,
      ⟨extendPacket0 0x110011008b00a3, extendPacket0 0x120012001d0003, extendPacket0 0x1111111104830000⟩,
      ⟨extendPacket0 0x440044003100a3, extendPacket0 0x18001800040003, extendPacket0 0x6018601800000000⟩], [
      ⟨0, 1, extendPacket0 0x3450⟩,
      ⟨0, 2, extendPacket0 0x21302130065c2082⟩,
      ⟨0, 3, extendPacket0 0x11cb11cb31960000⟩,
      ⟨0, 4, extendPacket0 0x34800000⟩,
      ⟨1, 2, extendPacket0 0x4029402900001089⟩,
      ⟨1, 3, extendPacket0 0x5002500200000000⟩,
      ⟨1, 4, extendPacket0 0x5479547900000000⟩,
      ⟨2, 3, extendPacket0 0x7940000⟩,
      ⟨2, 4, extendPacket0 0x254b254b00000000⟩,
      ⟨3, 4, extendPacket0 0x7e007e00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xcf00cf000800c2, extendPacket0 0xb000b00010009, extendPacket0 0x483048352802222⟩,
      ⟨extendPacket0 0x10e010e01210049, extendPacket0 0x1d001d0006000e, extendPacket0 0x186018650052211⟩,
      ⟨extendPacket0 0x12301230129001b, extendPacket0 0x2300230007000f, extendPacket0 0x303030302850033⟩,
      ⟨extendPacket0 0x20002000800c2, extendPacket0 0x25002500010009, extendPacket0 0x606060600000000⟩], [
      ⟨0, 1, extendPacket0 0x148c148c5796300b⟩,
      ⟨0, 2, extendPacket0 0x15b015b07689371e⟩,
      ⟨0, 3, extendPacket0 0x1055105500000130⟩,
      ⟨0, 4, extendPacket0 0x11cb11cb00000000⟩,
      ⟨0, 5, extendPacket0 0x625⟩,
      ⟨1, 2, extendPacket0 0x151215122590034e⟩,
      ⟨1, 3, extendPacket0 0x1055105500000130⟩,
      ⟨1, 4, extendPacket0 0x142e142e00000000⟩,
      ⟨1, 5, extendPacket0 0x65b065b00000000⟩,
      ⟨2, 3, extendPacket0 0x547054700000000⟩,
      ⟨2, 4, extendPacket0 0x547054700000000⟩,
      ⟨2, 5, extendPacket0 0x31c031c00000625⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 286 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 286 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 286 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_286
