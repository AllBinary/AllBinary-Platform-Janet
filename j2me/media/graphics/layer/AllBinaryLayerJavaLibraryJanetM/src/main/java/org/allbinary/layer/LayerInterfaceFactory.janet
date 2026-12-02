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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ../../../java/lang/Integer :as Integer)
(defn- Layer/jstatic_ID [& args] (JR/call jfile "./Layer" "jstatic_ID" args))

# Java class LayerInterfaceFactory
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getNexInstance nil)
(var jm_add nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LayerInterfaceFactory" :jname "org.allbinary.layer.LayerInterfaceFactory" :f_logUtil nil :f_list nil :f_HASHTABLE_LABEL nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_list (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
    (put this :f_HASHTABLE_LABEL "Hashtable: ")
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jm_init (fn jm_init [this]
        (set (this :f_list) (BasicArrayListD/jnew_0))))
    
(set jm_getNexInstance (fn jm_getNexInstance [this _hashtable _x _y _z]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (this :f_HASHTABLE_LABEL)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _hashtable)) :jm_toString) this (_commonStrings :f_GET_INSTANCE))
        (var _typeInteger (JR/invoke _hashtable :jm_get (Layer/jstatic_ID)))
        (var _layerInterfaceFactoryInterface (((this :f_list) :f_objectArray) (JR/i32 (- (JR/invoke _typeInteger :jm_intValue) 1))))
        (JR/invoke _layerInterfaceFactoryInterface :jm_getNextInstance _hashtable _x _y _z)))
    
(set jm_add (fn jm_add [this _layerInterfaceFactoryInterface]
        (JR/invoke (this :f_list) :jm_add _layerInterfaceFactoryInterface)))

(set jproto @{:java-type "LayerInterfaceFactory" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_getNexInstance jm_getNexInstance :types_jm_getNexInstance_4 ["Any" "ABHashtable" "INT" "INT" "INT" ]  :jm_getNexInstance_4 jm_getNexInstance :jm_add jm_add :types_jm_add_1 ["Any" "LayerInterfaceFactoryInterface" ]  :jm_add_1 jm_add})


