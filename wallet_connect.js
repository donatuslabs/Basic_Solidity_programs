async function connectWallet() {

    if (!window.ethereum) {
        alert("Please install MetaMask");
        return;
    }

    provider = new ethers.BrowserProvider(window.ethereum);

    await provider.send("eth_requestAccounts", []);

    signer = await provider.getSigner();

    const address = await signer.getAddress();

    walletAddress.textContent = address;

    contract = new ethers.Contract(
        contractAddress,
        abi,
        signer
    );

    await getBalance();
}
