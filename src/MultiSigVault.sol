// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract MultiSigVault {
    // Week 1 & 3: Primitive Types and Ethereum Accounts [cite: 48, 64, 82]
    address[] public owners;
    mapping(address => bool) public isOwner;
    uint256 public requiredConfirmations;

    // Week 4 & 5: Proof of Existence (Storage & Mapping) [cite: 84, 98]
    mapping(bytes32 => bool) private documentedHashes;

    struct Transaction {
        address to;
        uint256 value;
        bool executed;
        uint256 numConfirmations;
    }

    Transaction[] public transactions;
    mapping(uint256 => mapping(address => bool)) public isConfirmed;

    // Week 5: Events and Logs [cite: 88]
    event Deposit(address indexed sender, uint256 amount);
    event SubmitTransaction(uint256 indexed txIndex, address indexed to, uint256 value);
    event DocumentVerified(bytes32 indexed hash);

    modifier onlyOwner() {
        require(isOwner[msg.sender], "Not an owner");
        _;
    }

    constructor(address[] memory _owners, uint256 _required) {
        require(_owners.length > 0, "Owners required");
        require(_required > 0 && _required <= _owners.length, "Invalid confirmations");

        for (uint256 i = 0; i < _owners.length; i++) {
            address owner = _owners[i];
            isOwner[owner] = true;
            owners.push(owner);
        }
        requiredConfirmations = _required;
    }

    // Week 6: Proof of Existence Exercise [cite: 98]
    function verifyDocument(string memory _document) public onlyOwner {
        bytes32 hash = keccak256(abi.encodePacked(_document));
        documentedHashes[hash] = true;
        emit DocumentVerified(hash);
    }

    // Week 6: Multi-Signature Logic 
    function submitTransaction(address _to, uint256 _value) public onlyOwner {
        uint256 txIndex = transactions.length;
        transactions.push(Transaction({
            to: _to,
            value: _value,
            executed: false,
            numConfirmations: 0
        }));
        emit SubmitTransaction(txIndex, _to, _value);
    }

    receive() external payable {
        emit Deposit(msg.sender, msg.sender.balance);
    }
}