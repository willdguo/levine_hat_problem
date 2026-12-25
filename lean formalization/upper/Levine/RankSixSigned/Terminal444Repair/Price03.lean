import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows03 : List (ℕ × ℕ) := [(2064, 96), (2065, 97), (2066, 98), (11, 99), (531, 100), (2420, 101), (2419, 102), (2418, 103), (2570, 104), (2571, 105), (853, 106), (2572, 107), (2925, 108), (1402, 109), (2924, 110), (2923, 111), (2071, 112), (16, 113), (2073, 114), (2072, 115), (2425, 116), (536, 117), (535, 118), (2424, 119), (850, 120), (2563, 121), (2565, 122), (2564, 123), (1397, 124), (2919, 125), (2918, 126), (1396, 127)]

def planes03 : Planes := [0x0, 0xa8084b1ea8084b1ee11e0208e11e02082288020822880208a8088888a808888802088888010b8b8b481dc29d88dd025d21dec29de11e025d0208e14b010be248e21d010be11e0208025de14bc29d218b025d8888c29d48488bde010b88dd02082288a8082288a808020888880208888802084b1e02084b1ee11ea808e11ea808, 0x4d0246d54d027ae96c006fd7503c6fd7f17f6e94cd436e948fd7303c8fd70c004f57c6148d97f92b0cc1c69470fdc5d79ae86dd7a6146e948dd7792a4f174716b8a9e517869427d7c4c159ffc78265436f828f026cc1f37e0680279739bee5577bff258247c325826ec110bc6ec12c806f82a5c36f8299ff2516e757192ae757, 0x55eb9dcb952b65235628fe9c86d402604ab4fafd798bf9fe2461e3161b5ed0293d7eb4c840018ee075bfd6894680d4c969220401b10afafd1b5e0b565b5ef1bee34204a1d868395ed0e942b4d3ab598bfec99c2801372c94dd9e37fe2762377e0983910bf17f51cb0640c362fabc139efdca7cbdfec96782959f377e8eb40841, 0x2854334b6b97ac942d97e9f7ad43d5ab8742e9d77a89281579fee4d561e3c7c3e8956eb4172ba654d3eba835edd7a9762c017abda7228342c8b545c3487571bf8e54132b6e94e8b5a956edd7a917d3df83768f027ebd2c15599f20d545c3e095ec146bb71b6b2874d1abad57e9d76d3728217abde9e38640c6f549c3ccd57dfe, 0x3f7e174afffef8fd3b3efffe7bbed4e9bd7efffefac8fcfd3f7ef7feffbed4e9fcfdfafd172ab97ed4e97efcfbfebf7efce9fefcb72bbd7edcfdffbe5f7e333ebd7e172afefdfcfdbf7efffe7ffed0c9bd7e9b2bfefcf8fd1f1e37fefbbef4fdfcfdfffe136a3f7ed4e97fbefffe3f3efce9fefcffeab97ed0fdffbedbfe3f7e, 0xc081e8b500010303c0c1000100012b174081000105370303c081080100012b1703030103e8d540812b170103000140810317010348d5408123030001a081ccc14081e8d5010303034081000100012f37408160d501030303e0e1c80100010b0303030001ec95c0812b1700010001c0c103170103001540812b0300012001c081, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok03 : (pairChunk input.layout bank rows03 == planes03) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
