import Levine.MixedCertificates.K1G000
import Levine.MixedCertificates.K1G001
import Levine.MixedCertificates.K1G002
import Levine.MixedCertificates.K1G003

namespace Levine.Mixed.Data.Core1

def rows : List Entry := [K1G000.rows,K1G001.rows,K1G002.rows,K1G003.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core1)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,K1G000.checked,K1G001.checked,K1G002.checked,K1G003.checked,Bool.true_and,List.all_nil]

theorem count : rows.length=40 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 1).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Core1
