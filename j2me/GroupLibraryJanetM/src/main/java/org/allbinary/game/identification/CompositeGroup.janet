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
# package org.allbinary.game.identification

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- GroupCommonFactory/jm_getInstance [& args] (JR/call jfile "./GroupCommonFactory" "jm_getInstance" args))

# Java class CompositeGroup
(var jproto nil)
(var jnew_1 nil)
(var jm_clear nil)
(var jm_add nil)
(var jm_isInGroup nil)
(var jm_getGroup nil)

    
(set jnew_1 (fn jnew_1 [_groupInterface]
    (var this (JR/constructorTable @{:jclass "CompositeGroup" :jname "org.allbinary.game.identification.CompositeGroup" :f_logUtil nil :f_groupInterface nil :f_list nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    (put this :f_list (BasicArrayListD/jnew_0))
        (set (this :f_groupInterface) _groupInterface)
    this))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_list) :jm_clear)))
    
(set jm_add (fn jm_add [this _groupInterface]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _groupCommonFactory (GroupCommonFactory/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (_groupCommonFactory :f_ADDING_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke _groupInterface :jm_toString))
        (JR/invoke _stringBuffer :jm_append (_groupCommonFactory :f_TO_LABEL))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (this :f_groupInterface)))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this (_commonStrings :f_ADD))
        (JR/invoke (this :f_list) :jm_add _groupInterface)))
    
(set jm_isInGroup (fn jm_isInGroup [this _groupInterface]
        (if (JR/invoke (this :f_list) :jm_contains _groupInterface)
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_getGroup (fn jm_getGroup [this]
        (this :f_groupInterface)))

(set jproto @{:java-type "CompositeGroup" :java-interfaces [] :jm_clear jm_clear :jm_clear_0 jm_clear :jm_add jm_add :types_jm_add_1 ["Any" "Group" ]  :jm_add_1 jm_add :jm_isInGroup jm_isInGroup :types_jm_isInGroup_1 ["Any" "Group" ]  :jm_isInGroup_1 jm_isInGroup :jm_getGroup jm_getGroup :jm_getGroup_0 jm_getGroup})


