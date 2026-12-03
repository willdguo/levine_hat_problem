import Levine.BookJoint.PackedTable9

namespace Levine.BookPair.Joint
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem slice0000 : packedInterval 0 148 113 47185 PackedSeats9.packed 0 32 = true := by kernel_check_true

private theorem slice0032 : packedInterval 0 148 113 47185 PackedSeats9.packed 32 32 = true := by kernel_check_true

private theorem slice0064 : packedInterval 0 148 113 47185 PackedSeats9.packed 64 32 = true := by kernel_check_true

private theorem slice0096 : packedInterval 0 148 113 47185 PackedSeats9.packed 96 32 = true := by kernel_check_true

private theorem slice0128 : packedInterval 0 148 113 47185 PackedSeats9.packed 128 32 = true := by kernel_check_true

private theorem slice0160 : packedInterval 0 148 113 47185 PackedSeats9.packed 160 32 = true := by kernel_check_true

private theorem slice0192 : packedInterval 0 148 113 47185 PackedSeats9.packed 192 32 = true := by kernel_check_true

private theorem slice0224 : packedInterval 0 148 113 47185 PackedSeats9.packed 224 32 = true := by kernel_check_true

private theorem slice0256 : packedInterval 0 148 113 47185 PackedSeats9.packed 256 32 = true := by kernel_check_true

private theorem slice0288 : packedInterval 0 148 113 47185 PackedSeats9.packed 288 32 = true := by kernel_check_true

private theorem slice0320 : packedInterval 0 148 113 47185 PackedSeats9.packed 320 32 = true := by kernel_check_true

private theorem slice0352 : packedInterval 0 148 113 47185 PackedSeats9.packed 352 32 = true := by kernel_check_true

private theorem slice0384 : packedInterval 0 148 113 47185 PackedSeats9.packed 384 32 = true := by kernel_check_true

private theorem slice0416 : packedInterval 0 148 113 47185 PackedSeats9.packed 416 32 = true := by kernel_check_true

private theorem slice0448 : packedInterval 0 148 113 47185 PackedSeats9.packed 448 32 = true := by kernel_check_true

private theorem slice0480 : packedInterval 0 148 113 47185 PackedSeats9.packed 480 21 = true := by kernel_check_true

theorem packedRight113 : quick 0 148 113 = true :=
  @quick_of_packed 0 148 113 5 20417730 47185 501 PackedSeats9.packed
    (by decide +kernel) (by kernel_check_true) (by decide +kernel) (by kernel_check_true) PackedSeats9.valid
    (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 0 256 245 (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 0 128 128 (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 0 64 64 (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 0 32 32 slice0000 slice0032) (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 64 32 32 slice0064 slice0096)) (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 128 64 64 (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 128 32 32 slice0128 slice0160) (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 192 32 32 slice0192 slice0224))) (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 256 128 117 (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 256 64 64 (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 256 32 32 slice0256 slice0288) (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 320 32 32 slice0320 slice0352)) (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 384 64 53 (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 384 32 32 slice0384 slice0416) (@packedInterval_join 0 148 113 47185 PackedSeats9.packed 448 32 21 slice0448 slice0480))))

end Levine.BookPair.Joint
