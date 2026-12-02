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
# package org.allbinary.math

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MathUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/math/MathUtil" "jm_getInstance" args))

# Java class LayerDistanceUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getDistance nil)
(var jm_getDistance3D nil)
(var jm_getDistanceAt nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LayerDistanceUtil" :jname "org.allbinary.math.LayerDistanceUtil" :f_mathUtil nil} jproto))
    (put this :f_mathUtil (MathUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getDistance (fn jm_getDistance [this _layerInterface _layerInterface2]
        (var _dx (JR/i32 (- (JR/i32 (+ (JR/invoke _layerInterface :jm_getXP) (JR/invoke _layerInterface :jm_getHalfWidth))) (JR/i32 (+ (JR/invoke _layerInterface2 :jm_getXP) (JR/invoke _layerInterface2 :jm_getHalfWidth))))))
        (var _dy (JR/i32 (- (JR/i32 (+ (JR/invoke _layerInterface :jm_getYP) (JR/invoke _layerInterface :jm_getHalfHeight))) (JR/i32 (+ (JR/invoke _layerInterface2 :jm_getYP) (JR/invoke _layerInterface2 :jm_getHalfHeight))))))
        (JR/invoke (this :f_mathUtil) :jm_sqrt (JR/i32 (+ (JR/i32 (* _dx _dx)) (JR/i32 (* _dy _dy)))))))
    
(set jm_getDistance3D (fn jm_getDistance3D [this _layerInterface _layerInterface2]
        (var _dx (JR/i32 (- (JR/i32 (+ (JR/invoke _layerInterface :jm_getXP) (JR/invoke _layerInterface :jm_getHalfWidth))) (JR/i32 (+ (JR/invoke _layerInterface2 :jm_getXP) (JR/invoke _layerInterface2 :jm_getHalfWidth))))))
        (var _dy (JR/i32 (- (JR/i32 (+ (JR/invoke _layerInterface :jm_getYP) (JR/invoke _layerInterface :jm_getHalfHeight))) (JR/i32 (+ (JR/invoke _layerInterface2 :jm_getYP) (JR/invoke _layerInterface2 :jm_getHalfHeight))))))
        (var _dz (JR/i32 (- (JR/i32 (+ (JR/invoke _layerInterface :jm_getZP) (JR/invoke _layerInterface :jm_getHalfDepth))) (JR/i32 (+ (JR/invoke _layerInterface2 :jm_getZP) (JR/invoke _layerInterface2 :jm_getHalfDepth))))))
        (JR/invoke (this :f_mathUtil) :jm_sqrt (JR/i32 (+ (JR/i32 (+ (JR/i32 (* _dx _dx)) (JR/i32 (* _dy _dy)))) (JR/i32 (* _dz _dz)))))))
    
(set jm_getDistanceAt (fn jm_getDistanceAt [this _layerInterface _point]
        (var _dx (JR/i32 (- (JR/invoke _layerInterface :jm_getXP) (JR/invoke _point :jm_getX))))
        (var _dy (JR/i32 (- (JR/invoke _layerInterface :jm_getYP) (JR/invoke _point :jm_getY))))
        (JR/invoke (this :f_mathUtil) :jm_sqrt (JR/i32 (+ (JR/i32 (* _dx _dx)) (JR/i32 (* _dy _dy)))))))

(set jproto @{:java-type "LayerDistanceUtil" :java-interfaces [] :jm_getDistance jm_getDistance :types_jm_getDistance_2 ["Any" "AllBinaryLayer" "AllBinaryLayer" ]  :jm_getDistance_2 jm_getDistance :jm_getDistance3D jm_getDistance3D :types_jm_getDistance3D_2 ["Any" "AllBinaryLayer" "AllBinaryLayer" ]  :jm_getDistance3D_2 jm_getDistance3D :jm_getDistanceAt jm_getDistanceAt :types_jm_getDistanceAt_2 ["Any" "AllBinaryLayer" "GPoint" ]  :jm_getDistanceAt_2 jm_getDistanceAt})


