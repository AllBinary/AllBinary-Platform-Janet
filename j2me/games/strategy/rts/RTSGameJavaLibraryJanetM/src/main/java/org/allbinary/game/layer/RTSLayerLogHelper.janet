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

# Java class RTSLayerLogHelper
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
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

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSLayerLogHelper"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_setClosestGeographicMapCellHistory (fn jm_setClosestGeographicMapCellHistory [this _associatedAdvancedRTSGameLayer _pathsList]
    nil))
    
(set jm_trackTo (fn jm_trackTo [this _associatedAdvancedRTSGameLayer _nextUnvisitedPathGeographicMapCellPosition _dx _dy _reason]
    nil))
    
(set jm_turnTo (fn jm_turnTo [this _associatedAdvancedRTSGameLayer _dx _dy _angleInfo _angle _movementAngle _evading _targetAngle]
    nil))
    
(set jm_doneMoving (fn jm_doneMoving [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_closeEnough (fn jm_closeEnough [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_movingLeft (fn jm_movingLeft [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_movingRight (fn jm_movingRight [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_movingUp (fn jm_movingUp [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_movingDown (fn jm_movingDown [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_currentMoveEnded (fn jm_currentMoveEnded [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_evade (fn jm_evade [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_rotateLeft (fn jm_rotateLeft [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_rotateRight (fn jm_rotateRight [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_handle (fn jm_handle [this _associatedAdvancedRTSGameLayer _movementAngle]
    nil))
    
(set jm_noRotation (fn jm_noRotation [this _associatedAdvancedRTSGameLayer]
    nil))
    
(set jm_notOnPath (fn jm_notOnPath [this _associatedAdvancedRTSGameLayer _geographicMapCellHistory _currentGeographicMapCellPosition _pathList]
    nil))

(set jproto @{:jm_setClosestGeographicMapCellHistory jm_setClosestGeographicMapCellHistory :jm_trackTo jm_trackTo :jm_turnTo jm_turnTo :jm_doneMoving jm_doneMoving :jm_closeEnough jm_closeEnough :jm_movingLeft jm_movingLeft :jm_movingRight jm_movingRight :jm_movingUp jm_movingUp :jm_movingDown jm_movingDown :jm_currentMoveEnded jm_currentMoveEnded :jm_evade jm_evade :jm_rotateLeft jm_rotateLeft :jm_rotateRight jm_rotateRight :jm_handle jm_handle :jm_noRotation jm_noRotation :jm_notOnPath jm_notOnPath})


