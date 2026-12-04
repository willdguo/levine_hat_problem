import Levine.RankThreeSparseUniform
import Levine.RankThreeLowProfiles
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel

open SpaceCensus.CensusTable

abbrev capCheck := RankThreeSparse.capTest RankThreeLowProfiles.profile

set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

private theorem block0 : Holds capCheck 0 256 :=
  @tile capCheck 0 256 (by kernel_check_true)

private theorem block256 : Holds capCheck 256 512 :=
  @tile capCheck 256 256 (by kernel_check_true)

private theorem block512 : Holds capCheck 512 768 :=
  @tile capCheck 512 256 (by kernel_check_true)

private theorem block768 : Holds capCheck 768 1024 :=
  @tile capCheck 768 256 (by kernel_check_true)

private theorem block1024 : Holds capCheck 1024 1280 :=
  @tile capCheck 1024 256 (by kernel_check_true)

private theorem block1280 : Holds capCheck 1280 1536 :=
  @tile capCheck 1280 256 (by kernel_check_true)

private theorem block1536 : Holds capCheck 1536 1792 :=
  @tile capCheck 1536 256 (by kernel_check_true)

private theorem block1792 : Holds capCheck 1792 2048 :=
  @tile capCheck 1792 256 (by kernel_check_true)

private theorem block2048 : Holds capCheck 2048 2304 :=
  @tile capCheck 2048 256 (by kernel_check_true)

private theorem block2304 : Holds capCheck 2304 2560 :=
  @tile capCheck 2304 256 (by kernel_check_true)

private theorem block2560 : Holds capCheck 2560 2816 :=
  @tile capCheck 2560 256 (by kernel_check_true)

private theorem block2816 : Holds capCheck 2816 3072 :=
  @tile capCheck 2816 256 (by kernel_check_true)

private theorem block3072 : Holds capCheck 3072 3328 :=
  @tile capCheck 3072 256 (by kernel_check_true)

private theorem block3328 : Holds capCheck 3328 3584 :=
  @tile capCheck 3328 256 (by kernel_check_true)

private theorem block3584 : Holds capCheck 3584 3840 :=
  @tile capCheck 3584 256 (by kernel_check_true)

private theorem block3840 : Holds capCheck 3840 4096 :=
  @tile capCheck 3840 256 (by kernel_check_true)

private theorem block4096 : Holds capCheck 4096 4352 :=
  @tile capCheck 4096 256 (by kernel_check_true)

private theorem block4352 : Holds capCheck 4352 4608 :=
  @tile capCheck 4352 256 (by kernel_check_true)

private theorem block4608 : Holds capCheck 4608 4864 :=
  @tile capCheck 4608 256 (by kernel_check_true)

private theorem block4864 : Holds capCheck 4864 5120 :=
  @tile capCheck 4864 256 (by kernel_check_true)

private theorem block5120 : Holds capCheck 5120 5376 :=
  @tile capCheck 5120 256 (by kernel_check_true)

private theorem block5376 : Holds capCheck 5376 5632 :=
  @tile capCheck 5376 256 (by kernel_check_true)

private theorem block5632 : Holds capCheck 5632 5888 :=
  @tile capCheck 5632 256 (by kernel_check_true)

private theorem block5888 : Holds capCheck 5888 6144 :=
  @tile capCheck 5888 256 (by kernel_check_true)

private theorem block6144 : Holds capCheck 6144 6400 :=
  @tile capCheck 6144 256 (by kernel_check_true)

private theorem block6400 : Holds capCheck 6400 6656 :=
  @tile capCheck 6400 256 (by kernel_check_true)

private theorem block6656 : Holds capCheck 6656 6912 :=
  @tile capCheck 6656 256 (by kernel_check_true)

private theorem block6912 : Holds capCheck 6912 7168 :=
  @tile capCheck 6912 256 (by kernel_check_true)

private theorem block7168 : Holds capCheck 7168 7424 :=
  @tile capCheck 7168 256 (by kernel_check_true)

private theorem block7424 : Holds capCheck 7424 7680 :=
  @tile capCheck 7424 256 (by kernel_check_true)

private theorem block7680 : Holds capCheck 7680 7936 :=
  @tile capCheck 7680 256 (by kernel_check_true)

private theorem block7936 : Holds capCheck 7936 8192 :=
  @tile capCheck 7936 256 (by kernel_check_true)

private theorem block8192 : Holds capCheck 8192 8448 :=
  @tile capCheck 8192 256 (by kernel_check_true)

private theorem block8448 : Holds capCheck 8448 8704 :=
  @tile capCheck 8448 256 (by kernel_check_true)

private theorem block8704 : Holds capCheck 8704 8960 :=
  @tile capCheck 8704 256 (by kernel_check_true)

