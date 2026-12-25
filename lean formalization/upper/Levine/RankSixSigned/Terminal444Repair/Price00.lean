import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows00 : List (ℕ × ℕ) := [(0, 0), (2048, 1), (2049, 2), (1, 3), (2427, 4), (2428, 5), (2426, 6), (539, 7), (2561, 8), (846, 9), (847, 10), (2562, 11), (2942, 12), (2943, 13), (1412, 14), (2941, 15), (2053, 16), (2054, 17), (6, 18), (2055, 19), (2435, 20), (542, 21), (2434, 22), (2433, 23), (2555, 24), (2556, 25), (2557, 26), (842, 27), (1407, 28), (2936, 29), (2935, 30), (2934, 31)]

def planes00 : Planes := [0x0, 0x4b16e51e1248a808e51e4b168228a8082808024822888a801208a828208088888bd68c88d2ddc1cb4f4b4815827d010b419e014be11e2383d2c8027de0152288c1ebc2dde11ee248110b825d218b22dd4a1d8c88114b41be4f1e898b025dc2c8a828024888882288b808820822888888e31e4f1e12482828e51e491ea8080208, 0xfbcb7e95aa3ccc083d7632a82d4bdb1f0608743cff03bbcbc4890cdd913e9ee012c85e54a97fa59e5df731ff47dedb1f6fdfb6a994545b0b6e89a78b91fe15b6cd16bc4136fc5376a7b746c0585574dd32a1956aca016ec1551ed054cf037bb7a480bf027fabfaf5a7b72c555a003c48fb63bfab08940716f64890006455d1b7, 0x4f9e92886ab4fc7c49bf4dca350a473f507d5f76415e6b9f50a8f8dc019e91bea79ed85d3e48356b80284c9c5eddbb96b8fc204868092bcaef97994a6b5ed86918552a60a1e3ca08ef3e72f5618a91026e4839a31c60fc54a0c12fdeb562faa9b9c27f9ec322638a1397193660dc70816f9f10e023de15c3c116451efcf44596, 0xa51fb5623620c342b3ffccc860d49503a881ca344ab4aeddbcc1a956474ac5aa84dc2888b502ca81a7820c48c1c24441a9565694b54ac70bfa1543d6ae5cb9d7e2959d027c34c54211ffc1c22454da3c868188605694a956ec69ae5443d6afab82c00b0a895e8c01941548c0e5c2cf57ee55769cb69ce903d09407c2a956fc41, 0xfae1d1becdde3febeac19936dffe7faaffff9b8af9fe5576ebfffdaafcf47f037b77f3f6e5beffff7babf3f6953effff57fff9fee5b6fcf501befcfcffa2bbffffebd9becfde3febeac1953edffe7aa9f9ffd99eedfe57fffb7ffbaafcfc55027f6bf0f4d1beffff6bbef7feb53effff11fef9fee722fefd2bbff8fcfdaaffff, 0x2a0100010015000022010001005500002001040100010000020100010055000100010a010000005500012a010000000100010a0100000041000100014400000022010001001500002a010001055700002201000100010080000100010055001500012e010000004100010a01000000010001080100000041000102010000, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok00 : (pairChunk input.layout bank rows00 == planes00) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
