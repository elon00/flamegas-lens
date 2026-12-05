-- Grounded in flamegas-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flamegas_lensUnitCostWei : Nat := 100000
def flamegas_lensMaxCap : Nat := 10000
def flamegas_lensDecimals : Nat := 18
inductive FlamegasLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
