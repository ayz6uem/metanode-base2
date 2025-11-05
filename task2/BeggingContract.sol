// SPDX-License-Identifier: MIT
pragma solidity ^0.8;


// 测试网合约地址 0x0Ad98d8289951644D5470D84ACDb3c8884606145
contract BeggingContract{

    address master;

    mapping(address donor => uint256 amount) donors;

    event Donate(address donor, uint256 amount);

    address[3] public top3;

    uint startTime;

    uint endTime;

    constructor(){
        master = msg.sender;
        startTime = block.timestamp;
        endTime = block.timestamp + 60 * 60 * 24;
    }

    modifier onlyOnwer() {
        require(msg.sender == master, "not owner");
        _;
    }

    // 捐赠
    function donate() external payable returns (bool) {
        require(block.timestamp > startTime, "not start");
        require(block.timestamp < endTime, "already finished");
        donors[msg.sender] += msg.value;
        emit Donate(msg.sender, msg.value);

        int256 index = shouldOnTop(msg.sender);
        if (index >= 0) {
            onTop(msg.sender, index);
        }

        return true;
    }

    // 提现
    function withdraw() external payable onlyOnwer returns (bool) {
        payable(master).transfer(address(this).balance);
        return true;
    }

    // 获取捐赠者捐赠金额
    function getDonation(address donor) external view returns (uint256) {
        return donors[donor];
    }

    // 判断是否应该上榜
    function shouldOnTop(address donor) private view returns(int256) {
        uint256 amount = donors[donor];
        for (int256 i= 0;i<3;i++) {
            address d = top3[uint256(i)];
            if (d == donor) {
                return -1;
            }
            if (donors[d] < amount) {
                return i;
            }
        }
        return -1;
    }

    // 上榜
    function onTop(address donor, int256 index) private {
        address prev = donor;
        for (int256 i=index;i<3;i++) {
            address temp = top3[uint256(i)];
            top3[uint256(i)] = prev;
            if (temp == address(0) || temp == donor) {
                return;
            }
            prev = temp;
        }
    }

    function getTop3() external view returns(address[3] memory) {
        return top3;
    }

}