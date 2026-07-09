
(* ============================================================ *)
(* POU/FB/DUT/GVL: ST_CrossingStateReport *)
(* Device/PLC Logic/Application/01_DUTs/01_DataInitialization *)
(* ============================================================ *)
(* ====================================================================
	POU/FB/DUT: ST_CrossingStateReport
	
	PURPOSE:
	Structure containing a comprehensive report of the intersection state,
	including lane queues, inductive loops, and camera self-tests.
==================================================================== *)
TYPE ST_CrossingStateReport :
STRUCT
    axInductiveLoopsCarOnLane	: T_axTrafficLanes_BOOL;
    alrTrafficLaneQueueWeights	: T_alrTrafficLanes_LREAL;
    alrReferenceObjectWeights	: T_alrTestReferenceObjects_LREAL;
    xCameraSelfTestOK			: BOOL;
END_STRUCT
END_TYPE