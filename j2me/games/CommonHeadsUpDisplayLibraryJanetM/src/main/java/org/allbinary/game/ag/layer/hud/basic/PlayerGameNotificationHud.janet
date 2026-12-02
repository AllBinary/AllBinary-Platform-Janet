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
# package org.allbinary.game.ag.layer.hud.basic

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameAdStateFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/business/advertisement/GameAdStateFactory" "jm_getInstance" args))
(defn- Processor/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/canvas/Processor" "jm_getInstance" args))
(defn- GameNotification/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotification" "jnew_0" args))
(import ../../../../../../../org/allbinary/game/ag/layer/hud/basic/notification/GameNotificationHud :as GameNotificationHud)
(defn- GameNotificationEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/game/layer/hud/event/GameNotificationEventHandler" "jm_getInstance" args))
(defn- CustomGPoint/jm_getInstance3 [& args] (JR/call jfile "../../../../../../../org/allbinary/graphics/CustomGPoint" "jm_getInstance3" args))
(defn- CustomGPoint/jstatic_NULL_CUSTOM_POINT [& args] (JR/call jfile "../../../../../../../org/allbinary/graphics/CustomGPoint" "jstatic_NULL_CUSTOM_POINT" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))
(import ../../../../../../../java/lang/Integer :as Integer)
(import ../../../../../../../java/lang/Boolean :as Boolean)
(defn- SetAndRemoveProcessor/jnew_1 [& args] (JR/call jfile "./SetAndRemoveProcessor" "jnew_1" args))
(defn- NextUnremoveableProcessor/jnew_1 [& args] (JR/call jfile "./NextUnremoveableProcessor" "jnew_1" args))

# Java class PlayerGameNotificationHud
(var jproto nil)
(var jnew_4 nil)
(var jm_updateMeasurement nil)
(var jm_getPoint nil)
(var jm_add nil)
(var jm_processTick nil)
(var jm_setAndRemove nil)
(var jm_setAndRemoveProcess nil)
(var jm_setNextUnremoveable nil)
(var jm_setNextUnremoveableProcess nil)
(var jm_clear nil)
(var jm_paint nil)

    
(set jnew_4 (fn jnew_4 [_location _direction _bufferZone _basicColor]
    (var this (JR/constructorTable @{:jclass "PlayerGameNotificationHud" :jname "org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud" :f_gameTickTimeDelayHelper nil :f_EMPTY_STRING nil :f_displayInfo nil :f_timeDelayHelper nil :f_circularIndexUtil nil :f_gameNotification nil :f_permanentGameNotification nil :f_setAndRemoveProcessor nil :f_nextUnremoveableProcessor nil :f_processor nil :f_PERMANENT_GAME_NOTIFICATION nil :f_lastString nil :f_string nil :f_point nil :f_width 0} jproto))
        (JR/initReceiver this GameNotificationHud/jproto GameNotificationHud/jnew_4 _location _direction _bufferZone _basicColor)
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_EMPTY_STRING ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_displayInfo (DisplayInfoSingleton/jm_getInstance))
    (put this :f_timeDelayHelper (TimeDelayHelper/jnew_1 0))
    
    (put this :f_gameNotification (GameNotification/jnew_0))
    (put this :f_permanentGameNotification (GameNotification/jnew_0))
    (put this :f_setAndRemoveProcessor (SetAndRemoveProcessor/jnew_1 this))
    (put this :f_nextUnremoveableProcessor (NextUnremoveableProcessor/jnew_1 this))
    (put this :f_processor (Processor/jm_getInstance))
    (put this :f_PERMANENT_GAME_NOTIFICATION "Permanent Game Notification: ")
    (put this :f_lastString ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_string (this :f_EMPTY_STRING))
    (put this :f_point (CustomGPoint/jstatic_NULL_CUSTOM_POINT))
    
        (set (this :f_circularIndexUtil) (CircularIndexUtil/jm_createInstance 0))
        (var _gameNotificationEventHandler (GameNotificationEventHandler/jm_getInstance))
        (JR/invoke _gameNotificationEventHandler :jm_removeAllListeners)
        (JR/invoke _gameNotificationEventHandler :jm_addListenerInterface this)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (try
            (do
            (JR/invokeFrom GameNotificationHud/jproto this :jm_updateMeasurement _graphics)
            (var _font (JR/invoke _graphics :jm_getFont))
            (set (this :f_width) (JR/invoke _font :jm_stringWidth (this :f_string)))
            (JR/invoke (this :f_processor) :jm_process)
            (set (this :f_processor) (Processor/jm_getInstance)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _logUtil (LogUtil/jm_getInstance))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke _logUtil :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_UPDATE) _e))))))
    
(set jm_getPoint (fn jm_getPoint [this _x _y]
        (set (this :f_point) (CustomGPoint/jm_getInstance3 0 0))
        (JR/invoke (this :f_point) :jm_setX _x)
        (JR/invoke (this :f_point) :jm_setY _y)
        (this :f_point)))
    
