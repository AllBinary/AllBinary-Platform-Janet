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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullCommandListener/jstatic_NULL_COMMAND_LISTENER [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/NullCommandListener" "jstatic_NULL_COMMAND_LISTENER" args))
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- GameAdStateFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/business/advertisement/GameAdStateFactory" "jm_getInstance" args))
(defn- GameStatisticsFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/canvas/GameStatisticsFactory" "jm_getInstance" args))
(defn- Processor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/canvas/Processor" "jm_getInstance" args))
(import ../../../../../org/allbinary/canvas/RunnableCanvas :as RunnableCanvas)
(defn- DebugFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/debug/DebugFactory" "jm_getInstance" args))
(defn- NoDebug/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/debug/NoDebug" "jm_getInstance" args))
(defn- GameInfo/jnew_5 [& args] (JR/call jfile "../../../../../org/allbinary/game/GameInfo" "jnew_5" args))
(defn- GameInfo/jstatic_LEVEL_NAME [& args] (JR/call jfile "../../../../../org/allbinary/game/GameInfo" "jstatic_LEVEL_NAME" args))
(defn- GameStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/GameStrings" "jm_getInstance" args))
(defn- GameTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/GameTypeFactory" "jm_getInstance" args))
(defn- Intermission/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/Intermission" "jnew_0" args))
(defn- PlayerTypesFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/PlayerTypesFactory" "jm_getInstance" args))
(defn- GameCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/commands/GameCommandsFactory" "jm_getInstance" args))
(defn- InGameFeatures/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/InGameFeatures" "jnew_0" args))
(defn- InGameOptionsForm/jstatic_DISPLAY [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/InGameOptionsForm" "jstatic_DISPLAY" args))
(defn- ChangedGameFeatureListener/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/event/ChangedGameFeatureListener" "jm_getInstance" args))
(defn- GameInitializedEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/event/GameInitializedEventHandler" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(defn- GameFeatureUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/GameFeatureUtil" "jm_getInstance" args))
(defn- InputFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/InputFeatureFactory" "jm_getInstance" args))
(defn- MainFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/MainFeatureFactory" "jm_getInstance" args))
(defn- SensorFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/SensorFeatureFactory" "jm_getInstance" args))
(defn- TouchFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/configuration/feature/TouchFeatureFactory" "jm_getInstance" args))
(defn- GameLevelDisplayChangeEventListenersFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/displayable/GameLevelDisplayChangeEventListenersFactory" "jm_getInstance" args))
(defn- BasicBuildGameInitializerFactory/jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY [& args] (JR/call jfile "../../../../../org/allbinary/game/init/BasicBuildGameInitializerFactory" "jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY" args))
(defn- GameInitializationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/init/GameInitializationUtil" "jm_getInstance" args))
(defn- GameInputStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameInputStrings" "jm_getInstance" args))
(defn- NoPlayerGameInput/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/NoPlayerGameInput" "jm_getInstance" args))
(defn- GameKeyEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/event/GameKeyEventHandler" "jm_getInstance" args))
(defn- AllBinaryGameLayerManager/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" "jm_getNullInstance" args))
(defn- SWTUtil/jstatic_isSWT [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/SWTUtil" "jstatic_isSWT" args))
(defn- ColorFillPaintableFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/paint/ColorFillPaintableFactory" "jm_getInstance" args))
(defn- ResourceLoadingLevelFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" "jm_getInstance" args))
(defn- HighScore/jnew_4 [& args] (JR/call jfile "../../../../../org/allbinary/game/score/HighScore" "jnew_4" args))
(defn- HighScoresPaintable/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/game/score/HighScoresPaintable" "jnew_0" args))
(defn- NullHighScoresSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/score/NullHighScoresSingletonFactory" "jm_getInstance" args))
(defn- HighScoreTextBox/jnew_9 [& args] (JR/call jfile "../../../../../org/allbinary/game/score/displayable/HighScoreTextBox" "jnew_9" args))
(defn- GameStateFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/state/GameStateFactory" "jm_getInstance" args))
(defn- GraphicsStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/GraphicsStrings" "jm_getInstance" args))
(defn- ScreenCaptureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/ScreenCaptureFactory" "jm_getInstance" args))
(defn- ProgressCanvasFactory/jm_getLazyInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getLazyInstance" args))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- BasicColorSetUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorSetUtil" "jm_getInstance" args))
(defn- CanvasStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/CanvasStrings" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- GameTickDisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton" "jm_getInstance" args))
(defn- MyCommandsFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/command/MyCommandsFactory" "jm_getInstance" args))
(defn- DisplayChangeEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/event/DisplayChangeEventHandler" "jm_getInstance" args))
(defn- MyFontProcessor/jm_defaultCharWidth [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_defaultCharWidth" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(defn- CommandCurrentSelectionFormFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/CommandCurrentSelectionFormFactory" "jm_getInstance" args))
(defn- FormPaintable/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/FormPaintable" "jnew_1" args))
(defn- FormTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/FormTypeFactory" "jm_getInstance" args))
(defn- ScrollSelectionForm/jm_getNullScrollSelectionForm [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/ScrollSelectionForm" "jm_getNullScrollSelectionForm" args))
(defn- ScrollSelectionFormNoneFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/ScrollSelectionFormNoneFactory" "jm_getInstance" args))
(defn- CurrentDisplayableFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/CurrentDisplayableFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- OpenGLFeatureUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil" "jm_getInstance" args))
(defn- OpenGLThreadUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/opengles/OpenGLThreadUtil" "jm_getInstance" args))
(defn- NullInitUpdatePaintable/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/NullInitUpdatePaintable" "jm_getInstance" args))
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- OpenGLImageSpecificFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/image/opengles/OpenGLImageSpecificFactory" "jm_getInstance" args))
(defn- SingleSensorGameUpdateProcessor/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/input/gyro/SingleSensorGameUpdateProcessor" "jnew_0" args))
(defn- NoButtonsTouchInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/button/NoButtonsTouchInputFactory" "jm_getInstance" args))
(defn- TouchButtonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/button/TouchButtonFactory" "jm_getInstance" args))
(defn- TouchButtonsPaintableFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/button/TouchButtonsPaintableFactory" "jm_getInstance" args))
(defn- TouchScreenFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/button/TouchScreenFactory" "jm_getInstance" args))
(defn- BasicMotionGesturesHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" "jm_getInstance" args))
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- OperatingSystemFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/os/OperatingSystemFactory" "jm_getInstance" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- AllBinaryMediaManager/jm_update [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/AllBinaryMediaManager" "jm_update" args))
(defn- PrimaryPlayerQueueFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/PrimaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SecondaryPlayerQueueFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/SecondaryPlayerQueueFactory" "jm_getInstance" args))
(defn- SelectSound/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/media/audio/SelectSound" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- SecondaryThreadPool/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/thread/SecondaryThreadPool" "jm_getInstance" args))
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ../../../../../java/lang/Integer :as Integer)
(import ../../../../../java/lang/Thread :as Thread)
(defn- GameCanvasRunnable/jnew_1 [& args] (JR/call jfile "./GameCanvasRunnable" "jnew_1" args))
(defn- GameCanvasPauseRunnable/jnew_1 [& args] (JR/call jfile "./GameCanvasPauseRunnable" "jnew_1" args))
(defn- FormUtil/jm_getInstance [& args] (JR/call jfile "./FormUtil" "jm_getInstance" args))
(defn- MyFormUtil/jm_getInstance [& args] (JR/call jfile "./MyFormUtil" "jm_getInstance" args))
(defn- EndGameInfo/jnew_0 [& args] (JR/call jfile "./EndGameInfo" "jnew_0" args))
(defn- NoMenuInputProcessor/jm_getInstance [& args] (JR/call jfile "./NoMenuInputProcessor" "jm_getInstance" args))
(defn- DemoGameBehavior/jm_getInstance [& args] (JR/call jfile "./DemoGameBehavior" "jm_getInstance" args))
(defn- BaseMenuBehavior/jm_getInstance [& args] (JR/call jfile "./BaseMenuBehavior" "jm_getInstance" args))
(defn- BaseGameBehavior/jm_getInstance [& args] (JR/call jfile "./BaseGameBehavior" "jm_getInstance" args))
(defn- BasicPopupMenuPaintable/jnew_3 [& args] (JR/call jfile "./BasicPopupMenuPaintable" "jnew_3" args))
(defn- PopupMenuInputProcessor/jnew_4 [& args] (JR/call jfile "./PopupMenuInputProcessor" "jnew_4" args))
(defn- InGameMenuBehavior/jm_getInstance [& args] (JR/call jfile "./InGameMenuBehavior" "jm_getInstance" args))
(defn- GameLimitedCommandTextItemArrayFactory/jm_getInstance [& args] (JR/call jfile "./GameLimitedCommandTextItemArrayFactory" "jm_getInstance" args))
(defn- PopupCommandFormInputProcessor/jnew_5 [& args] (JR/call jfile "./PopupCommandFormInputProcessor" "jnew_5" args))
(defn- NullWaitGameRunnable/jm_getInstance [& args] (JR/call jfile "./NullWaitGameRunnable" "jm_getInstance" args))
(defn- GameProcessor/jnew_1 [& args] (JR/call jfile "./GameProcessor" "jnew_1" args))
(defn- CheatGameInputProcessor/jnew_1 [& args] (JR/call jfile "./CheatGameInputProcessor" "jnew_1" args))
(defn- EndGameProcessor/jnew_1 [& args] (JR/call jfile "./EndGameProcessor" "jnew_1" args))
(defn- StartIntermissionProcessor/jnew_1 [& args] (JR/call jfile "./StartIntermissionProcessor" "jnew_1" args))
(defn- EndGamePaintable/jnew_1 [& args] (JR/call jfile "./EndGamePaintable" "jnew_1" args))
(defn- NullDemoPaintable/jstatic_NULL_DEMO_PAINTABLE [& args] (JR/call jfile "./NullDemoPaintable" "jstatic_NULL_DEMO_PAINTABLE" args))
(defn- GameCanvasInputProcessor/jnew_1 [& args] (JR/call jfile "./GameCanvasInputProcessor" "jnew_1" args))
(defn- FormInputProcessor/jnew_1 [& args] (JR/call jfile "./FormInputProcessor" "jnew_1" args))
(defn- SaveHighScoreRunnable/jnew_2 [& args] (JR/call jfile "./SaveHighScoreRunnable" "jnew_2" args))

# Java class AllBinaryGameCanvas
(var jproto nil)
(var jcell_id :jnone)
(var jstatic_id nil)
(var jsetstatic_id nil)
(var jcell_TYPE :jnone)
(var jstatic_TYPE nil)
(var jsetstatic_TYPE nil)
(var jnew_5 nil)
(var jm_updateMeasurement nil)
(var jm_getInGameMenuBehavior nil)
(var jm_setCurrentThread nil)
(var jm_onEvent nil)
(var jm_onDisplayChangeEvent nil)
(var jm_updateMenuFromEvent nil)
(var jm_processSleep nil)
(var jm_initPopupMenu nil)
(var jm_initMenu nil)
(var jm_initMenu2 nil)
(var jm_updateMenu nil)
(var jm_updateMenu2 nil)
(var jm_pause nil)
(var jm_unPause nil)
(var jm_isPausable nil)
(var jm_popupMenu nil)
(var jm_popupMenu2 nil)
(var jm_toggleMenu nil)
(var jm_closeMenu nil)
(var jm_closeMenu2 nil)
(var jm_open nil)
(var jm_close nil)
(var jm_processorInit nil)
(var jm_setProcessGameProcessorInit nil)
(var jm_initSpecialPaint nil)
(var jm_init nil)
(var jm_notifyIntermission nil)
(var jm_mediaInit nil)
(var jm_initConfigurable nil)
(var jm_initApp nil)
(var jm_initTouch nil)
(var jm_updateCurrentTouchInputFactory nil)
(var jm_updateTouch nil)
(var jm_updateTouch2 nil)
(var jm_postInitTouch nil)
(var jm_initCommands nil)
(var jm_addCommands nil)
(var jm_itemStateChanged nil)
(var jm_updateScreenButtonPaintable nil)
(var jm_updateScreenButtonPaintable2 nil)
(var jm_getLayerManager nil)
(var jm_setLayerManager nil)
(var jm_isGameOver nil)
(var jm_setGameOver nil)
(var jm_processGameOver nil)
(var jm_isHighScoreSubmitted nil)
(var jm_setHighScoreSubmitted nil)
(var jm_getGameState nil)
(var jm_setGameState nil)
(var jm_updateGameState nil)
(var jm_updateGameKeyEventProcessor nil)
(var jm_removeAllGameKeyInputListenersOnBuild nil)
(var jm_removeAllGameKeyInputListeners nil)
(var jm_removeAllGameKeyInputListeners2 nil)
(var jm_removeKeyInputListener nil)
(var jm_updateEndGameProcessor nil)
(var jm_updateEndGameProcessor2 nil)
(var jm_buildGameInit nil)
(var jm_cleanupGame nil)
(var jm_loadResourceLoadingLevel nil)
(var jm_loadResources nil)
(var jm_updateColor nil)
(var jm_buildGame nil)
(var jm_buildGame2 nil)
(var jm_addKeyInputListener nil)
(var jm_setGameCanvasStartListener nil)
(var jm_loadState nil)
(var jm_getLoadStateHashtable nil)
(var jm_setLoadStateHashtable nil)
(var jm_getCurrentStateHashtable nil)
(var jm_paintGameOver nil)
(var jm_draw nil)
(var jm_clear nil)
(var jm_paint nil)
(var jm_paintThreed nil)
(var jm_processEndLevelIntermissionGameState nil)
(var jm_nonBotPaint nil)
(var jm_paintIntermission nil)
(var jm_keyPressed nil)
(var jm_keyReleased nil)
(var jm_keyRepeated nil)
(var jm_keyPressedByDevice nil)
(var jm_keyRepeatedByDevice nil)
(var jm_keyReleasedByDevice nil)
(var jm_handleRawKey nil)
(var jm_endProgress nil)
(var jm_processPlayingGame nil)
(var jm_threadInit nil)
(var jm_processGame nil)
(var jm_notifyDonePainting nil)
(var jm_shouldWait nil)
(var jm_run nil)
(var jm_run2 nil)
(var jm_run3 nil)
(var jm_setRunning nil)
(var jm_end nil)
(var jm_endGameThread nil)
(var jm_createHighScore nil)
(var jm_setHighScore nil)
(var jm_setHighScore2 nil)
(var jm_getGameStateTimeHelper nil)
(var jm_setInitialized nil)
(var jm_isInitialized nil)
(var jm_getSourceId nil)
(var jm_setProgressPaintable nil)
(var jm_getStartIntermissionInterface nil)
(var jm_getEndLevelIntermissionInterface nil)
(var jm_setTouchPaintableP nil)
(var jm_getTouchPaintableP nil)
(var jm_setEndGamePaintable nil)
(var jm_getEndGamePaintable nil)
(var jm_setIntermissionPaintable nil)
(var jm_getIntermissionPaintable nil)
(var jm_getEndGameInfoP nil)
(var jm_setHighScoresPaintable nil)
(var jm_getHighScoresPaintable nil)
(var jm_getRealHighScoresPaintable nil)
(var jm_clearPlayerGameInputList nil)
(var jm_addPlayerGameInput nil)
(var jm_setMenuInputProcessor nil)
(var jm_getMenuInputProcessor nil)
(var jm_getMenuForm nil)
(var jm_setMenuForm nil)
(var jm_getStartLevel nil)
(var jm_setStartLevel nil)
(var jm_setTouchButtonsPaintable nil)
(var jm_getTouchButtonsPaintable nil)
(var jm_setGameInputProcessor nil)
(var jm_getGameInputProcessor nil)
(var jm_setEndGameProcessor nil)
(var jm_getEndGameProcessor nil)
(var jm_setEndGameStatePaintable nil)
(var jm_getEndGameStatePaintable nil)
(var jm_setNonBotPaintableP nil)
(var jm_getNonBotPaintableP nil)
(var jm_setStartIntermissionPaintable nil)
(var jm_getStartIntermissionPaintable nil)
(var jm_setMainStateProcessor nil)
(var jm_getMainStateProcessor nil)
(var jm_setProcessGameProcessor nil)
(var jm_getProcessGameProcessor nil)
(var jm_setOpenMenuPaintable nil)
(var jm_getOpenMenuPaintable nil)
(var jm_setPopupMenuInputProcessor nil)
(var jm_getPopupMenuInputProcessor nil)
(var jm_getSensorGameUpdateProcessor nil)
(var jm_getRawGameInputProcessor nil)
(var jm_getRawInputProcessor nil)
(var jm_setInputProcessor nil)
(var jm_getInputProcessor nil)
(var jm_setMenuPaintable nil)
(var jm_getMenuPaintable nil)
(var jm_setFormPaintable nil)
(var jm_getFormPaintable nil)
(var jm_setGameSpecificPaintableP nil)
(var jm_getGameSpecificPaintableP nil)
(var jm_isSingleThread nil)
(var jm_isRunningInAnotherThread nil)
(var jm_getType nil)
(var jm_getTitle nil)
(var jm_isPaused nil)

(set jstatic_id (fn jstatic_id []
  (when (= jcell_id :jnone) (set jcell_id 0))
  jcell_id))
(set jsetstatic_id (fn jsetstatic_id [value] (set jcell_id value)))

(set jstatic_TYPE (fn jstatic_TYPE []
  (when (= jcell_TYPE :jnone) (set jcell_TYPE 2))
  jcell_TYPE))
(set jsetstatic_TYPE (fn jsetstatic_TYPE [value] (set jcell_TYPE value)))

    
(set jnew_5 (fn jnew_5 [_commandListener _gameLayerManager _highScoresFactoryInterface _gameInitializationInterfaceFactoryInterface _buffered]
    (var this (JR/constructorTable @{:jclass "AllBinaryGameCanvas" :jname "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas" :f_basicColorFactory nil :f_basicSetColorUtil nil :f_touchFeatureFactory nil :f_openGLFeatureFactory nil :f_touchButtonFactory nil :f_gameAdStateFactory nil :f_gameStrings nil :f_gameInputStrings nil :f_gameStateFactory nil :f_gameTickTimeDelayHelper nil :f_gameTickDisplayInfoSingleton nil :f_gameRunnable nil :f_gamePauseRunnable nil :f_formUtil nil :f_myFormUtil nil :f_updateMyFontProcessor nil :f_myFontProcessor nil :f_gameSpecificPaintable nil :f_sensorGameUpdateProcessor nil :f_endGameInfo nil :f_startIntermissionInterface nil :f_endLevelIntermissionInterface nil :f_gameLayerManager nil :f_gameState nil :f_gameOver false :f_initialized false :f_gameStateTimeHelper nil :f_highScoresHelper nil :f_highScoreSubmitted false :f_realHighScoresPaintable nil :f_highScoresPaintable nil :f_localPlayerGameInputList nil :f_isCheating false :f_hashtable nil :f_isSingleKeyRepeatableProcessing false :f_gameInitializationInterfaceFactoryInterface nil :f_touchButtonsPaintable nil :f_touchPaintable nil :f_cheatProcessor nil :f_gameInputProcessor nil :f_endGameProcessor nil :f_realEndGameProcessor nil :f_startIntermissionProcessor nil :f_realStartIntermissionProcessor nil :f_endGamePaintable nil :f_endGameStatePaintable nil :f_nonBotPaintable nil :f_intermissionPaintable nil :f_startIntermissionPaintable nil :f_mainStateProcessor nil :f_processGameProcessor nil :f_highScoresFactoryInterface nil :f_startLevel 0 :f_mainMenuInputProcessor nil :f_popupMenuInputProcessor nil :f_menuInputProcessor nil :f_menuForm nil :f_formPaintable nil :f_openMenuPaintable nil :f_menuPaintable nil :f_currentTouchInputFactory nil :f_colorFillPaintable nil :f_baseGameStatistics nil :f_primaryPlayerQueue nil :f_secondaryPlayerQueue nil :f_BUILD_GAME nil :f_gameTypeFactory nil :f_screenCapture nil :f_basicMotionGesturesHandler nil :f_gameKeyEventHandler nil :f_gameBehavior nil :f_menuBehavior nil :f_progressPaintable nil :f_fontHeightP 0 :f_gameCanvasStartListener nil :f_rawGameInputProcessor nil :f_rawInputProcessor nil :f_inputProcessor nil :f_YIELD_SLEEP 0} jproto))
        (JR/initReceiver this RunnableCanvas/jproto RunnableCanvas/jnew_3 _commandListener ((CanvasStrings/jm_getInstance) :f_EMPTY_CHILD_NAME_LIST) true)
    (put this :f_basicColorFactory (BasicColorFactory/jm_getInstance))
    (put this :f_basicSetColorUtil (BasicColorSetUtil/jm_getInstance))
    (put this :f_touchFeatureFactory (TouchFeatureFactory/jm_getInstance))
    (put this :f_openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
    (put this :f_touchButtonFactory (TouchButtonFactory/jm_getInstance))
    (put this :f_gameAdStateFactory (GameAdStateFactory/jm_getInstance))
    (put this :f_gameStrings (GameStrings/jm_getInstance))
    (put this :f_gameInputStrings (GameInputStrings/jm_getInstance))
    (put this :f_gameStateFactory (GameStateFactory/jm_getInstance))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
    (put this :f_gameTickDisplayInfoSingleton (GameTickDisplayInfoSingleton/jm_getInstance))
    (put this :f_gameRunnable (GameCanvasRunnable/jnew_1 this))
    (put this :f_gamePauseRunnable (GameCanvasPauseRunnable/jnew_1 this))
    (put this :f_formUtil (FormUtil/jm_getInstance))
    (put this :f_myFormUtil (MyFormUtil/jm_getInstance))
    (put this :f_updateMyFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_myFontProcessor (this :f_updateMyFontProcessor))
    (put this :f_gameSpecificPaintable (NullPaintable/jm_getInstance))
    (put this :f_sensorGameUpdateProcessor (SingleSensorGameUpdateProcessor/jnew_0))
    (put this :f_endGameInfo (EndGameInfo/jnew_0))
    (put this :f_startIntermissionInterface (Intermission/jnew_0))
    (put this :f_endLevelIntermissionInterface (Intermission/jnew_0))
    (put this :f_gameLayerManager (AllBinaryGameLayerManager/jm_getNullInstance))
    (put this :f_gameState ((this :f_gameStateFactory) :f_NO_GAME_STATE))
    
    
    (put this :f_gameStateTimeHelper (TimeDelayHelper/jnew_1 0))
    
    
    (put this :f_realHighScoresPaintable (HighScoresPaintable/jnew_0))
    (put this :f_highScoresPaintable (NullPaintable/jm_getInstance))
    (put this :f_localPlayerGameInputList (BasicArrayListD/jnew_0))
    
    (put this :f_hashtable ((this :f_stdUtil) :f_NULL_TABLE))
    
    (put this :f_gameInitializationInterfaceFactoryInterface (BasicBuildGameInitializerFactory/jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY))
    (put this :f_touchButtonsPaintable (NullPaintable/jm_getInstance))
    (put this :f_touchPaintable (NullPaintable/jm_getInstance))
    (put this :f_cheatProcessor (NoPlayerGameInput/jm_getInstance))
    (put this :f_gameInputProcessor (Processor/jm_getInstance))
    (put this :f_endGameProcessor (Processor/jm_getInstance))
    (put this :f_realEndGameProcessor (Processor/jm_getInstance))
    (put this :f_startIntermissionProcessor (Processor/jm_getInstance))
    (put this :f_realStartIntermissionProcessor (Processor/jm_getInstance))
    (put this :f_endGamePaintable (NullPaintable/jm_getInstance))
    (put this :f_endGameStatePaintable (NullPaintable/jm_getInstance))
    (put this :f_nonBotPaintable (NullPaintable/jm_getInstance))
    (put this :f_intermissionPaintable (NullPaintable/jm_getInstance))
    (put this :f_startIntermissionPaintable (NullInitUpdatePaintable/jm_getInstance))
    (put this :f_mainStateProcessor (Processor/jm_getInstance))
    (put this :f_processGameProcessor (Processor/jm_getInstance))
    
    
    (put this :f_mainMenuInputProcessor (NoMenuInputProcessor/jm_getInstance))
    (put this :f_popupMenuInputProcessor (NoMenuInputProcessor/jm_getInstance))
    (put this :f_menuInputProcessor (NoMenuInputProcessor/jm_getInstance))
    (put this :f_menuForm (ScrollSelectionForm/jm_getNullScrollSelectionForm))
    (put this :f_formPaintable (NullPaintable/jm_getInstance))
    (put this :f_openMenuPaintable (NullPaintable/jm_getInstance))
    (put this :f_menuPaintable (NullPaintable/jm_getInstance))
    (put this :f_currentTouchInputFactory (NoButtonsTouchInputFactory/jm_getInstance))
    (put this :f_colorFillPaintable (JR/invoke (ColorFillPaintableFactory/jm_getInstance) :jm_getInstance ((this :f_basicColorFactory) :f_BLACK) true))
    (put this :f_baseGameStatistics (GameStatisticsFactory/jm_getInstance))
    (put this :f_primaryPlayerQueue (PrimaryPlayerQueueFactory/jm_getInstance))
    (put this :f_secondaryPlayerQueue (SecondaryPlayerQueueFactory/jm_getInstance))
    (put this :f_BUILD_GAME "buildGame")
    (put this :f_gameTypeFactory (GameTypeFactory/jm_getInstance))
    (put this :f_screenCapture (ScreenCaptureFactory/jm_getInstance))
    (put this :f_basicMotionGesturesHandler (BasicMotionGesturesHandler/jm_getInstance))
    (put this :f_gameKeyEventHandler (GameKeyEventHandler/jm_getInstance))
    
    
    (put this :f_progressPaintable (ProgressCanvasFactory/jm_getLazyInstance))
    
    (put this :f_gameCanvasStartListener (NullDemoPaintable/jstatic_NULL_DEMO_PAINTABLE))
    (put this :f_rawGameInputProcessor (GameCanvasInputProcessor/jnew_1 this))
    (put this :f_rawInputProcessor (FormInputProcessor/jnew_1 this))
    (put this :f_inputProcessor (JR/invoke this :jm_getRawGameInputProcessor))
    (put this :f_YIELD_SLEEP 100)
        (set (this :f_highScoresHelper) (JR/invoke _highScoresFactoryInterface :jm_createHighScoresHelper))
        (set (this :f_gameInitializationInterfaceFactoryInterface) _gameInitializationInterfaceFactoryInterface)
        (JR/invoke this :jm_init _gameLayerManager _buffered)
        (set (this :f_highScoresFactoryInterface) _highScoresFactoryInterface)
        (if (or (= (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getGameType) ((this :f_gameTypeFactory) :f_BOT)) (= (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getGameType) ((this :f_gameTypeFactory) :f_NONE)))
            (do
            (set (this :f_gameBehavior) (DemoGameBehavior/jm_getInstance))
            (set (this :f_menuBehavior) (BaseMenuBehavior/jm_getInstance)))
            (do
            (set (this :f_gameBehavior) (BaseGameBehavior/jm_getInstance))
            (set (this :f_menuBehavior) (JR/invoke this :jm_getInGameMenuBehavior))))
        (JR/invoke this :jm_initPopupMenu)
        (JR/invoke this :jm_initMenu)
        (JR/invoke this :jm_initSpecialPaint)
        (JR/invoke (DisplayChangeEventHandler/jm_getInstance) :jm_addListenerInterface this)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (try
            (do
            (var _font (JR/invoke _graphics :jm_getFont))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_START)) :jm_append ((this :f_canvasStrings) :f_FD_WIDTH)) :jm_appendint (MyFontProcessor/jm_defaultCharWidth _font)) :jm_append ((this :f_canvasStrings) :f_FD_HEIGHT)) :jm_appendint (JR/invoke _font :jm_getHeight)) :jm_toString) this ((this :f_canvasStrings) :f_UPDATE_MEASUREMENT))
            (set (this :f_fontHeightP) (JR/invoke _font :jm_getHeight))
            (JR/invoke (this :f_myFormUtil) :jm_updateMeasurement _graphics)
            (var _popupMenuRectangle (JR/invoke (this :f_myFormUtil) :jm_getPopupMenuRectangle))
            (var _basicPopupMenuPaintable (JR/invoke this :jm_getOpenMenuPaintable))
            (JR/invoke _basicPopupMenuPaintable :jm_init _popupMenuRectangle)
            (if (not= (JR/invoke this :jm_getPopupMenuInputProcessor) (NoMenuInputProcessor/jm_getInstance))
                (do
                (var _popupMenuInputProcessor (JR/invoke this :jm_getPopupMenuInputProcessor))
                (JR/invoke _popupMenuInputProcessor :jm_init _popupMenuRectangle)))
            (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_canvasStrings) :f_ON_DISPLAY_CHANGE_EVENT) _e))))))
    
(set jm_getInGameMenuBehavior (fn jm_getInGameMenuBehavior [this]
        (InGameMenuBehavior/jm_getInstance)))
    
(set jm_setCurrentThread (fn jm_setCurrentThread [this]
        (if (J2MEUtil/jm_isHTML)
            (do
            (JR/invokeFrom RunnableCanvas/jproto this :jm_setCurrentThreadFake))
            (do
            (JR/invokeFrom RunnableCanvas/jproto this :jm_setCurrentThread)))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onDisplayChangeEvent (fn jm_onDisplayChangeEvent [this _displayChangeEvent]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_START)) :jm_append (JR/invoke (DisplayInfoSingleton/jm_getInstance) :jm_toString)) :jm_toString) this ((this :f_canvasStrings) :f_UPDATE_MEASUREMENT))
            (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))
            (JR/invoke (this :f_menuBehavior) :jm_onDisplayChangeEvent this _displayChangeEvent))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_canvasStrings) :f_ON_DISPLAY_CHANGE_EVENT) _e))))))
    
(set jm_updateMenuFromEvent (fn jm_updateMenuFromEvent [this _displayChangeEvent]
        (var _formType (JR/invoke (FormTypeFactory/jm_getInstance) :jm_getFormType))
        (var _rectangle (JR/invoke (this :f_formUtil) :jm_createFormRectangle))
        (JR/invoke (this :f_menuForm) :jm_init _rectangle _formType)
        (if (not= (this :f_currentTouchInputFactory) (NoButtonsTouchInputFactory/jm_getInstance))
            (do
            (JR/invoke (this :f_touchButtonFactory) :jm_toggle (JR/invoke this :jm_isPaused) (JR/invoke (this :f_currentTouchInputFactory) :jm_getList))))
        (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))))
    
(set jm_processSleep (fn jm_processSleep [this]
        (JR/invokeFrom RunnableCanvas/jproto this :jm_processSleep)
        (if (AllBinaryMediaManager/jm_update)
            (do
            (if (not (JR/invoke (this :f_primaryPlayerQueue) :jm_process))
                (do
                (JR/invoke (this :f_secondaryPlayerQueue) :jm_process)))))
        (if (not= (JR/invoke (this :f_menuInputProcessor) :jm_processInputList) (JR/i32 (- 1)))
            (do
            (JR/invoke (this :f_runnableCanvasRefreshHelper) :jm_process)))))
    
(set jm_initPopupMenu (fn jm_initPopupMenu [this]
        (if (= (this :f_popupMenuInputProcessor) (NoMenuInputProcessor/jm_getInstance))
            (do
            (var _features (Features/jm_getInstance))
            (var _popupMenuRectangle (JR/invoke (this :f_myFormUtil) :jm_getPopupMenuRectangle))
            (if (JR/invoke _features :jm_isFeature ((this :f_touchFeatureFactory) :f_TOUCH_ENABLED))
                (do
                (JR/invoke this :jm_setOpenMenuPaintable (BasicPopupMenuPaintable/jnew_3 _popupMenuRectangle (JR/invoke (this :f_gameLayerManager) :jm_getBackgroundBasicColor) (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor)))
                (JR/invoke this :jm_setPopupMenuInputProcessor (PopupMenuInputProcessor/jnew_4 (BasicArrayListD/jnew_0) (JR/i32 (- 1)) this _popupMenuRectangle)))))
            (do
            nil))))
    
(set jm_initMenu (fn jm_initMenu [this]
        (try
            (do
            (JR/invoke (this :f_menuBehavior) :jm_initMenu this))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "initMenu" _e))))))
    
(set jm_initMenu2 (fn jm_initMenu2 [this]
        (JR/invoke this :jm_closeMenu)
        (var _formType (JR/invoke (FormTypeFactory/jm_getInstance) :jm_getFormType))
        (var _gameLimitedCommandTextItemArrayFactory (GameLimitedCommandTextItemArrayFactory/jm_getInstance))
        (var _commandTextItemArrayFactory (JR/invoke _gameLimitedCommandTextItemArrayFactory :jm_getCommandTextItemArrayFactory))
        (var _items (JR/invoke _commandTextItemArrayFactory :jm_getInstance (JR/invoke this :jm_getCommandStack) (JR/invoke (this :f_gameLayerManager) :jm_getBackgroundBasicColor) (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor)))
        (var _rectangle (JR/invoke (this :f_formUtil) :jm_createFormRectangle))
        (JR/invoke this :jm_setMenuForm (CommandCurrentSelectionFormFactory/jm_getInstance ((StringUtil/jm_getInstance) :f_EMPTY_STRING) _items _rectangle _formType 25 false (JR/invoke (this :f_gameLayerManager) :jm_getBackgroundBasicColor) (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor)))
        (var _scrollSelectionForm (JR/invoke this :jm_getMenuForm))
        (var _features (Features/jm_getInstance))
        (if (JR/invoke _features :jm_isFeature ((this :f_touchFeatureFactory) :f_TOUCH_ENABLED))
            (do
            (set (this :f_mainMenuInputProcessor) (PopupCommandFormInputProcessor/jnew_5 (BasicArrayListD/jnew_0) (JR/i32 (- 1)) this _scrollSelectionForm (JR/invoke this :jm_getPopupMenuInputProcessor))))
            (do
            nil))
        (JR/invoke this :jm_setMenuInputProcessor (JR/invoke this :jm_getPopupMenuInputProcessor))
        (if (not= _scrollSelectionForm (ScrollSelectionFormNoneFactory/jm_getInstance))
            (do
            (JR/invoke this :jm_setFormPaintable (FormPaintable/jnew_1 _scrollSelectionForm)))
            (do
            nil))
        (JR/invoke this :jm_closeMenu)))
    
(set jm_updateMenu (fn jm_updateMenu [this]
        (try
            (do
            (JR/invoke (this :f_menuBehavior) :jm_updateMenu this))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "initMenu" _e))))))
    
(set jm_updateMenu2 (fn jm_updateMenu2 [this]
        (var _scrollSelectionForm (JR/invoke this :jm_getMenuForm))
        (JR/invoke _scrollSelectionForm :jm_deleteAll)
        (var _gameLimitedCommandTextItemArrayFactory (GameLimitedCommandTextItemArrayFactory/jm_getInstance))
        (var _commandTextItemArrayFactory (JR/invoke _gameLimitedCommandTextItemArrayFactory :jm_getCommandTextItemArrayFactory))
        (var _items (JR/invoke _commandTextItemArrayFactory :jm_getInstance (JR/invoke this :jm_getCommandStack) (JR/invoke (this :f_gameLayerManager) :jm_getBackgroundBasicColor) (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor)))
        (var _size (length _items))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke _scrollSelectionForm :jm_append (_items _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _formType (JR/invoke (FormTypeFactory/jm_getInstance) :jm_getFormType))
        (var _rectangle (JR/invoke (this :f_formUtil) :jm_createFormRectangle))
        (JR/invoke _scrollSelectionForm :jm_init _rectangle _formType)))
    
(set jm_pause (fn jm_pause [this]
        (JR/invoke (this :f_gameBehavior) :jm_pause this)
        (JR/invoke this :jm_closeMenu)
        (JR/invokeFrom RunnableCanvas/jproto this :jm_pause)
        (JR/invoke (this :f_touchButtonFactory) :jm_toggle (JR/invoke this :jm_isPaused) (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
        (JR/invoke (this :f_tsUtil) :jm_gc)))
    
(set jm_unPause (fn jm_unPause [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_gameStrings) :f_UNPAUSE))
        (JR/invoke this :jm_closeMenu)
        (JR/invoke (this :f_tsUtil) :jm_gc)
        (JR/invokeFrom RunnableCanvas/jproto this :jm_unPause)
        (JR/invoke (this :f_touchButtonFactory) :jm_toggle (JR/invoke this :jm_isPaused) (JR/invoke (BasicArrayListUtil/jm_getInstance) :jm_getImmutableInstance))
        (JR/invoke (this :f_gameBehavior) :jm_unPause this)))
    
(set jm_isPausable (fn jm_isPausable [this]
        (if (= (JR/invoke (CurrentDisplayableFactory/jm_getInstance) :jm_getUsedRunnable) (NullWaitGameRunnable/jm_getInstance))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_popupMenu (fn jm_popupMenu [this]
        (JR/invoke (this :f_menuBehavior) :jm_popupMenu this)))
    
(set jm_popupMenu2 (fn jm_popupMenu2 [this]
        (JR/invoke (this :f_primaryPlayerQueue) :jm_add (SelectSound/jm_getInstance))
        (JR/invoke this :jm_setMenuPaintable (JR/invoke this :jm_getFormPaintable))
        (JR/invoke this :jm_setMenuInputProcessor (this :f_mainMenuInputProcessor))
        (JR/invoke (this :f_basicMotionGesturesHandler) :jm_addListenerInterface (this :f_mainMenuInputProcessor))
        (JR/invoke (this :f_gameKeyEventHandler) :jm_addListener (this :f_mainMenuInputProcessor))))
    
(set jm_toggleMenu (fn jm_toggleMenu [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_gameStrings) :f_TOGGLE_MENU))
        (if (= (JR/invoke this :jm_getMenuPaintable) (JR/invoke this :jm_getOpenMenuPaintable))
            (do
            (JR/invoke this :jm_pause)
            (JR/invoke this :jm_updateMenu)
            (JR/invoke this :jm_popupMenu))
            (if (= (JR/invoke this :jm_getMenuPaintable) (JR/invoke this :jm_getFormPaintable))
            (do
            (JR/invoke (this :f_primaryPlayerQueue) :jm_add (SelectSound/jm_getInstance))
            (JR/invoke this :jm_unPause))))))
    
(set jm_closeMenu (fn jm_closeMenu [this]
        (JR/invoke (this :f_menuBehavior) :jm_closeMenu this)))
    
(set jm_closeMenu2 (fn jm_closeMenu2 [this]
        (JR/invoke this :jm_setMenuPaintable (JR/invoke this :jm_getOpenMenuPaintable))
        (JR/invoke (this :f_basicMotionGesturesHandler) :jm_removeListener (this :f_mainMenuInputProcessor))
        (JR/invoke (this :f_gameKeyEventHandler) :jm_removeListener (this :f_mainMenuInputProcessor))
        (JR/invoke this :jm_setMenuInputProcessor (JR/invoke this :jm_getPopupMenuInputProcessor))))
    
(set jm_open (fn jm_open [this]
        (JR/invoke (this :f_basicMotionGesturesHandler) :jm_addListenerInterface (this :f_menuInputProcessor))
        (JR/invoke (this :f_gameKeyEventHandler) :jm_addListener (this :f_menuInputProcessor))))
    
(set jm_close (fn jm_close [this]
        (JR/invoke (this :f_basicMotionGesturesHandler) :jm_removeListener (this :f_menuInputProcessor))
        (JR/invoke (this :f_gameKeyEventHandler) :jm_removeListener (this :f_menuInputProcessor))
        (JR/invoke (this :f_primaryPlayerQueue) :jm_clear)
        (JR/invoke (this :f_secondaryPlayerQueue) :jm_clear)))
    
(set jm_processorInit (fn jm_processorInit [this]
        (JR/invoke this :jm_setMainStateProcessor (Processor/jm_getInstance))
        (JR/invoke this :jm_setProcessGameProcessorInit)))
    
(set jm_setProcessGameProcessorInit (fn jm_setProcessGameProcessorInit [this]
        (JR/invoke this :jm_setProcessGameProcessor (GameProcessor/jnew_1 this))))
    
(set jm_initSpecialPaint (fn jm_initSpecialPaint [this]
        (JR/invoke (this :f_menuBehavior) :jm_initSpecialPaint this)))
    
(set jm_init (fn jm_init [this _gameLayerManager _buffered]
        (JR/invoke (this :f_gameStateTimeHelper) :jm_setStartTimeTNT)
        (JR/invoke this :jm_setHighScoreSubmitted false)
        (JR/invoke this :jm_setLayerManager _gameLayerManager)
        (if (not _buffered)
            (do
            (var _BUFF_MESSAGE "XXX Not Buffering Causes Concurrency Issues XXX")
            (JR/invoke (this :f_logUtil) :jm_putF _BUFF_MESSAGE this ((this :f_commonStrings) :f_CONSTRUCTOR)))
            (do
            (error (JR/newException "Exception" "Buffering is disabled"))))
        (JR/invoke this :jm_setGameInputProcessor (Processor/jm_getInstance))
        (var _features (Features/jm_getInstance))
        (if (JR/invoke _features :jm_isFeature ((GameFeatureFactory/jm_getInstance) :f_CHEATING))
            (do
            (set (this :f_isCheating) true)
            (set (this :f_cheatProcessor) (CheatGameInputProcessor/jnew_1 this))
            (JR/invoke (this :f_gameKeyEventHandler) :jm_addListener (this :f_cheatProcessor)))
            (do
            (set (this :f_isCheating) false)
            (set (this :f_cheatProcessor) (NoPlayerGameInput/jm_getInstance))))
        (set (this :f_realEndGameProcessor) (EndGameProcessor/jnew_1 this))
        (JR/invoke this :jm_setEndGameProcessor (Processor/jm_getInstance))
        (set (this :f_realStartIntermissionProcessor) (StartIntermissionProcessor/jnew_1 this))
        (set (this :f_startIntermissionProcessor) (Processor/jm_getInstance))
        (JR/invoke this :jm_setEndGameStatePaintable (EndGamePaintable/jnew_1 this))
        (JR/invoke this :jm_setEndGamePaintable (NullPaintable/jm_getInstance))
        (JR/invoke this :jm_setIntermissionPaintable (NullPaintable/jm_getInstance))
        (JR/invoke (JR/invoke this :jm_getStartIntermissionInterface) :jm_setListener this)))
    
(set jm_notifyIntermission (fn jm_notifyIntermission [this _enable]
        (if _enable
            (do
            (set (this :f_startIntermissionProcessor) (this :f_realStartIntermissionProcessor)))
            (do
            (set (this :f_startIntermissionProcessor) (Processor/jm_getInstance))))
        (if _enable
            (do
            (JR/invoke this :jm_setIntermissionPaintable (JR/invoke this :jm_getStartIntermissionPaintable)))
            (do
            (JR/invoke this :jm_setIntermissionPaintable (NullPaintable/jm_getInstance))))))
    
(set jm_mediaInit (fn jm_mediaInit [this]
        (ForcedLogUtil/jm_log ((this :f_commonStrings) :f_NOT_IMPLEMENTED) this)))
    
(set jm_initConfigurable (fn jm_initConfigurable [this _abeClientInformation]
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (JR/invoke _progressCanvas :jm_addNormalPortion 50 "Setting Configurables")
        (JR/invoke (GameInitializationUtil/jm_getInstance) :jm_initGame _abeClientInformation this (this :f_gameInitializationInterfaceFactoryInterface))
        (var _gameFeatureFactory (GameFeatureFactory/jm_getInstance))
        (var _changedGameFeatureListener (ChangedGameFeatureListener/jm_getInstance))
        (if (JR/invoke _changedGameFeatureListener :jm_isChangedFeature (_gameFeatureFactory :f_SOUND))
            (do
            (var _features (Features/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Sound Changing To: ") :jm_appendboolean (JR/invoke _features :jm_isFeature (_gameFeatureFactory :f_SOUND))) :jm_toString) this "initConfigurable")
            (JR/invoke this :jm_mediaInit)
            (JR/invoke _changedGameFeatureListener :jm_remove (_gameFeatureFactory :f_SOUND))))
        (var _sensorFeatureFactory (SensorFeatureFactory/jm_getInstance))
        (if (or (or (JR/invoke _changedGameFeatureListener :jm_isChangedFeature (_sensorFeatureFactory :f_ORIENTATION_SENSORS)) (JR/invoke _changedGameFeatureListener :jm_isChangedFeature (_sensorFeatureFactory :f_NO_ORIENTATION))) (JR/invoke _changedGameFeatureListener :jm_isChangedFeature (_sensorFeatureFactory :f_SIMULATED_ORIENTATION_SENSORS)))
            (do
            (JR/invoke _changedGameFeatureListener :jm_remove (_sensorFeatureFactory :f_NO_ORIENTATION))
            (JR/invoke _changedGameFeatureListener :jm_remove (_sensorFeatureFactory :f_ORIENTATION_SENSORS))
            (JR/invoke _changedGameFeatureListener :jm_remove (_sensorFeatureFactory :f_SIMULATED_ORIENTATION_SENSORS))))
        (var _resourceLoadingLevelFactory (ResourceLoadingLevelFactory/jm_getInstance))
        (JR/invoke this :jm_loadResourceLoadingLevel (_resourceLoadingLevelFactory :f_LOAD_GAME))))
    
(set jm_initApp (fn jm_initApp [this _abeClientInformation]
        (JR/invoke this :jm_initConfigurable _abeClientInformation)
        (JR/invoke this :jm_processorInit)
        (JR/invoke (this :f_sensorGameUpdateProcessor) :jm_process (this :f_gameLayerManager))
        (JR/invoke (this :f_sensorGameUpdateProcessor) :jm_sendNotifications (this :f_gameLayerManager))
        (JR/invoke this :jm_initTouch)))
    
(set jm_initTouch (fn jm_initTouch [this]
        (var _gameInitializedEvent ((GameInitializationUtil/jm_getInstance) :f_EVENT))
        (var _resourceLoadingLevelFactory (ResourceLoadingLevelFactory/jm_getInstance))
        (JR/invoke _gameInitializedEvent :jm_setResourceLoadingLevel (_resourceLoadingLevelFactory :f_LOAD_TOUCH))
        (JR/invoke (GameInitializedEventHandler/jm_getInstance) :jm_fireEvent _gameInitializedEvent)
        (JR/invoke (this :f_touchButtonFactory) :jm_defaultList)
        (JR/invoke this :jm_updateTouch)
        (JR/invoke this :jm_postInitTouch)))
    
(set jm_updateCurrentTouchInputFactory (fn jm_updateCurrentTouchInputFactory [this _nextTouchInput]
        (if (not= _nextTouchInput (this :f_currentTouchInputFactory))
            (do
            (set (this :f_currentTouchInputFactory) _nextTouchInput)
            (PreLogUtil/jm_put (JR/invoke (this :f_currentTouchInputFactory) :jm_toString) this ((this :f_gameInputStrings) :f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY))
            (JR/invoke (this :f_touchButtonFactory) :jm_toggle (JR/invoke this :jm_isPaused) (JR/invoke (this :f_currentTouchInputFactory) :jm_getList))))))
    
(set jm_updateTouch (fn jm_updateTouch [this]
        (JR/invoke (this :f_gameBehavior) :jm_updateTouch this)))
    
(set jm_updateTouch2 (fn jm_updateTouch2 [this]
        (var _features (Features/jm_getInstance))
        (if (JR/invoke _features :jm_isFeature ((this :f_touchFeatureFactory) :f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))
            (do
            (if (= (JR/i32 (- (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getCurrentLevel) (JR/invoke this :jm_getStartLevel))) 1)
                (do
                (JR/invoke this :jm_setTouchPaintableP (NullPaintable/jm_getInstance))))))))
    
(set jm_postInitTouch (fn jm_postInitTouch [this]
        (JR/invoke this :jm_setTouchButtonsPaintable (TouchButtonsPaintableFactory/jm_getInstance (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor)))
        (JR/invoke this :jm_updateScreenButtonPaintable)))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
        (JR/invoke this :jm_removeAllCommands)
        (JR/invoke this :jm_addCommands)
        (JR/invoke this :jm_setCommandListener _cmdListener)))
    
(set jm_addCommands (fn jm_addCommands [this]
        (var _gameCommandsFactory (GameCommandsFactory/jm_getInstance))
        (var _myCommandsFactory (MyCommandsFactory/jm_getInstance))
        (if (not= (DebugFactory/jm_getInstance) (NoDebug/jm_getInstance))
            (do
            (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_START_TRACE))))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_RESTART_COMMAND))
        (JR/invoke this :jm_addCommand (_myCommandsFactory :f_PAUSE_COMMAND))
        (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_QUIT_COMMAND))
        (var _isOverScan (JR/invoke (JR/invoke (OperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance) :jm_isOverScan))
        (if (J2MEUtil/jm_isHTML)
            (do
            nil)
            (if (SWTUtil/jstatic_isSWT)
            (do
            nil)
            (if (not _isOverScan)
            (do
            (if (and (JR/invoke (TouchScreenFactory/jm_getInstance) :jm_isTouch) (JR/invoke (InGameFeatures/jnew_0) :jm_isAny))
                (do
                (JR/invoke this :jm_addCommand (InGameOptionsForm/jstatic_DISPLAY))))
            (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_SAVE))
            (JR/invoke this :jm_addCommand (_gameCommandsFactory :f_DISPLAY_LOAD_FORM))))))))
    
(set jm_itemStateChanged (fn jm_itemStateChanged [this _item]
        (try
            (do
            (var _itemLabel (JR/invoke _item :jm_getLabel))
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonLabels) :f_ITEM_LABEL)) :jm_append _itemLabel) :jm_toString) this "itemStateChanged")
            (if (JR/instanceOf _item "ChoiceGroup")
                (do
                (var _gameFeatureUtil (GameFeatureUtil/jm_getInstance))
                (if (JR/invoke _gameFeatureUtil :jm_isExclusive _itemLabel)
                    (do
                    (JR/invoke _gameFeatureUtil :jm_updateExclusiveForChoiceGroup _item))
                    (do
                    (JR/invoke _gameFeatureUtil :jm_updateMultiple _item)))))
            (JR/invoke (this :f_sensorGameUpdateProcessor) :jm_process (this :f_gameLayerManager))
            (JR/invoke this :jm_updateTouch)
            (JR/invoke this :jm_updateScreenButtonPaintable)
            (JR/invoke (this :f_sensorGameUpdateProcessor) :jm_sendNotifications (this :f_gameLayerManager)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "itemStateChanged" _e))))))
    
(set jm_updateScreenButtonPaintable (fn jm_updateScreenButtonPaintable [this]
        (JR/invoke (this :f_gameBehavior) :jm_updateScreenButtonPaintable this)))
    
(set jm_updateScreenButtonPaintable2 (fn jm_updateScreenButtonPaintable2 [this]
        (var _features (Features/jm_getInstance))
        (if (JR/invoke _features :jm_isFeature ((this :f_touchFeatureFactory) :f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))
            (do
            (JR/invoke this :jm_setTouchPaintableP (JR/invoke this :jm_getTouchButtonsPaintable))
            (JR/invoke this :jm_setStartLevel (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getCurrentLevel)))
            (if (JR/invoke _features :jm_isFeature ((this :f_touchFeatureFactory) :f_SHOW_SCREEN_BUTTONS))
            (do
            (JR/invoke this :jm_setTouchPaintableP (JR/invoke this :jm_getTouchButtonsPaintable)))
            (if (JR/invoke _features :jm_isFeature ((this :f_touchFeatureFactory) :f_HIDE_SCREEN_BUTTONS))
            (do
            (JR/invoke this :jm_setTouchPaintableP (NullPaintable/jm_getInstance)))
            (do
            (JR/invoke this :jm_setTouchPaintableP (NullPaintable/jm_getInstance))))))))
    
(set jm_getLayerManager (fn jm_getLayerManager [this]
        (this :f_gameLayerManager)))
    
(set jm_setLayerManager (fn jm_setLayerManager [this _layerManager]
        (set (this :f_gameLayerManager) _layerManager)))
    
(set jm_isGameOver (fn jm_isGameOver [this]
        (this :f_gameOver)))
    
(set jm_setGameOver (fn jm_setGameOver [this _gameOver]
        (set (this :f_gameOver) _gameOver)))
    
(set jm_processGameOver (fn jm_processGameOver [this]
        (PreLogUtil/jm_put ((this :f_commonStrings) :f_START) this ((this :f_gameStrings) :f_SET_GAME_OVER))
        (JR/invoke this :jm_setGameOver true)
        (JR/invoke this :jm_removePauseCommand)
        (JR/invoke this :jm_setGameState ((this :f_gameStateFactory) :f_SHOW_END_RESULT_GAME_STATE))
        (JR/invoke this :jm_setEndGamePaintable (JR/invoke this :jm_getEndGameStatePaintable))))
    
(set jm_isHighScoreSubmitted (fn jm_isHighScoreSubmitted [this]
        (this :f_highScoreSubmitted)))
    
(set jm_setHighScoreSubmitted (fn jm_setHighScoreSubmitted [this _highScoreSubmitted]
        (set (this :f_highScoreSubmitted) _highScoreSubmitted)
        (if _highScoreSubmitted
            (do
            (JR/invoke (this :f_highScoresHelper) :jm_setSelectedHighScores (NullHighScoresSingletonFactory/jm_getInstance))))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "isHighScoreSubmitted: ") :jm_appendboolean _highScoreSubmitted) :jm_toString) this "setHighScoreSubmitted")))
    
