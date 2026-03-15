// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CaseRegistry {

    struct CaseData {
        uint caseId;
        address citizen;
        address police;
        string status;
        uint createdAt;
    }

    struct Evidence {
        string fileHash;
        string ipfsHash;
        address uploadedBy;
        uint timestamp;
    }

    struct CaseAction {
        string action;
        address actor;
        uint timestamp;
    }

    mapping(uint => CaseData) public cases;

    mapping(uint => Evidence[]) private evidences;

    mapping(uint => CaseAction[]) private history;

    event CaseCreated(uint caseId,address police,address citizen);

    event EvidenceAdded(uint caseId,string hash);

    event CaseStatusUpdated(uint caseId,string status);


    modifier caseExists(uint caseId){

        require(
            cases[caseId].createdAt != 0,
            "Case does not exist"
        );

        _;
    }


    function createCase(
        uint caseId,
        address citizen
    ) public {

        require(
            cases[caseId].createdAt == 0,
            "Case already exists"
        );

        cases[caseId] = CaseData(
            caseId,
            citizen,
            msg.sender,
            "REGISTERED",
            block.timestamp
        );

        history[caseId].push(
            CaseAction(
                "CASE_CREATED",
                msg.sender,
                block.timestamp
            )
        );

        emit CaseCreated(caseId,msg.sender,citizen);

    }



    function addEvidence(
        uint caseId,
        string memory fileHash,
        string memory ipfsHash
    ) public caseExists(caseId) {

        evidences[caseId].push(
            Evidence(
                fileHash,
                ipfsHash,
                msg.sender,
                block.timestamp
            )
        );

        history[caseId].push(
            CaseAction(
                "EVIDENCE_ADDED",
                msg.sender,
                block.timestamp
            )
        );

        emit EvidenceAdded(caseId,fileHash);

    }



    function updateCaseStatus(
        uint caseId,
        string memory newStatus
    ) public caseExists(caseId){

        cases[caseId].status = newStatus;

        history[caseId].push(
            CaseAction(
                newStatus,
                msg.sender,
                block.timestamp
            )
        );

        emit CaseStatusUpdated(caseId,newStatus);

    }



    function getCaseHistory(
        uint caseId
    ) public view returns (CaseAction[] memory){

        return history[caseId];
    }



    function getEvidence(
        uint caseId
    ) public view returns (Evidence[] memory){

        return evidences[caseId];
    }

}
