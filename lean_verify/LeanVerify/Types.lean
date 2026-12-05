-- Grounded in scryx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def scryxUnitCostWei : Nat := 1
def scryxMaxCap : Nat := 10000
def scryxDecimals : Nat := 9
inductive ScryxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
