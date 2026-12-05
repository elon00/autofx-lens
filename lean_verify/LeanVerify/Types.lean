-- Grounded in autofx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def autofx_lensUnitCostWei : Nat := 100000
def autofx_lensMaxCap : Nat := 10000
def autofx_lensDecimals : Nat := 18
inductive AutofxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
