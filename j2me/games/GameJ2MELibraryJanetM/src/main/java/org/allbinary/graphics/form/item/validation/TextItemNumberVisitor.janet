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
# package org.allbinary.graphics.form.item.validation

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TextNotificationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/game/input/TextNotificationUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- StringValidationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringValidationUtil" "jm_getInstance" args))
(import ../../../../../../org/allbinary/logic/util/visitor/Visitor :as Visitor)
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class TextItemNumberVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_visit nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TextItemNumberVisitor" :jname "org.allbinary.graphics.form.item.validation.TextItemNumberVisitor" :f_logUtil nil} jproto))
    (JR/initReceiver this Visitor/jproto Visitor/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))
    
(set jm_visit (fn jm_visit [this _anyType]
    (label jreturn
        (var _value _anyType)
        (if (< (length _value) 2)
            (do
            (var _stringValidationUtil (StringValidationUtil/jm_getInstance))
            (if (JR/invoke _stringValidationUtil :jm_isNumber _value)
                (do
                (return jreturn ((BooleanFactory/jm_getInstance) :f_TRUE)))
                (do
                (try
                    (do
                    (JR/invoke (TextNotificationUtil/jm_getInstance) :jm_fireError "Numbers Only"))
                    ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                    (var _commonStrings (CommonStrings/jm_getInstance))
                    (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_VISIT) _e))))
                (return jreturn ((BooleanFactory/jm_getInstance) :f_FALSE)))))
            (do
            (return jreturn ((BooleanFactory/jm_getInstance) :f_FALSE)))))))

(set jproto (table/setproto @{:java-type "TextItemNumberVisitor" :java-interfaces [] :jm_visit jm_visit :types_jm_visit_1 ["Any" "Any" ]  :jm_visit_1 jm_visit} Visitor/jproto))


