import Levine.ChartWalshData.SignedPivot4_422Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 422 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 422 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xd600d600d600f600f2005600d50055, 0xa800a800a800a800a800a800a800a8], 6, ![
    ⟨extendPacket0 0x790079007900f100f100f100520052, extendPacket0 0x2ba12ba12ba164216421642167226722⟩,
    ⟨extendPacket0 0xda00da00da00da006c001200f100b1, extendPacket0 0x28a228a228a228a20688666264216561⟩,
    ⟨extendPacket0 0x9800980098009800da005000980050, extendPacket0 0x4f844f844f844f8428a201444f840144⟩,
    ⟨extendPacket0 0x280028002800e4009800a0002800a0, extendPacket0 0x7fb07fb07fb049084f8430307fb03030⟩,
    ⟨extendPacket0 0x6c006c006c00a000a000e4006c00e4, extendPacket0 0x6880688068830303030490806884908⟩,
    ⟨extendPacket0 0xc800c800c800c800c8008800c80088, extendPacket0 0x4ec04ec04ec04ec04ec04f804ec04f80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3b003b003b002b009d001200980002, extendPacket0 0x70007000700030003000200040005, extendPacket0 0x480348034803480302a842424c806060⟩,
      ⟨extendPacket0 0x8b008b008b0098002b0042008b00a0, extendPacket0 0xb000b000b000400050006000b0008, extendPacket0 0x330033003307800483060608913030⟩,
      ⟨extendPacket0 0x130013001300420005005100410011, extendPacket0 0xf000f000f0006000b0009000e000a, extendPacket0 0x2112211221126600002d441144115050⟩,
      ⟨extendPacket0 0x150015001500150042000100980002, extendPacket0 0x11001100110009000c000d00040005, extendPacket0 0x9090909090909090606005500000000⟩,
      ⟨extendPacket0 0x8d008d008d003e009d001200980002, extendPacket0 0x1500150015000a0003000200040005, extendPacket0 0x2d002d002d208a0000000000000000⟩,
      ⟨extendPacket0 0x2e002e002e002b009d001200980002, extendPacket0 0x160016001600030003000200040005, extendPacket0 0x60066006600600000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x9ae09ae09ae04830601440841414104⟩,
      ⟨0, 2, extendPacket0 0x4916491649166098048304c50c386161⟩,
      ⟨0, 3, extendPacket0 0x256925692569211f00fd440844d46124⟩,
      ⟨0, 4, extendPacket0 0x2dd22dd22dd200000000000000000000⟩,
      ⟨1, 2, extendPacket0 0xdf00df00df0bc0060102f70dc101ca⟩,
      ⟨1, 3, extendPacket0 0x1ca06cf0000000011da⟩,
      ⟨1, 4, extendPacket0 0x330033003300000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x3300330033094200ce007508bb0000⟩,
      ⟨2, 4, extendPacket0 0x408b408b408b00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x9800980098008b0047001300280013, extendPacket0 0x40004000400130007000f0008000f, extendPacket0 0x7800780078008914803030361800303⟩,
      ⟨extendPacket0 0x4200420042003800980007003e0007, extendPacket0 0x60006000600140008001300110013, extendPacket0 0x66006600660019804c80030361800303⟩,
      ⟨extendPacket0 0x28002800280013003d001300280013, extendPacket0 0x80008000800170013000f0008000f, extendPacket0 0x61806180618011111089000000000000⟩,
      ⟨extendPacket0 0x9800980098008b0016001300280013, extendPacket0 0x40004000400130016000f0008000f, extendPacket0 0x140a000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2384238423840c384408000000000348⟩,
      ⟨0, 2, extendPacket0 0x21ea21ea21ea01f94cb3408b0348037b⟩,
      ⟨0, 3, extendPacket0 0x21062106210600004408048360440282⟩,
      ⟨0, 4, extendPacket0 0x14661023003363d00bb6⟩,
      ⟨0, 5, extendPacket0 0x934⟩,
      ⟨1, 2, extendPacket0 0x45f145f145f10dc10888028200000033⟩,
      ⟨1, 3, extendPacket0 0x6470000018f⟩,
      ⟨1, 4, extendPacket0 0x10e5048302f700000033⟩,
      ⟨1, 5, extendPacket0 0x33e⟩,
      ⟨2, 3, extendPacket0 0x408b408b408b0000088801ca01ca0000⟩,
      ⟨2, 4, extendPacket0 0x4b01023414102820000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 422 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 422 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422