private theorem block8960 : Holds capCheck 8960 9216 :=
  @tile capCheck 8960 256 (by kernel_check_true)

private theorem block9216 : Holds capCheck 9216 9472 :=
  @tile capCheck 9216 256 (by kernel_check_true)

private theorem block9472 : Holds capCheck 9472 9728 :=
  @tile capCheck 9472 256 (by kernel_check_true)

private theorem block9728 : Holds capCheck 9728 9984 :=
  @tile capCheck 9728 256 (by kernel_check_true)

private theorem block9984 : Holds capCheck 9984 10240 :=
  @tile capCheck 9984 256 (by kernel_check_true)

private theorem block10240 : Holds capCheck 10240 10496 :=
  @tile capCheck 10240 256 (by kernel_check_true)

private theorem block10496 : Holds capCheck 10496 10752 :=
  @tile capCheck 10496 256 (by kernel_check_true)

private theorem block10752 : Holds capCheck 10752 11008 :=
  @tile capCheck 10752 256 (by kernel_check_true)

private theorem block11008 : Holds capCheck 11008 11264 :=
  @tile capCheck 11008 256 (by kernel_check_true)

private theorem block11264 : Holds capCheck 11264 11520 :=
  @tile capCheck 11264 256 (by kernel_check_true)

private theorem block11520 : Holds capCheck 11520 11776 :=
  @tile capCheck 11520 256 (by kernel_check_true)

private theorem block11776 : Holds capCheck 11776 12032 :=
  @tile capCheck 11776 256 (by kernel_check_true)

private theorem block12032 : Holds capCheck 12032 12288 :=
  @tile capCheck 12032 256 (by kernel_check_true)

private theorem block12288 : Holds capCheck 12288 12544 :=
  @tile capCheck 12288 256 (by kernel_check_true)

private theorem block12544 : Holds capCheck 12544 12800 :=
  @tile capCheck 12544 256 (by kernel_check_true)

private theorem block12800 : Holds capCheck 12800 13056 :=
  @tile capCheck 12800 256 (by kernel_check_true)

private theorem block13056 : Holds capCheck 13056 13312 :=
  @tile capCheck 13056 256 (by kernel_check_true)

private theorem block13312 : Holds capCheck 13312 13568 :=
  @tile capCheck 13312 256 (by kernel_check_true)

private theorem block13568 : Holds capCheck 13568 13824 :=
  @tile capCheck 13568 256 (by kernel_check_true)

private theorem block13824 : Holds capCheck 13824 14080 :=
  @tile capCheck 13824 256 (by kernel_check_true)

private theorem block14080 : Holds capCheck 14080 14336 :=
  @tile capCheck 14080 256 (by kernel_check_true)

private theorem block14336 : Holds capCheck 14336 14592 :=
  @tile capCheck 14336 256 (by kernel_check_true)

private theorem block14592 : Holds capCheck 14592 14848 :=
  @tile capCheck 14592 256 (by kernel_check_true)

private theorem block14848 : Holds capCheck 14848 15104 :=
  @tile capCheck 14848 256 (by kernel_check_true)

private theorem block15104 : Holds capCheck 15104 15360 :=
  @tile capCheck 15104 256 (by kernel_check_true)

private theorem block15360 : Holds capCheck 15360 15616 :=
  @tile capCheck 15360 256 (by kernel_check_true)

private theorem block15616 : Holds capCheck 15616 15872 :=
  @tile capCheck 15616 256 (by kernel_check_true)

private theorem block15872 : Holds capCheck 15872 16128 :=
  @tile capCheck 15872 256 (by kernel_check_true)

private theorem block16128 : Holds capCheck 16128 16384 :=
  @tile capCheck 16128 256 (by kernel_check_true)

private theorem block16384 : Holds capCheck 16384 16640 :=
  @tile capCheck 16384 256 (by kernel_check_true)

private theorem block16640 : Holds capCheck 16640 16896 :=
  @tile capCheck 16640 256 (by kernel_check_true)

private theorem block16896 : Holds capCheck 16896 17152 :=
  @tile capCheck 16896 256 (by kernel_check_true)

private theorem block17152 : Holds capCheck 17152 17408 :=
  @tile capCheck 17152 256 (by kernel_check_true)

private theorem block17408 : Holds capCheck 17408 17664 :=
  @tile capCheck 17408 256 (by kernel_check_true)

private theorem block17664 : Holds capCheck 17664 17920 :=
  @tile capCheck 17664 256 (by kernel_check_true)

private theorem block17920 : Holds capCheck 17920 18176 :=
  @tile capCheck 17920 256 (by kernel_check_true)

