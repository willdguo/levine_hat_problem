import Levine.LowSignedWeightMachine

namespace Levine.LowSigned

structure PriceProfile where
  raw : Price
  checked : raw.valid=true

end Levine.LowSigned
