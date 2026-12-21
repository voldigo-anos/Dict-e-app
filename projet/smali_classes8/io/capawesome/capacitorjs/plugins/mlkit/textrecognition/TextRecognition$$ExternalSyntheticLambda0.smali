.class public final synthetic Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/google/mlkit/vision/text/TextRecognizer;

.field public final synthetic f$1:Lcom/google/mlkit/vision/common/InputImage;

.field public final synthetic f$2:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/google/mlkit/vision/text/TextRecognizer;Lcom/google/mlkit/vision/common/InputImage;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;->f$0:Lcom/google/mlkit/vision/text/TextRecognizer;

    iput-object p2, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;->f$1:Lcom/google/mlkit/vision/common/InputImage;

    iput-object p3, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;->f$2:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;->f$0:Lcom/google/mlkit/vision/text/TextRecognizer;

    iget-object v1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;->f$1:Lcom/google/mlkit/vision/common/InputImage;

    iget-object v2, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;->f$2:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;

    invoke-static {v0, v1, v2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;->lambda$processImage$3(Lcom/google/mlkit/vision/text/TextRecognizer;Lcom/google/mlkit/vision/common/InputImage;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V

    return-void
.end method
