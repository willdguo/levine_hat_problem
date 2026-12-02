import Levine.FourSeedMachine
import Levine.LowUnsignedWindow
namespace Levine.FourSeed
open LowUnsigned (Covers covers_join covers_checked)
set_option Elab.async false
set_option maxHeartbeats 64000000
set_option maxRecDepth 65536

private theorem chunk0 : Covers listed 0 128 :=
  covers_checked (by decide +kernel)

private theorem chunk128 : Covers listed 128 128 :=
  covers_checked (by decide +kernel)

private theorem chunk256 : Covers listed 256 128 :=
  covers_checked (by decide +kernel)

private theorem chunk384 : Covers listed 384 128 :=
  covers_checked (by decide +kernel)

private theorem chunk512 : Covers listed 512 128 :=
  covers_checked (by decide +kernel)

private theorem chunk640 : Covers listed 640 128 :=
  covers_checked (by decide +kernel)

private theorem chunk768 : Covers listed 768 128 :=
  covers_checked (by decide +kernel)

private theorem chunk896 : Covers listed 896 128 :=
  covers_checked (by decide +kernel)

private theorem chunk1024 : Covers listed 1024 128 :=
  covers_checked (by decide +kernel)

private theorem chunk1152 : Covers listed 1152 128 :=
  covers_checked (by decide +kernel)

private theorem chunk1280 : Covers listed 1280 128 :=
  covers_checked (by decide +kernel)

private theorem chunk1408 : Covers listed 1408 128 :=
  covers_checked (by decide +kernel)

private theorem chunk1536 : Covers listed 1536 128 :=
  covers_checked (by decide +kernel)

private theorem chunk1664 : Covers listed 1664 128 :=
  covers_checked (by decide +kernel)

private theorem chunk1792 : Covers listed 1792 128 :=
  covers_checked (by decide +kernel)

private theorem chunk1920 : Covers listed 1920 128 :=
  covers_checked (by decide +kernel)

private theorem chunk2048 : Covers listed 2048 128 :=
  covers_checked (by decide +kernel)

private theorem chunk2176 : Covers listed 2176 128 :=
  covers_checked (by decide +kernel)

private theorem chunk2304 : Covers listed 2304 128 :=
  covers_checked (by decide +kernel)

private theorem chunk2432 : Covers listed 2432 128 :=
  covers_checked (by decide +kernel)

private theorem chunk2560 : Covers listed 2560 128 :=
  covers_checked (by decide +kernel)

private theorem chunk2688 : Covers listed 2688 128 :=
  covers_checked (by decide +kernel)

private theorem chunk2816 : Covers listed 2816 128 :=
  covers_checked (by decide +kernel)

private theorem chunk2944 : Covers listed 2944 128 :=
  covers_checked (by decide +kernel)

private theorem chunk3072 : Covers listed 3072 128 :=
  covers_checked (by decide +kernel)

private theorem chunk3200 : Covers listed 3200 128 :=
  covers_checked (by decide +kernel)

private theorem chunk3328 : Covers listed 3328 128 :=
  covers_checked (by decide +kernel)

private theorem chunk3456 : Covers listed 3456 128 :=
  covers_checked (by decide +kernel)

private theorem chunk3584 : Covers listed 3584 128 :=
  covers_checked (by decide +kernel)

private theorem chunk3712 : Covers listed 3712 128 :=
  covers_checked (by decide +kernel)

private theorem chunk3840 : Covers listed 3840 128 :=
  covers_checked (by decide +kernel)

private theorem chunk3968 : Covers listed 3968 128 :=
  covers_checked (by decide +kernel)

private theorem chunk4096 : Covers listed 4096 128 :=
  covers_checked (by decide +kernel)

private theorem chunk4224 : Covers listed 4224 128 :=
  covers_checked (by decide +kernel)

private theorem chunk4352 : Covers listed 4352 128 :=
  covers_checked (by decide +kernel)

private theorem chunk4480 : Covers listed 4480 128 :=
  covers_checked (by decide +kernel)

private theorem chunk4608 : Covers listed 4608 128 :=
  covers_checked (by decide +kernel)

private theorem chunk4736 : Covers listed 4736 128 :=
  covers_checked (by decide +kernel)

private theorem chunk4864 : Covers listed 4864 128 :=
  covers_checked (by decide +kernel)

private theorem chunk4992 : Covers listed 4992 128 :=
  covers_checked (by decide +kernel)

private theorem chunk5120 : Covers listed 5120 128 :=
  covers_checked (by decide +kernel)

private theorem chunk5248 : Covers listed 5248 128 :=
  covers_checked (by decide +kernel)

private theorem chunk5376 : Covers listed 5376 128 :=
  covers_checked (by decide +kernel)

