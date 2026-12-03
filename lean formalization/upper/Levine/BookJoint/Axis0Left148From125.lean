import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound125 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats125_0000 : interval 0 148 125 5 51694 bound125 0 32=true := by kernel_check_true

private theorem seats125_0032 : interval 0 148 125 5 51694 bound125 32 32=true := by kernel_check_true

private theorem seats125_0064 : interval 0 148 125 5 51694 bound125 64 32=true := by kernel_check_true

private theorem seats125_0096 : interval 0 148 125 5 51694 bound125 96 32=true := by kernel_check_true

private theorem seats125_0128 : interval 0 148 125 5 51694 bound125 128 32=true := by kernel_check_true

private theorem seats125_0160 : interval 0 148 125 5 51694 bound125 160 32=true := by kernel_check_true

private theorem seats125_0192 : interval 0 148 125 5 51694 bound125 192 32=true := by kernel_check_true

private theorem seats125_0224 : interval 0 148 125 5 51694 bound125 224 32=true := by kernel_check_true

private theorem seats125_0256 : interval 0 148 125 5 51694 bound125 256 32=true := by kernel_check_true

private theorem seats125_0288 : interval 0 148 125 5 51694 bound125 288 32=true := by kernel_check_true

private theorem seats125_0320 : interval 0 148 125 5 51694 bound125 320 32=true := by kernel_check_true

private theorem seats125_0352 : interval 0 148 125 5 51694 bound125 352 32=true := by kernel_check_true

private theorem seats125_0384 : interval 0 148 125 5 51694 bound125 384 32=true := by kernel_check_true

private theorem seats125_0416 : interval 0 148 125 5 51694 bound125 416 32=true := by kernel_check_true

private theorem seats125_0448 : interval 0 148 125 5 51694 bound125 448 32=true := by kernel_check_true

private theorem seats125_0480 : interval 0 148 125 5 51694 bound125 480 21=true := by kernel_check_true

private theorem right125 : quick 0 148 125=true :=
  @quick_of_interval 0 148 125 5 20417730 51694 501 bound125
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 125 5 51694 bound125 0 256 245 (@interval_join 0 148 125 5 51694 bound125 0 128 128 (@interval_join 0 148 125 5 51694 bound125 0 64 64 (@interval_join 0 148 125 5 51694 bound125 0 32 32 seats125_0000 seats125_0032) (@interval_join 0 148 125 5 51694 bound125 64 32 32 seats125_0064 seats125_0096)) (@interval_join 0 148 125 5 51694 bound125 128 64 64 (@interval_join 0 148 125 5 51694 bound125 128 32 32 seats125_0128 seats125_0160) (@interval_join 0 148 125 5 51694 bound125 192 32 32 seats125_0192 seats125_0224))) (@interval_join 0 148 125 5 51694 bound125 256 128 117 (@interval_join 0 148 125 5 51694 bound125 256 64 64 (@interval_join 0 148 125 5 51694 bound125 256 32 32 seats125_0256 seats125_0288) (@interval_join 0 148 125 5 51694 bound125 320 32 32 seats125_0320 seats125_0352)) (@interval_join 0 148 125 5 51694 bound125 384 64 53 (@interval_join 0 148 125 5 51694 bound125 384 32 32 seats125_0384 seats125_0416) (@interval_join 0 148 125 5 51694 bound125 448 32 21 seats125_0448 seats125_0480))))

private theorem part125 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 125 126 :=
  by
    intro z lower upper
    have eq : z=125 := by omega
    subst z
    exact right125

private theorem bound126 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats126_0000 : interval 0 148 126 5 52195 bound126 0 32=true := by kernel_check_true

private theorem seats126_0032 : interval 0 148 126 5 52195 bound126 32 32=true := by kernel_check_true

private theorem seats126_0064 : interval 0 148 126 5 52195 bound126 64 32=true := by kernel_check_true

private theorem seats126_0096 : interval 0 148 126 5 52195 bound126 96 32=true := by kernel_check_true

private theorem seats126_0128 : interval 0 148 126 5 52195 bound126 128 32=true := by kernel_check_true

private theorem seats126_0160 : interval 0 148 126 5 52195 bound126 160 32=true := by kernel_check_true

private theorem seats126_0192 : interval 0 148 126 5 52195 bound126 192 32=true := by kernel_check_true

private theorem seats126_0224 : interval 0 148 126 5 52195 bound126 224 32=true := by kernel_check_true

private theorem seats126_0256 : interval 0 148 126 5 52195 bound126 256 32=true := by kernel_check_true

private theorem seats126_0288 : interval 0 148 126 5 52195 bound126 288 32=true := by kernel_check_true

private theorem seats126_0320 : interval 0 148 126 5 52195 bound126 320 32=true := by kernel_check_true

private theorem seats126_0352 : interval 0 148 126 5 52195 bound126 352 32=true := by kernel_check_true

private theorem seats126_0384 : interval 0 148 126 5 52195 bound126 384 32=true := by kernel_check_true

private theorem seats126_0416 : interval 0 148 126 5 52195 bound126 416 32=true := by kernel_check_true

private theorem seats126_0448 : interval 0 148 126 5 52195 bound126 448 32=true := by kernel_check_true

