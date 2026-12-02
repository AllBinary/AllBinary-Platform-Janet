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
# package org.allbinary.data

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringValidationUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringValidationUtil" "jm_getInstance" args))
(defn- Tokenizer/jnew_1 [& args] (JR/call jfile "../../../org/allbinary/logic/string/tokens/Tokenizer" "jnew_1" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../java/lang/Character :as Character)

# Java class CamelCaseUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getAsCamelCase nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CamelCaseUtil" :jname "org.allbinary.data.CamelCaseUtil" :f_commonSeps nil} jproto))
    (put this :f_commonSeps (CommonSeps/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getAsCamelCase (fn jm_getAsCamelCase [this _string _stringBuilder]
        (var _stringValidationUtil (StringValidationUtil/jm_getInstance))
        (JR/invoke _stringBuilder :jm_delete 0 (JR/invoke _stringBuilder :jm_length))
        (var _list (BasicArrayListD/jnew_0))
        (var _tokenizer (Tokenizer/jnew_1 ((this :f_commonSeps) :f_UNDERSCORE)))
        (JR/invoke _tokenizer :jm_getTokensFromString _string _list)
        (var _size (JR/invoke _list :jm_size))
        (var _word nil)
        (do
            (var _i 0)
            (while (< _i _size)
                (do
            (set _word (JR/invoke _list :jm_get _i))
            (set _word (if (JR/invoke _stringValidationUtil :jm_isEmpty _word) _word (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_appendchar (Character/jm_toUpperCase (get _word 0))) :jm_append (JR/toLowerCase (JR/substring _word 1))) :jm_toString)))
            (JR/invoke _stringBuilder :jm_append _word))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke _stringBuilder :jm_toString)))

(set jproto @{:java-type "CamelCaseUtil" :java-interfaces [] :jm_getAsCamelCase jm_getAsCamelCase :types_jm_getAsCamelCase_2 ["Any" "String" "StringMaker" ]  :jm_getAsCamelCase_2 jm_getAsCamelCase})


