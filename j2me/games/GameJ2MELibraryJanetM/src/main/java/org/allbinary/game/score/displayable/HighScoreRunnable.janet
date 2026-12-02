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
# package org.allbinary.game.score.displayable

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- ABSystemWrapper/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/ABSystemWrapper" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../../org/allbinary/thread/ARunnable :as ARunnable)

# Java class HighScoreRunnable
(var jproto nil)
(var jnew_1 nil)
(var jm_run nil)

    
(set jnew_1 (fn jnew_1 [_highScoresCanvas]
    (var this (JR/constructorTable @{:jclass "HighScoreRunnable" :jname "org.allbinary.game.score.displayable.HighScoreRunnable" :f_highScoresCanvas nil} jproto))
    (JR/initReceiver this ARunnable/jproto ARunnable/jnew_0)
    
        (set (this :f_highScoresCanvas) _highScoresCanvas)
    this))
    
(set jm_run (fn jm_run [this]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _logUtil (LogUtil/jm_getInstance))
        (var _highScoresCanvas (this :f_highScoresCanvas))
        (try
            (do
            (var _isHTML (J2MEUtil/jm_isHTML))
            (if (not _isHTML)
                (do
                (do
                    (while (not (_highScoresCanvas :f_hasPainted))
                        (do
                    nil)))
                (set (_highScoresCanvas :f_hasPainted) false)))
            (var _stringMaker (StringMaker/jnew_0))
            (var _systemWrapper (ABSystemWrapper/jm_getInstance))
            (var _currentTimeMillis (JR/invoke _systemWrapper :jm_currentTimeMillis))
            (JR/invoke _logUtil :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append "HighScoresCanvas - Request repaint to be sure: ") :jm_appendlong _currentTimeMillis) :jm_toString) this (_commonStrings :f_RUN))
            (JR/invoke (_highScoresCanvas :f_repaintBehavior) :jm_onChangeRepaint _highScoresCanvas)
            (if (not _isHTML)
                (do
                (do
                    (while (not (_highScoresCanvas :f_hasPainted))
                        (do
                    nil)))))
            (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
            (JR/invoke _logUtil :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append "HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ") :jm_appendlong _currentTimeMillis) :jm_toString) this (_commonStrings :f_RUN))
            (JR/invoke _highScoresCanvas :jm_executeUpdate))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke _logUtil :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_RUN) _e))))))

(set jproto (table/setproto @{:java-type "HighScoreRunnable" :java-interfaces [] :jm_run jm_run :jm_run_0 jm_run} ARunnable/jproto))


