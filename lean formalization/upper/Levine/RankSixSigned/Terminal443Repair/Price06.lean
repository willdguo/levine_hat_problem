import Levine.RankSixSigned.Terminal443Repair.Payload

namespace Levine.RankSixSigned.Terminal443Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows06 : List (ℕ × ℕ) := [(2088, 192), (2089, 193), (2091, 194), (2090, 195), (2196, 196), (2197, 197), (2195, 198), (2194, 199), (2793, 200), (2794, 201), (2796, 202), (2795, 203), (2900, 204), (2901, 205), (2899, 206), (1374, 207), (2096, 208), (2097, 209), (2099, 210), (2098, 211), (2188, 212), (2189, 213), (2187, 214), (281, 215), (2801, 216), (2802, 217), (2804, 218), (2803, 219), (2894, 220), (2895, 221), (2893, 222), (2892, 223)]

def planes06 : Planes := [0x0, 0x55aaf5f555aaf50a55aa5555aaaaaaaaaaaaaaaaf50a5555aa55ff00aa555f5faa55f5f555aa0af555aaaaaa5555aaaaaa55aaaaf50aaaaaaa55ffff55aa5f5fa0a0aaaaff005555aa55f50aaa55555555aa555555aa55aaf50a55550a0aaaaa5f5faaaaff00aaaaaa550af555aa5555aa55555555aaaaaaf50aaaaaf50aaaaa, 0xa5f027d85005d2d878d2000027d85a5aeeee0ff01bee5fa0f0a5ee11f5a041410f5ab14eaf054e4411bbaa55e4e45aa5872d0ff08d78f50af05a8778a00a28288877f5f58778a5a50a5f8d78f0a52dd20f5ae4e40055ee44bbb1af504444f00f41410af511eef00f0aa011e45a0f44bba50f7272ff552dd2d2d805fad8d2f00f, 0xf8314c6ba7c46961b436b98ae6c1498532cd45792c3de576975e372667549393bad962d3408c26d362c832548c7368014e33a86b43395791137f4bcc1c253939b9ce1cd04bcc1625a2c4bc39589133e16d5b737367ab8c73686840dc2cd34a76936c9254263768abb076d3c8ea89982313804949468ae436699ef73e6b9602c1, 0xda2502f978b40cf32426e3d2c3e50c88b587ee251717eedc6a15898905ea02021b863212048836185b2c2244ddae304a468887f417d0d09452d27e825e82161696d05e527e7d56777ad0abd0d7617748ca10aeae6710d75b3030fbd83eed5ba00291601576890241ab233bd7eb55684b448865655ad2cb260c92787106902715, 0xfa204e7b70f44c73fc32fbdac0f108889291ee2032feeefefa10bb8800fa468a4e8a0516008801144a2a2741cc222515028880f013d8d090525272c15e023201b2c15e5272bc5677fad0bbd8d0f133c8ea05ee2262face79f834fbd809fb0eaa4688051032880504aa2236c1ea002515008842715adac8324c1270704e122200, 0x5dfb1848f0bb38c03cd04253f0ef7774d7f11dfcd01110105ef4477ff05fd75f575ffedff77ffefb5d5ddbf33dddffffd777f0fec272f6fadad8d3fa1fdcdff4d3fa1ad8d03a988052f44272f0ecc3715ff11dd9d05318407cf0427f704f555fd77ffefcd77ffff55ddcd3f15ffdfffff77bf8ea52537cdb3ed8f8fb1edddff, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok06 : (pairChunk input.layout bank rows06 == planes06) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal443Repair
