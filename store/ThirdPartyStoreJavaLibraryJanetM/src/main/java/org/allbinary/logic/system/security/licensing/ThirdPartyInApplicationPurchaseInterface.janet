#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class ThirdPartyInApplicationPurchaseInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_isPurchased nil)
(var jm_onCreate nil)
(var jm_onDestroy nil)
(var jm_onStart nil)
(var jm_onActivityResult nil)
(var jm_onSaveInstanceState nil)
(var jm_onStop nil)
(var jm_requestPurchase nil)
(var jm_requestReceipts nil)
(var jm_add nil)
(var jm_getUserName nil)
(var jm_isEnabled nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ThirdPartyInApplicationPurchaseInterface" :jname "org.allbinary.logic.system.security.licensing.ThirdPartyInApplicationPurchaseInterface"} jproto))
    this))

    
(set jm_isPurchased (fn jm_isPurchased [this _lockableFeature]
    (error (JR/newException "AbstractMethodError" "isPurchased"))))
    
(set jm_onCreate (fn jm_onCreate [this _anyType _stateObject]
    (error (JR/newException "AbstractMethodError" "onCreate"))))
    
(set jm_onDestroy (fn jm_onDestroy [this]
    (error (JR/newException "AbstractMethodError" "onDestroy"))))
    
(set jm_onStart (fn jm_onStart [this]
    (error (JR/newException "AbstractMethodError" "onStart"))))
    
(set jm_onActivityResult (fn jm_onActivityResult [this _requestCode _resultCode _dataObject]
    (error (JR/newException "AbstractMethodError" "onActivityResult"))))
    
(set jm_onSaveInstanceState (fn jm_onSaveInstanceState [this _anyType]
    (error (JR/newException "AbstractMethodError" "onSaveInstanceState"))))
    
(set jm_onStop (fn jm_onStop [this]
    (error (JR/newException "AbstractMethodError" "onStop"))))
    
(set jm_requestPurchase (fn jm_requestPurchase [this _lockableFeature]
    (error (JR/newException "AbstractMethodError" "requestPurchase"))))
    
(set jm_requestReceipts (fn jm_requestReceipts [this]
    (error (JR/newException "AbstractMethodError" "requestReceipts"))))
    
(set jm_add (fn jm_add [this _lockableFeature]
    (error (JR/newException "AbstractMethodError" "add"))))
    
(set jm_getUserName (fn jm_getUserName [this]
    (error (JR/newException "AbstractMethodError" "getUserName"))))
    
(set jm_isEnabled (fn jm_isEnabled [this]
    (error (JR/newException "AbstractMethodError" "isEnabled"))))

(set jproto @{:java-type "ThirdPartyInApplicationPurchaseInterface" :java-interfaces [] :jm_isPurchased jm_isPurchased :types_jm_isPurchased_1 ["Any" "LockableFeature" ]  :jm_isPurchased_1 jm_isPurchased :jm_onCreate jm_onCreate :types_jm_onCreate_2 ["Any" "Any" "Any" ]  :jm_onCreate_2 jm_onCreate :jm_onDestroy jm_onDestroy :jm_onDestroy_0 jm_onDestroy :jm_onStart jm_onStart :jm_onStart_0 jm_onStart :jm_onActivityResult jm_onActivityResult :types_jm_onActivityResult_3 ["Any" "INT" "INT" "Any" ]  :jm_onActivityResult_3 jm_onActivityResult :jm_onSaveInstanceState jm_onSaveInstanceState :types_jm_onSaveInstanceState_1 ["Any" "Any" ]  :jm_onSaveInstanceState_1 jm_onSaveInstanceState :jm_onStop jm_onStop :jm_onStop_0 jm_onStop :jm_requestPurchase jm_requestPurchase :types_jm_requestPurchase_1 ["Any" "LockableFeature" ]  :jm_requestPurchase_1 jm_requestPurchase :jm_requestReceipts jm_requestReceipts :jm_requestReceipts_0 jm_requestReceipts :jm_add jm_add :types_jm_add_1 ["Any" "LockableFeature" ]  :jm_add_1 jm_add :jm_getUserName jm_getUserName :jm_getUserName_0 jm_getUserName :jm_isEnabled jm_isEnabled :jm_isEnabled_0 jm_isEnabled})