(set jm_getGameState (fn jm_getGameState [this]
        (this :f_gameState)))
    
(set jm_setGameState (fn jm_setGameState [this _gameState]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_gameStrings) :f_GAME_STATE)) :jm_append (JR/toString (this :f_stringUtil))) :jm_toString) this ((this :f_gameStrings) :f_SET_GAME_STATE))
        (set (this :f_gameState) _gameState)
        (JR/invoke (this :f_gameStateTimeHelper) :jm_setStartTimeTNT)
        (JR/invoke this :jm_updateEndGameProcessor)
        (JR/invoke this :jm_updateGameKeyEventProcessor)
        (JR/invoke (this :f_gameBehavior) :jm_setGameState this)))
    
(set jm_updateGameState (fn jm_updateGameState [this]
        (var _gameAdState (JR/invoke (this :f_gameAdStateFactory) :jm_getCurrentInstance))
        (JR/invoke _gameAdState :jm_processAdState (this :f_gameState) (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getGameType))
        (if (not= (this :f_gameState) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE))
            (do
            (JR/invoke _gameAdState :jm_processPageAdState)))))
    
(set jm_updateGameKeyEventProcessor (fn jm_updateGameKeyEventProcessor [this]
        (if (or (not= (JR/invoke this :jm_getGameState) ((this :f_gameStateFactory) :f_PLAYING_GAME_STATE)) (this :f_isCheating))
            (do
            nil)
            (do
            nil))))
    
