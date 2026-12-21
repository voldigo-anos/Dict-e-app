.class public Lcom/getcapacitor/community/tts/TextToSpeechPlugin;
.super Lcom/getcapacitor/Plugin;
.source "TextToSpeechPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "TextToSpeech"
.end annotation


# static fields
.field public static final ERROR_UNSUPPORTED_LANGUAGE:Ljava/lang/String; = "This language is not supported."

.field public static final ERROR_UTTERANCE:Ljava/lang/String; = "Failed to read text."

.field public static final LOG_TAG:Ljava/lang/String; = "TextToSpeechPlugin"


# instance fields
.field private implementation:Lcom/getcapacitor/community/tts/TextToSpeech;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/getcapacitor/community/tts/TextToSpeechPlugin;Ljava/lang/String;Lcom/getcapacitor/JSObject;)V
    .locals 0
    .param p0, "x0"    # Lcom/getcapacitor/community/tts/TextToSpeechPlugin;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lcom/getcapacitor/JSObject;

    .line 13
    invoke-virtual {p0, p1, p2}, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;)V

    return-void
.end method


# virtual methods
.method public getSupportedLanguages(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 96
    :try_start_0
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->getSupportedLanguages()Lcom/getcapacitor/JSArray;

    move-result-object v0

    .line 97
    .local v0, "languages":Lcom/getcapacitor/JSArray;
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 98
    .local v1, "ret":Lcom/getcapacitor/JSObject;
    const-string v2, "languages"

    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 99
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    .end local v0    # "languages":Lcom/getcapacitor/JSArray;
    .end local v1    # "ret":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 100
    :catch_0
    move-exception v0

    .line 101
    .local v0, "ex":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 103
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public getSupportedVoices(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 108
    :try_start_0
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->getSupportedVoices()Lcom/getcapacitor/JSArray;

    move-result-object v0

    .line 109
    .local v0, "voices":Lcom/getcapacitor/JSArray;
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 110
    .local v1, "ret":Lcom/getcapacitor/JSObject;
    const-string v2, "voices"

    invoke-virtual {v1, v2, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 111
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    .end local v0    # "voices":Lcom/getcapacitor/JSArray;
    .end local v1    # "ret":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 112
    :catch_0
    move-exception v0

    .line 113
    .local v0, "ex":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 115
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method protected handleOnDestroy()V
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->onDestroy()V

    .line 143
    return-void
.end method

.method public isLanguageSupported(Lcom/getcapacitor/PluginCall;)V
    .locals 4
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 119
    const-string v0, "lang"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 121
    .local v0, "lang":Ljava/lang/String;
    :try_start_0
    iget-object v1, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v1, v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->isLanguageSupported(Ljava/lang/String;)Z

    move-result v1

    .line 122
    .local v1, "isLanguageSupported":Z
    new-instance v2, Lcom/getcapacitor/JSObject;

    invoke-direct {v2}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 123
    .local v2, "ret":Lcom/getcapacitor/JSObject;
    const-string v3, "supported"

    invoke-virtual {v2, v3, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 124
    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    .end local v1    # "isLanguageSupported":Z
    .end local v2    # "ret":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 125
    :catch_0
    move-exception v1

    .line 126
    .local v1, "ex":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 128
    .end local v1    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public load()V
    .locals 2

    .line 24
    new-instance v0, Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {p0}, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/getcapacitor/community/tts/TextToSpeech;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    .line 25
    return-void
.end method

.method public openInstall(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 133
    :try_start_0
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->openInstall()V

    .line 134
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    goto :goto_0

    .line 135
    :catch_0
    move-exception v0

    .line 136
    .local v0, "ex":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 138
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public speak(Lcom/getcapacitor/PluginCall;)V
    .locals 13
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 29
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->isAvailable()Z

    move-result v1

    .line 30
    .local v1, "isAvailable":Z
    if-nez v1, :cond_0

    .line 31
    const-string v0, "Not yet initialized or not available on this device."

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->unavailable(Ljava/lang/String;)V

    .line 32
    return-void

    .line 35
    :cond_0
    const-string v0, "text"

    const-string v2, ""

    invoke-virtual {p1, v0, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 36
    .local v4, "text":Ljava/lang/String;
    const-string v0, "lang"

    const-string v2, "en-US"

    invoke-virtual {p1, v0, v2}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 37
    .local v5, "lang":Ljava/lang/String;
    const-string v0, "rate"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Lcom/getcapacitor/PluginCall;->getFloat(Ljava/lang/String;Ljava/lang/Float;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v6

    .line 38
    .local v6, "rate":F
    const-string v0, "pitch"

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Lcom/getcapacitor/PluginCall;->getFloat(Ljava/lang/String;Ljava/lang/Float;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v7

    .line 39
    .local v7, "pitch":F
    const-string v0, "volume"

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lcom/getcapacitor/PluginCall;->getFloat(Ljava/lang/String;Ljava/lang/Float;)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v8

    .line 40
    .local v8, "volume":F
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "voice"

    invoke-virtual {p1, v2, v0}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 41
    .local v9, "voice":I
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "queueStrategy"

    invoke-virtual {p1, v2, v0}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 43
    .local v12, "queueStrategy":I
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v0, v5}, Lcom/getcapacitor/community/tts/TextToSpeech;->isLanguageSupported(Ljava/lang/String;)Z

    move-result v2

    .line 44
    .local v2, "isLanguageSupported":Z
    if-nez v2, :cond_1

    .line 45
    const-string v0, "This language is not supported."

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 46
    return-void

    .line 49
    :cond_1
    new-instance v11, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;

    invoke-direct {v11, p0, p1, v4}, Lcom/getcapacitor/community/tts/TextToSpeechPlugin$1;-><init>(Lcom/getcapacitor/community/tts/TextToSpeechPlugin;Lcom/getcapacitor/PluginCall;Ljava/lang/String;)V

    .line 72
    .local v11, "resultCallback":Lcom/getcapacitor/community/tts/SpeakResultCallback;
    :try_start_0
    iget-object v3, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->getCallbackId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual/range {v3 .. v12}, Lcom/getcapacitor/community/tts/TextToSpeech;->speak(Ljava/lang/String;Ljava/lang/String;FFFILjava/lang/String;Lcom/getcapacitor/community/tts/SpeakResultCallback;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    goto :goto_0

    .line 73
    :catch_0
    move-exception v0

    .line 74
    .local v0, "ex":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 76
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method public stop(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v0}, Lcom/getcapacitor/community/tts/TextToSpeech;->isAvailable()Z

    move-result v0

    .line 81
    .local v0, "isAvailable":Z
    if-nez v0, :cond_0

    .line 82
    const-string v1, "Not yet initialized or not available on this device."

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->unavailable(Ljava/lang/String;)V

    .line 83
    return-void

    .line 86
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/getcapacitor/community/tts/TextToSpeechPlugin;->implementation:Lcom/getcapacitor/community/tts/TextToSpeech;

    invoke-virtual {v1}, Lcom/getcapacitor/community/tts/TextToSpeech;->stop()V

    .line 87
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    goto :goto_0

    .line 88
    :catch_0
    move-exception v1

    .line 89
    .local v1, "ex":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 91
    .end local v1    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method
