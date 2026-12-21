.class public Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;
.super Ljava/lang/Object;
.source "ProcessImageResult.java"

# interfaces
.implements Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/interfaces/Result;


# instance fields
.field private final text:Lcom/google/mlkit/vision/text/Text;


# direct methods
.method public constructor <init>(Lcom/google/mlkit/vision/text/Text;)V
    .locals 0
    .param p1, "text"    # Lcom/google/mlkit/vision/text/Text;

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->text:Lcom/google/mlkit/vision/text/Text;

    .line 20
    return-void
.end method

.method private createBlocksResult(Ljava/util/List;)Lcom/getcapacitor/JSArray;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/mlkit/vision/text/Text$TextBlock;",
            ">;)",
            "Lcom/getcapacitor/JSArray;"
        }
    .end annotation

    .line 32
    .local p1, "blocks":Ljava/util/List;, "Ljava/util/List<Lcom/google/mlkit/vision/text/Text$TextBlock;>;"
    new-instance v0, Lcom/getcapacitor/JSArray;

    invoke-direct {v0}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 33
    .local v0, "result":Lcom/getcapacitor/JSArray;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/mlkit/vision/text/Text$TextBlock;

    .line 34
    .local v2, "block":Lcom/google/mlkit/vision/text/Text$TextBlock;
    new-instance v3, Lcom/getcapacitor/JSObject;

    invoke-direct {v3}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 35
    .local v3, "blockResult":Lcom/getcapacitor/JSObject;
    const-string v4, "text"

    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$TextBlock;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 36
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$TextBlock;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putBoundingBox(Lcom/getcapacitor/JSObject;Landroid/graphics/Rect;)V

    .line 37
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$TextBlock;->getCornerPoints()[Landroid/graphics/Point;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putCornerPoints(Lcom/getcapacitor/JSObject;[Landroid/graphics/Point;)V

    .line 38
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$TextBlock;->getRecognizedLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putRecognizedLanguage(Lcom/getcapacitor/JSObject;Ljava/lang/String;)V

    .line 39
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$TextBlock;->getLines()Ljava/util/List;

    move-result-object v4

    invoke-direct {p0, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->createLinesResult(Ljava/util/List;)Lcom/getcapacitor/JSArray;

    move-result-object v4

    const-string v5, "lines"

    invoke-virtual {v3, v5, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 40
    invoke-virtual {v0, v3}, Lcom/getcapacitor/JSArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 41
    .end local v2    # "block":Lcom/google/mlkit/vision/text/Text$TextBlock;
    .end local v3    # "blockResult":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 42
    :cond_0
    return-object v0
.end method

.method private createElementsResult(Ljava/util/List;)Lcom/getcapacitor/JSArray;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/mlkit/vision/text/Text$Element;",
            ">;)",
            "Lcom/getcapacitor/JSArray;"
        }
    .end annotation

    .line 60
    .local p1, "elements":Ljava/util/List;, "Ljava/util/List<Lcom/google/mlkit/vision/text/Text$Element;>;"
    new-instance v0, Lcom/getcapacitor/JSArray;

    invoke-direct {v0}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 61
    .local v0, "result":Lcom/getcapacitor/JSArray;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/mlkit/vision/text/Text$Element;

    .line 62
    .local v2, "element":Lcom/google/mlkit/vision/text/Text$Element;
    new-instance v3, Lcom/getcapacitor/JSObject;

    invoke-direct {v3}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 63
    .local v3, "elementResult":Lcom/getcapacitor/JSObject;
    const-string v4, "text"

    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Element;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 64
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Element;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putBoundingBox(Lcom/getcapacitor/JSObject;Landroid/graphics/Rect;)V

    .line 65
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Element;->getCornerPoints()[Landroid/graphics/Point;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putCornerPoints(Lcom/getcapacitor/JSObject;[Landroid/graphics/Point;)V

    .line 66
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Element;->getRecognizedLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putRecognizedLanguage(Lcom/getcapacitor/JSObject;Ljava/lang/String;)V

    .line 67
    invoke-virtual {v0, v3}, Lcom/getcapacitor/JSArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 68
    .end local v2    # "element":Lcom/google/mlkit/vision/text/Text$Element;
    .end local v3    # "elementResult":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 69
    :cond_0
    return-object v0
.end method

.method private createLinesResult(Ljava/util/List;)Lcom/getcapacitor/JSArray;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/mlkit/vision/text/Text$Line;",
            ">;)",
            "Lcom/getcapacitor/JSArray;"
        }
    .end annotation

    .line 46
    .local p1, "lines":Ljava/util/List;, "Ljava/util/List<Lcom/google/mlkit/vision/text/Text$Line;>;"
    new-instance v0, Lcom/getcapacitor/JSArray;

    invoke-direct {v0}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 47
    .local v0, "result":Lcom/getcapacitor/JSArray;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/mlkit/vision/text/Text$Line;

    .line 48
    .local v2, "line":Lcom/google/mlkit/vision/text/Text$Line;
    new-instance v3, Lcom/getcapacitor/JSObject;

    invoke-direct {v3}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 49
    .local v3, "lineResult":Lcom/getcapacitor/JSObject;
    const-string v4, "text"

    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Line;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 50
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Line;->getBoundingBox()Landroid/graphics/Rect;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putBoundingBox(Lcom/getcapacitor/JSObject;Landroid/graphics/Rect;)V

    .line 51
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Line;->getCornerPoints()[Landroid/graphics/Point;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putCornerPoints(Lcom/getcapacitor/JSObject;[Landroid/graphics/Point;)V

    .line 52
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Line;->getRecognizedLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->putRecognizedLanguage(Lcom/getcapacitor/JSObject;Ljava/lang/String;)V

    .line 53
    invoke-virtual {v2}, Lcom/google/mlkit/vision/text/Text$Line;->getElements()Ljava/util/List;

    move-result-object v4

    invoke-direct {p0, v4}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->createElementsResult(Ljava/util/List;)Lcom/getcapacitor/JSArray;

    move-result-object v4

    const-string v5, "elements"

    invoke-virtual {v3, v5, v4}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 54
    invoke-virtual {v0, v3}, Lcom/getcapacitor/JSArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 55
    .end local v2    # "line":Lcom/google/mlkit/vision/text/Text$Line;
    .end local v3    # "lineResult":Lcom/getcapacitor/JSObject;
    goto :goto_0

    .line 56
    :cond_0
    return-object v0
.end method

.method private putBoundingBox(Lcom/getcapacitor/JSObject;Landroid/graphics/Rect;)V
    .locals 3
    .param p1, "target"    # Lcom/getcapacitor/JSObject;
    .param p2, "boundingBox"    # Landroid/graphics/Rect;

    .line 73
    if-nez p2, :cond_0

    .line 74
    return-void

    .line 76
    :cond_0
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 77
    .local v0, "result":Lcom/getcapacitor/JSObject;
    const-string v1, "left"

    iget v2, p2, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 78
    const-string v1, "top"

    iget v2, p2, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 79
    const-string v1, "right"

    iget v2, p2, Landroid/graphics/Rect;->right:I

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 80
    const-string v1, "bottom"

    iget v2, p2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0, v1, v2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 81
    const-string v1, "boundingBox"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 82
    return-void
.end method

.method private putCornerPoints(Lcom/getcapacitor/JSObject;[Landroid/graphics/Point;)V
    .locals 7
    .param p1, "target"    # Lcom/getcapacitor/JSObject;
    .param p2, "cornerPoints"    # [Landroid/graphics/Point;

    .line 85
    if-nez p2, :cond_0

    .line 86
    return-void

    .line 88
    :cond_0
    new-instance v0, Lcom/getcapacitor/JSArray;

    invoke-direct {v0}, Lcom/getcapacitor/JSArray;-><init>()V

    .line 89
    .local v0, "result":Lcom/getcapacitor/JSArray;
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p2, v2

    .line 90
    .local v3, "cornerPoint":Landroid/graphics/Point;
    new-instance v4, Lcom/getcapacitor/JSObject;

    invoke-direct {v4}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 91
    .local v4, "pointResult":Lcom/getcapacitor/JSObject;
    const-string v5, "x"

    iget v6, v3, Landroid/graphics/Point;->x:I

    invoke-virtual {v4, v5, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 92
    const-string v5, "y"

    iget v6, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {v4, v5, v6}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;I)Lcom/getcapacitor/JSObject;

    .line 93
    invoke-virtual {v0, v4}, Lcom/getcapacitor/JSArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 89
    .end local v3    # "cornerPoint":Landroid/graphics/Point;
    .end local v4    # "pointResult":Lcom/getcapacitor/JSObject;
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 95
    :cond_1
    const-string v1, "cornerPoints"

    invoke-virtual {p1, v1, v0}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 96
    return-void
.end method

.method private putRecognizedLanguage(Lcom/getcapacitor/JSObject;Ljava/lang/String;)V
    .locals 1
    .param p1, "target"    # Lcom/getcapacitor/JSObject;
    .param p2, "recognizedLanguage"    # Ljava/lang/String;

    .line 99
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    const-string v0, "recognizedLanguage"

    invoke-virtual {p1, v0, p2}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 103
    return-void

    .line 100
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public toJSObject()Lcom/getcapacitor/JSObject;
    .locals 3

    .line 25
    new-instance v0, Lcom/getcapacitor/JSObject;

    invoke-direct {v0}, Lcom/getcapacitor/JSObject;-><init>()V

    .line 26
    .local v0, "result":Lcom/getcapacitor/JSObject;
    iget-object v1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->text:Lcom/google/mlkit/vision/text/Text;

    invoke-virtual {v1}, Lcom/google/mlkit/vision/text/Text;->getText()Ljava/lang/String;

    move-result-object v1

    const-string v2, "text"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/getcapacitor/JSObject;

    .line 27
    iget-object v1, p0, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->text:Lcom/google/mlkit/vision/text/Text;

    invoke-virtual {v1}, Lcom/google/mlkit/vision/text/Text;->getTextBlocks()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/capawesome/capacitorjs/plugins/mlkit/textrecognition/classes/results/ProcessImageResult;->createBlocksResult(Ljava/util/List;)Lcom/getcapacitor/JSArray;

    move-result-object v1

    const-string v2, "blocks"

    invoke-virtual {v0, v2, v1}, Lcom/getcapacitor/JSObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lcom/getcapacitor/JSObject;

    .line 28
    return-object v0
.end method
