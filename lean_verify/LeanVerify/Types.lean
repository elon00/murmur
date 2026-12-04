-- Grounded in murmur (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def murmurUnitCostWei : Nat := 1
def murmurMaxCap : Nat := 10000
def murmurDecimals : Nat := 9
inductive MurmurErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
