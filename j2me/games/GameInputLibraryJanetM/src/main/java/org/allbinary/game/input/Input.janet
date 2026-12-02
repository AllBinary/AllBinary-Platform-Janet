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

# Java class Input
(var jproto nil)
(var jnew_2 nil)
(var jm_getId nil)
(var jm_setId nil)
(var jm_getName nil)
(var jm_setName nil)
(var jm_toString nil)

    
(set jnew_2 (fn jnew_2 [_id _name]
    (var this (JR/constructorTable @{:jclass "Input" :jname "org.allbinary.game.input.Input" :f_id 0 :f_name nil} jproto))
    
    (put this :f_name ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
        (JR/invoke this :jm_setId _id)
        (JR/invoke this :jm_setName _name)
    this))
    
(set jm_getId (fn jm_getId [this]
        (this :f_id)))
    
(set jm_setId (fn jm_setId [this _key]
        (set (this :f_id) _key)))
    
(set jm_getName (fn jm_getName [this]
        (this :f_name)))
    
(set jm_setName (fn jm_setName [this _keyName]
        (set (this :f_name) _keyName)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Name: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke this :jm_getName))
        (JR/invoke _stringBuffer :jm_append " Id: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getId))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "Input" :java-interfaces [] :jm_getId jm_getId :jm_getId_0 jm_getId :jm_setId jm_setId :jm_setId_1 jm_setId :jm_getName jm_getName :jm_getName_0 jm_getName :jm_setName jm_setName :types_jm_setName_1 ["Any" "String" ]  :jm_setName_1 jm_setName :jm_toString jm_toString :jm_toString_0 jm_toString})


