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
# package org.allbinary.game.configuration

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommandForm/jm_getNullCommandForm [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/screen/CommandForm" "jm_getNullCommandForm" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- InGameOptionsForm/jnew_4 [& args] (JR/call jfile "./InGameOptionsForm" "jnew_4" args))

# Java class InGameOptionsFormFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_get nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "InGameOptionsFormFactory" :jname "org.allbinary.game.configuration.InGameOptionsFormFactory" :f_logUtil nil :f_SINGLETON nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_SINGLETON (CommandForm/jm_getNullCommandForm))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jm_init (fn jm_init [this _commandListener _initInterface _title _backgrounBasicColor _foregroundBasicColor]
        (try
            (do
            (if (= (this :f_SINGLETON) (CommandForm/jm_getNullCommandForm))
                (do
                (JR/invoke _initInterface :jm_init)
                (set (this :f_SINGLETON) (InGameOptionsForm/jnew_4 _commandListener _title _backgrounBasicColor _foregroundBasicColor)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_INIT) _e))))))
    
(set jm_get (fn jm_get [this]
        (this :f_SINGLETON)))

(set jproto @{:java-type "InGameOptionsFormFactory" :java-interfaces [] :jm_init jm_init :types_jm_init_5 ["Any" "CommandListener" "Init" "String" "BasicColor" "BasicColor" ]  :jm_init_5 jm_init :jm_get jm_get :jm_get_0 jm_get})


