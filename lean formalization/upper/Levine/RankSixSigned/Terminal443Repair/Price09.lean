import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows09 : List (ℕ × ℕ) := [(2108, 288), (2109, 289), (2110, 290), (70, 291), (2245, 292), (2246, 293), (2244, 294), (2243, 295), (2745, 296), (2746, 297), (2748, 298), (2747, 299), (2882, 300), (2883, 301), (2881, 302), (2880, 303), (2115, 304), (2116, 305), (2118, 306), (2117, 307), (2237, 308), (2238, 309), (2236, 310), (2235, 311), (2753, 312), (2754, 313), (2755, 314), (1111, 315), (2875, 316), (2876, 317), (2874, 318), (1337, 319)]

def planes09 : Planes := [0x0, 0xaa00ffddffaa0022558800555588aa00aadd00aa5522aaffaaffddffff55ddff55ffffddffaaffdd5588ffaaaa77aa00552200aa55225500aaff220000aaddff77ff00aadd00aaffaaff00ddff5555ddaa00dd55ffaa88aa77000055dd00aa00ddaa00aadd005500aaffaa8800aa55dd55ffdd55ffaadd007700ffaa88aaaa00, 0x886611ee773344661144663311443366785a667778d2338844aaa54bbbaaa54b88cc877888338778782dcccc87f03399ee449977ee44cc224455447711aacc2266442266eeeedd33ffee881100bb22eecc77f0786677a5787887cc66a57899998787886678787733ffbb4bd2ff114b87668866ee3377994411eeccccccee9933, 0x78b44b69a5f0a54be196bb00e169aa11d9609a74263d8bfc12563a5203563aad4756736d47308c6d0b6865658ccfa921b4875a784b871e2d226678f033995a0f4bf000ff69f077113cc3a587962d78695674034f8b8b064f2962304706e521de7cb047cf049dcf8b3074dad3cf21da83ddaa2de166884bb496b45a0f0f1ee169, 0x164f4fc51bb441c72c90eeaa2c53ee00b3f723033fb722744a1f03274b4a032012462e064722f7061a90c2869e1279c2834c1b6e9d4cb53e33cc7feedd005fb45e8844445c7711551d74e42a35e334e885f01238848416c7530c33307f5b320221a12d8774a987c32121d713ee752843ee44025b99448c1a068c5011e1860e35, 0x10ee0bef11f401470d8eaaaa0d4faa00b4e1662230f466740a0e66220b4e662013460f1e03228f1e1b00c091ca02ac95b3441b6ebb44bf2e334470e1bb00faa1506900ee52b411551deea0aa15ef30e880e1462a80c442470b1e66220f4f660231a00d9e30a88f9a3120d085aa20ad95ff440f4fbb44870e17045000ab06aa20, 0xef11f410ee0bfeb8f2715555f2b055ff4f1fddddcf0bdd8bf5f1ddddf4b1dddfecb9f0f1fcdd70f1e4ff3f7f75fd577f4cbbe49144bb40d1ccbb8f1f44ff055faf17ff11af0beeaae2115f55ea10cf177f1ffdd57f3bfdb8f4f1ddddf0b0ddfdce5ff271cf577075cedf2f7f55df577f00bbf0b044bb70f1e8fbafff54f955df, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok09 : (pairChunk input.layout bank rows09 == planes09) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
