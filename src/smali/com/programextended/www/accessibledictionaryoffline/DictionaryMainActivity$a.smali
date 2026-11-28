.class Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic c:Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;

.field private d:Landroid/app/ProgressDialog;

.field private e:Landroid/content/Context;

.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->c:Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string p1, ""

    iput-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->e:Landroid/content/Context;

    iput-object p3, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected varargs a([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    iget-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->c:Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;
    const-string v1, "dictionary.sqlite"
    invoke-virtual {v0, v1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->a(Ljava/lang/String;)V

    const/4 v0, 0x0
    return-object v0
.end method

.method protected a(Ljava/lang/Void;)V
    .locals 5

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->d:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->d:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->c:Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;

    invoke-static {p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->c(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->c:Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;

    invoke-static {p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->d(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string p1, ""

    const-string v0, ""

    const-string v1, ""

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->c:Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;

    invoke-static {v3}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->d(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    :try_start_0
    iget-object v3, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->c:Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;

    invoke-static {v3}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;->d(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "status"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    const-string p1, "message"

    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    const-string v0, "message_title"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v1, v0

    move-object v0, p1

    move-object p1, v4

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v3, v0

    move-object v0, p1

    goto :goto_1

    :catch_1
    move-exception p1

    move-object v3, p1

    :goto_1
    move-object p1, v4

    goto :goto_2

    :catch_2
    move-exception v3

    :goto_2
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string v2, "ok"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    new-instance p1, Landroid/support/v7/app/b$a;

    iget-object v2, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->e:Landroid/content/Context;

    invoke-direct {p1, v2}, Landroid/support/v7/app/b$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/support/v7/app/b$a;->a(Ljava/lang/CharSequence;)Landroid/support/v7/app/b$a;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/support/v7/app/b$a;->b(Ljava/lang/CharSequence;)Landroid/support/v7/app/b$a;

    move-result-object p1

    const v0, 0x1040013

    new-instance v1, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a$1;

    invoke-direct {v1, p0}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a$1;-><init>(Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;)V

    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/b$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/b$a;

    move-result-object p1

    const v0, 0x1080027

    invoke-virtual {p1, v0}, Landroid/support/v7/app/b$a;->a(I)Landroid/support/v7/app/b$a;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/app/b$a;->c()Landroid/support/v7/app/b;

    :cond_2
    return-void
.end method

.method protected synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->a([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->a(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    new-instance v0, Landroid/app/ProgressDialog;

    iget-object v1, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->e:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->d:Landroid/app/ProgressDialog;

    iget-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->d:Landroid/app/ProgressDialog;

    const-string v1, " please wait.."

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/DictionaryMainActivity$a;->d:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method
