import LeanVerify.Security
namespace LeanVerify
theorem cervus_telemetry_beacon_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cervus_telemetry_beaconMint st amt val = some st') :
    st'.totalSupply <= cervus_telemetry_beaconMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cervus_telemetry_beaconMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cervus_telemetry_beacon_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cervus_telemetry_beaconMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cervus_telemetry_beaconMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
