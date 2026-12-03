import Levine.PhysicalLeaderMass
import Levine.Quotient.Archive.Dims5
import Levine.Quotient.CensusBoolean

/-! The mass test for the rank-five archive uses the table of Hamming
distances already proved for all 2,048 quotient words. -/
namespace Levine.RankFiveMass

open SpaceCensus SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536

def heavy (k : ℕ) := (0x8f3c347b007fea1763f9de6078ce119f6ffdfdb8bee207ff9877df8ba62c2dff7e7fff5a1effbffffe6f9d5dd77e7f79feffb7dbf8365ef7f5ee6c17af2c30060b0430040f108a244745388109e3432e923a3703203af476efdfaaf031537c7be876a2aa0b5c48e47177fcfedcdb42313ff5a9e71e63afb3ff65a6d983124a4d91fd72d35dbcd1ed8fbcee1b8ad5536a2b1acefd51cf4127729c015f8000033e1f84a204c642d193c60004051020032188740000060e5fd7cb39b5064780e8a00264052e420810095200000078607d0f89ce7fe0121ae8aa2b38007fa044edbe0886edfeede6e9a631f91e2fbfa573fbccf88ff57fb077b76ddf4b8ede06677f813087fd6c4f13cdace3ecb78a87f2d9013fe4c77caeaa38ca55d01fcb36e50cf98685550ca48288510b8181641002857863ed989584a5fcf908794038589c33b60818895ec82118231940c8020508c4510434407883116101080300c60c60c0002dd000c5f98b701b5defdcae9ce3a140c0404160035084003433c071e8fd1cd404000c840cc801387800088800202000044180100420e79010083168b976b696e3f11d18d0708a02a15041b2d45b4000212f918a607e34fe3a04005068691c00471600852c15a20119042a4010cc4200823bb0b674040000480028a028040c2fe802243020700c3ea08019c81028546407fa010088c8a300800800460002188123920098400800810191200042005000000000500084000000e0000000000 : ℕ).testBit k

theorem count : ((List.range (Archive.count 5)).filter heavy).length = 1808 := by decide +kernel

private def lookupCost : Basis → Code → ℕ
  | [], w => Packed.value Packed.leaders w
  | a::b, w => lookupCost b w + lookupCost b (wordXor w a)

private theorem lookup_eq (b : Basis) (w : Code) : lookupCost b w = Packed.rawCost b w := by
  induction b generalizing w with
  | nil => exact Packed.leaders_spec w
  | cons a b ih => simp only [lookupCost, Packed.rawCost, ih]

private def test (k : ℕ) := !heavy k || decide (110 ≤ lookupCost (Archive.basis 5 k) 0)

