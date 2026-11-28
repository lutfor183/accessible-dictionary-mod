.class public Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;
.super Landroid/support/v7/app/c;


# static fields
.field private static j:I = 0x5dc


# instance fields
.field private k:Landroid/widget/ProgressBar;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/support/v7/app/c;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;->k()V

    return-void
.end method

.method static synthetic b(Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;->l()V

    return-void
.end method

.method private k()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x0c

    if-ge v0, v1, :cond_0

    const-wide/16 v1, 0x32

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    iget-object v1, p0, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;->k:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method private l()V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/programextended/www/accessibledictionaryoffline/CheckDictionary;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "homeIntent"

    const-string v2, "Home"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "intentValue"

    const-string v2, "BTE"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/support/v7/app/c;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0028

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;->setContentView(I)V

    const p1, 0x7f0900c9

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;->k:Landroid/widget/ProgressBar;

    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity$1;

    invoke-direct {v0, p0}, Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity$1;-><init>(Lcom/programextended/www/accessibledictionaryoffline/splash/SplashActivity;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