(set jm_removeAllGameKeyInputListenersOnBuild (fn jm_removeAllGameKeyInputListenersOnBuild [this]
        (JR/invoke this :jm_removeAllGameKeyInputListeners)))
    
(set jm_removeAllGameKeyInputListeners (fn jm_removeAllGameKeyInputListeners [this]
        (JR/invoke (this :f_gameBehavior) :jm_removeAllGameKeyInputListeners this)))
    
(set jm_removeAllGameKeyInputListeners2 (fn jm_removeAllGameKeyInputListeners2 [this]
        (JR/invoke (this :f_logUtil) :jm_putF "Remove PlayerInput Listeners" this "removeAllGameKeyInputListeners")
        (do
            (var _index (JR/i32 (- (JR/invoke (this :f_localPlayerGameInputList) :jm_size) 1)))
            (while (>= _index 0)
                (do
            (var _playerGameInput (JR/invoke (this :f_localPlayerGameInputList) :jm_get _index))
            (JR/invoke this :jm_removeKeyInputListener _playerGameInput)
            (JR/invoke _playerGameInput :jm_removeNonAIInputGameKeyEvents))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_removeKeyInputListener (fn jm_removeKeyInputListener [this _playerGameInput]
        (JR/invoke (this :f_gameKeyEventHandler) :jm_removeListener _playerGameInput)))
    
(set jm_updateEndGameProcessor (fn jm_updateEndGameProcessor [this]
        (JR/invoke (this :f_gameBehavior) :jm_updateEndGameProcessor this)))
    
(set jm_updateEndGameProcessor2 (fn jm_updateEndGameProcessor2 [this]
        (if (or (= (JR/invoke this :jm_getGameState) ((this :f_gameStateFactory) :f_SHOW_END_RESULT_GAME_STATE)) (= (JR/invoke this :jm_getGameState) ((this :f_gameStateFactory) :f_SHOW_HIGH_SCORE_GAME_STATE)))
            (do
            (JR/invoke this :jm_setEndGameProcessor (this :f_realEndGameProcessor)))
            (do
            (JR/invoke this :jm_setEndGameProcessor (Processor/jm_getInstance))))))
    
(set jm_buildGameInit (fn jm_buildGameInit [this _isPortion]
    nil))
    
(set jm_cleanupGame (fn jm_cleanupGame [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CLEANUP))
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (JR/invoke _progressCanvas :jm_addNormalPortion 10 "Cleaning Up")
        (JR/invoke (this :f_primaryPlayerQueue) :jm_clear)
        (JR/invoke (this :f_secondaryPlayerQueue) :jm_clear)
        (JR/invoke (GameLevelDisplayChangeEventListenersFactory/jm_getInstance) :jm_clear)))
    
(set jm_loadResourceLoadingLevel (fn jm_loadResourceLoadingLevel [this _resourceLoadingLevel]
        (var _gameInitializedEvent ((GameInitializationUtil/jm_getInstance) :f_EVENT))
        (JR/invoke _gameInitializedEvent :jm_setResourceLoadingLevel _resourceLoadingLevel)
        (JR/invoke (GameInitializedEventHandler/jm_getInstance) :jm_fireEvent _gameInitializedEvent)))
    
(set jm_loadResources (fn jm_loadResources [this _level]
        (var _gameInitializedEvent ((GameInitializationUtil/jm_getInstance) :f_EVENT))
        (JR/invoke _gameInitializedEvent :jm_setLevel _level)
        (JR/invoke (GameInitializedEventHandler/jm_getInstance) :jm_fireEvent _gameInitializedEvent)))
    
(set jm_updateColor (fn jm_updateColor [this]
    nil))
    
(set jm_buildGame (fn jm_buildGame [this _portion]
        (JR/invoke (this :f_screenCapture) :jm_endRecording)
        (JR/invoke (this :f_screenCapture) :jm_startRecording)
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (var _features (Features/jm_getInstance))
        (JR/invoke _progressCanvas :jm_addNormalPortion _portion "Generic Build")
        (JR/invoke this :jm_removeAllGameKeyInputListenersOnBuild)
        (JR/invoke this :jm_updateTouch)
        (JR/invoke _progressCanvas :jm_addNormalPortion _portion "High Scores")
        (JR/invoke (this :f_highScoresFactoryInterface) :jm_fetchHighScores (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) (this :f_highScoresHelper))
        (JR/invoke this :jm_setHighScoresPaintable (NullPaintable/jm_getInstance))
        (JR/invoke _progressCanvas :jm_addNormalPortion _portion "Finishing.")
        (JR/invoke (JR/invoke this :jm_getEndGameInfoP) :jm_update (JR/invoke (JR/invoke this :jm_getLayerManager) :jm_getGameInfo) this)
        (set (this :f_isSingleKeyRepeatableProcessing) (JR/invoke _features :jm_isFeature ((InputFeatureFactory/jm_getInstance) :f_SINGLE_KEY_REPEAT_PRESS)))
        (JR/invoke this :jm_setGameOver false)
        (JR/invoke _progressCanvas :jm_addNormalPortion _portion "Finishing..")
        (JR/invoke this :jm_updateColor)
        (JR/invoke (JR/invoke this :jm_getStartIntermissionPaintable) :jm_update)
        (if (not (JR/invoke this :jm_isRunningInAnotherThread))
            (do
            (break)))
        (JR/invoke _progressCanvas :jm_addNormalPortion _portion "Finishing...")
        (if (or (JR/invoke this :jm_isMainCanvas) (not (JR/invoke this :jm_isInitialized)))
            (do
            (if (JR/invoke _features :jm_isFeature ((MainFeatureFactory/jm_getInstance) :f_LOAD_ONDEMAND))
                (do
                (if (not (nil? (JR/invoke this :jm_getCustomCommandListener)))
                    (do
                    (JR/invoke _progressCanvas :jm_end))))
                (do
                (JR/invoke _progressCanvas :jm_end)))
            (JR/invoke this :jm_setInitialized true)))
        (if (= (JR/invoke this :jm_getCustomCommandListener) (NullCommandListener/jstatic_NULL_COMMAND_LISTENER))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "Show Game Paintable in DemoCanvas Thread" this (this :f_BUILD_GAME))
            (JR/invoke (this :f_gameCanvasStartListener) :jm_showGamePaintable))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "No GameCanvasStartListener" this (this :f_BUILD_GAME))))
        (JR/invoke (this :f_colorFillPaintable) :jm_setBasicColorP (JR/invoke (this :f_gameLayerManager) :jm_getBackgroundBasicColor))
        (JR/invoke (this :f_gameBehavior) :jm_buildGame this)))
    
