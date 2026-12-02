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
# package org.allbinary.layer

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(import ../../../java/lang/Integer :as Integer)
(import ./LayerManagerLoggingBase :as LayerManagerLoggingBase)

# Java class LayerManagerLogging
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jcell_removeFailed :jnone)
(var jstatic_removeFailed nil)
(var jsetstatic_removeFailed nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_append nil)
(var jm_appendAt nil)
(var jm_remove nil)
(var jm_removeResult nil)
(var jm_log nil)
(var jm_clear nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jstatic_removeFailed (fn jstatic_removeFailed []
  (when (= jcell_removeFailed :jnone) (set jcell_removeFailed false))
  jcell_removeFailed))
(set jsetstatic_removeFailed (fn jsetstatic_removeFailed [value] (set jcell_removeFailed value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LayerManagerLogging" :jname "org.allbinary.layer.LayerManagerLogging" :f_logUtil nil :f_stringBuilder nil :f_APPEND nil :f_APPEND_ nil :f__AT_ nil :f_ATTEMPT_REMOVE_ nil :f_REMOVE_ nil :f_REMOVE nil :f_DID_NOT_REMOVE nil :f_CLEAR nil} jproto))
    (JR/initReceiver this LayerManagerLoggingBase/jproto LayerManagerLoggingBase/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_stringBuilder (StringMaker/jnew_0))
    (put this :f_APPEND "append")
    (put this :f_APPEND_ " append: ")
    (put this :f__AT_ " at: ")
    (put this :f_ATTEMPT_REMOVE_ " Remove Attempt: ")
    (put this :f_REMOVE_ " Remove: ")
    (put this :f_REMOVE "remove")
    (put this :f_DID_NOT_REMOVE " Did not remove: ")
    (put this :f_CLEAR " Clear List")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_append (fn jm_append [this _layerInterface]
        (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this)) :jm_append (this :f_APPEND_)) :jm_append (JR/invoke _layerInterface :jm_getName)) :jm_toString) this (this :f_APPEND))))
    
(set jm_appendAt (fn jm_appendAt [this _layerInterface _index]
        (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this)) :jm_append (this :f_APPEND_)) :jm_append (JR/invoke _layerInterface :jm_getName)) :jm_append (this :f__AT_)) :jm_appendint _index) :jm_toString) this (this :f_APPEND))))
    
(set jm_remove (fn jm_remove [this _layerInterface]
        (if (nil? _layerInterface)
            (do
            (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this)) :jm_append (this :f_ATTEMPT_REMOVE_)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _layerInterface)) :jm_toString) this (this :f_REMOVE)))
            (do
            (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this)) :jm_append (this :f_ATTEMPT_REMOVE_)) :jm_append (JR/invoke _layerInterface :jm_getName)) :jm_toString) this (this :f_REMOVE))))))
    
(set jm_removeResult (fn jm_removeResult [this _layerManager _layerInterface _result]
        (if (nil? _layerInterface)
            (do
            (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this)) :jm_append (this :f_REMOVE_)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _layerInterface)) :jm_toString) this (this :f_REMOVE)))
            (if _result
            (do
            (if (jstatic_removeFailed)
                (do
                (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this)) :jm_append (this :f_REMOVE_)) :jm_append (JR/invoke _layerInterface :jm_getName)) :jm_toString) this (this :f_REMOVE)))))
            (do
            (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this)) :jm_append (this :f_DID_NOT_REMOVE)) :jm_append (JR/invoke _layerInterface :jm_getName)) :jm_toString) this (this :f_REMOVE))
            (set jcell_removeFailed true))))))
    
(set jm_log (fn jm_log [this _layerManager]
        (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
        (var _size (JR/invoke _layerManager :jm_getSize))
        (var _commonSeps (CommonSeps/jm_getInstance))
        (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_append (Integer/jm_toHexString (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode _layerManager))) :jm_append (_commonSeps :f_COLON_SEP))
        (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint _size) :jm_append (_commonSeps :f_COLON_SEP))
        (var _allBinaryLayer nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _allBinaryLayer (JR/invoke _layerManager :jm_getLayerAt _index))
            (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_append (JR/invoke _allBinaryLayer :jm_getName)) :jm_append (_commonSeps :f_COMMA)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (this :f_stringBuilder) :jm_toString) this (this :f_REMOVE))))
    
(set jm_clear (fn jm_clear [this]
        (JR/invoke (this :f_stringBuilder) :jm_delete 0 (JR/invoke (this :f_stringBuilder) :jm_length))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (this :f_stringBuilder) :jm_appendint (JR/invoke (TsUtil/jm_getInstance) :jm_hashCode this)) :jm_append (this :f_CLEAR)) :jm_toString) this (this :f_CLEAR))))

(set jproto (table/setproto @{:java-type "LayerManagerLogging" :java-interfaces [] :jm_append jm_append :types_jm_append_1 ["Any" "AllBinaryLayer" ]  :jm_append_1 jm_append :jm_appendAt jm_appendAt :types_jm_appendAt_2 ["Any" "AllBinaryLayer" "INT" ]  :jm_appendAt_2 jm_appendAt :jm_remove jm_remove :types_jm_remove_1 ["Any" "AllBinaryLayer" ]  :jm_remove_1 jm_remove :jm_removeResult jm_removeResult :types_jm_removeResult_3 ["Any" "LayerManager" "AllBinaryLayer" "BOOLEAN" ]  :jm_removeResult_3 jm_removeResult :jm_log jm_log :types_jm_log_1 ["Any" "LayerManager" ]  :jm_log_1 jm_log :jm_clear jm_clear :jm_clear_0 jm_clear} LayerManagerLoggingBase/jproto))


