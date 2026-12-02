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
# package org.allbinary.graphics.pipeline

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- NoDecimalTrigTable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/NoDecimalTrigTable" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class BasicGraphicsPipeline
(var jproto nil)
(var jnew_1 nil)
(var jm_setInitMatrix nil)
(var jm_createMatrix nil)
(var jm_translate nil)
(var jm_rotateToAngle nil)
(var jm_rotate nil)
(var jm_mirror nil)
(var jm_getMatrix nil)

    
(set jnew_1 (fn jnew_1 [_points]
    (var this (JR/constructorTable @{:jclass "BasicGraphicsPipeline" :jname "org.allbinary.graphics.pipeline.BasicGraphicsPipeline" :f_pointBasicArrayList nil :f_noDecimalTrigTable nil} jproto))
    
    (put this :f_noDecimalTrigTable (NoDecimalTrigTable/jm_getInstance))
        (set (this :f_pointBasicArrayList) _points)
    this))
    
(set jm_setInitMatrix (fn jm_setInitMatrix [this _points]
        (set (this :f_pointBasicArrayList) _points)))
    
(set jm_createMatrix (fn jm_createMatrix [this]
    nil))
    
(set jm_translate (fn jm_translate [this _x _y]
        (var _newBasicArrayList (BasicArrayListD/jnew_0))
        (var _size (JR/invoke (this :f_pointBasicArrayList) :jm_size))
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _secondPoint nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _secondPoint (((this :f_pointBasicArrayList) :f_objectArray) _index))
            (if (not= (JR/invoke _secondPoint :jm_getX) 1000)
                (do
                (JR/invoke _newBasicArrayList :jm_add (JR/invoke _pointFactory :jm_createXY (JR/i32 (+ (JR/invoke _secondPoint :jm_getX) _x)) (JR/i32 (+ (JR/invoke _secondPoint :jm_getY) _y)))))
                (do
                (JR/invoke _newBasicArrayList :jm_add _secondPoint))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_pointBasicArrayList) _newBasicArrayList)))
    
(set jm_rotateToAngle (fn jm_rotateToAngle [this _angle]
        (JR/invoke this :jm_rotate (JR/invoke _angle :jm_getValue))))
    
(set jm_rotate (fn jm_rotate [this _angle]
        (var _newBasicArrayList (BasicArrayListD/jnew_0))
        (var _secondPoint nil)
        (var _y 0)
        (var _secondX 0)
        (var _secondY 0)
        (var _point nil)
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _size (JR/invoke (this :f_pointBasicArrayList) :jm_size))
        (var _sin 0)
        (var _cos 0)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _secondPoint (((this :f_pointBasicArrayList) :f_objectArray) _index))
            (if (not= (JR/invoke _secondPoint :jm_getX) 1000)
                (do
                (set _sin (JR/invoke (this :f_noDecimalTrigTable) :jm_sin _angle))
                (set _cos (JR/invoke (this :f_noDecimalTrigTable) :jm_cos _angle))
                (set _y (* (JR/invoke _secondPoint :jm_getY) _sin))
                (set _secondX (- (* (JR/invoke _secondPoint :jm_getX) _cos) _y))
                (set _secondY (+ (* (JR/invoke _secondPoint :jm_getX) _sin) (* (JR/invoke _secondPoint :jm_getY) _cos)))
                (set _point (JR/invoke _pointFactory :jm_createXY (JR/idiv (JR/i32 _secondX) 10000) (JR/idiv (JR/i32 _secondY) 10000)))
                (JR/invoke _newBasicArrayList :jm_add _point))
                (do
                (JR/invoke _newBasicArrayList :jm_add _secondPoint))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_pointBasicArrayList) _newBasicArrayList)))
    
(set jm_mirror (fn jm_mirror [this _width]
        (var _pointFactory (PointFactory/jm_getInstance))
        (var _halfWidth (brshift _width 1))
        (var _newBasicArrayList (BasicArrayListD/jnew_0))
        (var _secondPoint nil)
        (var _newX 0)
        (var _point nil)
        (var _size (JR/invoke (this :f_pointBasicArrayList) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _secondPoint (((this :f_pointBasicArrayList) :f_objectArray) _index))
            (if (not= (JR/invoke _secondPoint :jm_getX) 1000)
                (do
                (set _newX 0)
                (if (> (JR/invoke _secondPoint :jm_getX) _halfWidth)
                    (do
                    (set _newX (JR/i32 (- _halfWidth (JR/i32 (- (JR/invoke _secondPoint :jm_getX) _halfWidth))))))
                    (do
                    (set _newX (JR/i32 (+ _halfWidth (JR/i32 (- _halfWidth (JR/invoke _secondPoint :jm_getX))))))))
                (set _point (JR/invoke _pointFactory :jm_createXY _newX (JR/invoke _secondPoint :jm_getY)))
                (JR/invoke _newBasicArrayList :jm_add _point))
                (do
                (JR/invoke _newBasicArrayList :jm_add _secondPoint))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_pointBasicArrayList) _newBasicArrayList)))
    
(set jm_getMatrix (fn jm_getMatrix [this]
        (this :f_pointBasicArrayList)))

(set jproto @{:java-type "BasicGraphicsPipeline" :java-interfaces [] :jm_setInitMatrix jm_setInitMatrix :types_jm_setInitMatrix_1 ["Any" "BasicArrayList" ]  :jm_setInitMatrix_1 jm_setInitMatrix :jm_createMatrix jm_createMatrix :jm_createMatrix_0 jm_createMatrix :jm_translate jm_translate :jm_translate_2 jm_translate :jm_rotateToAngle jm_rotateToAngle :types_jm_rotateToAngle_1 ["Any" "Angle" ]  :jm_rotateToAngle_1 jm_rotateToAngle :jm_rotate jm_rotate :jm_rotate_1 jm_rotate :jm_mirror jm_mirror :jm_mirror_1 jm_mirror :jm_getMatrix jm_getMatrix :jm_getMatrix_0 jm_getMatrix})


