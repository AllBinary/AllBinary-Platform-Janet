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
# package org.allbinary.game.ag.ai

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Canvas/jstatic_UP [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Canvas" "jstatic_UP" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/logic/util/visitor/Visitor :as Visitor)
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../../java/lang/Boolean :as Boolean)

# Java class ThrustAIVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ThrustAIVisitor" :jname "org.allbinary.game.ag.ai.ThrustAIVisitor" :f_logUtil nil :f_TRUE nil} jproto))
    (JR/initReceiver this Visitor/jproto Visitor/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_TRUE ((BooleanFactory/jm_getInstance) :f_TRUE))
    this))
    
(set jm_visit (fn jm_visit [this _anyType]
        (try
            (do
            (var _basicAI _anyType)
            (JR/invoke _basicAI :jm_processKeyAI (Canvas/jstatic_UP)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_VISIT) _e))))
        (this :f_TRUE)))

(set jproto (table/setproto @{:java-type "ThrustAIVisitor" :java-interfaces [] :jm_visit jm_visit :types_jm_visit_1 ["Any" "Any" ]  :jm_visit_1 jm_visit} Visitor/jproto))