(set jm_buildGame2 (fn jm_buildGame2 [this]
        (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_gameInputStrings) :f_ENABLE_PLAYER_GAME_INPUTS)) :jm_appendint (JR/invoke (this :f_localPlayerGameInputList) :jm_size)) :jm_toString) this (this :f_BUILD_GAME))
        (var _playerGameInput nil)
        (do
            (var _index (JR/i32 (- (JR/invoke (this :f_localPlayerGameInputList) :jm_size) 1)))
            (while (>= _index 0)
                (do
            (set _playerGameInput (JR/invoke (this :f_localPlayerGameInputList) :jm_get _index))
            (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_gameInputStrings) :f_ENABLE_PLAYER_GAME_INPUT)) :jm_append (JR/invoke _playerGameInput :jm_toString)) :jm_toString) this (this :f_BUILD_GAME))
            (JR/invoke _playerGameInput :jm_removeNonAIInputGameKeyEvents)
            (JR/invoke this :jm_addKeyInputListener _playerGameInput))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_addKeyInputListener (fn jm_addKeyInputListener [this _playerGameInput]
        (JR/invoke (GameKeyEventHandler/jm_getInstance) :jm_addListenerForPlayer _playerGameInput (JR/invoke _playerGameInput :jm_getPlayerInputId))))
    
