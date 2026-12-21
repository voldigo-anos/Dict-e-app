.class public Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;
.super Lcom/getcapacitor/Plugin;
.source "SplashScreenPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "SplashScreen"
.end annotation


# instance fields
.field private config:Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;

.field private splashScreen:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method private getSettings(Lcom/getcapacitor/PluginCall;)Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;

    .line 68
    new-instance v0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;

    invoke-direct {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;-><init>()V

    .line 69
    .local v0, "settings":Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;
    const-string v1, "showDuration"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 70
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;->setShowDuration(Ljava/lang/Integer;)V

    .line 72
    :cond_0
    const-string v1, "fadeInDuration"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 73
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;->setFadeInDuration(Ljava/lang/Integer;)V

    .line 75
    :cond_1
    const-string v1, "fadeOutDuration"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 76
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;->setFadeOutDuration(Ljava/lang/Integer;)V

    .line 78
    :cond_2
    const-string v1, "autoHide"

    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 79
    invoke-virtual {p1, v1}, Lcom/getcapacitor/PluginCall;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;->setAutoHide(Z)V

    .line 81
    :cond_3
    return-object v0
.end method

.method private getSplashScreenConfig()Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;
    .locals 14

    .line 85
    new-instance v0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;

    invoke-direct {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;-><init>()V

    .line 86
    .local v0, "config":Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v1

    const-string v2, "backgroundColor"

    invoke-virtual {v1, v2}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 87
    .local v1, "backgroundColor":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 89
    :try_start_0
    invoke-static {v1}, Lcom/getcapacitor/util/WebColor;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setBackgroundColor(Ljava/lang/Integer;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    goto :goto_0

    .line 90
    :catch_0
    move-exception v2

    .line 91
    .local v2, "ex":Ljava/lang/IllegalArgumentException;
    const-string v3, "Background color not applied"

    invoke-static {v3}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;)V

    .line 94
    .end local v2    # "ex":Ljava/lang/IllegalArgumentException;
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v2

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->getLaunchShowDuration()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v4, "launchShowDuration"

    invoke-virtual {v2, v4, v3}, Lcom/getcapacitor/PluginConfig;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 95
    .local v2, "duration":Ljava/lang/Integer;
    invoke-virtual {v0, v2}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setLaunchShowDuration(Ljava/lang/Integer;)V

    .line 96
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v3

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->getLaunchFadeOutDuration()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const-string v5, "launchFadeOutDuration"

    invoke-virtual {v3, v5, v4}, Lcom/getcapacitor/PluginConfig;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 97
    .local v3, "fadeOutDuration":Ljava/lang/Integer;
    invoke-virtual {v0, v3}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setLaunchFadeOutDuration(Ljava/lang/Integer;)V

    .line 98
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v4

    const-string v5, "launchAutoHide"

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->isLaunchAutoHide()Z

    move-result v6

    invoke-virtual {v4, v5, v6}, Lcom/getcapacitor/PluginConfig;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 99
    .local v4, "autohide":Ljava/lang/Boolean;
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v0, v5}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setLaunchAutoHide(Z)V

    .line 100
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v5

    const-string v6, "androidSplashResourceName"

    invoke-virtual {v5, v6}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 101
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v5

    invoke-virtual {v5, v6}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setResourceName(Ljava/lang/String;)V

    .line 103
    :cond_1
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v5

    const-string v6, "splashImmersive"

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->isImmersive()Z

    move-result v7

    invoke-virtual {v5, v6, v7}, Lcom/getcapacitor/PluginConfig;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 104
    .local v5, "immersive":Ljava/lang/Boolean;
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual {v0, v6}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setImmersive(Z)V

    .line 106
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v6

    const-string v7, "splashFullScreen"

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->isFullScreen()Z

    move-result v8

    invoke-virtual {v6, v7, v8}, Lcom/getcapacitor/PluginConfig;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 107
    .local v6, "fullScreen":Ljava/lang/Boolean;
    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-virtual {v0, v7}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setFullScreen(Z)V

    .line 109
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v7

    const-string v8, "androidSpinnerStyle"

    invoke-virtual {v7, v8}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 110
    .local v7, "spinnerStyle":Ljava/lang/String;
    if-eqz v7, :cond_3

    .line 111
    const v8, 0x101007a

    .line 113
    .local v8, "spinnerBarStyle":I
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    move-result v10

    sparse-switch v10, :sswitch_data_0

    :cond_2
    goto :goto_1

    :sswitch_0
    const-string v10, "inverse"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x3

    goto :goto_2

    :sswitch_1
    const-string v10, "horizontal"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x0

    goto :goto_2

    :sswitch_2
    const-string v10, "smallinverse"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x4

    goto :goto_2

    :sswitch_3
    const-string v10, "small"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x1

    goto :goto_2

    :sswitch_4
    const-string v10, "large"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x2

    goto :goto_2

    :sswitch_5
    const-string v10, "largeinverse"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/4 v9, 0x5

    goto :goto_2

    :goto_1
    const/4 v9, -0x1

    :goto_2
    packed-switch v9, :pswitch_data_0

    goto :goto_3

    .line 130
    :pswitch_0
    const v8, 0x1010289

    goto :goto_3

    .line 127
    :pswitch_1
    const v8, 0x1010288

    .line 128
    goto :goto_3

    .line 124
    :pswitch_2
    const v8, 0x1010287

    .line 125
    goto :goto_3

    .line 121
    :pswitch_3
    const v8, 0x101007a

    .line 122
    goto :goto_3

    .line 118
    :pswitch_4
    const v8, 0x1010079

    .line 119
    goto :goto_3

    .line 115
    :pswitch_5
    const v8, 0x1010078

    .line 116
    nop

    .line 133
    :goto_3
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setSpinnerStyle(Ljava/lang/Integer;)V

    .line 135
    .end local v8    # "spinnerBarStyle":I
    :cond_3
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v8

    const-string v9, "spinnerColor"

    invoke-virtual {v8, v9}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 136
    .local v8, "spinnerColor":Ljava/lang/String;
    if-eqz v8, :cond_4

    .line 138
    :try_start_1
    invoke-static {v8}, Lcom/getcapacitor/util/WebColor;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setSpinnerColor(Ljava/lang/Integer;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 141
    goto :goto_4

    .line 139
    :catch_1
    move-exception v9

    .line 140
    .local v9, "ex":Ljava/lang/IllegalArgumentException;
    const-string v10, "Spinner color not applied"

    invoke-static {v10}, Lcom/getcapacitor/Logger;->debug(Ljava/lang/String;)V

    .line 143
    .end local v9    # "ex":Ljava/lang/IllegalArgumentException;
    :cond_4
    :goto_4
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v9

    const-string v10, "androidScaleType"

    invoke-virtual {v9, v10}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 144
    .local v9, "scaleTypeName":Ljava/lang/String;
    if-eqz v9, :cond_5

    .line 145
    const/4 v10, 0x0

    .line 147
    .local v10, "scaleType":Landroid/widget/ImageView$ScaleType;
    :try_start_2
    invoke-static {v9}, Landroid/widget/ImageView$ScaleType;->valueOf(Ljava/lang/String;)Landroid/widget/ImageView$ScaleType;

    move-result-object v11
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    .line 150
    .end local v10    # "scaleType":Landroid/widget/ImageView$ScaleType;
    .local v11, "scaleType":Landroid/widget/ImageView$ScaleType;
    goto :goto_5

    .line 148
    .end local v11    # "scaleType":Landroid/widget/ImageView$ScaleType;
    .restart local v10    # "scaleType":Landroid/widget/ImageView$ScaleType;
    :catch_2
    move-exception v11

    .line 149
    .local v11, "ex":Ljava/lang/IllegalArgumentException;
    sget-object v10, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    move-object v11, v10

    .line 151
    .end local v10    # "scaleType":Landroid/widget/ImageView$ScaleType;
    .local v11, "scaleType":Landroid/widget/ImageView$ScaleType;
    :goto_5
    invoke-virtual {v0, v11}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 154
    .end local v11    # "scaleType":Landroid/widget/ImageView$ScaleType;
    :cond_5
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v10

    const-string v11, "showSpinner"

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->isShowSpinner()Z

    move-result v12

    invoke-virtual {v10, v11, v12}, Lcom/getcapacitor/PluginConfig;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    .line 155
    .local v10, "showSpinner":Ljava/lang/Boolean;
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    invoke-virtual {v0, v11}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setShowSpinner(Z)V

    .line 157
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v11

    const-string v12, "useDialog"

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->isUsingDialog()Z

    move-result v13

    invoke-virtual {v11, v12, v13}, Lcom/getcapacitor/PluginConfig;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    .line 158
    .local v11, "useDialog":Ljava/lang/Boolean;
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    invoke-virtual {v0, v12}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setUsingDialog(Z)V

    .line 160
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v12

    const-string v13, "layoutName"

    invoke-virtual {v12, v13}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_6

    .line 161
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getConfig()Lcom/getcapacitor/PluginConfig;

    move-result-object v12

    invoke-virtual {v12, v13}, Lcom/getcapacitor/PluginConfig;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->setLayoutName(Ljava/lang/String;)V

    .line 164
    :cond_6
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7580e86b -> :sswitch_5
        0x61fbb3b -> :sswitch_4
        0x6879507 -> :sswitch_3
        0x3eb0e049 -> :sswitch_2
        0x52b58c24 -> :sswitch_1
        0x74d1db30 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected handleOnDestroy()V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->splashScreen:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;->onDestroy()V

    .line 65
    return-void
.end method

.method protected handleOnPause()V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->splashScreen:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;->onPause()V

    .line 60
    return-void
.end method

.method public hide(Lcom/getcapacitor/PluginCall;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->config:Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->isUsingDialog()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 50
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->splashScreen:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;->hideDialog(Landroidx/appcompat/app/AppCompatActivity;)V

    goto :goto_0

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->splashScreen:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getSettings(Lcom/getcapacitor/PluginCall;)Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;->hide(Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;)V

    .line 54
    :goto_0
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    .line 55
    return-void
.end method

.method public load()V
    .locals 3

    .line 19
    invoke-direct {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getSplashScreenConfig()Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->config:Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;

    .line 20
    new-instance v0, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->config:Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;

    invoke-direct {v0, v1, v2}, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;-><init>(Landroid/content/Context;Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;)V

    iput-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->splashScreen:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    .line 21
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->isMinimumWebViewInstalled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->bridge:Lcom/getcapacitor/Bridge;

    invoke-virtual {v0}, Lcom/getcapacitor/Bridge;->getConfig()Lcom/getcapacitor/CapConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/getcapacitor/CapConfig;->getErrorPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->config:Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;

    invoke-virtual {v0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenConfig;->isLaunchAutoHide()Z

    move-result v0

    if-nez v0, :cond_0

    .line 22
    return-void

    .line 24
    :cond_0
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->splashScreen:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;->showOnLaunch(Landroidx/appcompat/app/AppCompatActivity;)V

    .line 26
    return-void
.end method

.method public show(Lcom/getcapacitor/PluginCall;)V
    .locals 4
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->splashScreen:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    .line 31
    invoke-virtual {p0}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v1

    .line 32
    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;->getSettings(Lcom/getcapacitor/PluginCall;)Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;

    move-result-object v2

    new-instance v3, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin$1;

    invoke-direct {v3, p0, p1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin$1;-><init>(Lcom/capacitorjs/plugins/splashscreen/SplashScreenPlugin;Lcom/getcapacitor/PluginCall;)V

    .line 30
    invoke-virtual {v0, v1, v2, v3}, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;->show(Landroidx/appcompat/app/AppCompatActivity;Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;Lcom/capacitorjs/plugins/splashscreen/SplashListener;)V

    .line 45
    return-void
.end method
