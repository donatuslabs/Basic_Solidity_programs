async function getBalance() {

    const address = await signer.getAddress();

    const rawBalance = await contract.balanceOf(address);

    const decimals = await contract.decimals();

    const balance = ethers.formatUnits(
        rawBalance,
        decimals
    );

    balanceElement.textContent = `${balance} HVT`;
}
