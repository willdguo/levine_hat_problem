import Levine.BookJoint.SeatSegments

namespace Levine.BookPair.Joint

open SpaceCensus.CensusTable

set_option maxRecDepth 131072
set_option maxHeartbeats 0
set_option Elab.async false

private theorem bound120 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats120_0000 : interval 0 148 120 5 50191 bound120 0 32=true := by kernel_check_true

private theorem seats120_0032 : interval 0 148 120 5 50191 bound120 32 32=true := by kernel_check_true

private theorem seats120_0064 : interval 0 148 120 5 50191 bound120 64 32=true := by kernel_check_true

private theorem seats120_0096 : interval 0 148 120 5 50191 bound120 96 32=true := by kernel_check_true

private theorem seats120_0128 : interval 0 148 120 5 50191 bound120 128 32=true := by kernel_check_true

private theorem seats120_0160 : interval 0 148 120 5 50191 bound120 160 32=true := by kernel_check_true

private theorem seats120_0192 : interval 0 148 120 5 50191 bound120 192 32=true := by kernel_check_true

private theorem seats120_0224 : interval 0 148 120 5 50191 bound120 224 32=true := by kernel_check_true

private theorem seats120_0256 : interval 0 148 120 5 50191 bound120 256 32=true := by kernel_check_true

private theorem seats120_0288 : interval 0 148 120 5 50191 bound120 288 32=true := by kernel_check_true

private theorem seats120_0320 : interval 0 148 120 5 50191 bound120 320 32=true := by kernel_check_true

private theorem seats120_0352 : interval 0 148 120 5 50191 bound120 352 32=true := by kernel_check_true

private theorem seats120_0384 : interval 0 148 120 5 50191 bound120 384 32=true := by kernel_check_true

private theorem seats120_0416 : interval 0 148 120 5 50191 bound120 416 32=true := by kernel_check_true

private theorem seats120_0448 : interval 0 148 120 5 50191 bound120 448 32=true := by kernel_check_true

private theorem seats120_0480 : interval 0 148 120 5 50191 bound120 480 21=true := by kernel_check_true

private theorem right120 : quick 0 148 120=true :=
  @quick_of_interval 0 148 120 5 20417730 50191 501 bound120
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 120 5 50191 bound120 0 256 245 (@interval_join 0 148 120 5 50191 bound120 0 128 128 (@interval_join 0 148 120 5 50191 bound120 0 64 64 (@interval_join 0 148 120 5 50191 bound120 0 32 32 seats120_0000 seats120_0032) (@interval_join 0 148 120 5 50191 bound120 64 32 32 seats120_0064 seats120_0096)) (@interval_join 0 148 120 5 50191 bound120 128 64 64 (@interval_join 0 148 120 5 50191 bound120 128 32 32 seats120_0128 seats120_0160) (@interval_join 0 148 120 5 50191 bound120 192 32 32 seats120_0192 seats120_0224))) (@interval_join 0 148 120 5 50191 bound120 256 128 117 (@interval_join 0 148 120 5 50191 bound120 256 64 64 (@interval_join 0 148 120 5 50191 bound120 256 32 32 seats120_0256 seats120_0288) (@interval_join 0 148 120 5 50191 bound120 320 32 32 seats120_0320 seats120_0352)) (@interval_join 0 148 120 5 50191 bound120 384 64 53 (@interval_join 0 148 120 5 50191 bound120 384 32 32 seats120_0384 seats120_0416) (@interval_join 0 148 120 5 50191 bound120 448 32 21 seats120_0448 seats120_0480))))

private theorem part120 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 120 121 :=
  by
    intro z lower upper
    have eq : z=120 := by omega
    subst z
    exact right120

private theorem part121 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 121 123 :=
  @tile (fun j => quick 0 148 (Fin.ofNat 155 j)) 121 2 (by kernel_check_true)

private theorem bound123 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats123_0000 : interval 0 148 123 5 50692 bound123 0 32=true := by kernel_check_true

private theorem seats123_0032 : interval 0 148 123 5 50692 bound123 32 32=true := by kernel_check_true

private theorem seats123_0064 : interval 0 148 123 5 50692 bound123 64 32=true := by kernel_check_true

private theorem seats123_0096 : interval 0 148 123 5 50692 bound123 96 32=true := by kernel_check_true

private theorem seats123_0128 : interval 0 148 123 5 50692 bound123 128 32=true := by kernel_check_true

private theorem seats123_0160 : interval 0 148 123 5 50692 bound123 160 32=true := by kernel_check_true

private theorem seats123_0192 : interval 0 148 123 5 50692 bound123 192 32=true := by kernel_check_true

private theorem seats123_0224 : interval 0 148 123 5 50692 bound123 224 32=true := by kernel_check_true

private theorem seats123_0256 : interval 0 148 123 5 50692 bound123 256 32=true := by kernel_check_true

private theorem seats123_0288 : interval 0 148 123 5 50692 bound123 288 32=true := by kernel_check_true

private theorem seats123_0320 : interval 0 148 123 5 50692 bound123 320 32=true := by kernel_check_true

private theorem seats123_0352 : interval 0 148 123 5 50692 bound123 352 32=true := by kernel_check_true

private theorem seats123_0384 : interval 0 148 123 5 50692 bound123 384 32=true := by kernel_check_true

private theorem seats123_0416 : interval 0 148 123 5 50692 bound123 416 32=true := by kernel_check_true

private theorem seats123_0448 : interval 0 148 123 5 50692 bound123 448 32=true := by kernel_check_true

