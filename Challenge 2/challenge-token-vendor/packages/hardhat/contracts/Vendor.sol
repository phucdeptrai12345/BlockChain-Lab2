pragma solidity 0.8.20; //Do not change the solidity version as it negatively impacts submission grading
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/access/Ownable.sol";
import "./YourToken.sol";

contract Vendor is Ownable {
    uint256 public constant tokensPerEth = 100;

    event BuyTokens(address buyer, uint256 amountOfETH, uint256 amountOfTokens);
    event SellTokens(address seller, uint256 amountOfTokens, uint256 amountOfETH);

    YourToken public yourToken;

    constructor(address tokenAddress) Ownable(msg.sender){
        yourToken = YourToken(tokenAddress);
    }

    function buyTokens() external payable {
        require(msg.value > 0, "Send ETH");

        // amount of tokens with 18 decimals
        uint256 amountOfTokens = msg.value * tokensPerEth;

        // Vendor must have enough tokens (otherwise you'll see ERC20InsufficientBalance)
        bool ok = yourToken.transfer(msg.sender, amountOfTokens);
        require(ok, "Token transfer failed");

        emit BuyTokens(msg.sender, msg.value, amountOfTokens);
    }
    
    function sellTokens(uint256 amount) external {
        require(amount > 0, "Amount must be > 0");

        // tokensPerEth = 100 => 100 tokens = 1 ETH
        // ETH returned = amount / tokensPerEth
        uint256 ethToReturn = amount / tokensPerEth;

        require(address(this).balance >= ethToReturn, "Vendor has insufficient ETH");

        // take tokens from user (needs approve first)
        bool ok = yourToken.transferFrom(msg.sender, address(this), amount);
        require(ok, "transferFrom failed");

        // send ETH back
        (bool sent, ) = payable(msg.sender).call{value: ethToReturn}("");
        require(sent, "ETH transfer failed");

        emit SellTokens(msg.sender, amount, ethToReturn);
    }

    function withdraw() external onlyOwner {
        (bool sent, ) = payable(owner()).call{value: address(this).balance}("");
        require(sent, "Withdraw failed");
    }

    receive() external payable {}

    

}
