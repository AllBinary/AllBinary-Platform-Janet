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
# package org.allbinary.graphics.opengles.renderer

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- InitEmulatorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/emulator/InitEmulatorFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(import ../../../../../java/lang/Thread :as Thread)
(defn- RendererStrings/jm_getInstance [& args] (JR/call jfile "./RendererStrings" "jm_getInstance" args))

# Java class EmulatorCustomRenderer
(var jproto nil)
(var jnew_0 nil)
(var jm_onSurfaceCreated nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "EmulatorCustomRenderer" :f_logUtil nil :f_commonStrings nil :f_renderStrings nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_renderStrings (RendererStrings/jm_getInstance))
    this))

    
(set jm_onSurfaceCreated (fn jm_onSurfaceCreated [this _gl _eglConfig]
        (:jm_putF (this :f_logUtil) ((this :f_commonStrings) :f_START) this ((this :f_renderStrings) :f_ON_SURFACE_CREATED))
        (var _initEmulatorFactory (InitEmulatorFactory/jm_getInstance))
        (if (not (:jm_isInitEmulator _initEmulatorFactory))
            (do
            (try
                (do
                (var _WAIT_FOR_EMULATOR "Waiting on Emulator Initialization")
                (do
                    (while (not (:jm_isInitEmulator _initEmulatorFactory))
                        (do
                    (PreLogUtil/jm_put _WAIT_FOR_EMULATOR this ((this :f_renderStrings) :f_ON_SURFACE_CREATED))
                    (Thread/jm_sleep 180)))))
                ([_e] (do
                (:jm_put (this :f_logUtil) ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_renderStrings) :f_ON_SURFACE_CREATED) _e))))))))

(set jproto @{:jm_onSurfaceCreated jm_onSurfaceCreated})


