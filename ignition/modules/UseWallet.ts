import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("UseWalletModule", (m) => {
  const useWallet = m.contract("UseWallet");

  return { useWallet };
});