private theorem block18176 : Holds capCheck 18176 18432 :=
  @tile capCheck 18176 256 (by kernel_check_true)

private theorem block18432 : Holds capCheck 18432 18688 :=
  @tile capCheck 18432 256 (by kernel_check_true)

private theorem block18688 : Holds capCheck 18688 18944 :=
  @tile capCheck 18688 256 (by kernel_check_true)

private theorem block18944 : Holds capCheck 18944 19200 :=
  @tile capCheck 18944 256 (by kernel_check_true)

private theorem block19200 : Holds capCheck 19200 19456 :=
  @tile capCheck 19200 256 (by kernel_check_true)

private theorem block19456 : Holds capCheck 19456 19712 :=
  @tile capCheck 19456 256 (by kernel_check_true)

private theorem block19712 : Holds capCheck 19712 19968 :=
  @tile capCheck 19712 256 (by kernel_check_true)

private theorem block19968 : Holds capCheck 19968 20224 :=
  @tile capCheck 19968 256 (by kernel_check_true)

private theorem block20224 : Holds capCheck 20224 20480 :=
  @tile capCheck 20224 256 (by kernel_check_true)

private theorem block20480 : Holds capCheck 20480 20736 :=
  @tile capCheck 20480 256 (by kernel_check_true)

private theorem block20736 : Holds capCheck 20736 20992 :=
  @tile capCheck 20736 256 (by kernel_check_true)

private theorem block20992 : Holds capCheck 20992 21248 :=
  @tile capCheck 20992 256 (by kernel_check_true)

private theorem block21248 : Holds capCheck 21248 21504 :=
  @tile capCheck 21248 256 (by kernel_check_true)

private theorem block21504 : Holds capCheck 21504 21760 :=
  @tile capCheck 21504 256 (by kernel_check_true)

private theorem block21760 : Holds capCheck 21760 22016 :=
  @tile capCheck 21760 256 (by kernel_check_true)

private theorem block22016 : Holds capCheck 22016 22272 :=
  @tile capCheck 22016 256 (by kernel_check_true)

private theorem block22272 : Holds capCheck 22272 22528 :=
  @tile capCheck 22272 256 (by kernel_check_true)

private theorem block22528 : Holds capCheck 22528 22784 :=
  @tile capCheck 22528 256 (by kernel_check_true)

private theorem block22784 : Holds capCheck 22784 23040 :=
  @tile capCheck 22784 256 (by kernel_check_true)

private theorem block23040 : Holds capCheck 23040 23296 :=
  @tile capCheck 23040 256 (by kernel_check_true)

private theorem block23296 : Holds capCheck 23296 23552 :=
  @tile capCheck 23296 256 (by kernel_check_true)

private theorem block23552 : Holds capCheck 23552 23808 :=
  @tile capCheck 23552 256 (by kernel_check_true)

private theorem block23808 : Holds capCheck 23808 24064 :=
  @tile capCheck 23808 256 (by kernel_check_true)

private theorem block24064 : Holds capCheck 24064 24320 :=
  @tile capCheck 24064 256 (by kernel_check_true)

private theorem block24320 : Holds capCheck 24320 24576 :=
  @tile capCheck 24320 256 (by kernel_check_true)

private theorem block24576 : Holds capCheck 24576 24832 :=
  @tile capCheck 24576 256 (by kernel_check_true)

private theorem block24832 : Holds capCheck 24832 25088 :=
  @tile capCheck 24832 256 (by kernel_check_true)

private theorem block25088 : Holds capCheck 25088 25344 :=
  @tile capCheck 25088 256 (by kernel_check_true)

private theorem block25344 : Holds capCheck 25344 25600 :=
  @tile capCheck 25344 256 (by kernel_check_true)

private theorem block25600 : Holds capCheck 25600 25856 :=
  @tile capCheck 25600 256 (by kernel_check_true)

private theorem block25856 : Holds capCheck 25856 26112 :=
  @tile capCheck 25856 256 (by kernel_check_true)

private theorem block26112 : Holds capCheck 26112 26368 :=
  @tile capCheck 26112 256 (by kernel_check_true)

private theorem block26368 : Holds capCheck 26368 26624 :=
  @tile capCheck 26368 256 (by kernel_check_true)

private theorem block26624 : Holds capCheck 26624 26880 :=
  @tile capCheck 26624 256 (by kernel_check_true)

private theorem block26880 : Holds capCheck 26880 27136 :=
  @tile capCheck 26880 256 (by kernel_check_true)

private theorem block27136 : Holds capCheck 27136 27392 :=
  @tile capCheck 27136 256 (by kernel_check_true)

private theorem block27392 : Holds capCheck 27392 27648 :=
  @tile capCheck 27392 256 (by kernel_check_true)

