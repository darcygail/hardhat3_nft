import har from "hardhat"
import { parse } from "path"
import { parseEventLogs } from "viem"

const { viem } = await har.network.connect("localhost")
const basicNFTAddress = "0xDc64a140Aa3E981100a9becA4E685f962f0cF6C9" // Replace with your BasicNFT contract address
const accounts = await viem.getWalletClients()
const publicClient = await viem.getPublicClient()
const randomIpfsNFT = await viem.getContractAt("RandomIpfsNFT", basicNFTAddress)
const filter = await publicClient.createContractEventFilter({
    abi: randomIpfsNFT.abi,
    address: basicNFTAddress,
    eventName: "NftMinted",
    fromBlock: BigInt(1),
    toBlock: "latest",
})
const logs = await publicClient.getFilterLogs({
    filter,
})
const parsedLogs = parseEventLogs({ logs, abi: randomIpfsNFT.abi })

for (const log of parsedLogs) {
    console.log(`Token ID: ${log.args.tokenId}, Owner: ${log.args.minter}, Token URI: ${log.args.tokenUri}`)
}
