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
# package org.allbinary.input.motion.gesture

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/input/Input :as Input)
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))

# Java class MotionGestureInput
(var jproto nil)
(var jnew_2 nil)

    
(set jnew_2 (fn jnew_2 [_id _name]
    (var this (JR/constructorTable @{:jclass "MotionGestureInput" :jname "org.allbinary.input.motion.gesture.MotionGestureInput"} jproto))
        (JR/initReceiver this Input/jproto Input/jnew_2 _id _name)
        (var _inputFactory (InputFactory/jm_getInstance))
        (JR/invoke _inputFactory :jm_add (JR/invoke this :jm_getId) this)
    this))

(set jproto (table/setproto @{:java-type "MotionGestureInput" :java-interfaces [] } Input/jproto))