(set jm_setGameCanvasStartListener (fn jm_setGameCanvasStartListener [this _gameCanvasStartListener]
        (set (this :f_gameCanvasStartListener) _gameCanvasStartListener)))
    
(set jm_loadState (fn jm_loadState [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_LOAD))
        (var _hashtable (JR/invoke this :jm_getLoadStateHashtable))
        (if (and (not (nil? _hashtable)) (> (JR/invoke _hashtable :jm_size) 0))
            (do
            (var _levelAsString (JR/invoke _hashtable :jm_get (GameInfo/jstatic_LEVEL_NAME)))
            (var _level (JR/invoke _levelAsString :jm_intValue))
            (var _gameInfo (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo))
            (JR/invoke _gameInfo :jm_setCurrentLevel _level)))))
    
(set jm_getLoadStateHashtable (fn jm_getLoadStateHashtable [this]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonLabels) :f_START_LABEL)) :jm_append (JR/toString (this :f_stringUtil))) :jm_toString) this "getLoadStateHashtable")
        (this :f_hashtable)))
    
(set jm_setLoadStateHashtable (fn jm_setLoadStateHashtable [this _hashtable]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonLabels) :f_START_LABEL)) :jm_append (JR/toString (this :f_stringUtil))) :jm_toString) this "setLoadStateHashtable")
        (set (this :f_hashtable) _hashtable)))
    
(set jm_getCurrentStateHashtable (fn jm_getCurrentStateHashtable [this]
        (var _hashtable (JR/invoke (this :f_stdUtil) :jm_createHashtable))
        (var _level (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getCurrentLevel))
        (JR/invoke _hashtable :jm_put (JR/toString (GameInfo/jstatic_LEVEL_NAME)) (JR/str _level))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "End: ") :jm_append (JR/toString (this :f_stringUtil))) :jm_toString) this "getCurrentStateHashtable")
        _hashtable))
    
(set jm_paintGameOver (fn jm_paintGameOver [this _graphics]
        (ForcedLogUtil/jm_log ((this :f_commonStrings) :f_NOT_IMPLEMENTED) this)))
    
(set jm_draw (fn jm_draw [this _graphics]
        (JR/invoke (this :f_colorFillPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP _graphics (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor))
        (JR/invoke (this :f_gameSpecificPaintable) :jm_paint _graphics)))
    
(set jm_clear (fn jm_clear [this _graphics]
        (JR/invoke (this :f_colorFillPaintable) :jm_paint _graphics)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (JR/invoke (this :f_baseGameStatistics) :jm_nextRefresh)
        (JR/invoke this :jm_draw _graphics)
        (JR/invoke (this :f_menuPaintable) :jm_paint _graphics)
        (JR/invoke (this :f_progressPaintable) :jm_paint _graphics)))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
    nil))
    
(set jm_processEndLevelIntermissionGameState (fn jm_processEndLevelIntermissionGameState [this]
    nil))
    
(set jm_nonBotPaint (fn jm_nonBotPaint [this _graphics]
        (JR/invoke (this :f_endGamePaintable) :jm_paint _graphics)
        (JR/invoke (this :f_intermissionPaintable) :jm_paint _graphics)
        (JR/invoke this :jm_paintIntermission _graphics)
        (JR/invoke (this :f_touchPaintable) :jm_paint _graphics)))
    
(set jm_paintIntermission (fn jm_paintIntermission [this _graphics]
    nil))
    
(set jm_keyPressed (fn jm_keyPressed [this _keyCode]
        (JR/invoke this :jm_keyPressedByDevice _keyCode 0)))
    
(set jm_keyReleased (fn jm_keyReleased [this _keyCode]
        (JR/invoke this :jm_keyReleasedByDevice _keyCode 0)))
    
(set jm_keyRepeated (fn jm_keyRepeated [this _keyCode]
        (JR/invoke this :jm_keyRepeatedByDevice _keyCode 0)))
    
(set jm_keyPressedByDevice (fn jm_keyPressedByDevice [this _keyCode _deviceId]
        (JR/invoke (this :f_inputProcessor) :jm_keyPressedByDevice _keyCode _deviceId)))
    
(set jm_keyRepeatedByDevice (fn jm_keyRepeatedByDevice [this _keyCode _deviceId]
        (if (this :f_isSingleKeyRepeatableProcessing)
            (do
            (JR/invoke (this :f_inputProcessor) :jm_keyPressedByDevice _keyCode _deviceId)))))
    
(set jm_keyReleasedByDevice (fn jm_keyReleasedByDevice [this _keyCode _deviceId]
        (JR/invoke (this :f_inputProcessor) :jm_keyReleasedByDevice this _keyCode _deviceId)))
    
(set jm_handleRawKey (fn jm_handleRawKey [this _keyCode _deviceId _repeated]
    nil))
    
