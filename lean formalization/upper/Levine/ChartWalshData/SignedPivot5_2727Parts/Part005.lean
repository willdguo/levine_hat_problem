import Levine.ChartWalshData.SignedPivot5_2727Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2727 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2727 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x1b301b301d2005201e200c200e300c2, 0x1d401d4006500340195019501950195, 0x179017900a900a800b9002901580179], 6, ![
    ⟨extendPacket0 0x1310131013101f10011001901910011, extendPacket0 0x436143614361422155412ac142415541⟩,
    ⟨extendPacket0 0x1a201a20102004200d001c001c001c0, extendPacket0 0x71427142706266220154174417441744⟩,
    ⟨extendPacket0 0x34003400e0010001a2003c00220034, extendPacket0 0x7848784801641604714207c866427848⟩,
    ⟨extendPacket0 0xe000e00054005401e001aa006801a2, extendPacket0 0x16401647828782817600ec27fe07142⟩,
    ⟨extendPacket0 0x1100110011000f000a4011001b40110, extendPacket0 0x1610161016100170795816106f481610⟩,
    ⟨extendPacket0 0x188018801880188018801e8011001e8, extendPacket0 0x6880688068806880688068e0161068e0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x930093003300420011001900510011, extendPacket0 0x30003000300020001000100030001, extendPacket0 0x300330033003442255000a4155004141⟩,
      ⟨extendPacket0 0x3400340054005400c1003c00220034, extendPacket0 0x40004000800080003000400040004, extendPacket0 0x3048304878007800500504c866004848⟩,
      ⟨extendPacket0 0xa700a7006700a50053005600680047, extendPacket0 0x70007000b000d000d000e0008000f, extendPacket0 0x420942090909280503030a0a33000909⟩,
      ⟨extendPacket0 0x470047008700010092004f00510011, extendPacket0 0xf000f000f0015000e000f00030001, extendPacket0 0x3030303004b14140606048300000000⟩,
      ⟨extendPacket0 0x210021002100430011001900510011, extendPacket0 0x110011001100170001000100030001, extendPacket0 0x41414141414100330000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x7139713931fd663b549d0e8955624143⟩,
      ⟨0, 2, extendPacket0 0x418c418c40e3123025eb0a5342146829⟩,
      ⟨0, 3, extendPacket0 0x35903594906480307410a970250212d⟩,
      ⟨0, 4, extendPacket0 0x41c341c341c902072096000000000000⟩,
      ⟨1, 2, extendPacket0 0x30df30df408b268b006f00ab0451496b⟩,
      ⟨1, 3, extendPacket0 0x6a006a38370000024f05b911180000⟩,
      ⟨1, 4, extendPacket0 0x63a0000000000000000⟩,
      ⟨2, 3, extendPacket0 0x6818840000010c20450828⟩,
      ⟨2, 4, extendPacket0 0x100c0000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2727 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2727 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2727 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727
