import har from "hardhat"
import { formatEther } from "viem"

const { viem } = await har.network.connect("localhost")
const basicNFTAddress = "0xDc64a140Aa3E981100a9becA4E685f962f0cF6C9" // Replace with your BasicNFT contract address
const accounts = await viem.getWalletClients()
const publicClient = await viem.getPublicClient()
const randomIpfsNFT = await viem.getContractAt("RandomIpfsNFT", basicNFTAddress)
const tokenOwner1 = accounts[2]

const mintFee = await randomIpfsNFT.read.getMintFee()
console.log("Mint fee:", formatEther(mintFee), "ETH")
const mintReceipt = await randomIpfsNFT.write.requestNFT([tokenOwner1.account.address], { value: mintFee })
console.log("Random IPFS NFT minted successfully!", mintReceipt)
await publicClient.waitForTransactionReceipt({ hash: mintReceipt })
// get balance of the token owner
const balance = await randomIpfsNFT.read.balanceOf([tokenOwner1.account.address])
console.log("Token owner balance:", balance)
