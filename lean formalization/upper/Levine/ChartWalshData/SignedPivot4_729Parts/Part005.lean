import Levine.ChartWalshData.SignedPivot4_729Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 729 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_729


namespace Levine.ChartWalshPrice.SignedPivot4_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 729 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xb30034007200b1, 0x3c00bb00fd003e], 6, ![
    ⟨extendPacket0 0xf100390039007a, extendPacket0 0x40212a812a811882⟩,
    ⟨extendPacket0 0xe4007a00e400e4, extendPacket0 0x6d0818826d086d08⟩,
    ⟨extendPacket0 0xb200b8007a00f1, extendPacket0 0x72226bc418824021⟩,
    ⟨extendPacket0 0xd800e400b800d8, extendPacket0 0x6aa46d086bc46aa4⟩,
    ⟨extendPacket0 0x40008800600040, extendPacket0 0x1306b9001600130⟩,
    ⟨extendPacket0 0xa800c8008800a8, extendPacket0 0x6bc06aa06b906bc0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x15006c00390029, extendPacket0 0x300180001000c, extendPacket0 0x52806182a802805⟩,
      ⟨extendPacket0 0x6a000a0043002f, extendPacket0 0xc002600050017, extendPacket0 0x180608a230033003⟩,
      ⟨extendPacket0 0x4c002c00260006, extendPacket0 0x220028000e001b, extendPacket0 0x4c807801e001806⟩,
      ⟨extendPacket0 0x1a0015001f0029, extendPacket0 0x240029000f000c, extendPacket0 0x1980090904830000⟩,
      ⟨extendPacket0 0x26000300390029, extendPacket0 0x2e00330001000c, extendPacket0 0x606003300000000⟩,
      ⟨extendPacket0 0xc006c00390029, extendPacket0 0x3200180001000c, extendPacket0 0x660000000000000⟩], [
      ⟨0, 1, extendPacket0 0x40800b7072128c4⟩,
      ⟨0, 2, extendPacket0 0x407849a812801037⟩,
      ⟨0, 3, extendPacket0 0x4078083f0ba11037⟩,
      ⟨0, 4, extendPacket0 0x4120023500000888⟩,
      ⟨0, 5, extendPacket0 0x4a3600000000⟩,
      ⟨1, 2, extendPacket0 0x444701ab38974803⟩,
      ⟨1, 3, extendPacket0 0x4d970994000060c7⟩,
      ⟨1, 4, extendPacket0 0x444700b700006001⟩,
      ⟨1, 5, extendPacket0 0xd1c000000000000⟩,
      ⟨2, 3, extendPacket0 0x128000001002404d⟩,
      ⟨2, 4, extendPacket0 0x32900000000404d⟩,
      ⟨2, 5, extendPacket0 0x100201ab00000000⟩,
      ⟨3, 4, extendPacket0 0x1ab04bf000000c6⟩,
      ⟨3, 5, extendPacket0 0x370d9c00000000⟩,
      ⟨4, 5, extendPacket0 0xc400b700000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x290039001a0015, extendPacket0 0x9000100140006, extendPacket0 0x2852a8019800528⟩,
      ⟨extendPacket0 0x3004300230013, extendPacket0 0x1500030015001d, extendPacket0 0x303300333000330⟩,
      ⟨extendPacket0 0x2a00260005000c, extendPacket0 0x1c000e001b0032, extendPacket0 0x1861e0028050618⟩,
      ⟨extendPacket0 0x29001f00090015, extendPacket0 0x9000f00290006, extendPacket0 0x48302850000⟩], [
      ⟨0, 1, extendPacket0 0x6036308828954115⟩,
      ⟨0, 2, extendPacket0 0x223f0ba112804078⟩,
      ⟨0, 3, extendPacket0 0x42cd07212a800af9⟩,
      ⟨0, 4, extendPacket0 0x16f00000a9d08bd⟩,
      ⟨0, 5, extendPacket0 0xba10888⟩,
      ⟨1, 2, extendPacket0 0x914132b28954528⟩,
      ⟨1, 3, extendPacket0 0x4120199600640b52⟩,
      ⟨1, 4, extendPacket0 0x9470d1e⟩,
      ⟨1, 5, extendPacket0 0x9234c0b⟩,
      ⟨2, 3, extendPacket0 0xace000000000282⟩,
      ⟨2, 4, extendPacket0 0x329000000000158⟩,
      ⟨2, 5, extendPacket0 0x40be⟩,
      ⟨3, 4, extendPacket0 0xc40000009700f3⟩,
      ⟨3, 5, extendPacket0 0x640282⟩,
      ⟨4, 5, extendPacket0 0x1cf0035⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x430009006c0023, extendPacket0 0x5001500220025, extendPacket0 0x30032a8006183300⟩,
      ⟨extendPacket0 0x1600160016000a, extendPacket0 0x16001a00260029, extendPacket0 0x12121e001e001980⟩,
      ⟨extendPacket0 0x19002f000c0019, extendPacket0 0x31001b00320034, extendPacket0 0x2211348001982a80⟩,
      ⟨extendPacket0 0x430009002a0023, extendPacket0 0x50015003c0025, extendPacket0 0x19800000⟩], [
      ⟨0, 1, extendPacket0 0x21163088000028c4⟩,
      ⟨0, 2, extendPacket0 0x70032a80220810c4⟩,
      ⟨0, 3, extendPacket0 0x282260000001280⟩,
      ⟨0, 4, extendPacket0 0x4117000000000000⟩,
      ⟨0, 5, extendPacket0 0x408b000000000000⟩,
      ⟨1, 2, extendPacket0 0x7b66032934800916⟩,
      ⟨1, 3, extendPacket0 0x994092309d0⟩,
      ⟨1, 4, extendPacket0 0x60360000081f2802⟩,
      ⟨1, 5, extendPacket0 0x6001000000000000⟩,
      ⟨2, 3, extendPacket0 0x888000011a90000⟩,
      ⟨2, 4, extendPacket0 0x115a000010950000⟩,
      ⟨2, 5, extendPacket0 0x2b5000000000000⟩,
      ⟨3, 4, extendPacket0 0x282⟩,
      ⟨4, 5, extendPacket0 0x37000000970000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_729


namespace Levine.ChartWalshPrice.SignedPivot4_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 729 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 729 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_729


namespace Levine.ChartWalshPrice.SignedPivot4_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 729 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_729
