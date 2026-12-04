-- Grounded in anten (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def antenUnitCostWei : Nat := 1
def antenMaxCap : Nat := 10000
def antenDecimals : Nat := 9
inductive AntenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
