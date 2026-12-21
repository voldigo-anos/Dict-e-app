.class public Lcom/capacitorjs/plugins/haptics/Haptics;
.super Ljava/lang/Object;
.source "Haptics.java"


# instance fields
.field private selectionStarted:Z

.field private final vibrator:Landroid/os/Vibrator;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->selectionStarted:Z

    .line 17
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 18
    const-string v0, "vibrator_manager"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/VibratorManager;

    .line 19
    .local v0, "vibratorManager":Landroid/os/VibratorManager;
    invoke-virtual {v0}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object v1

    iput-object v1, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->vibrator:Landroid/os/Vibrator;

    .line 20
    .end local v0    # "vibratorManager":Landroid/os/VibratorManager;
    goto :goto_0

    .line 21
    :cond_0
    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/haptics/Haptics;->getDeprecatedVibrator(Landroid/content/Context;)Landroid/os/Vibrator;

    move-result-object v0

    iput-object v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->vibrator:Landroid/os/Vibrator;

    .line 23
    :goto_0
    return-void
.end method

.method private getDeprecatedVibrator(Landroid/content/Context;)Landroid/os/Vibrator;
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 27
    const-string v0, "vibrator"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    return-object v0
.end method

.method private vibratePre26(I)V
    .locals 3
    .param p1, "duration"    # I

    .line 40
    iget-object v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->vibrator:Landroid/os/Vibrator;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 41
    return-void
.end method

.method private vibratePre26([J)V
    .locals 2
    .param p1, "pattern"    # [J

    .line 45
    iget-object v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->vibrator:Landroid/os/Vibrator;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/os/Vibrator;->vibrate([JI)V

    .line 46
    return-void
.end method


# virtual methods
.method public performHaptics(Lcom/capacitorjs/plugins/haptics/arguments/HapticsVibrationType;)V
    .locals 4
    .param p1, "type"    # Lcom/capacitorjs/plugins/haptics/arguments/HapticsVibrationType;

    .line 63
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 64
    iget-object v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->vibrator:Landroid/os/Vibrator;

    invoke-interface {p1}, Lcom/capacitorjs/plugins/haptics/arguments/HapticsVibrationType;->getTimings()[J

    move-result-object v1

    invoke-interface {p1}, Lcom/capacitorjs/plugins/haptics/arguments/HapticsVibrationType;->getAmplitudes()[I

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/os/VibrationEffect;->createWaveform([J[II)Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-interface {p1}, Lcom/capacitorjs/plugins/haptics/arguments/HapticsVibrationType;->getOldSDKPattern()[J

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/capacitorjs/plugins/haptics/Haptics;->vibratePre26([J)V

    .line 68
    :goto_0
    return-void
.end method

.method public selectionChanged()V
    .locals 1

    .line 53
    iget-boolean v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->selectionStarted:Z

    if-eqz v0, :cond_0

    .line 54
    new-instance v0, Lcom/capacitorjs/plugins/haptics/arguments/HapticsSelectionType;

    invoke-direct {v0}, Lcom/capacitorjs/plugins/haptics/arguments/HapticsSelectionType;-><init>()V

    invoke-virtual {p0, v0}, Lcom/capacitorjs/plugins/haptics/Haptics;->performHaptics(Lcom/capacitorjs/plugins/haptics/arguments/HapticsVibrationType;)V

    .line 56
    :cond_0
    return-void
.end method

.method public selectionEnd()V
    .locals 1

    .line 59
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->selectionStarted:Z

    .line 60
    return-void
.end method

.method public selectionStart()V
    .locals 1

    .line 49
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->selectionStarted:Z

    .line 50
    return-void
.end method

.method public vibrate(I)V
    .locals 4
    .param p1, "duration"    # I

    .line 31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 32
    iget-object v0, p0, Lcom/capacitorjs/plugins/haptics/Haptics;->vibrator:Landroid/os/Vibrator;

    int-to-long v1, p1

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    goto :goto_0

    .line 34
    :cond_0
    invoke-direct {p0, p1}, Lcom/capacitorjs/plugins/haptics/Haptics;->vibratePre26(I)V

    .line 36
    :goto_0
    return-void
.end method
