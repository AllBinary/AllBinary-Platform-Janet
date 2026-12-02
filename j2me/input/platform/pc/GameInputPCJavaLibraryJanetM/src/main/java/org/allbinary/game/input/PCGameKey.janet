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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ./Input :as Input)
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "./InputFactory" "jm_getInstance" args))

# Java class PCGameKey
(var jproto nil)
(var jnew_2 nil)
(var jm_toString nil)
(var jm_getString nil)

    
(set jnew_2 (fn jnew_2 [_keyCode _name]
    (var this (JR/constructorTable @{:jclass "PCGameKey" :jname "org.allbinary.game.input.PCGameKey"} jproto))
        (JR/initReceiver this Input/jproto Input/jnew_2 _keyCode _name)
        (var _id (JR/invoke this :jm_getId))
        (if (>= _id 0)
            (do
            (JR/invoke (InputFactory/jm_getInstance) :jm_add _id this)))
    this))
    
(set jm_toString (fn jm_toString [this]
        (string "PCGameKey: " (JR/invokeFrom Input/jproto this :jm_toString))))
    
(set jm_getString (fn jm_getString [_keyCode]
        (var _input (JR/invoke (InputFactory/jm_getInstance) :jm_getInstanceById _keyCode))
        (if (not (nil? _input))
            (do
            (break (JR/invoke _input :jm_getName)))
            (do
            (break ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))))

(set jproto (table/setproto @{:java-type "PCGameKey" :java-interfaces [] :jm_toString jm_toString :jm_toString_0 jm_toString} Input/jproto))


