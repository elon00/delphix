-- Grounded in delphix (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def delphixUnitCostWei : Nat := 1
def delphixMaxCap : Nat := 10000
def delphixDecimals : Nat := 9
inductive DelphixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
