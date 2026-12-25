import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows09 : List (ℕ × ℕ) := [(2108, 288), (2109, 289), (2110, 290), (70, 291), (2487, 292), (2488, 293), (2486, 294), (2485, 295), (2504, 296), (2505, 297), (792, 298), (2506, 299), (2882, 300), (2883, 301), (2881, 302), (2880, 303), (2115, 304), (2116, 305), (2118, 306), (2117, 307), (2494, 308), (2495, 309), (2493, 310), (2492, 311), (2496, 312), (2497, 313), (2499, 314), (2498, 315), (2875, 316), (2876, 317), (2874, 318), (1337, 319)]

def planes09 : Planes := [0x0, 0x999955ddaaaa55dd66eeaaaa991166660022aaaa002266669999ee66aaaa1199666655ddaaaaaa2266ee555566ee6666ffddaaaa00229999999911995555119944ccaaaa880066669999aa88aaaa99bb99997755aaaa44664466aaaa88aa666677ffaaaa88009999999999bb555599bb66667755aaaa88aa4466555544666666, 0x3388d8d8ee55d8d8c9c955aa9c1422ddd8725511d8722266ff11140522ccc9509922b14eee55d7a05fa0cc335fa0dd227d0a5511b1e488cc00ee5f3944aa5f396cb177661b4e001122991b82cc770ab144aab14e99777da0b16c55aaf528ee113614776672d8667711aa632766dd9cd8dd33d8d899779cbe2705ff00d8fa22dd, 0xd2e4d8bb0fa0d8bbfb98505554bf4133aa4172ccaa4163995ae451664b39ab8d4482bb9955a075390ac6af96f539af8775c672960addfa5a33c699e677c666192022555f885f667d5096ff13afc3cc11055a99118d1ee682aa02aa5f668a77393776f05f33720fb1be11895527bb158d364436ff8dbb769ddd14f0f5fa11d20a, 0x57e405964be405964f00279668043796d2c8331ed2c8231e7288333c6280ab96d27f33c32d8277e32780228e1e75ee52f213aac58711dd724bdfeee13cec443464e12dd7cc8d3cd544818713d8d1b41177825addff860f4c225a697766d22d75ea2c788211d777339d962ccc36a5f488dc968688aad27937221aaae4142d6422, 0x13e42d8e0be42d8e0b00008108040081b640330eb640230e36003c212600a481d0eebbcf31a233230f9eaa8e1f2faa02f0c1aac4b3f0bb720bceaae03fee223020e00dce88cc0ccc0080808588c0838733021b0fbb060f1e6682242222022020f0edf8ce2df233339d8ea8cc37afb088dcc58eccbbf23b370f0eaae41f2f2222, 0xec1bf271f41bf271f4ffff7ff7fbff7f4dbfccf14dbfdcf1cdffcfdfddff5f7f2f114430ce5dccdcf0715571e0d055fd0f3f553b4c0f448df431551fc011ddcfdf1ff2317733f333ff7f7f7f773f7f7fccfde4f044f9f0f1ddfddfddddfddfdf0f130731ce0dcccc62715733c8504f77233b7133440dc4c8f0f1551be0d0dddd, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok09 : (pairChunk input.layout bank rows09 == planes09) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
