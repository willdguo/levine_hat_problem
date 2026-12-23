import Levine.ChartWalshData.SignedPivot3_563Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 563 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 563 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 7 3 [0x140077007100120014003300320033, 0xa0018001e0014007b003900340035], 5, ![
    ⟨extendPacket0 0x210019006a00210021003400710011, extendPacket0 0x54112ac13ac654115411792876615541⟩,
    ⟨extendPacket0 0x4a0042005400080042001100080008, extendPacket0 0x3b8244025a087f80440255417f807f80⟩,
    ⟨extendPacket0 0x20007c001900160028002a00160016, extendPacket0 0x14424cc2ac11e0a7ec418a21e0a1e0a⟩,
    ⟨extendPacket0 0x540038003800200054003000300030, extendPacket0 0x5a087ed07ed001445a08015001500150⟩,
    ⟨extendPacket0 0x600060006000600060004000400040, extendPacket0 0x23202320232023202320226422642264⟩], [
    ⟨16, [
      ⟨extendPacket0 0x210019001900080009001100080008, extendPacket0 0x10001000400020005000200020002, extendPacket0 0x44112a802a8052802a80144107800780⟩,
      ⟨extendPacket0 0x10006000600010016002a00170007, extendPacket0 0x5000e000b0009000a0004001d0005, extendPacket0 0x500506061e0055001e0008a203030303⟩,
      ⟨extendPacket0 0x1f001f001f0017001f000f001f000f, extendPacket0 0xf000f000f000d000f0007001f0007, extendPacket0 0x4830483048303030483048304830483⟩,
      ⟨extendPacket0 0x2a00050013001f0003000400080008, extendPacket0 0x1200150015000f0013000900020002, extendPacket0 0x8a22805300304833003186000000000⟩,
      ⟨extendPacket0 0xb0019001900080009001100080008, extendPacket0 0x130001000400020005000200020002, extendPacket0 0x330000000000000000000000000000⟩,
      ⟨extendPacket0 0xa0019001900080009001100080008, extendPacket0 0x160001000400020005000200020002, extendPacket0 0x18060000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x549006e77a825481440815130be50191⟩,
      ⟨0, 2, extendPacket0 0x452e0ef6084846a0180108a62c840794⟩,
      ⟨0, 3, extendPacket0 0x40106e75ae250024223196306040000⟩,
      ⟨0, 4, extendPacket0 0x13708113a5a0000100d000000000000⟩,
      ⟨1, 2, extendPacket0 0xb840055122143872cab048323920286⟩,
      ⟨1, 3, extendPacket0 0x43870000000002a24223014c01c50000⟩,
      ⟨1, 4, extendPacket0 0x1b8f00002a1300000407000007b10000⟩,
      ⟨2, 3, extendPacket0 0x2640443000038a1000000000000⟩,
      ⟨2, 4, extendPacket0 0x30c2204005300002e03000000000000⟩,
      ⟨3, 4, extendPacket0 0xb060000000000002a04000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x1e0021002100210015001500160038, extendPacket0 0xa0009000c00010019000b0004000a, extendPacket0 0x618044114411441128282121140a5280⟩,
      ⟨extendPacket0 0x40001c000a0009001c001a001e0026, extendPacket0 0x1400140011000b001c000c0006000c, extendPacket0 0x224402a80066089102a81122410a1212⟩,
      ⟨extendPacket0 0x15001a000c00370028003f0049002e, extendPacket0 0x19001a001a00050004000f000b000e, extendPacket0 0x9091980007848032a80300308914092⟩,
      ⟨extendPacket0 0x1400030015003f0015001500010038, extendPacket0 0x1c001b001e00070019000b0019000a, extendPacket0 0x48483333240904830000000011110000⟩,
      ⟨extendPacket0 0x4b0065003e00210015001500670038, extendPacket0 0x70005000300010019000b0005000a, extendPacket0 0x2850c0c600600000000000048480000⟩,
      ⟨extendPacket0 0x1e003e0021002100150015006f0038, extendPacket0 0xa0006000c00010019000b0007000a, extendPacket0 0x6006000000000000000004c80000⟩], [
      ⟨0, 1, extendPacket0 0x1aa948c342760630000011124e771250⟩,
      ⟨0, 2, extendPacket0 0x412f2cfe220846a02828202238845284⟩,
      ⟨0, 3, extendPacket0 0x100b3ce220600011022c000013e40000⟩,
      ⟨0, 4, extendPacket0 0x40092b35282e0000022c000012510000⟩,
      ⟨1, 2, extendPacket0 0x298c4047523908820000013729970286⟩,
      ⟨1, 3, extendPacket0 0x7184401246330882000000000b950055⟩,
      ⟨1, 4, extendPacket0 0x220806270a2000000000000003320000⟩,
      ⟨2, 3, extendPacket0 0x3480443101a00000888000000000000⟩,
      ⟨2, 4, extendPacket0 0x30c062b0053000020a0000000000000⟩,
      ⟨3, 4, extendPacket0 0x231067800002a04000000700000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 563 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 563 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 563 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563
