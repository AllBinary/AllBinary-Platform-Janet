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
# package org.allbinary.resources

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))

# Java class KeyValueFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "KeyValueFactory" :jname "org.allbinary.resources.KeyValueFactory" :f_MAP nil} jproto))
    (put this :f_MAP (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_get (fn jm_get [this _key]
        (if (not (JR/invoke (this :f_MAP) :jm_containsKey _key))
            (do
            (break _key)))
        (break (JR/invoke (this :f_MAP) :jm_get _key))))

(set jproto @{:java-type "KeyValueFactory" :java-interfaces [] :jm_get jm_get :types_jm_get_1 ["Any" "String" ]  :jm_get_1 jm_get})


