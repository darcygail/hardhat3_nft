import har from "hardhat";


const { viem } = await har.network.connect("localhost");
const basicNFTAddress = "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512"; // Replace with your BasicNFT contract address
const accounts = await viem.getWalletClients();
const basicNft = await viem.getContractAt("BasicNFT", basicNFTAddress);
const tokenOwner1 = accounts[1]
const mintReceipt = await basicNft.write.mint([tokenOwner1.account.address]);
console.log("Basic NFT minted successfully!");
const tokenUri = await basicNft.read.tokenURI([BigInt(0)]);
console.log("Token URI:", tokenUri);