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
# package org.allbinary.game.ag.ai

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Canvas/jstatic_KEY_NUM1 [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_KEY_NUM1" args))
(defn- Canvas/jstatic_LEFT [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_LEFT" args))
(defn- Canvas/jstatic_DOWN [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_DOWN" args))
(defn- Canvas/jstatic_UP [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_UP" args))
(defn- Canvas/jstatic_RIGHT [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_RIGHT" args))
(defn- Direction/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/direction/Direction" "jm_getInstance" args))
(defn- DirectionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/direction/DirectionFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/game/ai/BasicAI :as BasicAI)
(defn- DestroyedEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/combat/destroy/event/DestroyedEventHandler" "jm_getInstance" args))
(defn- TrackingEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/tracking/TrackingEventHandler" "jm_getInstance" args))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- MathUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/MathUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class DiveAndDirectionalTrackingAI
(var jproto nil)
(var jnew_4 nil)
(var jm_processAI nil)
(var jm_init nil)
(var jm_target nil)
(var jm_verticalTargeting nil)
(var jm_horizontalTargeting nil)
(var jm_setDive nil)
(var jm_moveRight nil)
(var jm_moveLeft nil)
(var jm_moveDown nil)
(var jm_moveUp nil)
(var jm_dive nil)
(var jm_attack nil)
(var jm_drop nil)
(var jm_isBeyondTarget nil)
(var jm_onEvent nil)
(var jm_onMovement nil)
(var jm_onDestroyed nil)
(var jm_setLastDirection nil)
(var jm_setLastKey nil)
(var jm_getLastDirection nil)
(var jm_toString nil)

    
(set jnew_4 (fn jnew_4 [_ownerLayerInterface _artificialIntelligenceInterface _gameInput _visitor]
    (var this (JR/constructorTable @{:jclass "DiveAndDirectionalTrackingAI" :jname "org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI" :f_mathUtil nil :f_directionFactory nil :f_gameTickTimeDelayHelper nil :f_timeDelayHelper nil :f_list nil :f_directionalInterface nil :f_velocityInterface nil :f_directionToKeyMap nil :f_initialDropped false :f_diveP false :f_directionOfTarget nil :f_MIN_DISTANCE 0 :f_lastTrackingLayerInterface nil :f_artificialIntelligenceInterface nil :f_aiVistor nil :f_lastDirection nil} jproto))
        (JR/initReceiver this BasicAI/jproto BasicAI/jnew_2 _ownerLayerInterface _gameInput)
    (put this :f_mathUtil (MathUtil/jm_getInstance))
    (put this :f_directionFactory (DirectionFactory/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_timeDelayHelper (TimeDelayHelper/jnew_1 500))
    (put this :f_list (BasicArrayListD/jnew_0))
    
    
    (put this :f_directionToKeyMap @[(Canvas/jstatic_LEFT) (Canvas/jstatic_DOWN) (Canvas/jstatic_UP) (Canvas/jstatic_RIGHT)])
    
    
    (put this :f_directionOfTarget (Direction/jm_getInstance 0))
    (put this :f_MIN_DISTANCE 40)
    (put this :f_lastTrackingLayerInterface (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
    
    
    (put this :f_lastDirection ((DirectionFactory/jm_getInstance) :f_NO_DIRECTION))
        (set (this :f_aiVistor) _visitor)
        (set (this :f_artificialIntelligenceInterface) _artificialIntelligenceInterface)
        (var _directionalCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (set (this :f_directionalInterface) (JR/invoke _directionalCompositeInterface :jm_getDirectionalInterface))
        (var _velocityInterfaceCompositeInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (set (this :f_velocityInterface) (JR/invoke _velocityInterfaceCompositeInterface :jm_getVelocityProperties))
        (JR/invoke (DestroyedEventHandler/jm_getInstance) :jm_addListenerInterface this)
        (JR/invoke this :jm_init)
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (if (JR/invoke this :jm_isBeyondTarget)
            (do
            (JR/invoke this :jm_init)
            (JR/invoke (this :f_velocityInterface) :jm_zero)))
        (if (not (this :f_diveP))
            (do
            (JR/invoke this :jm_target _allBinaryLayerManager))
            (do
            (JR/invoke this :jm_dive)
            (JR/invoke this :jm_attack)))
        (JR/invoke (this :f_list) :jm_clear)))
    
(set jm_init (fn jm_init [this]
        (set (this :f_diveP) false)
        (set (this :f_directionOfTarget) ((DirectionFactory/jm_getInstance) :f_NOT_BORDERED_WITH))
        (JR/invoke (TrackingEventHandler/jm_getInstance) :jm_addListenerInterface this)))
    
(set jm_target (fn jm_target [this _allBinaryLayerManager]
        (if (= (JR/invoke (this :f_list) :jm_size) 0)
            (do
            (break)))
        (var _lastTrackingEvent (JR/invoke (this :f_list) :jm_removeAt 0))
        (set (this :f_lastTrackingLayerInterface) (JR/invoke _lastTrackingEvent :jm_getLayerInterface))
        (var _layerInterface (this :f_lastTrackingLayerInterface))
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (var _groupArray (JR/invoke _layerInterface :jm_getGroupInterface))
        (var _ownerGroupArray (JR/invoke _ownerLayerInterface :jm_getGroupInterface))
        (if (= _groupArray _ownerGroupArray)
            (do
            (break)))
        (var _x (JR/invoke (this :f_lastTrackingLayerInterface) :jm_getXP))
        (var _y (JR/invoke (this :f_lastTrackingLayerInterface) :jm_getYP))
        (var _yDistance (JR/i32 (- (JR/i32 (- (JR/invoke _ownerLayerInterface :jm_getYP) _y)) (JR/invoke _ownerLayerInterface :jm_getHeight))))
        (var _xDistance (JR/i32 (- (JR/i32 (- (JR/invoke _ownerLayerInterface :jm_getXP) _x)) (JR/invoke _ownerLayerInterface :jm_getWidth))))
        (var _directionFactory (DirectionFactory/jm_getInstance))
        (if (> (JR/invoke (this :f_mathUtil) :jm_abs _yDistance) (JR/invoke (this :f_mathUtil) :jm_abs _xDistance))
            (do
            (if (> _yDistance (this :f_MIN_DISTANCE))
                (do
                (set (this :f_directionOfTarget) (_directionFactory :f_UP)))
                (if (< _yDistance (JR/i32 (- (this :f_MIN_DISTANCE))))
                (do
                (set (this :f_directionOfTarget) (_directionFactory :f_DOWN))))))
            (do
            (if (> _xDistance (this :f_MIN_DISTANCE))
                (do
                (set (this :f_directionOfTarget) (_directionFactory :f_LEFT)))
                (if (< _xDistance (JR/i32 (- (this :f_MIN_DISTANCE))))
                (do
                (set (this :f_directionOfTarget) (_directionFactory :f_RIGHT)))))))
        (if (and (not (this :f_initialDropped)) (not= (this :f_directionOfTarget) (_directionFactory :f_NOT_BORDERED_WITH)))
            (do
            (JR/invoke this :jm_drop)))
        (if (this :f_initialDropped)
            (do
            (if (or (= (this :f_directionOfTarget) (_directionFactory :f_UP)) (= (this :f_directionOfTarget) (_directionFactory :f_DOWN)))
                (do
                (JR/invoke this :jm_verticalTargeting _x))
                (if (or (= (this :f_directionOfTarget) (_directionFactory :f_LEFT)) (= (this :f_directionOfTarget) (_directionFactory :f_RIGHT)))
                (do
                (JR/invoke this :jm_horizontalTargeting _y))
                (do
                (JR/invoke (this :f_artificialIntelligenceInterface) :jm_processAI _allBinaryLayerManager))))))))
    
(set jm_verticalTargeting (fn jm_verticalTargeting [this _x]
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (if (< (JR/invoke _ownerLayerInterface :jm_getXP) _x)
            (do
            (JR/invoke this :jm_moveRight)))
        (if (> (JR/invoke _ownerLayerInterface :jm_getXP) _x)
            (do
            (JR/invoke this :jm_moveLeft)))
        (if (and (> (JR/invoke _ownerLayerInterface :jm_getXP) (JR/i32 (- _x 3))) (< (JR/invoke _ownerLayerInterface :jm_getXP) (JR/i32 (+ _x 3))))
            (do
            (JR/invoke this :jm_setDive)))))
    
(set jm_horizontalTargeting (fn jm_horizontalTargeting [this _y]
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (if (< (JR/invoke _ownerLayerInterface :jm_getYP) _y)
            (do
            (JR/invoke this :jm_moveDown)))
        (if (> (JR/invoke _ownerLayerInterface :jm_getYP) _y)
            (do
            (JR/invoke this :jm_moveUp)))
        (if (and (> (JR/invoke _ownerLayerInterface :jm_getYP) (JR/i32 (- _y 3))) (< (JR/invoke _ownerLayerInterface :jm_getYP) (JR/i32 (+ _y 3))))
            (do
            (JR/invoke this :jm_setDive)))))
    
(set jm_setDive (fn jm_setDive [this]
        (set (this :f_diveP) true)
        (JR/invoke (this :f_velocityInterface) :jm_zero)
        (JR/invoke (TrackingEventHandler/jm_getInstance) :jm_removeListener this)))
    
(set jm_moveRight (fn jm_moveRight [this]
        (JR/invoke this :jm_setLastDirection ((this :f_directionFactory) :f_RIGHT))
        (JR/invoke (this :f_directionalInterface) :jm_setFrameByDirection (this :f_lastDirection))
        (JR/invoke (this :f_aiVistor) :jm_visit this)))
    
(set jm_moveLeft (fn jm_moveLeft [this]
        (JR/invoke this :jm_setLastDirection ((this :f_directionFactory) :f_LEFT))
        (JR/invoke (this :f_directionalInterface) :jm_setFrameByDirection (this :f_lastDirection))
        (JR/invoke (this :f_aiVistor) :jm_visit this)))
    
(set jm_moveDown (fn jm_moveDown [this]
        (JR/invoke this :jm_setLastDirection ((this :f_directionFactory) :f_DOWN))
        (JR/invoke (this :f_directionalInterface) :jm_setFrameByDirection (this :f_lastDirection))
        (JR/invoke (this :f_aiVistor) :jm_visit this)))
    
(set jm_moveUp (fn jm_moveUp [this]
        (JR/invoke this :jm_setLastDirection ((this :f_directionFactory) :f_UP))
        (JR/invoke (this :f_directionalInterface) :jm_setFrameByDirection (this :f_lastDirection))
        (JR/invoke (this :f_aiVistor) :jm_visit this)))
    
(set jm_dive (fn jm_dive [this]
        (JR/invoke (this :f_directionalInterface) :jm_setFrameByDirection (this :f_directionOfTarget))
        (JR/invoke (this :f_aiVistor) :jm_visit this)))
    
(set jm_attack (fn jm_attack [this]
        (JR/invokeFrom BasicAI/jproto this :jm_processKeyAI (Canvas/jstatic_KEY_NUM1))))
    
(set jm_drop (fn jm_drop [this]
        (if (JR/invoke (this :f_timeDelayHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
            (do
            (set (this :f_initialDropped) true)
            (JR/invoke (this :f_aiVistor) :jm_visit this)))))
    
(set jm_isBeyondTarget (fn jm_isBeyondTarget [this]
        (if (= (this :f_directionOfTarget) ((this :f_directionFactory) :f_DOWN))
            (do
            (if (> (JR/invoke (JR/invoke this :jm_getOwnerLayerInterface) :jm_getYP) (JR/i32 (+ (JR/invoke (this :f_lastTrackingLayerInterface) :jm_getYP) (this :f_MIN_DISTANCE))))
                (do
                (break true))
                (do
                (break false))))
            (if (= (this :f_directionOfTarget) ((this :f_directionFactory) :f_UP))
            (do
            (if (< (JR/invoke (JR/invoke this :jm_getOwnerLayerInterface) :jm_getYP) (JR/i32 (+ (JR/invoke (this :f_lastTrackingLayerInterface) :jm_getYP) (this :f_MIN_DISTANCE))))
                (do
                (break true))
                (do
                (break false))))
            (if (= (this :f_directionOfTarget) ((this :f_directionFactory) :f_RIGHT))
            (do
            (if (> (JR/invoke (JR/invoke this :jm_getOwnerLayerInterface) :jm_getXP) (JR/i32 (+ (JR/invoke (this :f_lastTrackingLayerInterface) :jm_getXP) (this :f_MIN_DISTANCE))))
                (do
                (break true))
                (do
                (break false))))
            (if (= (this :f_directionOfTarget) ((this :f_directionFactory) :f_LEFT))
            (do
            (if (< (JR/invoke (JR/invoke this :jm_getOwnerLayerInterface) :jm_getXP) (JR/i32 (+ (JR/invoke (this :f_lastTrackingLayerInterface) :jm_getXP) (this :f_MIN_DISTANCE))))
                (do
                (break true))
                (do
                (break false))))
            (do
            (break false))))))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onMovement (fn jm_onMovement [this _trackingEvent]
        (JR/invoke (this :f_list) :jm_add _trackingEvent)))
    
(set jm_onDestroyed (fn jm_onDestroyed [this _destroyedEvent]
        (if (= (JR/invoke this :jm_getOwnerLayerInterface) (JR/invoke _destroyedEvent :jm_getLayerInterface))
            (do
            (JR/invoke (TrackingEventHandler/jm_getInstance) :jm_removeListener this)
            (JR/invoke (DestroyedEventHandler/jm_getInstance) :jm_removeListener this)))))
    
(set jm_setLastDirection (fn jm_setLastDirection [this _lastDirection]
        (set (this :f_lastDirection) _lastDirection)
        (var _value (JR/invoke (JR/invoke this :jm_getLastDirection) :jm_getValue))
        (if (< _value 4)
            (do
            (JR/invokeFrom BasicAI/jproto this :jm_setLastKey ((this :f_directionToKeyMap) _value))))))
    
(set jm_setLastKey (fn jm_setLastKey [this _lastKey]
        (JR/invokeFrom BasicAI/jproto this :jm_setLastKey _lastKey)
        (if (= (JR/invoke this :jm_getLastKey) (Canvas/jstatic_LEFT))
            (do
            (set (this :f_lastDirection) ((DirectionFactory/jm_getInstance) :f_LEFT)))
            (if (= (JR/invoke this :jm_getLastKey) (Canvas/jstatic_DOWN))
            (do
            (set (this :f_lastDirection) ((DirectionFactory/jm_getInstance) :f_DOWN)))
            (if (= (JR/invoke this :jm_getLastKey) (Canvas/jstatic_UP))
            (do
            (set (this :f_lastDirection) ((DirectionFactory/jm_getInstance) :f_UP)))
            (if (= (JR/invoke this :jm_getLastKey) (Canvas/jstatic_RIGHT))
            (do
            (set (this :f_lastDirection) ((DirectionFactory/jm_getInstance) :f_RIGHT)))))))))
    
(set jm_getLastDirection (fn jm_getLastDirection [this]
        (this :f_lastDirection)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (JR/invokeFrom BasicAI/jproto this :jm_toString))
        (JR/invoke _stringBuffer :jm_append " LastDirection: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (JR/invoke this :jm_getLastDirection)))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "DiveAndDirectionalTrackingAI" :java-interfaces ["TrackingEventListenerInterface" "DestroyedEventListenerInterface" ] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI :jm_init jm_init :jm_init_0 jm_init :jm_target jm_target :types_jm_target_1 ["Any" "AllBinaryLayerManager" ]  :jm_target_1 jm_target :jm_verticalTargeting jm_verticalTargeting :jm_verticalTargeting_1 jm_verticalTargeting :jm_horizontalTargeting jm_horizontalTargeting :jm_horizontalTargeting_1 jm_horizontalTargeting :jm_setDive jm_setDive :jm_setDive_0 jm_setDive :jm_moveRight jm_moveRight :jm_moveRight_0 jm_moveRight :jm_moveLeft jm_moveLeft :jm_moveLeft_0 jm_moveLeft :jm_moveDown jm_moveDown :jm_moveDown_0 jm_moveDown :jm_moveUp jm_moveUp :jm_moveUp_0 jm_moveUp :jm_dive jm_dive :jm_dive_0 jm_dive :jm_attack jm_attack :jm_attack_0 jm_attack :jm_drop jm_drop :jm_drop_0 jm_drop :jm_isBeyondTarget jm_isBeyondTarget :jm_isBeyondTarget_0 jm_isBeyondTarget :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onMovement jm_onMovement :types_jm_onMovement_1 ["Any" "TrackingEvent" ]  :jm_onMovement_1 jm_onMovement :jm_onDestroyed jm_onDestroyed :types_jm_onDestroyed_1 ["Any" "DestroyedEvent" ]  :jm_onDestroyed_1 jm_onDestroyed :jm_setLastDirection jm_setLastDirection :types_jm_setLastDirection_1 ["Any" "Direction" ]  :jm_setLastDirection_1 jm_setLastDirection :jm_setLastKey jm_setLastKey :jm_setLastKey_1 jm_setLastKey :jm_getLastDirection jm_getLastDirection :jm_getLastDirection_0 jm_getLastDirection :jm_toString jm_toString :jm_toString_0 jm_toString} BasicAI/jproto))


