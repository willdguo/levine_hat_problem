# Wave 19 hash-inventory amendment, version 2

The version-1 inventory process failed closed before opening its output
manifest.  Its first remembered controlling path,
`ROUTES/R-WALSH-MAX/baseline_audit.md`, did not exist.  The authenticated
manifest instead names the three versioned baseline views and places the
exactly-one next-test document under `EVIDENCE/R-WALSH-MAX/`.

Version 2 mechanically applies only those four path corrections, changes its
own output basenames from v1 to v2, and adds this amendment plus the v2 wrapper
and run records to the explicit inventory.  The mathematical artifacts and
all digest computations are unchanged.  A missing file, duplicate entry, or
digest error remains fatal.
