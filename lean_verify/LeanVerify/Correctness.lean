import LeanVerify.Security
namespace LeanVerify
theorem solidx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : solidxMint st amt val = some st') :
    st'.totalSupply <= solidxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold solidxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem solidx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : solidxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold solidxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
