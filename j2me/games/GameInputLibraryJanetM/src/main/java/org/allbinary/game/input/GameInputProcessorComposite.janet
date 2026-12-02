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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./PlayerGameInput :as PlayerGameInput)

# Java class GameInputProcessorComposite
(var jproto nil)
(var jnew_2 nil)
(var jm_update nil)
(var jm_toString nil)

    
(set jnew_2 (fn jnew_2 [_name _gameInputProcessorInterface]
    (var this (JR/constructorTable @{:jclass "GameInputProcessorComposite" :jname "org.allbinary.game.input.GameInputProcessorComposite" :f_name nil :f_gameInputProcessorInterface nil :f_NAME_LABEL nil} jproto))
        (JR/initReceiver this PlayerGameInput/jproto PlayerGameInput/jnew_3 (BasicArrayListD/jnew_0) (BasicArrayListD/jnew_0) (JR/i32 (- 1)))
    
    
    (put this :f_NAME_LABEL " GameInputProcessorInterface: ")
        (set (this :f_name) _name)
        (set (this :f_gameInputProcessorInterface) _gameInputProcessorInterface)
    this))
    
(set jm_update (fn jm_update [this]
        (try
            (do
            (var _list (JR/invoke this :jm_getGameKeyEventList))
            (JR/invoke (this :f_gameInputProcessorInterface) :jm_onInput _list))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_UPDATE) _e))))))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invokeFrom PlayerGameInput/jproto this :jm_toString)) :jm_append (this :f_NAME_LABEL)) :jm_append (this :f_name)) :jm_toString)))

(set jproto (table/setproto @{:java-type "GameInputProcessorComposite" :java-interfaces [] :jm_update jm_update :jm_update_0 jm_update :jm_toString jm_toString :jm_toString_0 jm_toString} PlayerGameInput/jproto))


