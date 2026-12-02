import Levine.MixedCertificates.K3G000
import Levine.MixedCertificates.K3G001
import Levine.MixedCertificates.K3G002
import Levine.MixedCertificates.K3G003

namespace Levine.Mixed.Data.Core3

def rows : List Entry := [K3G000.rows,K3G001.rows,K3G002.rows,K3G003.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core3)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,K3G000.checked,K3G001.checked,K3G002.checked,K3G003.checked,Bool.true_and,List.all_nil]

theorem count : rows.length=40 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 3).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Core3
