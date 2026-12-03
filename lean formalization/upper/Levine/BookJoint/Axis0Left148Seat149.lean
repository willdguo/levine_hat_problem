import Levine.BookJoint.PrunedSeatIntervals
namespace Levine.BookPair.Joint
set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false
private theorem leftOk : 5≤(Singles.template 0 148).last+1 := by decide +kernel
private theorem rightNine : (Singles.template 0 149).last=9 := by decide +kernel
private theorem exactRoute : route 0 148 149=.compatible 5 20417730 28018 := by decide +kernel

private theorem tile0000 : interval 0 148 149 5 28018 leftOk 0 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0064 : interval 0 148 149 5 28018 leftOk 64 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0128 : interval 0 148 149 5 28018 leftOk 128 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0192 : interval 0 148 149 5 28018 leftOk 192 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0256 : interval 0 148 149 5 28018 leftOk 256 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0320 : interval 0 148 149 5 28018 leftOk 320 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0384 : interval 0 148 149 5 28018 leftOk 384 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0448 : interval 0 148 149 5 28018 leftOk 448 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0512 : interval 0 148 149 5 28018 leftOk 512 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0576 : interval 0 148 149 5 28018 leftOk 576 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0640 : interval 0 148 149 5 28018 leftOk 640 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0704 : interval 0 148 149 5 28018 leftOk 704 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0768 : interval 0 148 149 5 28018 leftOk 768 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0832 : interval 0 148 149 5 28018 leftOk 832 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0896 : interval 0 148 149 5 28018 leftOk 896 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile0960 : interval 0 148 149 5 28018 leftOk 960 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1024 : interval 0 148 149 5 28018 leftOk 1024 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1088 : interval 0 148 149 5 28018 leftOk 1088 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1152 : interval 0 148 149 5 28018 leftOk 1152 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1216 : interval 0 148 149 5 28018 leftOk 1216 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1280 : interval 0 148 149 5 28018 leftOk 1280 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1344 : interval 0 148 149 5 28018 leftOk 1344 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1408 : interval 0 148 149 5 28018 leftOk 1408 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1472 : interval 0 148 149 5 28018 leftOk 1472 64=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

private theorem tile1536 : interval 0 148 149 5 28018 leftOk 1536 10=true := by
  rw [←prunedInterval_eq]
  kernel_check_true

theorem checked148_149 : run 0 148 149=true :=
  of_quick (@quick_of_interval 0 148 149 5 20417730 28018 1546 leftOk
    (by kernel_check_true) exactRoute (by kernel_check_true)
    (row148_shared_size leftOk rightNine)
    (@interval_join 0 148 149 5 28018 leftOk 0 768 778 (@interval_join 0 148 149 5 28018 leftOk 0 384 384 (@interval_join 0 148 149 5 28018 leftOk 0 192 192 (@interval_join 0 148 149 5 28018 leftOk 0 64 128 tile0000 (@interval_join 0 148 149 5 28018 leftOk 64 64 64 tile0064 tile0128)) (@interval_join 0 148 149 5 28018 leftOk 192 64 128 tile0192 (@interval_join 0 148 149 5 28018 leftOk 256 64 64 tile0256 tile0320))) (@interval_join 0 148 149 5 28018 leftOk 384 192 192 (@interval_join 0 148 149 5 28018 leftOk 384 64 128 tile0384 (@interval_join 0 148 149 5 28018 leftOk 448 64 64 tile0448 tile0512)) (@interval_join 0 148 149 5 28018 leftOk 576 64 128 tile0576 (@interval_join 0 148 149 5 28018 leftOk 640 64 64 tile0640 tile0704)))) (@interval_join 0 148 149 5 28018 leftOk 768 384 394 (@interval_join 0 148 149 5 28018 leftOk 768 192 192 (@interval_join 0 148 149 5 28018 leftOk 768 64 128 tile0768 (@interval_join 0 148 149 5 28018 leftOk 832 64 64 tile0832 tile0896)) (@interval_join 0 148 149 5 28018 leftOk 960 64 128 tile0960 (@interval_join 0 148 149 5 28018 leftOk 1024 64 64 tile1024 tile1088))) (@interval_join 0 148 149 5 28018 leftOk 1152 192 202 (@interval_join 0 148 149 5 28018 leftOk 1152 64 128 tile1152 (@interval_join 0 148 149 5 28018 leftOk 1216 64 64 tile1216 tile1280)) (@interval_join 0 148 149 5 28018 leftOk 1344 128 74 (@interval_join 0 148 149 5 28018 leftOk 1344 64 64 tile1344 tile1408) (@interval_join 0 148 149 5 28018 leftOk 1472 64 10 tile1472 tile1536))))))
#print axioms checked148_149
end Levine.BookPair.Joint
