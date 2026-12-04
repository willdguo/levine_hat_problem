import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile4096 : Holds test 4096 4100 :=
  @tile test 4096 4 (by kernel_check_true)

private theorem tile4100 : Holds test 4100 4104 :=
  @tile test 4100 4 (by kernel_check_true)

private theorem tile4104 : Holds test 4104 4108 :=
  @tile test 4104 4 (by kernel_check_true)

private theorem tile4108 : Holds test 4108 4112 :=
  @tile test 4108 4 (by kernel_check_true)

private theorem tile4112 : Holds test 4112 4116 :=
  @tile test 4112 4 (by kernel_check_true)

private theorem tile4116 : Holds test 4116 4120 :=
  @tile test 4116 4 (by kernel_check_true)

private theorem tile4120 : Holds test 4120 4124 :=
  @tile test 4120 4 (by kernel_check_true)

private theorem tile4124 : Holds test 4124 4128 :=
  @tile test 4124 4 (by kernel_check_true)

private theorem tile4128 : Holds test 4128 4132 :=
  @tile test 4128 4 (by kernel_check_true)

private theorem tile4132 : Holds test 4132 4136 :=
  @tile test 4132 4 (by kernel_check_true)

private theorem tile4136 : Holds test 4136 4140 :=
  @tile test 4136 4 (by kernel_check_true)

private theorem tile4140 : Holds test 4140 4144 :=
  @tile test 4140 4 (by kernel_check_true)

private theorem tile4144 : Holds test 4144 4148 :=
  @tile test 4144 4 (by kernel_check_true)

private theorem tile4148 : Holds test 4148 4152 :=
  @tile test 4148 4 (by kernel_check_true)

private theorem tile4152 : Holds test 4152 4156 :=
  @tile test 4152 4 (by kernel_check_true)

private theorem tile4156 : Holds test 4156 4160 :=
  @tile test 4156 4 (by kernel_check_true)

private theorem tile4160 : Holds test 4160 4164 :=
  @tile test 4160 4 (by kernel_check_true)

private theorem tile4164 : Holds test 4164 4168 :=
  @tile test 4164 4 (by kernel_check_true)

private theorem tile4168 : Holds test 4168 4172 :=
  @tile test 4168 4 (by kernel_check_true)

private theorem tile4172 : Holds test 4172 4176 :=
  @tile test 4172 4 (by kernel_check_true)

private theorem tile4176 : Holds test 4176 4180 :=
  @tile test 4176 4 (by kernel_check_true)

private theorem tile4180 : Holds test 4180 4184 :=
  @tile test 4180 4 (by kernel_check_true)

private theorem tile4184 : Holds test 4184 4188 :=
  @tile test 4184 4 (by kernel_check_true)

private theorem tile4188 : Holds test 4188 4192 :=
  @tile test 4188 4 (by kernel_check_true)

private theorem tile4192 : Holds test 4192 4196 :=
  @tile test 4192 4 (by kernel_check_true)

private theorem tile4196 : Holds test 4196 4200 :=
  @tile test 4196 4 (by kernel_check_true)

private theorem tile4200 : Holds test 4200 4204 :=
  @tile test 4200 4 (by kernel_check_true)

private theorem tile4204 : Holds test 4204 4208 :=
  @tile test 4204 4 (by kernel_check_true)

private theorem tile4208 : Holds test 4208 4212 :=
  @tile test 4208 4 (by kernel_check_true)

private theorem tile4212 : Holds test 4212 4216 :=
  @tile test 4212 4 (by kernel_check_true)

private theorem tile4216 : Holds test 4216 4220 :=
  @tile test 4216 4 (by kernel_check_true)

private theorem tile4220 : Holds test 4220 4224 :=
  @tile test 4220 4 (by kernel_check_true)

private theorem tile4224 : Holds test 4224 4228 :=
  @tile test 4224 4 (by kernel_check_true)

private theorem tile4228 : Holds test 4228 4232 :=
  @tile test 4228 4 (by kernel_check_true)

private theorem tile4232 : Holds test 4232 4236 :=
  @tile test 4232 4 (by kernel_check_true)

private theorem tile4236 : Holds test 4236 4240 :=
  @tile test 4236 4 (by kernel_check_true)

private theorem tile4240 : Holds test 4240 4244 :=
  @tile test 4240 4 (by kernel_check_true)

