import LeanVerify.Invariants
namespace LeanVerify
theorem wireguardx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wireguardx_lensMint st amt val = none := by
  simp [wireguardx_lensMint, hLock]

theorem wireguardx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wireguardx_lensUnitCostWei) : wireguardx_lensMint st amt val = none := by
  unfold wireguardx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem wireguardx_lens_zero_owner_rejected (st : ContractState) :
    wireguardx_lensAcceptOwner st 0 = none := by
  simp [wireguardx_lensAcceptOwner]
end LeanVerify
