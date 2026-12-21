.class Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;
.super Ljava/lang/Object;
.source "TextRecognitionPlugin.java"

# interfaces
.implements Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->processImage(Lcom/getcapacitor/PluginCall;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback<",
        "Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;

.field final synthetic val$call:Lcom/getcapacitor/PluginCall;


# direct methods
.method constructor <init>(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;Lcom/getcapacitor/PluginCall;)V
    .locals 0
    .param p1, "this$0"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;->this$0:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;

    iput-object p2, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;->val$call:Lcom/getcapacitor/PluginCall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/Exception;)V
    .locals 2
    .param p1, "exception"    # Ljava/lang/Exception;

    .line 44
    iget-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;->this$0:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;

    iget-object v1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;->val$call:Lcom/getcapacitor/PluginCall;

    invoke-static {v0, v1, p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->-$$Nest$mrejectCall(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;Lcom/getcapacitor/PluginCall;Ljava/lang/Exception;)V

    .line 45
    return-void
.end method

.method public success(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;)V
    .locals 2
    .param p1, "result"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;

    .line 39
    iget-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;->this$0:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;

    iget-object v1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;->val$call:Lcom/getcapacitor/PluginCall;

    invoke-static {v0, v1, p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->-$$Nest$mresolveCall(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;Lcom/getcapacitor/PluginCall;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;)V

    .line 40
    return-void
.end method

.method public bridge synthetic success(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 36
    check-cast p1, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;

    invoke-virtual {p0, p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin$1;->success(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;)V

    return-void
.end method
