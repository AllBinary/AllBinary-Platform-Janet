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
(defn- AngleFactory/jm_getInstance [& args] (JR/call jfile "./AngleFactory" "jm_getInstance" args))

# Java class FrameUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getFrameForAngle nil)
(var jm_getFrameAngle nil)
(var jm_adjustAngleToFrameAngle nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "FrameUtil" :jname "org.allbinary.math.FrameUtil"} jproto))
    this))
    
(set jm_getFrameForAngle (fn jm_getFrameForAngle [this _angle _angleIncrement]
        (JR/idiv (JR/invoke this :jm_adjustAngleToFrameAngle _angle) _angleIncrement)))
    
(set jm_getFrameAngle (fn jm_getFrameAngle [this _frame _angleIncrement]
        (var _frameAngle (JR/i32 (- (JR/i32 (* _angleIncrement _frame)) 90)))
        (JR/invoke this :jm_adjustAngleToFrameAngle _frameAngle)))
    
(set jm_adjustAngleToFrameAngle (fn jm_adjustAngleToFrameAngle [this _currentAngle]
    (var _currentAngle _currentAngle)
        (var _angleFactory (AngleFactory/jm_getInstance))
        (if (> _currentAngle 359)
            (do
            (set _currentAngle (JR/i32 (- _currentAngle (_angleFactory :f_TOTAL_ANGLE))))
            (do
                (while (> _currentAngle 359)
                    (do
                (set _currentAngle (JR/i32 (- _currentAngle (_angleFactory :f_TOTAL_ANGLE)))))))))
        (if (< _currentAngle 0)
            (do
            (set _currentAngle (JR/i32 (+ _currentAngle (_angleFactory :f_TOTAL_ANGLE))))
            (do
                (while (< _currentAngle 0)
                    (do
                (set _currentAngle (JR/i32 (+ _currentAngle (_angleFactory :f_TOTAL_ANGLE)))))))))
        _currentAngle))

(set jproto @{:java-type "FrameUtil" :java-interfaces [] :jm_getFrameForAngle jm_getFrameForAngle :jm_getFrameForAngle_2 jm_getFrameForAngle :jm_getFrameAngle jm_getFrameAngle :jm_getFrameAngle_2 jm_getFrameAngle :jm_adjustAngleToFrameAngle jm_adjustAngleToFrameAngle :jm_adjustAngleToFrameAngle_1 jm_adjustAngleToFrameAngle})


