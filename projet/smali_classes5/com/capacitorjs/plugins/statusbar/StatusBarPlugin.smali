.class public Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;
.super Lcom/getcapacitor/Plugin;
.source "StatusBarPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "StatusBar"
.end annotation


# instance fields
.field private implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;


# direct methods
.method public static synthetic $r8$lambda$EPa7ADVo4BD3itNDWDVPPhby4e0(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->lambda$setStyle$1(Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Yxlblg-NX_0ZykqLoWepo7egwI0(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Lcom/getcapacitor/PluginCall;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->lambda$show$4(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZOj42R6rnpXtcKxK33qKvKcZuGk(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Lcom/getcapacitor/PluginCall;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->lambda$hide$3(Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public static synthetic $r8$lambda$h9wZWcui9IZ2VqJniHFP693ZMzA(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->lambda$setBackgroundColor$2(Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kTtim1tmqlrbQOOvwR16eG4YdWk(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Ljava/lang/Boolean;Lcom/getcapacitor/PluginCall;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->lambda$setOverlaysWebView$5(Ljava/lang/Boolean;Lcom/getcapacitor/PluginCall;)V

    return-void
.end method

.method public static synthetic $r8$lambda$v7gsFlEtoulAPznaKNTITDEcz3s(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Ljava/lang/String;Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->lambda$load$0(Ljava/lang/String;Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method private getStatusBarConfig()Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;
    .locals 5

    .line 25
    new-instance v0, Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;

    invoke-direct {v0}, Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;-><init>()V

    .line 26
    .local v0, "config":Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v1

    const-string v2, "backgroundColor"

    invoke-virtual {v1, v2}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 27
    .local v1, "backgroundColor":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 29
    :try_start_0
    invoke-static {v1}, Lcom/getcapacitor/util/WebColor;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;->setBackgroundColor(Ljava/lang/Integer;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    goto :goto_0

    .line 30
    :catch_0
    move-exception v2

    .line 31
    .local v2, "ex":Ljava/lang/IllegalArgumentException;
    const-string v3, "Background color not applied"

    invoke-static {v3}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;)V

    .line 34
    .end local v2    # "ex":Ljava/lang/IllegalArgumentException;
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v2

    const-string v3, "style"

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;->getStyle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->styleFromConfig(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;->setStyle(Ljava/lang/String;)V

    .line 35
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v2

    const-string v3, "overlaysWebView"

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;->isOverlaysWebView()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/getcapacitor/PluginConfig;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;->setOverlaysWebView(Z)V

    .line 36
    return-object v0
.end method

.method private synthetic lambda$hide$3(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;

    .line 96
    iget-object v0, p0, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/statusbar/StatusBar;->hide()V

    .line 97
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 98
    return-void
.end method

.method private synthetic lambda$load$0(Ljava/lang/String;Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;)V
    .locals 2
    .param p1, "eventName"    # Ljava/lang/String;
    .param p2, "info"    # Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;

    .line 21
    invoke-direct {p0, p2}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->toJSObject(Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;)Lcom/getcapacitor/JSObject;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->notifyListeners(Ljava/lang/String;Lcom/getcapacitor/JSObject;Z)V

    return-void
.end method

.method private synthetic lambda$setBackgroundColor$2(Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "color"    # Ljava/lang/String;
    .param p2, "call"    # Lcom/getcapacitor/PluginCall;

    .line 83
    :try_start_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/getcapacitor/util/WebColor;->parseColor(Ljava/lang/String;)I

    move-result v0

    .line 84
    .local v0, "parsedColor":I
    iget-object v1, p0, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;

    invoke-virtual {v1, v0}, Lcom/capacitorjs/plugins/statusbar/StatusBar;->setBackgroundColor(I)V

    .line 85
    invoke-virtual {p2}, Lcom/getcapacitor/PluginCall;->resolve()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    .end local v0    # "parsedColor":I
    goto :goto_0

    .line 86
    :catch_0
    move-exception v0

    .line 87
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    const-string v1, "Invalid color provided. Must be a hex string (ex: #ff0000"

    invoke-virtual {p2, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 89
    .end local v0    # "ex":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method

.method private synthetic lambda$setOverlaysWebView$5(Ljava/lang/Boolean;Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "overlay"    # Ljava/lang/Boolean;
    .param p2, "call"    # Lcom/getcapacitor/PluginCall;

    .line 120
    iget-object v0, p0, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;

    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBar;->setOverlaysWebView(Ljava/lang/Boolean;)V

    .line 121
    invoke-virtual {p2}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 122
    return-void
.end method

.method private synthetic lambda$setStyle$1(Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "style"    # Ljava/lang/String;
    .param p2, "call"    # Lcom/getcapacitor/PluginCall;

    .line 68
    iget-object v0, p0, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;

    invoke-virtual {v0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBar;->setStyle(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p2}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 70
    return-void
.end method

.method private synthetic lambda$show$4(Lcom/getcapacitor/PluginCall;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;

    .line 105
    iget-object v0, p0, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/statusbar/StatusBar;->show()V

    .line 106
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 107
    return-void
.end method

.method private styleFromConfig(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "style"    # Ljava/lang/String;

    .line 40
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "darkcontent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_1
    const-string v1, "default"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v1, "lightcontent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_3
    const-string v1, "light"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_4
    const-string v1, "dark"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 49
    const-string v0, "DEFAULT"

    return-object v0

    .line 46
    :pswitch_0
    const-string v0, "LIGHT"

    return-object v0

    .line 43
    :pswitch_1
    const-string v0, "DARK"

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2eef76 -> :sswitch_4
        0x6233516 -> :sswitch_3
        0x20d83aa3 -> :sswitch_2
        0x5c13d641 -> :sswitch_1
        0x63781443 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private toJSObject(Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;)Lcom/getcapacitor/JSObject;
    .locals 3
    .param p1, "info"    # Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;

    .line 126
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 127
    .local v0, "data":Lcom/getcapacitor/JSObject;
    const-string v1, "visible"

    invoke-virtual {p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;->isVisible()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 128
    const-string v1, "style"

    invoke-virtual {p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;->getStyle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 129
    const-string v1, "color"

    invoke-virtual {p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;->getColor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 130
    const-string v1, "overlays"

    invoke-virtual {p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;->isOverlays()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Z)Lcom/getcapacitor/JSObject;

    .line 131
    const-string v1, "height"

    invoke-virtual {p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 132
    return-object v0
.end method


# virtual methods
.method public getInfo(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/statusbar/StatusBar;->getInfo()Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;

    move-result-object v0

    .line 113
    .local v0, "info":Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;
    invoke-direct {p0, v0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->toJSObject(Lcom/capacitorjs/plugins/statusbar/StatusBarInfo;)Lcom/getcapacitor/JSObject;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 114
    return-void
.end method

.method protected handleOnConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .line 55
    invoke-super {p0, p1}, Lcom/getcapacitor/Plugin;->handleOnConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 56
    iget-object v0, p0, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/statusbar/StatusBar;->updateStyle()V

    .line 57
    return-void
.end method

.method public hide(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 95
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    new-instance v1, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda2;-><init>(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v0, v1}, Lcom/getcapacitor/Bridge;->executeOnMainThread(Ljava/lang/Runnable;)V

    .line 99
    return-void
.end method

.method public load()V
    .locals 4

    .line 20
    invoke-direct {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getStatusBarConfig()Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;

    move-result-object v0

    .line 21
    .local v0, "config":Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;
    new-instance v1, Lcom/capacitorjs/plugins/statusbar/StatusBar;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v2

    new-instance v3, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda5;-><init>(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;)V

    invoke-direct {v1, v2, v0, v3}, Lcom/capacitorjs/plugins/statusbar/StatusBar;-><init>(Landroidx/appcompat/app/AppCompatActivity;Lcom/capacitorjs/plugins/statusbar/StatusBarConfig;Lcom/capacitorjs/plugins/statusbar/StatusBar$ChangeListener;)V

    iput-object v1, p0, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->implementation:Lcom/capacitorjs/plugins/statusbar/StatusBar;

    .line 22
    return-void
.end method

.method public setBackgroundColor(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 75
    const-string v0, "color"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    .local v0, "color":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 77
    const-string v1, "Color must be provided"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 78
    return-void

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v1

    new-instance v2, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda1;-><init>(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v1, v2}, Lcom/getcapacitor/Bridge;->executeOnMainThread(Ljava/lang/Runnable;)V

    .line 90
    return-void
.end method

.method public setOverlaysWebView(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 118
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "overlay"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v0

    .line 119
    .local v0, "overlay":Ljava/lang/Boolean;
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v1

    new-instance v2, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda4;-><init>(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Ljava/lang/Boolean;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v1, v2}, Lcom/getcapacitor/Bridge;->executeOnMainThread(Ljava/lang/Runnable;)V

    .line 123
    return-void
.end method

.method public setStyle(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 61
    const-string v0, "style"

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 62
    .local v0, "style":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 63
    const-string v1, "Style must be provided"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 64
    return-void

    .line 67
    :cond_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v1

    new-instance v2, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda3;-><init>(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Ljava/lang/String;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v1, v2}, Lcom/getcapacitor/Bridge;->executeOnMainThread(Ljava/lang/Runnable;)V

    .line 71
    return-void
.end method

.method public show(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 104
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;->getBridge()Lcom/getcapacitor/Bridge;

    move-result-object v0

    new-instance v1, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin$$ExternalSyntheticLambda0;-><init>(Lcom/capacitorjs/plugins/statusbar/StatusBarPlugin;Lcom/getcapacitor/PluginCall;)V

    invoke-virtual {v0, v1}, Lcom/getcapacitor/Bridge;->executeOnMainThread(Ljava/lang/Runnable;)V

    .line 108
    return-void
.end method