private theorem block27648 : Holds capCheck 27648 27904 :=
  @tile capCheck 27648 256 (by kernel_check_true)

private theorem block27904 : Holds capCheck 27904 28160 :=
  @tile capCheck 27904 256 (by kernel_check_true)

private theorem block28160 : Holds capCheck 28160 28416 :=
  @tile capCheck 28160 256 (by kernel_check_true)

private theorem block28416 : Holds capCheck 28416 28672 :=
  @tile capCheck 28416 256 (by kernel_check_true)

private theorem block28672 : Holds capCheck 28672 28928 :=
  @tile capCheck 28672 256 (by kernel_check_true)

private theorem block28928 : Holds capCheck 28928 29184 :=
  @tile capCheck 28928 256 (by kernel_check_true)

private theorem block29184 : Holds capCheck 29184 29440 :=
  @tile capCheck 29184 256 (by kernel_check_true)

private theorem block29440 : Holds capCheck 29440 29696 :=
  @tile capCheck 29440 256 (by kernel_check_true)

private theorem block29696 : Holds capCheck 29696 29952 :=
  @tile capCheck 29696 256 (by kernel_check_true)

private theorem block29952 : Holds capCheck 29952 30208 :=
  @tile capCheck 29952 256 (by kernel_check_true)

private theorem block30208 : Holds capCheck 30208 30464 :=
  @tile capCheck 30208 256 (by kernel_check_true)

private theorem block30464 : Holds capCheck 30464 30720 :=
  @tile capCheck 30464 256 (by kernel_check_true)

private theorem block30720 : Holds capCheck 30720 30976 :=
  @tile capCheck 30720 256 (by kernel_check_true)

private theorem block30976 : Holds capCheck 30976 31232 :=
  @tile capCheck 30976 256 (by kernel_check_true)

private theorem block31232 : Holds capCheck 31232 31488 :=
  @tile capCheck 31232 256 (by kernel_check_true)

private theorem block31488 : Holds capCheck 31488 31744 :=
  @tile capCheck 31488 256 (by kernel_check_true)

private theorem block31744 : Holds capCheck 31744 32000 :=
  @tile capCheck 31744 256 (by kernel_check_true)

private theorem block32000 : Holds capCheck 32000 32256 :=
  @tile capCheck 32000 256 (by kernel_check_true)

private theorem block32256 : Holds capCheck 32256 32512 :=
  @tile capCheck 32256 256 (by kernel_check_true)

private theorem block32512 : Holds capCheck 32512 32768 :=
  @tile capCheck 32512 256 (by kernel_check_true)

theorem allCaps : Holds capCheck 0 32768 :=
  (join (join (join (join (join (join (join block0 block256) (join block512 block768)) (join (join block1024 block1280) (join block1536 block1792))) (join (join (join block2048 block2304) (join block2560 block2816)) (join (join block3072 block3328) (join block3584 block3840)))) (join (join (join (join block4096 block4352) (join block4608 block4864)) (join (join block5120 block5376) (join block5632 block5888))) (join (join (join block6144 block6400) (join block6656 block6912)) (join (join block7168 block7424) (join block7680 block7936))))) (join (join (join (join (join block8192 block8448) (join block8704 block8960)) (join (join block9216 block9472) (join block9728 block9984))) (join (join (join block10240 block10496) (join block10752 block11008)) (join (join block11264 block11520) (join block11776 block12032)))) (join (join (join (join block12288 block12544) (join block12800 block13056)) (join (join block13312 block13568) (join block13824 block14080))) (join (join (join block14336 block14592) (join block14848 block15104)) (join (join block15360 block15616) (join block15872 block16128)))))) (join (join (join (join (join (join block16384 block16640) (join block16896 block17152)) (join (join block17408 block17664) (join block17920 block18176))) (join (join (join block18432 block18688) (join block18944 block19200)) (join (join block19456 block19712) (join block19968 block20224)))) (join (join (join (join block20480 block20736) (join block20992 block21248)) (join (join block21504 block21760) (join block22016 block22272))) (join (join (join block22528 block22784) (join block23040 block23296)) (join (join block23552 block23808) (join block24064 block24320))))) (join (join (join (join (join block24576 block24832) (join block25088 block25344)) (join (join block25600 block25856) (join block26112 block26368))) (join (join (join block26624 block26880) (join block27136 block27392)) (join (join block27648 block27904) (join block28160 block28416)))) (join (join (join (join block28672 block28928) (join block29184 block29440)) (join (join block29696 block29952) (join block30208 block30464))) (join (join (join block30720 block30976) (join block31232 block31488)) (join (join block31744 block32000) (join block32256 block32512)))))))

end Levine.RankThreeLowModel
