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
# package org.allbinary.game.input.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- PressGameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "./PressGameKeyEventHandler" "jm_getInstance" args))
(defn- UpGameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "./UpGameKeyEventHandler" "jm_getInstance" args))
(defn- DownGameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "./DownGameKeyEventHandler" "jm_getInstance" args))

# Java class GameKeyEventHandler
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_removeAllListeners nil)
(var jm_addListenerForPlayer nil)
(var jm_addListener nil)
(var jm_removeListener nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameKeyEventHandler" :jname "org.allbinary.game.input.event.GameKeyEventHandler" :f_logUtil nil :f_commonStrings nil :f_pressGameKeyEventHandler nil :f_upGameKeyEventHandler nil :f_downGameKeyEventHandler nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_pressGameKeyEventHandler (PressGameKeyEventHandler/jm_getInstance))
    (put this :f_upGameKeyEventHandler (UpGameKeyEventHandler/jm_getInstance))
    (put this :f_downGameKeyEventHandler (DownGameKeyEventHandler/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_removeAllListeners (fn jm_removeAllListeners [this]
        (JR/invoke (this :f_pressGameKeyEventHandler) :jm_removeAllListeners)
        (JR/invoke (this :f_upGameKeyEventHandler) :jm_removeAllListeners)
        (JR/invoke (this :f_downGameKeyEventHandler) :jm_removeAllListeners)))
    
(set jm_addListenerForPlayer (fn jm_addListenerForPlayer [this _eventListenerInterface _playerInputId]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _eventListenerInterface :jm_toString) this ((this :f_commonStrings) :f_ADD_LISTENER))
        (JR/invoke (this :f_pressGameKeyEventHandler) :jm_addListenerSingleThreaded _eventListenerInterface)
        (JR/invoke (JR/invoke (this :f_upGameKeyEventHandler) :jm_getInstanceForPlayer _playerInputId) :jm_addListenerSingleThreaded _eventListenerInterface)
        (JR/invoke (JR/invoke (this :f_downGameKeyEventHandler) :jm_getInstanceForPlayer _playerInputId) :jm_addListenerSingleThreaded _eventListenerInterface)))
    
(set jm_addListener (fn jm_addListener [this _eventListenerInterface]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _eventListenerInterface :jm_toString) this ((this :f_commonStrings) :f_ADD_LISTENER))
        (JR/invoke (this :f_pressGameKeyEventHandler) :jm_addListenerSingleThreaded _eventListenerInterface)
        (JR/invoke (this :f_upGameKeyEventHandler) :jm_addListenerSingleThreaded _eventListenerInterface)
        (JR/invoke (this :f_downGameKeyEventHandler) :jm_addListenerSingleThreaded _eventListenerInterface)))
    
(set jm_removeListener (fn jm_removeListener [this _eventListenerInterface]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _eventListenerInterface :jm_toString) this ((this :f_commonStrings) :f_REMOVE_LISTENER))
        (JR/invoke (this :f_pressGameKeyEventHandler) :jm_removeListenerSingleThreaded _eventListenerInterface)
        (JR/invoke (this :f_upGameKeyEventHandler) :jm_removeListenerSingleThreaded _eventListenerInterface)
        (JR/invoke (this :f_downGameKeyEventHandler) :jm_removeListenerSingleThreaded _eventListenerInterface)))

(set jproto @{:java-type "GameKeyEventHandler" :java-interfaces [] :jm_removeAllListeners jm_removeAllListeners :jm_removeAllListeners_0 jm_removeAllListeners :jm_addListenerForPlayer jm_addListenerForPlayer :types_jm_addListenerForPlayer_2 ["Any" "EventListenerInterface" "INT" ]  :jm_addListenerForPlayer_2 jm_addListenerForPlayer :jm_addListener jm_addListener :types_jm_addListener_1 ["Any" "EventListenerInterface" ]  :jm_addListener_1 jm_addListener :jm_removeListener jm_removeListener :types_jm_removeListener_1 ["Any" "EventListenerInterface" ]  :jm_removeListener_1 jm_removeListener})


