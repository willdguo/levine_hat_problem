import Levine.ChartWalshData.SignedPivot4_3856Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3856

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3856 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3856 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3856


namespace Levine.ChartWalshPrice.SignedPivot4_3856

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3856


namespace Levine.ChartWalshPrice.SignedPivot4_3856

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3856 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3856


namespace Levine.ChartWalshPrice.SignedPivot4_3856

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3856 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x330032], 7, ![
    ⟨extendPacket0 0x1100b1, extendPacket0 0x55414d21⟩,
    ⟨extendPacket0 0x340034, extendPacket0 0x78087808⟩,
    ⟨extendPacket0 0x480048, extendPacket0 0x79807980⟩,
    ⟨extendPacket0 0x620062, extendPacket0 0x60026002⟩,
    ⟨extendPacket0 0x300030, extendPacket0 0x700070⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x6000600⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x18041804⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1a001a, extendPacket0 0x1c001c, extendPacket0 0x198008a2⟩,
      ⟨extendPacket0 0x80008, extendPacket0 0x240024, extendPacket0 0x2a802a80⟩,
      ⟨extendPacket0 0x190012, extendPacket0 0x250038, extendPacket0 0x2a802222⟩,
      ⟨extendPacket0 0x16001a, extendPacket0 0x2a001c, extendPacket0 0xa0a0000⟩,
      ⟨extendPacket0 0x7001a, extendPacket0 0x2b001c, extendPacket0 0x3030000⟩,
      ⟨extendPacket0 0x1d001a, extendPacket0 0x37001c, extendPacket0 0x10890000⟩], [
      ⟨0, 1, extendPacket0 0x110c0000⟩,
      ⟨0, 2, extendPacket0 0x90d0630⟩,
      ⟨0, 3, extendPacket0 0x210b0e8c⟩,
      ⟨0, 4, extendPacket0 0x1810780⟩,
      ⟨0, 5, extendPacket0 0x1b0⟩,
      ⟨1, 2, extendPacket0 0x88c0000⟩,
      ⟨1, 3, extendPacket0 0x108d0000⟩,
      ⟨1, 4, extendPacket0 0x88c2807⟩,
      ⟨1, 5, extendPacket0 0x18012807⟩,
      ⟨2, 3, extendPacket0 0x181208a⟩,
      ⟨2, 4, extendPacket0 0x181⟩,
      ⟨2, 5, extendPacket0 0x1810780⟩,
      ⟨3, 5, extendPacket0 0x268b⟩,
      ⟨4, 5, extendPacket0 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x110034, extendPacket0 0x10002, extendPacket0 0x55007800⟩,
      ⟨extendPacket0 0x480005, extendPacket0 0x40043, extendPacket0 0x19802805⟩,
      ⟨extendPacket0 0x47004d, extendPacket0 0xb0047, extendPacket0 0x48035005⟩,
      ⟨extendPacket0 0xf0034, extendPacket0 0xf0002, extendPacket0 0x4830000⟩], [
      ⟨0, 1, extendPacket0 0x7803006⟩,
      ⟨0, 2, extendPacket0 0x1f815007⟩,
      ⟨0, 3, extendPacket0 0x168c0000⟩,
      ⟨0, 6, extendPacket0 0x1980⟩,
      ⟨1, 2, extendPacket0 0x29871801⟩,
      ⟨1, 3, extendPacket0 0x78000000⟩,
      ⟨1, 6, extendPacket0 0x7800⟩,
      ⟨2, 3, extendPacket0 0x208a0000⟩,
      ⟨2, 6, extendPacket0 0x90c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a001e, extendPacket0 0xc000e, extendPacket0 0x1980208a⟩,
      ⟨extendPacket0 0x1e00aa, extendPacket0 0xe004c, extendPacket0 0x208a0186⟩,
      ⟨extendPacket0 0x150045, extendPacket0 0x130063, extendPacket0 0x909210c⟩,
      ⟨extendPacket0 0x43001e, extendPacket0 0x19000e, extendPacket0 0x30030000⟩], [
      ⟨0, 1, extendPacket0 0x90d390a⟩,
      ⟨0, 2, extendPacket0 0x110c090c⟩,
      ⟨0, 3, extendPacket0 0x3007090c⟩,
      ⟨0, 4, extendPacket0 0x110c0000⟩,
      ⟨0, 5, extendPacket0 0x90c⟩,
      ⟨0, 6, extendPacket0 0x108c⟩,
      ⟨1, 2, extendPacket0 0x88c208a⟩,
      ⟨1, 3, extendPacket0 0x388b208a⟩,
      ⟨1, 4, extendPacket0 0x88c0000⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨1, 6, extendPacket0 0x88d⟩,
      ⟨2, 3, extendPacket0 0x210b0000⟩,
      ⟨2, 6, extendPacket0 0x88d⟩,
      ⟨3, 4, extendPacket0 0x208a0000⟩,
      ⟨3, 6, extendPacket0 0x2807⟩,
      ⟨5, 6, extendPacket0 0x88d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x340004, extendPacket0 0x20012, extendPacket0 0x78000078⟩,
      ⟨extendPacket0 0xb004c, extendPacket0 0x1d0016, extendPacket0 0x48030078⟩,
      ⟨extendPacket0 0x4f0004, extendPacket0 0x2f0012, extendPacket0 0x30030000⟩], [
      ⟨0, 1, extendPacket0 0x48071980⟩,
      ⟨0, 2, extendPacket0 0x50061830⟩,
      ⟨0, 3, extendPacket0 0x708c0000⟩,
      ⟨0, 4, extendPacket0 0x408b0000⟩,
      ⟨0, 5, extendPacket0 0x108d0000⟩,
      ⟨1, 2, extendPacket0 0x2806090c⟩,
      ⟨1, 3, extendPacket0 0x28060000⟩,
      ⟨1, 4, extendPacket0 0x28060000⟩,
      ⟨2, 4, extendPacket0 0x50⟩,
      ⟨3, 4, extendPacket0 0x208a0000⟩,
      ⟨3, 5, extendPacket0 0x208a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x40044, extendPacket0 0x120032, extendPacket0 0x780078⟩,
      ⟨extendPacket0 0x4c000c, extendPacket0 0x160036, extendPacket0 0x780078⟩], [
      ⟨0, 1, extendPacket0 0x19801980⟩,
      ⟨0, 2, extendPacket0 0x18501830⟩,
      ⟨1, 2, extendPacket0 0x110c090c⟩,
      ⟨2, 4, extendPacket0 0x300050⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x440001, extendPacket0 0x320051, extendPacket0 0x780055⟩,
      ⟨extendPacket0 0xc0049, extendPacket0 0x360055, extendPacket0 0x780055⟩], [
      ⟨0, 1, extendPacket0 0x19800000⟩,
      ⟨0, 2, extendPacket0 0x18501801⟩,
      ⟨0, 6, extendPacket0 0x1980⟩,
      ⟨1, 2, extendPacket0 0x110c0000⟩,
      ⟨2, 4, extendPacket0 0x300050⟩,
      ⟨2, 6, extendPacket0 0x90c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3001b, extendPacket0 0x39004d, extendPacket0 0x330483⟩,
      ⟨extendPacket0 0x4b001f, extendPacket0 0x3d005f, extendPacket0 0x330483⟩], [
      ⟨0, 1, extendPacket0 0x78006781⟩,
      ⟨0, 2, extendPacket0 0x18010000⟩,
      ⟨0, 3, extendPacket0 0x6180688c⟩,
      ⟨0, 4, extendPacket0 0xf0d⟩,
      ⟨1, 2, extendPacket0 0x30070181⟩,
      ⟨1, 3, extendPacket0 0x60014806⟩,
      ⟨1, 4, extendPacket0 0x2807⟩,
      ⟨2, 3, extendPacket0 0x210b0000⟩,
      ⟨2, 4, extendPacket0 0x300181⟩,
      ⟨3, 4, extendPacket0 0x208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3856