private theorem seats123_0480 : interval 0 148 123 5 50692 bound123 480 21=true := by kernel_check_true

private theorem right123 : quick 0 148 123=true :=
  @quick_of_interval 0 148 123 5 20417730 50692 501 bound123
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 123 5 50692 bound123 0 256 245 (@interval_join 0 148 123 5 50692 bound123 0 128 128 (@interval_join 0 148 123 5 50692 bound123 0 64 64 (@interval_join 0 148 123 5 50692 bound123 0 32 32 seats123_0000 seats123_0032) (@interval_join 0 148 123 5 50692 bound123 64 32 32 seats123_0064 seats123_0096)) (@interval_join 0 148 123 5 50692 bound123 128 64 64 (@interval_join 0 148 123 5 50692 bound123 128 32 32 seats123_0128 seats123_0160) (@interval_join 0 148 123 5 50692 bound123 192 32 32 seats123_0192 seats123_0224))) (@interval_join 0 148 123 5 50692 bound123 256 128 117 (@interval_join 0 148 123 5 50692 bound123 256 64 64 (@interval_join 0 148 123 5 50692 bound123 256 32 32 seats123_0256 seats123_0288) (@interval_join 0 148 123 5 50692 bound123 320 32 32 seats123_0320 seats123_0352)) (@interval_join 0 148 123 5 50692 bound123 384 64 53 (@interval_join 0 148 123 5 50692 bound123 384 32 32 seats123_0384 seats123_0416) (@interval_join 0 148 123 5 50692 bound123 448 32 21 seats123_0448 seats123_0480))))

private theorem part123 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 123 124 :=
  by
    intro z lower upper
    have eq : z=123 := by omega
    subst z
    exact right123

private theorem bound124 : 5≤(Singles.template 0 148).last+1 := by decide +kernel

private theorem seats124_0000 : interval 0 148 124 5 51193 bound124 0 32=true := by kernel_check_true

private theorem seats124_0032 : interval 0 148 124 5 51193 bound124 32 32=true := by kernel_check_true

private theorem seats124_0064 : interval 0 148 124 5 51193 bound124 64 32=true := by kernel_check_true

private theorem seats124_0096 : interval 0 148 124 5 51193 bound124 96 32=true := by kernel_check_true

private theorem seats124_0128 : interval 0 148 124 5 51193 bound124 128 32=true := by kernel_check_true

private theorem seats124_0160 : interval 0 148 124 5 51193 bound124 160 32=true := by kernel_check_true

private theorem seats124_0192 : interval 0 148 124 5 51193 bound124 192 32=true := by kernel_check_true

private theorem seats124_0224 : interval 0 148 124 5 51193 bound124 224 32=true := by kernel_check_true

private theorem seats124_0256 : interval 0 148 124 5 51193 bound124 256 32=true := by kernel_check_true

private theorem seats124_0288 : interval 0 148 124 5 51193 bound124 288 32=true := by kernel_check_true

private theorem seats124_0320 : interval 0 148 124 5 51193 bound124 320 32=true := by kernel_check_true

private theorem seats124_0352 : interval 0 148 124 5 51193 bound124 352 32=true := by kernel_check_true

private theorem seats124_0384 : interval 0 148 124 5 51193 bound124 384 32=true := by kernel_check_true

private theorem seats124_0416 : interval 0 148 124 5 51193 bound124 416 32=true := by kernel_check_true

private theorem seats124_0448 : interval 0 148 124 5 51193 bound124 448 32=true := by kernel_check_true

private theorem seats124_0480 : interval 0 148 124 5 51193 bound124 480 21=true := by kernel_check_true

private theorem right124 : quick 0 148 124=true :=
  @quick_of_interval 0 148 124 5 20417730 51193 501 bound124
    (by kernel_check_true) (by decide +kernel) (by kernel_check_true) (by decide +kernel)
    (@interval_join 0 148 124 5 51193 bound124 0 256 245 (@interval_join 0 148 124 5 51193 bound124 0 128 128 (@interval_join 0 148 124 5 51193 bound124 0 64 64 (@interval_join 0 148 124 5 51193 bound124 0 32 32 seats124_0000 seats124_0032) (@interval_join 0 148 124 5 51193 bound124 64 32 32 seats124_0064 seats124_0096)) (@interval_join 0 148 124 5 51193 bound124 128 64 64 (@interval_join 0 148 124 5 51193 bound124 128 32 32 seats124_0128 seats124_0160) (@interval_join 0 148 124 5 51193 bound124 192 32 32 seats124_0192 seats124_0224))) (@interval_join 0 148 124 5 51193 bound124 256 128 117 (@interval_join 0 148 124 5 51193 bound124 256 64 64 (@interval_join 0 148 124 5 51193 bound124 256 32 32 seats124_0256 seats124_0288) (@interval_join 0 148 124 5 51193 bound124 320 32 32 seats124_0320 seats124_0352)) (@interval_join 0 148 124 5 51193 bound124 384 64 53 (@interval_join 0 148 124 5 51193 bound124 384 32 32 seats124_0384 seats124_0416) (@interval_join 0 148 124 5 51193 bound124 448 32 21 seats124_0448 seats124_0480))))

private theorem part124 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 124 125 :=
  by
    intro z lower upper
    have eq : z=124 := by omega
    subst z
    exact right124

theorem checked148From120 : Holds (fun j => quick 0 148 (Fin.ofNat 155 j)) 120 125 :=
  (join (join part120 part121) (join part123 part124))

end Levine.BookPair.Joint
