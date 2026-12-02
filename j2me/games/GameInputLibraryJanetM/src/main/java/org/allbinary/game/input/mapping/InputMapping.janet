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
# package org.allbinary.game.input.mapping

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- InputToGameKeyMapping/jm_getNullInstance [& args] (JR/call jfile "./InputToGameKeyMapping" "jm_getNullInstance" args))

# Java class InputMapping
(var jproto nil)
(var jnew_0 nil)
(var jm_getTotalMapped nil)
(var jm_isDefaultNew nil)
(var jm_getDefault nil)
(var jm_removeAll nil)
(var jm_remove nil)
(var jm_addMapping nil)
(var jm_add nil)
(var jm_isMapped nil)
(var jm_getMappedInput nil)
(var jm_getHashtable nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "InputMapping" :jname "org.allbinary.game.input.mapping.InputMapping" :f_logUtil nil :f_commonStrings nil :f_hashtable nil :f_mappedList nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_hashtable (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
    (put this :f_mappedList (BasicArrayListD/jnew_0))
    this))
    
(set jm_getTotalMapped (fn jm_getTotalMapped [this]
        (JR/invoke (this :f_hashtable) :jm_size)))
    
(set jm_isDefaultNew (fn jm_isDefaultNew [this]
        false))
    
(set jm_getDefault (fn jm_getDefault [this]
        (InputToGameKeyMapping/jm_getNullInstance)))
    
(set jm_removeAll (fn jm_removeAll [this]
        (JR/invoke (this :f_hashtable) :jm_clear)
        (JR/invoke (this :f_mappedList) :jm_clear)))
    
(set jm_remove (fn jm_remove [this _input _mappedToInput]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _stringUtil (StringUtil/jm_getInstance))
        (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_START_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString _input))
        (JR/invoke _stringBuffer :jm_append " == ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString _mappedToInput))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this "InputMapping::remove")
        (var _list (JR/invoke this :jm_getMappedInput _input))
        (if (JR/invoke _list :jm_contains _mappedToInput)
            (do
            (JR/invoke _list :jm_remove _mappedToInput)
            (JR/invoke (this :f_mappedList) :jm_remove _mappedToInput)
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (JR/invoke _stringBuffer :jm_append "Removed: ")
            (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString _input))
            (JR/invoke _stringBuffer :jm_append " == ")
            (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString _mappedToInput))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this "InputMapping::remove"))
            (do
            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
            (JR/invoke _stringBuffer :jm_append "Not Deleted: ")
            (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString _input))
            (JR/invoke _stringBuffer :jm_append " == ")
            (JR/invoke _stringBuffer :jm_append (JR/invoke _stringUtil :jm_toString _mappedToInput))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this "InputMapping::remove")))))
    
(set jm_addMapping (fn jm_addMapping [this _inputToGameKeyMapping]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_add (fn jm_add [this _input _mappedToInput]
        (var _list (JR/invoke this :jm_getMappedInput _input))
        (if (not (JR/invoke _list :jm_contains _mappedToInput))
            (do
            (JR/invoke _list :jm_add _mappedToInput)
            (JR/invoke (this :f_mappedList) :jm_add _mappedToInput)))))
    
(set jm_isMapped (fn jm_isMapped [this _input]
        (JR/invoke (this :f_mappedList) :jm_contains _input)))
    
(set jm_getMappedInput (fn jm_getMappedInput [this _id]
        (var _mappingInputCanBeNullList (JR/invoke (this :f_hashtable) :jm_get _id))
        (if (nil? _mappingInputCanBeNullList)
            (do
            (var _list (BasicArrayListD/jnew_0))
            (JR/invoke (this :f_hashtable) :jm_put _id _list)
            (break _list)))
        (break _mappingInputCanBeNullList)))
    
(set jm_getHashtable (fn jm_getHashtable [this]
        (this :f_hashtable)))

(set jproto @{:java-type "InputMapping" :java-interfaces [] :jm_getTotalMapped jm_getTotalMapped :jm_getTotalMapped_0 jm_getTotalMapped :jm_isDefaultNew jm_isDefaultNew :jm_isDefaultNew_0 jm_isDefaultNew :jm_getDefault jm_getDefault :jm_getDefault_0 jm_getDefault :jm_removeAll jm_removeAll :jm_removeAll_0 jm_removeAll :jm_remove jm_remove :types_jm_remove_2 ["Any" "Input" "Input" ]  :jm_remove_2 jm_remove :jm_addMapping jm_addMapping :types_jm_addMapping_1 ["Any" "InputToGameKeyMapping" ]  :jm_addMapping_1 jm_addMapping :jm_add jm_add :types_jm_add_2 ["Any" "Input" "Input" ]  :jm_add_2 jm_add :jm_isMapped jm_isMapped :types_jm_isMapped_1 ["Any" "Input" ]  :jm_isMapped_1 jm_isMapped :jm_getMappedInput jm_getMappedInput :types_jm_getMappedInput_1 ["Any" "Input" ]  :jm_getMappedInput_1 jm_getMappedInput :jm_getHashtable jm_getHashtable :jm_getHashtable_0 jm_getHashtable})


