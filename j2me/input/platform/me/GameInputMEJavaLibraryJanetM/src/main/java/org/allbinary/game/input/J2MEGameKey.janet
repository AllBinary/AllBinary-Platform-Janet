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
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ./Input :as Input)
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "./InputFactory" "jm_getInstance" args))

# Java class J2MEGameKey
(var jproto nil)
(var jnew_2 nil)
(var jm_toString nil)
(var jm_getString nil)

    
(set jnew_2 (fn jnew_2 [_key _keyName]
    (var this (JR/constructorTable @{:jclass "J2MEGameKey" :jname "org.allbinary.game.input.J2MEGameKey"} jproto))
        (JR/initReceiver this Input/jproto Input/jnew_2 _key _keyName)
        (var _id (JR/invoke this :jm_getId))
        (if (>= _id 0)
            (do
            (var _inputFactory (InputFactory/jm_getInstance))
            (JR/invoke _inputFactory :jm_add _id this)))
    this))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "J2MEGameKey: ") :jm_append (JR/invokeFrom Input/jproto this :jm_toString)) :jm_toString)))
    
(set jm_getString (fn jm_getString [_keyCode]
        (var _input (JR/invoke (InputFactory/jm_getInstance) :jm_getInstanceById _keyCode))
        (if (not (nil? _input))
            (do
            (break (JR/invoke _input :jm_getName)))
            (do
            (break ((StringUtil/jm_getInstance) :f_EMPTY_STRING))))))

(set jproto (table/setproto @{:java-type "J2MEGameKey" :java-interfaces [] :jm_toString jm_toString :jm_toString_0 jm_toString} Input/jproto))


