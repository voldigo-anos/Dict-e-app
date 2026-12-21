.class public Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;
.super Ljava/lang/Object;
.source "TextRecognition.java"


# instance fields
.field private final plugin:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;


# direct methods
.method public constructor <init>(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;)V
    .locals 0
    .param p1, "plugin"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;->plugin:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;

    .line 25
    return-void
.end method

.method private createInputImageFromFilePath(Ljava/lang/String;)Lcom/google/mlkit/vision/common/InputImage;
    .locals 2
    .param p1, "path"    # Ljava/lang/String;

    .line 74
    :try_start_0
    iget-object v0, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;->plugin:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;

    invoke-virtual {v0}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/google/mlkit/vision/common/InputImage;->fromFilePath(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/mlkit/vision/common/InputImage;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 75
    :catch_0
    move-exception v0

    .line 76
    .local v0, "exception":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private createRecognizerOptionsForScript(Ljava/lang/String;)Lcom/google/mlkit/vision/text/TextRecognizerOptionsInterface;
    .locals 1
    .param p1, "script"    # Ljava/lang/String;

    .line 57
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "CHINESE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "JAPANESE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "DEVANAGARI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_3
    const-string v0, "KOREAN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 67
    sget-object v0, Lcom/google/mlkit/vision/text/latin/TextRecognizerOptions;->DEFAULT_OPTIONS:Lcom/google/mlkit/vision/text/latin/TextRecognizerOptions;

    return-object v0

    .line 65
    :pswitch_0
    new-instance v0, Lcom/google/mlkit/vision/text/korean/KoreanTextRecognizerOptions$Builder;

    invoke-direct {v0}, Lcom/google/mlkit/vision/text/korean/KoreanTextRecognizerOptions$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/google/mlkit/vision/text/korean/KoreanTextRecognizerOptions$Builder;->build()Lcom/google/mlkit/vision/text/korean/KoreanTextRecognizerOptions;

    move-result-object v0

    return-object v0

    .line 63
    :pswitch_1
    new-instance v0, Lcom/google/mlkit/vision/text/japanese/JapaneseTextRecognizerOptions$Builder;

    invoke-direct {v0}, Lcom/google/mlkit/vision/text/japanese/JapaneseTextRecognizerOptions$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/google/mlkit/vision/text/japanese/JapaneseTextRecognizerOptions$Builder;->build()Lcom/google/mlkit/vision/text/japanese/JapaneseTextRecognizerOptions;

    move-result-object v0

    return-object v0

    .line 61
    :pswitch_2
    new-instance v0, Lcom/google/mlkit/vision/text/devanagari/DevanagariTextRecognizerOptions$Builder;

    invoke-direct {v0}, Lcom/google/mlkit/vision/text/devanagari/DevanagariTextRecognizerOptions$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/google/mlkit/vision/text/devanagari/DevanagariTextRecognizerOptions$Builder;->build()Lcom/google/mlkit/vision/text/devanagari/DevanagariTextRecognizerOptions;

    move-result-object v0

    return-object v0

    .line 59
    :pswitch_3
    new-instance v0, Lcom/google/mlkit/vision/text/chinese/ChineseTextRecognizerOptions$Builder;

    invoke-direct {v0}, Lcom/google/mlkit/vision/text/chinese/ChineseTextRecognizerOptions$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/google/mlkit/vision/text/chinese/ChineseTextRecognizerOptions$Builder;->build()Lcom/google/mlkit/vision/text/chinese/ChineseTextRecognizerOptions;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7b84f6fc -> :sswitch_3
        -0x4922ad50 -> :sswitch_2
        0x1c82fb1 -> :sswitch_1
        0x5747a4cd -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$processImage$0(Lcom/google/mlkit/vision/text/TextRecognizer;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;Lcom/google/mlkit/vision/text/Text;)V
    .locals 1
    .param p0, "textRecognizer"    # Lcom/google/mlkit/vision/text/TextRecognizer;
    .param p1, "callback"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;
    .param p2, "text"    # Lcom/google/mlkit/vision/text/Text;

    .line 40
    invoke-interface {p0}, Lcom/google/mlkit/vision/text/TextRecognizer;->close()V

    .line 41
    new-instance v0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;

    invoke-direct {v0, p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;-><init>(Lcom/google/mlkit/vision/text/Text;)V

    .line 42
    .local v0, "result":Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;
    invoke-interface {p1, v0}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;->success(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;)V

    .line 43
    return-void
.end method

.method static synthetic lambda$processImage$1(Lcom/google/mlkit/vision/text/TextRecognizer;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V
    .locals 2
    .param p0, "textRecognizer"    # Lcom/google/mlkit/vision/text/TextRecognizer;
    .param p1, "callback"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;

    .line 45
    invoke-interface {p0}, Lcom/google/mlkit/vision/text/TextRecognizer;->close()V

    .line 46
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "processImage canceled."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;->error(Ljava/lang/Exception;)V

    .line 47
    return-void
.end method

.method static synthetic lambda$processImage$2(Lcom/google/mlkit/vision/text/TextRecognizer;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;Ljava/lang/Exception;)V
    .locals 0
    .param p0, "textRecognizer"    # Lcom/google/mlkit/vision/text/TextRecognizer;
    .param p1, "callback"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;
    .param p2, "exception"    # Ljava/lang/Exception;

    .line 49
    invoke-interface {p0}, Lcom/google/mlkit/vision/text/TextRecognizer;->close()V

    .line 50
    invoke-interface {p1, p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;->error(Ljava/lang/Exception;)V

    .line 51
    return-void
.end method

.method static synthetic lambda$processImage$3(Lcom/google/mlkit/vision/text/TextRecognizer;Lcom/google/mlkit/vision/common/InputImage;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V
    .locals 2
    .param p0, "textRecognizer"    # Lcom/google/mlkit/vision/text/TextRecognizer;
    .param p1, "inputImage"    # Lcom/google/mlkit/vision/common/InputImage;
    .param p2, "callback"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;

    .line 37
    nop

    .line 38
    invoke-interface {p0, p1}, Lcom/google/mlkit/vision/text/TextRecognizer;->process(Lcom/google/mlkit/vision/common/InputImage;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda1;-><init>(Lcom/google/mlkit/vision/text/TextRecognizer;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V

    .line 39
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda2;-><init>(Lcom/google/mlkit/vision/text/TextRecognizer;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V

    .line 44
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnCanceledListener(Lcom/google/android/gms/tasks/OnCanceledListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda3;-><init>(Lcom/google/mlkit/vision/text/TextRecognizer;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V

    .line 48
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    .line 52
    return-void
.end method


# virtual methods
.method public processImage(Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V
    .locals 5
    .param p1, "options"    # Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;",
            "Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback<",
            "Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;",
            ">;)V"
        }
    .end annotation

    .line 28
    .local p2, "callback":Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;, "Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback<Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;>;"
    invoke-virtual {p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;->createInputImageFromFilePath(Ljava/lang/String;)Lcom/google/mlkit/vision/common/InputImage;

    move-result-object v0

    .line 29
    .local v0, "inputImage":Lcom/google/mlkit/vision/common/InputImage;
    if-nez v0, :cond_0

    .line 30
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "image could not be loaded."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, v1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;->error(Ljava/lang/Exception;)V

    .line 31
    return-void

    .line 34
    :cond_0
    invoke-virtual {p1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/options/ProcessImageOptions;->getScript()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;->createRecognizerOptionsForScript(Ljava/lang/String;)Lcom/google/mlkit/vision/text/TextRecognizerOptionsInterface;

    move-result-object v1

    .line 35
    .local v1, "recognizerOptions":Lcom/google/mlkit/vision/text/TextRecognizerOptionsInterface;
    invoke-static {v1}, Lcom/google/mlkit/vision/text/TextRecognition;->getClient(Lcom/google/mlkit/vision/text/TextRecognizerOptionsInterface;)Lcom/google/mlkit/vision/text/TextRecognizer;

    move-result-object v2

    .line 36
    .local v2, "textRecognizer":Lcom/google/mlkit/vision/text/TextRecognizer;
    iget-object v3, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition;->plugin:Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;

    invoke-virtual {v3}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognitionPlugin;->getActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v3

    new-instance v4, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, v0, p2}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/TextRecognition$$ExternalSyntheticLambda0;-><init>(Lcom/google/mlkit/vision/text/TextRecognizer;Lcom/google/mlkit/vision/common/InputImage;Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/NonEmptyResultCallback;)V

    invoke-virtual {v3, v4}, Landroidx/appcompat/app/AppCompatActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 53
    return-void
.end method