private theorem chunk5504 : Covers listed 5504 128 :=
  covers_checked (by decide +kernel)

private theorem chunk5632 : Covers listed 5632 128 :=
  covers_checked (by decide +kernel)

private theorem chunk5760 : Covers listed 5760 128 :=
  covers_checked (by decide +kernel)

private theorem chunk5888 : Covers listed 5888 128 :=
  covers_checked (by decide +kernel)

private theorem chunk6016 : Covers listed 6016 128 :=
  covers_checked (by decide +kernel)

private theorem chunk6144 : Covers listed 6144 128 :=
  covers_checked (by decide +kernel)

private theorem chunk6272 : Covers listed 6272 128 :=
  covers_checked (by decide +kernel)

private theorem chunk6400 : Covers listed 6400 128 :=
  covers_checked (by decide +kernel)

private theorem chunk6528 : Covers listed 6528 128 :=
  covers_checked (by decide +kernel)

private theorem chunk6656 : Covers listed 6656 128 :=
  covers_checked (by decide +kernel)

private theorem chunk6784 : Covers listed 6784 128 :=
  covers_checked (by decide +kernel)

private theorem chunk6912 : Covers listed 6912 128 :=
  covers_checked (by decide +kernel)

private theorem chunk7040 : Covers listed 7040 128 :=
  covers_checked (by decide +kernel)

private theorem chunk7168 : Covers listed 7168 128 :=
  covers_checked (by decide +kernel)

private theorem chunk7296 : Covers listed 7296 128 :=
  covers_checked (by decide +kernel)

private theorem chunk7424 : Covers listed 7424 128 :=
  covers_checked (by decide +kernel)

private theorem chunk7552 : Covers listed 7552 128 :=
  covers_checked (by decide +kernel)

private theorem chunk7680 : Covers listed 7680 128 :=
  covers_checked (by decide +kernel)

private theorem chunk7808 : Covers listed 7808 128 :=
  covers_checked (by decide +kernel)

private theorem chunk7936 : Covers listed 7936 128 :=
  covers_checked (by decide +kernel)

private theorem chunk8064 : Covers listed 8064 128 :=
  covers_checked (by decide +kernel)

private theorem chunk8192 : Covers listed 8192 128 :=
  covers_checked (by decide +kernel)

private theorem chunk8320 : Covers listed 8320 128 :=
  covers_checked (by decide +kernel)

private theorem chunk8448 : Covers listed 8448 128 :=
  covers_checked (by decide +kernel)

private theorem chunk8576 : Covers listed 8576 128 :=
  covers_checked (by decide +kernel)

private theorem chunk8704 : Covers listed 8704 128 :=
  covers_checked (by decide +kernel)

private theorem chunk8832 : Covers listed 8832 128 :=
  covers_checked (by decide +kernel)

private theorem chunk8960 : Covers listed 8960 128 :=
  covers_checked (by decide +kernel)

private theorem chunk9088 : Covers listed 9088 128 :=
  covers_checked (by decide +kernel)

private theorem chunk9216 : Covers listed 9216 128 :=
  covers_checked (by decide +kernel)

private theorem chunk9344 : Covers listed 9344 128 :=
  covers_checked (by decide +kernel)

private theorem chunk9472 : Covers listed 9472 128 :=
  covers_checked (by decide +kernel)

private theorem chunk9600 : Covers listed 9600 128 :=
  covers_checked (by decide +kernel)

private theorem chunk9728 : Covers listed 9728 128 :=
  covers_checked (by decide +kernel)

private theorem chunk9856 : Covers listed 9856 128 :=
  covers_checked (by decide +kernel)

private theorem chunk9984 : Covers listed 9984 128 :=
  covers_checked (by decide +kernel)

private theorem chunk10112 : Covers listed 10112 128 :=
  covers_checked (by decide +kernel)

private theorem chunk10240 : Covers listed 10240 128 :=
  covers_checked (by decide +kernel)

private theorem chunk10368 : Covers listed 10368 128 :=
  covers_checked (by decide +kernel)

private theorem chunk10496 : Covers listed 10496 128 :=
  covers_checked (by decide +kernel)

private theorem chunk10624 : Covers listed 10624 128 :=
  covers_checked (by decide +kernel)

private theorem chunk10752 : Covers listed 10752 128 :=
  covers_checked (by decide +kernel)

private theorem chunk10880 : Covers listed 10880 128 :=
  covers_checked (by decide +kernel)

private theorem chunk11008 : Covers listed 11008 128 :=
  covers_checked (by decide +kernel)

private theorem chunk11136 : Covers listed 11136 128 :=
  covers_checked (by decide +kernel)

private theorem chunk11264 : Covers listed 11264 128 :=
  covers_checked (by decide +kernel)

