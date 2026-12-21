.class public Lcom/getcapacitor/community/tts/TextToSpeech;
.super Ljava/lang/Object;
.source "TextToSpeech.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "TextToSpeech"


# instance fields
.field private context:Landroid/content/Context;

.field private initializationStatus:I

.field private requests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/getcapacitor/community/tts/SpeakResultCallback;",
            ">;"
        }
    .end annotation
.end field

.field private supportedVoices:[Lcom/getcapacitor/JSObject;

.field private tts:Landroid/speech/tts/TextToSpeech;


# direct methods
.method static bridge synthetic -$$Nest$fgetrequests(Lcom/getcapacitor/community/tts/TextToSpeech;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->requests:Ljava/util/Map;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    .line 28
    iput-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->supportedVoices:[Lcom/getcapacitor/JSObject;

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->requests:Ljava/util/Map;

    .line 32
    iput-object p1, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->context:Landroid/content/Context;

    .line 34
    :try_start_0
    new-instance v0, Landroid/speech/tts/TextToSpeech;

    invoke-direct {v0, p1, p0}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    .line 35
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    new-instance v1, Lcom/getcapacitor/community/tts/TextToSpeech$1;

    invoke-direct {v1, p0}, Lcom/getcapacitor/community/tts/TextToSpeech$1;-><init>(Lcom/getcapacitor/community/tts/TextToSpeech;)V

    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 69
    goto :goto_0

    .line 67
    :catch_0
    move-exception v0

    .line 68
    .local v0, "ex":Ljava/lang/Exception;
    const-string v1, "TextToSpeech"

    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private convertVoiceToJSObject(Landroid/speech/tts/Voice;)Lcom/getcapacitor/JSObject;
    .locals 4
    .param p1, "voice"    # Landroid/speech/tts/Voice;

    .line 204
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v0

    .line 205
    .local v0, "locale":Ljava/util/Locale;
    new-instance v1, Lcom/getcapacitor/JSObject;

    invoke-direct {v1}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 206
    .local v1, "obj":Lcom/getcapacitor/JSObject;
    const-string v2, "voiceURI"

    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 207
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayCountry()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "name"

    invoke-virtual {v1, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 208
    const-string v2, "lang"

    invoke-virtual {v0}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 209
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->isNetworkConnectionRequired()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    const-string v3, "localService"

    invoke-virtual {v1, v3, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 210
    const-string v2, "default"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 211
    return-object v1
.end method

.method static synthetic lambda$getSupportedVoicesOrdered$0(Landroid/speech/tts/Voice;Landroid/speech/tts/Voice;)I
    .locals 2
    .param p0, "v1"    # Landroid/speech/tts/Voice;
    .param p1, "v2"    # Landroid/speech/tts/Voice;

    .line 153
    invoke-virtual {p0}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    return v0
.end method


# virtual methods
.method public getSupportedLanguages()Lcom/getcapacitor/JSArray;
    .locals 5

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    .local v0, "languages":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->getAvailableLanguages()Ljava/util/Set;

    move-result-object v1

    .line 134
    .local v1, "supportedLocales":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Locale;>;"
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Locale;

    .line 135
    .local v3, "supportedLocale":Ljava/util/Locale;
    invoke-virtual {v3}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v4

    .line 136
    .local v4, "tag":Ljava/lang/String;
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    .end local v3    # "supportedLocale":Ljava/util/Locale;
    .end local v4    # "tag":Ljava/lang/String;
    goto :goto_0

    .line 138
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/getcapacitor/JSArray;->from(Ljava/lang/Object;)Lcom/getcapacitor/JSArray;

    move-result-object v2

    .line 139
    .local v2, "result":Lcom/getcapacitor/JSArray;
    return-object v2
.end method

.method public getSupportedVoices()Lcom/getcapacitor/JSArray;
    .locals 5

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 160
    .local v0, "voices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/getcapacitor/JSObject;>;"
    invoke-virtual {p0}, Lcom/getcapacitor/community/tts/TextToSpeech;->getSupportedVoicesOrdered()Ljava/util/ArrayList;

    move-result-object v1

    .line 161
    .local v1, "supportedVoices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/speech/tts/Voice;>;"
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/speech/tts/Voice;

    .line 162
    .local v3, "supportedVoice":Landroid/speech/tts/Voice;
    invoke-direct {p0, v3}, Lcom/getcapacitor/community/tts/TextToSpeech;->convertVoiceToJSObject(Landroid/speech/tts/Voice;)Lcom/getcapacitor/JSObject;

    move-result-object v4

    .line 163
    .local v4, "obj":Lcom/getcapacitor/JSObject;
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 164
    .end local v3    # "supportedVoice":Landroid/speech/tts/Voice;
    .end local v4    # "obj":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 165
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/getcapacitor/JSArray;->from(Ljava/lang/Object;)Lcom/getcapacitor/JSArray;

    move-result-object v2

    .line 166
    .local v2, "result":Lcom/getcapacitor/JSArray;
    return-object v2
.end method

.method public getSupportedVoicesOrdered()Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroid/speech/tts/Voice;",
            ">;"
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getVoices()Ljava/util/Set;

    move-result-object v0

    .line 147
    .local v0, "supportedVoices":Ljava/util/Set;, "Ljava/util/Set<Landroid/speech/tts/Voice;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 148
    .local v1, "orderedVoices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/speech/tts/Voice;>;"
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/speech/tts/Voice;

    .line 149
    .local v3, "supportedVoice":Landroid/speech/tts/Voice;
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    .end local v3    # "supportedVoice":Landroid/speech/tts/Voice;
    goto :goto_0

    .line 153
    :cond_0
    new-instance v2, Lcom/getcapacitor/community/tts/TextToSpeech$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/getcapacitor/community/tts/TextToSpeech$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 155
    return-object v1
.end method

.method public isAvailable()Z
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->initializationStatus:I

    if-nez v0, :cond_0

    .line 184
    const/4 v0, 0x1

    return v0

    .line 186
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isLanguageSupported(Ljava/lang/String;)Z
    .locals 4
    .param p1, "lang"    # Ljava/lang/String;

    .line 190
    invoke-static {p1}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    .line 191
    .local v0, "locale":Ljava/util/Locale;
    iget-object v1, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1, v0}, Landroid/speech/tts/TextToSpeech;->isLanguageAvailable(Ljava/util/Locale;)I

    move-result v1

    .line 192
    .local v1, "result":I
    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    return v2
.end method

.method public onDestroy()V
    .locals 1

    .line 196
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_0

    .line 197
    return-void

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 200
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    .line 201
    return-void
.end method

.method public onInit(I)V
    .locals 0
    .param p1, "status"    # I

    .line 74
    iput p1, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->initializationStatus:I

    .line 75
    return-void
.end method

.method public openInstall()V
    .locals 4

    .line 170
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 171
    .local v0, "packageManager":Landroid/content/pm/PackageManager;
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 172
    .local v1, "installIntent":Landroid/content/Intent;
    const-string v2, "android.speech.tts.engine.CHECK_TTS_DATA"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 174
    const/high16 v2, 0x10000

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    .line 176
    .local v2, "resolveInfo":Landroid/content/pm/ResolveInfo;
    if-eqz v2, :cond_0

    .line 177
    const/high16 v3, 0x10000000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 178
    iget-object v3, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->context:Landroid/content/Context;

    invoke-virtual {v3, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 180
    :cond_0
    return-void
.end method

.method public speak(Ljava/lang/String;Ljava/lang/String;FFFILjava/lang/String;Lcom/getcapacitor/community/tts/SpeakResultCallback;)V
    .locals 10
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "lang"    # Ljava/lang/String;
    .param p3, "rate"    # F
    .param p4, "pitch"    # F
    .param p5, "volume"    # F
    .param p6, "voice"    # I
    .param p7, "callbackId"    # Ljava/lang/String;
    .param p8, "resultCallback"    # Lcom/getcapacitor/community/tts/SpeakResultCallback;

    .line 87
    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Lcom/getcapacitor/community/tts/TextToSpeech;->speak(Ljava/lang/String;Ljava/lang/String;FFFILjava/lang/String;Lcom/getcapacitor/community/tts/SpeakResultCallback;I)V

    .line 88
    return-void
.end method

.method public speak(Ljava/lang/String;Ljava/lang/String;FFFILjava/lang/String;Lcom/getcapacitor/community/tts/SpeakResultCallback;I)V
    .locals 5
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "lang"    # Ljava/lang/String;
    .param p3, "rate"    # F
    .param p4, "pitch"    # F
    .param p5, "volume"    # F
    .param p6, "voice"    # I
    .param p7, "callbackId"    # Ljava/lang/String;
    .param p8, "resultCallback"    # Lcom/getcapacitor/community/tts/SpeakResultCallback;
    .param p9, "queueStrategy"    # I

    .line 101
    const/4 v0, 0x1

    if-eq p9, v0, :cond_0

    .line 102
    invoke-virtual {p0}, Lcom/getcapacitor/community/tts/TextToSpeech;->stop()V

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->requests:Ljava/util/Map;

    invoke-interface {v0, p7, p8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    invoke-static {p2}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    .line 108
    .local v0, "locale":Ljava/util/Locale;
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 109
    .local v1, "ttsParams":Landroid/os/Bundle;
    const-string v2, "utteranceId"

    invoke-virtual {v1, v2, p7}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 110
    const-string v2, "volume"

    invoke-static {p5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 112
    iget-object v2, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v2, v0}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    .line 113
    iget-object v2, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v2, p3}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 114
    iget-object v2, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v2, p4}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I

    .line 116
    if-ltz p6, :cond_1

    .line 117
    invoke-virtual {p0}, Lcom/getcapacitor/community/tts/TextToSpeech;->getSupportedVoicesOrdered()Ljava/util/ArrayList;

    move-result-object v2

    .line 118
    .local v2, "supportedVoices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/speech/tts/Voice;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p6, v3, :cond_1

    .line 119
    invoke-virtual {v2, p6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/speech/tts/Voice;

    .line 120
    .local v3, "newVoice":Landroid/speech/tts/Voice;
    iget-object v4, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v4, v3}, Landroid/speech/tts/TextToSpeech;->setVoice(Landroid/speech/tts/Voice;)I

    .line 123
    .end local v2    # "supportedVoices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/speech/tts/Voice;>;"
    .end local v3    # "newVoice":Landroid/speech/tts/Voice;
    :cond_1
    iget-object v2, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v2, p1, p9, v1, p7}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I

    .line 124
    return-void
.end method

.method public stop()V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 128
    iget-object v0, p0, Lcom/getcapacitor/community/tts/TextToSpeech;->requests:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 129
    return-void
.end method
