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
# package org.allbinary.graphics

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))

# Java class GPoint
(var jproto nil)
(var jcell_POINT_LABEL :jnone)
(var jstatic_POINT_LABEL nil)
(var jsetstatic_POINT_LABEL nil)
(var jnew_3 nil)
(var jm_getInstance nil)
(var jm_getX nil)
(var jm_getY nil)
(var jm_getZ nil)
(var jm_getRawX nil)
(var jm_getRawY nil)
(var jm_getRawZ nil)
(var jm_toString nil)
(var jm_toStringStatic nil)

(set jstatic_POINT_LABEL (fn jstatic_POINT_LABEL []
  (when (= jcell_POINT_LABEL :jnone) (set jcell_POINT_LABEL "Point: "))
  jcell_POINT_LABEL))
(set jsetstatic_POINT_LABEL (fn jsetstatic_POINT_LABEL [value] (set jcell_POINT_LABEL value)))

    
(set jm_getInstance (fn jm_getInstance [_point]
        (jnew_3 (JR/invoke _point :jm_getX) (JR/invoke _point :jm_getY) (JR/invoke _point :jm_getZ))))
    
(set jnew_3 (fn jnew_3 [_x _y _z]
    (var this (JR/constructorTable @{:jclass "GPoint" :jname "org.allbinary.graphics.GPoint" :f_x 0 :f_y 0 :f_z 0} jproto))
    
    
    
        (set (this :f_x) _x)
        (set (this :f_y) _y)
        (set (this :f_z) _z)
    this))
    
(set jm_getX (fn jm_getX [this]
        (this :f_x)))
    
(set jm_getY (fn jm_getY [this]
        (this :f_y)))
    
(set jm_getZ (fn jm_getZ [this]
        (this :f_z)))
    
(set jm_getRawX (fn jm_getRawX [this]
        (this :f_x)))
    
(set jm_getRawY (fn jm_getRawY [this]
        (this :f_y)))
    
(set jm_getRawZ (fn jm_getRawZ [this]
        (this :f_z)))
    
(set jm_toString (fn jm_toString [this]
        (jm_toStringStatic (JR/invoke this :jm_getX) (JR/invoke this :jm_getY) (JR/invoke this :jm_getZ))))
    
(set jm_toStringStatic (fn jm_toStringStatic [_x _y _z]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _positionStrings (PositionStrings/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append (jstatic_POINT_LABEL))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_X_LABEL))
        (JR/invoke _stringBuffer :jm_appendint _x)
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_Y_LABEL))
        (JR/invoke _stringBuffer :jm_appendint _y)
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_Z_LABEL))
        (JR/invoke _stringBuffer :jm_appendint _z)
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "GPoint" :java-interfaces [] :jm_getX jm_getX :jm_getX_0 jm_getX :jm_getY jm_getY :jm_getY_0 jm_getY :jm_getZ jm_getZ :jm_getZ_0 jm_getZ :jm_getRawX jm_getRawX :jm_getRawX_0 jm_getRawX :jm_getRawY jm_getRawY :jm_getRawY_0 jm_getRawY :jm_getRawZ jm_getRawZ :jm_getRawZ_0 jm_getRawZ :jm_toString jm_toString :jm_toString_0 jm_toString})