(set jm_endProgress (fn jm_endProgress [this _isProgress]
        (var _portion 30)
        (if (and _isProgress (JR/invoke this :jm_isMainCanvas))
            (do
            (var _myCommandsFactory (MyCommandsFactory/jm_getInstance))
            (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
            (JR/invoke _progressCanvas :jm_start)
            (JR/invoke (JR/invoke this :jm_getCustomCommandListener) :jm_commandAction (_myCommandsFactory :f_SET_DISPLAYABLE) _progressCanvas)
            (set _portion 4)))
        _portion))
    
(set jm_processPlayingGame (fn jm_processPlayingGame [this]
        (JR/invoke (this :f_cheatProcessor) :jm_update)
        (JR/invoke (JR/invoke (this :f_sensorGameUpdateProcessor) :jm_getInputSensor) :jm_update)
        (JR/invoke (this :f_gameInputProcessor) :jm_process)
        (JR/invoke (this :f_gameLayerManager) :jm_process)
        (JR/invoke (this :f_startIntermissionProcessor) :jm_process)))
    
(set jm_threadInit (fn jm_threadInit [this]
    nil))
    
(set jm_processGame (fn jm_processGame [this]
        (JR/invokeFrom RunnableCanvas/jproto this :jm_process)
        (if (AllBinaryMediaManager/jm_update)
            (do
            (if (not (JR/invoke (this :f_primaryPlayerQueue) :jm_process))
                (do
                (JR/invoke (this :f_secondaryPlayerQueue) :jm_process)))))
        (JR/invoke (this :f_mainStateProcessor) :jm_process)
        (JR/invoke (this :f_menuInputProcessor) :jm_processInputList)
        (JR/invoke (this :f_endGameProcessor) :jm_process)
        (JR/invoke (this :f_baseGameStatistics) :jm_nextFrame)))
    
(set jm_notifyDonePainting (fn jm_notifyDonePainting [this]
        (do
            (JR/invoke (this :f_threadObjectUtil) :jm_notifyObject this))))
    
(set jm_shouldWait (fn jm_shouldWait [this]
        (var _features (Features/jm_getInstance))
        (if (AndroidUtil/jm_isAndroid)
            (do
            nil)
            (if (JR/invoke _features :jm_isFeature ((this :f_openGLFeatureFactory) :f_OPENGL_2D))
            (do
            nil)
            (do
            (if (JR/invoke _features :jm_isDefault ((this :f_openGLFeatureFactory) :f_OPENGL))
                (do
                (var _openGLImageSpecificFactory (OpenGLImageSpecificFactory/jm_getInstance))
                (do
                    (while (_openGLImageSpecificFactory :f_updating)
                        (do
                    (Thread/jm_sleep (this :f_YIELD_SLEEP))))))))))))
    
(set jm_run (fn jm_run [this]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START_RUNNABLE) this ((this :f_commonStrings) :f_RUN))
            (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
            (JR/invoke _progressCanvas :jm_addNormalPortion 50 "Game Thread")
            (JR/invoke this :jm_setCurrentThread)
            (JR/invoke this :jm_setRunning true)
            (if (= (JR/invoke this :jm_getCustomCommandListener) (NullCommandListener/jstatic_NULL_COMMAND_LISTENER))
                (do
                (Thread/jm_sleep (this :f_YIELD_SLEEP))))
            (JR/invoke this :jm_shouldWait)
            (JR/invoke this :jm_threadInit)
            (if (= (JR/invoke this :jm_getCustomCommandListener) (NullCommandListener/jstatic_NULL_COMMAND_LISTENER))
                (do
                (Thread/jm_sleep (this :f_YIELD_SLEEP))))
            (JR/invoke this :jm_open)
            (var _gameAdState (JR/invoke (this :f_gameAdStateFactory) :jm_getCurrentInstance))
            (JR/invoke _gameAdState :jm_init)
            (JR/invoke _gameAdState :jm_setGameIsReady true)
            (JR/invoke (this :f_gameBehavior) :jm_run this)
            (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END_RUNNABLE) this ((this :f_commonStrings) :f_RUN)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_RUN) _e))))))
    
(set jm_run2 (fn jm_run2 [this]
        (var _features (Features/jm_getInstance))
        (if (or (JR/invoke _features :jm_isDefault ((this :f_openGLFeatureFactory) :f_OPENGL_AS_GAME_THREAD)) (J2MEUtil/jm_isHTML))
            (do
            (if (JR/invoke _features :jm_isDefault ((this :f_openGLFeatureFactory) :f_OPENGL_AS_GAME_THREAD))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke ((this :f_openGLFeatureFactory) :f_OPENGL_AS_GAME_THREAD) :jm_getName) this ((this :f_commonStrings) :f_RUN))))
            (if (J2MEUtil/jm_isHTML)
                (do
                (JR/invoke (this :f_logUtil) :jm_putF ((GraphicsStrings/jm_getInstance) :f_HTML) this ((this :f_commonStrings) :f_RUN))))
            (var _currentDisplayableFactory (CurrentDisplayableFactory/jm_getInstance))
            (JR/invoke _currentDisplayableFactory :jm_setRunnable (this :f_gameRunnable))
            (JR/invoke _currentDisplayableFactory :jm_setDisplayable this)
            (JR/invoke (OpenGLThreadUtil/jm_getInstance) :jm_onResume))
            (if (JR/invoke _features :jm_isDefault ((this :f_openGLFeatureFactory) :f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke ((this :f_openGLFeatureFactory) :f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) :jm_getName) this ((this :f_commonStrings) :f_RUN))
            (JR/invoke (OpenGLThreadUtil/jm_getInstance) :jm_onResume)
            (do
                (while (JR/invoke this :jm_isRunning)
                    (do
                (JR/invoke this :jm_run3))))
            (JR/invoke this :jm_end))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF "this thread" this ((this :f_commonStrings) :f_RUN))
            (do
                (while (JR/invoke this :jm_isRunning)
                    (do
                (JR/invoke this :jm_run3))))
            (JR/invoke this :jm_end))))))
    
(set jm_run3 (fn jm_run3 [this]
        (JR/invoke (this :f_loopTimeHelper) :jm_setStartTime (JR/invoke (this :f_gameTickTimeDelayHelper) :jm_setStartTime))
        (JR/invoke (this :f_gameTickDisplayInfoSingleton) :jm_update)
        (JR/invoke this :jm_processGame)
        (JR/invoke this :jm_processLoopSleep)))
    
(set jm_setRunning (fn jm_setRunning [this _running]
        (JR/invokeFrom RunnableCanvas/jproto this :jm_setRunning _running)
        (try
            (do
            (var _features (Features/jm_getInstance))
            (if _running
                (do
                nil)
                (do
                (if (or (JR/invoke _features :jm_isDefault ((this :f_openGLFeatureFactory) :f_OPENGL)) (SWTUtil/jstatic_isSWT))
                    (do
                    (if (not= (JR/invoke (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) :jm_getGameType) ((this :f_gameTypeFactory) :f_BOT))
                        (do
                        (var _currentDisplayableFactory (CurrentDisplayableFactory/jm_getInstance))
                        (JR/invoke _currentDisplayableFactory :jm_clearRunnable)))
                    (JR/invoke this :jm_end))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this (this :f_SET_RUNNING) _e))))))
    
(set jm_end (fn jm_end [this]
        (JR/invoke (this :f_screenCapture) :jm_endRecording)
        (JR/invoke (this :f_baseGameStatistics) :jm_add (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invoke (this :f_baseGameStatistics) :jm_toString)) :jm_append ((CommonSeps/jm_getInstance) :f_NEW_LINE)) :jm_toString))
        (JR/invoke (this :f_baseGameStatistics) :jm_init)
        (JR/invoke (this :f_gameKeyEventHandler) :jm_removeListener (this :f_cheatProcessor))
        (JR/invoke this :jm_close)
        (JR/invoke this :jm_removeAllGameKeyInputListeners)
        (JR/invoke this :jm_endGameThread)))
    
(set jm_endGameThread (fn jm_endGameThread [this]
        (JR/invoke (DisplayChangeEventHandler/jm_getInstance) :jm_removeListener this)
        (JR/invoke (GameLevelDisplayChangeEventListenersFactory/jm_getInstance) :jm_clear)
        (var _gameAdState (JR/invoke (this :f_gameAdStateFactory) :jm_getCurrentInstance))
        (JR/invoke _gameAdState :jm_notPlayingAdState)))
    
(set jm_createHighScore (fn jm_createHighScore [this _score]
        (var _gameInfo (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo))
        (HighScore/jnew_4 0 "NONE" (GameInfo/jnew_5 (JR/invoke _gameInfo :jm_getGameType) (JR/invoke _gameInfo :jm_getGameMode) ((PlayerTypesFactory/jm_getInstance) :f_PLAYER_TYPE_ONE) 0 0) _score)))
    
(set jm_setHighScore (fn jm_setHighScore [this _abeClientInformation _name _score _autoSubmit _isLast]
        (JR/invoke (this :f_gameBehavior) :jm_setHighScore _abeClientInformation this _name _score _autoSubmit _isLast)))
    
(set jm_setHighScore2 (fn jm_setHighScore2 [this _abeClientInformation _name _score _autoSubmit _isLast]
        (var _highScore (JR/invoke this :jm_createHighScore _score))
        (var _textBox (HighScoreTextBox/jnew_9 (this :f_highScoresFactoryInterface) (this :f_highScoresHelper) _abeClientInformation (JR/invoke (this :f_gameLayerManager) :jm_getGameInfo) (JR/invoke this :jm_getCustomCommandListener) _name _highScore (JR/invoke (this :f_gameLayerManager) :jm_getBackgroundBasicColor) (JR/invoke (this :f_gameLayerManager) :jm_getForegroundBasicColor)))
        (if _isLast
            (do
            (JR/invoke (JR/invoke this :jm_getCustomCommandListener) :jm_commandAction ((GameCommandsFactory/jm_getInstance) :f_SET_MENU_DISPLAYABLE) _textBox)))
        (if _autoSubmit
            (do
            (JR/invoke (SecondaryThreadPool/jm_getInstance) :jm_runTask (SaveHighScoreRunnable/jnew_2 _isLast _textBox))))))
    
(set jm_getGameStateTimeHelper (fn jm_getGameStateTimeHelper [this]
        (this :f_gameStateTimeHelper)))
    
(set jm_setInitialized (fn jm_setInitialized [this _initialized]
        (set (this :f_initialized) _initialized)))
    
(set jm_isInitialized (fn jm_isInitialized [this]
        (this :f_initialized)))
    
(set jm_getSourceId (fn jm_getSourceId [this]
        (jstatic_id)))
    
(set jm_setProgressPaintable (fn jm_setProgressPaintable [this _paintable]
        (set (this :f_progressPaintable) _paintable)))
    
(set jm_getStartIntermissionInterface (fn jm_getStartIntermissionInterface [this]
        (this :f_startIntermissionInterface)))
    
(set jm_getEndLevelIntermissionInterface (fn jm_getEndLevelIntermissionInterface [this]
        (this :f_endLevelIntermissionInterface)))
    
(set jm_setTouchPaintableP (fn jm_setTouchPaintableP [this _paintable]
        (set (this :f_touchPaintable) _paintable)))
    
(set jm_getTouchPaintableP (fn jm_getTouchPaintableP [this]
        (this :f_touchPaintable)))
    
(set jm_setEndGamePaintable (fn jm_setEndGamePaintable [this _endGamePaintable]
        (set (this :f_endGamePaintable) _endGamePaintable)))
    
(set jm_getEndGamePaintable (fn jm_getEndGamePaintable [this]
        (this :f_endGamePaintable)))
    
(set jm_setIntermissionPaintable (fn jm_setIntermissionPaintable [this _intermissionPaintable]
        (set (this :f_intermissionPaintable) _intermissionPaintable)))
    
(set jm_getIntermissionPaintable (fn jm_getIntermissionPaintable [this]
        (this :f_intermissionPaintable)))
    
(set jm_getEndGameInfoP (fn jm_getEndGameInfoP [this]
        (this :f_endGameInfo)))
    
(set jm_setHighScoresPaintable (fn jm_setHighScoresPaintable [this _highScoresPaintable]
        (set (this :f_highScoresPaintable) _highScoresPaintable)))
    
(set jm_getHighScoresPaintable (fn jm_getHighScoresPaintable [this]
        (this :f_highScoresPaintable)))
    
(set jm_getRealHighScoresPaintable (fn jm_getRealHighScoresPaintable [this]
        (this :f_realHighScoresPaintable)))
    
(set jm_clearPlayerGameInputList (fn jm_clearPlayerGameInputList [this]
        (var _playerGameInput nil)
        (do
            (var _index (JR/i32 (- (JR/invoke (this :f_localPlayerGameInputList) :jm_size) 1)))
            (while (>= _index 0)
                (do
            (set _playerGameInput (JR/invoke (this :f_localPlayerGameInputList) :jm_get _index))
            (JR/invoke (this :f_gameKeyEventHandler) :jm_removeListener _playerGameInput))
                (do (set _index (JR/i32 (- _index 1))))))
        (JR/invoke (this :f_localPlayerGameInputList) :jm_clear)))
    
(set jm_addPlayerGameInput (fn jm_addPlayerGameInput [this _playerGameInput]
        (JR/invoke (this :f_localPlayerGameInputList) :jm_add _playerGameInput)))
    
(set jm_setMenuInputProcessor (fn jm_setMenuInputProcessor [this _menuInputProcessor]
        (set (this :f_menuInputProcessor) _menuInputProcessor)))
    
(set jm_getMenuInputProcessor (fn jm_getMenuInputProcessor [this]
        (this :f_menuInputProcessor)))
    
(set jm_getMenuForm (fn jm_getMenuForm [this]
        (this :f_menuForm)))
    
(set jm_setMenuForm (fn jm_setMenuForm [this _menuForm]
        (set (this :f_menuForm) _menuForm)))
    
(set jm_getStartLevel (fn jm_getStartLevel [this]
        (this :f_startLevel)))
    
(set jm_setStartLevel (fn jm_setStartLevel [this _startLevel]
        (set (this :f_startLevel) _startLevel)))
    
(set jm_setTouchButtonsPaintable (fn jm_setTouchButtonsPaintable [this _touchButtonsPaintable]
        (set (this :f_touchButtonsPaintable) _touchButtonsPaintable)))
    
(set jm_getTouchButtonsPaintable (fn jm_getTouchButtonsPaintable [this]
        (this :f_touchButtonsPaintable)))
    
