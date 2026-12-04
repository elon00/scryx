import LeanVerify.Invariants
namespace LeanVerify
theorem scryx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : scryxMint st amt val = none := by
  simp [scryxMint, hLock]

theorem scryx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * scryxUnitCostWei) : scryxMint st amt val = none := by
  unfold scryxMint
  simp [Nat.not_le_of_lt hUnder]

theorem scryx_zero_owner_rejected (st : ContractState) :
    scryxAcceptOwner st 0 = none := by
  simp [scryxAcceptOwner]
end LeanVerify
