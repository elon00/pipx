-- Grounded in pipx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pipxUnitCostWei : Nat := 1
def pipxMaxCap : Nat := 10000
def pipxDecimals : Nat := 9
inductive PipxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
