.class public Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;
.super Landroid/support/v7/app/c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;
    }
.end annotation


# instance fields
.field j:Landroid/app/Notification;

.field k:Lcom/programextended/www/accessibledictionaryoffline/b;

.field l:Ljava/lang/String;

.field m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Lorg/json/JSONArray;

.field private p:I

.field private q:Landroid/widget/Button;

.field private r:Landroid/widget/Button;

.field private s:Landroid/widget/Button;

.field private t:Landroid/widget/Button;

.field private u:Landroid/widget/TextView;

.field private v:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/support/v7/app/c;-><init>()V

    const-string v0, "https://programextended.com/active-app/rest-api-live-apps/app/library/"

    iput-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->n:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->p:I

    const-string v0, "dictionary.sqlite"

    iput-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->m:Ljava/lang/String;

    const-string v0, "BTE"

    iput-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->v:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;I)I
    .locals 0

    iput p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->p:I

    return p1
.end method

.method static synthetic a(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->v:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic a(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .locals 0

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->o:Lorg/json/JSONArray;

    return-object p1
.end method

.method static synthetic b(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->n:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)I
    .locals 0

    iget p0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->p:I

    return p0
.end method

.method static synthetic d(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)Lorg/json/JSONArray;
    .locals 0

    iget-object p0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->o:Lorg/json/JSONArray;

    return-object p0
.end method

.method private m()V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "market://details?id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    :try_start_0
    invoke-virtual {p0, v1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, " unable to find market app"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method


# virtual methods
.method public BanBngLayout(Landroid/view/View;)V
    .locals 3

    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/CheckDictionary;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "intentValue"

    const-string v1, "BTB"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Please tab the button again"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public BanEngLayout(Landroid/view/View;)V
    .locals 3

    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/CheckDictionary;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "intentValue"

    const-string v1, "BTE"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Please tab the button again"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public EanBngLayout(Landroid/view/View;)V
    .locals 3

    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/CheckDictionary;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "intentValue"

    const-string v1, "ETB"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Please tab the button again"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public EngEngLayout(Landroid/view/View;)V
    .locals 3

    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/CheckDictionary;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "intentValue"

    const-string v1, "ETE"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Please tab the button again"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    sput-object p1, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->o:Landroid/content/SharedPreferences;

    sget-object p1, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->o:Landroid/content/SharedPreferences;

    const-string v0, "N/A"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/programextended/www/accessibledictionaryoffline/b;

    invoke-direct {v0, p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->k:Lcom/programextended/www/accessibledictionaryoffline/b;

    :try_start_0
    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->k:Lcom/programextended/www/accessibledictionaryoffline/b;

    invoke-virtual {p1}, Lcom/programextended/www/accessibledictionaryoffline/b;->a()V

    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->k:Lcom/programextended/www/accessibledictionaryoffline/b;

    invoke-virtual {p1}, Lcom/programextended/www/accessibledictionaryoffline/b;->b()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    :try_start_1
    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->k:Lcom/programextended/www/accessibledictionaryoffline/b;

    invoke-virtual {p1}, Lcom/programextended/www/accessibledictionaryoffline/b;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    const-string v0, "CREATE TABLE IF NOT EXISTS favorite_words (_id INTEGER PRIMARY KEY AUTOINCREMENT, word TEXT, meaning TEXT, definition TEXT, word_type TEXT, dictionary_type TEXT)"

    const-string v1, "CREATE TABLE IF NOT EXISTS custom_words (_id INTEGER PRIMARY KEY AUTOINCREMENT, word TEXT, meaning TEXT, definition TEXT, word_type TEXT, dictionary_type TEXT)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->k:Lcom/programextended/www/accessibledictionaryoffline/b;

    invoke-virtual {p1}, Lcom/programextended/www/accessibledictionaryoffline/b;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const-string p1, "New Table ===>> "

    const-string v0, "Not Created!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    sput-object p1, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->o:Landroid/content/SharedPreferences;

    sget-object p1, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->o:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sput-object p1, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->p:Landroid/content/SharedPreferences$Editor;

    sget-object p1, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->p:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    sget-object p1, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->p:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public k()V
    .locals 3

    const-string v0, "Shortcut"

    const-string v1, "shortcut_key"

    invoke-virtual {p0, v0, v1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "N/A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Shortcut"

    const-string v1, "shortcut_key"

    invoke-virtual {p0, v0, v1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->l()V

    const-string v0, "Shortcut"

    const-string v1, "shortcut_key"

    const-string v2, "on"

    invoke-virtual {p0, v0, v1, v2}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v0, "Screen"

    const-string v1, "screenStatus"

    invoke-virtual {p0, v0, v1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "N/A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x80

    if-nez v1, :cond_2

    const-string v1, "on"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Window;->clearFlags(I)V

    :goto_0
    const-string v0, "Font"

    const-string v1, "font_size"

    invoke-virtual {p0, v0, v1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "N/A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    goto :cond_3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->q:Landroid/widget/Button;

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->r:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->s:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->t:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextSize(F)V

    :cond_3
    const-string v0, "WordSuggestion"

    const-string v1, "queryLimit"

    invoke-virtual {p0, v0, v1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->l:Ljava/lang/String;

    iget-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->l:Ljava/lang/String;

    const-string v1, "N/A"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "4"

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->l:Ljava/lang/String;

    :goto_1
    iput-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->l:Ljava/lang/String;

    return-void
.end method

.method public l()V
    .locals 4

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    sput-object v0, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->m:Landroid/app/NotificationManager;

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v1, 0x14020004

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    long-to-int v2, v1

    const/4 v1, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->j:Landroid/app/Notification;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x10

    if-lt v2, v3, :cond_0

    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Accessible Dictionary"

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v3, "Followed by Bangla Academy dictionary."

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const v3, 0x7f0700ac

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    new-instance v2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    const-string v3, "Followed by Bangla Academy dictionary."

    invoke-virtual {v2, v3}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    iput-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->j:Landroid/app/Notification;

    iget-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->j:Landroid/app/Notification;

    iget v2, v0, Landroid/app/Notification;->flags:I

    or-int/lit8 v2, v2, 0x20

    iput v2, v0, Landroid/app/Notification;->flags:I

    sget-object v0, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;->m:Landroid/app/NotificationManager;

    iget-object v2, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->j:Landroid/app/Notification;

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/support/v7/app/c;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0026

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->setContentView(I)V

    const p1, 0x7f090127

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->u:Landroid/widget/TextView;

    const p1, 0x7f090032

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->q:Landroid/widget/Button;

    const p1, 0x7f090036

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->r:Landroid/widget/Button;

    const p1, 0x7f090031

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->s:Landroid/widget/Button;

    const p1, 0x7f090037

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->t:Landroid/widget/Button;

    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->u:Landroid/widget/TextView;

    new-instance v0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$1;

    invoke-direct {v0, p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$1;-><init>(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->k()V

    new-instance p1, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;

    const-string v0, "db"

    invoke-direct {p1, p0, p0, v0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;-><init>(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {p1, v0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    invoke-super {p0, p1}, Landroid/support/v7/app/c;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_0

    invoke-super {p0, p1}, Landroid/support/v7/app/c;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    :sswitch_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/more/DictionaryCategory;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "intentValue"

    const-string v2, "UserHistory"

    :goto_0
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    :goto_1
    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    :sswitch_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\'Accessible Dictionary\' is a BanglaAcademy dictionary. Get the \'Accessible Dictionary\' app from play store. Link: https://play.google.com/store/apps/details?id="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "text/plain"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "Share..."

    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    goto :goto_1

    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/MenuSettingActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_1

    :sswitch_3
    invoke-direct {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->m()V

    return v1

    :sswitch_4
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/FavoritesCatActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_1

    :sswitch_5
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/faq/FAQ;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_1

    :sswitch_6
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/more/DictionaryCategory;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "intentValue"

    const-string v2, "CustomWords"

    goto :goto_0

    :sswitch_7
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/more/DictionaryCategory;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "intentValue"

    const-string v2, "CustomWordList"

    goto :goto_0

    :sswitch_8
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/programextended/www/accessibledictionaryoffline/about/AboutActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090007 -> :sswitch_8
        0x7f090059 -> :sswitch_7
        0x7f09005a -> :sswitch_6
        0x7f09007a -> :sswitch_5
        0x7f09007b -> :sswitch_4
        0x7f0900cd -> :sswitch_3
        0x7f0900eb -> :sswitch_2
        0x7f0900ec -> :sswitch_1
        0x7f090138 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/support/v7/app/c;->onResume()V

    invoke-virtual {p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->k()V

    return-void
.end method
