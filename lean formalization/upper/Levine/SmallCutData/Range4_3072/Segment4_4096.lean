import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_4096 : Holds (test 4) 4096 4108 := @tile (test 4) 4096 12 (by kernel_check_true)
private theorem p4_4108 : Holds (test 4) 4108 4120 := @tile (test 4) 4108 12 (by kernel_check_true)
private theorem p4_4120 : Holds (test 4) 4120 4132 := @tile (test 4) 4120 12 (by kernel_check_true)
private theorem p4_4132 : Holds (test 4) 4132 4144 := @tile (test 4) 4132 12 (by kernel_check_true)
private theorem p4_4144 : Holds (test 4) 4144 4156 := @tile (test 4) 4144 12 (by kernel_check_true)
private theorem p4_4156 : Holds (test 4) 4156 4168 := @tile (test 4) 4156 12 (by kernel_check_true)
private theorem p4_4168 : Holds (test 4) 4168 4180 := @tile (test 4) 4168 12 (by kernel_check_true)
private theorem p4_4180 : Holds (test 4) 4180 4192 := @tile (test 4) 4180 12 (by kernel_check_true)
private theorem p4_4192 : Holds (test 4) 4192 4204 := @tile (test 4) 4192 12 (by kernel_check_true)
private theorem p4_4204 : Holds (test 4) 4204 4216 := @tile (test 4) 4204 12 (by kernel_check_true)
private theorem p4_4216 : Holds (test 4) 4216 4228 := @tile (test 4) 4216 12 (by kernel_check_true)
private theorem p4_4228 : Holds (test 4) 4228 4240 := @tile (test 4) 4228 12 (by kernel_check_true)
private theorem p4_4240 : Holds (test 4) 4240 4252 := @tile (test 4) 4240 12 (by kernel_check_true)
private theorem p4_4252 : Holds (test 4) 4252 4264 := @tile (test 4) 4252 12 (by kernel_check_true)
private theorem p4_4264 : Holds (test 4) 4264 4276 := @tile (test 4) 4264 12 (by kernel_check_true)
private theorem p4_4276 : Holds (test 4) 4276 4288 := @tile (test 4) 4276 12 (by kernel_check_true)
private theorem p4_4288 : Holds (test 4) 4288 4300 := @tile (test 4) 4288 12 (by kernel_check_true)
private theorem p4_4300 : Holds (test 4) 4300 4312 := @tile (test 4) 4300 12 (by kernel_check_true)
private theorem p4_4312 : Holds (test 4) 4312 4324 := @tile (test 4) 4312 12 (by kernel_check_true)
private theorem p4_4324 : Holds (test 4) 4324 4336 := @tile (test 4) 4324 12 (by kernel_check_true)
private theorem p4_4336 : Holds (test 4) 4336 4348 := @tile (test 4) 4336 12 (by kernel_check_true)
private theorem p4_4348 : Holds (test 4) 4348 4352 := @tile (test 4) 4348 4 (by kernel_check_true)

theorem segment4_4096 : Holds (test 4) 4096 4352 := (join (join (join (join p4_4096 p4_4108) (join p4_4120 (join p4_4132 p4_4144))) (join (join p4_4156 (join p4_4168 p4_4180)) (join p4_4192 (join p4_4204 p4_4216)))) (join (join (join p4_4228 p4_4240) (join p4_4252 (join p4_4264 p4_4276))) (join (join p4_4288 (join p4_4300 p4_4312)) (join p4_4324 (join p4_4336 p4_4348)))))

end Levine.SmallCutTests