private theorem seats126_0480 : interval 0 148 126 5 52195 bound126 480 21=true := by kernel_check_true

private theorem right126 : quick 0 148 126=true :=
  @quick_of_interval 0 148 126 5 20417730 52195 501 bound126
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 126 5 52195 bound126 0 256 245 (@interval_join 0 148 126 5 52195 bound126 0 128 128 (@interval_join 0 148 126 5 52195 bound126 0 64 64 (@interval_join 0 148 126 5 52195 bound126 0 32 32 seats126_0000 seats126_0032) (@interval_join 0 148 126 5 52195 bound126 64 32 32 seats126_0064 seats126_0096)) (@interval_join 0 148 126 5 52195 bound126 128 64 64 (@interval_join 0 148 126 5 52195 bound126 128 32 32 seats126_0128 seats126_0160) (@interval_join 0 148 126 5 52195 bound126 192 32 32 seats126_0192 seats126_0224))) (@interval_join 0 148 126 5 52195 bound126 256 128 117 (@interval_join 0 148 126 5 52195 bound126 256 64 64 (@interval_join 0 148 126 5 52195 bound126 256 32 32 seats126_0256 seats126_0288) (@interval_join 0 148 126 5 52195 bound126 320 32 32 seats126_0320 seats126_0352)) (@interval_join 0 148 126 5 52195 bound126 384 64 53 (@interval_join 0 148 126 5 52195 bound126 384 32 32 seats126_0384 seats126_0416) (@interval_join 0 148 126 5 52195 bound126 448 32 21 seats126_0448 seats126_0480))))

private theorem part126 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 126 127 :=
  by
    intro z lower upper
    have eq : z=126 := by omega
    subst z
    exact right126

private theorem bound127 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats127_0000 : interval 0 148 127 5 52696 bound127 0 32=true := by kernel_check_true

private theorem seats127_0032 : interval 0 148 127 5 52696 bound127 32 32=true := by kernel_check_true

private theorem seats127_0064 : interval 0 148 127 5 52696 bound127 64 32=true := by kernel_check_true

private theorem seats127_0096 : interval 0 148 127 5 52696 bound127 96 32=true := by kernel_check_true

private theorem seats127_0128 : interval 0 148 127 5 52696 bound127 128 32=true := by kernel_check_true

private theorem seats127_0160 : interval 0 148 127 5 52696 bound127 160 32=true := by kernel_check_true

private theorem seats127_0192 : interval 0 148 127 5 52696 bound127 192 32=true := by kernel_check_true

private theorem seats127_0224 : interval 0 148 127 5 52696 bound127 224 32=true := by kernel_check_true

private theorem seats127_0256 : interval 0 148 127 5 52696 bound127 256 32=true := by kernel_check_true

private theorem seats127_0288 : interval 0 148 127 5 52696 bound127 288 32=true := by kernel_check_true

private theorem seats127_0320 : interval 0 148 127 5 52696 bound127 320 32=true := by kernel_check_true

private theorem seats127_0352 : interval 0 148 127 5 52696 bound127 352 32=true := by kernel_check_true

private theorem seats127_0384 : interval 0 148 127 5 52696 bound127 384 32=true := by kernel_check_true

private theorem seats127_0416 : interval 0 148 127 5 52696 bound127 416 32=true := by kernel_check_true

private theorem seats127_0448 : interval 0 148 127 5 52696 bound127 448 32=true := by kernel_check_true

private theorem seats127_0480 : interval 0 148 127 5 52696 bound127 480 21=true := by kernel_check_true

private theorem right127 : quick 0 148 127=true :=
  @quick_of_interval 0 148 127 5 20417730 52696 501 bound127
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 127 5 52696 bound127 0 256 245 (@interval_join 0 148 127 5 52696 bound127 0 128 128 (@interval_join 0 148 127 5 52696 bound127 0 64 64 (@interval_join 0 148 127 5 52696 bound127 0 32 32 seats127_0000 seats127_0032) (@interval_join 0 148 127 5 52696 bound127 64 32 32 seats127_0064 seats127_0096)) (@interval_join 0 148 127 5 52696 bound127 128 64 64 (@interval_join 0 148 127 5 52696 bound127 128 32 32 seats127_0128 seats127_0160) (@interval_join 0 148 127 5 52696 bound127 192 32 32 seats127_0192 seats127_0224))) (@interval_join 0 148 127 5 52696 bound127 256 128 117 (@interval_join 0 148 127 5 52696 bound127 256 64 64 (@interval_join 0 148 127 5 52696 bound127 256 32 32 seats127_0256 seats127_0288) (@interval_join 0 148 127 5 52696 bound127 320 32 32 seats127_0320 seats127_0352)) (@interval_join 0 148 127 5 52696 bound127 384 64 53 (@interval_join 0 148 127 5 52696 bound127 384 32 32 seats127_0384 seats127_0416) (@interval_join 0 148 127 5 52696 bound127 448 32 21 seats127_0448 seats127_0480))))

private theorem part127 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 127 128 :=
  by
    intro z lower upper
    have eq : z=127 := by omega
    subst z
    exact right127

theorem checked148From125 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 125 128 :=
  (join part125 (join part126 part127))

end Levine.BookPair.Joint