private theorem tile4244 : Holds test 4244 4248 :=
  @tile test 4244 4 (by kernel_check_true)

private theorem tile4248 : Holds test 4248 4252 :=
  @tile test 4248 4 (by kernel_check_true)

private theorem tile4252 : Holds test 4252 4256 :=
  @tile test 4252 4 (by kernel_check_true)

private theorem tile4256 : Holds test 4256 4260 :=
  @tile test 4256 4 (by kernel_check_true)

private theorem tile4260 : Holds test 4260 4264 :=
  @tile test 4260 4 (by kernel_check_true)

private theorem tile4264 : Holds test 4264 4268 :=
  @tile test 4264 4 (by kernel_check_true)

private theorem tile4268 : Holds test 4268 4272 :=
  @tile test 4268 4 (by kernel_check_true)

private theorem tile4272 : Holds test 4272 4276 :=
  @tile test 4272 4 (by kernel_check_true)

private theorem tile4276 : Holds test 4276 4280 :=
  @tile test 4276 4 (by kernel_check_true)

private theorem tile4280 : Holds test 4280 4284 :=
  @tile test 4280 4 (by kernel_check_true)

private theorem tile4284 : Holds test 4284 4288 :=
  @tile test 4284 4 (by kernel_check_true)

private theorem tile4288 : Holds test 4288 4292 :=
  @tile test 4288 4 (by kernel_check_true)

private theorem tile4292 : Holds test 4292 4296 :=
  @tile test 4292 4 (by kernel_check_true)

private theorem tile4296 : Holds test 4296 4300 :=
  @tile test 4296 4 (by kernel_check_true)

private theorem tile4300 : Holds test 4300 4304 :=
  @tile test 4300 4 (by kernel_check_true)

private theorem tile4304 : Holds test 4304 4308 :=
  @tile test 4304 4 (by kernel_check_true)

private theorem tile4308 : Holds test 4308 4312 :=
  @tile test 4308 4 (by kernel_check_true)

private theorem tile4312 : Holds test 4312 4316 :=
  @tile test 4312 4 (by kernel_check_true)

private theorem tile4316 : Holds test 4316 4320 :=
  @tile test 4316 4 (by kernel_check_true)

private theorem tile4320 : Holds test 4320 4324 :=
  @tile test 4320 4 (by kernel_check_true)

private theorem tile4324 : Holds test 4324 4328 :=
  @tile test 4324 4 (by kernel_check_true)

private theorem tile4328 : Holds test 4328 4332 :=
  @tile test 4328 4 (by kernel_check_true)

private theorem tile4332 : Holds test 4332 4336 :=
  @tile test 4332 4 (by kernel_check_true)

private theorem tile4336 : Holds test 4336 4340 :=
  @tile test 4336 4 (by kernel_check_true)

private theorem tile4340 : Holds test 4340 4344 :=
  @tile test 4340 4 (by kernel_check_true)

private theorem tile4344 : Holds test 4344 4348 :=
  @tile test 4344 4 (by kernel_check_true)

private theorem tile4348 : Holds test 4348 4352 :=
  @tile test 4348 4 (by kernel_check_true)

theorem rows4096 : Holds test 4096 4352 :=
  (join (join (join (join (join (join tile4096 tile4100) (join tile4104 tile4108)) (join (join tile4112 tile4116) (join tile4120 tile4124))) (join (join (join tile4128 tile4132) (join tile4136 tile4140)) (join (join tile4144 tile4148) (join tile4152 tile4156)))) (join (join (join (join tile4160 tile4164) (join tile4168 tile4172)) (join (join tile4176 tile4180) (join tile4184 tile4188))) (join (join (join tile4192 tile4196) (join tile4200 tile4204)) (join (join tile4208 tile4212) (join tile4216 tile4220))))) (join (join (join (join (join tile4224 tile4228) (join tile4232 tile4236)) (join (join tile4240 tile4244) (join tile4248 tile4252))) (join (join (join tile4256 tile4260) (join tile4264 tile4268)) (join (join tile4272 tile4276) (join tile4280 tile4284)))) (join (join (join (join tile4288 tile4292) (join tile4296 tile4300)) (join (join tile4304 tile4308) (join tile4312 tile4316))) (join (join (join tile4320 tile4324) (join tile4328 tile4332)) (join (join tile4336 tile4340) (join tile4344 tile4348))))))

end Levine.RankThreeLowModel
