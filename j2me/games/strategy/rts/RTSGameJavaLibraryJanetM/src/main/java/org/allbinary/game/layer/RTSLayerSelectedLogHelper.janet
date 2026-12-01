# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))
(import ./RTSLayerLogHelper :as RTSLayerLogHelper)

# Java class RTSLayerSelectedLogHelper
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_setClosestGeographicMapCellHistory nil)
(var jm_trackTo nil)
(var jm_turnTo nil)
(var jm_doneMoving nil)
(var jm_closeEnough nil)
(var jm_movingLeft nil)
(var jm_movingRight nil)
(var jm_movingUp nil)
(var jm_movingDown nil)
(var jm_currentMoveEnded nil)
(var jm_evade nil)
(var jm_rotateLeft nil)
(var jm_rotateRight nil)
(var jm_handle nil)
(var jm_noRotation nil)
(var jm_notOnPath nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSLayerSelectedLogHelper" :f_logUtil nil :f_commonSeps nil :f_positionStrings nil :f_TRACKTO_TURNTO nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    (put this :f_positionStrings (PositionStrings/jm_getInstance))
    (put this :f_TRACKTO_TURNTO "trackTo:turnTo")
    (JR/superInit this (RTSLayerLogHelper/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instanceC)))))
    
(set jm_setClosestGeographicMapCellHistory (fn jm_setClosestGeographicMapCellHistory [this _associatedAdvancedRTSGameLayer _pathsList]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer ((CommonLabels/jm_getInstance) :f_START))
        (:jm_appendint _stringBuffer (:jm_size _pathsList))
        (:jm_append _stringBuffer " -> ")
        (:jm_append _stringBuffer (:jm_toString_1 (StringUtil/jm_getInstance) _pathsList))
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: setClosestGeographicMapCellHistory")))
    
(set jm_trackTo (fn jm_trackTo [this _associatedAdvancedRTSGameLayer _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer (:jm_toString_1 (StringUtil/jm_getInstance) _nextUnvisitedPathGeographicMapCellPosition))
        (:jm_append _stringBuffer ((this :f_positionStrings) :f_DX_LABEL))
        (:jm_appendint _stringBuffer _dx)
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer ((this :f_positionStrings) :f_DY_LABEL))
        (:jm_appendint _stringBuffer _dy)
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer _reason)
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this "selected: trackTo")))
    
(set jm_turnTo (fn jm_turnTo [this _associatedAdvancedRTSGameLayer _dx _dy _angleInfo _angle _movementAngle _evading _targetAngle]
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (:jm_getName _associatedAdvancedRTSGameLayer))
        (:jm_append _stringBuffer " steering - ")
        (:jm_append _stringBuffer ((this :f_positionStrings) :f_DX_LABEL))
        (:jm_appendint _stringBuffer _dx)
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_SPACE))
        (:jm_append _stringBuffer ((this :f_positionStrings) :f_DY_LABEL))
        (:jm_appendint _stringBuffer _dy)
        (:jm_append _stringBuffer " angle: ")
        (:jm_appendint _stringBuffer _angle)
        (:jm_append _stringBuffer " movementAngle: ")
        (:jm_append _stringBuffer (_movementAngle :f_name))
        (:jm_append _stringBuffer ((this :f_commonSeps) :f_FORWARD_SLASH))
        (:jm_appendshort _stringBuffer (JR/i16 (:jm_getValue _movementAngle)))
        (if (not (nil? _angleInfo))
            (do
            (var _angleIncrement (JR/className (:jm_getAngleIncrementInfo _angleInfo)))
            (:jm_append _stringBuffer " angleIncrement: ")
            (:jm_appendshort _stringBuffer _angleIncrement)))
        (:jm_append _stringBuffer " Evading: ")
        (:jm_appendboolean _stringBuffer _evading)
        (:jm_putF (this :f_logUtil) (:jm_toString _stringBuffer) this (this :f_TRACKTO_TURNTO))))
    
(set jm_doneMoving (fn jm_doneMoving [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - done moving 0,0")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_closeEnough (fn jm_closeEnough [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - close enough")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_movingLeft (fn jm_movingLeft [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - allow movingLeft")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_movingRight (fn jm_movingRight [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - allow movingRight")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_movingUp (fn jm_movingUp [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - allow movingUp")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_movingDown (fn jm_movingDown [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - allow movingDown")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_currentMoveEnded (fn jm_currentMoveEnded [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - correct angle, but movement not needed for current deltas so reseting movement angle")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_evade (fn jm_evade [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - evade")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_rotateLeft (fn jm_rotateLeft [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - rotating left")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_rotateRight (fn jm_rotateRight [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - rotating right")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_handle (fn jm_handle [this _associatedAdvancedRTSGameLayer _movementAngle]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendshort (:jm_append (:jm_append (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - movementAngle: ") (_movementAngle :f_name)) ((this :f_commonSeps) :f_FORWARD_SLASH)) (JR/i16 (:jm_getValue _movementAngle)))) this (this :f_TRACKTO_TURNTO))))
    
(set jm_noRotation (fn jm_noRotation [this _associatedAdvancedRTSGameLayer]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) " steering - Do not rotate")) this (this :f_TRACKTO_TURNTO))))
    
(set jm_notOnPath (fn jm_notOnPath [this _associatedAdvancedRTSGameLayer _geographicMapCellHistory _currentGeographicMapCellPosition _pathList]
        (var _stringUtil (StringUtil/jm_getInstance))
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (:jm_append (:jm_append (:jm_appendint (:jm_append (:jm_append (StringMaker/jnew_0) (:jm_getName _associatedAdvancedRTSGameLayer)) ((CommonSeps/jm_getInstance) :f_SPACE)) (:jm_getTotalVisited _geographicMapCellHistory)) ((CommonSeps/jm_getInstance) :f_SPACE)) (:jm_toString_1 _stringUtil _currentGeographicMapCellPosition)) " - trying to move but not on path: ") (:jm_toString_1 _stringUtil _pathList))) this "turnTo")))

(set jproto (table/setproto @{:jm_setClosestGeographicMapCellHistory jm_setClosestGeographicMapCellHistory :jm_trackTo jm_trackTo :jm_turnTo jm_turnTo :jm_doneMoving jm_doneMoving :jm_closeEnough jm_closeEnough :jm_movingLeft jm_movingLeft :jm_movingRight jm_movingRight :jm_movingUp jm_movingUp :jm_movingDown jm_movingDown :jm_currentMoveEnded jm_currentMoveEnded :jm_evade jm_evade :jm_rotateLeft jm_rotateLeft :jm_rotateRight jm_rotateRight :jm_handle jm_handle :jm_noRotation jm_noRotation :jm_notOnPath jm_notOnPath} RTSLayerLogHelper/jproto))


