pragma solidity ^0.8.0;

contract Example {
    uint[] public data;

    function addValue(uint x) public {
        data.push(x);
    }
}