private theorem block0 : Holds test 0 64 := @tile test 0 64 (by kernel_check_true)
private theorem block64 : Holds test 64 128 := @tile test 64 64 (by kernel_check_true)
private theorem block128 : Holds test 128 192 := @tile test 128 64 (by kernel_check_true)
private theorem block192 : Holds test 192 256 := @tile test 192 64 (by kernel_check_true)
private theorem block256 : Holds test 256 320 := @tile test 256 64 (by kernel_check_true)
private theorem block320 : Holds test 320 384 := @tile test 320 64 (by kernel_check_true)
private theorem block384 : Holds test 384 448 := @tile test 384 64 (by kernel_check_true)
private theorem block448 : Holds test 448 512 := @tile test 448 64 (by kernel_check_true)
private theorem block512 : Holds test 512 576 := @tile test 512 64 (by kernel_check_true)
private theorem block576 : Holds test 576 640 := @tile test 576 64 (by kernel_check_true)
private theorem block640 : Holds test 640 704 := @tile test 640 64 (by kernel_check_true)
private theorem block704 : Holds test 704 768 := @tile test 704 64 (by kernel_check_true)
private theorem block768 : Holds test 768 832 := @tile test 768 64 (by kernel_check_true)
private theorem block832 : Holds test 832 896 := @tile test 832 64 (by kernel_check_true)
private theorem block896 : Holds test 896 960 := @tile test 896 64 (by kernel_check_true)
private theorem block960 : Holds test 960 1024 := @tile test 960 64 (by kernel_check_true)
private theorem block1024 : Holds test 1024 1088 := @tile test 1024 64 (by kernel_check_true)
private theorem block1088 : Holds test 1088 1152 := @tile test 1088 64 (by kernel_check_true)
private theorem block1152 : Holds test 1152 1216 := @tile test 1152 64 (by kernel_check_true)
private theorem block1216 : Holds test 1216 1280 := @tile test 1216 64 (by kernel_check_true)
private theorem block1280 : Holds test 1280 1344 := @tile test 1280 64 (by kernel_check_true)
private theorem block1344 : Holds test 1344 1408 := @tile test 1344 64 (by kernel_check_true)
private theorem block1408 : Holds test 1408 1472 := @tile test 1408 64 (by kernel_check_true)
private theorem block1472 : Holds test 1472 1536 := @tile test 1472 64 (by kernel_check_true)
private theorem block1536 : Holds test 1536 1600 := @tile test 1536 64 (by kernel_check_true)
private theorem block1600 : Holds test 1600 1664 := @tile test 1600 64 (by kernel_check_true)
private theorem block1664 : Holds test 1664 1728 := @tile test 1664 64 (by kernel_check_true)
private theorem block1728 : Holds test 1728 1792 := @tile test 1728 64 (by kernel_check_true)
private theorem block1792 : Holds test 1792 1856 := @tile test 1792 64 (by kernel_check_true)
private theorem block1856 : Holds test 1856 1920 := @tile test 1856 64 (by kernel_check_true)
private theorem block1920 : Holds test 1920 1984 := @tile test 1920 64 (by kernel_check_true)
private theorem block1984 : Holds test 1984 2048 := @tile test 1984 64 (by kernel_check_true)
private theorem block2048 : Holds test 2048 2112 := @tile test 2048 64 (by kernel_check_true)
private theorem block2112 : Holds test 2112 2176 := @tile test 2112 64 (by kernel_check_true)
private theorem block2176 : Holds test 2176 2240 := @tile test 2176 64 (by kernel_check_true)
private theorem block2240 : Holds test 2240 2304 := @tile test 2240 64 (by kernel_check_true)
private theorem block2304 : Holds test 2304 2368 := @tile test 2304 64 (by kernel_check_true)
private theorem block2368 : Holds test 2368 2432 := @tile test 2368 64 (by kernel_check_true)
private theorem block2432 : Holds test 2432 2496 := @tile test 2432 64 (by kernel_check_true)
private theorem block2496 : Holds test 2496 2560 := @tile test 2496 64 (by kernel_check_true)
private theorem block2560 : Holds test 2560 2624 := @tile test 2560 64 (by kernel_check_true)
private theorem block2624 : Holds test 2624 2688 := @tile test 2624 64 (by kernel_check_true)
private theorem block2688 : Holds test 2688 2752 := @tile test 2688 64 (by kernel_check_true)
private theorem block2752 : Holds test 2752 2816 := @tile test 2752 64 (by kernel_check_true)
private theorem block2816 : Holds test 2816 2880 := @tile test 2816 64 (by kernel_check_true)
private theorem block2880 : Holds test 2880 2944 := @tile test 2880 64 (by kernel_check_true)
private theorem block2944 : Holds test 2944 3008 := @tile test 2944 64 (by kernel_check_true)
private theorem block3008 : Holds test 3008 3072 := @tile test 3008 64 (by kernel_check_true)
private theorem block3072 : Holds test 3072 3136 := @tile test 3072 64 (by kernel_check_true)
private theorem block3136 : Holds test 3136 3200 := @tile test 3136 64 (by kernel_check_true)
private theorem block3200 : Holds test 3200 3264 := @tile test 3200 64 (by kernel_check_true)
private theorem block3264 : Holds test 3264 3328 := @tile test 3264 64 (by kernel_check_true)
private theorem block3328 : Holds test 3328 3392 := @tile test 3328 64 (by kernel_check_true)
private theorem block3392 : Holds test 3392 3456 := @tile test 3392 64 (by kernel_check_true)
private theorem block3456 : Holds test 3456 3520 := @tile test 3456 64 (by kernel_check_true)
private theorem block3520 : Holds test 3520 3584 := @tile test 3520 64 (by kernel_check_true)
private theorem block3584 : Holds test 3584 3648 := @tile test 3584 64 (by kernel_check_true)
private theorem block3648 : Holds test 3648 3712 := @tile test 3648 64 (by kernel_check_true)
private theorem block3712 : Holds test 3712 3776 := @tile test 3712 64 (by kernel_check_true)
private theorem block3776 : Holds test 3776 3840 := @tile test 3776 64 (by kernel_check_true)
private theorem block3840 : Holds test 3840 3904 := @tile test 3840 64 (by kernel_check_true)
private theorem block3904 : Holds test 3904 3968 := @tile test 3904 64 (by kernel_check_true)
private theorem block3968 : Holds test 3968 4032 := @tile test 3968 64 (by kernel_check_true)
private theorem block4032 : Holds test 4032 4096 := @tile test 4032 64 (by kernel_check_true)
private theorem block4096 : Holds test 4096 4160 := @tile test 4096 64 (by kernel_check_true)
private theorem block4160 : Holds test 4160 4224 := @tile test 4160 64 (by kernel_check_true)
private theorem block4224 : Holds test 4224 4288 := @tile test 4224 64 (by kernel_check_true)
private theorem block4288 : Holds test 4288 4349 := @tile test 4288 61 (by kernel_check_true)

private theorem table : Holds test 0 (Archive.count 5) := (join (join (join (join (join (join block0 block64) (join block128 block192)) (join (join block256 block320) (join block384 block448))) (join (join (join block512 block576) (join block640 block704)) (join (join block768 block832) (join block896 (join block960 block1024))))) (join (join (join (join block1088 block1152) (join block1216 block1280)) (join (join block1344 block1408) (join block1472 block1536))) (join (join (join block1600 block1664) (join block1728 block1792)) (join (join block1856 block1920) (join block1984 (join block2048 block2112)))))) (join (join (join (join (join block2176 block2240) (join block2304 block2368)) (join (join block2432 block2496) (join block2560 block2624))) (join (join (join block2688 block2752) (join block2816 block2880)) (join (join block2944 block3008) (join block3072 (join block3136 block3200))))) (join (join (join (join block3264 block3328) (join block3392 block3456)) (join (join block3520 block3584) (join block3648 block3712))) (join (join (join block3776 block3840) (join block3904 block3968)) (join (join block4032 block4096) (join block4160 (join block4224 block4288)))))))

theorem lower (k : Fin (Archive.count 5)) (h : heavy k.val = true) :
    110 ≤ mass (decode (Archive.basis 5 k.val)) := by
  have num : 110 ≤ lookupCost (Archive.basis 5 k.val) 0 := by
    simpa only [test,h,Bool.not_true,Bool.false_or,decide_eq_true_eq] using
      table k.val (Nat.zero_le _) k.isLt
  rw [lookup_eq, ← Packed.cost_value] at num
  rw [PhysicalLeaderMass.packed_mass (Archive.dims5 k.val (Nat.zero_le _) k.isLt)]
  exact_mod_cast num

end Levine.RankFiveMass
