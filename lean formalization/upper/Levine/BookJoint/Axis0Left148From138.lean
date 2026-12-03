import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound138 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats138_0000 : interval 0 148 138 5 56203 bound138 0 32=true := by kernel_check_true

private theorem seats138_0032 : interval 0 148 138 5 56203 bound138 32 32=true := by kernel_check_true

private theorem seats138_0064 : interval 0 148 138 5 56203 bound138 64 32=true := by kernel_check_true

private theorem seats138_0096 : interval 0 148 138 5 56203 bound138 96 32=true := by kernel_check_true

private theorem seats138_0128 : interval 0 148 138 5 56203 bound138 128 32=true := by kernel_check_true

private theorem seats138_0160 : interval 0 148 138 5 56203 bound138 160 32=true := by kernel_check_true

private theorem seats138_0192 : interval 0 148 138 5 56203 bound138 192 32=true := by kernel_check_true

private theorem seats138_0224 : interval 0 148 138 5 56203 bound138 224 32=true := by kernel_check_true

private theorem seats138_0256 : interval 0 148 138 5 56203 bound138 256 32=true := by kernel_check_true

private theorem seats138_0288 : interval 0 148 138 5 56203 bound138 288 32=true := by kernel_check_true

private theorem seats138_0320 : interval 0 148 138 5 56203 bound138 320 32=true := by kernel_check_true

private theorem seats138_0352 : interval 0 148 138 5 56203 bound138 352 32=true := by kernel_check_true

private theorem seats138_0384 : interval 0 148 138 5 56203 bound138 384 32=true := by kernel_check_true

private theorem seats138_0416 : interval 0 148 138 5 56203 bound138 416 32=true := by kernel_check_true

private theorem seats138_0448 : interval 0 148 138 5 56203 bound138 448 32=true := by kernel_check_true

private theorem seats138_0480 : interval 0 148 138 5 56203 bound138 480 21=true := by kernel_check_true

private theorem right138 : quick 0 148 138=true :=
  @quick_of_interval 0 148 138 5 20417730 56203 501 bound138
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 138 5 56203 bound138 0 256 245 (@interval_join 0 148 138 5 56203 bound138 0 128 128 (@interval_join 0 148 138 5 56203 bound138 0 64 64 (@interval_join 0 148 138 5 56203 bound138 0 32 32 seats138_0000 seats138_0032) (@interval_join 0 148 138 5 56203 bound138 64 32 32 seats138_0064 seats138_0096)) (@interval_join 0 148 138 5 56203 bound138 128 64 64 (@interval_join 0 148 138 5 56203 bound138 128 32 32 seats138_0128 seats138_0160) (@interval_join 0 148 138 5 56203 bound138 192 32 32 seats138_0192 seats138_0224))) (@interval_join 0 148 138 5 56203 bound138 256 128 117 (@interval_join 0 148 138 5 56203 bound138 256 64 64 (@interval_join 0 148 138 5 56203 bound138 256 32 32 seats138_0256 seats138_0288) (@interval_join 0 148 138 5 56203 bound138 320 32 32 seats138_0320 seats138_0352)) (@interval_join 0 148 138 5 56203 bound138 384 64 53 (@interval_join 0 148 138 5 56203 bound138 384 32 32 seats138_0384 seats138_0416) (@interval_join 0 148 138 5 56203 bound138 448 32 21 seats138_0448 seats138_0480))))

private theorem part138 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 138 139 :=
  by
    intro z lower upper
    have eq : z=138 := by omega
    subst z
    exact right138

private theorem part139 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 139 148 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 139 9 (by kernel_check_true)

theorem checked148From138 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 138 148 :=
  (join part138 part139)

end Levine.BookPair.Joint
