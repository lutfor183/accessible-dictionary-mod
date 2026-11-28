.class public Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;
.super Landroid/app/Activity;
.source "ProcessTextActivity.java"
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public word:Ljava/lang/String;

.field private closeBtn:Landroid/view/View;

.field private openBtn:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method private a(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p1

    return p1
.end method


.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0

    const/4 v3, 0x0

    const-string v1, "android.intent.extra.PROCESS_TEXT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getCharSequenceExtra(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v2

    if-eqz v2, :a_str

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v3

    goto :have_text

    :a_str
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    if-nez v3, :have_text

    const-string v1, "android.intent.extra.PROCESS_TEXT_READONLY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getCharSequenceExtra(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v2

    if-eqz v2, :b_str

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v3

    goto :have_text

    :b_str
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    if-nez v3, :have_text

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getCharSequenceExtra(Ljava/lang/String;)Ljava/lang/CharSequence;
    move-result-object v2

    if-eqz v2, :c_str

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v3

    goto :have_text

    :c_str
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    :have_text
    if-eqz v3, :trim_done

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3

    :trim_done
    iput-object v3, p0, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->word:Ljava/lang/String;

    if-eqz v3, :empty

    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v1

    if-lez v1, :empty

    goto :do_ui

    :empty
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :do_ui
    const-string v9, "dialog_quick"
    const-string v10, "layout"

    invoke-direct {p0, v9, v10}, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->a(Ljava/lang/String;Ljava/lang/String;)I
    move-result v9

    invoke-virtual {p0, v9}, Landroid/app/Activity;->setContentView(I)V

    const-string v9, "qs_word"
    const-string v10, "id"

    invoke-direct {p0, v9, v10}, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->a(Ljava/lang/String;Ljava/lang/String;)I
    move-result v9

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v9, "qs_mean"
    const-string v10, "id"

    invoke-direct {p0, v9, v10}, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->a(Ljava/lang/String;Ljava/lang/String;)I
    move-result v9

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v9

    check-cast v9, Landroid/widget/TextView;
    move-object v5, v9

    const-string v9, "qs_def"
    const-string v10, "id"

    invoke-direct {p0, v9, v10}, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->a(Ljava/lang/String;Ljava/lang/String;)I
    move-result v9

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v9

    check-cast v9, Landroid/widget/TextView;
    move-object v6, v9

    const-string v9, "qs_close"
    const-string v10, "id"

    invoke-direct {p0, v9, v10}, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->a(Ljava/lang/String;Ljava/lang/String;)I
    move-result v9

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v7

    iput-object v7, p0, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->closeBtn:Landroid/view/View;

    const-string v9, "qs_open"
    const-string v10, "id"

    invoke-direct {p0, v9, v10}, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->a(Ljava/lang/String;Ljava/lang/String;)I
    move-result v9

    invoke-virtual {p0, v9}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v8

    iput-object v8, p0, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->openBtn:Landroid/view/View;

    const-string v10, ""
    const-string v11, ""
    const-string v9, "dictionary.sqlite"

    invoke-virtual {p0, v9}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;
    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->exists()Z
    move-result v9

    if-eqz v9, :no_db

    new-instance v9, Lcom/programextended/www/accessibledictionaryoffline/b;

    const-string v0, "dictionary.sqlite"

    invoke-direct {v9, p0, v0}, Lcom/programextended/www/accessibledictionaryoffline/b;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/programextended/www/accessibledictionaryoffline/b;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v0

    invoke-static {v3}, Lcom/programextended/www/accessibledictionaryoffline/CheckDictionary;->a(Ljava/lang/String;)Z
    move-result v1

    if-eqz v1, :sql_en

    const-string v1, "SELECT bn_word, core_meaning, bn_definition FROM bn_to_bn WHERE bn_word LIKE ? LIMIT 1"

    goto :sql_go

    :sql_en
    const-string v1, "SELECT en_word, core_meaning, en_definition FROM en_to_bn WHERE en_word LIKE ? LIMIT 1"

    :sql_go
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "%"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4

    const/4 v9, 0x0

    aput-object v4, v2, v9

    invoke-virtual {v0, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v0

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z
    move-result v1

    if-eqz v1, :no_row

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v10

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v11

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    if-nez v10, :mean_ok

    const-string v10, ""

    :mean_ok
    goto :db_done

    :no_row
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    const-string v10, "No meaning found."

    goto :db_done

    :no_db
    const-string v10, "Open the dictionary app once to set up offline data."

    :db_done
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v11, :def_gone

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I
    move-result v9

    if-lez v9, :def_gone

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :def_done

    :def_gone
    const/16 v9, 0x8

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setVisibility(I)V

    :def_done
    invoke-virtual {v7, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->closeBtn:Landroid/view/View;

    if-ne p1, v0, :not_close

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :not_close
    iget-object v0, p0, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->openBtn:Landroid/view/View;

    if-ne p1, v0, :done

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/programextended/www/accessibledictionaryoffline/CheckDictionary;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "homeIntent"

    const-string v2, "Home"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "intentValue"

    const-string v2, "BTE"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v2, p0, Lcom/programextended/www/accessibledictionaryoffline/ProcessTextActivity;->word:Ljava/lang/String;

    if-eqz v2, :start

    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v3

    if-lez v3, :start

    const-string v3, "searchValue"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :start
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :done
    return-void
.end method
