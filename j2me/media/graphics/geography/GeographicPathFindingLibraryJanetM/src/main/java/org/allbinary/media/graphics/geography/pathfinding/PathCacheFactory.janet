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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ../../../../../../java/lang/Integer :as Integer)

# Java class PathCacheFactory
(var jproto nil)
(var jcell_pathFactory :jnone)
(var jstatic_pathFactory nil)
(var jsetstatic_pathFactory nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getSize nil)
(var jm_add nil)
(var jm_remove nil)
(var jm_removeAll nil)
(var jm_getOrCreate nil)

(set jstatic_pathFactory (fn jstatic_pathFactory []
  (when (= jcell_pathFactory :jnone) (set jcell_pathFactory (jnew_0)))
  jcell_pathFactory))
(set jsetstatic_pathFactory (fn jsetstatic_pathFactory [value] (set jcell_pathFactory value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "PathCacheFactory" :f_basicArrayListUtil nil :f_hashtable nil} jproto))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
    (put this :f_hashtable (:jm_createHashtable (StdUtil/jm_getInstance)))
    this))
    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_pathFactory)))))
    
(set jm_getSize (fn jm_getSize [this]
    (label jreturn
        (return jreturn (:jm_size (this :f_hashtable))))))
    
(set jm_add (fn jm_add [this _pathId _list]
        (:jm_put (this :f_hashtable) _pathId _list)))
    
(set jm_remove (fn jm_remove [this _pathId]
        (:jm_remove (this :f_hashtable) _pathId)))
    
(set jm_removeAll (fn jm_removeAll [this]
        (:jm_clear (this :f_hashtable))
        (if (> (:jm_size (this :f_hashtable)) 0)
            (do
            (error (JR/newException "Exception" "Did not clear"))))))
    
(set jm_getOrCreate (fn jm_getOrCreate [this _pathIdInteger]
    (label jreturn
        (var _listCanBeNull (:jm_get (this :f_hashtable) _pathIdInteger))
        (if (nil? _listCanBeNull)
            (do
            (set _listCanBeNull (:jm_getImmutableInstance (this :f_basicArrayListUtil)))))
        (return jreturn _listCanBeNull))))

(set jproto @{:jm_getSize jm_getSize :jm_add jm_add :jm_remove jm_remove :jm_removeAll jm_removeAll :jm_getOrCreate jm_getOrCreate})


