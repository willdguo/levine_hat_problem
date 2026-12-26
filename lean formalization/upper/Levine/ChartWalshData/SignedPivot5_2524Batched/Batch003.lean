import Levine.ChartWalshData.SignedPivot5_2524Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2524 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2524 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2524 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 5 0

def packet1 : Section.Packet :=
  ⟨5, masks 9 5 [0x15f015f015f015f015f015f015f015f015f015f015f013d001d009c007c007500d40053012501fd00f801f4019300670037013701e5017500b5013400530082, 0x1b9000000000000000001f8003801f901f8003801f901a800e900b5], 3, ![
    ⟨extendPacket1 0x300030003000300030003000300030003000300030002000200010001000200010003000200b600910001000300f3000300060002000200020001006d0178, extendPacket1 0x3333333333333333333333333333333333333333333366666666555555556666555533336666244a6f5155553333085733331e1e666666666666555553cd38d4⟩,
    ⟨extendPacket1 0x80008000800080008000800080008000800080008000d800d801b1008300d801030041019300e1004c010701b2012101b301d6010b00d80189004001f30029, extendPacket1 0x3a003a003a003a003a003a003a003a003a003a003a0044b444b42931093344b4750354654f076e3506c80d7b1a0213354f57631a0a8344b456e501304e672a85⟩,
    ⟨extendPacket1 0x10101010101010101010101010101010101010101010016001600c701f4001600fd008001aa00a2018a00f900c6003200c50073004c01dc01cc0088011d01d2, extendPacket1 0x136513651365136513651365136513651365136513651e1a1e1a707b052c1e1a69c93a0065865c3665d611b1252e6632161d325706c87afc7af8458014991b62⟩], [
    ⟨8, [
      ⟨extendPacket1 0x300030003000300030003000300030003000300030016001600010001001600fc000300020057018a000101740032017601a5000201dc01cc0001006d01d2, extendPacket1 0x10001000100010001000100010001000100010001000400040001000100040005000100010003000400010006000400060006000100040004000100010004, extendPacket1 0x21122112211221122112211221122112211221122112181818184444005518181414222260604848600611110c0c660048484141600618184848114410891122⟩,
      ⟨extendPacket1 0x8300830083008300830083008300830083008300830014001400c70083001401fe004201aa001401c600f9017700c1017501a3004e01de004700c9011d01fb, extendPacket1 0x30003000300030003000300030003000300030003000500050004000200050006000300040005000600040007000500070007000500050007000700040006, extendPacket1 0x33003300330033003300330033003300330033003328502850606000332850140a600661804848600611110c0c660048484141600618184848114410891122⟩,
      ⟨extendPacket1 0x181018101810181018101810181018101810181018100cc00cc00c6008200cc01ff00c101a80057018a000101740032017601a5000201dc01cc0001006d01d2, extendPacket1 0x60006000600060006000600060006000600060006000700070005000300070007000600050003000400010006000400060006000100040004000100010004, extendPacket1 0x2121212121212121212121212121212121212121212130483048242400663048001e422401e00000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x26f326f326f326f326f326f326f326f326f326f326f32d522d52007823db2d521ff670a63192154e55b413a02d2a221a5cc5613513d800cc7a201cc624911b2a⟩,
      ⟨0, 2, extendPacket1 0xba10ba10ba10ba10ba10ba10ba10ba10ba10ba10ba11d291d296fd40ba11d290528122562fb254d16881879468e641c444f21f96a951d9d1b6d107e1cac0e89⟩,
      ⟨1, 2, extendPacket1 0x23a323a323a323a323a323a323a323a323a323a323a3352b352b05500145352b0550530522326c0a2f36334423a30816300304bc135605472b6e055001850da2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2524 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2524 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524

namespace Levine.ChartWalshPrice.SignedPivot5_2524

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2524 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2524