(set jm_setGameInputProcessor (fn jm_setGameInputProcessor [this _gameInputProcessor]
        (set (this :f_gameInputProcessor) _gameInputProcessor)))
    
(set jm_getGameInputProcessor (fn jm_getGameInputProcessor [this]
        (this :f_gameInputProcessor)))
    
(set jm_setEndGameProcessor (fn jm_setEndGameProcessor [this _endGameProcessor]
        (set (this :f_endGameProcessor) _endGameProcessor)))
    
(set jm_getEndGameProcessor (fn jm_getEndGameProcessor [this]
        (this :f_endGameProcessor)))
    
(set jm_setEndGameStatePaintable (fn jm_setEndGameStatePaintable [this _endGameStatePaintable]
        (set (this :f_endGameStatePaintable) _endGameStatePaintable)))
    
(set jm_getEndGameStatePaintable (fn jm_getEndGameStatePaintable [this]
        (this :f_endGameStatePaintable)))
    
(set jm_setNonBotPaintableP (fn jm_setNonBotPaintableP [this _nonBotPaintable]
        (set (this :f_nonBotPaintable) _nonBotPaintable)))
    
(set jm_getNonBotPaintableP (fn jm_getNonBotPaintableP [this]
        (this :f_nonBotPaintable)))
    
(set jm_setStartIntermissionPaintable (fn jm_setStartIntermissionPaintable [this _startIntermissionPaintable]
        (set (this :f_startIntermissionPaintable) _startIntermissionPaintable)))
    
(set jm_getStartIntermissionPaintable (fn jm_getStartIntermissionPaintable [this]
        (this :f_startIntermissionPaintable)))
    
(set jm_setMainStateProcessor (fn jm_setMainStateProcessor [this _mainStateProcessor]
        (set (this :f_mainStateProcessor) _mainStateProcessor)))
    
(set jm_getMainStateProcessor (fn jm_getMainStateProcessor [this]
        (this :f_mainStateProcessor)))
    
(set jm_setProcessGameProcessor (fn jm_setProcessGameProcessor [this _processGameProcessor]
        (set (this :f_processGameProcessor) _processGameProcessor)))
    
(set jm_getProcessGameProcessor (fn jm_getProcessGameProcessor [this]
        (this :f_processGameProcessor)))
    
(set jm_setOpenMenuPaintable (fn jm_setOpenMenuPaintable [this _openMenuPaintable]
        (set (this :f_openMenuPaintable) _openMenuPaintable)))
    
(set jm_getOpenMenuPaintable (fn jm_getOpenMenuPaintable [this]
        (this :f_openMenuPaintable)))
    
(set jm_setPopupMenuInputProcessor (fn jm_setPopupMenuInputProcessor [this _popupMenuInputProcessor]
        (set (this :f_popupMenuInputProcessor) _popupMenuInputProcessor)))
    
(set jm_getPopupMenuInputProcessor (fn jm_getPopupMenuInputProcessor [this]
        (this :f_popupMenuInputProcessor)))
    
(set jm_getSensorGameUpdateProcessor (fn jm_getSensorGameUpdateProcessor [this]
        (this :f_sensorGameUpdateProcessor)))
    
(set jm_getRawGameInputProcessor (fn jm_getRawGameInputProcessor [this]
        (this :f_rawGameInputProcessor)))
    
(set jm_getRawInputProcessor (fn jm_getRawInputProcessor [this]
        (this :f_rawInputProcessor)))
    
(set jm_setInputProcessor (fn jm_setInputProcessor [this _inputProcessor]
        (set (this :f_inputProcessor) _inputProcessor)))
    
(set jm_getInputProcessor (fn jm_getInputProcessor [this]
        (this :f_inputProcessor)))
    
(set jm_setMenuPaintable (fn jm_setMenuPaintable [this _menuPaintable]
        (set (this :f_menuPaintable) _menuPaintable)))
    
(set jm_getMenuPaintable (fn jm_getMenuPaintable [this]
        (this :f_menuPaintable)))
    
(set jm_setFormPaintable (fn jm_setFormPaintable [this _formPaintable]
        (set (this :f_formPaintable) _formPaintable)))
    
(set jm_getFormPaintable (fn jm_getFormPaintable [this]
        (this :f_formPaintable)))
    
(set jm_setGameSpecificPaintableP (fn jm_setGameSpecificPaintableP [this _gameSpecificPaintable]
        (set (this :f_gameSpecificPaintable) _gameSpecificPaintable)))
    
(set jm_getGameSpecificPaintableP (fn jm_getGameSpecificPaintableP [this]
        (this :f_gameSpecificPaintable)))
    
(set jm_isSingleThread (fn jm_isSingleThread [this]
        (or (JR/invoke (OpenGLFeatureUtil/jm_getInstance) :jm_isAnyThreed) (SWTUtil/jstatic_isSWT))))
    
(set jm_isRunningInAnotherThread (fn jm_isRunningInAnotherThread [this]
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (JR/invoke _features :jm_isDefault (_openGLFeatureFactory :f_OPENGL_AS_GAME_THREAD))
            (do
            (break true))
            (do
            (break (JR/invoke this :jm_isRunning))))))
    
(set jm_getType (fn jm_getType [this]
        (jstatic_TYPE)))
    
(set jm_getTitle (fn jm_getTitle [this]
        (JR/invokeFrom RunnableCanvas/jproto this :jm_getTitle)))
    
(set jm_isPaused (fn jm_isPaused [this]
        (JR/invokeFrom RunnableCanvas/jproto this :jm_isPaused)))

