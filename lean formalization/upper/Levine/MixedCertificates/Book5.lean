import Levine.MixedCertificates.Book5Part00
import Levine.MixedCertificates.Book5Part01
import Levine.MixedCertificates.Book5Part02
import Levine.MixedCertificates.Book5Part03
import Levine.MixedCertificates.Book5Part04
import Levine.MixedCertificates.Book5Part05
import Levine.MixedCertificates.Book5Part06
import Levine.MixedCertificates.Book5Part07
import Levine.MixedCertificates.Book5Part08
import Levine.MixedCertificates.Book5Part09
import Levine.MixedCertificates.Book5Part10
import Levine.MixedCertificates.Book5Part11
import Levine.MixedCertificates.Book5Part12
import Levine.MixedCertificates.Book5Part13
import Levine.MixedCertificates.Book5Part14
import Levine.MixedCertificates.Book5Part15
import Levine.MixedCertificates.Book5Part16
import Levine.MixedCertificates.Book5Part17
import Levine.MixedCertificates.Book5Part18
import Levine.MixedCertificates.Book5Part19
import Levine.MixedCertificates.Book5Part20
import Levine.MixedCertificates.Book5Part21
import Levine.MixedCertificates.Book5Part22
import Levine.MixedCertificates.Book5Part23
import Levine.MixedCertificates.Book5Part24
import Levine.MixedCertificates.Book5Part25
import Levine.MixedCertificates.Book5Part26
import Levine.MixedCertificates.Book5Part27

namespace Levine.Mixed.Data.Book5

def rows : List Entry := [Book5Part00.rows,Book5Part01.rows,Book5Part02.rows,Book5Part03.rows,Book5Part04.rows,Book5Part05.rows,Book5Part06.rows,Book5Part07.rows,Book5Part08.rows,Book5Part09.rows,Book5Part10.rows,Book5Part11.rows,Book5Part12.rows,Book5Part13.rows,Book5Part14.rows,Book5Part15.rows,Book5Part16.rows,Book5Part17.rows,Book5Part18.rows,Book5Part19.rows,Book5Part20.rows,Book5Part21.rows,Book5Part22.rows,Book5Part23.rows,Book5Part24.rows,Book5Part25.rows,Book5Part26.rows,Book5Part27.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core5)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,List.all_nil,Bool.true_and,Book5Part00.checked,Book5Part01.checked,Book5Part02.checked,Book5Part03.checked,Book5Part04.checked,Book5Part05.checked,Book5Part06.checked,Book5Part07.checked,Book5Part08.checked,Book5Part09.checked,Book5Part10.checked,Book5Part11.checked,Book5Part12.checked,Book5Part13.checked,Book5Part14.checked,Book5Part15.checked,Book5Part16.checked,Book5Part17.checked,Book5Part18.checked,Book5Part19.checked,Book5Part20.checked,Book5Part21.checked,Book5Part22.checked,Book5Part23.checked,Book5Part24.checked,Book5Part25.checked,Book5Part26.checked,Book5Part27.checked]

theorem count : rows.length=3528 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 5).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Book5
