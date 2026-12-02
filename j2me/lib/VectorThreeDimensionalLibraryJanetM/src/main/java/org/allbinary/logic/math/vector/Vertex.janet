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
# package org.allbinary.logic.math.vector

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicDecimal/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/BasicDecimal" "jnew_1" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))

# Java class Vertex
(var jproto nil)
(var jnew_0 nil)
(var jm_toString nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "Vertex" :jname "org.allbinary.logic.math.vector.Vertex" :f_x nil :f_y nil :f_z nil} jproto))
    (put this :f_x (BasicDecimal/jnew_1 0))
    (put this :f_y (BasicDecimal/jnew_1 0))
    (put this :f_z (BasicDecimal/jnew_1 0))
    this))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _positionStrings (PositionStrings/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_X_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_x) :jm_toString))
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_Y_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_y) :jm_toString))
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append (_positionStrings :f_Z_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_z) :jm_toString))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "Vertex" :java-interfaces [] :jm_toString jm_toString :jm_toString_0 jm_toString})


