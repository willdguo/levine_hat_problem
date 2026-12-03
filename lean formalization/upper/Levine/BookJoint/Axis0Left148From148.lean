import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound148 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats148_0000 : interval 0 148 148 5 26472 bound148 0 32=true := by kernel_check_true

private theorem seats148_0032 : interval 0 148 148 5 26472 bound148 32 32=true := by kernel_check_true

private theorem seats148_0064 : interval 0 148 148 5 26472 bound148 64 32=true := by kernel_check_true

private theorem seats148_0096 : interval 0 148 148 5 26472 bound148 96 32=true := by kernel_check_true

private theorem seats148_0128 : interval 0 148 148 5 26472 bound148 128 32=true := by kernel_check_true

private theorem seats148_0160 : interval 0 148 148 5 26472 bound148 160 32=true := by kernel_check_true

private theorem seats148_0192 : interval 0 148 148 5 26472 bound148 192 32=true := by kernel_check_true

private theorem seats148_0224 : interval 0 148 148 5 26472 bound148 224 32=true := by kernel_check_true

private theorem seats148_0256 : interval 0 148 148 5 26472 bound148 256 32=true := by kernel_check_true

private theorem seats148_0288 : interval 0 148 148 5 26472 bound148 288 32=true := by kernel_check_true

private theorem seats148_0320 : interval 0 148 148 5 26472 bound148 320 32=true := by kernel_check_true

private theorem seats148_0352 : interval 0 148 148 5 26472 bound148 352 32=true := by kernel_check_true

private theorem seats148_0384 : interval 0 148 148 5 26472 bound148 384 32=true := by kernel_check_true

private theorem seats148_0416 : interval 0 148 148 5 26472 bound148 416 32=true := by kernel_check_true

private theorem seats148_0448 : interval 0 148 148 5 26472 bound148 448 32=true := by kernel_check_true

private theorem seats148_0480 : interval 0 148 148 5 26472 bound148 480 32=true := by kernel_check_true

private theorem seats148_0512 : interval 0 148 148 5 26472 bound148 512 32=true := by kernel_check_true

private theorem seats148_0544 : interval 0 148 148 5 26472 bound148 544 32=true := by kernel_check_true

private theorem seats148_0576 : interval 0 148 148 5 26472 bound148 576 32=true := by kernel_check_true

private theorem seats148_0608 : interval 0 148 148 5 26472 bound148 608 32=true := by kernel_check_true

private theorem seats148_0640 : interval 0 148 148 5 26472 bound148 640 32=true := by kernel_check_true

private theorem seats148_0672 : interval 0 148 148 5 26472 bound148 672 32=true := by kernel_check_true

private theorem seats148_0704 : interval 0 148 148 5 26472 bound148 704 32=true := by kernel_check_true

private theorem seats148_0736 : interval 0 148 148 5 26472 bound148 736 32=true := by kernel_check_true

private theorem seats148_0768 : interval 0 148 148 5 26472 bound148 768 32=true := by kernel_check_true

private theorem seats148_0800 : interval 0 148 148 5 26472 bound148 800 32=true := by kernel_check_true

private theorem seats148_0832 : interval 0 148 148 5 26472 bound148 832 32=true := by kernel_check_true

private theorem seats148_0864 : interval 0 148 148 5 26472 bound148 864 32=true := by kernel_check_true

private theorem seats148_0896 : interval 0 148 148 5 26472 bound148 896 32=true := by kernel_check_true

private theorem seats148_0928 : interval 0 148 148 5 26472 bound148 928 32=true := by kernel_check_true

private theorem seats148_0960 : interval 0 148 148 5 26472 bound148 960 32=true := by kernel_check_true

private theorem seats148_0992 : interval 0 148 148 5 26472 bound148 992 32=true := by kernel_check_true

private theorem seats148_1024 : interval 0 148 148 5 26472 bound148 1024 32=true := by kernel_check_true

private theorem seats148_1056 : interval 0 148 148 5 26472 bound148 1056 32=true := by kernel_check_true

private theorem seats148_1088 : interval 0 148 148 5 26472 bound148 1088 32=true := by kernel_check_true

private theorem seats148_1120 : interval 0 148 148 5 26472 bound148 1120 32=true := by kernel_check_true

private theorem seats148_1152 : interval 0 148 148 5 26472 bound148 1152 32=true := by kernel_check_true

private theorem seats148_1184 : interval 0 148 148 5 26472 bound148 1184 32=true := by kernel_check_true

private theorem seats148_1216 : interval 0 148 148 5 26472 bound148 1216 32=true := by kernel_check_true

private theorem seats148_1248 : interval 0 148 148 5 26472 bound148 1248 32=true := by kernel_check_true

private theorem seats148_1280 : interval 0 148 148 5 26472 bound148 1280 32=true := by kernel_check_true

private theorem seats148_1312 : interval 0 148 148 5 26472 bound148 1312 32=true := by kernel_check_true

private theorem seats148_1344 : interval 0 148 148 5 26472 bound148 1344 32=true := by kernel_check_true

private theorem seats148_1376 : interval 0 148 148 5 26472 bound148 1376 32=true := by kernel_check_true

