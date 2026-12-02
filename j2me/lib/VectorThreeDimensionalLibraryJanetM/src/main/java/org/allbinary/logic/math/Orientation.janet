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
# package org.allbinary.logic.math

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BasicDecimal/jnew_1 [& args] (JR/call jfile "./BasicDecimal" "jnew_1" args))

# Java class Orientation
(var jproto nil)
(var jcell_NONE :jnone)
(var jstatic_NONE nil)
(var jsetstatic_NONE nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_3 nil)
(var jm_getInstance nil)
(var jm_toString nil)

(set jstatic_NONE (fn jstatic_NONE []
  (when (= jcell_NONE :jnone) (set jcell_NONE (jnew_3 0 0 0)))
  jcell_NONE))
(set jsetstatic_NONE (fn jsetstatic_NONE [value] (set jcell_NONE value)))

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_3 0 0 0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance [_yaw _pitch _roll]
        (JR/invoke ((jstatic_SINGLETON) :f_yaw) :jm_setint _yaw)
        (JR/invoke ((jstatic_SINGLETON) :f_pitch) :jm_setint _pitch)
        (JR/invoke ((jstatic_SINGLETON) :f_roll) :jm_setint _roll)
        (jstatic_SINGLETON)))
    
(set jnew_3 (fn jnew_3 [_yaw _pitch _roll]
    (var this (JR/constructorTable @{:jclass "Orientation" :jname "org.allbinary.logic.math.Orientation" :f_yaw nil :f_pitch nil :f_roll nil} jproto))
    (put this :f_yaw (BasicDecimal/jnew_1 0))
    (put this :f_pitch (BasicDecimal/jnew_1 0))
    (put this :f_roll (BasicDecimal/jnew_1 0))
        (JR/invoke (this :f_yaw) :jm_setint _yaw)
        (JR/invoke (this :f_pitch) :jm_setint _pitch)
        (JR/invoke (this :f_roll) :jm_setint _roll)
    this))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Y: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_yaw) :jm_toString))
        (JR/invoke _stringBuffer :jm_append " P: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_pitch) :jm_toString))
        (JR/invoke _stringBuffer :jm_append " R: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_roll) :jm_toString))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "Orientation" :java-interfaces [] :jm_toString jm_toString :jm_toString_0 jm_toString})


