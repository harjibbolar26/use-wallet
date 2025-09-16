import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("CallMethodsModule", (m) => {
  const tokenCalls = m.contract("CallMethods", [
    "0x8A0DFe52F9df810aBDd40493C97a4587B0913eF1",
  ]);

  return { tokenCalls };
});
