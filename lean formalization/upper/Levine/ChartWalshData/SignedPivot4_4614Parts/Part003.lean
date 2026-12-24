import Levine.ChartWalshData.SignedPivot4_4614Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4614


namespace Levine.ChartWalshPrice.SignedPivot4_4614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4614 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4614


namespace Levine.ChartWalshPrice.SignedPivot4_4614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4614 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x1800180014005b], 7, ![
    ⟨extendPacket0 0x59005900f50031, extendPacket0 0x2081208142195401⟩,
    ⟨extendPacket0 0xba00ba001600a4, extendPacket0 0x7c927c921e0a1d18⟩,
    ⟨extendPacket0 0xc400c4006800b2, extendPacket0 0x1618161874800312⟩,
    ⟨extendPacket0 0x78007800d40070, extendPacket0 0x74947494160c0b14⟩,
    ⟨extendPacket0 0x40004000400020, extendPacket0 0xa400a400a400140⟩,
    ⟨extendPacket0 0x60006000600068, extendPacket0 0xb000b000b007480⟩,
    ⟨extendPacket0 0x80008000800080, extendPacket0 0x6420642064206420⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc400c4001600e5, extendPacket0 0x400040002000b, extendPacket0 0x6180618140a4209⟩,
      ⟨extendPacket0 0xe500e500680007, extendPacket0 0xd000d00040017, extendPacket0 0x4209420934804803⟩,
      ⟨extendPacket0 0x1000100080029, extendPacket0 0x39003900240029, extendPacket0 0x5005500561800a14⟩,
      ⟨extendPacket0 0x260026001e002e, extendPacket0 0x3e003e0026003e, extendPacket0 0x1e001e410a001e⟩,
      ⟨extendPacket0 0x1d001d001600e5, extendPacket0 0x4500450002000b, extendPacket0 0x1089108900000000⟩,
      ⟨extendPacket0 0x1b001b001600e5, extendPacket0 0x4b004b0002000b, extendPacket0 0x483048300000000⟩], [
      ⟨0, 1, extendPacket0 0x4b704b74aa4001e⟩,
      ⟨0, 2, extendPacket0 0x23f623f6000040bf⟩,
      ⟨0, 3, extendPacket0 0x870087000040bf⟩,
      ⟨0, 4, extendPacket0 0x870087000040a1⟩,
      ⟨0, 5, extendPacket0 0x8700870a0a0000⟩,
      ⟨1, 2, extendPacket0 0x50af50af142f080c⟩,
      ⟨1, 3, extendPacket0 0x1d7c1d7c00000a14⟩,
      ⟨1, 4, extendPacket0 0x50af50af0000080c⟩,
      ⟨1, 5, extendPacket0 0x50af50af0347080c⟩,
      ⟨1, 6, extendPacket0 0x100e100e00000000⟩,
      ⟨2, 3, extendPacket0 0x8700870000001e⟩,
      ⟨2, 4, extendPacket0 0x1e001e00000000⟩,
      ⟨2, 5, extendPacket0 0x1e001e20a00206⟩,
      ⟨2, 6, extendPacket0 0x2409240900000000⟩,
      ⟨3, 4, extendPacket0 0xa0a0a0a0000001e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x21002100d40027, extendPacket0 0x9000900080007, extendPacket0 0x50055005120c0a0a⟩,
      ⟨extendPacket0 0x6000600560050, extendPacket0 0xe000e00120018, extendPacket0 0x18061806140a0a14⟩,
      ⟨extendPacket0 0x190019001f000e, extendPacket0 0x110011001f002e, extendPacket0 0xa410a410483001e⟩,
      ⟨extendPacket0 0x47004700290027, extendPacket0 0x270027002d0007, extendPacket0 0x410a410a02850000⟩,
      ⟨extendPacket0 0x7000700d40027, extendPacket0 0x37003700080007, extendPacket0 0x348034800000000⟩], [
      ⟨0, 1, extendPacket0 0x3dc23dc2000f080c⟩,
      ⟨0, 2, extendPacket0 0x20a020a003480206⟩,
      ⟨0, 3, extendPacket0 0x87008707ee0000⟩,
      ⟨0, 4, extendPacket0 0x8700870a050000⟩,
      ⟨0, 5, extendPacket0 0xa050000⟩,
      ⟨0, 6, extendPacket0 0x248e248e00000000⟩,
      ⟨1, 2, extendPacket0 0x5e955e9504a60a14⟩,
      ⟨1, 3, extendPacket0 0x40bf40bf1d62080c⟩,
      ⟨1, 4, extendPacket0 0x9c509c514200812⟩,
      ⟨1, 5, extendPacket0 0x4026402604a9001e⟩,
      ⟨1, 6, extendPacket0 0x2490249000000000⟩,
      ⟨2, 3, extendPacket0 0x3560356000f0206⟩,
      ⟨2, 4, extendPacket0 0x348034804a60218⟩,
      ⟨2, 5, extendPacket0 0x4a6001e⟩,
      ⟨2, 6, extendPacket0 0x2417241700000000⟩,
      ⟨3, 4, extendPacket0 0xa0a0a0a0a0a001e⟩,
      ⟨3, 5, extendPacket0 0xf001e⟩,
      ⟨4, 5, extendPacket0 0x348034800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x27002700210016, extendPacket0 0x7000700090006, extendPacket0 0x4209420950051e00⟩,
      ⟨extendPacket0 0x1f001f00280018, extendPacket0 0x1f001f00140028, extendPacket0 0x483048352801e00⟩,
      ⟨extendPacket0 0x1e001e00090016, extendPacket0 0x260026001d0006, extendPacket0 0x410a410a02850000⟩,
      ⟨extendPacket0 0x18001800210016, extendPacket0 0x28002800090006, extendPacket0 0x780078000000000⟩], [
      ⟨0, 1, extendPacket0 0x4416441614201420⟩,
      ⟨0, 2, extendPacket0 0x348034840a11420⟩,
      ⟨0, 3, extendPacket0 0x99009947401420⟩,
      ⟨0, 4, extendPacket0 0x87008740a10000⟩,
      ⟨0, 5, extendPacket0 0x1420⟩,
      ⟨1, 2, extendPacket0 0x430043014200a14⟩,
      ⟨1, 3, extendPacket0 0x9db09db14200812⟩,
      ⟨1, 4, extendPacket0 0x42e042e10890000⟩,
      ⟨1, 5, extendPacket0 0x47c747c700000812⟩,
      ⟨2, 3, extendPacket0 0x3d103d104a60218⟩,
      ⟨2, 5, extendPacket0 0x348034800000218⟩,
      ⟨3, 4, extendPacket0 0xa0a0a0a000f0000⟩,
      ⟨3, 5, extendPacket0 0x348034800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4614


namespace Levine.ChartWalshPrice.SignedPivot4_4614

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4614 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4614 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4614
