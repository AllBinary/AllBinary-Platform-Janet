# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/logic/util/cache/BaseBasicArrayListCache :as BaseBasicArrayListCache)
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))
(defn- BasicGeographicMapExtractedPathCacheFactory/jm_getInstance [& args] (JR/call jfile "./BasicGeographicMapExtractedPathCacheFactory" "jm_getInstance" args))

# Java class BasicGeographicMapExtractedPathsCacheFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_getPaths nil)
(var jm_release nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BasicGeographicMapExtractedPathsCacheFactory" :f_maxConcurrentPaths 0 :f_maxPaths 0} jproto))
    
    
    (JR/superInit this (BaseBasicArrayListCache/jnew_0))
    this))
    
(set jm_init (fn jm_init [this _maxConcurrentPaths _maxPaths]
        (if (not= _maxConcurrentPaths (this :f_maxConcurrentPaths))
            (do
            (do
                (var _index _maxConcurrentPaths)
                (while (>= _index (this :f_maxConcurrentPaths))
                    (do
                (JR/className (this :f_list)))
                    (do (set _index (JR/i32 (- _index 1))))))
            (set (this :f_maxConcurrentPaths) _maxConcurrentPaths)))
        (set (this :f_maxPaths) _maxPaths)))
    
(set jm_getPaths (fn jm_getPaths [this]
    (label jreturn
        (if (> (JR/className (this :f_list)) 0)
            (do
            (return jreturn (JR/className (this :f_list))))
            (do
            (return jreturn (BasicArrayListS/jnew_1 (this :f_maxPaths))))))))
    
(set jm_release (fn jm_release [this _list]
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (:jm_release (BasicGeographicMapExtractedPathCacheFactory/jm_getInstance) (:jm_get _list _index)))
                (do (set _index (JR/i32 (- _index 1))))))
        (:jm_clear _list)
        (JR/className (this :f_list))))

(set jproto (table/setproto @{:jm_init jm_init :jm_getPaths jm_getPaths :jm_release jm_release} BaseBasicArrayListCache/jproto))


