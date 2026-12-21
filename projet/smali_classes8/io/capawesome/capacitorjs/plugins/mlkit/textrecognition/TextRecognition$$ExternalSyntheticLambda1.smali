.class public final synthetic Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic f$0:Lcom/google/mlkit/vision/text/TextRecognizer;

.field public final synthetic f$1:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/google/mlkit/vision/text/TextRecognizer;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda1;->f$0:Lcom/google/mlkit/vision/text/TextRecognizer;

    iput-object p2, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda1;->f$1:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda1;->f$0:Lcom/google/mlkit/vision/text/TextRecognizer;

    iget-object v1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda1;->f$1:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;

    check-cast p1, Lcom/google/mlkit/vision/text/Text;

    invoke-static {v0, v1, p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;->lambda$processImage$0(Lcom/google/mlkit/vision/text/TextRecognizer;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;Lcom/google/mlkit/vision/text/Text;)V

    return-void
.end method
