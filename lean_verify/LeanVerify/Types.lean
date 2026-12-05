-- Grounded in solidx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solidxUnitCostWei : Nat := 1
def solidxMaxCap : Nat := 10000
def solidxDecimals : Nat := 9
inductive SolidxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
