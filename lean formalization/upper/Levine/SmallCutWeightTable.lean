import Levine.ShortCutNumerics
import Levine.RankSevenDistance
import Levine.GradientMask
import Levine.Quotient.CensusBoolean
import Levine.Quotient.CensusTable

/-! The weight attached to a short cut is half of a lower bound on its
distance penalty. A cut meeting every exterior in at most three, two,
or one positions receives weight one, two, or three, respectively.
The empty cut receives weight four. -/
namespace Levine.SmallCutWeight

open Anchor CutSpace QuotientBridge GradientMask RankSeven Finset SpaceCensus.CensusTable
open private pop_eq_sum from Levine.QuotientCoding
open private zero_member from Levine.RankSevenDistance
open scoped BigOperators

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def test (m : ℕ) : Bool := weight m == 0 || (List.finRange 16).all (fun a =>
  decide (Quotient.pop15 (m &&& Quotient.simplexMask a.val) + weight m ≤ 4))

private theorem part0 : Holds test 0 512 := @tile test 0 512 (by kernel_check_true)
private theorem part512 : Holds test 512 1024 := @tile test 512 512 (by kernel_check_true)
private theorem part1024 : Holds test 1024 1536 := @tile test 1024 512 (by kernel_check_true)
private theorem part1536 : Holds test 1536 2048 := @tile test 1536 512 (by kernel_check_true)
private theorem part2048 : Holds test 2048 2560 := @tile test 2048 512 (by kernel_check_true)
private theorem part2560 : Holds test 2560 3072 := @tile test 2560 512 (by kernel_check_true)
private theorem part3072 : Holds test 3072 3584 := @tile test 3072 512 (by kernel_check_true)
private theorem part3584 : Holds test 3584 4096 := @tile test 3584 512 (by kernel_check_true)
private theorem part4096 : Holds test 4096 4608 := @tile test 4096 512 (by kernel_check_true)
private theorem part4608 : Holds test 4608 5120 := @tile test 4608 512 (by kernel_check_true)
private theorem part5120 : Holds test 5120 5632 := @tile test 5120 512 (by kernel_check_true)
private theorem part5632 : Holds test 5632 6144 := @tile test 5632 512 (by kernel_check_true)
private theorem part6144 : Holds test 6144 6656 := @tile test 6144 512 (by kernel_check_true)
private theorem part6656 : Holds test 6656 7168 := @tile test 6656 512 (by kernel_check_true)
private theorem part7168 : Holds test 7168 7680 := @tile test 7168 512 (by kernel_check_true)
private theorem part7680 : Holds test 7680 8192 := @tile test 7680 512 (by kernel_check_true)
private theorem part8192 : Holds test 8192 8704 := @tile test 8192 512 (by kernel_check_true)
private theorem part8704 : Holds test 8704 9216 := @tile test 8704 512 (by kernel_check_true)
private theorem part9216 : Holds test 9216 9728 := @tile test 9216 512 (by kernel_check_true)
private theorem part9728 : Holds test 9728 10240 := @tile test 9728 512 (by kernel_check_true)
private theorem part10240 : Holds test 10240 10752 := @tile test 10240 512 (by kernel_check_true)
private theorem part10752 : Holds test 10752 11264 := @tile test 10752 512 (by kernel_check_true)
private theorem part11264 : Holds test 11264 11776 := @tile test 11264 512 (by kernel_check_true)
private theorem part11776 : Holds test 11776 12288 := @tile test 11776 512 (by kernel_check_true)
private theorem part12288 : Holds test 12288 12800 := @tile test 12288 512 (by kernel_check_true)
private theorem part12800 : Holds test 12800 13312 := @tile test 12800 512 (by kernel_check_true)
private theorem part13312 : Holds test 13312 13824 := @tile test 13312 512 (by kernel_check_true)
private theorem part13824 : Holds test 13824 14336 := @tile test 13824 512 (by kernel_check_true)
private theorem part14336 : Holds test 14336 14848 := @tile test 14336 512 (by kernel_check_true)
private theorem part14848 : Holds test 14848 15360 := @tile test 14848 512 (by kernel_check_true)
private theorem part15360 : Holds test 15360 15872 := @tile test 15360 512 (by kernel_check_true)
private theorem part15872 : Holds test 15872 16384 := @tile test 15872 512 (by kernel_check_true)
private theorem part16384 : Holds test 16384 16896 := @tile test 16384 512 (by kernel_check_true)
private theorem part16896 : Holds test 16896 17408 := @tile test 16896 512 (by kernel_check_true)
private theorem part17408 : Holds test 17408 17920 := @tile test 17408 512 (by kernel_check_true)
private theorem part17920 : Holds test 17920 18432 := @tile test 17920 512 (by kernel_check_true)
private theorem part18432 : Holds test 18432 18944 := @tile test 18432 512 (by kernel_check_true)
private theorem part18944 : Holds test 18944 19456 := @tile test 18944 512 (by kernel_check_true)
private theorem part19456 : Holds test 19456 19968 := @tile test 19456 512 (by kernel_check_true)
private theorem part19968 : Holds test 19968 20480 := @tile test 19968 512 (by kernel_check_true)
private theorem part20480 : Holds test 20480 20992 := @tile test 20480 512 (by kernel_check_true)
private theorem part20992 : Holds test 20992 21504 := @tile test 20992 512 (by kernel_check_true)
private theorem part21504 : Holds test 21504 22016 := @tile test 21504 512 (by kernel_check_true)
private theorem part22016 : Holds test 22016 22528 := @tile test 22016 512 (by kernel_check_true)
private theorem part22528 : Holds test 22528 23040 := @tile test 22528 512 (by kernel_check_true)
private theorem part23040 : Holds test 23040 23552 := @tile test 23040 512 (by kernel_check_true)
private theorem part23552 : Holds test 23552 24064 := @tile test 23552 512 (by kernel_check_true)
private theorem part24064 : Holds test 24064 24576 := @tile test 24064 512 (by kernel_check_true)
private theorem part24576 : Holds test 24576 25088 := @tile test 24576 512 (by kernel_check_true)
private theorem part25088 : Holds test 25088 25600 := @tile test 25088 512 (by kernel_check_true)
private theorem part25600 : Holds test 25600 26112 := @tile test 25600 512 (by kernel_check_true)
private theorem part26112 : Holds test 26112 26624 := @tile test 26112 512 (by kernel_check_true)
private theorem part26624 : Holds test 26624 27136 := @tile test 26624 512 (by kernel_check_true)
private theorem part27136 : Holds test 27136 27648 := @tile test 27136 512 (by kernel_check_true)
private theorem part27648 : Holds test 27648 28160 := @tile test 27648 512 (by kernel_check_true)
private theorem part28160 : Holds test 28160 28672 := @tile test 28160 512 (by kernel_check_true)
private theorem part28672 : Holds test 28672 29184 := @tile test 28672 512 (by kernel_check_true)
private theorem part29184 : Holds test 29184 29696 := @tile test 29184 512 (by kernel_check_true)
private theorem part29696 : Holds test 29696 30208 := @tile test 29696 512 (by kernel_check_true)
private theorem part30208 : Holds test 30208 30720 := @tile test 30208 512 (by kernel_check_true)
private theorem part30720 : Holds test 30720 31232 := @tile test 30720 512 (by kernel_check_true)
private theorem part31232 : Holds test 31232 31744 := @tile test 31232 512 (by kernel_check_true)
private theorem part31744 : Holds test 31744 32256 := @tile test 31744 512 (by kernel_check_true)
private theorem part32256 : Holds test 32256 32768 := @tile test 32256 512 (by kernel_check_true)

theorem table : Holds test 0 32768 := (join (join (join (join (join (join part0 part512) (join part1024 part1536)) (join (join part2048 part2560) (join part3072 part3584))) (join (join (join part4096 part4608) (join part5120 part5632)) (join (join part6144 part6656) (join part7168 part7680)))) (join (join (join (join part8192 part8704) (join part9216 part9728)) (join (join part10240 part10752) (join part11264 part11776))) (join (join (join part12288 part12800) (join part13312 part13824)) (join (join part14336 part14848) (join part15360 part15872))))) (join (join (join (join (join part16384 part16896) (join part17408 part17920)) (join (join part18432 part18944) (join part19456 part19968))) (join (join (join part20480 part20992) (join part21504 part22016)) (join (join part22528 part23040) (join part23552 part24064)))) (join (join (join (join part24576 part25088) (join part25600 part26112)) (join (join part26624 part27136) (join part27648 part28160))) (join (join (join part28672 part29184) (join part29696 part30208)) (join (join part30720 part31232) (join part31744 part32256))))))

end Levine.SmallCutWeight
