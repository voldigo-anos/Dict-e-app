.class Lcom/capacitorjs/plugins/splashscreen/SplashScreen$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SplashScreen.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/capacitorjs/plugins/splashscreen/SplashScreen;->showWithAndroid12API(Landroidx/appcompat/app/AppCompatActivity;Lcom/capacitorjs/plugins/splashscreen/SplashScreenSettings;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

.field final synthetic val$activity:Landroidx/appcompat/app/AppCompatActivity;

.field final synthetic val$windowSplashScreenView:Landroidx/core/splashscreen/SplashScreenViewProvider;


# direct methods
.method constructor <init>(Lcom/capacitorjs/plugins/splashscreen/SplashScreen;Landroidx/core/splashscreen/SplashScreenViewProvider;Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 0
    .param p1, "this$0"    # Lcom/capacitorjs/plugins/splashscreen/SplashScreen;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 112
    iput-object p1, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreen$1;->this$0:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    iput-object p2, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreen$1;->val$windowSplashScreenView:Landroidx/core/splashscreen/SplashScreenViewProvider;

    iput-object p3, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreen$1;->val$activity:Landroidx/appcompat/app/AppCompatActivity;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2
    .param p1, "animation"    # Landroid/animation/Animator;

    .line 115
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreen$1;->this$0:Lcom/capacitorjs/plugins/splashscreen/SplashScreen;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/capacitorjs/plugins/splashscreen/SplashScreen;->-$$Nest$fputisHiding(Lcom/capacitorjs/plugins/splashscreen/SplashScreen;Z)V

    .line 116
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreen$1;->val$windowSplashScreenView:Landroidx/core/splashscreen/SplashScreenViewProvider;

    invoke-virtual {v0}, Landroidx/core/splashscreen/SplashScreenViewProvider;->remove()V

    .line 117
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 118
    iget-object v0, p0, Lcom/capacitorjs/plugins/splashscreen/SplashScreen$1;->val$activity:Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getSplashScreen()Landroid/window/SplashScreen;

    move-result-object v0

    invoke-interface {v0}, Landroid/window/SplashScreen;->clearOnExitAnimationListener()V

    .line 120
    :cond_0
    return-void
.end method
