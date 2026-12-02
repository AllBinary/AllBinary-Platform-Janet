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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./BaseTouchInput :as BaseTouchInput)

# Java class NoButtonsBuilder
(var jproto nil)
(var jnew_0 nil)
(var jm_getList nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NoButtonsBuilder" :jname "org.allbinary.input.motion.button.NoButtonsBuilder" :f_logUtil nil} jproto))
    (JR/initReceiver this BaseTouchInput/jproto BaseTouchInput/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_getList (fn jm_getList [this]
    (label jreturn
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (var _list (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
            (return jreturn _list))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_GET_LIST) _e)
            (return jreturn (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))))))))

(set jproto (table/setproto @{:java-type "NoButtonsBuilder" :java-interfaces [] :jm_getList jm_getList :jm_getList_0 jm_getList} BaseTouchInput/jproto))


