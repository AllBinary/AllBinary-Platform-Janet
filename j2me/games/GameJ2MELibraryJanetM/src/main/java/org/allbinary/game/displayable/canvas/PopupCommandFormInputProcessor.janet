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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./CommandFormInputProcessor :as CommandFormInputProcessor)

# Java class PopupCommandFormInputProcessor
(var jproto nil)
(var jnew_5 nil)
(var jm_processInput nil)
(var jm_processMotionInput nil)

    
(set jnew_5 (fn jnew_5 [_gameKeyEventList _playerInputId _gameCanvas _form _popupMenuInputProcessor]
    (var this (JR/constructorTable @{:jclass "PopupCommandFormInputProcessor" :jname "org.allbinary.game.displayable.canvas.PopupCommandFormInputProcessor"} jproto))
        (JR/initReceiver this CommandFormInputProcessor/jproto CommandFormInputProcessor/jnew_4 _gameKeyEventList _playerInputId _gameCanvas _form)
    this))
    
(set jm_processInput (fn jm_processInput [this _key]
        (JR/invokeFrom CommandFormInputProcessor/jproto this :jm_processInput _key)))
    
(set jm_processMotionInput (fn jm_processMotionInput [this _motionGestureEvent]
        (JR/invokeFrom CommandFormInputProcessor/jproto this :jm_processMotionInput _motionGestureEvent)))

(set jproto (table/setproto @{:java-type "PopupCommandFormInputProcessor" :java-interfaces [] :jm_processInput jm_processInput :jm_processInput_1 jm_processInput :jm_processMotionInput jm_processMotionInput :types_jm_processMotionInput_1 ["Any" "MotionGestureEvent" ]  :jm_processMotionInput_1 jm_processMotionInput} CommandFormInputProcessor/jproto))


