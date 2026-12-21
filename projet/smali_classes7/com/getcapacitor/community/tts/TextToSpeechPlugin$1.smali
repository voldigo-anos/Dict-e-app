.class Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;
.super Ljava/lang/Object;
.source "TextToSpeechPlugin.java"

# interfaces
.implements Lcom/getcapacitor/community/tts/SpeakResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->speak(Lcom/getcapacitor/PluginCall;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/getcapacitor/community/tts/TextToSpeechPlugin;

.field final synthetic val$call:Lcom/getcapacitor/PluginCall;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/getcapacitor/community/tts/TextToSpeechPlugin;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V
    .locals 0
    .param p1, "this$0"    # Lcom/getcapacitor/community/tts/TextToSpeechPlugin;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 49
    iput-object p1, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;->this$0:Lcom/getcapacitor/community/tts/TextToSpeechPlugin;

    iput-object p2, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;->val$call:Lcom/getcapacitor/PluginCall;

    iput-object p3, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone()V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;->val$call:Lcom/getcapacitor/PluginCall;

    invoke-virtual {v0}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 53
    return-void
.end method

.method public onError()V
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;->val$call:Lcom/getcapacitor/PluginCall;

    const-string v1, "Failed to read text."

    invoke-virtual {v0, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 58
    return-void
.end method

.method public onRangeStart(II)V
    .locals 4
    .param p1, "start"    # I
    .param p2, "end"    # I

    .line 62
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 63
    .local v0, "ret":Lcom/getcapacitor/JSObject;
    const-string v1, "start"

    invoke-virtual {v0, v1, p1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 64
    const-string v1, "end"

    invoke-virtual {v0, v1, p2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 65
    iget-object v1, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;->val$text:Ljava/lang/String;

    invoke-virtual {v1, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 66
    .local v1, "spokenWord":Ljava/lang/String;
    const-string v2, "spokenWord"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 67
    iget-object v2, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;->this$0:Lcom/getcapacitor/community/tts/TextToSpeechPlugin;

    const-string v3, "onRangeStart"

    invoke-static {v2, v3, v0}, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->access$000(Lcom/getcapacitor/community/tts/TextToSpeechPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    .line 68
    return-void
.end method
