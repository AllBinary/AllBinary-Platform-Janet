# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- CanvasStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/CanvasStrings" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- RendererStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/renderer/RendererStrings" "jm_getInstance" args))
(defn- PreResourceImageUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/PreResourceImageUtil" "jm_getInstance" args))
(defn- OpenGLImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/image/opengles/OpenGLImageCacheFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- SynchObject/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/thread/SynchObject" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../java/lang/Runnable :as Runnable)
(defn- OpenGLCapabilities/jm_getInstance [& args] (JR/call jfile "./OpenGLCapabilities" "jm_getInstance" args))
(defn- OpenGLLogUtil/jm_getInstance [& args] (JR/call jfile "./OpenGLLogUtil" "jm_getInstance" args))

# Java class OpenGLUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_onSurfaceCreated_1 nil)
(var jm_onSurfaceCreated_2 nil)
(var jm_onSurfaceChanged nil)
(var jm_addImage nil)
(var jm_clear nil)
(var jm_addRunnable nil)
(var jm_processRunnables nil)
(var jm_set nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "OpenGLUtil" :f_logUtil nil :f_commonStrings nil :f_renderStrings nil :f_canvasStrings nil :f_displayInfoSingleton nil :f_preResourceImageUtil nil :f_lockObject nil :f_anyType nil :f_list nil :f_runnableList nil :f_created false :f_surfaceCreatedAndInitialized false} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_renderStrings (RendererStrings/jm_getInstance))
    (put this :f_canvasStrings (CanvasStrings/jm_getInstance))
    (put this :f_displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
    (put this :f_preResourceImageUtil (PreResourceImageUtil/jm_getInstance))
    (put this :f_lockObject (SynchObject/jnew_0))
    (put this :f_anyType (SynchObject/jnew_0))
    (put this :f_list (BasicArrayListD/jnew_0))
    (put this :f_runnableList (BasicArrayListD/jnew_0))
    (put this :f_created false)
    (put this :f_surfaceCreatedAndInitialized false)
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_onSurfaceCreated_1 (fn jm_onSurfaceCreated_1 [this _gl]
        (try
            (do
            (if (not (this :f_created))
                (do
                (set (this :f_created) true)
                (PreLogUtil/jm_put (string (JR/str ((CommonLabels/jm_getInstance) :f_START_LABEL)) (:jm_toString (OpenGLCapabilities/jm_getInstance))) this ((this :f_renderStrings) :f_ON_SURFACE_CREATED)))))
            ([_e] (do
            (:jm_put (this :f_logUtil) ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_renderStrings) :f_ON_SURFACE_CREATED) _e))))))
    
(set jm_onSurfaceCreated_2 (fn jm_onSurfaceCreated_2 [this _gl _loadTextures]
        (try
            (do
            (:jm_load _loadTextures _gl)
            (:jm_logError (OpenGLLogUtil/jm_getInstance) _gl))
            ([_e] (do
            (:jm_put (this :f_logUtil) ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_renderStrings) :f_ON_SURFACE_CREATED) _e))))))
    
(set jm_onSurfaceChanged (fn jm_onSurfaceChanged [this _gl _graphics]
        (if (not (this :f_surfaceCreatedAndInitialized))
            (do
            (:jm_init _graphics)
            (set (this :f_surfaceCreatedAndInitialized) true)))
        (:jm_update _graphics)
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (:jm_update _progressCanvas _graphics)
        (:jm_update (OpenGLImageCacheFactory/jm_getInstance) _gl)
        (:jm_processRunnables this)
        (:jm_set this _gl)))
    
(set jm_addImage (fn jm_addImage [this _image]
    (label jreturn
        (var _encapsulateImage (:jm_encapsulate (this :f_preResourceImageUtil) _image))
        (if (not= _encapsulateImage _image)
            (do
            (do
                (:jm_add (this :f_list) _encapsulateImage))
            (return jreturn _encapsulateImage)))
        (return jreturn _image))))
    
(set jm_clear (fn jm_clear [this]
        (do
            (:jm_clear (this :f_list)))))
    
(set jm_addRunnable (fn jm_addRunnable [this _runnable]
        (do
            (if (not (:jm_contains (this :f_runnableList) _runnable))
                (do
                (:jm_add (this :f_runnableList) _runnable)
                (:jm_add (this :f_displayInfoSingleton) ((this :f_canvasStrings) :f_SCALED_IMAGES)))))))
    
(set jm_processRunnables (fn jm_processRunnables [this]
        (do
            (var _runnable nil)
            (var _size (:jm_size (this :f_runnableList)))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _runnable (:jm_get (this :f_runnableList) _index))
                (:jm_run _runnable))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (:jm_clear (this :f_runnableList)))))
    
(set jm_set (fn jm_set [this _gl]
        (var _size (:jm_size (this :f_list)))
        (var _image nil)
        (do
            (var _index2 0)
            (while (< _index2 _size)
                (do
            (set _image (:jm_get (this :f_list) _index2))
            (:jm_set _image _gl))
                (do (set _index2 (JR/i32 (+ _index2 1))))))))

(set jproto @{:jm_onSurfaceCreated_1 jm_onSurfaceCreated_1 :jm_onSurfaceCreated_2 jm_onSurfaceCreated_2 :jm_onSurfaceChanged jm_onSurfaceChanged :jm_addImage jm_addImage :jm_clear jm_clear :jm_addRunnable jm_addRunnable :jm_processRunnables jm_processRunnables :jm_set jm_set})


