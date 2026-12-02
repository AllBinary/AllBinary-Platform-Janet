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
# package org.allbinary.logic.util.cache

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./IndexedBasicArrayListCache :as IndexedBasicArrayListCache)

# Java class KeylessBasicArrayListCache
(var jproto nil)
(var jnew_0 nil)
(var jm_get nil)
(var jm_clear nil)
(var jm_log nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "KeylessBasicArrayListCache" :jname "org.allbinary.logic.util.cache.KeylessBasicArrayListCache" :f_logUtil nil :f_basicArrayListUtil nil} jproto))
    (JR/initReceiver this IndexedBasicArrayListCache/jproto IndexedBasicArrayListCache/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    this))
    
(set jm_get (fn jm_get [this]
    (label jreturn
        (try
            (do
            (if (>= (this :f_index) (JR/invoke (this :f_list) :jm_size))
                (do
                (JR/invoke this :jm_addDefault)))
            (var _list (JR/invoke this :jm_getAt (do (def jold (this :f_index)) (set (this :f_index) (JR/i32 (+ (this :f_index) 1))) jold)))
            (return jreturn _list))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_GET) _e)
            (return jreturn (JR/invoke (this :f_basicArrayListUtil) :jm_getImmutableInstance))))))))
    
(set jm_clear (fn jm_clear [this]
        (JR/invokeFrom IndexedBasicArrayListCache/jproto this :jm_clear)
        (var _basicArrayList nil)
        (do
            (var _index (JR/i32 (- (JR/invoke (this :f_list) :jm_size) 1)))
            (while (>= _index 0)
                (do
            (set _basicArrayList (((this :f_list) :f_objectArray) _index))
            (JR/invoke _basicArrayList :jm_clear))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_log (fn jm_log [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "S: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke (this :f_list) :jm_size))
        (var _S_LABEL " s: ")
        (var _basicArrayList nil)
        (do
            (var _index (JR/i32 (- (JR/invoke (this :f_list) :jm_size) 1)))
            (while (>= _index 0)
                (do
            (JR/invoke _stringBuffer :jm_append _S_LABEL)
            (set _basicArrayList (((this :f_list) :f_objectArray) _index))
            (JR/invoke _stringBuffer :jm_appendint (JR/invoke _basicArrayList :jm_size)))
                (do (set _index (JR/i32 (- _index 1))))))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "KeylessBasicArrayListCache" :java-interfaces [] :jm_get jm_get :jm_get_0 jm_get :jm_clear jm_clear :jm_clear_0 jm_clear :jm_log jm_log :jm_log_0 jm_log} IndexedBasicArrayListCache/jproto))


