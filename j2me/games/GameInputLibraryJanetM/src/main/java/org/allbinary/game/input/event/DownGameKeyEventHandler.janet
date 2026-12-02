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
(defn- LocalPlayerInputIdFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/LocalPlayerInputIdFactory" "jm_getInstance" args))
(import ./DownGameKeyEventHandlerBase :as DownGameKeyEventHandlerBase)

# Java class DownGameKeyEventHandler
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jcell_instanceArray :jnone)
(var jstatic_instanceArray nil)
(var jsetstatic_instanceArray nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getInstanceForDevice nil)
(var jm_getInstanceForPlayer nil)
(var jm_removeAllListeners nil)
(var jm_removeListenerSingleThreaded nil)
(var jm_removeListener nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jstatic_instanceArray (fn jstatic_instanceArray []
  (when (= jcell_instanceArray :jnone) (set jcell_instanceArray @[(DownGameKeyEventHandlerBase/jnew_0) (DownGameKeyEventHandlerBase/jnew_0) (DownGameKeyEventHandlerBase/jnew_0) (DownGameKeyEventHandlerBase/jnew_0) (DownGameKeyEventHandlerBase/jnew_0) (DownGameKeyEventHandlerBase/jnew_0)]))
  jcell_instanceArray))
(set jsetstatic_instanceArray (fn jsetstatic_instanceArray [value] (set jcell_instanceArray value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getInstanceForDevice (fn jm_getInstanceForDevice [this _deviceId]
        (var _playerInputId (JR/invoke (this :f_playerInputIdFactory) :jm_getPlayerForDevice _deviceId))
        ((jstatic_instanceArray) _playerInputId)))
    
(set jm_getInstanceForPlayer (fn jm_getInstanceForPlayer [this _playerInputId]
        ((jstatic_instanceArray) _playerInputId)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DownGameKeyEventHandler" :jname "org.allbinary.game.input.event.DownGameKeyEventHandler" :f_playerInputIdFactory nil} jproto))
    (JR/initReceiver this DownGameKeyEventHandlerBase/jproto DownGameKeyEventHandlerBase/jnew_0)
    (put this :f_playerInputIdFactory (LocalPlayerInputIdFactory/jm_getInstance))
    this))
    
(set jm_removeAllListeners (fn jm_removeAllListeners [this]
        (JR/invokeFrom DownGameKeyEventHandlerBase/jproto this :jm_removeAllListeners)
        (do
            (var _index (JR/i32 (- (length (jstatic_instanceArray)) 1)))
            (while (>= _index 0)
                (do
            (JR/invoke ((jstatic_instanceArray) _index) :jm_removeAllListeners))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_removeListenerSingleThreaded (fn jm_removeListenerSingleThreaded [this _eventListenerInterface]
        (JR/invokeFrom DownGameKeyEventHandlerBase/jproto this :jm_removeListenerSingleThreaded _eventListenerInterface)
        (do
            (var _index (JR/i32 (- (length (jstatic_instanceArray)) 1)))
            (while (>= _index 0)
                (do
            (JR/invoke ((jstatic_instanceArray) _index) :jm_removeListenerSingleThreaded _eventListenerInterface))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_removeListener (fn jm_removeListener [this _eventListenerInterface]
        (JR/invokeFrom DownGameKeyEventHandlerBase/jproto this :jm_removeListener _eventListenerInterface)
        (do
            (var _index (JR/i32 (- (length (jstatic_instanceArray)) 1)))
            (while (>= _index 0)
                (do
            (JR/invoke ((jstatic_instanceArray) _index) :jm_removeListener _eventListenerInterface))
                (do (set _index (JR/i32 (- _index 1))))))))

(set jproto (table/setproto @{:java-type "DownGameKeyEventHandler" :java-interfaces [] :jm_getInstanceForDevice jm_getInstanceForDevice :jm_getInstanceForDevice_1 jm_getInstanceForDevice :jm_getInstanceForPlayer jm_getInstanceForPlayer :jm_getInstanceForPlayer_1 jm_getInstanceForPlayer :jm_removeAllListeners jm_removeAllListeners :jm_removeAllListeners_0 jm_removeAllListeners :jm_removeListenerSingleThreaded jm_removeListenerSingleThreaded :types_jm_removeListenerSingleThreaded_1 ["Any" "EventListenerInterface" ]  :jm_removeListenerSingleThreaded_1 jm_removeListenerSingleThreaded :jm_removeListener jm_removeListener :types_jm_removeListener_1 ["Any" "EventListenerInterface" ]  :jm_removeListener_1 jm_removeListener} DownGameKeyEventHandlerBase/jproto))


