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
# package org.allbinary.media.audio

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))

#BasicPlayer
# Java class PlayerComposite
(var jproto nil)
(var jnew_2 nil)
(var jm_addPlayerListener nil)
(var jm_removePlayerListener nil)
(var jm_close nil)
(var jm_deallocate nil)
(var jm_getContentType nil)
(var jm_getDuration nil)
(var jm_getMediaTime nil)
(var jm_prefetch nil)
(var jm_realize nil)
(var jm_getState nil)
(var jm_setLoopCount nil)
(var jm_setMediaTime nil)
(var jm_start nil)
(var jm_stop nil)
(var jm_getControl nil)
(var jm_getControls nil)
(var jm_setVolume nil)
(var jm_getPlayerP nil)

    
(set jnew_2 (fn jnew_2 [_player _repeatTime]
    (var this (JR/constructorTable @{:jclass "PlayerComposite" :jname "org.allbinary.media.audio.PlayerComposite" :f_logUtil nil :f_commonStrings nil :f_player nil :f_timeElapsedHelper nil :f_gameTickTimeDelayHelper nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
    (put this :f_timeElapsedHelper (TimeDelayHelper/jnew_1 0))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
        (set (this :f_player) _player)
        (set ((this :f_timeElapsedHelper) :f_delay) _repeatTime)
    this))
    
(set jm_addPlayerListener (fn jm_addPlayerListener [this _playerListener]
        (JR/invoke (this :f_player) :jm_addPlayerListener _playerListener)))
    
(set jm_removePlayerListener (fn jm_removePlayerListener [this _playerListener]
        (JR/invoke (this :f_player) :jm_removePlayerListener _playerListener)))
    
(set jm_close (fn jm_close [this]
        (JR/invoke (this :f_player) :jm_close)))
    
(set jm_deallocate (fn jm_deallocate [this]
        (JR/invoke (this :f_player) :jm_deallocate)))
    
(set jm_getContentType (fn jm_getContentType [this]
        (JR/invoke (this :f_player) :jm_getContentType)))
    
(set jm_getDuration (fn jm_getDuration [this]
        (JR/invoke (this :f_player) :jm_getDuration)))
    
(set jm_getMediaTime (fn jm_getMediaTime [this]
        (JR/invoke (this :f_player) :jm_getMediaTime)))
    
(set jm_prefetch (fn jm_prefetch [this]
        (try
            (do
            (JR/invoke (this :f_player) :jm_prefetch))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "prefetch" _e))))))
    
(set jm_realize (fn jm_realize [this]
        (try
            (do
            (JR/invoke (this :f_player) :jm_realize))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "realize" _e))))))
    
(set jm_getState (fn jm_getState [this]
        (JR/invoke (this :f_player) :jm_getState)))
    
(set jm_setLoopCount (fn jm_setLoopCount [this _count]
        (JR/invoke (this :f_player) :jm_setLoopCount _count)))
    
(set jm_setMediaTime (fn jm_setMediaTime [this _now]
    (label jreturn
        (try
            (do
            (return jreturn (JR/invoke (this :f_player) :jm_setMediaTime _now)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "setMediaTime" _e)
            (return jreturn (JR/i32 (- 1)))))))))
    
(set jm_start (fn jm_start [this]
        (try
            (do
            (if (JR/invoke (this :f_timeElapsedHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
                (do
                (JR/invoke (this :f_player) :jm_start))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_START_METHOD_NAME) _e))))))
    
(set jm_stop (fn jm_stop [this]
        (try
            (do
            (JR/invoke (this :f_player) :jm_stop))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "stop" _e))))))
    
(set jm_getControl (fn jm_getControl [this _controlType]
        (JR/invoke (this :f_player) :jm_getControl _controlType)))
    
(set jm_getControls (fn jm_getControls [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setVolume (fn jm_setVolume [this _leftVolume _rightVolume]
        (var _controllable2 (this :f_player))
        (JR/invoke _controllable2 :jm_setVolume _leftVolume _rightVolume)))
    
(set jm_getPlayerP (fn jm_getPlayerP [this]
        (this :f_player)))

(set jproto @{:java-type "PlayerComposite" :java-interfaces ["Controllable" "Player" ] :jm_addPlayerListener jm_addPlayerListener :types_jm_addPlayerListener_1 ["Any" "PlayerListener" ]  :jm_addPlayerListener_1 jm_addPlayerListener :jm_removePlayerListener jm_removePlayerListener :types_jm_removePlayerListener_1 ["Any" "PlayerListener" ]  :jm_removePlayerListener_1 jm_removePlayerListener :jm_close jm_close :jm_close_0 jm_close :jm_deallocate jm_deallocate :jm_deallocate_0 jm_deallocate :jm_getContentType jm_getContentType :jm_getContentType_0 jm_getContentType :jm_getDuration jm_getDuration :jm_getDuration_0 jm_getDuration :jm_getMediaTime jm_getMediaTime :jm_getMediaTime_0 jm_getMediaTime :jm_prefetch jm_prefetch :jm_prefetch_0 jm_prefetch :jm_realize jm_realize :jm_realize_0 jm_realize :jm_getState jm_getState :jm_getState_0 jm_getState :jm_setLoopCount jm_setLoopCount :jm_setLoopCount_1 jm_setLoopCount :jm_setMediaTime jm_setMediaTime :jm_setMediaTime_1 jm_setMediaTime :jm_start jm_start :jm_start_0 jm_start :jm_stop jm_stop :jm_stop_0 jm_stop :jm_getControl jm_getControl :types_jm_getControl_1 ["Any" "String" ]  :jm_getControl_1 jm_getControl :jm_getControls jm_getControls :jm_getControls_0 jm_getControls :jm_setVolume jm_setVolume :jm_setVolume_2 jm_setVolume :jm_getPlayerP jm_getPlayerP :jm_getPlayerP_0 jm_getPlayerP})


