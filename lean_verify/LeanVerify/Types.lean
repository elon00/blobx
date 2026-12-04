-- Grounded in blobx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blobxUnitCostWei : Nat := 1
def blobxMaxCap : Nat := 10000
def blobxDecimals : Nat := 9
inductive BlobxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
