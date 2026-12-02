# Generated Code Do Not Modify
# package org.allbinary.time

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- ThreadObjectUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/thread/ThreadObjectUtil" "jm_getInstance" args))
(import ../../../java/lang/Boolean :as Boolean)

# Java class StupidTimer
(var jproto nil)
(var jnew_0 nil)
(var jm_visitBool nil)
(var jm_visit nil)
(var jm_stopWaiting nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "StupidTimer" :jname "org.allbinary.time.StupidTimer" :f_logUtil nil :f_commonStrings nil :f_nullUtil nil :f_threadObjectUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_nullUtil (NullUtil/jm_getInstance))
    (put this :f_threadObjectUtil (ThreadObjectUtil/jm_getInstance))
    this))

    
(set jm_visitBool (fn jm_visitBool [this _visitorInterface]
        (var _result (JR/invoke _visitorInterface :jm_visit ((this :f_nullUtil) :f_NULL_OBJECT)))
        (var _result2 (JR/invoke _result :jm_booleanValue))
        _result2))
    
(set jm_visit (fn jm_visit [this _visitorInterface _timeDelayHelper]
        (var _tookTooLong false)
        (var _WAITING_FOR "Waiting for: ")
        (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append _WAITING_FOR) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _visitorInterface)) :jm_toString) this ((this :f_commonStrings) :f_VISIT))
        (var _index 0)
        (do
            (var jbreak false)
            (while (and (not jbreak) (JR/invoke this :jm_visitBool _visitorInterface))
                (label jcontinue
            (if (= (% _index 10) 0)
                (do
                (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append _WAITING_FOR) :jm_appendint _index) :jm_toString) this ((this :f_commonStrings) :f_VISIT))))
            (set _index (JR/i32 (+ _index 1)))
            (do
                (JR/invoke (this :f_threadObjectUtil) :jm_waitObjectFor this 1800))
            (if (JR/invoke _timeDelayHelper :jm_isTimeTNT)
                (do
                (set _tookTooLong true)
                (do (set jbreak true) (return jcontinue)))))))
        (if _tookTooLong
            (do
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_VISIT) (JR/newException "Exception" (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Took Too Long: ") :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _visitorInterface)) :jm_toString))))
            (do
            (PreLogUtil/jm_put (JR/invoke _timeDelayHelper :jm_toString) this ((this :f_commonStrings) :f_VISIT))))))
    
(set jm_stopWaiting (fn jm_stopWaiting [this]
        (do
            (JR/invoke (this :f_threadObjectUtil) :jm_notifyObject this))))

(set jproto @{:java-type "StupidTimer" :java-interfaces [] :jm_visitBool jm_visitBool :types_jm_visitBool_1 ["Any" "Visitor" ]  :jm_visitBool_1 jm_visitBool :jm_visit jm_visit :types_jm_visit_2 ["Any" "Visitor" "TimeDelayHelper" ]  :jm_visit_2 jm_visit :jm_stopWaiting jm_stopWaiting :jm_stopWaiting_0 jm_stopWaiting})