private theorem chunk11392 : Covers listed 11392 128 :=
  covers_checked (by decide +kernel)

private theorem chunk11520 : Covers listed 11520 128 :=
  covers_checked (by decide +kernel)

private theorem chunk11648 : Covers listed 11648 128 :=
  covers_checked (by decide +kernel)

private theorem chunk11776 : Covers listed 11776 128 :=
  covers_checked (by decide +kernel)

private theorem chunk11904 : Covers listed 11904 128 :=
  covers_checked (by decide +kernel)

private theorem chunk12032 : Covers listed 12032 128 :=
  covers_checked (by decide +kernel)

private theorem chunk12160 : Covers listed 12160 128 :=
  covers_checked (by decide +kernel)

private theorem chunk12288 : Covers listed 12288 128 :=
  covers_checked (by decide +kernel)

private theorem chunk12416 : Covers listed 12416 128 :=
  covers_checked (by decide +kernel)

private theorem chunk12544 : Covers listed 12544 128 :=
  covers_checked (by decide +kernel)

private theorem chunk12672 : Covers listed 12672 128 :=
  covers_checked (by decide +kernel)

private theorem chunk12800 : Covers listed 12800 128 :=
  covers_checked (by decide +kernel)

private theorem chunk12928 : Covers listed 12928 128 :=
  covers_checked (by decide +kernel)

private theorem chunk13056 : Covers listed 13056 128 :=
  covers_checked (by decide +kernel)

private theorem chunk13184 : Covers listed 13184 128 :=
  covers_checked (by decide +kernel)

private theorem chunk13312 : Covers listed 13312 128 :=
  covers_checked (by decide +kernel)

theorem range0 : Covers listed 0 13440 :=
  (covers_join (covers_join (covers_join (covers_join (covers_join (covers_join chunk0 (covers_join chunk128 chunk256)) (covers_join chunk384 (covers_join chunk512 chunk640))) (covers_join (covers_join chunk768 (covers_join chunk896 chunk1024)) (covers_join (covers_join chunk1152 chunk1280) (covers_join chunk1408 chunk1536)))) (covers_join (covers_join (covers_join chunk1664 (covers_join chunk1792 chunk1920)) (covers_join chunk2048 (covers_join chunk2176 chunk2304))) (covers_join (covers_join chunk2432 (covers_join chunk2560 chunk2688)) (covers_join (covers_join chunk2816 chunk2944) (covers_join chunk3072 chunk3200))))) (covers_join (covers_join (covers_join (covers_join chunk3328 (covers_join chunk3456 chunk3584)) (covers_join chunk3712 (covers_join chunk3840 chunk3968))) (covers_join (covers_join chunk4096 (covers_join chunk4224 chunk4352)) (covers_join (covers_join chunk4480 chunk4608) (covers_join chunk4736 chunk4864)))) (covers_join (covers_join (covers_join chunk4992 (covers_join chunk5120 chunk5248)) (covers_join chunk5376 (covers_join chunk5504 chunk5632))) (covers_join (covers_join chunk5760 (covers_join chunk5888 chunk6016)) (covers_join (covers_join chunk6144 chunk6272) (covers_join chunk6400 chunk6528)))))) (covers_join (covers_join (covers_join (covers_join (covers_join chunk6656 (covers_join chunk6784 chunk6912)) (covers_join chunk7040 (covers_join chunk7168 chunk7296))) (covers_join (covers_join chunk7424 (covers_join chunk7552 chunk7680)) (covers_join (covers_join chunk7808 chunk7936) (covers_join chunk8064 chunk8192)))) (covers_join (covers_join (covers_join chunk8320 (covers_join chunk8448 chunk8576)) (covers_join chunk8704 (covers_join chunk8832 chunk8960))) (covers_join (covers_join chunk9088 (covers_join chunk9216 chunk9344)) (covers_join (covers_join chunk9472 chunk9600) (covers_join chunk9728 chunk9856))))) (covers_join (covers_join (covers_join (covers_join chunk9984 (covers_join chunk10112 chunk10240)) (covers_join chunk10368 (covers_join chunk10496 chunk10624))) (covers_join (covers_join chunk10752 (covers_join chunk10880 chunk11008)) (covers_join (covers_join chunk11136 chunk11264) (covers_join chunk11392 chunk11520)))) (covers_join (covers_join (covers_join chunk11648 (covers_join chunk11776 chunk11904)) (covers_join (covers_join chunk12032 chunk12160) (covers_join chunk12288 chunk12416))) (covers_join (covers_join chunk12544 (covers_join chunk12672 chunk12800)) (covers_join (covers_join chunk12928 chunk13056) (covers_join chunk13184 chunk13312)))))))
end Levine.FourSeed
