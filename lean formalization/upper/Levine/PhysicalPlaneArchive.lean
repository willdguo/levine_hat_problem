import Levine.PhysicalPlaneRows
import Levine.Quotient.Archive.Bases
import Levine.Quotient.CensusBoolean
import Levine.Quotient.CensusTable

namespace Levine.PhysicalPlaneArchive

open PhysicalPlaneRows SpaceCensus SpaceCensus.CensusTable

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def normal2 (k : ℕ) : Normal := if (0x1:ℕ).testBit k then 14 else if (0x200000000000000000000000000000000:ℕ).testBit k then 12 else if (0x1980000000:ℕ).testBit k then 9 else if (0xc00000000000300000000000180c8094:ℕ).testBit k then 1 else 0
private def normal3 (k : ℕ) : Normal := if (0x18000000000001400:ℕ).testBit k then 9 else if (0x200080600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000:ℕ).testBit k then 6 else if (0x20018000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c400000000000001200000000002600000000980000010000000000000000000000000000000004000c00000c080000040000000000120000000000000002000000800000000608000000010a:ℕ).testBit k then 1 else 0
private def normal4 (k : ℕ) : Normal := if (0x820000000000000000000000000000000000000000000000000000000000000000000000000000:ℕ).testBit k then 6 else if (0x1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000400100000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000003800000000300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000800000000000000000000000000000000100830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000400030000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c08000800000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000005400000000140002000000000202002200:ℕ).testBit k then 1 else 0
private def normal5 (k : ℕ) : Normal := if (0x1002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001800000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000040000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000200002800000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000400000000000000000000000000000010200000000000:ℕ).testBit k then 1 else 0
private def normal6 (k : ℕ) : Normal := if (0x200000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000004000000000000000000000000000000100000004000000000000000000000:ℕ).testBit k then 1 else 0
private def normal7 (k : ℕ) : Normal := if (0x200000:ℕ).testBit k then 1 else 0

def normal (r k : ℕ) : Normal :=
  match r with
  | 2 => normal2 k
  | 3 => normal3 k
  | 4 => normal4 k
  | 5 => normal5 k
  | 6 => normal6 k
  | 7 => normal7 k
  | _ => 0

private def test (r k : ℕ) := normal r k==0 || fits (normal r k) (Archive.basis r k)

