.class Lcom/getcapacitor/community/tts/TextToSpeech$1;
.super Landroid/speech/tts/UtteranceProgressListener;
.source "TextToSpeech.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/getcapacitor/community/tts/TextToSpeech;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/getcapacitor/community/tts/TextToSpeech;


# direct methods
.method constructor <init>(Lcom/getcapacitor/community/tts/TextToSpeech;)V
    .locals 0
    .param p1, "this$0"    # Lcom/getcapacitor/community/tts/TextToSpeech;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lcom/getcapacitor/community/tts/TextToSpeech$1;->this$0:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-direct {p0}, Landroid/speech/tts/UtteranceProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Ljava/lang/String;)V
    .locals 2
    .param p1, "utteranceId"    # Ljava/lang/String;

    .line 42
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech$1;->this$0:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-static {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->-$$Nest$fgetrequests(Lcom/getcapacitor/community/tts/TextToSpeech;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/getcapacitor/community/tts/SpeakResultCallback;

    .line 43
    .local v0, "callback":Lcom/getcapacitor/community/tts/SpeakResultCallback;
    if-eqz v0, :cond_0

    .line 44
    invoke-interface {v0}, Lcom/getcapacitor/community/tts/SpeakResultCallback;->onDone()V

    .line 45
    iget-object v1, p0, Lcom/getcapacitor/community/tts/TextToSpeech$1;->this$0:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-static {v1}, Lcom/getcapacitor/community/tts/TextToSpeech;->-$$Nest$fgetrequests(Lcom/getcapacitor/community/tts/TextToSpeech;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    :cond_0
    return-void
.end method

.method public onError(Ljava/lang/String;)V
    .locals 2
    .param p1, "utteranceId"    # Ljava/lang/String;

    .line 51
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech$1;->this$0:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-static {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->-$$Nest$fgetrequests(Lcom/getcapacitor/community/tts/TextToSpeech;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/getcapacitor/community/tts/SpeakResultCallback;

    .line 52
    .local v0, "callback":Lcom/getcapacitor/community/tts/SpeakResultCallback;
    if-eqz v0, :cond_0

    .line 53
    invoke-interface {v0}, Lcom/getcapacitor/community/tts/SpeakResultCallback;->onError()V

    .line 54
    iget-object v1, p0, Lcom/getcapacitor/community/tts/TextToSpeech$1;->this$0:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-static {v1}, Lcom/getcapacitor/community/tts/TextToSpeech;->-$$Nest$fgetrequests(Lcom/getcapacitor/community/tts/TextToSpeech;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    :cond_0
    return-void
.end method

.method public onRangeStart(Ljava/lang/String;III)V
    .locals 1
    .param p1, "utteranceId"    # Ljava/lang/String;
    .param p2, "start"    # I
    .param p3, "end"    # I
    .param p4, "frame"    # I

    .line 60
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech$1;->this$0:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-static {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->-$$Nest$fgetrequests(Lcom/getcapacitor/community/tts/TextToSpeech;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/getcapacitor/community/tts/SpeakResultCallback;

    .line 61
    .local v0, "callback":Lcom/getcapacitor/community/tts/SpeakResultCallback;
    if-eqz v0, :cond_0

    .line 62
    invoke-interface {v0, p2, p3}, Lcom/getcapacitor/community/tts/SpeakResultCallback;->onRangeStart(II)V

    .line 64
    :cond_0
    return-void
.end method

.method public onStart(Ljava/lang/String;)V
    .locals 0
    .param p1, "utteranceId"    # Ljava/lang/String;

    .line 38
    return-void
.end method
