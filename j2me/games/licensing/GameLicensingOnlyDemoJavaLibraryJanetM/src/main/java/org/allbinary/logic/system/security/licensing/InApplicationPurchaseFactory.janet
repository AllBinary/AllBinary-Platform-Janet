# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class InApplicationPurchaseFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_onCreate nil)
(var jm_onStart nil)
(var jm_onResult nil)
(var jm_onSaveState nil)
(var jm_onStop nil)
(var jm_onDestroy nil)
(var jm_purchase nil)
(var jm_isPurchased nil)
(var jm_add nil)
(var jm_getUserName nil)
(var jm_isEnabled nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "InApplicationPurchaseFactory" :jname "org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory"} jproto))
    this))
    
(set jm_init (fn jm_init [this _anyType _stateObject]
    nil))
    
(set jm_onCreate (fn jm_onCreate [this _anyType _stateObject]
    nil))
    
(set jm_onStart (fn jm_onStart [this]
    nil))
    
(set jm_onResult (fn jm_onResult [this _requestCode _resultCode _data]
    nil))
    
(set jm_onSaveState (fn jm_onSaveState [this _anyType]
    nil))
    
(set jm_onStop (fn jm_onStop [this]
    nil))
    
(set jm_onDestroy (fn jm_onDestroy [this]
    nil))
    
(set jm_purchase (fn jm_purchase [this _lockableFeature]
    nil))
    
(set jm_isPurchased (fn jm_isPurchased [this _lockableFeature]
        false))
    
(set jm_add (fn jm_add [this _lockableFeature]
    nil))
    
(set jm_getUserName (fn jm_getUserName [this]
        ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))
    
(set jm_isEnabled (fn jm_isEnabled [this]
        false))

(set jproto @{:java-type "InApplicationPurchaseFactory" :java-interfaces [] :jm_init jm_init :types_jm_init_2 ["Any" "Any" "Any" ]  :jm_init_2 jm_init :jm_onCreate jm_onCreate :types_jm_onCreate_2 ["Any" "Any" "Any" ]  :jm_onCreate_2 jm_onCreate :jm_onStart jm_onStart :jm_onStart_0 jm_onStart :jm_onResult jm_onResult :types_jm_onResult_3 ["Any" "INT" "INT" "Any" ]  :jm_onResult_3 jm_onResult :jm_onSaveState jm_onSaveState :types_jm_onSaveState_1 ["Any" "Any" ]  :jm_onSaveState_1 jm_onSaveState :jm_onStop jm_onStop :jm_onStop_0 jm_onStop :jm_onDestroy jm_onDestroy :jm_onDestroy_0 jm_onDestroy :jm_purchase jm_purchase :types_jm_purchase_1 ["Any" "LockableFeature" ]  :jm_purchase_1 jm_purchase :jm_isPurchased jm_isPurchased :types_jm_isPurchased_1 ["Any" "LockableFeature" ]  :jm_isPurchased_1 jm_isPurchased :jm_add jm_add :types_jm_add_1 ["Any" "LockableFeature" ]  :jm_add_1 jm_add :jm_getUserName jm_getUserName :jm_getUserName_0 jm_getUserName :jm_isEnabled jm_isEnabled :jm_isEnabled_0 jm_isEnabled})