private theorem seats148_1408 : interval 0 148 148 5 26472 bound148 1408 32=true := by kernel_check_true

private theorem seats148_1440 : interval 0 148 148 5 26472 bound148 1440 32=true := by kernel_check_true

private theorem seats148_1472 : interval 0 148 148 5 26472 bound148 1472 32=true := by kernel_check_true

private theorem seats148_1504 : interval 0 148 148 5 26472 bound148 1504 32=true := by kernel_check_true

private theorem seats148_1536 : interval 0 148 148 5 26472 bound148 1536 10=true := by kernel_check_true

private theorem right148 : quick 0 148 148=true :=
  @quick_of_interval 0 148 148 5 20417730 26472 1546 bound148
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 148 5 26472 bound148 0 768 778 (@interval_join 0 148 148 5 26472 bound148 0 384 384 (@interval_join 0 148 148 5 26472 bound148 0 192 192 (@interval_join 0 148 148 5 26472 bound148 0 96 96 (@interval_join 0 148 148 5 26472 bound148 0 32 64 seats148_0000 (@interval_join 0 148 148 5 26472 bound148 32 32 32 seats148_0032 seats148_0064)) (@interval_join 0 148 148 5 26472 bound148 96 32 64 seats148_0096 (@interval_join 0 148 148 5 26472 bound148 128 32 32 seats148_0128 seats148_0160))) (@interval_join 0 148 148 5 26472 bound148 192 96 96 (@interval_join 0 148 148 5 26472 bound148 192 32 64 seats148_0192 (@interval_join 0 148 148 5 26472 bound148 224 32 32 seats148_0224 seats148_0256)) (@interval_join 0 148 148 5 26472 bound148 288 32 64 seats148_0288 (@interval_join 0 148 148 5 26472 bound148 320 32 32 seats148_0320 seats148_0352)))) (@interval_join 0 148 148 5 26472 bound148 384 192 192 (@interval_join 0 148 148 5 26472 bound148 384 96 96 (@interval_join 0 148 148 5 26472 bound148 384 32 64 seats148_0384 (@interval_join 0 148 148 5 26472 bound148 416 32 32 seats148_0416 seats148_0448)) (@interval_join 0 148 148 5 26472 bound148 480 32 64 seats148_0480 (@interval_join 0 148 148 5 26472 bound148 512 32 32 seats148_0512 seats148_0544))) (@interval_join 0 148 148 5 26472 bound148 576 96 96 (@interval_join 0 148 148 5 26472 bound148 576 32 64 seats148_0576 (@interval_join 0 148 148 5 26472 bound148 608 32 32 seats148_0608 seats148_0640)) (@interval_join 0 148 148 5 26472 bound148 672 32 64 seats148_0672 (@interval_join 0 148 148 5 26472 bound148 704 32 32 seats148_0704 seats148_0736))))) (@interval_join 0 148 148 5 26472 bound148 768 384 394 (@interval_join 0 148 148 5 26472 bound148 768 192 192 (@interval_join 0 148 148 5 26472 bound148 768 96 96 (@interval_join 0 148 148 5 26472 bound148 768 32 64 seats148_0768 (@interval_join 0 148 148 5 26472 bound148 800 32 32 seats148_0800 seats148_0832)) (@interval_join 0 148 148 5 26472 bound148 864 32 64 seats148_0864 (@interval_join 0 148 148 5 26472 bound148 896 32 32 seats148_0896 seats148_0928))) (@interval_join 0 148 148 5 26472 bound148 960 96 96 (@interval_join 0 148 148 5 26472 bound148 960 32 64 seats148_0960 (@interval_join 0 148 148 5 26472 bound148 992 32 32 seats148_0992 seats148_1024)) (@interval_join 0 148 148 5 26472 bound148 1056 32 64 seats148_1056 (@interval_join 0 148 148 5 26472 bound148 1088 32 32 seats148_1088 seats148_1120)))) (@interval_join 0 148 148 5 26472 bound148 1152 192 202 (@interval_join 0 148 148 5 26472 bound148 1152 96 96 (@interval_join 0 148 148 5 26472 bound148 1152 32 64 seats148_1152 (@interval_join 0 148 148 5 26472 bound148 1184 32 32 seats148_1184 seats148_1216)) (@interval_join 0 148 148 5 26472 bound148 1248 32 64 seats148_1248 (@interval_join 0 148 148 5 26472 bound148 1280 32 32 seats148_1280 seats148_1312))) (@interval_join 0 148 148 5 26472 bound148 1344 96 106 (@interval_join 0 148 148 5 26472 bound148 1344 32 64 seats148_1344 (@interval_join 0 148 148 5 26472 bound148 1376 32 32 seats148_1376 seats148_1408)) (@interval_join 0 148 148 5 26472 bound148 1440 64 42 (@interval_join 0 148 148 5 26472 bound148 1440 32 32 seats148_1440 seats148_1472) (@interval_join 0 148 148 5 26472 bound148 1504 32 10 seats148_1504 seats148_1536))))))

private theorem part148 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 148 149 :=
  by
    intro z lower upper
    have eq : z=148 := by omega
    subst z
    exact right148

theorem checked148From148 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 148 149 :=
  part148

end Levine.BookPair.Joint
