import Levine.ChartWalshData.SignedPivot5_1077Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1077

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1077


namespace Levine.ChartWalshPrice.SignedPivot5_1077

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1077 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1077


namespace Levine.ChartWalshPrice.SignedPivot5_1077

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1077 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x1200120012001201f6017200120012, 0x179017901790179016a0018017800e8], 7, ![
    ⟨extendPacket0 0x1a401a401a401a401b101f901a100a1, extendPacket0 0x24282428242824280901758109055c05⟩,
    ⟨extendPacket0 0xa100a100a100a100d201a401a401a4, extendPacket0 0x5c055c055c055c056c22242824282428⟩,
    ⟨extendPacket0 0xd200d200d200d20058009a00d200d2, extendPacket0 0x6c226c226c226c227c8410a26c226c22⟩,
    ⟨extendPacket0 0x12001200120012001a4005801200160, extendPacket0 0x551055105510551024287c8455105610⟩,
    ⟨extendPacket0 0x480048004800480120012000480048, extendPacket0 0x7c807c807c807c80551055107c807c80⟩,
    ⟨extendPacket0 0x8000800080008000c80080008000c0, extendPacket0 0x94009400940094075c0094009400a40⟩,
    ⟨extendPacket0 0x1400140014001400140014001400100, extendPacket0 0x56005600560056005600560056005500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x13e013e013e013e008a005d0056013e, extendPacket0 0x1500150015001500060003000e0016, extendPacket0 0x208a208a208a208a10a450281818208a⟩,
      ⟨extendPacket0 0x3b003b003b003b013b013e013b005e, extendPacket0 0x16001600160016000700060015001e, extendPacket0 0x4830483048304831980348018064092⟩,
      ⟨extendPacket0 0x1e001e001e001e0015005800c90012, extendPacket0 0x1d001d001d001d0009000800190024, extendPacket0 0x410a410a410a410a09094c8020946060⟩,
      ⟨extendPacket0 0x21002100210021004d0005001e0004, extendPacket0 0x22002200220022000d000b001e002a, extendPacket0 0x4141414141414141002d2828208a0078⟩,
      ⟨extendPacket0 0x52005200520052008a005d0056013e, extendPacket0 0x2400240024002400060003000e0016, extendPacket0 0x24422442244224420000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x50025002500250020674434429325002⟩,
      ⟨0, 2, extendPacket0 0x159f3480017e0000⟩,
      ⟨0, 3, extendPacket0 0x13eb13eb13eb13eb09566b8a1a564408⟩,
      ⟨0, 4, extendPacket0 0x20a020a020a020a00000208a09924408⟩,
      ⟨0, 5, extendPacket0 0x20a020a020a020a00000000000004408⟩,
      ⟨1, 2, extendPacket0 0x42934293429342931c0d00002ed308e9⟩,
      ⟨1, 3, extendPacket0 0x4408440844084408067408e9157113eb⟩,
      ⟨1, 4, extendPacket0 0x42934293429342931305274108e92849⟩,
      ⟨1, 5, extendPacket0 0x43c343c343c343c300000000000022da⟩,
      ⟨2, 3, extendPacket0 0x2a002a002a002a065e0000017b0a93⟩,
      ⟨2, 4, extendPacket0 0x2a002a002a002a0000000006b00000⟩,
      ⟨2, 5, extendPacket0 0x17a017a017a017a0000000000000250⟩,
      ⟨3, 4, extendPacket0 0xf080f080f080f08000007cb155b059b⟩,
      ⟨3, 5, extendPacket0 0xf080f080f080f080000000000000d58⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5600560056005600c900c7000501c1, extendPacket0 0xd000d000d000d0015000700030009, extendPacket0 0x18181818181818182094410a2d000a14⟩,
      ⟨extendPacket0 0x1f601f601f601f60135013b01200016, extendPacket0 0x250025002500250019000d0008000e, extendPacket0 0x410a410a410a410a2828112255001818⟩,
      ⟨extendPacket0 0x4000400040004000e00430048002d, extendPacket0 0x29002900290029001e00150010001b, extendPacket0 0x4830483048304830001e30307800120c⟩,
      ⟨extendPacket0 0x1a001a001a001a001a001e000501c1, extendPacket0 0x340034003400340022001600030009, extendPacket0 0x112211221122112208a2601800000000⟩], [
      ⟨0, 1, extendPacket0 0x1a521a521a521a520000208a29323c6c⟩,
      ⟨0, 2, extendPacket0 0xe720e720e720e720fcc000009b81978⟩,
      ⟨0, 3, extendPacket0 0x7cb07cb07cb07cb097c140a0f080d58⟩,
      ⟨0, 4, extendPacket0 0x65e56980000311e⟩,
      ⟨0, 5, extendPacket0 0x69b069b069b069b0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x4a504a504a504a502e17008700000d58⟩,
      ⟨1, 3, extendPacket0 0x5f0a5f0a5f0a5f0a263a000000001670⟩,
      ⟨1, 4, extendPacket0 0x140a140a140a140a0e73017b26100d58⟩,
      ⟨1, 5, extendPacket0 0x1b021b021b021b020eb7000000000000⟩,
      ⟨2, 3, extendPacket0 0x6b106b106b106b1065e002a4b0005b1⟩,
      ⟨2, 4, extendPacket0 0x2a002a002a002a07cb00004a510000⟩,
      ⟨2, 5, extendPacket0 0x69a000000000000⟩,
      ⟨3, 4, extendPacket0 0xf080f080f080f08015107cb140a0f08⟩,
      ⟨3, 5, extendPacket0 0x69b069b069b069b0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1200120012001200058001b00530048, extendPacket0 0x80008000800080004001d000d0010, extendPacket0 0x55005500550055003480480330034c80⟩,
      ⟨extendPacket0 0x2500250025002500430047004d003b, extendPacket0 0xb000b000b000b0013002700130015, extendPacket0 0x2d002d002d002d003003480310894c80⟩,
      ⟨extendPacket0 0x48004800480048001b001b013e0048, extendPacket0 0x100010001000100017001d00160010, extendPacket0 0x780078007800780004830000208a0000⟩], [
      ⟨0, 1, extendPacket0 0x2ed22ed22ed22ed2261043c321db2dd2⟩,
      ⟨0, 2, extendPacket0 0x13c1000008c34950⟩,
      ⟨0, 3, extendPacket0 0x27412741274127410000455908c30000⟩,
      ⟨0, 4, extendPacket0 0x26112611261126110000448f08c3208a⟩,
      ⟨0, 5, extendPacket0 0x448f00000000⟩,
      ⟨1, 2, extendPacket0 0x208a0087069a0000⟩,
      ⟨1, 3, extendPacket0 0x5f0a5f0a5f0a5f0a00000e7333610000⟩,
      ⟨1, 4, extendPacket0 0x5e5a5e5a5e5a5e5a3444076626100d72⟩,
      ⟨1, 5, extendPacket0 0x63700000000⟩,
      ⟨2, 3, extendPacket0 0x2a1ce30000⟩,
      ⟨2, 4, extendPacket0 0x13c1002a08c305b1⟩,
      ⟨2, 5, extendPacket0 0x2a00000000⟩,
      ⟨3, 4, extendPacket0 0x8c3140a0000⟩,
      ⟨3, 5, extendPacket0 0x99200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1077


namespace Levine.ChartWalshPrice.SignedPivot5_1077

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1077 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1077 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1077
