{
  flake.homeModules.mcpelauncher =
    { pkgs, ... }:
    let
      patched-mcpelauncher-client = pkgs.mcpelauncher-client.overrideAttrs (oldAttrs: {
        # https://github.com/minecraft-linux/mcpelauncher-manifest/issues/2034#issuecomment-5849317533
        patches = (oldAttrs.patches or [ ]) ++ [
          (pkgs.writeText "fix-gameactivity-textinput.patch" ''
            diff --git a/mcpelauncher-client/src/jni/jni_support.cpp b/mcpelauncher-client/src/jni/jni_support.cpp
            --- a/mcpelauncher-client/src/jni/jni_support.cpp
            +++ b/mcpelauncher-client/src/jni/jni_support.cpp
            @@ -327,18 +327,22 @@ void JniSupport::startGame(ANativeActivity_createFunc* activityOnCreate, void* g
                 }
                 if(textInputConnection && FakeLooper::currentLooper != nullptr) {
                     auto con = (TextInputConnection*)(jnivm::Object*)textInputConnection;
            -        con->textInput = &textInput;
            -        activity->connection = con;
                     auto gc = vm.findClass("com/google/androidgamesdk/GameActivity");
                     auto onTextInputEventNative = gc->getMethod("(JLcom/google/androidgamesdk/gametextinput/State;)V", "onTextInputEventNative");
            -        useGameActivityTextInput = onTextInputEventNative;
            +        // Some GameActivity based versions (e.g. 1.21.114) still receive text through MainActivity.nativeSetTextboxText
            +        auto nativeSetTextboxText = activity->getClass().getMethod("(Ljava/lang/String;II)V", "nativeSetTextboxText");
            +        useGameActivityTextInput = onTextInputEventNative && !nativeSetTextboxText;
            +        if(useGameActivityTextInput) {
            +            con->textInput = &textInput;
            +            activity->connection = con;
            +        }
                     while(true) {
                         int outFd;
                         int outEvents;
                         void *outData;
                         // run all pending callbacks
                         while(FakeLooper::currentLooper->pollAll(0, &outFd, &outEvents, &outData) == ALOOPER_POLL_CALLBACK);
            -            auto state = con->state;
            +            auto state = useGameActivityTextInput ? con->state : nullptr;
                         if (state && (*state->text != textInput.getText() || state->selectionEnd != textInput.getCursorPosition() || state->selectionStart != textInput.getCopyPosition())) {
                             *state->text = textInput.getText();
                             state->selectionEnd = textInput.getCursorPosition();
            diff --git a/mcpelauncher-client/src/jni/main_activity.h b/mcpelauncher-client/src/jni/main_activity.h
            --- a/mcpelauncher-client/src/jni/main_activity.h
            +++ b/mcpelauncher-client/src/jni/main_activity.h
            @@ -73,7 +73,7 @@ public:

             class JGameActivity : public NativeActivity {
             public:
            -    class TextInputConnection* connection;
            +    class TextInputConnection* connection = nullptr;
                 DEFINE_CLASS_NAME("com/google/androidgamesdk/GameActivity", NativeActivity)
                 void finish();
                 void setWindowFlags(FakeJni::JInt flags, FakeJni::JInt mask);
          '')
        ];
      });

      patched-mcpelauncher-ui-qt = pkgs.mcpelauncher-ui-qt.override {
        mcpelauncher-client = patched-mcpelauncher-client;
      };
    in
    {
      home.packages = [
        patched-mcpelauncher-ui-qt
        patched-mcpelauncher-client
      ];
    };
}
# vi: nowrap
