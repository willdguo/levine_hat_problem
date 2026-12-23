import Levine.ChartWalshData.SignedPivot3_1166Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x14006a0019001b], 6, ![
    ⟨extendPacket2 0x410049007a0049, extendPacket2 0x7d01028130c20281⟩,
    ⟨extendPacket2 0x22003c003c003c, extendPacket2 0x6722068806880688⟩,
    ⟨extendPacket2 0x8007a00490072, extendPacket2 0x7f8030c202814f42⟩,
    ⟨extendPacket2 0x20002800200020, extendPacket2 0x1447ec401440144⟩,
    ⟨extendPacket2 0x34006000600060, extendPacket2 0x7908291029102910⟩,
    ⟨extendPacket2 0x60005800580058, extendPacket2 0x291057e057e057e0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a0014007a0015, extendPacket2 0x6000a00010013, extendPacket2 0x8a2780010c22409⟩,
      ⟨extendPacket2 0x2001b001a0012, extendPacket2 0xa000d00110014, extendPacket2 0x2424048309422442⟩,
      ⟨extendPacket2 0xa001a00020009, extendPacket2 0xe001400290019, extendPacket2 0x1806198006600055⟩,
      ⟨extendPacket2 0x1400010004000e, extendPacket2 0x1800190032001e, extendPacket2 0x304805051860001e⟩,
      ⟨extendPacket2 0x1c000e00180015, extendPacket2 0x1c001e00380013, extendPacket2 0x4c8600607800000⟩], [
      ⟨0, 1, extendPacket2 0x3c0800001645022b⟩,
      ⟨0, 2, extendPacket2 0x140a00af000006a8⟩,
      ⟨0, 3, extendPacket2 0xc1a0814214000cf⟩,
      ⟨0, 4, extendPacket2 0x3012098b19cb2010⟩,
      ⟨0, 5, extendPacket2 0x11bd0000⟩,
      ⟨1, 2, extendPacket2 0x1bd1627000006ce⟩,
      ⟨1, 3, extendPacket2 0x6230814015200cf⟩,
      ⟨1, 4, extendPacket2 0xd8504830f252010⟩,
      ⟨1, 5, extendPacket2 0x660000⟩,
      ⟨2, 3, extendPacket2 0x2c65a9400000066⟩,
      ⟨2, 4, extendPacket2 0x19f31af00002010⟩,
      ⟨3, 4, extendPacket2 0x490021400000⟩,
      ⟨3, 5, extendPacket2 0xab0000⟩,
      ⟨4, 5, extendPacket2 0x9240000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x210011001c001b, extendPacket2 0x210021000a000d, extendPacket2 0x4411144103484c80⟩,
      ⟨extendPacket2 0x300700015002a, extendPacket2 0x23002800160024, extendPacket2 0x111109242d0008a2⟩,
      ⟨extendPacket2 0xb000500400016, extendPacket2 0x27002b00180026, extendPacket2 0x4c8005052850140a⟩,
      ⟨extendPacket2 0x15000400060044, extendPacket2 0x310032001b002a, extendPacket2 0x909186006185028⟩,
      ⟨extendPacket2 0x1d0011001c001b, extendPacket2 0x350021000a000d, extendPacket2 0x1089000000000000⟩], [
      ⟨0, 1, extendPacket2 0x5f050483245c0282⟩,
      ⟨0, 2, extendPacket2 0x5f05104020744e98⟩,
      ⟨0, 3, extendPacket2 0xc9720b90282⟩,
      ⟨0, 4, extendPacket2 0x1810092401340000⟩,
      ⟨0, 5, extendPacket2 0x31d0000⟩,
      ⟨1, 2, extendPacket2 0x89910400000426f⟩,
      ⟨1, 3, extendPacket2 0x4e50483042a⟩,
      ⟨1, 4, extendPacket2 0x9240a390000⟩,
      ⟨1, 5, extendPacket2 0x8990066000004e5⟩,
      ⟨2, 3, extendPacket2 0xa39⟩,
      ⟨2, 4, extendPacket2 0x19f104009240000⟩,
      ⟨2, 5, extendPacket2 0x44e58b9⟩,
      ⟨3, 4, extendPacket2 0x94209420000⟩,
      ⟨3, 5, extendPacket2 0x13000001020⟩,
      ⟨4, 5, extendPacket2 0x6600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8007a00090011, extendPacket2 0x40004001c0021, extendPacket2 0x2a8010c220c14141⟩,
      ⟨extendPacket2 0x16000f001e000d, extendPacket2 0x1200070023002b, extendPacket2 0xa0a34cb618040a1⟩,
      ⟨extendPacket2 0x1e00150011000a, extendPacket2 0x1600130024002c, extendPacket2 0x208a2409414101e0⟩], [
      ⟨0, 1, extendPacket2 0x2104000022900483⟩,
      ⟨0, 2, extendPacket2 0x90610ef2074051c⟩,
      ⟨0, 3, extendPacket2 0x2140022b⟩,
      ⟨0, 4, extendPacket2 0x280200af21400000⟩,
      ⟨0, 5, extendPacket2 0x63490066⟩,
      ⟨1, 2, extendPacket2 0x28216ee00004044⟩,
      ⟨1, 3, extendPacket2 0x1520000⟩,
      ⟨1, 4, extendPacket2 0xb84042c00000000⟩,
      ⟨1, 5, extendPacket2 0x40460066⟩,
      ⟨2, 3, extendPacket2 0xa3901f94359⟩,
      ⟨2, 4, extendPacket2 0x19f28ad00ab0000⟩,
      ⟨2, 5, extendPacket2 0x408b00a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1000a000f0007, extendPacket2 0x29002c00070007, extendPacket2 0x414108a230030348⟩,
      ⟨extendPacket2 0x17000b0013001c, extendPacket2 0x3b0035000d000a, extendPacket2 0x414108a230030348⟩], [
      ⟨0, 1, extendPacket2 0x498d000032b2042a⟩,
      ⟨0, 2, extendPacket2 0x28202e407f8⟩,
      ⟨0, 3, extendPacket2 0xc1a0872309b0282⟩,
      ⟨0, 4, extendPacket2 0x4597000000000000⟩,
      ⟨0, 5, extendPacket2 0x6600000000⟩,
      ⟨1, 2, extendPacket2 0x48300a9⟩,
      ⟨1, 3, extendPacket2 0x5580000000000a9⟩,
      ⟨1, 4, extendPacket2 0xd85000000000000⟩,
      ⟨2, 3, extendPacket2 0x28200ab0150⟩,
      ⟨2, 4, extendPacket2 0xaf00000000⟩,
      ⟨2, 5, extendPacket2 0x44e0000⟩,
      ⟨3, 4, extendPacket2 0x942094200000000⟩,
      ⟨3, 5, extendPacket2 0x13000000000⟩,
      ⟨4, 5, extendPacket2 0x6600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1166 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1166 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1166 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166