(set jproto (table/setproto @{:java-type "AllBinaryGameCanvas" :java-interfaces ["AllBinaryGameCanvasInterface" "GameCanvasRunnableInterface" "MenuListener" "IntermissionCompositeInterface" "IntermissionEnableListenerInterface" "PopupMenuInterface" "DisplayChangeEventListener" "UpdateMyFontInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_getInGameMenuBehavior jm_getInGameMenuBehavior :jm_getInGameMenuBehavior_0 jm_getInGameMenuBehavior :jm_setCurrentThread jm_setCurrentThread :jm_setCurrentThread_0 jm_setCurrentThread :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onDisplayChangeEvent jm_onDisplayChangeEvent :types_jm_onDisplayChangeEvent_1 ["Any" "DisplayChangeEvent" ]  :jm_onDisplayChangeEvent_1 jm_onDisplayChangeEvent :jm_updateMenuFromEvent jm_updateMenuFromEvent :types_jm_updateMenuFromEvent_1 ["Any" "DisplayChangeEvent" ]  :jm_updateMenuFromEvent_1 jm_updateMenuFromEvent :jm_processSleep jm_processSleep :jm_processSleep_0 jm_processSleep :jm_initPopupMenu jm_initPopupMenu :jm_initPopupMenu_0 jm_initPopupMenu :jm_initMenu jm_initMenu :jm_initMenu_0 jm_initMenu :jm_initMenu2 jm_initMenu2 :jm_initMenu2_0 jm_initMenu2 :jm_updateMenu jm_updateMenu :jm_updateMenu_0 jm_updateMenu :jm_updateMenu2 jm_updateMenu2 :jm_updateMenu2_0 jm_updateMenu2 :jm_pause jm_pause :jm_pause_0 jm_pause :jm_unPause jm_unPause :jm_unPause_0 jm_unPause :jm_isPausable jm_isPausable :jm_isPausable_0 jm_isPausable :jm_popupMenu jm_popupMenu :jm_popupMenu_0 jm_popupMenu :jm_popupMenu2 jm_popupMenu2 :jm_popupMenu2_0 jm_popupMenu2 :jm_toggleMenu jm_toggleMenu :jm_toggleMenu_0 jm_toggleMenu :jm_closeMenu jm_closeMenu :jm_closeMenu_0 jm_closeMenu :jm_closeMenu2 jm_closeMenu2 :jm_closeMenu2_0 jm_closeMenu2 :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_processorInit jm_processorInit :jm_processorInit_0 jm_processorInit :jm_setProcessGameProcessorInit jm_setProcessGameProcessorInit :jm_setProcessGameProcessorInit_0 jm_setProcessGameProcessorInit :jm_initSpecialPaint jm_initSpecialPaint :jm_initSpecialPaint_0 jm_initSpecialPaint :jm_init jm_init :types_jm_init_2 ["Any" "AllBinaryGameLayerManager" "BOOLEAN" ]  :jm_init_2 jm_init :jm_notifyIntermission jm_notifyIntermission :jm_notifyIntermission_1 jm_notifyIntermission :jm_mediaInit jm_mediaInit :jm_mediaInit_0 jm_mediaInit :jm_initConfigurable jm_initConfigurable :types_jm_initConfigurable_1 ["Any" "AbeClientInformationInterface" ]  :jm_initConfigurable_1 jm_initConfigurable :jm_initApp jm_initApp :types_jm_initApp_1 ["Any" "AbeClientInformationInterface" ]  :jm_initApp_1 jm_initApp :jm_initTouch jm_initTouch :jm_initTouch_0 jm_initTouch :jm_updateCurrentTouchInputFactory jm_updateCurrentTouchInputFactory :types_jm_updateCurrentTouchInputFactory_1 ["Any" "BaseTouchInput" ]  :jm_updateCurrentTouchInputFactory_1 jm_updateCurrentTouchInputFactory :jm_updateTouch jm_updateTouch :jm_updateTouch_0 jm_updateTouch :jm_updateTouch2 jm_updateTouch2 :jm_updateTouch2_0 jm_updateTouch2 :jm_postInitTouch jm_postInitTouch :jm_postInitTouch_0 jm_postInitTouch :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_addCommands jm_addCommands :jm_addCommands_0 jm_addCommands :jm_itemStateChanged jm_itemStateChanged :types_jm_itemStateChanged_1 ["Any" "Item" ]  :jm_itemStateChanged_1 jm_itemStateChanged :jm_updateScreenButtonPaintable jm_updateScreenButtonPaintable :jm_updateScreenButtonPaintable_0 jm_updateScreenButtonPaintable :jm_updateScreenButtonPaintable2 jm_updateScreenButtonPaintable2 :jm_updateScreenButtonPaintable2_0 jm_updateScreenButtonPaintable2 :jm_getLayerManager jm_getLayerManager :jm_getLayerManager_0 jm_getLayerManager :jm_setLayerManager jm_setLayerManager :types_jm_setLayerManager_1 ["Any" "AllBinaryGameLayerManager" ]  :jm_setLayerManager_1 jm_setLayerManager :jm_isGameOver jm_isGameOver :jm_isGameOver_0 jm_isGameOver :jm_setGameOver jm_setGameOver :jm_setGameOver_1 jm_setGameOver :jm_processGameOver jm_processGameOver :jm_processGameOver_0 jm_processGameOver :jm_isHighScoreSubmitted jm_isHighScoreSubmitted :jm_isHighScoreSubmitted_0 jm_isHighScoreSubmitted :jm_setHighScoreSubmitted jm_setHighScoreSubmitted :jm_setHighScoreSubmitted_1 jm_setHighScoreSubmitted :jm_getGameState jm_getGameState :jm_getGameState_0 jm_getGameState :jm_setGameState jm_setGameState :types_jm_setGameState_1 ["Any" "GameState" ]  :jm_setGameState_1 jm_setGameState :jm_updateGameState jm_updateGameState :jm_updateGameState_0 jm_updateGameState :jm_updateGameKeyEventProcessor jm_updateGameKeyEventProcessor :jm_updateGameKeyEventProcessor_0 jm_updateGameKeyEventProcessor :jm_removeAllGameKeyInputListenersOnBuild jm_removeAllGameKeyInputListenersOnBuild :jm_removeAllGameKeyInputListenersOnBuild_0 jm_removeAllGameKeyInputListenersOnBuild :jm_removeAllGameKeyInputListeners jm_removeAllGameKeyInputListeners :jm_removeAllGameKeyInputListeners_0 jm_removeAllGameKeyInputListeners :jm_removeAllGameKeyInputListeners2 jm_removeAllGameKeyInputListeners2 :jm_removeAllGameKeyInputListeners2_0 jm_removeAllGameKeyInputListeners2 :jm_removeKeyInputListener jm_removeKeyInputListener :types_jm_removeKeyInputListener_1 ["Any" "PlayerGameInput" ]  :jm_removeKeyInputListener_1 jm_removeKeyInputListener :jm_updateEndGameProcessor jm_updateEndGameProcessor :jm_updateEndGameProcessor_0 jm_updateEndGameProcessor :jm_updateEndGameProcessor2 jm_updateEndGameProcessor2 :jm_updateEndGameProcessor2_0 jm_updateEndGameProcessor2 :jm_buildGameInit jm_buildGameInit :jm_buildGameInit_1 jm_buildGameInit :jm_cleanupGame jm_cleanupGame :jm_cleanupGame_0 jm_cleanupGame :jm_loadResourceLoadingLevel jm_loadResourceLoadingLevel :types_jm_loadResourceLoadingLevel_1 ["Any" "ResourceLoadingLevel" ]  :jm_loadResourceLoadingLevel_1 jm_loadResourceLoadingLevel :jm_loadResources jm_loadResources :jm_loadResources_1 jm_loadResources :jm_updateColor jm_updateColor :jm_updateColor_0 jm_updateColor :jm_buildGame jm_buildGame :jm_buildGame_1 jm_buildGame :jm_buildGame2 jm_buildGame2 :jm_buildGame2_0 jm_buildGame2 :jm_addKeyInputListener jm_addKeyInputListener :types_jm_addKeyInputListener_1 ["Any" "PlayerGameInput" ]  :jm_addKeyInputListener_1 jm_addKeyInputListener :jm_setGameCanvasStartListener jm_setGameCanvasStartListener :types_jm_setGameCanvasStartListener_1 ["Any" "DemoPaintableInterface" ]  :jm_setGameCanvasStartListener_1 jm_setGameCanvasStartListener :jm_loadState jm_loadState :jm_loadState_0 jm_loadState :jm_getLoadStateHashtable jm_getLoadStateHashtable :jm_getLoadStateHashtable_0 jm_getLoadStateHashtable :jm_setLoadStateHashtable jm_setLoadStateHashtable :types_jm_setLoadStateHashtable_1 ["Any" "ABHashtable" ]  :jm_setLoadStateHashtable_1 jm_setLoadStateHashtable :jm_getCurrentStateHashtable jm_getCurrentStateHashtable :jm_getCurrentStateHashtable_0 jm_getCurrentStateHashtable :jm_paintGameOver jm_paintGameOver :types_jm_paintGameOver_1 ["Any" "Graphics" ]  :jm_paintGameOver_1 jm_paintGameOver :jm_draw jm_draw :types_jm_draw_1 ["Any" "Graphics" ]  :jm_draw_1 jm_draw :jm_clear jm_clear :types_jm_clear_1 ["Any" "Graphics" ]  :jm_clear_1 jm_clear :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed :jm_processEndLevelIntermissionGameState jm_processEndLevelIntermissionGameState :jm_processEndLevelIntermissionGameState_0 jm_processEndLevelIntermissionGameState :jm_nonBotPaint jm_nonBotPaint :types_jm_nonBotPaint_1 ["Any" "Graphics" ]  :jm_nonBotPaint_1 jm_nonBotPaint :jm_paintIntermission jm_paintIntermission :types_jm_paintIntermission_1 ["Any" "Graphics" ]  :jm_paintIntermission_1 jm_paintIntermission :jm_keyPressed jm_keyPressed :jm_keyPressed_1 jm_keyPressed :jm_keyReleased jm_keyReleased :jm_keyReleased_1 jm_keyReleased :jm_keyRepeated jm_keyRepeated :jm_keyRepeated_1 jm_keyRepeated :jm_keyPressedByDevice jm_keyPressedByDevice :jm_keyPressedByDevice_2 jm_keyPressedByDevice :jm_keyRepeatedByDevice jm_keyRepeatedByDevice :jm_keyRepeatedByDevice_2 jm_keyRepeatedByDevice :jm_keyReleasedByDevice jm_keyReleasedByDevice :jm_keyReleasedByDevice_2 jm_keyReleasedByDevice :jm_handleRawKey jm_handleRawKey :jm_handleRawKey_3 jm_handleRawKey :jm_endProgress jm_endProgress :jm_endProgress_1 jm_endProgress :jm_processPlayingGame jm_processPlayingGame :jm_processPlayingGame_0 jm_processPlayingGame :jm_threadInit jm_threadInit :jm_threadInit_0 jm_threadInit :jm_processGame jm_processGame :jm_processGame_0 jm_processGame :jm_notifyDonePainting jm_notifyDonePainting :jm_notifyDonePainting_0 jm_notifyDonePainting :jm_shouldWait jm_shouldWait :jm_shouldWait_0 jm_shouldWait :jm_run jm_run :jm_run_0 jm_run :jm_run2 jm_run2 :jm_run2_0 jm_run2 :jm_run3 jm_run3 :jm_run3_0 jm_run3 :jm_setRunning jm_setRunning :jm_setRunning_1 jm_setRunning :jm_end jm_end :jm_end_0 jm_end :jm_endGameThread jm_endGameThread :jm_endGameThread_0 jm_endGameThread :jm_createHighScore jm_createHighScore :jm_createHighScore_1 jm_createHighScore :jm_setHighScore jm_setHighScore :types_jm_setHighScore_5 ["Any" "AbeClientInformationInterface" "String" "LONG" "BOOLEAN" "BOOLEAN" ]  :jm_setHighScore_5 jm_setHighScore :jm_setHighScore2 jm_setHighScore2 :types_jm_setHighScore2_5 ["Any" "AbeClientInformationInterface" "String" "LONG" "BOOLEAN" "BOOLEAN" ]  :jm_setHighScore2_5 jm_setHighScore2 :jm_getGameStateTimeHelper jm_getGameStateTimeHelper :jm_getGameStateTimeHelper_0 jm_getGameStateTimeHelper :jm_setInitialized jm_setInitialized :jm_setInitialized_1 jm_setInitialized :jm_isInitialized jm_isInitialized :jm_isInitialized_0 jm_isInitialized :jm_getSourceId jm_getSourceId :jm_getSourceId_0 jm_getSourceId :jm_setProgressPaintable jm_setProgressPaintable :types_jm_setProgressPaintable_1 ["Any" "PaintableInterface" ]  :jm_setProgressPaintable_1 jm_setProgressPaintable :jm_getStartIntermissionInterface jm_getStartIntermissionInterface :jm_getStartIntermissionInterface_0 jm_getStartIntermissionInterface :jm_getEndLevelIntermissionInterface jm_getEndLevelIntermissionInterface :jm_getEndLevelIntermissionInterface_0 jm_getEndLevelIntermissionInterface :jm_setTouchPaintableP jm_setTouchPaintableP :types_jm_setTouchPaintableP_1 ["Any" "Paintable" ]  :jm_setTouchPaintableP_1 jm_setTouchPaintableP :jm_getTouchPaintableP jm_getTouchPaintableP :jm_getTouchPaintableP_0 jm_getTouchPaintableP :jm_setEndGamePaintable jm_setEndGamePaintable :types_jm_setEndGamePaintable_1 ["Any" "Paintable" ]  :jm_setEndGamePaintable_1 jm_setEndGamePaintable :jm_getEndGamePaintable jm_getEndGamePaintable :jm_getEndGamePaintable_0 jm_getEndGamePaintable :jm_setIntermissionPaintable jm_setIntermissionPaintable :types_jm_setIntermissionPaintable_1 ["Any" "Paintable" ]  :jm_setIntermissionPaintable_1 jm_setIntermissionPaintable :jm_getIntermissionPaintable jm_getIntermissionPaintable :jm_getIntermissionPaintable_0 jm_getIntermissionPaintable :jm_getEndGameInfoP jm_getEndGameInfoP :jm_getEndGameInfoP_0 jm_getEndGameInfoP :jm_setHighScoresPaintable jm_setHighScoresPaintable :types_jm_setHighScoresPaintable_1 ["Any" "Paintable" ]  :jm_setHighScoresPaintable_1 jm_setHighScoresPaintable :jm_getHighScoresPaintable jm_getHighScoresPaintable :jm_getHighScoresPaintable_0 jm_getHighScoresPaintable :jm_getRealHighScoresPaintable jm_getRealHighScoresPaintable :jm_getRealHighScoresPaintable_0 jm_getRealHighScoresPaintable :jm_clearPlayerGameInputList jm_clearPlayerGameInputList :jm_clearPlayerGameInputList_0 jm_clearPlayerGameInputList :jm_addPlayerGameInput jm_addPlayerGameInput :types_jm_addPlayerGameInput_1 ["Any" "PlayerGameInput" ]  :jm_addPlayerGameInput_1 jm_addPlayerGameInput :jm_setMenuInputProcessor jm_setMenuInputProcessor :types_jm_setMenuInputProcessor_1 ["Any" "BasicMenuInputProcessor" ]  :jm_setMenuInputProcessor_1 jm_setMenuInputProcessor :jm_getMenuInputProcessor jm_getMenuInputProcessor :jm_getMenuInputProcessor_0 jm_getMenuInputProcessor :jm_getMenuForm jm_getMenuForm :jm_getMenuForm_0 jm_getMenuForm :jm_setMenuForm jm_setMenuForm :types_jm_setMenuForm_1 ["Any" "ScrollSelectionForm" ]  :jm_setMenuForm_1 jm_setMenuForm :jm_getStartLevel jm_getStartLevel :jm_getStartLevel_0 jm_getStartLevel :jm_setStartLevel jm_setStartLevel :jm_setStartLevel_1 jm_setStartLevel :jm_setTouchButtonsPaintable jm_setTouchButtonsPaintable :types_jm_setTouchButtonsPaintable_1 ["Any" "Paintable" ]  :jm_setTouchButtonsPaintable_1 jm_setTouchButtonsPaintable :jm_getTouchButtonsPaintable jm_getTouchButtonsPaintable :jm_getTouchButtonsPaintable_0 jm_getTouchButtonsPaintable :jm_setGameInputProcessor jm_setGameInputProcessor :types_jm_setGameInputProcessor_1 ["Any" "Processor" ]  :jm_setGameInputProcessor_1 jm_setGameInputProcessor :jm_getGameInputProcessor jm_getGameInputProcessor :jm_getGameInputProcessor_0 jm_getGameInputProcessor :jm_setEndGameProcessor jm_setEndGameProcessor :types_jm_setEndGameProcessor_1 ["Any" "Processor" ]  :jm_setEndGameProcessor_1 jm_setEndGameProcessor :jm_getEndGameProcessor jm_getEndGameProcessor :jm_getEndGameProcessor_0 jm_getEndGameProcessor :jm_setEndGameStatePaintable jm_setEndGameStatePaintable :types_jm_setEndGameStatePaintable_1 ["Any" "Paintable" ]  :jm_setEndGameStatePaintable_1 jm_setEndGameStatePaintable :jm_getEndGameStatePaintable jm_getEndGameStatePaintable :jm_getEndGameStatePaintable_0 jm_getEndGameStatePaintable :jm_setNonBotPaintableP jm_setNonBotPaintableP :types_jm_setNonBotPaintableP_1 ["Any" "Paintable" ]  :jm_setNonBotPaintableP_1 jm_setNonBotPaintableP :jm_getNonBotPaintableP jm_getNonBotPaintableP :jm_getNonBotPaintableP_0 jm_getNonBotPaintableP :jm_setStartIntermissionPaintable jm_setStartIntermissionPaintable :types_jm_setStartIntermissionPaintable_1 ["Any" "InitUpdatePaintable" ]  :jm_setStartIntermissionPaintable_1 jm_setStartIntermissionPaintable :jm_getStartIntermissionPaintable jm_getStartIntermissionPaintable :jm_getStartIntermissionPaintable_0 jm_getStartIntermissionPaintable :jm_setMainStateProcessor jm_setMainStateProcessor :types_jm_setMainStateProcessor_1 ["Any" "Processor" ]  :jm_setMainStateProcessor_1 jm_setMainStateProcessor :jm_getMainStateProcessor jm_getMainStateProcessor :jm_getMainStateProcessor_0 jm_getMainStateProcessor :jm_setProcessGameProcessor jm_setProcessGameProcessor :types_jm_setProcessGameProcessor_1 ["Any" "Processor" ]  :jm_setProcessGameProcessor_1 jm_setProcessGameProcessor :jm_getProcessGameProcessor jm_getProcessGameProcessor :jm_getProcessGameProcessor_0 jm_getProcessGameProcessor :jm_setOpenMenuPaintable jm_setOpenMenuPaintable :types_jm_setOpenMenuPaintable_1 ["Any" "Paintable" ]  :jm_setOpenMenuPaintable_1 jm_setOpenMenuPaintable :jm_getOpenMenuPaintable jm_getOpenMenuPaintable :jm_getOpenMenuPaintable_0 jm_getOpenMenuPaintable :jm_setPopupMenuInputProcessor jm_setPopupMenuInputProcessor :types_jm_setPopupMenuInputProcessor_1 ["Any" "BasicMenuInputProcessor" ]  :jm_setPopupMenuInputProcessor_1 jm_setPopupMenuInputProcessor :jm_getPopupMenuInputProcessor jm_getPopupMenuInputProcessor :jm_getPopupMenuInputProcessor_0 jm_getPopupMenuInputProcessor :jm_getSensorGameUpdateProcessor jm_getSensorGameUpdateProcessor :jm_getSensorGameUpdateProcessor_0 jm_getSensorGameUpdateProcessor :jm_getRawGameInputProcessor jm_getRawGameInputProcessor :jm_getRawGameInputProcessor_0 jm_getRawGameInputProcessor :jm_getRawInputProcessor jm_getRawInputProcessor :jm_getRawInputProcessor_0 jm_getRawInputProcessor :jm_setInputProcessor jm_setInputProcessor :types_jm_setInputProcessor_1 ["Any" "InputProcessor" ]  :jm_setInputProcessor_1 jm_setInputProcessor :jm_getInputProcessor jm_getInputProcessor :jm_getInputProcessor_0 jm_getInputProcessor :jm_setMenuPaintable jm_setMenuPaintable :types_jm_setMenuPaintable_1 ["Any" "Paintable" ]  :jm_setMenuPaintable_1 jm_setMenuPaintable :jm_getMenuPaintable jm_getMenuPaintable :jm_getMenuPaintable_0 jm_getMenuPaintable :jm_setFormPaintable jm_setFormPaintable :types_jm_setFormPaintable_1 ["Any" "Paintable" ]  :jm_setFormPaintable_1 jm_setFormPaintable :jm_getFormPaintable jm_getFormPaintable :jm_getFormPaintable_0 jm_getFormPaintable :jm_setGameSpecificPaintableP jm_setGameSpecificPaintableP :types_jm_setGameSpecificPaintableP_1 ["Any" "Paintable" ]  :jm_setGameSpecificPaintableP_1 jm_setGameSpecificPaintableP :jm_getGameSpecificPaintableP jm_getGameSpecificPaintableP :jm_getGameSpecificPaintableP_0 jm_getGameSpecificPaintableP :jm_isSingleThread jm_isSingleThread :jm_isSingleThread_0 jm_isSingleThread :jm_isRunningInAnotherThread jm_isRunningInAnotherThread :jm_isRunningInAnotherThread_0 jm_isRunningInAnotherThread :jm_getType jm_getType :jm_getType_0 jm_getType :jm_getTitle jm_getTitle :jm_getTitle_0 jm_getTitle :jm_isPaused jm_isPaused :jm_isPaused_0 jm_isPaused} RunnableCanvas/jproto))