(set jm_add (fn jm_add [this _string _seconds _basicColor _permanent]
        (if (JR/invoke _permanent :jm_booleanValue)
            (do
            (if (not= (this :f_lastString) _string)
                (do
                (set (this :f_lastString) _string)
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (this :f_PERMANENT_GAME_NOTIFICATION)) :jm_append _string) :jm_toString) this ((this :f_commonStrings) :f_ADD))))
            (JR/invoke (this :f_permanentGameNotification) :jm_add _string _seconds _basicColor)
            (JR/invoke (this :f_circularIndexUtil) :jm_setSize (JR/invoke (this :f_permanentGameNotification) :jm_getSize)))
            (do
            (JR/invoke (this :f_gameNotification) :jm_add _string _seconds _basicColor)))))
    
(set jm_processTick (fn jm_processTick [this]
        (if (JR/invoke (this :f_timeDelayHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
            (do
            (var _gameAdState (JR/invoke (GameAdStateFactory/jm_getInstance) :jm_getCurrentInstance))
            (if (JR/invoke _gameAdState :jm_isShowingAtLocation (JR/invoke this :jm_getLocation))
                (do
                (set (this :f_offsetY) (JR/i32 (- 54))))
                (do
                (set (this :f_offsetY) 0)))
            (if (> (JR/invoke (this :f_gameNotification) :jm_getSize) 0)
                (do
                (JR/invoke this :jm_setAndRemove))
                (if (> (JR/invoke (this :f_permanentGameNotification) :jm_getSize) 0)
                (do
                (JR/invoke this :jm_setNextUnremoveable))
                (do
                (set (this :f_string) (this :f_EMPTY_STRING)))))))))
    
(set jm_setAndRemove (fn jm_setAndRemove [this]
        (set (this :f_string) (JR/invoke ((this :f_gameNotification) :f_stringList) :jm_removeAt 0))
        (set (this :f_processor) (this :f_setAndRemoveProcessor))))
    
(set jm_setAndRemoveProcess (fn jm_setAndRemoveProcess [this]
        (JR/invoke this :jm_setX (brshift (JR/i32 (- (JR/invoke (this :f_displayInfo) :jm_getLastWidth) (this :f_width))) 1))
        (JR/invoke (this :f_point) :jm_setX (JR/invoke this :jm_getX))
        (JR/invoke (this :f_point) :jm_setY (JR/invoke this :jm_getY))
        (var _time (JR/invoke ((this :f_gameNotification) :f_timeList) :jm_removeAt 0))
        (var _iTime (JR/i32 (* (JR/invoke _time :jm_intValue) 1000)))
        (if (= _iTime 0)
            (do
            (set _iTime 500)))
        (set ((this :f_timeDelayHelper) :f_delay) _iTime)
        (JR/invoke this :jm_setBasicColorP (JR/invoke ((this :f_gameNotification) :f_colorList) :jm_removeAt 0))))
    
(set jm_setNextUnremoveable (fn jm_setNextUnremoveable [this]
        (var _index (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))
        (set (this :f_string) ((((this :f_permanentGameNotification) :f_stringList) :f_objectArray) _index))
        (set (this :f_processor) (this :f_nextUnremoveableProcessor))))
    
(set jm_setNextUnremoveableProcess (fn jm_setNextUnremoveableProcess [this]
        (var _index (JR/invoke (this :f_circularIndexUtil) :jm_getIndex))
        (JR/invoke this :jm_setX (brshift (JR/i32 (- (JR/invoke (this :f_displayInfo) :jm_getLastWidth) (this :f_width))) 1))
        (JR/invoke (this :f_point) :jm_setX (JR/invoke this :jm_getX))
        (JR/invoke (this :f_point) :jm_setY (JR/invoke this :jm_getY))
        (var _time ((((this :f_permanentGameNotification) :f_timeList) :f_objectArray) _index))
        (set ((this :f_timeDelayHelper) :f_delay) (JR/i32 (* (JR/invoke _time :jm_intValue) 1000)))
        (JR/invoke this :jm_setBasicColorP ((((this :f_permanentGameNotification) :f_colorList) :f_objectArray) _index))
        (JR/invoke (this :f_circularIndexUtil) :jm_next)))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_gameNotification) :jm_clear)
        (JR/invoke (this :f_permanentGameNotification) :jm_clear)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (JR/invokeFrom GameNotificationHud/jproto this :jm_paintString _graphics (this :f_string))))

(set jproto (table/setproto @{:java-type "PlayerGameNotificationHud" :java-interfaces ["UpdateMyFontInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_getPoint jm_getPoint :jm_getPoint_2 jm_getPoint :jm_add jm_add :types_jm_add_4 ["Any" "String" "Integer" "BasicColor" "Boolean" ]  :jm_add_4 jm_add :jm_processTick jm_processTick :jm_processTick_0 jm_processTick :jm_setAndRemove jm_setAndRemove :jm_setAndRemove_0 jm_setAndRemove :jm_setAndRemoveProcess jm_setAndRemoveProcess :jm_setAndRemoveProcess_0 jm_setAndRemoveProcess :jm_setNextUnremoveable jm_setNextUnremoveable :jm_setNextUnremoveable_0 jm_setNextUnremoveable :jm_setNextUnremoveableProcess jm_setNextUnremoveableProcess :jm_setNextUnremoveableProcess_0 jm_setNextUnremoveableProcess :jm_clear jm_clear :jm_clear_0 jm_clear :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} GameNotificationHud/jproto))


