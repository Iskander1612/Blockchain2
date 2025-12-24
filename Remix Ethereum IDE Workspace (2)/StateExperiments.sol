// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StateExperiments {
    struct Person {
            uint256 age;
            string name;
    }

    Person public person;

    constructor(uint256 _age, string memory _name) {
        person.age = _age;
        person.name = _name;
    }


    // Experiment 1: Memory vs Storage

function exp1_wrongMemoryUpdate(uint256 newAge) external view{
    Person memory p = person;
    p.age = newAge;
}

    function exp1_correctStorageUpdate(uint256 newAge) external {
        Person storage p = person;
        p.age = newAge;
    }


// Experiment 2: Visibility

function vis_public() public pure returns (string memory) {
    return "public";
    }

    function vis_external() external pure returns (string memory) {
        return "external";
    }

    function vis_internal() internal pure returns (string memory) {
        return "internal";
    }

    function vis_private() private pure returns (string memory) {
                    return "private";
    }

function exp2_callMatrix()
    external
        pure // <-- Changed from 'view' to 'pure'
            returns (string memory, string memory, string memory)
            {
                string memory a = vis_public();
                    string memory b = vis_internal();
                        string memory c = vis_private();
                            return (a, b, c);
                            }

function exp2_callExternalWithThis() external view returns (string memory) {
        return this.vis_external();
        }

    // Experiment 3: Constructor init affects storage

            function exp3_storageSlotsPreview() external pure returns (string memory) {
                return "Compare deployments with different constructor inputs and check storage / decoded output in Remix.";
             }
}