private theorem part2_0 : Holds (test 2) 0 130 := @tile (test 2) 0 130 (by kernel_check_true)
private theorem rows2 : Holds (test 2) 0 (Archive.count 2) := part2_0
private theorem part3_0 : Holds (test 3) 0 256 := @tile (test 3) 0 256 (by kernel_check_true)
private theorem part3_256 : Holds (test 3) 256 512 := @tile (test 3) 256 256 (by kernel_check_true)
private theorem part3_512 : Holds (test 3) 512 768 := @tile (test 3) 512 256 (by kernel_check_true)
private theorem part3_768 : Holds (test 3) 768 1024 := @tile (test 3) 768 256 (by kernel_check_true)
private theorem part3_1024 : Holds (test 3) 1024 1280 := @tile (test 3) 1024 256 (by kernel_check_true)
private theorem part3_1280 : Holds (test 3) 1280 1522 := @tile (test 3) 1280 242 (by kernel_check_true)
private theorem rows3 : Holds (test 3) 0 (Archive.count 3) := (join (join part3_0 (join part3_256 part3_512)) (join part3_768 (join part3_1024 part3_1280)))
private theorem part4_0 : Holds (test 4) 0 256 := @tile (test 4) 0 256 (by kernel_check_true)
private theorem part4_256 : Holds (test 4) 256 512 := @tile (test 4) 256 256 (by kernel_check_true)
private theorem part4_512 : Holds (test 4) 512 768 := @tile (test 4) 512 256 (by kernel_check_true)
private theorem part4_768 : Holds (test 4) 768 1024 := @tile (test 4) 768 256 (by kernel_check_true)
private theorem part4_1024 : Holds (test 4) 1024 1280 := @tile (test 4) 1024 256 (by kernel_check_true)
private theorem part4_1280 : Holds (test 4) 1280 1536 := @tile (test 4) 1280 256 (by kernel_check_true)
private theorem part4_1536 : Holds (test 4) 1536 1792 := @tile (test 4) 1536 256 (by kernel_check_true)
private theorem part4_1792 : Holds (test 4) 1792 2048 := @tile (test 4) 1792 256 (by kernel_check_true)
private theorem part4_2048 : Holds (test 4) 2048 2304 := @tile (test 4) 2048 256 (by kernel_check_true)
private theorem part4_2304 : Holds (test 4) 2304 2560 := @tile (test 4) 2304 256 (by kernel_check_true)
private theorem part4_2560 : Holds (test 4) 2560 2816 := @tile (test 4) 2560 256 (by kernel_check_true)
private theorem part4_2816 : Holds (test 4) 2816 3072 := @tile (test 4) 2816 256 (by kernel_check_true)
private theorem part4_3072 : Holds (test 4) 3072 3328 := @tile (test 4) 3072 256 (by kernel_check_true)
private theorem part4_3328 : Holds (test 4) 3328 3584 := @tile (test 4) 3328 256 (by kernel_check_true)
private theorem part4_3584 : Holds (test 4) 3584 3840 := @tile (test 4) 3584 256 (by kernel_check_true)
private theorem part4_3840 : Holds (test 4) 3840 4096 := @tile (test 4) 3840 256 (by kernel_check_true)
private theorem part4_4096 : Holds (test 4) 4096 4352 := @tile (test 4) 4096 256 (by kernel_check_true)
private theorem part4_4352 : Holds (test 4) 4352 4608 := @tile (test 4) 4352 256 (by kernel_check_true)
private theorem part4_4608 : Holds (test 4) 4608 4864 := @tile (test 4) 4608 256 (by kernel_check_true)
private theorem part4_4864 : Holds (test 4) 4864 5120 := @tile (test 4) 4864 256 (by kernel_check_true)
private theorem part4_5120 : Holds (test 4) 5120 5376 := @tile (test 4) 5120 256 (by kernel_check_true)
private theorem part4_5376 : Holds (test 4) 5376 5632 := @tile (test 4) 5376 256 (by kernel_check_true)
private theorem part4_5632 : Holds (test 4) 5632 5888 := @tile (test 4) 5632 256 (by kernel_check_true)
private theorem part4_5888 : Holds (test 4) 5888 5952 := @tile (test 4) 5888 64 (by kernel_check_true)
private theorem rows4 : Holds (test 4) 0 (Archive.count 4) := (join (join (join (join part4_0 (join part4_256 part4_512)) (join part4_768 (join part4_1024 part4_1280))) (join (join part4_1536 (join part4_1792 part4_2048)) (join part4_2304 (join part4_2560 part4_2816)))) (join (join (join part4_3072 (join part4_3328 part4_3584)) (join part4_3840 (join part4_4096 part4_4352))) (join (join part4_4608 (join part4_4864 part4_5120)) (join part4_5376 (join part4_5632 part4_5888)))))
private theorem part5_0 : Holds (test 5) 0 256 := @tile (test 5) 0 256 (by kernel_check_true)
private theorem part5_256 : Holds (test 5) 256 512 := @tile (test 5) 256 256 (by kernel_check_true)
private theorem part5_512 : Holds (test 5) 512 768 := @tile (test 5) 512 256 (by kernel_check_true)
private theorem part5_768 : Holds (test 5) 768 1024 := @tile (test 5) 768 256 (by kernel_check_true)
private theorem part5_1024 : Holds (test 5) 1024 1280 := @tile (test 5) 1024 256 (by kernel_check_true)
private theorem part5_1280 : Holds (test 5) 1280 1536 := @tile (test 5) 1280 256 (by kernel_check_true)
private theorem part5_1536 : Holds (test 5) 1536 1792 := @tile (test 5) 1536 256 (by kernel_check_true)
private theorem part5_1792 : Holds (test 5) 1792 2048 := @tile (test 5) 1792 256 (by kernel_check_true)
private theorem part5_2048 : Holds (test 5) 2048 2304 := @tile (test 5) 2048 256 (by kernel_check_true)
private theorem part5_2304 : Holds (test 5) 2304 2560 := @tile (test 5) 2304 256 (by kernel_check_true)
private theorem part5_2560 : Holds (test 5) 2560 2816 := @tile (test 5) 2560 256 (by kernel_check_true)
private theorem part5_2816 : Holds (test 5) 2816 3072 := @tile (test 5) 2816 256 (by kernel_check_true)
private theorem part5_3072 : Holds (test 5) 3072 3328 := @tile (test 5) 3072 256 (by kernel_check_true)
private theorem part5_3328 : Holds (test 5) 3328 3584 := @tile (test 5) 3328 256 (by kernel_check_true)
private theorem part5_3584 : Holds (test 5) 3584 3840 := @tile (test 5) 3584 256 (by kernel_check_true)
private theorem part5_3840 : Holds (test 5) 3840 4096 := @tile (test 5) 3840 256 (by kernel_check_true)
private theorem part5_4096 : Holds (test 5) 4096 4349 := @tile (test 5) 4096 253 (by kernel_check_true)
private theorem rows5 : Holds (test 5) 0 (Archive.count 5) := (join (join (join (join part5_0 part5_256) (join part5_512 part5_768)) (join (join part5_1024 part5_1280) (join part5_1536 part5_1792))) (join (join (join part5_2048 part5_2304) (join part5_2560 part5_2816)) (join (join part5_3072 part5_3328) (join part5_3584 (join part5_3840 part5_4096)))))
private theorem part6_0 : Holds (test 6) 0 256 := @tile (test 6) 0 256 (by kernel_check_true)
private theorem part6_256 : Holds (test 6) 256 512 := @tile (test 6) 256 256 (by kernel_check_true)
private theorem part6_512 : Holds (test 6) 512 648 := @tile (test 6) 512 136 (by kernel_check_true)
private theorem rows6 : Holds (test 6) 0 (Archive.count 6) := (join part6_0 (join part6_256 part6_512))
private theorem part7_0 : Holds (test 7) 0 37 := @tile (test 7) 0 37 (by kernel_check_true)
private theorem rows7 : Holds (test 7) 0 (Archive.count 7) := part7_0

private theorem rows {r : ℕ} (lo : 2≤r) (hi : r≤7) : Holds (test r) 0 (Archive.count r) := by
  interval_cases r
  · exact rows2
  · exact rows3
  · exact rows4
  · exact rows5
  · exact rows6
  · exact rows7

theorem excludes {r : ℕ} (lo : 2≤r) (hi : r≤7) (k : Fin (Archive.count r))
    (selected : normal r k.val≠0) {n : ℕ} (i j : CutSpace.Point → Fin n) (distinct : ∀ v,i v≠j v) :
    ¬ LinearMap.range (QuotientBridge.projected i j) ≤ decode (Archive.basis r k.val) := by
  apply PhysicalPlaneRows.excludes _ selected _ _ _ _ distinct
  have h := rows lo hi k.val (Nat.zero_le _) k.isLt
  simpa [test,selected] using h

end Levine.PhysicalPlaneArchive
