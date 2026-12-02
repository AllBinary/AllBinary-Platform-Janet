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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ./BaseBasicArrayListCache :as BaseBasicArrayListCache)

# Java class IndexedBasicArrayListCache
(var jproto nil)
(var jnew_0 nil)
(var jm_createCache nil)
(var jm_init nil)
(var jm_getAt nil)
(var jm_addDefault nil)
(var jm_addObject nil)
(var jm_add nil)
(var jm_addArray nil)
(var jm_clear nil)

    
(set jm_createCache (fn jm_createCache [_size]
        (var _indexedBasicArrayListCache (jnew_0))
        (JR/invoke _indexedBasicArrayListCache :jm_init _size)
        _indexedBasicArrayListCache))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "IndexedBasicArrayListCache" :jname "org.allbinary.logic.util.cache.IndexedBasicArrayListCache" :f_commonStrings nil :f_size 0 :f_index 0} jproto))
    (JR/initReceiver this BaseBasicArrayListCache/jproto BaseBasicArrayListCache/jnew_0)
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_size 0)
    (put this :f_index 0)
    this))
    
(set jm_init (fn jm_init [this _size]
        (if (< (this :f_size) _size)
            (do
            (JR/invoke (this :f_list) :jm_ensureCapacity _size)
            (do
                (var _index (JR/i32 (- _size 1)))
                (while (>= _index (this :f_size))
                    (do
                (JR/invoke this :jm_addDefault))
                    (do (set _index (JR/i32 (- _index 1))))))
            (set (this :f_size) _size)))))
    
(set jm_getAt (fn jm_getAt [this _index]
        (((this :f_list) :f_objectArray) _index)))
    
(set jm_addDefault (fn jm_addDefault [this]
    nil))
    
(set jm_addObject (fn jm_addObject [this _anyType]
        (JR/invoke (this :f_list) :jm_add _anyType)))
    
(set jm_add (fn jm_add [this _cacheableInterface]
        (JR/invoke (this :f_list) :jm_add _cacheableInterface)))
    
(set jm_addArray (fn jm_addArray [this _cacheableInterfaces]
        (error (JR/newException "Exception" "No Imple"))))
    
(set jm_clear (fn jm_clear [this]
        (set (this :f_index) 0)))

(set jproto (table/setproto @{:java-type "IndexedBasicArrayListCache" :java-interfaces ["CacheInterface" ] :jm_init jm_init :jm_init_1 jm_init :jm_getAt jm_getAt :jm_getAt_1 jm_getAt :jm_addDefault jm_addDefault :jm_addDefault_0 jm_addDefault :jm_addObject jm_addObject :types_jm_addObject_1 ["Any" "Any" ]  :jm_addObject_1 jm_addObject :jm_add jm_add :types_jm_add_1 ["Any" "CacheableInterface" ]  :jm_add_1 jm_add :jm_addArray jm_addArray :jm_addArray_1 jm_addArray :jm_clear jm_clear :jm_clear_0 jm_clear} BaseBasicArrayListCache/jproto))


