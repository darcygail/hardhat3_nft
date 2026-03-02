import { buildModule } from "@nomicfoundation/hardhat-ignition/modules"
import { parseEther } from "viem"

export default buildModule("RandomIpfsNFTModule", (m) => {
    const mintFee = parseEther("0.01") // Replace with your desired mint fee
    const dogTokenUris = [
        "ipfs://QmaRuVvMsrJfBkHCDPp3AK43NAscaezpiYiV6G2YvfYejF",
        "ipfs://QmabU3oFvsf3gPwVtVJKEPuktTH2v7iR6JD9CVMVTBCaKJ",
        "ipfs://QmVGZuVBGbwaUfUcwrWXnk15Xa8V5Ek2B3LqEefyEp8txH",
    ]
    const randomIpfsNFT = m.contract("RandomIpfsNFT", [mintFee, dogTokenUris])
    return { randomIpfsNFT }
})
