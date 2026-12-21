.class public Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;
.super Ljava/lang/Object;
.source "ProcessImageOptions.java"


# instance fields
.field private final path:Ljava/lang/String;

.field private final script:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-string v0, "path"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 17
    .local v0, "path":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 20
    iput-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;->path:Ljava/lang/String;

    .line 21
    invoke-static {p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;->getScriptFromCall(Lcom/getcapacitor/PluginCall;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;->script:Ljava/lang/String;

    .line 22
    return-void

    .line 18
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "path must be provided."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static getScriptFromCall(Lcom/getcapacitor/PluginCall;)Ljava/lang/String;
    .locals 3
    .param p0, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    const-string v0, "script"

    const-string v1, "LATIN"

    invoke-virtual {p0, v0, v1}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 37
    .local v0, "script":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "CHINESE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "JAPANESE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_3
    const-string v1, "DEVANAGARI"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_4
    const-string v1, "KOREAN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 45
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "script is invalid."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 43
    :pswitch_0
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7b84f6fc -> :sswitch_4
        -0x4922ad50 -> :sswitch_3
        0x1c82fb1 -> :sswitch_2
        0x44dcae4 -> :sswitch_1
        0x5747a4cd -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getPath()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getScript()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;->script:Ljava/lang/String;

    return-object v0
.end method
