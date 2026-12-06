-- Grounded in decryptx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def decryptx_lensUnitCostWei : Nat := 100000
def decryptx_lensMaxCap : Nat := 10000
def decryptx_lensDecimals : Nat := 18
inductive DecryptxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
