import Levine.ChartWalshData.SignedPivot3_1310Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x4e004e004c0032], 6, ![
    ⟨extendPacket3 0x11001100110071, extendPacket3 0x5501550155010421⟩,
    ⟨extendPacket3 0x2a002a00220034, extendPacket3 0x18c218c267427908⟩,
    ⟨extendPacket3 0x3c003c003c0008, extendPacket3 0x688068806887f80⟩,
    ⟨extendPacket3 0x48004800480022, extendPacket3 0x2f842f842f846742⟩,
    ⟨extendPacket3 0x58005800580030, extendPacket3 0x2fd02fd02fd00170⟩,
    ⟨extendPacket3 0x68006800680040, extendPacket3 0x2ea02ea02ea05004⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2a002a00110008, extendPacket3 0x2000200010004, extendPacket3 0x10c210c255000780⟩,
      ⟨extendPacket3 0x740074000f004d, extendPacket3 0xc000c00070007, extendPacket3 0x210c210c140a02a8⟩,
      ⟨extendPacket3 0x6000600740041, extendPacket3 0x1e001e000c0011, extendPacket3 0x18061806210c0550⟩,
      ⟨extendPacket3 0x5400540002000c, extendPacket3 0x240024002a0016, extendPacket3 0x2828282860060078⟩,
      ⟨extendPacket3 0xa000a00110008, extendPacket3 0x2a002a00010004, extendPacket3 0x1e001e000000000⟩], [
      ⟨0, 1, extendPacket3 0x5002019a⟩,
      ⟨0, 2, extendPacket3 0x11aa07aa⟩,
      ⟨0, 3, extendPacket3 0x41a801c8⟩,
      ⟨0, 4, extendPacket3 0x4b2⟩,
      ⟨0, 5, extendPacket3 0x41140000⟩,
      ⟨1, 2, extendPacket3 0x10031003268b0282⟩,
      ⟨1, 3, extendPacket3 0x199e199e023e0940⟩,
      ⟨1, 4, extendPacket3 0x188b188b0000019a⟩,
      ⟨1, 5, extendPacket3 0x8640864208a0000⟩,
      ⟨2, 3, extendPacket3 0x1ab01ab023e0940⟩,
      ⟨2, 4, extendPacket3 0x31⟩,
      ⟨2, 5, extendPacket3 0xbe00be00000000⟩,
      ⟨3, 4, extendPacket3 0xec00ec00000000⟩,
      ⟨3, 5, extendPacket3 0x2121212101170000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x110011007a0004, extendPacket3 0x1000100120012, extendPacket3 0x5500550040922828⟩,
      ⟨extendPacket3 0x70007000e0005, extendPacket3 0x70007001e0023, extendPacket3 0x4141414161802828⟩,
      ⟨extendPacket3 0x1000100030004, extendPacket3 0x19001900330012, extendPacket3 0x1441144121120000⟩], [
      ⟨0, 1, extendPacket3 0x40ed40ed225a2d2a⟩,
      ⟨0, 2, extendPacket3 0x5117511743960000⟩,
      ⟨0, 3, extendPacket3 0x483048341a801c8⟩,
      ⟨0, 4, extendPacket3 0x46f046f005204e0⟩,
      ⟨0, 5, extendPacket3 0x4b2⟩,
      ⟨1, 2, extendPacket3 0x1051105122b40601⟩,
      ⟨1, 3, extendPacket3 0x1051105122080b90⟩,
      ⟨1, 4, extendPacket3 0x11441144000029a9⟩,
      ⟨1, 5, extendPacket3 0x21cf2998⟩,
      ⟨2, 3, extendPacket3 0x2820940⟩,
      ⟨2, 4, extendPacket3 0x54b⟩,
      ⟨2, 5, extendPacket3 0x519⟩,
      ⟨4, 5, extendPacket3 0x520000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd000d00010001, extendPacket3 0x2d002d00190031, extendPacket3 0x40a140a150050055⟩,
      ⟨extendPacket3 0xb000b000d0009, extendPacket3 0x330033002d0035, extendPacket3 0x40a140a150050055⟩], [
      ⟨0, 1, extendPacket3 0x4001400107440000⟩,
      ⟨0, 2, extendPacket3 0x4001400156030031⟩,
      ⟨0, 3, extendPacket3 0x4001400100000000⟩,
      ⟨0, 4, extendPacket3 0x4001400151470000⟩,
      ⟨0, 5, extendPacket3 0x1116111651150000⟩,
      ⟨1, 2, extendPacket3 0xab40ab405941116⟩,
      ⟨1, 3, extendPacket3 0x2d05910⟩,
      ⟨1, 4, extendPacket3 0x3290000⟩,
      ⟨1, 5, extendPacket3 0x126d126d00005002⟩,
      ⟨2, 3, extendPacket3 0x3950940⟩,
      ⟨2, 4, extendPacket3 0x2820031⟩,
      ⟨2, 5, extendPacket3 0x836083600001116⟩,
      ⟨3, 4, extendPacket3 0xee0000⟩,
      ⟨3, 5, extendPacket3 0x1ab01ab01175198⟩,
      ⟨4, 5, extendPacket3 0xec00ec00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xc000c002d0074, extendPacket3 0x34003400050022, extendPacket3 0x61806181089210c⟩,
      ⟨extendPacket3 0x3b003b0048000d, extendPacket3 0x3000300080027, extendPacket3 0x480348032d005005⟩,
      ⟨extendPacket3 0x730073007b0034, extendPacket3 0xb000b000b0002, extendPacket3 0x6006600619807800⟩,
      ⟨extendPacket3 0x4f004f00650045, extendPacket3 0xf000f000d0003, extendPacket3 0x2409240924090909⟩,
      ⟨extendPacket3 0x720072002d0074, extendPacket3 0x12001200050022, extendPacket3 0x1212121200000000⟩,
      ⟨extendPacket3 0x3a003a002d0074, extendPacket3 0x1a001a00050022, extendPacket3 0x1806180600000000⟩], [
      ⟨0, 1, extendPacket3 0xd4c0d4c3120499c⟩,
      ⟨0, 2, extendPacket3 0x10bd10bd14820031⟩,
      ⟨0, 3, extendPacket3 0x543f543f18890000⟩,
      ⟨0, 4, extendPacket3 0x146c146c00000000⟩,
      ⟨0, 5, extendPacket3 0x148014800000140f⟩,
      ⟨1, 2, extendPacket3 0x1a091a0921214114⟩,
      ⟨1, 3, extendPacket3 0x971097108885910⟩,
      ⟨1, 4, extendPacket3 0x1835183500000000⟩,
      ⟨1, 5, extendPacket3 0x105110510000208a⟩,
      ⟨2, 3, extendPacket3 0x208a208a01ab0940⟩,
      ⟨2, 4, extendPacket3 0xbe00be00000063⟩,
      ⟨2, 5, extendPacket3 0xa0a0a0a0000140f⟩,
      ⟨3, 4, extendPacket3 0xec00ec00000000⟩,
      ⟨3, 5, extendPacket3 0x5198⟩,
      ⟨4, 5, extendPacket3 0x52005200000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x2d002d000c0079, extendPacket3 0x5000500340005, extendPacket3 0x1089108903482a80⟩,
      ⟨extendPacket3 0x16001600220016, extendPacket3 0x600060002000a, extendPacket3 0x140a140a42420a0a⟩,
      ⟨extendPacket3 0x480048001e001e, extendPacket3 0x800080006000e, extendPacket3 0x2a802a80410a208a⟩,
      ⟨extendPacket3 0x620062000c0079, extendPacket3 0xa000a00340005, extendPacket3 0x606060600000000⟩,
      ⟨extendPacket3 0x650065000c0079, extendPacket3 0xd000d00340005, extendPacket3 0x2805280500000000⟩], [
      ⟨0, 1, extendPacket3 0x1c081c0800002802⟩,
      ⟨0, 2, extendPacket3 0x143e143e41140282⟩,
      ⟨0, 3, extendPacket3 0x24b724b700000000⟩,
      ⟨1, 2, extendPacket3 0x1e8a1e8a023e0888⟩,
      ⟨1, 3, extendPacket3 0xbe00be00002a80⟩,
      ⟨1, 4, extendPacket3 0x1450000⟩,
      ⟨1, 5, extendPacket3 0x1450000⟩,
      ⟨2, 3, extendPacket3 0x2034203409230282⟩,
      ⟨2, 4, extendPacket3 0x26c0000⟩,
      ⟨2, 5, extendPacket3 0xa0a0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x49004900470022, extendPacket3 0x110011000f0008, extendPacket3 0x221122110a414242⟩,
      ⟨extendPacket3 0x4e004e00490075, extendPacket3 0x16001600110013, extendPacket3 0x211221120a414848⟩,
      ⟨extendPacket3 0x17001700470026, extendPacket3 0x1f001f000f001a, extendPacket3 0x303030300000a0a⟩], [
      ⟨0, 1, extendPacket3 0x1470147046d4d2e⟩,
      ⟨0, 2, extendPacket3 0x115011504830528⟩,
      ⟨0, 3, extendPacket3 0x2121212101ab04e0⟩,
      ⟨0, 4, extendPacket3 0x52005201450000⟩,
      ⟨1, 2, extendPacket3 0x2d002d007440601⟩,
      ⟨1, 3, extendPacket3 0x208a208a097149ce⟩,
      ⟨1, 4, extendPacket3 0x115011501454125⟩,
      ⟨2, 3, extendPacket3 0x23a323a30ba10519⟩,
      ⟨2, 4, extendPacket3 0x52005202820329⟩,
      ⟨3, 4, extendPacket3 0x8880063⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x640064006b0067, extendPacket3 0x1400140013000b, extendPacket3 0x285028500c12004b⟩,
      ⟨extendPacket3 0x2b002b0046006f, extendPacket3 0x1b001b0016000f, extendPacket3 0xc120c120c12004b⟩,
      ⟨extendPacket3 0x420042006b0067, extendPacket3 0x2200220013000b, extendPacket3 0x2442244200000000⟩], [
      ⟨0, 1, extendPacket3 0xd1e0d1e00520000⟩,
      ⟨0, 2, extendPacket3 0x1116111605940031⟩,
      ⟨0, 3, extendPacket3 0x1480148008880000⟩,
      ⟨0, 4, extendPacket3 0x143e143e00520000⟩,
      ⟨0, 5, extendPacket3 0x1480148000000000⟩,
      ⟨1, 2, extendPacket3 0x1e341e3400520318⟩,
      ⟨1, 3, extendPacket3 0x3853385300000b90⟩,
      ⟨1, 4, extendPacket3 0x11fa11fa00000000⟩,
      ⟨1, 5, extendPacket3 0x12d312d300000000⟩,
      ⟨2, 3, extendPacket3 0x2121212109230912⟩,
      ⟨2, 4, extendPacket3 0x52005200520063⟩,
      ⟨3, 4, extendPacket3 0x20d820d800000000⟩,
      ⟨3, 5, extendPacket3 0x208a208a00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1310 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310
