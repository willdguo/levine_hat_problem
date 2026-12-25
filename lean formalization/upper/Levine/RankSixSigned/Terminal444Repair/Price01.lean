import Levine.RankSixSigned.Terminal444Repair.Payload

namespace Levine.RankSixSigned.Terminal444Repair

open LowSigned GradientPacked SpaceCensus SpaceCensus.Packed
open SignedStarTerminal.Chunked
set_option maxRecDepth 65536
set_option exponentiation.threshold 32768
set_option maxHeartbeats 0
set_option Elab.async false

def rows01 : List (ℕ × ℕ) := [(2050, 32), (2051, 33), (2052, 34), (2, 35), (2431, 36), (2432, 37), (2430, 38), (2429, 39), (2558, 40), (2559, 41), (843, 42), (2560, 43), (2939, 44), (2940, 45), (2938, 46), (2937, 47), (2056, 48), (2057, 49), (2059, 50), (2058, 51), (2438, 52), (2439, 53), (2437, 54), (2436, 55), (2551, 56), (2552, 57), (2554, 58), (2553, 59), (2932, 60), (2933, 61), (2931, 62), (2930, 63)]

def planes01 : Planes := [0x0, 0xaa085e746ac89db71ec1238b1ec120881be2490bd8214a08a91e5b5769de5b57c0c8f474030b34b41d97e01ddd5723dedb778a9dd874495ec3de3294001d3197590a021599cac1d64b56b0e98895702921d6b5cae215b6c95c2901035f2ac2c0f0096bd633caab164800737f4b03737f2280b59f2183765c36e968c036e9a800, 0x19f771a35937cc1c8b96e0c174692302d85d86a1e7a387a21c9422695f57dd967362bb367061878ae0414a541c3d4a9571cbae744ef42cf57702ea7c7400d440d3360cd5af0a0ed477a3210337e29dff794372c8bb424cf581fe09a2bec00ba2b1a224814d9f64411e3408c1ddf7f73ed214db8bd317a5f7e0a823f71f576034, 0x82bce702017fa8dd0b3faac84069aac9070a8cbddc954f7f8d1fe668cd5f38fda33f98fca33ea34bd441c9ca08bd0a89e4c98cbc293e0ebc6f5fe52aaf9ecc158f6b8e1ce0608e1d672b651fe4e885df62083834e008c8fdb58beb2a88882ae9ec6904499f8ac70aee7d05dfef7e322122dde58be01d023c6875a0e98bdea029, 0xacc092e92e401a34a0007f632b967c60ae745854ad3e1b16a020f5c320a0ec542516a343e6d5b87402e8b737c997b5b62420f103ecd5b2c0abf65dd7e8b5bd3eac54dbf78f571834c814f5a38b175660ce74e8d58db71814a834fc8161f7fe4026003b76c661f87428d47f362ad58d162634b83424f4ba40a8d45d16c8f59d16, 0xbffed7eaffbedcfdbf3effeafffefce9bd7edffe7ffedfffbf3ef7eafffefcfdf5ff7fbef7febf7ed4e97ffeddbebfbef4e97ffefffebdfefffffffeffbebf3ebf7edffe7fbedcfdff3ef5aa7ffed4e9fd7efffe7ffedcfdbf3effaafffefee9f4e9ffbed7eaff7efcfdfffefffebf3ef6fd7ffef7febd7efcfdfffedffebf3e, 0x400128150001230340c1001500010317408120010001200140c10815000103030a010001080140812b170001224140410b1700010001400100010001004140c1408120010001230300c10a5500012b17008100010001230340c10055000101170b1700012815008103030001000140c1090300010801408103030001200140c1, 0x0, 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, 0x0, 0x0]

theorem price_ok01 : (pairChunk input.layout bank rows01 == planes01) = true := by kernel_check_true

end Levine.RankSixSigned.Terminal444Repair
