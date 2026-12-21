.class public Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;
.super Lcom/getcapacitor/Plugin;
.source "TextRecognitionPlugin.java"


# annotations
.annotation runtime Lcom/getcapacitor/annotation/CapacitorPlugin;
    name = "TextRecognition"
.end annotation


# static fields
.field public static final ERROR_LOAD_IMAGE_FAILED:Ljava/lang/String; = "image could not be loaded."

.field public static final ERROR_PATH_MISSING:Ljava/lang/String; = "path must be provided."

.field public static final ERROR_PROCESS_IMAGE_CANCELED:Ljava/lang/String; = "processImage canceled."

.field public static final ERROR_SCRIPT_INVALID:Ljava/lang/String; = "script is invalid."

.field public static final ERROR_UNKNOWN_ERROR:Ljava/lang/String; = "An unknown error occurred."

.field public static final TAG:Ljava/lang/String; = "TextRecognition"


# instance fields
.field private implementation:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;


# direct methods
.method static bridge synthetic -$$Nest$mrejectCall(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->rejectCall(Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresolveCall(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;Lcom/getcapacitor/PluginCall;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->resolveCall(Lcom/getcapacitor/PluginCall;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/getcapacitor/Plugin;-><init>()V

    return-void
.end method

.method private rejectCall(Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V
    .locals 2
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .param p2, "exception"    # Ljava/lang/Exception;

    .line 55
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 56
    .local v0, "message":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 57
    const-string v0, "An unknown error occurred."

    .line 59
    :cond_0
    const-string v1, "TextRecognition"

    invoke-static {v1, v0, p2}, Lcom/getcapacitor/Logger;->error(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 60
    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->reject(Ljava/lang/String;)V

    .line 61
    return-void
.end method

.method private resolveCall(Lcom/getcapacitor/PluginCall;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;)V
    .locals 1
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .param p2, "result"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;

    .line 64
    if-nez p2, :cond_0

    .line 65
    invoke-virtual {p1}, Lcom/getcapacitor/PluginCall;->resolve()V

    goto :goto_0

    .line 67
    :cond_0
    invoke-interface {p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;->toJSObject()Lcom/getcapacitor/JSObject;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/getcapacitor/PluginCall;->resolve(Lcom/getcapacitor/JSObject;)V

    .line 69
    :goto_0
    return-void
.end method


# virtual methods
.method public load()V
    .locals 1

    .line 29
    new-instance v0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;

    invoke-direct {v0, p0}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;-><init>(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;)V

    iput-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->implementation:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;

    .line 30
    return-void
.end method

.method public processImage(Lcom/getcapacitor/PluginCall;)V
    .locals 3
    .param p1, "call"    # Lcom/getcapacitor/PluginCall;
    .annotation runtime Lcom/getcapacitor/PluginMethod;
    .end annotation

    .line 35
    :try_start_0
    new-instance v0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;

    invoke-direct {v0, p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;-><init>(Lcom/getcapacitor/PluginCall;)V

    .line 36
    .local v0, "options":Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;
    new-instance v1, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;

    invoke-direct {v1, p0, p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;-><init>(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;Lcom/getcapacitor/PluginCall;)V

    .line 48
    .local v1, "callback":Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;, "Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback<Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;>;"
    iget-object v2, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->implementation:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;

    invoke-virtual {v2, v0, v1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;->processImage(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    .end local v0    # "options":Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;
    .end local v1    # "callback":Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;, "Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback<Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;>;"
    goto :goto_0

    .line 49
    :catch_0
    move-exception v0

    .line 50
    .local v0, "exception":Ljava/lang/Exception;
    invoke-direct {p0, p1, v0}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->rejectCall(Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V

    .line 52
    .end local v0    # "exception":Ljava/lang/Exception;
    :goto_0
    return-void
.end method
